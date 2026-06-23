# Reverse Engineering Status

Updated: 2026-06-18

## Executive Assessment

This project is a high-completeness, rebuildable reverse-engineering workspace for `com.uhf.uhfdemo` / `UHFDemo`.

Estimated completeness by goal:

| Goal | Estimate | Notes |
| --- | ---: | --- |
| Static analysis and handoff | 96% | Project layout, APK metadata, core call chain, generated indexes, and modification anchors are documented. |
| Apktool-level patch and rebuild | 92% | `apktool_project/` rebuilds through Gradle/PowerShell and reverse indexes are reproducible. |
| Java reading and business-flow understanding | 86% | JADX output is broad and business-relevant gaps are mapped to smali ranges. |
| Native/JNI understanding | 72% | JNI boundaries, native method owners, ELF symbols, and keyword strings are mapped; native C/C++ source is not restored. |
| Full Android Studio source restoration | 50% | There is no normal AGP app module and decompiled Java is not a clean source tree. |
| Signed install and real-device validation | 45% | Unsigned APK rebuild is verified; no device install or live RFID validation was performed. |

Overall for the current rebuildable reverse-engineering purpose: **about 94%**.

Important limit: a literal 100% restoration would require vendor Java source, native C/C++ source, signing lineage, and real-device validation. This project now maps the remaining closed boundaries, but it does not recover proprietary source that is absent from the APK.

## Quantified Inventory

| Area | Count / Value |
| --- | --- |
| Java reading files | 1649 |
| Smali files | 3211 |
| Resource files under `apktool_project/res` | 498 |
| Native `.so` files | 14 |
| Generated reverse-index docs | 3 |
| Apktool version | 3.0.1 |
| minSdkVersion | 23 |
| targetSdkVersion | 30 |
| versionName | 1.2.535 |
| versionCode | 1 |

APK hashes:

| File | SHA-256 |
| --- | --- |
| `original_rfid_app.apk` | `C264BB73742922CF34F101FB8CA8F7C6AA756415B65269CEB614300C4021253D` |
| `build/outputs/apk/UHFDemo_rebuilt_unsigned.apk` | `D64AB4E4943CB65A380F7E2AB5415598335CFE37C00AA38B2A3F594523D646C2` |

Note: the rebuilt APK hash is the latest observed hash after a forced Apktool rebuild. Apktool output may change between rebuilds because APK packaging metadata is not guaranteed to be byte-for-byte deterministic.

## Build Status

Verified command:

```powershell
.\build_apk.ps1
```

Observed result:

```text
> Task :apktoolBuild UP-TO-DATE
BUILD SUCCESSFUL
```

The Gradle project is a lightweight wrapper around Apktool. It is not a normal Android Gradle Plugin application module.

Reverse-index generation:

```powershell
.\gradlew.bat reverseIndex
```

Generated indexes:

- `docs/generated/NATIVE_JNI_INDEX.md`
- `docs/generated/DECOMPILE_GAP_INDEX.md`
- `docs/generated/COMPONENT_RESOURCE_DATAFLOW_INDEX.md`
- `docs/BUSINESS_METHOD_RECOVERY.md` for manually summarized smali behavior in business-critical JADX gaps.
- `docs/RM_SERIAL_NATIVE_CHAIN.md` for the RM module path from UI to `/dev/ttyS1:115200` and `libserial_port.so`.

## Confirmed APK Metadata

From `apktool_project/AndroidManifest.xml`:

| Item | Value |
| --- | --- |
| Package | `com.uhf.uhfdemo` |
| Application | `com.uhf.uhfdemo.MyApp` |
| Launcher activity | `com.uhf.uhfdemo.SelectActivity` |
| Main activity | `com.uhf.uhfdemo.MainActivity` |
| Provider | `com.uhf.base.InitProvider` |
| Receiver action | `com.idata.mdm.config.rfidbin` |

Declared permissions include storage, vibrate, overlay, network, and wake lock permissions:

- `WRITE_EXTERNAL_STORAGE`
- `READ_EXTERNAL_STORAGE`
- `MANAGE_EXTERNAL_STORAGE`
- `SYSTEM_ALERT_WINDOW`
- `INTERNET`
- `ACCESS_NETWORK_STATE`
- `WAKE_LOCK`
- `VIBRATE`

## Native Libraries

| ABI | Library | Size | SHA-256 prefix |
| --- | --- | ---: | --- |
| `arm64-v8a` | `libjni_rfid_driver.so` | 112632 | `1C07014F57025BF7` |
| `arm64-v8a` | `libmmkv.so` | 483120 | `9D95A306C261E9C7` |
| `arm64-v8a` | `libModuleAPIJni.so` | 595864 | `CF9B7F7F0EF9A252` |
| `arm64-v8a` | `libserial_port.so` | 9992 | `9003E763CF6B35D3` |
| `arm64-v8a` | `libserialportJni.so` | 8224 | `76768EFA3E85BA9B` |
| `arm64-v8a` | `libUhfSerialPort.so` | 11376 | `FA955123DBD0585C` |
| `armeabi-v7a` | `libjni_rfid_driver.so` | 83636 | `91321F8A505E56D1` |
| `armeabi-v7a` | `libmmkv.so` | 281168 | `37921B1E354AAB41` |
| `armeabi-v7a` | `libModuleAPIJni.so` | 317068 | `9027E002F8EAA164` |
| `armeabi-v7a` | `libserial_port.so` | 13904 | `D837953390209D41` |
| `armeabi-v7a` | `libserialportJni.so` | 5672 | `0582372DC9CE9246` |
| `armeabi-v7a` | `libUhfSerialPort.so` | 7336 | `28054A8AEBF30CB0` |
| `x86` | `libmmkv.so` | 518752 | `E5AF6E0FC9E7BD8E` |
| `x86_64` | `libmmkv.so` | 524312 | `1F4B50EA1EA3269E` |

