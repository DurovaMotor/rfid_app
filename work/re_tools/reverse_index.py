from __future__ import annotations

import re
import struct
import xml.etree.ElementTree as ET
from collections import Counter, defaultdict
from pathlib import Path


ROOT = Path(__file__).resolve().parents[2]
JAVA_ROOT = ROOT / "java_src" / "sources"
SMALI_ROOT = ROOT / "apktool_project" / "smali"
RES_ROOT = ROOT / "apktool_project" / "res"
LIB_ROOT = ROOT / "apktool_project" / "lib"
DOC_ROOT = ROOT / "docs" / "generated"

KEYWORDS = [
    "JNI",
    "Java_",
    "rfid",
    "RFID",
    "UHF",
    "Uhf",
    "serial",
    "Serial",
    "tty",
    "/dev/",
    "baud",
    "Uart",
    "UART",
    "Inventory",
    "INVENTORY",
    "HSURM",
    "IDATA",
    "EPC",
    "GEN2",
    "ISO",
    "power",
    "Power",
    "GPIO",
    "Module",
]

BUSINESS_GAPS = {
    "slr.rfidlib.SLRLib.startInventoryTag",
    "slr.rfidlib.SLRLib.unlockMen",
    "rm.rfidlib.RMLib.readTag",
    "rm.rfidlib.RMLib.killTag",
    "rm.rfidlib.RMTestLib.readTag",
    "rm.rfidlib.RMTestLib.killTag",
    "com.uhf.util.ExcelUtil.writeObjListToExcel",
    "com.uhf.setting.PoweFrequencyFragment.onClick",
}


def rel(path: Path) -> str:
    return path.relative_to(ROOT).as_posix()


def read_text(path: Path) -> str:
    return path.read_text(encoding="utf-8", errors="replace")


def iter_files(root: Path, suffix: str):
    if root.exists():
        yield from root.rglob(f"*{suffix}")


def md_table(headers, rows):
    out = []
    out.append("| " + " | ".join(headers) + " |")
    out.append("| " + " | ".join(["---"] * len(headers)) + " |")
    for row in rows:
        out.append("| " + " | ".join(str(cell).replace("\n", "<br>") for cell in row) + " |")
    return "\n".join(out)


def extract_ascii_strings(data: bytes, min_len: int = 4):
    strings = []
    cur = []
    for b in data:
        if 32 <= b <= 126:
            cur.append(chr(b))
        else:
            if len(cur) >= min_len:
                strings.append("".join(cur))
            cur = []
    if len(cur) >= min_len:
        strings.append("".join(cur))
    return strings


