import path from 'node:path';
import { Buffer } from 'node:buffer';
import fs from 'node:fs';
import process from 'node:process';
import dns from 'node:dns';
import Handlebars from 'handlebars';
import ipMatching from 'ip-matching';
import isDocker from 'is-docker';


// ===== [ST-LAN] 局域网访问动态配置（悬浮面板实时写入，改完立即生效无需重启）=====
// 兼容多个写入位置：酒馆工作目录(process.cwd) 及其上级(files 根目录)，
// 首页面板写上级、双写补丁写当前目录；任一处 enabled=true 即放行局域网。
const ST_LAN_CONFIG_PATHS = [
    path.join(process.cwd(), 'lan-access.json'),
    path.join(path.dirname(process.cwd()), 'lan-access.json'),
    path.join(process.cwd(), '..', 'lan-access.json'),
];
let _stLanCache = { mtime: -1, data: null };
function stReadLanConfig() {
    let best = null;
    let bestMtime = -1;
    for (const cfgPath of ST_LAN_CONFIG_PATHS) {
        try {
            const st = fs.statSync(cfgPath);
            const mt = st.mtimeMs;
            let data;
            try {
                data = JSON.parse(fs.readFileSync(cfgPath, 'utf-8'));
            } catch (e) {
                data = null;
            }
            if (data != null && mt >= bestMtime) {
                best = data;
                bestMtime = mt;
            }
        } catch (e) {
            // 该路径无配置，跳过
        }
    }
    _stLanCache = { mtime: bestMtime, data: best };
    return best;
}
function stIsLocalIp(ip) {
    if (!ip) return false;
    const v = String(ip).replace(/^::ffff:/, '');
    return v === '127.0.0.1' || v === '::1' || v === 'localhost' || v.startsWith('127.');
}
function stCheckBasicAuth(req) {
    const cfg = stReadLanConfig();
    const user = cfg && cfg.username != null ? String(cfg.username) : '';
    const pass = cfg && cfg.password != null ? String(cfg.password) : '';
    const h = req.headers && req.headers.authorization;
    if (!h || !h.startsWith('Basic ')) return false;
    let decoded = '';
    try { decoded = Buffer.from(h.slice(6), 'base64').toString('utf8'); } catch (e) { return false; }
    const idx = decoded.indexOf(':');
    if (idx < 0) return false;
    const u = decoded.slice(0, idx);
    const pw = decoded.slice(idx + 1);
    return u === user && pw === pass;
}
// ===== [/ST-LAN] =====

import { filterValidIpPatterns, getIpFromRequest, getRealOrForwardedIp } from '../express-common.js';
import { color, getConfigValue, safeReadFileSync } from '../util.js';

const whitelistPath = path.join(process.cwd(), './whitelist.txt');
const enableForwardedWhitelist = !!getConfigValue('enableForwardedWhitelist', false, 'boolean');
const whitelistDockerHosts = !!getConfigValue('whitelistDockerHosts', true, 'boolean');
/** @type {string[]} */
let whitelist = getConfigValue('whitelist', []);

if (fs.existsSync(whitelistPath)) {
    console.warn(color.yellow('whitelist.txt is deprecated and will be removed in a future release.'));
    console.warn(color.yellow('Please migrate its contents to the whitelist field in config.yaml. See the documentation for more details.'));
    try {
        let whitelistTxt = fs.readFileSync(whitelistPath, 'utf-8');
        whitelist = whitelistTxt.split('\n').filter(ip => ip).map(ip => ip.trim());
    } catch (e) {
        // Ignore errors that may occur when reading the whitelist (e.g. permissions)
    }
}

whitelist = filterValidIpPatterns(whitelist, (entry, message) => `${color.red('Warning')}: Ignoring invalid whitelist entry ${color.yellow(entry)} - ${message}`);

/**
 * Resolves the IP addresses of Docker hostnames and adds them to the whitelist.
 * @returns {Promise<void>} Promise that resolves when the Docker hostnames are resolved
 */
