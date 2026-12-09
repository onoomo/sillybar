package com.sillytavern.mobile

import android.app.Activity
import android.app.AlarmManager
import android.app.AlertDialog
import android.app.Dialog
import android.app.PendingIntent
import android.content.DialogInterface
import android.content.Intent
import android.content.SharedPreferences
import android.graphics.Color
import android.graphics.Typeface
import android.graphics.drawable.Drawable
import android.graphics.drawable.GradientDrawable
import android.graphics.drawable.StateListDrawable
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.os.Process
import android.text.InputType
import android.view.Gravity
import android.view.View
import android.view.ViewGroup
import android.widget.Button
import android.widget.EditText
import android.widget.LinearLayout
import android.widget.ScrollView
import android.widget.Switch
import android.widget.TextView
import android.widget.Toast
import org.json.JSONObject
import java.io.File
import java.net.URLDecoder

/**
 * 原生首页 / 控制台（Kotlin）：启动后首先显示，集中管理导入导出、图片、扩展、Foxium、
 * 角色并发、外置浏览器、界面开关等功能，点「进入酒馆」再启动原 MainActivity。
 * 视觉风格：米白卡片 + 圆角 + 橙色强调（自绘，未复制任何第三方代码）。
 * 功能直接复用 BackupBridge（纯文件操作），不依赖 WebView 桥。
 */
class HomeActivity : Activity() {
    companion object {
        // 首页配色：随「首页深色模式」开关在浅/深两套色板间切换（见 applyPalette）
        private var BG = 0xfffaf9f5.toInt()
        private var CARD = 0xffffffff.toInt()
        private var HAIRLINE = 0xffe9e1d8.toInt()
        private var INK = 0xff29201a.toInt()
        private var MUTED = 0xff8a8178.toInt()
        private var ACCENT = 0xffc27d5d.toInt()
        private var DANGER = 0xffc64545.toInt()
        private var OK = 0xff3f9a6b.toInt()
        private var WARN = 0xffd39b3a.toInt()
        private var SHEET_BG = 0xfffdfbf7.toInt()   // 自绘弹窗底色，随主题切换

        /** 首页深色模式色板（纯黑系），浅色为上面的米色初始值。 */
        private fun applyPalette(dark: Boolean) {
            if (dark) {
                SHEET_BG = 0xff262626.toInt()
                BG = 0xff121212.toInt()
                CARD = 0xff1e1e1e.toInt()
                HAIRLINE = 0xff333333.toInt()
                INK = 0xffececec.toInt()
                MUTED = 0xff9a9a9a.toInt()
                ACCENT = 0xffe08a63.toInt()
                DANGER = 0xffe57373.toInt()
                OK = 0xff66bb8a.toInt()
                WARN = 0xffd9a441.toInt()
            } else {
                SHEET_BG = 0xfffdfbf7.toInt()
                BG = 0xfffaf9f5.toInt()
                CARD = 0xffffffff.toInt()
                HAIRLINE = 0xffe9e1d8.toInt()
                INK = 0xff29201a.toInt()
                MUTED = 0xff8a8178.toInt()
                ACCENT = 0xffc27d5d.toInt()
                DANGER = 0xffc64545.toInt()
                OK = 0xff3f9a6b.toInt()
                WARN = 0xffd39b3a.toInt()
            }
        }
    }

    private val ui = Handler(Looper.getMainLooper())
    private var bridge: BackupBridge? = null
    private var runtimeBase: File? = null
    private var prefs: SharedPreferences? = null

    private var statusTitle: TextView? = null
    private var statusDetail: TextView? = null
    private var statusProgress: TextView? = null   // 首次下载实时进度（字符进度条 + 百分比）
    private var statusDot: View? = null
    private var enterBtn: Button? = null
    private var enterHint: TextView? = null   // 「首次进入需联网下载…」提示，下载就绪后隐藏

    // 「直接进入酒馆」与「启动后打开外置浏览器」互斥联动用的开关引用
    private var directSwitch: Switch? = null
    private var extBrowserSwitch: Switch? = null
    private var linkingSwitches = false

    // Node 内存上限缓存（就绪后读一次，--max-old-space-size）
    private var nodeHeapMb = 0

    // 后台自动启动：首页拉起 MainActivity 在后台跑 Node，读 boot_status.json 判断就绪。
    private var bootPolling = false
    private var bootAttempts = 0
    private var bootTickerRunning = false
    private var serverReady = false   // 服务已确认就绪（状态文件或HTTP探测），供 refreshStatus 守卫
    // 【切换不闪退】本进程内是否已经拉起过 MainActivity（Node 服务与它同进程）。
    // 完全手动模式下打开 App 只停首页、不拉 MainActivity，此时点切换根本无需杀进程；
    // 只有进过酒馆（MainActivity 起过、Node 在跑）才需要杀进程换环境。
    private var tavernEverLaunched = false
    // 手动下载进行中：轮询只看 download_status.json，忽略后台仍在跑的旧 Node 的 HTTP 探活，
    // 否则旧服务返回 200 会让首页误判"已就绪"，下载态被覆盖、看起来像卡住。
    private var downloadInProgress = false
    // 下载被"切换"取消：下载线程完成后据此跳过 UI 更新与 restartForSwitch，
    // 避免与切换流程的重启并发（两个 killProcess + AlarmManager 互相覆盖 → 进程被杀后拉不起 → 闪退）。
    @Volatile private var downloadCancelled = false
    // 本 Activity 实例是否已拉起过后台 MainActivity。防止 launchRuntimeBackground 被
    // 重复调用（如 maybeAutoStart + 拉回首页新建实例后再 onCreate）导致 MainActivity 启动两次，
    // 表现为切换后"logo闪屏→初始化→首页→又logo闪屏→初始化"的两次进入。
    private var runtimeLaunched = false
    // [UI-WARM] 后端首次就绪的时刻（首页本地计时）。用于前端预热等待的超时兜底，
    // 不依赖 boot_status.json 的 at 字段——probe 兜底命中时该文件可能无 at。
    private var backendReadySince = 0L
    private val UI_WARM_TIMEOUT_MS = 8000L
    private val bootHandler = Handler(Looper.getMainLooper())

    // 「切换版本后自动加载完成」开关的偏好键（默认关）
    private val PREF_AUTO_LOAD_AFTER_SWITCH = "auto_load_after_switch"

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        installCrashLogger()
        val base: File = try {
            getExternalFilesDir(null) ?: File("/sdcard/Android/data/com.sillytavern.mobile/files")
        } catch (t: Throwable) {
            File("/sdcard/Android/data/com.sillytavern.mobile/files")
        }
        runtimeBase = base
        prefs = getSharedPreferences("home", MODE_PRIVATE)
        // 首页明暗模式：建 UI 前按偏好选色板，所有颜色常量随之切换
        applyPalette(prefs?.getBoolean("home_dark", false) ?: false)