def parse_elf_symbols(path: Path):
    data = path.read_bytes()
    if len(data) < 64 or data[:4] != b"\x7fELF":
        return [], []

    elf_class = data[4]
    endian = "<" if data[5] == 1 else ">"
    if elf_class == 1:
        hdr = struct.unpack_from(endian + "HHIIIIIHHHHHH", data, 16)
        e_shoff, e_shentsize, e_shnum, e_shstrndx = hdr[5], hdr[10], hdr[11], hdr[12]
        sh_fmt = endian + "IIIIIIIIII"
        sym_size = 16
    elif elf_class == 2:
        hdr = struct.unpack_from(endian + "HHIQQQIHHHHHH", data, 16)
        e_shoff, e_shentsize, e_shnum, e_shstrndx = hdr[5], hdr[10], hdr[11], hdr[12]
        sh_fmt = endian + "IIQQQQIIQQ"
        sym_size = 24
    else:
        return [], []

    sections = []
    for i in range(e_shnum):
        off = e_shoff + i * e_shentsize
        if off + e_shentsize > len(data):
            break
        fields = struct.unpack_from(sh_fmt, data, off)
        if elf_class == 1:
            name, typ, flags, addr, offset, size, link, info, addralign, entsize = fields
        else:
            name, typ, flags, addr, offset, size, link, info, addralign, entsize = fields
        sections.append(
            {
                "name_off": name,
                "type": typ,
                "offset": offset,
                "size": size,
                "link": link,
                "entsize": entsize,
            }
        )

    if e_shstrndx < len(sections):
        shstr = sections[e_shstrndx]
        shstr_data = data[shstr["offset"] : shstr["offset"] + shstr["size"]]
        for sec in sections:
            noff = sec["name_off"]
            end = shstr_data.find(b"\x00", noff)
            if end >= 0:
                sec["name"] = shstr_data[noff:end].decode("utf-8", errors="replace")
            else:
                sec["name"] = ""
    else:
        for sec in sections:
            sec["name"] = ""

    symbols = []
    section_names = [s["name"] for s in sections]
    for sec in sections:
        if sec["type"] not in (2, 11):  # SHT_SYMTAB, SHT_DYNSYM
            continue
        if not (0 <= sec["link"] < len(sections)):
            continue
        str_sec = sections[sec["link"]]
        str_data = data[str_sec["offset"] : str_sec["offset"] + str_sec["size"]]
        entsize = sec["entsize"] or sym_size
        count = sec["size"] // entsize if entsize else 0
        for i in range(count):
            off = sec["offset"] + i * entsize
            if off + entsize > len(data):
                continue
            if elf_class == 1:
                st_name, st_value, st_size, st_info, st_other, st_shndx = struct.unpack_from(
                    endian + "IIIBBH", data, off
                )
            else:
                st_name, st_info, st_other, st_shndx, st_value, st_size = struct.unpack_from(
                    endian + "IBBHQQ", data, off
                )
            end = str_data.find(b"\x00", st_name)
            if st_name and end >= 0:
                name = str_data[st_name:end].decode("utf-8", errors="replace")
                if name:
                    symbols.append(name)
    return section_names, sorted(set(symbols))


