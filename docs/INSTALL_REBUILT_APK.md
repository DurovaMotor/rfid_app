# Rebuilt APK Install Record

Updated: 2026-06-18

## Installed Package

| Item | Value |
| --- | --- |
| Device | `2643914`, product `T2U`, model `T2U`, device `M118` |
| Installed package | `com.uhf.uhfdemo.rebuilt` |
| Original package preserved | `com.uhf.uhfdemo` |
| Version | `versionCode=1`, `versionName=1.2.535` |
| Install time | `2026-06-18 15:43:08` |
| APK path on device | `/data/app/~~-q-zmFHbkXPFdiI8Ij-ZqA==/com.uhf.uhfdemo.rebuilt-I5vl72U1dDAY9NI-AdYDFA==/base.apk` |

## Local APK

| Item | Value |
| --- | --- |
| Build output | `build/outputs/apk/rebuilt.apk` |
| Output copy | `C:\Users\ooo\Documents\Codex\2026-06-18\rfid-app\outputs\rebuilt.apk` |
| SHA-256 | `6A34DA32AFC19289A88CB798FB44883744983590E7F01A3E9B83275CCC91B86B` |
| Signing cert SHA-256 | `95f93f716cd626f9dede9f1e16b72d7e04d612fd517b0fd22229e5de51d1d13d` |
| Signature schemes verified | v1, v2, v3 |

## Commands

```powershell
.\work\re_tools\build_rebuilt_variant.ps1
adb install -r .\build\outputs\apk\rebuilt.apk
adb shell pm list packages com.uhf.uhfdemo
adb shell pm list packages com.uhf.uhfdemo.rebuilt
adb shell pm path com.uhf.uhfdemo.rebuilt
```

## Safety Notes

- The rebuilt APK was installed as `com.uhf.uhfdemo.rebuilt` to avoid replacing the original vendor package.
- The original `com.uhf.uhfdemo` package remains installed.
- The app was not launched during this install record.
- No RFID inventory, barcode scan, tag write/lock/kill, export, or business-data operation was performed.