        val sc = ScrollView(this)
        sc.setBackgroundColor(BG)
        val root = LinearLayout(this)
        root.setOrientation(LinearLayout.VERTICAL)
        root.setPadding(dp(20f), dp(14f), dp(20f), dp(40f))
        // 注意：真机 ScrollView 继承 FrameLayout，没有 ScrollView$LayoutParams 这个内部类，
        // 用编译 stub 里的它会生成运行时不存在的类引用导致启动即崩。统一用 ViewGroup.LayoutParams。
        sc.addView(root, ViewGroup.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
            ViewGroup.LayoutParams.WRAP_CONTENT))
        setContentView(sc)
        // 窗口背景跟随首页明暗：消除 fullscreen + 挖孔区透出的黑色顶栏（主题默认 bg 为深色）
        SystemBridge.setWindowBgColor(this, BG)
        // 安卓13+挖孔屏：在沉浸背景之上，把内容顶边下移到挖孔安全区，logo/标题/状态卡不被摄像头遮挡
        SystemBridge.applyCutoutInset(root, dp(14f))

        // 首页是启动入口：把下载器用的 filesDir 版本标记同步到 runtimeBase，
        // 确保所有从 runtimeBase 派生路径的组件（MainActivity/备份桥/开关）选对独立目录。
        syncVariantMark()
        // 多开：初始化实例注册表（默认精简/完整两条，复用现有目录，老数据不丢）
        RuntimePaths.ensureRegistry(runtimeBase)
        // 关键：bridge 的 runtimeDir 在构造时按 active_instance.txt 一次性固定，
        // 必须在标记同步与实例注册表就绪之后才构造，否则切换版本/实例后重启，
        // 扩展面板/导入导出/开关会读到旧目录（扩展不跟着切的根因）。
        bridge = BackupBridge(base)

        buildBrand(root)
        buildStatus(root)
        buildRuntimeVariantCard(root)
        buildEnter(root)
        // 【界面开关置顶】用户要求：界面开关放到"数据管理"上方（首页第一个板块）。
        buildUiSection(root)
        buildDataSection(root)
        buildLanSection(root)
        buildBackgroundSection(root)
        buildOptimizeSection(root)
        buildFoxSection(root)
        buildAdvancedSection(root)
        refreshStatus()

        // 首次进入首页：按开关决定「直接进入酒馆」还是「后台自动启动服务后停在首页」。
        // [PERF-BOOT] 300ms→80ms：仅用于等首帧布局完成，80ms 足够，缩短冷启动预热总时长。
        if (savedInstanceState == null) {
            ui.postDelayed({ maybeAutoStart() }, 80)
        }
    }

    override fun onDestroy() {
        bootPolling = false
        bootTickerRunning = false
        super.onDestroy()
    }

    // ---------------- 品牌 ----------------
    private fun buildBrand(root: LinearLayout) {
        val brand = row(root, 0)
        // 用户提供的圆形透明 logo（assets/st_logo.png），由 Java 桥加载，避免 Kotlin 侧堆叠图片 stub。
        val logo = SystemBridge.buildLogoView(this)
        if (logo != null) {
            val size = dp(52f)
            logo.setPadding(0, 0, dp(10f), 0)
            brand.addView(logo, LinearLayout.LayoutParams(size, size))
        } else {
            val icon = label(brand, 30f, ACCENT, true)
            icon.setText("\uD83C\uDF76")
            icon.setPadding(0, 0, dp(10f), 0)
        }
        val names = LinearLayout(this)
        names.setOrientation(LinearLayout.VERTICAL)
        label(names, 26f, INK, true).setText("心梦酒馆")
        brand.addView(names, LinearLayout.LayoutParams(0,
            ViewGroup.LayoutParams.WRAP_CONTENT, 1f))
    }

    // ---------------- 状态 ----------------
    private fun buildStatus(root: LinearLayout) {
        val c = card(root, 20)
        val r = row(c, 0)
        val dot = View(this)
        dot.setBackground(shape(OK, 0, 5f))
        statusDot = dot
        r.addView(dot, LinearLayout.LayoutParams(dp(10f), dp(10f)))
        val title = label(r, 16f, INK, true)
        title.setText("状态检查中…")
        title.setPadding(dp(10f), 0, 0, 0)
        title.setLayoutParams(LinearLayout.LayoutParams(0,
            ViewGroup.LayoutParams.WRAP_CONTENT, 1f))
        statusTitle = title
        val detail = label(c, 13f, MUTED, false)
        detail.setText("正在读取运行环境…")
        statusDetail = detail
        // 首次下载实时进度条（仅在下载阶段显示，其余阶段隐藏）
        val prog = label(c, 12f, ACCENT, false)
        prog.setPadding(0, dp(8f), 0, 0)
        prog.setVisibility(View.GONE)
        statusProgress = prog
    }

    // ---------------- 运行环境版本（精简 / 完整） ----------------
    private var runtimeVariantText: TextView? = null   // 标题右侧「当前：xx版」
    private var slimStateText: TextView? = null        // 精简版条目状态
    private var fullStateText: TextView? = null        // 完整版条目状态
    private var slimMultiBtn: View? = null           // 使用中条目的「多开」文字按钮（用 View 避免 Button 默认最小高度撑大）
    private var fullMultiBtn: View? = null

    // 新版「运行环境」管理入口卡片：状态徽章 + 当前环境大标题 + 描述，整卡可点弹目录
    private var envStateText: TextView? = null       // 右上状态徽章（运行中/已停止/未下载/就绪）
    private var envStateBadge: LinearLayout? = null  // 徽章容器（换新底色）
    private var envStateDot: View? = null             // 徽章圆点（换新色）
    private var envCurrentText: TextView? = null     // 当前环境大标题
    private var envDescText: TextView? = null        // 当前环境描述
    // 「已停止」持久标记：用户主动停止服务后，重启不再自动拉起 Node，停在首页"已停止"
    private val stoppedMark: File get() = File(filesDir, "runtime_stopped.txt")

    /** 读取已安装/目标版本：优先 runtime_variant_done.txt，其次两个位置的 runtime_variant.txt。 */
    private fun currentVariant(): String {
        try {
            val candidates = arrayOf(
                File(filesDir, "runtime_variant_done.txt"),
                File(filesDir, "runtime_variant.txt"),
                File(runtimeBase, "runtime_variant.txt")
            )
            for (f in candidates) {
                if (f.isFile()) {
                    val v = f.readText().trim()
                    if (v == "full" || v == "slim") return v
                }
            }
        } catch (t: Throwable) {}
        return "slim"
    }

    /** 两处版本标记同步：filesDir 为准（下载器读取），写入 runtimeBase 供各运行时组件选目录。 */
    private fun syncVariantMark() {
        try {
            val v = currentVariant()
            File(runtimeBase, "runtime_variant.txt").writeText(v)
        } catch (t: Throwable) {}
    }

    /** 当前生效的独立运行时目录（slim=SillyTavern / full=SillyTavernFull）。 */
    private fun activeRuntimeDir(): File = RuntimePaths.runtimeDir(runtimeBase)

    /**
     * 版本卡片：标题 + 两个可直接点选的版本条目 + 一行说明。
     * 之前标题 TextView 宽度被写成 0 且无 weight，导致只看到一个孤零零的按钮，
     * 卡片中间大片留白。这里改为完整信息平铺，点击条目即切换。
     */
    private fun buildRuntimeVariantCard(root: LinearLayout) {
        val c = card(root, 12)
        // 整张卡片作为「环境管理」入口：点击 → 停止服务 → 弹出目录 → 切换/新建 → 进入
        c.setBackground(pressable(CARD, ACCENT, 16f))
        c.setClickable(true)
        c.setOnClickListener(View.OnClickListener { openEnvManager() })

        // 顶部：标题 + 状态徽章（圆点 + 文字，随状态变色）
        val head = row(c, 0)
        val title = label(head, 15f, INK, true)
        title.setText("运行环境")
        title.setLayoutParams(LinearLayout.LayoutParams(0,
            ViewGroup.LayoutParams.WRAP_CONTENT, 1f))
        val badge = LinearLayout(this)
        badge.setOrientation(LinearLayout.HORIZONTAL)
        badge.setGravity(Gravity.CENTER_VERTICAL)
        badge.setBackground(shape(blend(OK, CARD, 0.86f), 0, 20f))
        badge.setPadding(dp(9f), dp(3f), dp(9f), dp(3f))
        val dot = View(this)
        dot.setBackground(shape(OK, 0, 4f))
        badge.addView(dot, LinearLayout.LayoutParams(dp(8f), dp(8f)))
        val badgeText = label(badge, 11f, OK, true)
        badgeText.setText("运行中")
        badgeText.setPadding(dp(6f), 0, 0, 0)
        envStateText = badgeText
        envStateBadge = badge
        envStateDot = dot
        head.addView(badge, lp(ViewGroup.LayoutParams.WRAP_CONTENT,
            ViewGroup.LayoutParams.WRAP_CONTENT, 0))

        divider(c)

        // 当前环境大标题 + 描述
        envCurrentText = label(c, 19f, INK, true)
        envCurrentText?.setText("精简版")
        envDescText = label(c, 12f, MUTED, false)
        envDescText?.setText("约 41MB · 核心功能 + 8 个扩展")
        envDescText?.setPadding(0, dp(4f), 0, 0)

        // 操作指引
        val hint = label(c, 11f, ACCENT, false)
        hint.setText("点击进入环境目录 · 切换 / 新建 / 进入 ›")
        hint.setPadding(0, dp(12f), 0, 0)

        refreshVariantCard()
    }

    /** 单个版本条目，返回右侧状态 TextView 供刷新。使用中条目右侧显示「多开」按钮。 */
    private fun addVariantOption(parent: LinearLayout, name: String, desc: String, key: String): TextView {
        val box = LinearLayout(this)
        box.setOrientation(LinearLayout.HORIZONTAL)
        box.setGravity(Gravity.CENTER_VERTICAL)
        box.setPadding(dp(12f), dp(10f), dp(12f), dp(10f))
        box.setBackground(pressable(CARD, HAIRLINE, 12f))
        box.setClickable(true)
        box.setOnClickListener(View.OnClickListener {
            val isCurrent = variantActiveByCurrentInstance() == key
            val installedHere = try {
                val d = RuntimePaths.activeDirName(runtimeBase) ?: RuntimePaths.dirNameFor(key)
                File(File(runtimeBase, d), ".ready").isFile
            } catch (t: Throwable) { false }
            if (isCurrent && installedHere) {
                toast("当前已经是" + (if (key == "full") "完整版" else "精简版"))
            } else if (hasCachedVariant(key)) {
                // 有缓存：切换（重启后从缓存秒解压，不联网）
                switchDefaultInstance(key)
            } else {
                // 未安装且无缓存：走手动下载确认
                promptDownloadVariant(key)
            }
        })
        parent.addView(box, lp(ViewGroup.LayoutParams.MATCH_PARENT,
            ViewGroup.LayoutParams.WRAP_CONTENT, 8))

        val left = LinearLayout(this)
        left.setOrientation(LinearLayout.VERTICAL)
        box.addView(left, LinearLayout.LayoutParams(0,
            ViewGroup.LayoutParams.WRAP_CONTENT, 1f))
        val n = label(left, 14.5f, INK, true)
        n.setText(name)
        val s = label(left, 11f, MUTED, false)
        s.setText(desc)

        // 「多开」：用 TextView 做纯文字按钮（Button 有系统默认最小高度≈48dp，撑得很大）
        val multi = TextView(this)
        multi.setText("多开")
        multi.setTextSize(12f)
        multi.setTextColor(ACCENT)
        multi.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD))
        multi.setBackground(pressable(CARD, HAIRLINE, 6f))
        multi.setPadding(dp(9f), dp(3f), dp(9f), dp(3f))
        multi.setClickable(true)
        multi.setOnClickListener(View.OnClickListener { showInstanceManager() })
        if (key == "slim") slimMultiBtn = multi else fullMultiBtn = multi

        // 右侧：状态 + 多开按钮横向排在同一行，整体在条目右端
        val right = LinearLayout(this)
        right.setOrientation(LinearLayout.HORIZONTAL)
        right.setGravity(Gravity.CENTER_VERTICAL)
        val state = label(right, 11f, MUTED, false)
        state.setPadding(0, 0, dp(6f), 0)
        right.addView(multi, lp(ViewGroup.LayoutParams.WRAP_CONTENT,
            ViewGroup.LayoutParams.WRAP_CONTENT, 0))
        box.addView(right, lp(ViewGroup.LayoutParams.WRAP_CONTENT,
            ViewGroup.LayoutParams.WRAP_CONTENT, 0))
        return state
    }

    /** 当前激活实例属于哪个版本（slim/full）。多开后不再只看全局变量。 */
    private fun variantActiveByCurrentInstance(): String = RuntimePaths.activeVariant(runtimeBase)

    /** 刷新标题与两个条目的状态文案/颜色。 */
    private fun refreshVariantCard() {
        val now = variantActiveByCurrentInstance()
        val activeId = RuntimePaths.activeId(runtimeBase)
        val instName = activeId?.let { activeInstanceName(it) }
        val nowInstalled = isVariantInstalled(now) || hasCachedVariant(now)
        val isDefault = activeId == "slim" || activeId == "full"
        val displayName = if (isDefault) (if (now == "full") "完整版" else "精简版")
            else (instName ?: (if (now == "full") "完整版" else "精简版")) +
                " · " + (if (now == "full") "完整版" else "精简版")

        // 大标题 + 描述
        envCurrentText?.setText(displayName)
        envDescText?.setText((if (now == "full")
            "约 81MB · 14 个扩展 + 本地模型 + 语音依赖"
            else "约 41MB · 核心功能 + 8 个扩展") +
            (if (!nowInstalled) " · 未下载" else ""))

        // 状态徽章：已停止 / 未下载 / 运行中 / 已就绪
        val stopped = stoppedMark.isFile
        val ready = serverReady || readBootStatus().optInt("ready", 0) == 1
        val (badgeColor, badgeText, badgeBg) = when {
            stopped -> Triple(MUTED, "已停止", blend(MUTED, CARD, 0.86f))
            !nowInstalled -> Triple(WARN, "未下载", blend(WARN, CARD, 0.86f))
            ready -> Triple(OK, "运行中", blend(OK, CARD, 0.86f))
            else -> Triple(ACCENT, "已就绪", blend(ACCENT, CARD, 0.86f))
        }
        envStateText?.setText(badgeText)
        envStateText?.setTextColor(badgeColor)
        // 徽章容器底色 + 圆点色一起换
        envStateBadge?.setBackground(shape(badgeBg, 0, 20f))
        envStateDot?.setBackground(shape(badgeColor, 0, 4f))

        // 兼容旧字段（布局里已无这些条目，均为 null，applyVariantState 内部判空）
        runtimeVariantText?.setText("当前：" + (if (now == "full") "完整版" else "精简版"))
        applyVariantState(slimStateText, now, "slim")
        applyVariantState(fullStateText, now, "full")
        slimMultiBtn?.setVisibility(if (now == "slim") View.VISIBLE else View.GONE)
        fullMultiBtn?.setVisibility(if (now == "full") View.VISIBLE else View.GONE)
    }

    private fun applyVariantState(view: TextView?, now: String, key: String) {
        if (view == null) return
        // 「使用中」必须先真的装了（当前实例目录有 .ready）。
        // 旧逻辑只要 now==key 就显示使用中，而默认激活版就是 slim，
        // 导致两个版本都没下载时精简版仍显示绿色「使用中」——误导用户。
        if (now == key && isVariantInstalled(key)) {
            view.setText("使用中")
            view.setTextColor(OK)
        } else if (isVariantInstalled(key)) {
            view.setText("已装·秒切")
            view.setTextColor(OK)
        } else if (hasCachedVariant(key)) {
            view.setText("已缓存")
            view.setTextColor(ACCENT)
        } else {
            view.setText("需下载")
            view.setTextColor(MUTED)
        }
    }

    /** 目标版本是否已解压安装（各自独立目录里有 .ready），已安装则切换秒进且数据独立。 */
    private fun isVariantInstalled(v: String): Boolean {
        return try {
            val dir = File(runtimeBase, RuntimePaths.dirNameFor(v))
            File(dir, ".ready").isFile
        } catch (t: Throwable) { false }
    }

    /** 目标版本的缓存包是否已存在（存在则切换免下载）。 */
    private fun hasCachedVariant(v: String): Boolean {
        return try { File(filesDir, if (v == "full") "runtime_full.zip" else "runtime_slim.zip").isFile }
        catch (t: Throwable) { false }
    }

    // ---------------- 多开：具名独立实例 ----------------

    /** 单条实例的展示信息。 */
    private data class Inst(val id: String, val name: String, val variant: String, val dir: String)

    private fun allInstances(): List<Inst> {
        val out = ArrayList<Inst>()
        for (row in RuntimePaths.listInstances(runtimeBase)) {
            val p = row.split("\t")
            if (p.size >= 4) out.add(Inst(p[0], p[1], p[2], p[3]))
        }
        return out
    }

    // ---------------- 运行环境目录：点击卡片 → 停服务 → 弹目录 → 切换/新建 → 进入 ----------------

    /**
     * 点击「运行环境」卡片入口：先停止当前正在运行的服务，再弹出环境目录。
     * Node 与首页同进程、native startNode 无独立停止接口——真正停服务 = 杀进程重启，
     * 且本次重启不自动拉起 MainActivity（stoppedMark 标记），从而使状态停在"已停止"。
     * 停服务期间用一个一次性的 open_env_dir 标记：重启后首页自动弹出目录，衔接流程。
     */
    private fun openEnvManager() {
        // 【不再杀进程】此前服务运行中点卡片会 killProcess 重启来"停服务"，但进程被
        // 主动杀掉后系统会自动恢复 task 栈：栈顶若是 MainActivity 就表现为"点卡片进了
        // 酒馆"，alarm 未能及时拉起首页时则表现为"闪退"。这正是"进酒馆或闪退"的根因。
        // 点卡片只做纯 UI：弹出环境目录。切换/新建在目录点选时走 activateInstance——
        // 其重启后会立即拉起服务并 REORDER 回首页，栈被主动理顺，稳定；且切换本身
        // 就会停掉旧服务，无需在点击时额外杀进程。
        showEnvDirectory()
    }

    /**
     * 环境目录面板：列出全部实例供切换，外加新建、停止服务、进入。
     * 每项右侧标注版本与安装状态；当前实例标记 ●。
     */
    private fun showEnvDirectory() {
        val list = allInstances()
        val activeId = RuntimePaths.activeId(runtimeBase)
        val labels = ArrayList<String>()
        val actions = ArrayList<() -> Unit>()

        for (ins in list) {
            val dir = File(runtimeBase, ins.dir)
            val ready = File(dir, ".ready").isFile
            val state = if (ready) "已装·秒切" else if (hasCachedVariant(ins.variant)) "已缓存" else "需下载"
            val ver = if (ins.variant == "full") "完整版" else "精简版"
            val mark = if (ins.id == activeId) "● " else "○ "
            labels.add(mark + ins.name + " · " + ver + "（" + state + "）")
            val target = ins
            actions.add {
                if (target.id == activeId) {
                    toast("当前已是「" + target.name + "」")
                } else {
                    activateInstance(target.id, target.variant)
                }
            }
        }
        labels.add("＋ 新建独立实例（独立数据）")
        actions.add { promptNewInstance() }

        val running = serverReady || readBootStatus().optInt("ready", 0) == 1
        if (running) {
            labels.add("■ 返回首页（服务后台继续）")
            actions.add { stopCurrentService() }
        }
        labels.add("进入酒馆 ›")
        actions.add { doOpenTavern() }

        val msg = if (running)
            "当前：服务在后台运行中。返回首页不会停止服务，Node 继续在后台跑，点「进入酒馆」可立即打开。选择其他环境会加载新环境。各环境数据互不干扰。"
            else
            "当前：服务未运行。选择环境进入，或新建独立实例。各环境角色卡/聊天记录互不干扰。"
        sheet("运行环境目录", msg, labels.toTypedArray(), -1) { which ->
            actions.getOrNull(which)?.invoke()
        }
    }

    /**
     * 目录里的「返回首页（服务后台继续）」——纯 UI 操作，不动进程。
     *
     * 【为什么要重写】Node 与首页同进程、native startNode 阻塞且无独立 stop 接口，
     * 真正停服务只能杀进程；而杀进程 + 重启正是反复出现「前台酒馆 / 闪屏」的根源：
     * 进程被杀后系统自动恢复 task 栈里的 MainActivity（旧 Intent），且重启链路上的
     * maybeAutoStart 又会后台拉起服务，一路竞态防不胜防（前三版一直在打补丁）。
     *
     * 【现在的行为】用户要的只是「退出酒馆界面、停在首页」。既然 MainActivity 本就
     * 在后台静默跑 Node，这里什么都不必重启——只需把首页保持在栈顶并刷新状态即可。
     * 服务继续在后台运行，点「进入酒馆」(doOpenTavern) 秒进。全程不杀进程、不重启，
     * 从根本上消除前台酒馆的可能。
     */
    private fun stopCurrentService() {
        // 只做纯 UI：把首页切回栈顶（若 MainActivity 在前台则被压回后台），刷新状态。
        // 不删 boot_status.json / 不重置 serverReady —— 服务确实还在后台跑，状态应保持"运行中"。
        try {
            val i = Intent(this, HomeActivity::class.java)
            i.addFlags(Intent.FLAG_ACTIVITY_REORDER_TO_FRONT)
            startActivity(i)
        } catch (t: Throwable) {}
        toast("已返回首页，服务在后台继续运行")
        refreshStatus()
    }

    /** 多开入口：列出所有具名实例 + 新增/删除，点选即切换。 */
    private fun showInstanceManager() {
        val list = allInstances()
        val activeId = RuntimePaths.activeId(runtimeBase)
        val labels = ArrayList<String>()
        for (ins in list) {
            val dir = File(runtimeBase, ins.dir)
            val ready = File(dir, ".ready").isFile
            val mark = if (ins.id == activeId) "● " else "○ "
            val state = if (ready) "已装·秒切" else if (hasCachedVariant(ins.variant)) "已缓存" else "需下载"
            val ver = if (ins.variant == "full") "完整" else "精简"
            labels.add(mark + ins.name + "（" + ver + "·" + state + "）")
        }
        labels.add("＋ 新增实例（自定名字，独立数据）")
        if (list.size > 2) labels.add("删除实例…")

        val msg = "每个实例都是独立的 1.19.1，角色卡/聊天记录互不干扰。● 当前使用；切换后请完全退出应用再打开。"
        sheet("多开 · 独立实例", msg, labels.toTypedArray(), -1) { which ->
            if (which < list.size) {
                val ins = list[which]
                if (ins.id == activeId) {
                    toast("「" + ins.name + "」已是当前实例")
                } else {
                    activateInstance(ins.id, ins.variant)
                }
            } else if (which == list.size) {
                promptNewInstance()
            } else {
                promptDeleteInstance(list)
            }
        }
    }

    /** 新增实例：先输名字，再选精简/完整基底。 */
    private fun promptNewInstance() {
        inputSheet("新增独立实例", "给实例起个名字，例如「工作号」「测试服」。\n每个实例有独立的角色卡与聊天记录。",
            "请输入实例名字", "", "下一步") { name ->
            if (name.isEmpty()) { toast("名字不能为空"); return@inputSheet }
            val existing = allInstances().any { it.name == name }
            if (existing) { toast("已有同名实例"); return@inputSheet }
            sheet("选择运行环境", "「" + name + "」基于哪个版本？\n精简约41MB，完整约81MB（含本地模型与语音）。",
                arrayOf("精简版 · 核心+8扩展", "完整版 · 14扩展+本地模型+语音"), -1) { w ->
                val variant = if (w == 1) "full" else "slim"
                val id = RuntimePaths.createInstance(runtimeBase, name, variant)
                if (id == null) { toast("创建失败"); return@sheet }
                activateInstance(id, variant)
            }
        }
    }

    /** 删除实例：只允许删自建实例，默认两版与当前使用中不可删。 */
    private fun promptDeleteInstance(list: List<Inst>) {
        val activeId = RuntimePaths.activeId(runtimeBase)
        val deletable = ArrayList<Inst>()
        for (ins in list) {
            if (ins.id != "slim" && ins.id != "full" && ins.id != activeId) deletable.add(ins)
        }
        if (deletable.isEmpty()) { toast("没有可删除的实例"); return }
        val labels = deletable.map { "删除「" + it.name + "」及其全部数据" }.toTypedArray()
        sheet("删除实例", "不可恢复；默认两版与当前使用中的实例不能删。", labels, -1) { w ->
            val ins = deletable[w]
            val ok = RuntimePaths.deleteInstance(runtimeBase, ins.id)
            toast(if (ok) "已删除「" + ins.name + "」" else "删除失败")
        }
    }

    private fun showVariantPicker() {
        val now = currentVariant()
        val slimTip = if (hasCachedVariant("slim")) "（已缓存·秒切）" else "（需下载）"
        val fullTip = if (hasCachedVariant("full")) "（已缓存·秒切）" else "（需下载）"
        val opts = arrayOf(
            (if (now == "slim") "✓ " else "") + "精简版 · 核心+8扩展 " + slimTip,
            (if (now == "full") "✓ " else "") + "完整版 · 14扩展+本地模型+语音 " + fullTip
        )
        val msg = "切换后需完全退出应用再打开。已缓存的版本可直接使用；未缓存的版本会自动下载。\n角色卡、聊天记录等数据不会丢失。"
        sheet("切换运行环境", msg, opts, -1) { which ->
            val target = if (which == 1) "full" else "slim"
            if (target == now) {
                toast("已经是" + (if (target == "full") "完整版" else "精简版"))
                return@sheet
            }
            switchRuntimeVariant(target)
        }
    }

    /**
     * 激活某个实例：写激活标记 + variant 标记，重置全局启动/下载中转状态。
     * 每个实例有独立目录与 .ready/data，切回已装实例秒进且数据原样在；
     * 绝不删除任何实例目录，数据互不干扰。切实例必然重启进程，安全。
     */
    private fun activateInstance(id: String, variant: String) {
        val v = RuntimePaths.switchInstance(runtimeBase, id)
        if (v == null) { toast("切换失败：实例不存在"); return }
        // 【关键】下载中点切换：先让后台下载线程的回调彻底失效。
        // 否则下载完成后它的 ui.post 会再调一次 restartForSwitch，与本次切换的重启并发：
        // 两个 killProcess + 两个 AlarmManager PendingIntent 互相覆盖 → 进程被杀后拉不起 → 闪退。
        // 切换会 killProcess，下载线程随进程一同终止，无需给它加 cancel 开关。
        downloadCancelled = true
        downloadInProgress = false
        bootPolling = false
        try { File(filesDir, "runtime_variant.txt").writeText(v) } catch (t: Throwable) {}
        // 重置全局启动/下载状态（切实例必然重启进程，安全）
        try { File(runtimeBase, "boot_status.json").delete() } catch (t: Throwable) {}
        try { File(filesDir, "runtime_downloaded.zip").delete() } catch (t: Throwable) {}
        try { File(filesDir, "download_status.json").delete() } catch (t: Throwable) {}
        try { File(filesDir, "runtime_variant_done.txt").delete() } catch (t: Throwable) {}
        // 切换会重启并启动新环境：清掉"已停止"标记，避免重启后被拦在停止态
        try { stoppedMark.delete() } catch (t: Throwable) {}
        val dir = File(runtimeBase, RuntimePaths.activeDirName(runtimeBase) ?: RuntimePaths.dirNameFor(v))
        val installed = File(dir, ".ready").isFile
        val cached = hasCachedVariant(v)
        refreshVariantCard()
        val name = activeInstanceName(id)
        // 【切换不闪退·按服务状态分流】
        // 完全手动模式下，打开 App 只停首页、Node 从未启动、MainActivity 从未拉起。
        // 此时切换只需改好标记文件，下次点「进入酒馆」MainActivity 自然按新目录启动，
        // 根本无需杀进程。旧实现无条件 killProcess + 闹钟拉首页，而主动杀进程后系统
        // 不会恢复 task 栈、全靠闹钟拉起；闹钟一旦被系统延迟/吞掉 App 就消失=闪退。
        // 只有当本进程确实进过酒馆（Node 在跑，旧进程占着端口/旧目录）才必须杀进程换环境。
        val serviceLive = tavernEverLaunched || serverReady || readBootStatus().optInt("ready", 0) == 1
        if (!serviceLive) {
            // 冷切换：不杀进程、不重启。标记已写好，停在首页等用户主动进入。
            statusProgress?.setVisibility(View.GONE)
            statusDot?.setBackground(shape(OK, 0, 5f))
            statusTitle?.setText("已切换 · 点进入启动")
            statusDetail?.setText("已切到「$name」，点「进入酒馆」启动" +
                (if (installed || cached) "新环境" else "并联网下载"))
            enterBtn?.setText("进入酒馆")
            enterHint?.setVisibility(View.GONE)
            toast("已切到「$name」" + if (installed || cached) "，点「进入酒馆」启动" else "，点「进入酒馆」下载并启动")
            // 【切换后自动加载】冷切换：无旧进程要杀，快速后台静默加载新环境（停首页、不弹酒馆）
            maybeAutoLoadAfterSwitch(200)
            return
        }
        // 服务确实在运行：旧 Node 占着旧目录，必须杀进程换环境。
        val tip = name + if (installed) "：已安装，正在切换…"
            else if (cached) "：已有缓存，正在切换…"
            else "：正在重启并联网下载运行环境…"
        toast(tip)
        restartForSwitch()
        // 【切换后自动加载】热切换：等旧 :node 被 STOP_NODE 杀掉后再后台静默加载新环境
        maybeAutoLoadAfterSwitch(900)
    }

    /**
     * 【进程隔离版】切换版本/实例后，只让 :node 进程（MainActivity + Node）自杀。
     *
     * MainActivity 已在 Manifest 声明 android:process=":node"，与本首页（主进程）隔离。
     * 因此这里只需发一个 STOP_NODE 广播给 :node 进程的 NodeStopReceiver，它收到后
     * killProcess(:node 自己的 pid) → 旧 Node + 旧 WebView 一起停掉。
     * 主进程首页全程存活、不杀进程、不闹钟拉起、不恢复 task 栈——
     * 彻底告别过去"杀主进程 → 系统恢复 task 栈 → 前台酒馆/闪退/静默标记竞态"。
     *
     * 用户下次点「进入酒馆」时 doOpenTavern startActivity(MainActivity)，
     * 系统会新建 :node 进程，MainActivity.onCreate 按新 active_instance 目录
     * 检查 .ready（不存在即下载）、启动新 Node、加载 WebView。
     */
    private var restartScheduled = false
    private fun restartForSwitch() {
        // 防抖：切换/下载可能在极短时间内多次走到这里，只允许安排一次。
        if (restartScheduled) return
        restartScheduled = true
        ui.postDelayed({
            try {
                val i = Intent("com.sillytavern.mobile.STOP_NODE")
                i.setPackage(getPackageName())
                sendBroadcast(i)
            } catch (t: Throwable) {
                // 广播失败兜底：让 :node 进程里的 MainActivity 自行 finish
                try {
                    val i = Intent(this, Class.forName("com.sillytavern.mobile.MainActivity"))
                    i.addFlags(Intent.FLAG_ACTIVITY_REORDER_TO_FRONT)
                    i.putExtra("finish_self", true)
                    startActivity(i)
                } catch (t2: Throwable) {}
            }
            // :node 进程自杀后立即解锁防抖（本地状态，无需等进程重启）
            ui.postDelayed({ restartScheduled = false }, 600)
        }, 250)
    }

    /** 版本卡片点精简/完整条目：切到该版本的默认实例（保留老数据目录）。 */
    private fun switchDefaultInstance(target: String) {
        activateInstance(if (target == "full") "full" else "slim", target)
    }

    /** 兼容旧调用点（showVariantPicker）。 */
    private fun switchRuntimeVariant(target: String) = switchDefaultInstance(target)

    /** 手动下载确认：未安装/无缓存的版本点击后弹确认，避免误触消耗流量。 */
    private fun promptDownloadVariant(v: String) {
        val isFull = v == "full"
        val name = if (isFull) "完整版" else "精简版"
        val size = if (isFull) "约 81MB（14扩展+本地模型+语音）" else "约 41MB（8扩展）"
        sheet("下载" + name, "将联网下载" + name + "运行环境，" + size + "。\n下载完成后可直接进入，数据独立保存。",
            arrayOf("下载" + name, "取消"), -1) { w ->
            if (w == 0) startManualDownload(v)
        }
    }

    /**
     * 手动下载指定版本：切到该默认实例 + 写版本标记 + 首页后台线程直接下载。
     * 【为什么不再 startActivity(MainActivity) 触发下载】
     *   旧实现把下载全押在 MainActivity.onCreate 的 extractRuntime→ensureRuntime 上。
     *   当酒馆服务已在后台运行时，startActivity 走 REORDER_TO_FRONT 只复用旧 Activity，
     *   onCreate 根本不重跑 → 下载永不启动；而状态文件又被删掉 → 首页轮询既读不到
     *   "就绪"也读不到"进度"，永远卡在"正在启动"——这正是视频里的现象。
     * 【新实现】首页自己起后台线程调 RuntimeFetcher.ensureRuntime（反射跨 dex），
     *   进度写 download_status.json，由首页轮询实时显示；下载完成后再重启一次，
     *   MainActivity 解压 zip 到独立目录并启动 Node。此时 zip 已就绪，ensureRuntime
     *   秒返回，不会重复下载。全程无杀进程触发下载，避免"点下载闪退"。
     */
    private fun startManualDownload(v: String) {
        // 已有下载在跑：不再起第二个线程（ DOWNLOAD_LOCK 会让它排队，但会重置进度状态造成紊乱）
        if (downloadInProgress) {
            toast("正在下载中，请稍候…")
            return
        }
        val id = if (v == "full") "full" else "slim"
        val name = if (v == "full") "完整版" else "精简版"
        try {
            RuntimePaths.switchInstance(runtimeBase, id)
            File(filesDir, "runtime_variant.txt").writeText(v)
            File(runtimeBase, "runtime_variant.txt").writeText(v)
            // boot_status.json 不删：后台旧服务仍在跑，删了反而让首页读不到就绪状态；
            // 下载期间用 downloadInProgress 守卫忽略它的 HTTP 200，避免误判覆盖进度。
            File(filesDir, "runtime_downloaded.zip").delete()
            File(filesDir, "download_status.json").delete()
            File(filesDir, "runtime_variant_done.txt").delete()
        } catch (t: Throwable) {
            toast("准备下载失败：" + (t.message ?: "")); return
        }
        refreshVariantCard()
        toast("正在下载" + name + "，请稍候…")
        downloadCancelled = false
        downloadInProgress = true
        // 停掉「已运行X分钟·内存XXX」ticker：旧酒馆服务在后台就绪时它会每秒写副标题，
        // 与本下载的进度刷新抢同一行 → 文案来回跳（用户看到的"一直跳"）。
        bootTickerRunning = false
        bootPolling = true
        bootAttempts = 0
        statusDot?.setBackground(shape(WARN, 0, 5f))
        statusTitle?.setText("正在下载" + name + "运行环境")
        statusDetail?.setText("后台下载中，可留在首页查看进度")
        statusProgress?.setVisibility(View.VISIBLE)
        enterBtn?.setText("进入酒馆（下载中…）")
        Thread {
            try {
                val target = File(filesDir, "runtime_downloaded.zip")
                val fetcher = Class.forName("com.sillytavern.mobile.RuntimeFetcher")
                fetcher.getMethod("ensureRuntime", File::class.java).invoke(null, target)
                // 下载成功：停轮询，重启让 MainActivity 解压 + 启动 Node（zip 已就绪，秒过）
                ui.post {
                    if (downloadCancelled) return@post  // 已被切换接管：不覆盖状态、绝不再触发重启
                    bootPolling = false
                    downloadInProgress = false
                    statusTitle?.setText(name + "下载完成")
                    statusDetail?.setText("正在启动酒馆…")
                    toast(name + "下载完成，正在启动")
                    restartForSwitch()
                    // 【切换后自动加载】下载完成即切换：开关开启则后台静默加载新环境（停首页、不弹酒馆）
                    maybeAutoLoadAfterSwitch(900)
                }
            } catch (t: Throwable) {
                val cause = if (t is java.lang.reflect.InvocationTargetException)
                    (t.targetException ?: t) else t
                ui.post {
                    if (downloadCancelled) return@post  // 切换已接管，忽略被中断下载产生的异常
                    bootPolling = false
                    downloadInProgress = false
                    statusProgress?.setVisibility(View.GONE)
                    statusDot?.setBackground(shape(DANGER, 0, 5f))
                    statusTitle?.setText("下载失败")
                    statusDetail?.setText(cause.message ?: "请检查网络后重试")
                    enterBtn?.setText("进入酒馆")
                }
            }
        }.start()
        startBootPolling()
    }

    /** 按 id 取实例显示名。 */
    private fun activeInstanceName(id: String): String {
        val rows = RuntimePaths.listInstances(runtimeBase)
        for (row in rows) {
            val p = row.split("\t")
            if (p.isNotEmpty() && p[0] == id) return if (p.size > 1) p[1] else id
        }
        return id
    }

    private fun refreshStatus() {
        ui.post {
            // 后台启动轮询期间 / 已就绪运行中，状态卡片由后台启动逻辑接管，避免被覆盖
            if (bootPolling || bootTickerRunning || serverReady || readBootStatus().optInt("ready", 0) == 1) return@post
            try {
                val st = parse(bridge!!.status())
                val installed = st.optBoolean("installed", false)
                val data = st.optBoolean("data", false)
                if (installed && data) {
                    enterHint?.setVisibility(View.GONE)
                    statusDot?.setBackground(shape(OK, 0, 5f))
                    statusTitle?.setText("已就绪 · 可进入酒馆")
                    statusDetail?.setText("运行环境已装 · 备份 " + st.optInt("count", 0) + " 个（" + st.optString("size", "0 B") + "）")
                } else if (installed) {
                    enterHint?.setVisibility(View.GONE)
                    statusDot?.setBackground(shape(WARN, 0, 5f))
                    statusTitle?.setText("已安装 · 待首次初始化")
                    statusDetail?.setText("进入酒馆一次后将完成数据初始化")
                } else {
                    statusDot?.setBackground(shape(DANGER, 0, 5f))
                    statusTitle?.setText("尚未下载运行环境")
                    statusDetail?.setText("请在下方「运行环境」选版本并点下载")
                }
            } catch (t: Throwable) {
                statusTitle?.setText("状态未知")
                statusDetail?.setText(t.message ?: "")
            }
        }
    }

    // ---------------- 进入酒馆 ----------------
    private fun buildEnter(root: LinearLayout) {
        enterBtn = primary(root, "进入酒馆", View.OnClickListener { openTavern() })
        val hint = label(root, 12f, MUTED, false)
        hint.setText("首次使用请先在上方「运行环境」选择版本并下载")
        hint.setGravity(Gravity.CENTER_HORIZONTAL)
        enterHint = hint
        // label() 已把 hint 加进 root，这里只改它的 LayoutParams，切勿再 addView（会触发 child already has a parent）。
        hint.setLayoutParams(lp(ViewGroup.LayoutParams.MATCH_PARENT,
            ViewGroup.LayoutParams.WRAP_CONTENT, 8))
    }

    /** 打开 MainActivity：点击立即切到前台（复用后台实例），不做任何等待，避免进入慢。 */
    private var lastEnterClick = 0L
    private fun openTavern() {
        val now = System.currentTimeMillis()
        // 防连点：3 秒内只响应一次。MainActivity 在后台启动过程中被反复 REORDER_TO_FRONT，
        // 会重复触发 onCreate / 抢端口，导致第二次点击闪退。
        if (now - lastEnterClick < 3000) return
        lastEnterClick = now
        // 手动下载模式：当前实例未安装且无缓存时，不拉起 MainActivity（那会触发自动下载），
        // 引导用户先去「运行环境」卡片选版本下载。
        val cur = variantActiveByCurrentInstance()
        val curReady = isVariantInstalled(cur) || hasCachedVariant(cur)
        if (!curReady && !File(filesDir, "pending_download.txt").isFile) {
            toast("请先下载运行环境：在「运行环境」选版本并点下载")
            return
        }
        // 【不再有基于文件时间差的兜底重启】服务不自动启动后，boot_status.json 是上次
        // 的旧文件、active_instance.txt 总比它新，旧的 >5 秒判断会每次点进入都误触发
        // restartForSwitch（杀进程重启），又回到前台酒馆老路，故彻底移除。
        // 切换环境已由 activateInstance 自己在切换时重启进程，无需在进入时补刀。
        doOpenTavern()
    }

    /** 真正把 MainActivity 切到前台（复用后台实例，不重启 Node）。 */
    private fun doOpenTavern() {
        // 标记本进程已拉起过 MainActivity：此后切环境必须杀进程换掉旧 Node。
        tavernEverLaunched = true
        // 用户主动进入：清掉"已停止"标记 + 静默标记文件。
        // 删掉 silent_boot.flag 才是"显示酒馆"的真正信号——onResume 的 SILENT-REVEAL 与
        // onPageFinished 的 SILENT-GATE 都读这个文件，删掉后 WebView 正常挂载到窗口。
        try { stoppedMark.delete() } catch (t: Throwable) {}
        try { File(filesDir, "silent_boot.flag").delete() } catch (t: Throwable) {}
        try {
            val intent = Intent(this, Class.forName("com.sillytavern.mobile.MainActivity"))
            intent.addFlags(Intent.FLAG_ACTIVITY_REORDER_TO_FRONT)
            // [NO-SPLASH] extra 传 true：只让 onCreate 跳过 showLoading 的 ST logo 启动页（图1），
            //   直接进入酒馆界面。它【不】影响 WebView 挂载——那由上面的 silent_boot.flag 文件
            //   控制（已删除），因此点「进入酒馆」不再闪启动画面，直接看到酒馆主界面（图2）。
            //   窗口在 silentBoot 下先透明，showBrowser 开头会恢复不透明，WebView 正常显示。
            intent.putExtra("silent_boot", true)
            startActivity(intent)
        } catch (t: Throwable) {
            toast("启动失败：${t.message}")
        }
    }

    // ================= 后台自动启动 =================
    /**
     * App 打开首页后：只显示状态，绝不自动启动服务。
     * 【完全手动】用户要求"进入不自动启动"——打开 App 进首页时服务不启动，
     * 只有主动点「进入酒馆」(doOpenTavern) 才拉起/显示服务。
     * 下载已改为首页后台线程自行完成（startManualDownload），不依赖拉起 MainActivity，
     * 因此这里可以安全地不再后台启动服务，从根上消除自动进酒馆/闪屏。
     */
    private fun maybeAutoStart() {
        // 停服务后重启的一次性标记：本次不自动拉起服务，状态停在"已停止"，并自动弹出环境目录
        val dirMark = File(filesDir, "open_env_dir.txt")
        if (dirMark.isFile) {
            try { dirMark.delete() } catch (t: Throwable) {}
            statusProgress?.setVisibility(View.GONE)
            statusDot?.setBackground(shape(MUTED, 0, 5f))
            statusTitle?.setText("服务已停止")
            statusDetail?.setText("点下方卡片选择环境或进入酒馆")
            enterBtn?.setText("进入酒馆")
            enterHint?.setVisibility(View.GONE)
            refreshVariantCard()
            ui.postDelayed({ showEnvDirectory() }, 350)
            return
        }
        // 用户主动停止过服务：本次启动不自动拉起 Node，停在"已停止"
        if (stoppedMark.isFile) {
            statusProgress?.setVisibility(View.GONE)
            statusDot?.setBackground(shape(MUTED, 0, 5f))
            statusTitle?.setText("服务已停止")
            statusDetail?.setText("点下方「运行环境」选环境，或点进入酒馆重新启动")
            enterBtn?.setText("进入酒馆")
            enterHint?.setVisibility(View.GONE)
            refreshVariantCard()
            return
        }

        // ===== 【完全手动】进首页不启动服务、不自动进酒馆 =====
        // 用户明确要求"进入不自动启动"：打开 App / 切换 / 下载完成重启后，都只显示状态、
        // 停在首页，绝不提前拉起 MainActivity 跑 Node，也绝不因"直接进入酒馆"开关自动进入。
        // 服务只在用户主动点「进入酒馆」(doOpenTavern) 时才拉起并显示。
        // 下载不依赖本方法：startManualDownload 由首页后台线程自行完成，不受影响。
        // 消费掉一次性下载标记（残留会影响 openTavern 的未就绪拦截判断）。
        try { File(filesDir, "pending_download.txt").delete() } catch (t: Throwable) {}
        // 清掉上次运行残留的 boot_status.json，避免徽章/状态错显"运行中"（本次并未启动服务）。
        // 同时重置本地运行态，refreshStatus 才会按"未启动"正常刷新。
        try { File(runtimeBase, "boot_status.json").delete() } catch (t: Throwable) {}
        bootPolling = false
        bootTickerRunning = false
        serverReady = false

        val cur = variantActiveByCurrentInstance()
        val ready = isVariantInstalled(cur) || hasCachedVariant(cur)
        if (!ready) {
            statusProgress?.setVisibility(View.GONE)
            statusDot?.setBackground(shape(WARN, 0, 5f))
            statusTitle?.setText("尚未下载运行环境")
            statusDetail?.setText("请在下方「运行环境」选择版本并下载")
            enterBtn?.setText("进入酒馆（未下载）")
            enterHint?.setVisibility(View.VISIBLE)
            return
        }
        // 环境已就绪：停在首页，后台静默预热服务与前端（方案B）
        statusProgress?.setVisibility(View.GONE)
        statusDot?.setBackground(shape(OK, 0, 5f))
        statusTitle?.setText("已就绪 · 点进入启动")
        statusDetail?.setText("服务未启动，点下方「进入酒馆」启动并打开")
        enterBtn?.setText("进入酒馆")
        enterHint?.setVisibility(View.GONE)
        refreshVariantCard()
        // [WARM-COLD-START] 消除「第一次进入要等初始化、第二次秒进」：
        //   根因——冷启动首次点「进入酒馆」时 MainActivity 全新启动，WebView 第一次 loadUrl
        //   前端，ST 前端 splash（ST logo + 正在初始化）必然跑一遍；第二次因 :node 进程仍在、
        //   WebView 已加载而秒进。修复——冷启动环境已就绪即在后台静默预热一次：写 silent_boot.flag、
        //   透明 MainActivity + WebView alpha=0，前端 JS 在后台把 splash 跑完，视觉仍停在首页、
        //   不弹酒馆；用户点「进入酒馆」删 flag 后 onResume 恢复 alpha=1，直接显示就绪页。
        //   停止服务(stoppedMark) / 弹目录(dirMark) / 未下载 三个分支已在上方 return，
        //   不会走到这里，因此「停止服务不自动重启、不自动进前台」语义保持不变。
        if (!runtimeLaunched) {
            // [PERF-BOOT] 300ms→60ms：这里的过渡状态无需长等，缩短进入后台预热的启动延迟。
            ui.postDelayed({ try { launchRuntimeBackground() } catch (t: Throwable) {} }, 60)
        }
    }

    /**
     * 后台拉起 MainActivity（跑 Node / 触发下载），随后把首页切回栈顶，并开始轮询进度。
     * 首次下载时 MainActivity 从未启动过，startActivity 必然新建它、onCreate 执行
     * extractRuntime → ensureRuntime 下载，无需杀进程。
     */
    private fun launchRuntimeBackground() {
        // 同一 Activity 实例只拉起一次后台 MainActivity，杜绝重复启动（两次进入）
        if (runtimeLaunched) return
        runtimeLaunched = true
        // 【静默态唯一写入点之一】后台启动必须写 silent_boot.flag。
        // 覆盖所有后台路径：冷启动（开关关）、切换/停止服务重启、下载完成重启。
        // MainActivity 的 onCreate / lambda$showBrowser$10 / onResume / onPageFinished
        // 全部读这一个标记决定"是否把 WebView 挂到前台"，写入后全链路一致静默。
        // 只有用户主动点「进入酒馆」(doOpenTavern) 才删除它。
        try { File(filesDir, "silent_boot.flag").writeText("1") } catch (t: Throwable) {}
        // 后台启动：不删除 boot_status.json。
        // 原因：MainActivity 若在后台复用（进程未被杀），其 onCreate 不会重跑，
        //       删掉状态文件后没有任何一方会重新 markReady，首页会永远卡在「正在启动」——
        //       这正是"有时秒开、有时要等很久"的根源。保留旧状态 + 轮询时 HTTP 探测兜底。
        try { File(filesDir, "download_status.json").delete() } catch (t: Throwable) {}
        statusProgress?.setVisibility(View.GONE)
        statusDot?.setBackground(shape(WARN, 0, 5f))
        statusTitle?.setText("正在启动酒馆")
        statusDetail?.setText("服务在后台启动中，请稍候…")
        enterBtn?.setText("进入酒馆（启动中…）")
        // 拉起 MainActivity（后台跑 Node），随后把首页切回栈顶
        try {
            val i = Intent(this, Class.forName("com.sillytavern.mobile.MainActivity"))
            i.addFlags(Intent.FLAG_ACTIVITY_REORDER_TO_FRONT)
            // [SILENT-BOOT] 后台拉起只为跑 Node，不做任何 UI：MainActivity 读到该标记后
            //   跳过 logo 闪屏 + 透明窗口，杜绝"切版本/后台启动时 logo 闪一下"。
            //   用户主动点「进入酒馆」走 doOpenTavern（不带此标记），仍正常显示 WebView。
            i.putExtra("silent_boot", true)
            startActivity(i)
        } catch (t: Throwable) {
            // 启动失败则恢复常规状态，并允许下次重试拉起
            runtimeLaunched = false
            refreshStatus()
            return
        }
        bootPolling = true
        bootAttempts = 0
        backendReadySince = 0L   // [UI-WARM] 每次后台拉起重置预热等待计时
        // 【进程隔离·防冻结关键】绝不能让 MainActivity 启动后立刻退到后台：
        // MainActivity(:node) 的 Node 在 ST-Bootstrap 线程里启动（解压→startNode→HTTP 轮询），
        // 而保活前台服务要等 Node 就绪后才拉起。若此刻把首页 REORDER 回栈顶，:node 进程会在
        // Node 启动途中退到后台，被 Android 冻结 → Node 卡死 → 首页永远停在"正在启动"，
        // 只有点"进入酒馆"把 MainActivity 切回前台才恢复——这正是用户反复遇到的现象。
        // 修正：让 silent MainActivity 保持前台（窗口透明、不挂 WebView，用户视觉上仍在首页），
        // 直到 startBootPolling 检测到就绪/超时/失败，再由 bringHomeToFront() 把首页切回。
        startBootPolling()
    }

    /**
     * 【切换后自动加载完成】开关开启时，在切换版本/实例完成后于后台静默拉起新环境。
     * 复用 launchRuntimeBackground：写 silent_boot.flag → 后台起 Node + 加载 WebView →
     * 首页切回栈顶 → 轮询就绪。全程停在首页、不自动弹出酒馆，点「进入酒馆」即秒进。
     * @param delayMs 冷切换给 200ms（无旧进程要杀）；热切换/下载完成给 900ms
     *   （等 restartForSwitch 的 STOP_NODE 广播杀掉旧 :node，避免 REORDER_TO_FRONT 复用旧进程加载旧环境）。
     */
    private fun maybeAutoLoadAfterSwitch(delayMs: Long) {
        if (!(prefs?.getBoolean(PREF_AUTO_LOAD_AFTER_SWITCH, false) ?: false)) return
        // 切换必然要加载新环境：重置守卫，允许本次后台拉起（即便此前已拉起过）。
        runtimeLaunched = false
        ui.postDelayed(object : Runnable {
            override fun run() {
                // 期间用户可能已关掉开关，再确认一次
                if (!(prefs?.getBoolean(PREF_AUTO_LOAD_AFTER_SWITCH, false) ?: false)) return
                try { launchRuntimeBackground() } catch (t: Throwable) {}
            }
        }, delayMs)
    }

    /**
     * 把首页切回前台栈顶。用于后台加载结束（就绪/超时/失败）后，结束 silent MainActivity
     * 的前台占位，让用户回到首页操作。此前它必须保持前台，否则 Node 启动途中进程被冻结。
     */
    private fun bringHomeToFront() {
        ui.post {
            try {
                val back = Intent(this, HomeActivity::class.java)
                back.addFlags(Intent.FLAG_ACTIVITY_REORDER_TO_FRONT)
                startActivity(back)
            } catch (t: Throwable) {}
        }
    }

    /** 每 1.5s 探测一次服务是否就绪；首次下载 runtime 可能很久，超时只提示、不误报失败。 */
    private fun startBootPolling() {
        bootHandler.postDelayed(object : Runnable {
            override fun run() {
                if (!bootPolling) return
                bootAttempts++
                val st = readBootStatus()
                // 主动 HTTP 探测兜底：MainActivity 若在后台复用（onCreate 不重跑、状态文件未重写），
                // 仅靠 boot_status.json 会漏判。每轮触发异步探测，读到 200 即视为服务在跑。
                val probePort = st.optInt("port", 8190)
                bridge?.probeAsync(probePort)
                // 下载期间忽略后台仍在跑的旧酒馆服务的就绪信号，否则会被误判为"运行中"，
                // 覆盖掉正在下载的进度提示（表现为点下载后状态乱跳/卡住）。
                val backendReady = !downloadInProgress &&
                    (st.optInt("ready", 0) == 1 || (bridge?.probeReady() == true))
                // [UI-WARM] 把前端预热真正纳入图1「正在启动酒馆」：后端 HTTP 200 只代表 Node 起来，
                //   前端 WebView(silent alpha=0 前台预热) 的 splash 要等 onPageFinished 写完 uiReady=1
                //   才算真正预热完成。图1 状态持续到 uiReady 到达——这样用户看到「运行中」时点进入
                //   必定是已就绪页，不再撞上「正在初始化」。
                //   关键：等待期间绝不 bringHomeToFront——silent MainActivity 必须保持前台，
                //   前端才能全速预热（一退后台 :node 被冻结、onPageFinished 不触发 → uiReady 永不写入）。
                //   超时兜底 8 秒：极端情况（如前端异常未触发 onPageFinished）也放行，避免永久卡图1。
                if (backendReady) {
                    val uiReady = st.optInt("uiReady", 0) == 1
                    if (backendReadySince == 0L) backendReadySince = System.currentTimeMillis()
                    val uiTimedOut = System.currentTimeMillis() - backendReadySince > UI_WARM_TIMEOUT_MS
                    if (!uiReady && !uiTimedOut) {
                        // 后端已起、前端预热中：维持图1「正在启动酒馆」，让 silent MainActivity
                        // 继续前台全速预热前端，首页不抢回、按钮保持「启动中…」。
                        statusDot?.setBackground(shape(WARN, 0, 5f))
                        statusTitle?.setText("正在启动酒馆")
                        statusDetail?.setText("前端正在预热，请稍候…")
                        enterBtn?.setText("进入酒馆（启动中…）")
                        // [PERF-BOOT] 600ms→250ms：预热期加密轮询，uiReady 一到更快切"运行中"，减少感知等待。
                        bootHandler.postDelayed(this, 250)
                    } else {
                        // 前端已真正预热完成（或超时兜底）：切「运行中」并回首页。
                        bootPolling = false
                        serverReady = true
                        statusProgress?.setVisibility(View.GONE)
                        enterHint?.setVisibility(View.GONE)
                        statusDot?.setBackground(shape(OK, 0, 5f))
                        val bootMs = st.optLong("bootMs", 0)
                        statusTitle?.setText(if (bootMs > 0) "运行中（启动用时 " + bootMs + " ms）" else "运行中")
                        statusDetail?.setText(runtimeDetail(st))
                        enterBtn?.setText("进入酒馆")
                        // 用户若在预热等待期已主动点「进入酒馆」(删了 flag 进前台)，不再抢回首页，
                        // 否则把正在看的酒馆顶掉、无谓闪烁。
                        val stillSilent = try { File(filesDir, "silent_boot.flag").isFile } catch (t: Throwable) { false }
                        if (stillSilent) bringHomeToFront()
                        startRuntimeTicker(st)
                    }
                } else {
                    // 后端未就绪：读下载器进度状态，实时显示首次下载百分比
                    val dl = readDownloadStatus()
                    val dlState = dl.optString("state", "")
                    if (dlState == "downloading" || dlState == "merging") {
                        val pct = if (dlState == "merging") 95 else dl.optInt("pct", 0)
                        val done = dl.optLong("done", 0)
                        val total = dl.optLong("total", 1)
                        val mb = done / 1048576.0
                        val totalMb = total / 1048576.0
                        statusDot?.setBackground(shape(WARN, 0, 5f))
                        if (dlState == "merging") {
                            statusTitle?.setText("运行环境下载完成，正在校验…")
                            statusDetail?.setText("即将启动酒馆服务")
                        } else {
                            statusTitle?.setText("首次启动 · 正在下载运行环境 " + pct + "%")
                            statusDetail?.setText(String.format("%.1f / %.1f MB · 2分片×8线程·断点续传", mb, totalMb))
                        }
                        statusProgress?.setText(progressBar(pct) + "  " + pct + "%")
                        statusProgress?.setVisibility(View.VISIBLE)
                        enterBtn?.setText("进入酒馆（下载中 " + pct + "%）")
                        bootHandler.postDelayed(this, 1200)
                    } else if (dlState == "error") {
                        statusProgress?.setVisibility(View.GONE)
                        statusDot?.setBackground(shape(DANGER, 0, 5f))
                        statusTitle?.setText("下载失败")
                        statusDetail?.setText(dl.optString("label", "请检查网络后重试"))
                        enterBtn?.setText("进入酒馆")
                        bootPolling = false
                        bringHomeToFront()
                    } else if (bootAttempts == 40) {
                        // 约 1 分钟仍未就绪且无下载状态：提示可点按钮查看进度
                        statusProgress?.setVisibility(View.GONE)
                        statusDot?.setBackground(shape(WARN, 0, 5f))
                        statusTitle?.setText("仍在后台启动")
                        statusDetail?.setText("首次需联网下载运行环境，可点「进入酒馆」查看进度")
                        enterBtn?.setText("进入酒馆")
                        // 长时间未就绪：结束前台占位，把首页切回让用户可点按钮/重试
                        bringHomeToFront()
                        bootHandler.postDelayed(this, 1500)
                    } else if (bootAttempts >= 400) {
                        // 约 10 分钟兜底停止轮询，避免长期耗电；按钮始终可点
                        bootPolling = false
                        enterBtn?.setText("进入酒馆")
                    } else {
                        bootHandler.postDelayed(this, 1500)
                    }
                }
            }
        }, 1500)
    }

    /**
     * 读取 MainActivity 写的就绪状态文件 boot_status.json。
     * 比 socket 探测可靠：以 Node 服务 HTTP 200 为准，而非端口 LISTEN。
     */
    private fun readBootStatus(): JSONObject {
        try {
            val f = File(runtimeBase, "boot_status.json")
            if (f.isFile()) {
                val txt = f.readText().trim()
                if (txt.isNotEmpty()) {
                    return JSONObject(txt)
                }
            }
        } catch (t: Throwable) {}
        return JSONObject()
    }

    /**
     * 读取下载器写的实时进度（download_status.json 在 getFilesDir()）。
     * 下载器 target 位于 getFilesDir()，首页用自身 filesDir 读同一文件。
     */
    private fun readDownloadStatus(): JSONObject {
        try {
            val f = File(filesDir, "download_status.json")
            if (f.isFile()) {
                val txt = f.readText().trim()
                if (txt.isNotEmpty()) return JSONObject(txt)
            }
        } catch (t: Throwable) {}
        return JSONObject()
    }

    /** 字符进度条：16 格，◆ 为已完成，◇ 为未完成。 */
    private fun progressBar(pct: Int): String {
        val cells = 16
        val filled = (pct * cells / 100).coerceIn(0, cells)
        val sb = StringBuilder()
        for (i in 0 until cells) sb.append(if (i < filled) '◆' else '◇')
        return sb.toString()
    }

    /** 图1副标题：已运行 X 分钟 · 内存 XXX MB / 上限 YYY MB（Node 与 App 同进程，读自身 VmRSS）。 */
    private fun runtimeDetail(st: JSONObject): String {
        val at = st.optLong("at", System.currentTimeMillis())
        val minutes = (System.currentTimeMillis() - at) / 60000
        val used = memoryMb()
        // Node 内存上限在就绪后读一次缓存（--max-old-space-size，改后需重启生效）
        if (nodeHeapMb <= 0) nodeHeapMb = readNodeHeapMb()
        val suffix = if (nodeHeapMb > 0) " / 上限 " + nodeHeapMb + " MB" else ""
        return "已运行 " + minutes + " 分钟 · 内存 " + used + " MB" + suffix
    }

    /** 读当前 Node 内存上限（bootstrap.cjs 的 --max-old-space-size）。 */
    private fun readNodeHeapMb(): Int {
        return try { parse(bridge!!.foxStatus()).optInt("heap", 0) } catch (t: Throwable) { 0 }
    }

    /** 读 /proc/self/status 的 VmRSS（kB→MB），与 dsh-tavern 采集口径一致（同进程）。 */
    private fun memoryMb(): Long {
        return try {
            val lines = File("/proc/self/status").readLines()
            for (line in lines) {
                if (line.startsWith("VmRSS:")) {
                    val parts = line.substringAfter(":").trim().split(Regex("\\s+"))
                    val kb = if (parts.isNotEmpty()) parts[0].toLongOrNull() ?: 0 else 0
                    return kb / 1024
                }
            }
            0
        } catch (t: Throwable) { 0 }
    }

    /** 就绪后每秒刷新「已运行 X 分钟 · 内存 XXX MB」。 */
    private fun startRuntimeTicker(st: JSONObject) {
        if (bootTickerRunning) return
        bootTickerRunning = true
        bootHandler.postDelayed(object : Runnable {
            override fun run() {
                // 下载期间、或轮询正在跑时都不写副标题，避免与下载进度互相覆盖导致文字跳变
                if (!bootTickerRunning || downloadInProgress || bootPolling) return
                try { statusDetail?.setText(runtimeDetail(st)) } catch (t: Throwable) {}
                bootHandler.postDelayed(this, 1000)
            }
        }, 1000)
    }

    // ---------------- 数据管理 ----------------
    private fun buildDataSection(root: LinearLayout) {
        heading(root, "数据管理")
        val c = card(root, 0)
        listRow(c, "导入与导出（备份 / 恢复）", INK) { openBackupMenu() }
        divider(c)
        listRow(c, "扩展管理（强制删除插件）", INK) { openExtensionMenu() }
        divider(c)
        listRow(c, "图片管理（按角色分类）", INK) { openImageMenu() }
    }

    // ---------------- 界面开关 ----------------
    // ---------------- 局域网访问 ----------------
    private fun buildLanSection(root: LinearLayout) {
        heading(root, "局域网访问 (LAN)")
        val c = card(root, 0)
        listRow(c, "局域网设置（开关 / 账号 / 端口）", INK) { openLanMenu() }
    }

    /** 读取 lan-access.json：{enabled,username,password} */
    private fun readLanJson(): JSONObject {
        try {
            val f = File(runtimeBase, "lan-access.json")
            if (f.isFile()) {
                val txt = f.readText().trim()
                if (!txt.isEmpty()) return JSONObject(txt)
            }
        } catch (t: Throwable) {}
        return JSONObject()
    }

    /** 端口存在 MainActivity 的私有 prefs（getPreferences(0) → 文件名 "MainActivity"） */
    private fun readLanPort(): Int {
        return try {
            getSharedPreferences("MainActivity", MODE_PRIVATE).getInt("customPort", 0)
        } catch (t: Throwable) { 0 }
    }

    private fun openLanMenu() {
        val j = readLanJson()
        val enabled = j.optBoolean("enabled", false)
        val user = j.optString("username", "admin")
        val pass = j.optString("password", "")
        val port = readLanPort()

        val box = LinearLayout(this)
        box.setOrientation(LinearLayout.VERTICAL)
        box.setPadding(dp(6f), dp(6f), dp(6f), 0)

        val sw = Switch(this)
        sw.setText("开启局域网访问")
        sw.setTextSize(16f)
        sw.setTextColor(INK)
        sw.setPadding(0, dp(8f), 0, dp(8f))
        sw.setChecked(enabled)
        box.addView(sw, lp(ViewGroup.LayoutParams.MATCH_PARENT,
            ViewGroup.LayoutParams.WRAP_CONTENT, 0))

        val etUser = EditText(this)
        etUser.setHint("用户名（默认 admin）")
        etUser.setText(user)
        etUser.setTextSize(15f)
        etUser.setTextColor(INK)
        box.addView(etUser, lp(ViewGroup.LayoutParams.MATCH_PARENT,
            ViewGroup.LayoutParams.WRAP_CONTENT, 4))

        val etPass = EditText(this)
        etPass.setHint("密码")
        etPass.setText(pass)
        etPass.setTextSize(15f)
        etPass.setTextColor(INK)
        box.addView(etPass, lp(ViewGroup.LayoutParams.MATCH_PARENT,
            ViewGroup.LayoutParams.WRAP_CONTENT, 4))

        val etPort = EditText(this)
        etPort.setHint("端口 1-65535（0=自动随机）")
        etPort.setText(if (port > 0) port.toString() else "")
        etPort.setInputType(InputType.TYPE_CLASS_NUMBER)
        etPort.setTextSize(15f)
        etPort.setTextColor(INK)
        box.addView(etPort, lp(ViewGroup.LayoutParams.MATCH_PARENT,
            ViewGroup.LayoutParams.WRAP_CONTENT, 4))

        val tip = label(box, 12f, MUTED, false)
        tip.setText("账号/开关进入酒馆后即时生效；端口改动需重启应用生效。")
        tip.setPadding(dp(2f), dp(6f), dp(2f), 0)

        val b = AlertDialog.Builder(this)
        b.setTitle("局域网访问 (LAN)")
        b.setView(box)
        b.setPositiveButton("保存", DialogInterface.OnClickListener { _, _ ->
            try {
                val en = sw.isChecked()
                val u = etUser.getText().toString().trim()
                val p = etPass.getText().toString()
                val portRaw = etPort.getText().toString().trim()
                val portNum = if (portRaw.isEmpty()) 0 else portRaw.toInt()
                if (en && (u.isEmpty() || p.isEmpty())) {
                    toast("开启局域网需填写用户名和密码")
                    return@OnClickListener
                }
                if (portNum < 0 || portNum > 65535) {
                    toast("端口须为 0-65535")
                    return@OnClickListener
                }
                val json = "{\"enabled\":" + en + ",\"username\":\"" + esc(u) +
                    "\",\"password\":\"" + esc(p) + "\"}"
                File(runtimeBase, "lan-access.json").writeText(json)
                getSharedPreferences("MainActivity", MODE_PRIVATE)
                    .edit().putInt("customPort", portNum).apply()
                toast("已保存，端口改动需重启应用生效")
            } catch (t: Throwable) { toast("保存失败：${t.message}") }
        })
        b.setNegativeButton("取消", null)
        b.show()
    }

    private fun esc(s: String): String = s.replace("\\", "\\\\").replace("\"", "\\\"")

    // ================= 后台运行（图1） =================
    private var keepAliveText: TextView? = null
    private var batteryBtn: Button? = null

    private fun buildBackgroundSection(root: LinearLayout) {
        heading(root, "后台运行")
        val c = card(root, 0)
        c.setPadding(dp(16f), dp(2f), dp(16f), dp(12f))
        // 【完全手动模式】"打开应用后直接进入酒馆"开关已移除：进首页不自动启动服务，
        // 一律由用户点「进入酒馆」手动启动。外置浏览器开关保留。
        val manualHint = label(c, 12.5f, MUTED, false)
        manualHint.setText("手动模式：打开应用停在首页，点「进入酒馆」才启动服务")
        manualHint.setPadding(0, dp(10f), 0, dp(4f))
        divider(c)
        toggleExternalBrowserPref(c, "启动后打开外置浏览器")
        divider(c)
        toggleWakePref(c, "熄屏后保持运行（防止生成到一半卡住，略增耗电）", "wakelock", true)
        divider(c)
        val kt = label(c, 13f, MUTED, false)
        kt.setPadding(0, dp(10f), 0, 0)
        keepAliveText = kt
        updateKeepAliveText()
        val br = row(c, 10)
        val bb = Button(this)
        bb.setText("允许后台运行")
        bb.setAllCaps(false)
        bb.setStateListAnimator(null)
        bb.setElevation(0f)
        bb.setTextSize(14f)
        bb.setTextColor(ACCENT)
        bb.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD))
        bb.setBackground(pressable(CARD, HAIRLINE, 12f))
        bb.setOnClickListener(View.OnClickListener {
            sheet("允许后台运行",
                "需要把本应用加入系统电池优化白名单，锁屏后酒馆服务才不会被系统停掉。\n点「去设置」将打开系统设置页面。",
                arrayOf("去设置"), -1) { _ ->
                SystemBridge.openBatterySettings(this)
            }
        })
        br.addView(bb, lp(ViewGroup.LayoutParams.MATCH_PARENT, dp(52f), 0))
        batteryBtn = bb
        // 熄屏保活开关默认开：进入首页即按开关状态申请/释放 WakeLock
        applyWakeLockFromPref()
    }

    /** 更新电池优化提示与按钮文案。 */
    private fun updateKeepAliveText() {
        val exempt = SystemBridge.isBatteryExempt(this)
        val base = if (exempt)
            "✓ 已允许后台运行（不受电池优化限制）"
        else
            "⚠ 受电池优化限制：锁屏后可能被系统停掉，建议允许后台运行"
        // 已允许后台运行（不受电池优化限制）时，不再显示 Android 12 子进程清理提示；
        // 仅当仍受电池优化限制时才给出该提示，避免误导已设置好的用户。
        val tip = if (exempt) ""
            else "\nAndroid 12 起系统可能清理应用的后台子进程，酒馆服务被清理后会自动重启。频繁发生时，可在开发者选项里开启「停用子进程限制」。"
        keepAliveText?.setText(base + tip)
        batteryBtn?.setText(if (exempt) "电池优化设置" else "允许后台运行")
    }

    /** 从SharedPrefs读取wakelock开关并申请/释放 WakeLock。 */
    private fun applyWakeLockFromPref() {
        try {
            val on = prefs?.getBoolean("wakelock", true) ?: true
            SystemBridge.setWakeLock(this, on)
        } catch (t: Throwable) {}
    }

    override fun onResume() {
        super.onResume()
        refreshStatus()
        updateKeepAliveText()
    }

    // ================= 高级（图2） =================
    private var advancedVisible = false
    private var advancedBody: LinearLayout? = null
    private var advancedChevron: TextView? = null

    private fun buildAdvancedSection(root: LinearLayout) {
        heading(root, "高级")
        // 可折叠标题行
        val toggle = row(root, 0)
        toggle.setBackground(pressable(CARD, 0, 10f))
        toggle.setPadding(dp(12f), dp(16f), dp(12f), dp(16f))
        val t = label(toggle, 17f, INK, true)
        t.setText("高级")
        t.setLayoutParams(LinearLayout.LayoutParams(0,
            ViewGroup.LayoutParams.WRAP_CONTENT, 1f))
        val chevron = label(toggle, 18f, MUTED, false)
        chevron.setText("⌄")
        advancedChevron = chevron
        toggle.setClickable(true)
        toggle.setOnClickListener(View.OnClickListener {
            advancedVisible = !advancedVisible
            advancedBody?.setVisibility(if (advancedVisible) View.VISIBLE else View.GONE)
            chevron.setText(if (advancedVisible) "⌃" else "⌄")
        })
        val body = LinearLayout(this)
        body.setOrientation(LinearLayout.VERTICAL)
        body.setVisibility(if (advancedVisible) View.VISIBLE else View.GONE)
        val c = card(body, 6)
        c.setPadding(dp(8f), dp(6f), dp(8f), dp(6f))
        advancedItem(c, "救援存档", "不用启动酒馆也能按板块或具体条目导出存档、人物卡、世界书和设置（.zip，不含 API key），流式写盘防内存溢出；程序损坏时支持原始数据兜底。", INK) { openRescueMenu() }
        divider(c)
        advancedItem(c, "修复酒馆", "进不去酒馆、反复退出或更新出错时先试这个：清理更新残留，检查并修好写坏的存档和设置，重新解出程序文件。存档、人物卡和设置都保留。", INK) { confirmRepair() }
        divider(c)
        advancedItem(c, "完全重置", "酒馆文件损坏、无法进入也无法修复时使用：清除全部数据，恢复到刚安装的状态。", DANGER) { confirmFactoryReset() }
        root.addView(body, lp(ViewGroup.LayoutParams.MATCH_PARENT,
            ViewGroup.LayoutParams.WRAP_CONTENT, 0))
        advancedBody = body
    }

    /** 高级卡片单项：标题 + 说明整块都是一个大热区，点任意位置都能触发。 */
    private fun advancedItem(parent: LinearLayout, title: String, hint: String, color: Int, click: () -> Unit) {
        val r = LinearLayout(this)
        r.setOrientation(LinearLayout.VERTICAL)
        r.setPadding(dp(12f), dp(14f), dp(12f), dp(14f))
        r.setBackground(pressable(CARD, 0, 12f))
        r.setClickable(true)
        r.setOnClickListener(View.OnClickListener { click() })
        val head = LinearLayout(this)
        head.setOrientation(LinearLayout.HORIZONTAL)
        head.setGravity(Gravity.CENTER_VERTICAL)
        val t = label(head, 17f, color, false)
        t.setText(title)
        t.setLayoutParams(LinearLayout.LayoutParams(0,
            ViewGroup.LayoutParams.WRAP_CONTENT, 1f))
        label(head, 18f, MUTED, false).setText("\u203A")
        r.addView(head, lp(ViewGroup.LayoutParams.MATCH_PARENT,
            ViewGroup.LayoutParams.WRAP_CONTENT, 0))
        val h = label(r, 12f, MUTED, false)
        h.setText(hint)
        h.setPadding(0, dp(8f), 0, 0)
        parent.addView(r, lp(ViewGroup.LayoutParams.MATCH_PARENT,
            ViewGroup.LayoutParams.WRAP_CONTENT, 0))
    }

    /** 救援存档：选范围 → 流式导出 zip（不含 config.yaml，故不含 API key）。 */
    private fun openRescueMenu() {
        val opts = arrayOf("全部数据（推荐）", "仅角色卡", "仅世界书", "仅聊天", "仅设置/提示词")
        val scopes = arrayOf("all", "cards", "worlds", "chats", "settings")
        sheet("救援存档", "无需启动酒馆，直接把数据导出为 zip（不含 API key）。\n优先保存到 /storage/emulated/0/ST备份/", opts, -1) { which ->
            ui.post {
                try {
                    val r = parse(bridge2()!!.rescue(scopes[which]))
                    val msg = if (r.optBoolean("ok"))
                        "已导出：" + r.optString("where") + "（" + r.optString("sizeText") + "）"
                    else r.optString("msg", "导出失败")
                    showResult("救援存档", msg)
                } catch (t: Throwable) { showResult("救援存档", "导出失败：${t.message}") }
            }
        }
    }

    private fun confirmRepair() {
        sheet("修复酒馆", "会先停止酒馆，然后：\n· 清理下载残留\n· 检查存档、人物卡和设置，损坏文件移到隔离目录（不删除）\n· 检查程序文件完整性\n\n通常一分钟内完成。",
            arrayOf("开始修复"), -1) { _ ->
            ui.post {
                try {
                    val r = parse(bridge2()!!.repair())
                    showResult("修复酒馆", r.optString("msg", "修复完成"))
                } catch (t: Throwable) { showResult("修复酒馆", "修复失败：${t.message}") }
            }
        }
    }

    private fun confirmFactoryReset() {
        sheet("⚠ 完全重置", "将清除全部用户数据（存档、人物卡、世界书、设置、扩展、备份），恢复到刚安装的状态。此操作不可恢复，程序文件会保留。\n\n确定继续？建议先「救援存档」。",
            arrayOf("确定重置"), 0) { _ ->
            // 二次确认
            sheet("再次确认", "真的要清除全部数据吗？这是最后一次确认。",
                arrayOf("清除并重置"), 0) { _ ->
                ui.post {
                    try {
                        val r = parse(bridge2()!!.factoryReset())
                        showResult("完全重置", r.optString("msg", "已重置"))
                        // 清除启动状态标记，下次进入重新初始化
                        try { File(runtimeBase, "boot_status.json").delete() } catch (t: Throwable) {}
                        refreshStatus()
                    } catch (t: Throwable) { showResult("完全重置", "重置失败：${t.message}") }
                }
            }
        }
    }

    private fun bridge2(): HomeBridge? {
        if (runtimeBase == null) return null
        return HomeBridge(runtimeBase)
    }

    private fun buildUiSection(root: LinearLayout) {
        heading(root, "界面开关")
        val c = card(root, 0)
        // 【切换后自动加载】开关：开启后切换版本/实例完成即在后台静默加载新环境，
        //  但仍停在首页、不自动弹出酒馆；点「进入酒馆」秒进。默认关。
        toggleAutoLoadSwitch(c)
        toggleHomeTheme(c)   // 控制首页本身明暗（下方 5 个控制酒馆 WebView）
        togglePref(c, "夜间模式（纯黑）", "night", false)
        togglePref(c, "图片懒加载", "img_lazy", true)
        togglePref(c, "后台省电", "bg_save", true)
        togglePref(c, "长对话防卡顿", "chat_cv", true)
        togglePref(c, "回车发送", "enter_send", true)
    }

    // ---------------- 性能优化 ----------------
    private fun buildOptimizeSection(root: LinearLayout) {
        heading(root, "性能优化")
        val c = card(root, 0)
        listRow(c, "角色并发数", INK) { openConcurrencyMenu() }
        divider(c)
        externalBrowserRow(c)
    }

    /** 外置浏览器启动：整行点击直接用系统浏览器打开酒馆；右侧 ⚙ 设置目标包名。 */
    private fun externalBrowserRow(parent: LinearLayout) {
        val r = row(parent, 0)
        r.setPadding(dp(4f), dp(8f), dp(4f), dp(8f))
        r.setBackground(pressable(CARD, 0, 10f))
        r.setClickable(true)
        r.setOnClickListener(View.OnClickListener { launchExternalNow() })
        val t = label(r, 15f, INK, false)
        t.setText("外置浏览器启动（点击直接跳转）")
        t.setLayoutParams(LinearLayout.LayoutParams(0,
            ViewGroup.LayoutParams.WRAP_CONTENT, 1f))
        val gear = Button(this)
        gear.setText("⚙ 设置包名")
        gear.setAllCaps(false)
        gear.setStateListAnimator(null)
        gear.setElevation(0f)
        gear.setTextSize(13f)
        gear.setTextColor(ACCENT)
        gear.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD))
        gear.setBackground(pressable(CARD, HAIRLINE, 12f))
        gear.setOnClickListener(View.OnClickListener { showBrowserPkgEditor() })
        r.addView(gear, LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
            dp(44f)))
    }

    // ---------------- Foxium ----------------
    private fun buildFoxSection(root: LinearLayout) {
        heading(root, "Foxium 维护")
        val c = card(root, 0)
        listRow(c, "优化与修复工具", INK) { openFoxMenu() }
    }

    private fun buildFooter(root: LinearLayout) {
        // 页脚已按需求移除（不再显示「由源码自构建」）。保留空方法以维持调用结构稳定。
    }

    // ================= 备份 =================
    private fun openBackupMenu() {
        val opts = arrayOf("备份 · 仅数据", "备份 · 数据+配置", "备份 · 完整(含扩展)", "恢复备份", "查看备份列表", "从共享存储导入")
        sheet("导入与导出", "选择要执行的操作", opts, -1) { which ->
            when (which) {
                0 -> doBackup("data")
                1 -> doBackup("data_config")
                2 -> doBackup("full")
                3 -> openRestoreMenu()
                4 -> openBackupList()
                5 -> doImportShared()
            }
        }
    }

    private fun doBackup(mode: String) {
        ui.post {
            try {
                val r = parse(bridge!!.backup(mode))
                val msg = if (r.has("msg")) r.optString("msg") else if (r.optBoolean("ok")) "备份完成" else "备份失败"
                toast(msg)
                refreshStatus()
            } catch (t: Throwable) { toast("备份失败：${t.message}") }
        }
    }

    private fun openBackupList() {
        ui.post {
            try {
                val r = parse(bridge!!.listBackups())
                val items = r.optJSONArray("items")
                val paths = ArrayList<String>()
                val labels = ArrayList<String>()
                if (items != null) {
                    for (i in 0 until items.length()) {
                        val o = items.getJSONObject(i)
                        paths.add(o.optString("path"))
                        labels.add(o.optString("name") + "  (" + o.optString("sizeText") + ", " + o.optString("date") + ")")
                    }
                }
                if (paths.isEmpty()) { toast("暂无备份"); return@post }
                showList("备份列表", labels) { confirmRestore(paths[it]) }
            } catch (t: Throwable) { toast("读取失败：${t.message}") }
        }
    }

    private fun openRestoreMenu() {
        val et = EditText(this)
        et.setHint("备份包完整路径")
        et.setInputType(InputType.TYPE_CLASS_TEXT)
        val b = AlertDialog.Builder(this)
        b.setTitle("恢复备份")
        b.setMessage("恢复会覆盖现有数据，请确认路径正确。建议先备份。")
        b.setView(et)
        b.setPositiveButton("恢复", DialogInterface.OnClickListener { _, _ ->
            confirmRestore(et.getText().toString().trim())
        })
        b.setNegativeButton("取消", null)
        b.show()
    }

    private fun confirmRestore(path: String) {
        if (path.isEmpty()) { toast("路径为空"); return }
        val b = AlertDialog.Builder(this)
        b.setTitle("确认恢复")
        b.setMessage("将用「$path」覆盖当前数据，此操作不可恢复。确定继续？")
        b.setPositiveButton("确定恢复", DialogInterface.OnClickListener { _, _ ->
            ui.post {
                try {
                    val r = parse(bridge!!.restore(path, true))
                    toast(if (r.has("msg")) r.optString("msg") else "恢复完成")
                    refreshStatus()
                } catch (t: Throwable) { toast("恢复失败：${t.message}") }
            }
        })
        b.setNegativeButton("取消", null)
        b.show()
    }

    private fun doImportShared() {
        ui.post {
            val et = EditText(this)
            et.setHint("共享存储备份文件名")
            val b = AlertDialog.Builder(this)
            b.setTitle("从共享存储导入")
            b.setMessage("备份需放在 /storage/emulated/0/ST备份/ 目录")
            b.setView(et)
            b.setPositiveButton("导入", DialogInterface.OnClickListener { _, _ ->
                try {
                    val r = parse(bridge!!.importFromShared(et.getText().toString().trim()))
                    toast(r.optString("msg", ""))
                } catch (t: Throwable) { toast("导入失败：${t.message}") }
            })
            b.setNegativeButton("取消", null)
            b.show()
        }
    }

    // ================= 扩展 =================
    private fun openExtensionMenu() {
        ui.post {
            try {
                val r = parse(bridge!!.listExtensions())
                val items = r.optJSONArray("items")
                // name -> label，按内置/第三方分开
                val builtin = ArrayList<Pair<String, String>>()
                val third = ArrayList<Pair<String, String>>()
                if (items != null) {
                    for (i in 0 until items.length()) {
                        val o = items.getJSONObject(i)
                        val p = Pair(o.optString("name"), o.optString("label"))
                        if (o.optBoolean("thirdParty", false)) third.add(p) else builtin.add(p)
                    }
                }
                if (builtin.isEmpty() && third.isEmpty()) { toast("未发现已安装的扩展"); return@post }
                extensionSheet(builtin, third)
            } catch (t: Throwable) { toast("读取失败：${t.message}") }
        }
    }

    /** 扩展管理：米色自绘弹窗，内置 / 第三方分两组折叠。 */
    private fun extensionSheet(builtin: List<Pair<String, String>>, third: List<Pair<String, String>>) {
        val d = Dialog(this)
        d.setCancelable(true)
        val box = LinearLayout(this)
        box.setOrientation(LinearLayout.VERTICAL)
        box.setBackground(shape(SHEET_BG, HAIRLINE, 20f))
        box.setPadding(dp(18f), dp(18f), dp(18f), dp(12f))

        val t = label(box, 19f, INK, true)
        t.setText("扩展管理")
        val sub = label(box, 12f, MUTED, false)
        // 每个版本/实例是独立目录，扩展各自独立：切换后此处列的就是当前实例自己的扩展
        val curId = RuntimePaths.activeId(runtimeBase)
        val curName = if (curId != null && curId.isNotEmpty()) activeInstanceName(curId) else currentVariant()
        sub.setText("当前：" + curName + "（独立目录）· 点扩展可强制删除（重启生效）· 删除前自动备份。含无开关的内置功能扩展，故比酒馆面板所列更多。")
        sub.setPadding(0, dp(6f), 0, dp(6f))

        val sv = ScrollView(this)
        val list = LinearLayout(this)
        list.setOrientation(LinearLayout.VERTICAL)
        sv.addView(list, ViewGroup.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
            ViewGroup.LayoutParams.WRAP_CONTENT))

        fun addGroup(title: String, data: List<Pair<String, String>>, defaultOpen: Boolean) {
            if (data.isEmpty()) return
            val header = row(list, 4)
            header.setPadding(dp(6f), dp(12f), dp(6f), dp(8f))
            header.setBackground(pressable(CARD, 0, 10f))
            header.setClickable(true)
            val ht = label(header, 15f, ACCENT, true)
            ht.setText(title + "（" + data.size + "）")
            ht.setLayoutParams(LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1f))
            val chevron = label(header, 16f, MUTED, false)
            val body = LinearLayout(this)
            body.setOrientation(LinearLayout.VERTICAL)
            var open = defaultOpen
            fun render() {
                body.removeAllViews()
                chevron.setText(if (open) "⌃" else "⌄")
                body.setVisibility(if (open) View.VISIBLE else View.GONE)
                if (open) for ((name, lb) in data) {
                    val item = label(body, 14f, INK, false)
                    item.setText("• " + lb + "  (" + name + ")")
                    item.setPadding(dp(12f), dp(11f), dp(8f), dp(11f))
                    item.setBackground(pressable(CARD, 0, 8f))
                    item.setClickable(true)
                    item.setOnClickListener(View.OnClickListener {
                        try { d.dismiss() } catch (x: Throwable) {}
                        confirmDeleteExtension(name, lb)
                    })
                }
            }
            render()
            header.setOnClickListener(View.OnClickListener { open = !open; render() })
            // header 由 row(list, 4) 创建时已自动 addView，这里只能改布局参数，不能再 addView
            header.setLayoutParams(lp(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT, 6))
            list.addView(body, lp(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT, 0))
        }

        addGroup("内置扩展", builtin, true)
        addGroup("第三方扩展", third, false)
        box.addView(sv, lp(ViewGroup.LayoutParams.MATCH_PARENT, 0, 8).apply {
            height = try { (getResources().getDisplayMetrics().heightPixels * 0.55f).toInt() }
                     catch (t: Throwable) { dp(360f) }
            weight = 1f
        })

        // 添加扩展入口：输入 zip 直链 + 目录名，下载解压到 third-party
        val add = Button(this)
        add.setText("＋ 添加扩展（zip 直链）")
        add.setAllCaps(false)
        add.setStateListAnimator(null)
        add.setElevation(0f)
        add.setTextSize(15f)
        add.setTextColor(ACCENT)
        add.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD))
        add.setBackground(pressable(CARD, HAIRLINE, 12f))
        add.setOnClickListener(View.OnClickListener {
            try { d.dismiss() } catch (x: Throwable) {}
            promptAddExtension()
        })
        box.addView(add, lp(ViewGroup.LayoutParams.MATCH_PARENT, dp(48f), 10))

        val cancel = Button(this)
        cancel.setText("关闭")
        cancel.setAllCaps(false)
        cancel.setStateListAnimator(null)
        cancel.setElevation(0f)
        cancel.setTextSize(15f)
        cancel.setTextColor(MUTED)
        cancel.setBackground(pressable(CARD, 0, 12f))
        cancel.setOnClickListener(View.OnClickListener { try { d.dismiss() } catch (x: Throwable) {} })
        box.addView(cancel, lp(ViewGroup.LayoutParams.MATCH_PARENT, dp(46f), 10))

        d.setContentView(box)
        try {
            val gd = GradientDrawable()
            gd.setColor(0)
            d.getWindow()?.setBackgroundDrawable(gd)
            d.getWindow()?.setDimAmount(0.45f)
        } catch (x: Throwable) {}
        d.show()
    }

    /** 确认强制删除扩展（米色自绘）。 */
    private fun confirmDeleteExtension(name: String, labelText: String) {
        sheet("强制删除扩展", "确定删除「" + labelText + "」？不可恢复，需重启生效。",
            arrayOf("确认删除"), 0) { _ ->
            ui.post {
                try {
                    val rr = parse(bridge!!.forceDeleteExtension(name))
                    showResult("删除扩展", rr.optString("msg", "已删除"))
                } catch (t: Throwable) { showResult("删除扩展", "删除失败：${t.message}") }
            }
        }
    }

    /** 添加扩展：两步输入（zip 直链 → 目录名），后台线程下载解压，避免卡 UI。 */
    private fun promptAddExtension() {
        inputSheet("添加扩展 · 1/2",
            "粘贴扩展 zip 直链（GitHub / Gitee 仓库的 archive zip 即可，自动识别单层目录）。",
            "https://.../xxx.zip", "", "下一步") { rawUrl ->
            val url = rawUrl.trim()
            if (url.isEmpty()) { toast("地址不能为空"); return@inputSheet }
            inputSheet("添加扩展 · 2/2",
                "给扩展起一个英文目录名（只用字母、数字、横线、下划线），装好后重启生效。",
                "如 my-extension", "", "安装") { rawName ->
                val name = rawName.trim()
                if (name.isEmpty()) { toast("目录名不能为空"); return@inputSheet }
                toast("正在下载并安装扩展…")
                Thread {
                    try {
                        val rr = parse(bridge!!.installExtension(url, name))
                        ui.post {
                            val ok = rr.optBoolean("ok", false)
                            showResult(if (ok) "添加扩展成功" else "添加扩展失败",
                                rr.optString("msg", if (ok) "安装完成" else "安装失败"))
                        }
                    } catch (t: Throwable) {
                        ui.post { showResult("添加扩展失败", "异常：${t.message}") }
                    }
                }.start()
            }
        }
    }

    // ================= 图片 =================
    private fun openImageMenu() {
        ui.post {
            try {
                val r = parse(bridge!!.listImageFolders())
                val arr = r.optJSONArray("items")
                val folders = ArrayList<Triple<String, Int, String>>()
                if (arr != null) {
                    for (i in 0 until arr.length()) {
                        val o = arr.getJSONObject(i)
                        folders.add(Triple(o.optString("name"), o.optInt("count", 0),
                            o.optString("sizeText", "0 B")))
                    }
                }
                imageSheet(folders)
            } catch (t: Throwable) { toast("读取图片目录失败：${t.message}") }
        }
    }

    /** 图片管理：米色自绘弹窗，按角色列文件夹，可单个清空。 */
    private fun imageSheet(folders: List<Triple<String, Int, String>>) {
        val d = Dialog(this)
        d.setCancelable(true)
        val box = LinearLayout(this)
        box.setOrientation(LinearLayout.VERTICAL)
        box.setBackground(shape(SHEET_BG, HAIRLINE, 20f))
        box.setPadding(dp(18f), dp(18f), dp(18f), dp(12f))

        val t = label(box, 19f, INK, true)
        t.setText("图片管理")
        val sub = label(box, 12f, MUTED, false)
        sub.setText("聊天图片按角色分文件夹保存，系统不会自动清理，可在此手动清空")
        sub.setPadding(0, dp(6f), 0, dp(6f))

        val sv = ScrollView(this)
        val list = LinearLayout(this)
        list.setOrientation(LinearLayout.VERTICAL)
        sv.addView(list, ViewGroup.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
            ViewGroup.LayoutParams.WRAP_CONTENT))

        if (folders.isEmpty()) {
            val empty = label(list, 14f, MUTED, false)
            empty.setText("暂无按角色分类的图片文件夹。给角色发图片后会自动生成。")
            empty.setPadding(dp(6f), dp(16f), dp(6f), dp(16f))
        } else {
            for ((name, count, sizeText) in folders) {
                val head = row(list, 8)
                head.setPadding(dp(6f), dp(4f), dp(6f), dp(2f))
                val nt = label(head, 15f, INK, true)
                nt.setText("📁 " + name)
                nt.setLayoutParams(LinearLayout.LayoutParams(0,
                    ViewGroup.LayoutParams.WRAP_CONTENT, 1f))
                val clear = Button(this)
                clear.setText("清空")
                clear.setAllCaps(false)
                clear.setStateListAnimator(null)
                clear.setElevation(0f)
                clear.setTextSize(13f)
                clear.setTextColor(DANGER)
                clear.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD))
                clear.setBackground(pressable(CARD, HAIRLINE, 10f))
                head.addView(clear, LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
                    dp(40f)))
                val meta = label(list, 12f, MUTED, false)
                meta.setText("  " + count + " 张 · " + sizeText)
                meta.setPadding(dp(14f), 0, dp(6f), dp(6f))
                clear.setOnClickListener(View.OnClickListener {
                    try { d.dismiss() } catch (x: Throwable) {}
                    confirmClearImages(name, count)
                })
            }
        }
        box.addView(sv, lp(ViewGroup.LayoutParams.MATCH_PARENT, 0, 8).apply {
            height = try { (getResources().getDisplayMetrics().heightPixels * 0.55f).toInt() }
                     catch (x: Throwable) { dp(360f) }
            weight = 1f
        })

        val refresh = Button(this)
        refresh.setText("刷新列表")
        refresh.setAllCaps(false)
        refresh.setStateListAnimator(null)
        refresh.setElevation(0f)
        refresh.setTextSize(15f)
        refresh.setTextColor(ACCENT)
        refresh.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD))
        refresh.setBackground(pressable(CARD, HAIRLINE, 12f))
        refresh.setOnClickListener(View.OnClickListener {
            try { d.dismiss() } catch (x: Throwable) {}
            openImageMenu()
        })
        box.addView(refresh, lp(ViewGroup.LayoutParams.MATCH_PARENT, dp(46f), 10))

        d.setContentView(box)
        try {
            val gd = GradientDrawable()
            gd.setColor(0)
            d.getWindow()?.setBackgroundDrawable(gd)
            d.getWindow()?.setDimAmount(0.45f)
        } catch (x: Throwable) {}
        d.show()
    }

    /** 确认清空某角色的全部图片（米色自绘）。 */
    private fun confirmClearImages(name: String, count: Int) {
        sheet("清空图片", "确定清空「" + name + "」的 " + count + " 张图片？不可恢复。",
            arrayOf("确认清空"), 0) { _ ->
            ui.post {
                try {
                    val rr = parse(bridge!!.clearImageFolder(name))
                    showResult("清空图片", rr.optString("msg", "已清空"))
                } catch (t: Throwable) { showResult("清空图片", "清空失败：${t.message}") }
            }
        }
    }

    // ================= 并发 =================
    private fun openConcurrencyMenu() {
        ui.post {
            try {
                val cur = parse(bridge!!.getCharConcurrency()).optInt("value", 0)
                val opts = arrayOf("自动（推荐）", "2", "4", "8", "12")
                val vals = intArrayOf(0, 2, 4, 8, 12)
                var sel = 0
                for (i in vals.indices) if (vals[i] == cur) sel = i
                val b = AlertDialog.Builder(this)
                b.setTitle("角色并发数（重启生效）")
                b.setSingleChoiceItems(opts, sel, DialogInterface.OnClickListener { d, which ->
                    try {
                        val r = parse(bridge!!.setCharConcurrency(vals[which]))
                        toast(r.optString("msg", ""))
                    } catch (t: Throwable) { toast("设置失败：${t.message}") }
                    d.dismiss()
                })
                b.setNegativeButton("取消", null)
                b.show()
            } catch (t: Throwable) { toast("读取失败：${t.message}") }
        }
    }

    // ================= 外置浏览器 =================
    /** 当前酒馆地址：从 boot_status.json 读端口，缺省 8190。 */
    private fun currentTavernUrl(): String {
        val port = try { readBootStatus().optInt("port", 8190) } catch (t: Throwable) { 8190 }
        return "http://127.0.0.1:" + port + "/"
    }

    /** 整行点击：立即用系统浏览器打开酒馆（按已设置的包名定向）。 */
    private fun launchExternalNow() {
        ui.post {
            try { bridge!!.setExternalBrowser(true) } catch (t: Throwable) {}
            val url = currentTavernUrl()
            // 点了直接跳转，不弹结果窗（浏览器已打开，用户看得见）；仅失败时用 toast 提示。
            val result = try { parse(bridge!!.openExternalBrowserNow(url)) } catch (t: Throwable) { null }
            val ok = result?.optBoolean("ok", false) ?: false
            if (!ok) toast("打开失败：" + (result?.optString("msg", "未知错误") ?: "桥调用异常"))
        }
    }

    /** ⚙ 设置目标浏览器包名（默认空＝系统默认）。米色自绘弹窗。 */
    private fun showBrowserPkgEditor() {
        ui.post {
            val cur = try { parse(bridge!!.getBrowserPackage()).optString("pkg", "") } catch (t: Throwable) { "" }
            inputSheet("浏览器包名",
                "填写目标浏览器包名后，点「外置浏览器启动」会定向打开它。留空则用系统默认浏览器。",
                "如 com.android.chrome（留空=系统默认）", cur, "保存") { pkg ->
                try {
                    val r = parse(bridge!!.setBrowserPackage(pkg))
                    showResult("浏览器包名", r.optString("msg", "已保存"))
                } catch (t: Throwable) {
                    showResult("浏览器包名", "保存失败：${t.message}")
                }
            }
        }
    }

    // ================= Foxium =================
    private fun openFoxMenu() {
        ui.post {
            val opts = arrayOf(
                "解除聊天文件大小限制 (1024MB)", "爆内存修复（缓存过期扫描）",
                "Node 内存上限 512MB", "Node 内存上限 768MB", "Node 内存上限 1024MB",
                "重置主题 Dark Lite", "清空自定义 CSS", "关闭自动加载聊天", "Gemini3 兼容补丁")
            sheet("Foxium 维护工具", "修改前自动备份原文件，改完需重启应用生效", opts, -1) { which ->
                ui.post {
                    try {
                        val r = when (which) {
                            0 -> parse(bridge!!.foxChatLimit(1024))
                            1 -> parse(bridge!!.foxExpireInterval())
                            2 -> parse(bridge!!.foxHeap(512))
                            3 -> parse(bridge!!.foxHeap(768))
                            4 -> parse(bridge!!.foxHeap(1024))
                            5 -> parse(bridge!!.foxSettings("theme"))
                            6 -> parse(bridge!!.foxSettings("css"))
                            7 -> parse(bridge!!.foxSettings("autoload"))
                            8 -> parse(bridge!!.foxGemini())
                            else -> return@post
                        }
                        showResult("Foxium 维护工具", r.optString("msg", "已应用，重启生效"))
                    } catch (t: Throwable) { showResult("Foxium 维护工具", "操作失败：${t.message}") }
                }
            }
        }
    }

    /** 首页阶段的自带崩溃捕获：把堆栈写到 app 私有目录，方便定位闪退（无需存储权限）。 */
    private fun installCrashLogger() {
        try {
            val prev = Thread.getDefaultUncaughtExceptionHandler()
            Thread.setDefaultUncaughtExceptionHandler { t, e ->
                try {
                    val sw = java.io.StringWriter()
                    val pw = java.io.PrintWriter(sw)
                    e.printStackTrace(pw)
                    pw.flush()
                    val body = "Thread=" + t.name + "\n" + sw.toString() + "\n"
                    // 首选用户指定目录，其次 app 私有 external files，最后共享 Download。
                    // 每个路径都尝试写入（不 break），保证至少有一处落盘。
                    val candidates = ArrayList<String>()
                    candidates.add("/storage/emulated/0/Android/data/com.sillytavern.mobile/home_crash.txt")
                    try {
                        val ef = getExternalFilesDir(null)
                        if (ef != null) candidates.add(File(ef, "home_crash.txt").getAbsolutePath())
                    } catch (ignored: Throwable) {}
                    candidates.add("/storage/emulated/0/Android/data/com.sillytavern.mobile/files/home_crash.txt")
                    candidates.add("/sdcard/Download/home_crash.txt")
                    for (p in candidates) {
                        try {
                            val f = File(p)
                            f.parentFile?.mkdirs()
                            f.writeText(body)
                        } catch (ignored: Throwable) {}
                    }
                } catch (ignored: Throwable) {}
                try { prev?.uncaughtException(t, e) } catch (ignored: Throwable) {}
            }
        } catch (ignored: Throwable) {}
    }

    // ================= 界面开关 =================
    /**
     * 【切换后自动加载完成】开关：纯本地行为开关，不写 WebView flag。
     * 开启后，切换版本/实例完成时会由 maybeAutoLoadAfterSwitch 在后台静默拉起
     * 新环境（复用 launchRuntimeBackground），把 Node + WebView 加载就绪，
     * 但全程停在首页、不自动弹出酒馆；用户点「进入酒馆」即秒进。
     * 默认关闭，保持"切换后不自动启动服务"的既有手动习惯。
     */
    private fun toggleAutoLoadSwitch(parent: LinearLayout) {
        val s = Switch(this)
        s.setText("切换版本后自动加载完成")
        s.setTextSize(15f)
        s.setTextColor(INK)
        s.setPadding(0, dp(10f), 0, dp(10f))
        s.setChecked(prefs?.getBoolean(PREF_AUTO_LOAD_AFTER_SWITCH, false) ?: false)
        val states = arrayOf(intArrayOf(android.R.attr.state_checked), intArrayOf())
        s.setThumbTintList(android.content.res.ColorStateList(states, intArrayOf(ACCENT, 0xffffffff.toInt())))
        s.setOnCheckedChangeListener { _, on ->
            prefs?.edit()?.putBoolean(PREF_AUTO_LOAD_AFTER_SWITCH, on)?.apply()
            toast(if (on) "已开启：切换后将在后台自动加载" else "已关闭：切换后需手动点进入")
        }
        parent.addView(s, lp(ViewGroup.LayoutParams.MATCH_PARENT,
            ViewGroup.LayoutParams.WRAP_CONTENT, 0))
    }

    /** 首页深色模式：只切首页本身的明暗，切换后重建 Activity 应用新色板。 */
    private fun toggleHomeTheme(parent: LinearLayout) {
        val s = Switch(this)
        s.setText("首页深色模式")
        s.setTextSize(15f)
        s.setTextColor(INK)
        s.setPadding(0, dp(10f), 0, dp(10f))
        s.setChecked(prefs?.getBoolean("home_dark", false) ?: false)
        val states = arrayOf(intArrayOf(android.R.attr.state_checked), intArrayOf())
        s.setThumbTintList(android.content.res.ColorStateList(states, intArrayOf(ACCENT, 0xffffffff.toInt())))
        s.setOnCheckedChangeListener { _, on ->
            prefs?.edit()?.putBoolean("home_dark", on)?.apply()
            recreate()   // 重建首页，onCreate 会按新偏好重选色板
        }
        parent.addView(s, lp(ViewGroup.LayoutParams.MATCH_PARENT,
            ViewGroup.LayoutParams.WRAP_CONTENT, 0))
    }

    private fun togglePref(parent: LinearLayout, title: String, key: String, def: Boolean) {
        val s = Switch(this)
        s.setText(title)
        s.setTextSize(15f)
        s.setTextColor(INK)
        s.setPadding(0, dp(10f), 0, dp(10f))
        s.setChecked(prefs?.getBoolean(key, def) ?: def)
        val states = arrayOf(intArrayOf(android.R.attr.state_checked), intArrayOf())
        s.setThumbTintList(android.content.res.ColorStateList(states, intArrayOf(ACCENT, 0xffffffff.toInt())))
        s.setOnCheckedChangeListener { _, on ->
            prefs?.edit()?.putBoolean(key, on)?.apply()
            syncFlagToWeb(key, on)
        }
        parent.addView(s, lp(ViewGroup.LayoutParams.MATCH_PARENT,
            ViewGroup.LayoutParams.WRAP_CONTENT, 0))
    }

    /**
     * 用原生 Switch 的标准用法（用户已确认原生开关能点），仅加大上下 padding 扩大热区。
     * 刻意不使用 setClickable(false)+父行代理那套方案：真机上 focusable 的 Switch 会抢走
     * 触摸却不切换，导致「点开关没反应」。原生 + 大 padding 是最稳的。
     */
    private fun toggleLaunchPref(parent: LinearLayout, title: String, key: String, def: Boolean) {
        val s = Switch(this)
        s.setText(title)
        s.setTextSize(15f)
        s.setTextColor(INK)
        s.setPadding(0, dp(16f), 0, dp(16f))
        s.setChecked(prefs?.getBoolean(key, def) ?: def)
        val states = arrayOf(intArrayOf(android.R.attr.state_checked), intArrayOf())
        s.setThumbTintList(android.content.res.ColorStateList(states, intArrayOf(ACCENT, 0xffffffff.toInt())))
        s.setOnCheckedChangeListener { _, on ->
            prefs?.edit()?.putBoolean(key, on)?.apply()
            // 互斥联动：直接进入酒馆开启 → 关闭「启动后打开外置浏览器」
            if (on && !linkingSwitches) {
                linkingSwitches = true
                try { bridge?.setExternalBrowser(false) } catch (t: Throwable) {}
                extBrowserSwitch?.setChecked(false)
                linkingSwitches = false
            }
        }
        directSwitch = s
        parent.addView(s, lp(ViewGroup.LayoutParams.MATCH_PARENT,
            ViewGroup.LayoutParams.WRAP_CONTENT, 0))
    }

    /**
     * 「启动后打开外置浏览器」开关：状态存标记文件（bridge.setExternalBrowser），
     * 与「直接进入酒馆」互斥——开启时把后者关掉，避免既进内置又开外置。
     */
    private fun toggleExternalBrowserPref(parent: LinearLayout, title: String) {
        val s = Switch(this)
        s.setText(title)
        s.setTextSize(15f)
        s.setTextColor(INK)
        s.setPadding(0, dp(16f), 0, dp(16f))
        val on = try { parse(bridge!!.getExternalBrowser()).optBoolean("on", false) } catch (t: Throwable) { false }
        s.setChecked(on)
        val states = arrayOf(intArrayOf(android.R.attr.state_checked), intArrayOf())
        s.setThumbTintList(android.content.res.ColorStateList(states, intArrayOf(ACCENT, 0xffffffff.toInt())))
        s.setOnCheckedChangeListener { _, checked ->
            if (linkingSwitches) return@setOnCheckedChangeListener
            try { bridge?.setExternalBrowser(checked) } catch (t: Throwable) {}
            // 互斥联动：外置浏览器开启 → 关闭「直接进入酒馆」
            if (checked) {
                linkingSwitches = true
                prefs?.edit()?.putBoolean("auto_enter_tavern", false)?.apply()
                directSwitch?.setChecked(false)
                linkingSwitches = false
            }
        }
        extBrowserSwitch = s
        parent.addView(s, lp(ViewGroup.LayoutParams.MATCH_PARENT,
            ViewGroup.LayoutParams.WRAP_CONTENT, 0))
    }

    /** 熄屏保活开关：写 prefs + 立即申请/释放 WakeLock。原生 + 大热区。 */
    private fun toggleWakePref(parent: LinearLayout, title: String, key: String, def: Boolean) {
        val s = Switch(this)
        s.setText(title)
        s.setTextSize(15f)
        s.setTextColor(INK)
        s.setPadding(0, dp(16f), 0, dp(16f))
        s.setChecked(prefs?.getBoolean(key, def) ?: def)
        val states = arrayOf(intArrayOf(android.R.attr.state_checked), intArrayOf())
        s.setThumbTintList(android.content.res.ColorStateList(states, intArrayOf(ACCENT, 0xffffffff.toInt())))
        s.setOnCheckedChangeListener { _, on ->
            prefs?.edit()?.putBoolean(key, on)?.apply()
            try { SystemBridge.setWakeLock(this, on) } catch (t: Throwable) {}
        }
        parent.addView(s, lp(ViewGroup.LayoutParams.MATCH_PARENT,
            ViewGroup.LayoutParams.WRAP_CONTENT, 0))
    }

    /**
     * 把开关写到标记文件 + 即时重建 public/home_flags.json。
     * 前端 lan_button.js 会定时轮询该 json：这样酒馆服务已在后台跑着时，
     * 首页改开关也能秒级生效，不必完全重启应用（解决"改了没反应"）。
     */
    private fun syncFlagToWeb(key: String, on: Boolean) {
        try {
            val flags = File(activeRuntimeDir(), "home_flags")
            if (!flags.isDirectory()) flags.mkdirs()
            File(flags, "$key.flag").writeText(if (on) "1" else "0")
            // 即时重建前端读取的 json（键名与 bootstrap.cjs 的 map 保持一致）
            val map = arrayOf(
                "night|__st_night", "img_lazy|__st_img_lazy", "bg_save|__st_bg_save",
                "chat_cv|__st_chat_cv", "enter_send|__st_enter_send")
            val sb = StringBuilder("{")
            var first = true
            for (pair in map) {
                val parts = pair.split("|")
                val f = File(flags, parts[0] + ".flag")
                if (!f.isFile()) continue
                val v = try { f.readText().trim() } catch (t: Throwable) { continue }
                if (!first) sb.append(",")
                first = false
                sb.append("\"").append(parts[1]).append("\":\"")
                    .append(if (v == "0") "0" else "1").append("\"")
            }
            sb.append("}")
            val pub = File(activeRuntimeDir(), "public")
            if (pub.isDirectory()) File(pub, "home_flags.json").writeText(sb.toString())
        } catch (t: Throwable) {}
    }

    // ================= UI 辅助 =================
    private fun dp(v: Float): Int = Math.round(v * getResources().getDisplayMetrics().density)

    private fun shape(fill: Int, stroke: Int, radiusDp: Float): GradientDrawable {
        val g = GradientDrawable()
        g.setColor(fill)
        g.setCornerRadius(dp(radiusDp).toFloat())
        if (stroke != 0) g.setStroke(dp(1f), stroke)
        return g
    }

    private fun pressable(fill: Int, stroke: Int, radiusDp: Float): Drawable {
        val s = StateListDrawable()
        s.addState(intArrayOf(android.R.attr.state_pressed), shape(blend(fill, INK, 0.06f), stroke, radiusDp))
        s.addState(intArrayOf(), shape(fill, stroke, radiusDp))
        return s
    }

    private fun blend(a: Int, b: Int, t: Float): Int {
        val r = Math.round(Color.red(a) + (Color.red(b) - Color.red(a)) * t)
        val g = Math.round(Color.green(a) + (Color.green(b) - Color.green(a)) * t)
        val bl = Math.round(Color.blue(a) + (Color.blue(b) - Color.blue(a)) * t)
        return Color.rgb(r, g, bl)
    }

    private fun label(parent: ViewGroup, size: Float, color: Int, bold: Boolean): TextView {
        val t = TextView(this)
        t.setTextSize(size)
        t.setTextColor(color)
        t.setLineSpacing(dp(2f).toFloat(), 1f)
        if (bold) t.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD))
        parent.addView(t)
        return t
    }

    private fun lp(w: Int, h: Int, top: Int): LinearLayout.LayoutParams {
        val p = LinearLayout.LayoutParams(w, h)
        p.topMargin = dp(top.toFloat())
        return p
    }

    private fun card(parent: LinearLayout, top: Int): LinearLayout {
        val c = LinearLayout(this)
        c.setOrientation(LinearLayout.VERTICAL)
        c.setBackground(shape(CARD, HAIRLINE, 16f))
        c.setPadding(dp(16f), dp(14f), dp(16f), dp(14f))
        parent.addView(c, lp(ViewGroup.LayoutParams.MATCH_PARENT,
            ViewGroup.LayoutParams.WRAP_CONTENT, top))
        return c
    }

    private fun heading(parent: LinearLayout, title: String) {
        val t = label(parent, 14f, MUTED, false)
        t.setText(title)
        t.setPadding(dp(4f), dp(22f), 0, dp(8f))
    }

    private fun primary(parent: LinearLayout, text: String, click: View.OnClickListener): Button {
        val b = Button(this)
        b.setText(text)
        b.setAllCaps(false)
        b.setStateListAnimator(null)
        b.setElevation(0f)
        b.setTextSize(17f)
        b.setTextColor(INK)
        b.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD))
        b.setBackground(pressable(CARD, HAIRLINE, 14f))
        b.setOnClickListener(click)
        parent.addView(b, lp(ViewGroup.LayoutParams.MATCH_PARENT, dp(54f), 14))
        return b
    }

    private fun row(parent: LinearLayout, top: Int): LinearLayout {
        val r = LinearLayout(this)
        r.setOrientation(LinearLayout.HORIZONTAL)
        r.setGravity(Gravity.CENTER_VERTICAL)
        parent.addView(r, lp(ViewGroup.LayoutParams.MATCH_PARENT,
            ViewGroup.LayoutParams.WRAP_CONTENT, top))
        return r
    }

    private fun divider(parent: LinearLayout) {
        val v = View(this)
        v.setBackgroundColor(HAIRLINE)
        parent.addView(v, lp(ViewGroup.LayoutParams.MATCH_PARENT, dp(1f), 0))
    }

    private fun listRow(parent: LinearLayout, text: String, color: Int, click: () -> Unit) {
        val r = LinearLayout(this)
        r.setOrientation(LinearLayout.HORIZONTAL)
        r.setGravity(Gravity.CENTER_VERTICAL)
        r.setPadding(dp(4f), 0, dp(4f), 0)
        r.setBackground(pressable(CARD, 0, 10f))
        r.setClickable(true)
        r.setOnClickListener(View.OnClickListener { click() })
        parent.addView(r, lp(ViewGroup.LayoutParams.MATCH_PARENT, dp(50f), 0))
        val t = label(r, 15f, color, false)
        t.setText(text)
        t.setLayoutParams(LinearLayout.LayoutParams(0,
            ViewGroup.LayoutParams.WRAP_CONTENT, 1f))
        label(r, 18f, MUTED, false).setText("\u203A")
    }

    // ================= 自绘弹窗（米色圆角卡片，替代系统白色 AlertDialog） =================
    /**
     * 统一风格弹窗：标题 + 说明 + 若干大按钮选项。整行按钮热区 ≥52dp。
     * onPick 回调传选项下标；dangerIndex>=0 时该项文字标红。
     */
    private fun sheet(title: String, message: String, labels: Array<String>,
                      dangerIndex: Int, onPick: (Int) -> Unit) {
        val d = Dialog(this)
        d.setCancelable(true)
        val box = LinearLayout(this)
        box.setOrientation(LinearLayout.VERTICAL)
        box.setBackground(shape(SHEET_BG, HAIRLINE, 20f))
        box.setPadding(dp(20f), dp(20f), dp(20f), dp(14f))

        val t = label(box, 19f, INK, true)
        t.setText(title)
        if (message.isNotEmpty()) {
            val m = label(box, 13f, MUTED, false)
            m.setText(message)
            m.setPadding(0, dp(10f), 0, dp(4f))
        }
        for (i in labels.indices) {
            val isDanger = i == dangerIndex
            val b = Button(this)
            b.setText(labels[i])
            b.setAllCaps(false)
            b.setStateListAnimator(null)
            b.setElevation(0f)
            b.setTextSize(16f)
            b.setTextColor(if (isDanger) DANGER else INK)
            b.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD))
            b.setBackground(pressable(CARD, HAIRLINE, 12f))
            val idx = i
            b.setOnClickListener(View.OnClickListener {
                try { d.dismiss() } catch (t: Throwable) {}
                onPick(idx)
            })
            box.addView(b, lp(ViewGroup.LayoutParams.MATCH_PARENT, dp(52f), 12))
        }
        val cancel = Button(this)
        cancel.setText("取消")
        cancel.setAllCaps(false)
        cancel.setStateListAnimator(null)
        cancel.setElevation(0f)
        cancel.setTextSize(15f)
        cancel.setTextColor(MUTED)
        cancel.setBackground(pressable(CARD, 0, 12f))
        cancel.setOnClickListener(View.OnClickListener { try { d.dismiss() } catch (t: Throwable) {} })
        box.addView(cancel, lp(ViewGroup.LayoutParams.MATCH_PARENT, dp(46f), 10))

        // 选项多（>5）时套 ScrollView 并限制高度，避免超出屏幕导致按钮被裁掉点不到。
        val content: View
        if (labels.size > 5) {
            val sv = ScrollView(this)
            val maxH = try {
                (getResources().getDisplayMetrics().heightPixels * 0.68f).toInt()
            } catch (t: Throwable) { dp(520f) }
            sv.addView(box, ViewGroup.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT))
            sv.setLayoutParams(ViewGroup.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, maxH))
            content = sv
        } else {
            content = box
        }
        d.setContentView(content)
        try {
            val gd = GradientDrawable()
            gd.setColor(0)
            d.getWindow()?.setBackgroundDrawable(gd)
            d.getWindow()?.setDimAmount(0.45f)
        } catch (t: Throwable) {}
        d.show()
    }

    /** 单按钮的结果提示弹窗（代替一闪而过的 Toast，用户看得清）。 */
    private fun showResult(title: String, message: String) {
        val d = Dialog(this)
        d.setCancelable(true)
        val box = LinearLayout(this)
        box.setOrientation(LinearLayout.VERTICAL)
        box.setBackground(shape(SHEET_BG, HAIRLINE, 20f))
        box.setPadding(dp(20f), dp(20f), dp(20f), dp(16f))
        val t = label(box, 19f, INK, true)
        t.setText(title)
        val m = label(box, 14f, MUTED, false)
        m.setText(message)
        m.setPadding(0, dp(12f), 0, dp(4f))
        val ok = Button(this)
        ok.setText("知道了")
        ok.setAllCaps(false)
        ok.setStateListAnimator(null)
        ok.setElevation(0f)
        ok.setTextSize(16f)
        ok.setTextColor(ACCENT)
        ok.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD))
        ok.setBackground(pressable(CARD, HAIRLINE, 12f))
        ok.setOnClickListener(View.OnClickListener { try { d.dismiss() } catch (t: Throwable) {} })
        box.addView(ok, lp(ViewGroup.LayoutParams.MATCH_PARENT, dp(52f), 16))
        d.setContentView(box)
        try {
            val gd = GradientDrawable()
            gd.setColor(0)
            d.getWindow()?.setBackgroundDrawable(gd)
            d.getWindow()?.setDimAmount(0.45f)
        } catch (t: Throwable) {}
        d.show()
    }

    /**
     * 米色自绘输入弹窗：与首页卡片同款风格（圆角米色 + 橙色主按钮）。
     * 代替系统白色 AlertDialog + 输入框，解决「弹窗不好看」。
     */
    private fun inputSheet(title: String, message: String, hint: String, initial: String,
                           positiveText: String, onSave: (String) -> Unit) {
        val d = Dialog(this)
        d.setCancelable(true)
        val box = LinearLayout(this)
        box.setOrientation(LinearLayout.VERTICAL)
        box.setBackground(shape(SHEET_BG, HAIRLINE, 20f))
        box.setPadding(dp(20f), dp(20f), dp(20f), dp(14f))

        val t = label(box, 19f, INK, true)
        t.setText(title)
        if (message.isNotEmpty()) {
            val m = label(box, 13f, MUTED, false)
            m.setText(message)
            m.setPadding(0, dp(10f), 0, dp(2f))
        }
        val et = EditText(this)
        et.setHint(hint)
        et.setInputType(InputType.TYPE_CLASS_TEXT)
        et.setText(initial)
        et.setTextSize(15f)
        et.setTextColor(INK)
        et.setBackground(pressable(CARD, HAIRLINE, 10f))
        et.setPadding(dp(12f), dp(12f), dp(12f), dp(12f))
        box.addView(et, lp(ViewGroup.LayoutParams.MATCH_PARENT, dp(52f), 14))

        val actions = row(box, 18)
        val cancel = Button(this)
        cancel.setText("取消")
        cancel.setAllCaps(false)
        cancel.setStateListAnimator(null)
        cancel.setElevation(0f)
        cancel.setTextSize(15f)
        cancel.setTextColor(MUTED)
        cancel.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD))
        cancel.setBackground(pressable(CARD, 0, 12f))
        cancel.setOnClickListener(View.OnClickListener { try { d.dismiss() } catch (t: Throwable) {} })
        actions.addView(cancel, LinearLayout.LayoutParams(0, dp(50f), 1f))

        val save = Button(this)
        save.setText(positiveText)
        save.setAllCaps(false)
        save.setStateListAnimator(null)
        save.setElevation(0f)
        save.setTextSize(16f)
        save.setTextColor(0xffffffff.toInt())
        save.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD))
        save.setBackground(pressable(ACCENT, 0, 12f))
        save.setOnClickListener(View.OnClickListener {
            val value = try { et.getText().toString().trim() } catch (t: Throwable) { "" }
            try { d.dismiss() } catch (t: Throwable) {}
            onSave(value)
        })
        val sp = LinearLayout.LayoutParams(0, dp(50f), 1f)
        sp.leftMargin = dp(10f)
        actions.addView(save, sp)

        d.setContentView(box)
        try {
            val gd = GradientDrawable()
            gd.setColor(0)
            d.getWindow()?.setBackgroundDrawable(gd)
            d.getWindow()?.setDimAmount(0.45f)
        } catch (t: Throwable) {}
        d.show()
    }

    private fun showList(title: String, labels: List<String>, click: (Int) -> Unit) {
        val b = AlertDialog.Builder(this)
        b.setTitle(title)
        b.setItems(labels.toTypedArray(), DialogInterface.OnClickListener { _, which -> click(which) })
        b.setNegativeButton("取消", null)
        b.show()
    }

    private fun parse(encoded: String?): JSONObject = try {
        JSONObject(URLDecoder.decode(encoded ?: "", "UTF-8"))
    } catch (t: Throwable) { JSONObject() }

    private fun toast(msg: String) {
        try { Toast.makeText(this, msg, Toast.LENGTH_LONG).show() } catch (t: Throwable) {}
    }
}