def analyze_native():
    java_loads = []
    smali_loads = []
    native_methods = []

    load_re = re.compile(r"System\.loadLibrary\(\"([^\"]+)\"\)")
    java_native_re = re.compile(r"\b(native)\b.*?\s+([A-Za-z0-9_$]+)\s*\(")

    for path in iter_files(JAVA_ROOT, ".java"):
        text = read_text(path)
        for match in load_re.finditer(text):
            line = text[: match.start()].count("\n") + 1
            java_loads.append((match.group(1), rel(path), line))
        for match in java_native_re.finditer(text):
            line = text[: match.start()].count("\n") + 1
            native_methods.append((rel(path), line, match.group(2), "java"))

    for path in iter_files(SMALI_ROOT, ".smali"):
        lines = read_text(path).splitlines()
        for idx, line in enumerate(lines):
            if "System;->loadLibrary" in line:
                lib = ""
                for prev in reversed(lines[max(0, idx - 6) : idx]):
                    m = re.search(r'const-string \S+, "([^"]+)"', prev)
                    if m:
                        lib = m.group(1)
                        break
                smali_loads.append((lib or "(unknown)", rel(path), idx + 1))
            if ".method" in line and " native " in f" {line} ":
                m = re.search(r"\.method .+? ([^(\s]+)\(", line)
                name = m.group(1) if m else "(unknown)"
                native_methods.append((rel(path), idx + 1, name, "smali"))

    so_by_name = defaultdict(list)
    for so in sorted(LIB_ROOT.rglob("*.so")) if LIB_ROOT.exists() else []:
        so_by_name[so.name].append(so)

    def loaded_library_availability(lib_name: str):
        if not lib_name or lib_name == "(unknown)":
            return "(unknown)", "(unknown)"
        expected = f"lib{lib_name}.so"
        matches = so_by_name.get(expected, [])
        if not matches:
            return "missing from APK", expected
        abis = sorted({p.parent.name for p in matches})
        return "present in APK", ", ".join(abis)

    so_rows = []
    keyword_rows = []
    for so in sorted(LIB_ROOT.rglob("*.so")) if LIB_ROOT.exists() else []:
        data = so.read_bytes()
        sections, symbols = parse_elf_symbols(so)
        strings = extract_ascii_strings(data)
        interesting_symbols = [s for s in symbols if any(k in s for k in KEYWORDS)]
        interesting_strings = [s for s in strings if any(k in s for k in KEYWORDS)]
        so_rows.append(
            [
                rel(so),
                len(data),
                len(symbols),
                len(interesting_symbols),
                len(interesting_strings),
                ", ".join(sections[:8]) if sections else "(section parse failed)",
            ]
        )
        samples = sorted(set(interesting_symbols[:30] + interesting_strings[:30]))
        keyword_rows.append([rel(so), "<br>".join(samples[:40]) if samples else "(none found)"])

    owner_counts = Counter(row[0] for row in native_methods)
    owner_rows = [[owner, count] for owner, count in owner_counts.most_common()]

    raw_load_rows = sorted(set(java_loads + smali_loads))
    load_rows = []
    for lib, file, line in raw_load_rows:
        status, abis = loaded_library_availability(lib)
        load_rows.append([lib, status, abis, file, line])

    missing_libs = []
    for lib in sorted({row[0] for row in raw_load_rows if row[0] and row[0] != "(unknown)"}):
        status, expected_or_abis = loaded_library_availability(lib)
        if status == "missing from APK":
            refs = [f"{file}:{line}" for l2, file, line in raw_load_rows if l2 == lib]
            missing_libs.append([lib, expected_or_abis, "<br>".join(refs)])

    native_sample_rows = sorted(native_methods, key=lambda x: (x[0], x[1]))

    out = []
    out.append("# Native JNI Index\n")
    out.append("Generated from Java, smali, and ELF files. No device interaction was performed.\n")
    out.append("## Loaded Libraries\n")
    out.append(md_table(["Library", "APK status", "ABI / expected file", "File", "Line"], load_rows))
    out.append("\n## Loaded Libraries Missing From APK\n")
    out.append(md_table(["loadLibrary name", "Expected APK file", "References"], missing_libs) if missing_libs else "(none)")
    out.append("\n## Native Method Owners\n")
    out.append(md_table(["Owner", "Native method count"], owner_rows))
    out.append("\n## ELF Summary\n")
    out.append(
        md_table(
            ["Library path", "Bytes", "Symbol count", "Keyword symbols", "Keyword strings", "First sections"],
            so_rows,
        )
    )
    out.append("\n## High-Value Native Methods\n")
    high = [
        row
        for row in native_sample_rows
        if any(k.lower() in row[2].lower() for k in ["rfid", "tag", "uart", "reader", "inventory", "power", "gpio", "serial", "open", "close", "read", "write", "kill", "lock"])
    ]
    out.append(md_table(["File", "Line", "Method", "Source"], high[:220]))
    out.append("\n## Native Symbol/String Evidence\n")
    out.append(md_table(["Library path", "Keyword evidence sample"], keyword_rows))
    out.append(
        "\n## Remaining Native Gap\n\n"
        "The JNI boundary is mapped, but native C/C++ source is not recovered. "
        "A true 100% source restoration would require vendor source or deeper manual disassembly/decompilation "
        "of `libModuleAPIJni.so`, `libjni_rfid_driver.so`, and serial bridge libraries.\n"
    )
    (DOC_ROOT / "NATIVE_JNI_INDEX.md").write_text("\n".join(out), encoding="utf-8")


def find_smali_method(class_name: str, method_name: str):
    path = SMALI_ROOT / (class_name.replace(".", "/") + ".smali")
    if not path.exists():
        return None
    lines = read_text(path).splitlines()
    starts = []
    for idx, line in enumerate(lines):
        if line.startswith(".method") and re.search(rf"\b{re.escape(method_name)}\(", line):
            starts.append(idx)
    ranges = []
    for start in starts:
        end = start
        invokes = []
        constants = []
        for idx in range(start, len(lines)):
            if idx > start and lines[idx].startswith(".end method"):
                end = idx
                break
            if "invoke-" in lines[idx]:
                invokes.append(lines[idx].strip())
            m = re.search(r'const-string \S+, "([^"]+)"', lines[idx])
            if m:
                constants.append(m.group(1))
        ranges.append(
            {
                "path": path,
                "start": start + 1,
                "end": end + 1,
                "invokes": invokes,
                "constants": constants,
                "signature": lines[start].strip(),
            }
        )
    return ranges


