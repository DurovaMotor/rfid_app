# RM Serial Native Chain

Updated: 2026-06-18

This document records the RM-module serial chain, because it is the most relevant path for the confirmed iData T2U `/dev/ttyS1:115200` evidence.

## Confirmed Chain

```text
LeftFragment / InventoryFragment
  -> MyApp.getUhfMangerImpl()
  -> UHFManager instance selected as RM_MODULE
  -> rm.rfidlib.RMLib
  -> android.rmapi.RmMoudleApi
  -> obfuscated helper b.d
  -> android.serialport.SerialPort
  -> System.loadLibrary("serial_port")
  -> libserial_port.so
  -> Linux serial device path from UHFManager, observed as /dev/ttyS1 at 115200
```

## Evidence

| Step | Evidence |
| --- | --- |
| Module factory maps `RM_MODULE` to `RMLib` | `java_src/sources/com/uhf/base/UHFManager.java:87-88` |
| T1U/T2-style port cases set `/dev/ttyS1` | `java_src/sources/com/uhf/base/UHFManager.java:343`, `java_src/sources/com/uhf/base/UHFManager.java:355` |
| `RMLib.powerOn()` calls `setPort(mKeyInfo.getSerialPortName())` | `java_src/sources/rm/rfidlib/RMLib.java:754` |
| `RMLib.powerOn()` fixes baud rate to `115200` | `java_src/sources/rm/rfidlib/RMLib.java:755` |
| `RMLib.powerOn()` opens `RmMoudleApi` serial helper | `java_src/sources/rm/rfidlib/RMLib.java:756` |
| `RmMoudleApi` owns helper `b.d` and delegates commands to it | `apktool_project/smali/android/rmapi/RmMoudleApi.smali` |
| Generic serial wrapper loads `serial_port` | `java_src/sources/android/serialport/SerialPort.java:64` |
| `libserial_port.so` is present for `arm64-v8a` and `armeabi-v7a` | `apktool_project/lib/arm64-v8a/libserial_port.so`, `apktool_project/lib/armeabi-v7a/libserial_port.so` |

## RM Inventory Calls

| Operation | Java evidence | Native/serial boundary |
| --- | --- | --- |
| Power on | `RMLib.powerOn()` | `RmMoudleApi.setPort`, `setBaudRate`, `open` |
| Start GB inventory | `RMLib.startInventoryTag()` calls `IDATA_INVENTORY_GB(0, 0, callback)` | `RmMoudleApi -> b.d -> SerialPort` |
| Start ISO inventory | `RMLib.startInventoryTag()` calls `HSURM_INVENTORYISO_CONTINUE(2, 0, callback)` | `RmMoudleApi -> b.d -> SerialPort` |
| Stop GB inventory | `RMLib.stopInventory()` calls `IDATA_STOP_INVENTORY_GB()` | `RmMoudleApi -> b.d -> SerialPort` |
| Stop ISO inventory | `RMLib.stopInventory()` calls `HSURM_STOP_INVENTORY()` | `RmMoudleApi -> b.d -> SerialPort` |
| Read tag memory | `RMLib.readTag(...)` calls `HSURM_READ_TAG(...)` | `RmMoudleApi -> b.d -> SerialPort` |
| Kill tag | `RMLib.killTag(...)` calls `HSURM_KILLISO_TAG(...)` | `RmMoudleApi -> b.d -> SerialPort` |

## Native Gap

`libserial_port.so` only exposes the generic open/close serial boundary. The RM protocol framing appears to live mostly in Java/smali (`android.rmapi`, `b.*`) rather than in a large native library. Exact on-wire command bytes can be recovered further by auditing `b.d` command construction methods, but live-device serial validation was intentionally not performed in this pass.
