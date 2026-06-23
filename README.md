# iData T2U UHFDemo RFID App Reverse Engineering Project

This directory contains the decompiled and rebuildable Android RFID inventory app:

- Package: `com.uhf.uhfdemo`
- App name: `UHFDemo`
- Target device context: iData T2U
- Confirmed RFID serial evidence: `/dev/ttyS1:115200`

The project is intended for static analysis, compatibility assessment, and carefully scoped secondary development. Do not install to a device or send real business data unless explicitly requested.

## Project Layout

- `original_rfid_app.apk`: original APK pulled from the device.
- `apktool_project/`: Apktool project containing `AndroidManifest.xml`, `res/`, `smali/`, `lib/`, and `apktool.yml`. This is the authoritative rebuild input.
- `java_src/`: JADX Java reading source. Useful for understanding classes, methods, and business flow, but not a directly compilable Android source project.
- `tools/apktool_3.0.1.jar`: bundled Apktool used for rebuilds.
- `build.gradle` / `settings.gradle`: lightweight Gradle shell for Android Studio and command-line rebuilds.
- `build_apk.ps1`: PowerShell build entrypoint.
- `build/outputs/apk/UHFDemo_rebuilt_unsigned.apk`: rebuilt unsigned APK output.
- `docs/`: reverse-engineering status, call-chain notes, and patch anchors.
- `docs/generated/`: generated native/JNI, decompile-gap, and component/resource indexes.
- `work/re_tools/reverse_index.py`: local static-analysis index generator.

## Build

```powershell
cd C:\0.Files\AndroidProgram\rfid_app
.\build_apk.ps1
```

Equivalent Gradle task:

```powershell
.\gradlew.bat apktoolBuild
```

Refresh reverse-engineering indexes:

```powershell
.\gradlew.bat reverseIndex
```

Output:

```text
C:\0.Files\AndroidProgram\rfid_app\build\outputs\apk\UHFDemo_rebuilt_unsigned.apk
```

## Android Studio

1. Open Android Studio.
2. Choose `Open`.
3. Select `C:\0.Files\AndroidProgram\rfid_app`.
4. Wait for Gradle sync.
5. Run `Tasks > build > apktoolBuild` or `assembleDebug`.

This project does not use a normal Android Gradle Plugin app module. `assembleDebug` is only a compatibility alias for the Apktool rebuild task.

## Confirmed Entrypoints

- Manifest package: `com.uhf.uhfdemo`
- Application: `com.uhf.uhfdemo.MyApp`
- Launcher: `com.uhf.uhfdemo.SelectActivity`
- Main UI: `com.uhf.uhfdemo.MainActivity`
- RFID manager factory: `com.uhf.base.UHFManager`
- RM module implementation: `rm.rfidlib.RMLib`
- SLR module implementation: `slr.rfidlib.SLRLib`
- RFID SDK wrapper: `com.uhf.api.cls.Reader`
- RM API wrapper: `android.rmapi.RmMoudleApi`
- Barcode scanner wrapper: `com.example.iscandemo.iScanInterface`
- Export logic: `com.uhf.uhfdemo.LeftFragment.exportData()`

## Current Completeness

For a rebuildable reverse-engineering project, completeness is now estimated at about **94%**:

- Apktool rebuild path is working.
- Java reading source is available and mapped to smali anchors.
- Manifest, resources, native libraries, and RFID call chain are documented.
- Known JADX gaps are mapped to smali method ranges.
- Native libraries have ELF symbol/string summaries and JNI boundary mapping.
- Android components, layouts, permissions, storage/export, broadcast, and scanner evidence are indexed.

For a fully restored Android Studio source project, completeness is lower, around **50%**, because `java_src/` is decompiler output and native libraries are not source-restored.

See:

- `docs/REVERSE_ENGINEERING_STATUS.md`
- `docs/RFID_CALL_CHAIN.md`
- `docs/RM_SERIAL_NATIVE_CHAIN.md`
- `docs/BUSINESS_METHOD_RECOVERY.md`
- `docs/COMPLETION_LIMITS.md`
- `docs/generated/NATIVE_JNI_INDEX.md`
- `docs/generated/DECOMPILE_GAP_INDEX.md`
- `docs/generated/COMPONENT_RESOURCE_DATAFLOW_INDEX.md`

## Safe Modification Rule

- Use `java_src/` to understand behavior.
- Patch `apktool_project/smali/` or `apktool_project/res/`.
- Rebuild with `.\build_apk.ps1`.
- Treat `build/outputs/apk/UHFDemo_rebuilt_unsigned.apk` as unsigned test output.
- Do not deploy to production devices without signing, test install validation, and real-device rollback planning.