def analyze_gaps():
    markers = []
    for path in iter_files(JAVA_ROOT, ".java"):
        text = read_text(path)
        for i, line in enumerate(text.splitlines(), start=1):
            if "Method not decompiled:" in line or "UnsupportedOperationException" in line:
                markers.append((rel(path), i, line.strip()))

    pkg_counts = Counter()
    for file, _, _ in markers:
        parts = file.split("/")
        if "sources" in parts:
            idx = parts.index("sources") + 1
            pkg_counts["/".join(parts[idx : idx + 2])] += 1
        else:
            pkg_counts[parts[0]] += 1

    method_re = re.compile(r"Method not decompiled: ([\w.$]+)\(")
    rows = []
    business_rows = []
    seen_methods = set()
    for file, line, text in markers:
        m = method_re.search(text)
        method_full = m.group(1) if m else ""
        if not method_full:
            continue
        if method_full in seen_methods:
            continue
        seen_methods.add(method_full)
        class_name, method_name = method_full.rsplit(".", 1)
        smali_ranges = find_smali_method(class_name, method_name) or []
        if smali_ranges:
            anchors = "<br>".join(
                f"{rel(r['path'])}:{r['start']}-{r['end']} `{r['signature']}`" for r in smali_ranges
            )
            call_sample = []
            const_sample = []
            for r in smali_ranges:
                call_sample.extend(r["invokes"][:8])
                const_sample.extend(r["constants"][:8])
            row = [
                method_full,
                f"{file}:{line}",
                anchors,
                "<br>".join(call_sample[:12]) or "(none)",
                "<br>".join(sorted(set(const_sample))[:12]) or "(none)",
            ]
        else:
            row = [method_full, f"{file}:{line}", "(not found)", "(not found)", "(not found)"]
        rows.append(row)
        if method_full in BUSINESS_GAPS:
            business_rows.append(row)

    out = []
    out.append("# Decompile Gap Index\n")
    out.append("Generated from JADX reading source and Apktool smali. Smali is the source of truth for these gaps.\n")
    out.append(f"Total incomplete/unsupported markers found: **{len(markers)}**.\n")
    out.append("## Markers By Package\n")
    out.append(md_table(["Package area", "Marker count"], pkg_counts.most_common()))
    out.append("\n## Business-Relevant Gaps\n")
    out.append(
        md_table(
            ["Method", "JADX marker", "Smali anchor", "Invoke sample", "String constants sample"],
            business_rows,
        )
    )
    out.append("\n## All Methods With `Method not decompiled` Markers\n")
    out.append(md_table(["Method", "JADX marker", "Smali anchor", "Invoke sample", "String constants sample"], rows))
    out.append(
        "\n## Interpretation\n\n"
        "These entries do not block APK rebuilds because `apktool_project/smali` contains the executable representation. "
        "They do reduce Java-source readability. For behavior changes, inspect and patch the listed smali method ranges.\n"
    )
    (DOC_ROOT / "DECOMPILE_GAP_INDEX.md").write_text("\n".join(out), encoding="utf-8")


def android_name(elem, attr):
    ns = "{http://schemas.android.com/apk/res/android}"
    return elem.attrib.get(ns + attr) or elem.attrib.get(attr) or ""


