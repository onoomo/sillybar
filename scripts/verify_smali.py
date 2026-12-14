#!/usr/bin/env python3
"""
Smali 静态校验器 —— 在打包前拦截三类曾导致线上崩溃的问题：

1) IllegalAccessError：跨类访问了非 public 的字段/方法。
   典型症状：Caused by: java.lang.IllegalAccessError:
             Tried to access field ...HomeActivity.settingsVisible from class ...$Click
2) IncompatibleClassChangeError：invoke-direct 指向了 virtual 方法，
   或 invoke-virtual 指向了 private/static/构造方法。
   典型症状：The method '...foldSave(String,boolean)' was expected to be of type
             direct but instead was found to be of type virtual.
3) VerifyError（Imprecise Constant）：方法体内用 const/new-instance 把常量
   写入了"参数寄存器"，恰好覆盖到用 pN 引用的参数。编译期（dexlib2）能过，
   但运行时 verifier 拒绝加载类。
   典型症状：java.lang.VerifyError: Verifier rejected class ...:
             tried to get class from non-reference register v3 (type=Imprecise Constant)
   例：static maskKey(String) 声明 .locals 3 时 p0=v3，若方法体写 const/16 v3
   就把参数寄存器覆盖成了常量。
   规则：方法内出现 pN 引用，且对底层寄存器 v(locals+N) 做 const/new-instance
   写入，则判定覆盖参数寄存器（含 wide 参数 J/D 或 .registers 声明的方法跳过，
   避免寄存器别名偏移误报）。

原理：解析 home-srcpick/ 下全部 *.smali，先收集每个类"自己定义"的
字段/方法的访问标志，再逐条核对跨类字段访问、invoke 指令类型，
并核对方法内 const 写入是否覆盖 pN 参数寄存器。
只检查本工程内定义的成员（对 android.* / java.* 等外部类一律跳过）。

退出码：0 = 通过；1 = 发现问题（构建脚本会据此中止）。
"""
import re
import sys
from pathlib import Path

# 访问标志位（dex access flags）
ACC_STATIC = 0x0008
ACC_PRIVATE = 0x0002
ACC_PUBLIC = 0x0001
ACC_CONSTRUCTOR = 0x10000

FIELD_ACCESS = {
    "public": ACC_PUBLIC, "private": ACC_PRIVATE, "protected": 0x0004,
    "static": ACC_STATIC, "final": 0x0010, "volatile": 0x0040,
    "transient": 0x0080, "synthetic": 0x1000, "enum": 0x4000,
}
METHOD_ACCESS = {
    "public": ACC_PUBLIC, "private": ACC_PRIVATE, "protected": 0x0004,
    "static": ACC_STATIC, "final": 0x0010, "synchronized": 0x0020,
    "bridge": 0x0040, "varargs": 0x0080, "native": 0x0100,
    "abstract": 0x0400, "strictfp": 0x0800, "synthetic": 0x1000,
    "constructor": ACC_CONSTRUCTOR, "declared-synchronized": 0x0020,
}


def parse_flags(tokens, table):
    flags = 0
    for t in tokens:
        flags |= table.get(t, 0)
    return flags


def check_param_clobber(f, lines):
    """第三条规则：检测 const/new-instance 写入覆盖 pN 参数寄存器。返回错误列表。"""
    method_hdr = re.compile(r"^\s*\.method\s+(.*?\s)?([^\s(]+)(\([^\s)]*\)[^\s]+)")
    locals_decl = re.compile(r"^\s*\.locals\s+(\d+)")
    p_ref = re.compile(r"\bp(\d+)\b")
    const_def = re.compile(
        r"^\s*(const(?:/[a-z0-9]+)?|const-string(?:/jumbo)?|const-class|new-instance)\s+v(\d+)\s*,"
    )

    errs = []
    in_method = False
    sig = ""
    nloc = None
    skip = False            # 含 wide 参数或 .registers -> 跳过
    has_locals = False
    p_used = set()
    const_v = set()
    start_line = 0

    def flush():
        if not in_method or nloc is None or skip or not has_locals:
            return
        for pn in p_used:
            if (nloc + pn) in const_v:
                errs.append(
                    f"{f}:{start_line} {sig} 中 const/new-instance 写入 v{nloc + pn} "
                    f"覆盖了参数 p{pn} (.locals {nloc}) -> 运行时 VerifyError Imprecise Constant"
                )
                break

    for i, line in enumerate(lines, 1):
        hm = method_hdr.match(line)
        if hm:
            flush()
            in_method = True
            sig = hm.group(2) + hm.group(3)
            inside = sig[sig.index("(") + 1:sig.index(")")]
            skip = ("J" in inside or "D" in inside)
            nloc = None
            has_locals = False
            p_used = set()
            const_v = set()
            start_line = i
            continue
        if line.strip().startswith(".end method"):
            flush()
            in_method = False
            continue
        if not in_method:
            continue
        if line.strip().startswith(".registers"):
            skip = True
        lm = locals_decl.match(line)
        if lm:
            nloc = int(lm.group(1))
            has_locals = True
        cm = const_def.match(line)
        if cm:
            const_v.add(int(cm.group(2)))
        for pm in p_ref.finditer(line):
            p_used.add(int(pm.group(1)))
    flush()
    return errs


