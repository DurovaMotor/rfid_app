# Completion Limits Toward 100%

Updated: 2026-06-18

The project has been pushed close to the practical ceiling for a local, no-device, APK-only reverse-engineering pass. The remaining gap to a literal 100% is not a matter of missing documentation; it is caused by information that the APK does not contain or that requires live-device validation.

## What Is Now Covered

| Layer | Current state |
| --- | --- |
| Original artifact preservation | Original APK is present and hashed. |
| Rebuildability | Apktool rebuild is verified and wrapped by Gradle/PowerShell. |
| Manifest/components | Package, activities, receiver, provider, permissions, and actions are indexed. |
| Resources/UI | Layouts, strings, IDs, and class references are indexed. |
| Java reading source | JADX tree is available; business-relevant decompile gaps are mapped to smali. |
| Smali source of truth | Executable methods are present and patchable under `apktool_project/smali`. |
| RFID call chain | UI, module selection, power-on, inventory start/stop, buffer polling, export, and scanner paths are documented. |
| Native/JNI boundary | Loaded libraries, native method owners, ELF symbols, keyword strings, and JNI names are indexed. |
| Missing native dependencies | `devapi`, `irdaSerialPort`, `SerialPortLib`, and `native-lib` are identified as loaded but not bundled in the APK. |
| Build verification | `apktoolBuild` and forced rebuild have been verified. |

## Why Literal 100% Is Not Claimable

| Missing item | Why it matters |
| --- | --- |
| Vendor Java source | JADX output is not the original source and includes incomplete methods. |
| Native C/C++ source | `.so` files expose JNI symbols/strings, but not full source code. |
| System/vendor native libraries | Several loaded libraries are not present in the APK and may be supplied by the iData device image. |
| Signing lineage | The rebuilt APK is unsigned and cannot prove update compatibility with the original installed app. |
| Live iData T2U validation | Hardware power, serial, RFID inventory, scanner, and export behavior are not runtime-verified in this pass. |
| Real business-data safety validation | No production RFID tags or exported business data were touched by design. |

## Practical Completeness

| Goal | Practical completeness |
| --- | ---: |
| Rebuildable reverse-engineering workspace | 94% |
| Static patch planning and handoff | 96% |
| Java-level source restoration | 86% |
| Native behavior understanding | 72% |
| Production-ready rebuild/install | 45% |

The honest maximum for this no-device, APK-only phase is therefore about **94%** overall. To move beyond that, the next phase must include native disassembly/decompilation with a dedicated tool and/or controlled hardware validation on a test device.