def analyze_components():
    manifest = ROOT / "apktool_project" / "AndroidManifest.xml"
    permissions = []
    components = []
    if manifest.exists():
        tree = ET.parse(manifest)
        root = tree.getroot()
        package = root.attrib.get("package", "")
        for perm in root.findall("uses-permission"):
            permissions.append(android_name(perm, "name"))
        app = root.find("application")
        if app is not None:
            for tag in ["activity", "receiver", "provider", "service"]:
                for elem in app.findall(tag):
                    name = android_name(elem, "name")
                    exported = android_name(elem, "exported")
                    actions = []
                    for action in elem.findall("./intent-filter/action"):
                        actions.append(android_name(action, "name"))
                    components.append([tag, name, exported or "(default)", ", ".join(actions) or "(none)"])
    else:
        package = ""

    layout_uses = defaultdict(set)
    id_uses = Counter()
    for path in iter_files(JAVA_ROOT, ".java"):
        text = read_text(path)
        class_match = re.search(r"(?:public\s+)?class\s+([A-Za-z0-9_$]+)", text)
        clazz = class_match.group(1) if class_match else rel(path)
        for layout in re.findall(r"R\.layout\.([A-Za-z0-9_]+)", text):
            layout_uses[layout].add(clazz)
        for rid in re.findall(r"R\.id\.([A-Za-z0-9_]+)", text):
            id_uses[rid] += 1

    layout_rows = []
    for layout_path in sorted((RES_ROOT / "layout").glob("*.xml")) if (RES_ROOT / "layout").exists() else []:
        name = layout_path.stem
        layout_rows.append([name, rel(layout_path), ", ".join(sorted(layout_uses.get(name, []))) or "(no direct R.layout use found)"])

    string_counts = []
    for values_path in sorted(RES_ROOT.glob("values*/strings.xml")) if RES_ROOT.exists() else []:
        text = read_text(values_path)
        count = len(re.findall(r"<string\b", text))
        string_counts.append([rel(values_path), count])

    external_hits = []
    patterns = [
        "Environment.getExternalStorageDirectory",
        "/sdcard",
        "/Export",
        "http://",
        "https://",
        "sendBroadcast",
        "registerReceiver",
        "IDataManager",
        "openScan",
        "closeScan",
        "com.idata.mdm.config.rfidbin",
    ]
    for path in list(iter_files(JAVA_ROOT, ".java")) + list(iter_files(SMALI_ROOT, ".smali")):
        text = read_text(path)
        for pat in patterns:
            idx = text.find(pat)
            if idx >= 0:
                line = text[:idx].count("\n") + 1
                external_hits.append([pat, rel(path), line])

    out = []
    out.append("# Component Resource Dataflow Index\n")
    out.append("Generated from Manifest, Java, smali, and resources. No device interaction was performed.\n")
    out.append(f"Manifest package: `{package}`\n")
    out.append("## Permissions\n")
    out.append("\n".join(f"- `{p}`" for p in permissions) or "(none)")
    out.append("\n## Components\n")
    out.append(md_table(["Type", "Name", "Exported", "Actions"], components))
    out.append("\n## Layout To Class Map\n")
    out.append(md_table(["Layout", "File", "Java classes referencing it"], layout_rows))
    out.append("\n## String Resource Counts\n")
    out.append(md_table(["File", "String count"], string_counts))
    out.append("\n## Most Referenced IDs In Java\n")
    out.append(md_table(["R.id name", "Reference count"], id_uses.most_common(80)))
    out.append("\n## External IO / Broadcast / Scanner Evidence\n")
    out.append(md_table(["Pattern", "File", "Line"], external_hits[:240]))
    out.append(
        "\n## Interpretation\n\n"
        "The visible application surface is small: module selection, main inventory/settings screens, one exported receiver, "
        "and one provider. External data flow is primarily storage export, barcode scanner access through iData APIs, "
        "and RFID firmware/config broadcast handling. No live network endpoint was confirmed by this static pass, "
        "despite INTERNET permission being declared.\n"
    )
    (DOC_ROOT / "COMPONENT_RESOURCE_DATAFLOW_INDEX.md").write_text("\n".join(out), encoding="utf-8")


def main():
    DOC_ROOT.mkdir(parents=True, exist_ok=True)
    analyze_native()
    analyze_gaps()
    analyze_components()


if __name__ == "__main__":
    main()