def main():
    roots = sys.argv[1:] or ["home-srcpick"]
    files = []
    for root in roots:
        base = Path(root)
        if not base.is_dir():
            print(f"[verify] 目录不存在: {root}", file=sys.stderr)
            return 1
        files.extend(base.rglob("*.smali"))
    if not files:
        print("[verify] 未找到任何 smali 文件", file=sys.stderr)
        return 1

    # class -> (set of (fieldName:type) private flags)
    fields = {}
    # class -> dict(memberKey -> is_virtual)
    methods = {}

    field_def = re.compile(r"^\s*\.field\s+(.*?)\s+([^\s:]+):([^\s=]+)")
    # 捕获完整方法签名：name(params)return，用完整签名做 key 才能区分重载
    method_def = re.compile(r"^\s*\.method\s+(.*?)\s+([^\s(]+)(\([^\s]+\)\S+)")
    class_def = re.compile(r"^\s*\.class\s+")

    # 先扫描：收集定义
    for f in files:
        text = f.read_text(encoding="utf-8", errors="replace")
        cur = None
        for line in text.splitlines():
            m = class_def.match(line)
            if m:
                # 取 .class 行的最后一个 token 作为类名
                cur = line.split()[-1]
                fields.setdefault(cur, {})
                methods.setdefault(cur, {})
                continue
            m = field_def.match(line)
            if m and cur:
                access = parse_flags(m.group(1).split(), FIELD_ACCESS)
                key = m.group(2) + ":" + m.group(3)
                fields[cur][key] = access
                continue
            m = method_def.match(line)
            if m and cur:
                access = parse_flags(m.group(1).split(), METHOD_ACCESS)
                name = m.group(2)
                # 完整签名做 key：name + (params)return
                key = name + m.group(3)
                is_virtual = not (access & ACC_PRIVATE) and not (access & ACC_STATIC) \
                    and not (access & ACC_CONSTRUCTOR) and not name.startswith("<")
                methods[cur][key] = is_virtual

    # 再扫描：核对引用
    # invoke-direct {..}, Lcom/X;->m(..)V    /  invoke-virtual ...
    invoke_re = re.compile(
        r"invoke-(direct|virtual|super|interface)\s+\{[^}]*\},\s*"
        r"(L[^;]+;)->([^\s(]+)(\([^\s]+\)\S+)"
    )
    # iget/iput/sget/sput vN, LX;->field:Type
    field_ref_re = re.compile(
        r"\b(i?[gs]et(?:-object|-wide|-char|-short)?)\s+[^,]+,\s*"
        r"(L[^;]+;)->([^\s:]+):"
    )

    errors = []
    invoke_checked = 0
    field_checked = 0
    reg_checked = 0

    for f in files:
        text = f.read_text(encoding="utf-8", errors="replace")
        lines = text.splitlines()
        cur = None
        for ln, line in enumerate(lines, 1):
            if class_def.match(line):
                cur = line.split()[-1]
                continue
            m = invoke_re.search(line)
            if m and cur:
                kind, target_cls, method = m.group(1), m.group(2), m.group(3) + m.group(4)
                if target_cls in methods and method in methods[target_cls]:
                    is_virtual = methods[target_cls][method]
                    invoke_checked += 1
                    if kind == "direct" and is_virtual:
                        errors.append(f"{f}:{ln} invoke-direct 指向 virtual 方法: "
                                      f"{target_cls}->{method} (应改 invoke-virtual)")
                    elif kind in ("virtual", "super", "interface") and not is_virtual:
                        errors.append(f"{f}:{ln} invoke-{kind} 指向 private/static/构造方法: "
                                      f"{target_cls}->{method} (应改 invoke-direct)")
            m = field_ref_re.search(line)
            if m and cur:
                op, target_cls, fname = m.group(1), m.group(2), m.group(3)
                if target_cls in fields and target_cls != cur:
                    for key, acc in fields[target_cls].items():
                        if key.split(":")[0] == fname and (acc & ACC_PRIVATE):
                            field_checked += 1
                            errors.append(f"{f}:{ln} 跨类访问 private 字段: "
                                          f"{cur} -[{op}]-> {target_cls}->{fname} (字段须改 public)")
                            break
        errors.extend(check_param_clobber(f, lines))
        reg_checked += 1

    print(f"[verify] 扫描 {len(files)} 个 smali 文件, "
          f"核对 {invoke_checked} 处跨类方法调用, {field_checked} 处跨类字段访问, "
          f"{reg_checked} 个文件参数寄存器检查")
    if errors:
        print(f"[verify] 发现 {len(errors)} 个问题:", file=sys.stderr)
        for e in errors:
            print("  - " + e, file=sys.stderr)
        return 1
    print("[verify] 通过: 未发现 IllegalAccessError / IncompatibleClassChangeError / VerifyError 隐患")
    return 0


if __name__ == "__main__":
    sys.exit(main())