async function addDockerHostsToWhitelist() {
    if (!whitelistDockerHosts || !isDocker()) {
        return;
    }

    const whitelistHosts = ['host.docker.internal', 'gateway.docker.internal'];

    for (const entry of whitelistHosts) {
        try {
            const result = await dns.promises.lookup(entry);
            console.info(`Resolved whitelist hostname ${color.green(entry)} to IPv${result.family} address ${color.green(result.address)}`);
            whitelist.push(result.address);
        } catch (e) {
            console.warn(`Failed to resolve whitelist hostname ${color.red(entry)}: ${e.message}`);
        }
    }
}

/**
 * Returns a middleware function that checks if the client IP is in the whitelist.
 * @returns {Promise<import('express').RequestHandler>} Promise that resolves to the middleware function
 */
export default async function getWhitelistMiddleware() {
    const forbiddenWebpage = Handlebars.compile(
        safeReadFileSync(path.join(globalThis.DATA_ROOT, '_errors', 'forbidden-by-whitelist.html')) ?? '',
    );

    const noLogPaths = [
        '/favicon.ico',
    ];

    await addDockerHostsToWhitelist();

    return function (req, res, next) {
        const clientIp = getIpFromRequest(req);
        const forwardedIp = enableForwardedWhitelist && getRealOrForwardedIp(req);
        const userAgent = req.headers['user-agent'];

        // ===== [ST-LAN] 局域网门禁：本机直放，局域网按 lan-access.json 动态控制 =====
        {
            const lanCfg = stReadLanConfig();
            const lanEnabled = !!(lanCfg && lanCfg.enabled === true);
            if (stIsLocalIp(clientIp)) {
                // 手机本机 WebView 访问永远放行，不受开关与密码影响。
                return next();
            }
            if (!lanEnabled) {
                return res.status(403).send(forbiddenWebpage({ ipDetails: clientIp }));
            }
            // 未设置账号和密码（均为空）时免密放行；仅配置了凭据才要求 Basic Auth。
            var stCfgUser = lanCfg && lanCfg.username != null ? String(lanCfg.username) : '';
            var stCfgPass = lanCfg && lanCfg.password != null ? String(lanCfg.password) : '';
            if (stCfgUser !== '' || stCfgPass !== '') {
                if (!stCheckBasicAuth(req)) {
                    res.set('WWW-Authenticate', 'Basic realm="SillyTavern-LAN", charset="UTF-8"');
                    return res.status(401).send('LAN access requires authentication');
                }
            }
            return next();
        }
        // ===== [/ST-LAN] =====

        /**
         * Checks if an IP address matches any entry in the whitelist.
         * @param {string[]} whitelist - The list of whitelisted IPs/CIDRs
         * @param {string} ip - The IP address to check
         * @returns {boolean} True if the IP matches any whitelist entry
         */
        function isIPInWhitelist(whitelist, ip) {
            return whitelist.some(x => ipMatching.matches(ip, ipMatching.getMatch(x)));
        }

        //clientIp = req.connection.remoteAddress.split(':').pop();
        if (!isIPInWhitelist(whitelist, clientIp)
            || (forwardedIp && !isIPInWhitelist(whitelist, forwardedIp))
        ) {
            // Log the connection attempt with real IP address
            const ipDetails = forwardedIp
                ? `${clientIp} (forwarded from ${forwardedIp})`
                : clientIp;

            if (!noLogPaths.includes(req.path)) {
                console.warn(
                    color.red(
                        `Blocked connection from ${ipDetails}; User Agent: ${userAgent}\n\tTo allow this connection, add its IP address to the whitelist or disable whitelist mode by editing config.yaml in the root directory of your SillyTavern installation.\n`,
                    ),
                );
            }

            return res.status(403).send(forbiddenWebpage({ ipDetails }));
        }
        next();
    };
}
