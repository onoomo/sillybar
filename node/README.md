# libnode.so 版本存档

本目录保存三个 Node 运行时的 arm64-v8a `libnode.so` 产物，用于对比与回溯。

| 文件 | 版本 | strip 后大小 | MD5 | 状态 |
|---|---|---|---|---|
| `libnode-18.20.4-current.so` | 18.20.4（官方预编译，当前 APK 在用） | 49,522,248 B（47.2 MB） | `7e85e967fcfb6907d14f16513521bab1` | ✅ 当前采用 |
| `libnode-18.20.4-slim.so` | 18.20.4（从零交叉编译 + 裁剪） | 49,982,824 B（47.7 MB） | `389fcab79485e5aed35bc7cf9fa5a4eb` | ❌ 大 1%，未采用 |
| `libnode-22.9.0-slim.so` | 22.9.0（从零交叉编译 + 裁剪） | 72,292,728 B（69 MB） | `90d6d1c69ff14e19611528cf72294018` | ❌ 大 46%，未采用 |

## 裁剪内容

从零编译版（18/22 slim）关闭了：`--without-inspector`、`--without-node-snapshot`、
`--without-report`、`--without-corepack`、`--without-npm`、`--with-intl=none`（无 ICU），
并尝试关 WASM/object_print（`v8_enable_webassembly=0`，实测对体积几乎无影响）。均用 NDK r26d 交叉编译、
`llvm-strip --strip-unneeded` 去符号。

## 验证结论

- **三个文件都含 `node::Start` 符号**，JNI 桥接层（`libst-node.so`）唯一依赖此符号，技术上都能被加载。
- **ABI**：18 两版均为 `NODE_MODULE_VERSION=108`，与当前 APK 一致；22 版为 127。
- **瘦身失败**：V8 版本代差（22 更大）+ WASM 裁剪开关失效，抵消了 inspector 裁剪省下的量。
  当前官方预编译的 18.20.4 so 已是更优解（版本对、ABI 对、体积更小、no-ICU 补丁链完整）。
- **当前 APK 保持不变**，未替换任何 so。

## 兼容补丁提示

当前 APK 的 `bootstrap.cjs`（标记 `ST-NOICU-3`）内含针对 Node 18 + no-ICU 的兼容补丁
（Unicode 属性转义正则、TextDecoder fatal 选项等）。若要换用其它 so，需保持
`18.20.4 + no-ICU` 配置，否则这些补丁的前提不成立。
