# ⚠️ 这里不是构建真源

本目录的 Java/Kotlin 源码**仅供阅读参考**，不参与当前 APK 的构建。

当前交付的 `SillyBar-srcpick.apk` 由 `home-srcpick/` 下的 **smali** 直接打包
（`build-srcpick.sh` → apktool），与这里的 Java 是两套独立代码。

- 改动本目录的 `.java` / `.kt` **不会**进入产物。
- 要真正改功能，请改 `home-srcpick/smali_classes*/` 下对应的 `.smali`。
- 为保持一致，改 smali 时可顺手同步这里的 Java，但产物只认 smali。

参见仓库根目录 README 的「源码真源说明」。