JNI/native boundary counts:

| Smali class | Native methods |
| --- | ---: |
| `com/uhf/api/cls/JniModuleAPI.smali` | 41 |
| `cn/com/example/rfid/driver/RfidDriver.smali` | 79 |
| `android/serialport/SerialPort.smali` | 2 |
| `com/cyd/serialport/SerialPortControl.smali` | 4 |
| `com/idata/gxwl/device/reader/dal/SerialPort.smali` | 3 |
| `com/idata/gxwl/device/reader/dal/SerialPortJNI.smali` | 5 |
| `idata/cn/pda/serialport/SerialPort.smali` | 22 |

See `docs/generated/NATIVE_JNI_INDEX.md` for loaded-library locations, native method owners, ELF section summaries, symbol counts, and RFID/serial keyword evidence.

Loaded libraries confirmed missing from the APK and likely supplied by device/system images or unused branches include:

- `devapi`
- `irdaSerialPort`
- `SerialPortLib`
- `native-lib`

See `docs/RM_SERIAL_NATIVE_CHAIN.md` for the concrete RM serial chain used by the T2U evidence path.

## Key Evidence

- Module selection is persisted in MMKV and routed through `UHFManager.getUHFImplSigleInstance()`:
  - `java_src/sources/com/uhf/uhfdemo/SelectActivity.java:48`
  - `java_src/sources/com/uhf/uhfdemo/SelectActivity.java:69`
  - `java_src/sources/com/uhf/base/UHFManager.java:73`
- RM module maps to `new RMLib()`:
  - `java_src/sources/com/uhf/base/UHFManager.java:87`
- T2U/T1U-style serial configuration evidence:
  - `java_src/sources/com/uhf/base/UHFManager.java:343`
  - `java_src/sources/com/uhf/base/UHFManager.java:355`
  - `java_src/sources/rm/rfidlib/RMLib.java:754`
  - `java_src/sources/rm/rfidlib/RMLib.java:755`
- RM inventory start/stop:
  - `java_src/sources/rm/rfidlib/RMLib.java:822`
  - `java_src/sources/rm/rfidlib/RMLib.java:835`
- UI inventory start/stop:
  - `java_src/sources/com/uhf/uhfdemo/LeftFragment.java:251`
  - `java_src/sources/com/uhf/uhfdemo/InventoryFragment.java:88`
- Tag buffer polling:
  - `java_src/sources/com/uhf/event/GetRFIDThread.java:84`
  - `java_src/sources/com/uhf/event/GetRFIDThread.java:100`
- Export path and workbook creation:
  - `java_src/sources/com/uhf/uhfdemo/LeftFragment.java:621`
  - `java_src/sources/com/uhf/util/ExcelUtil.java:61`

## Known Gaps

JADX search found 188 total `UnsupportedOperationException` / incomplete-decompile markers. Business-relevant gaps include:

| File | Gap |
| --- | --- |
| `slr/rfidlib/SLRLib.java:861` | `startInventoryTag()` not fully decompiled |
| `slr/rfidlib/SLRLib.java:1238` | `unlockMen(...)` not fully decompiled |
| `rm/rfidlib/RMLib.java:1062` | `readTag(...)` not fully decompiled |
| `rm/rfidlib/RMLib.java:1130` | `killTag(...)` not fully decompiled |
| `rm/rfidlib/RMTestLib.java:1068` | `readTag(...)` not fully decompiled |
| `rm/rfidlib/RMTestLib.java:1151` | `killTag(...)` not fully decompiled |
| `com/uhf/util/ExcelUtil.java:114` | `writeObjListToExcel(...)` not fully decompiled |
| `com/uhf/setting/PoweFrequencyFragment.java:470` | `onClick(...)` not fully decompiled |

For these methods, use `apktool_project/smali/` as the source of truth.

See `docs/generated/DECOMPILE_GAP_INDEX.md` for smali method ranges and invoke/string samples for every `Method not decompiled` marker.

See `docs/BUSINESS_METHOD_RECOVERY.md` for manually recovered summaries of the highest-value business gaps:

- `SLRLib.startInventoryTag()`
- `SLRLib.unlockMen(...)`
- `RMLib.readTag(...)`
- `RMLib.killTag(...)`
- `RMTestLib.readTag(...)`
- `RMTestLib.killTag(...)`
- `ExcelUtil.writeObjListToExcel(...)`
- `PoweFrequencyFragment.onClick(View)`

## Component and Resource Coverage

See `docs/generated/COMPONENT_RESOURCE_DATAFLOW_INDEX.md` for:

- Manifest component inventory.
- Permission list.
- Layout-to-class map.
- String resource counts.
- High-frequency `R.id` references.
- External IO, broadcast, scanner, storage/export, and network-string evidence.

## Recommended Next Steps

1. If improving static completeness further, disassemble `libModuleAPIJni.so` and `libjni_rfid_driver.so` with a native analysis tool and map exported JNI symbols.
2. If preparing for test installation, add a signing workflow and document package replacement constraints.
3. If changing behavior, patch the smallest possible smali method and rebuild immediately after each change.
4. If touching export or inventory logic, compare the Java reading source with the corresponding smali before editing.
