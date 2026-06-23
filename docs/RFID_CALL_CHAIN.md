# RFID Call Chain and Patch Anchors

This document maps the RFID inventory path from UI actions down to SDK/JNI boundaries. Paths are relative to the project root.

## High-Level Flow

```text
SelectActivity
  -> MyApp.setUhfMangerImpl(...)
  -> UHFManager.getUHFImplSigleInstance(...)
  -> RMLib / SLRLib / MyLib / GXLib
  -> MainActivity power-on and module setup
  -> LeftFragment or InventoryFragment start/stop UI
  -> UHFManager.startInventoryTag() / stopInventory()
  -> RMLib + RmMoudleApi or SLRLib + Reader/JniModuleAPI
  -> GetRFIDThread.readTagFromBuffer()
  -> BackResult.postResult(...)
  -> UI list/stat updates
```

## Module Selection

`SelectActivity` chooses the UHF module type and stores it in MMKV:

- `java_src/sources/com/uhf/uhfdemo/SelectActivity.java:48`
- `java_src/sources/com/uhf/uhfdemo/SelectActivity.java:53`
- `java_src/sources/com/uhf/uhfdemo/SelectActivity.java:69`

Factory mapping:

| UHFModuleType | Implementation |
| --- | --- |
| `UM_MODULE` | `realid.rfidlib.MyLib` |
| `SLR_MODULE` | `slr.rfidlib.SLRLib` |
| `RM_MODULE` | `rm.rfidlib.RMLib` |
| `GX_MODULE` | `gx.rfidlib.GXLib` |

Source reference:

- `java_src/sources/com/uhf/base/UHFManager.java:73`
- `java_src/sources/com/uhf/base/UHFManager.java:83`
- `java_src/sources/com/uhf/base/UHFManager.java:88`

Smali anchor:

- `apktool_project/smali/com/uhf/base/UHFManager.smali`

## Device and Serial Configuration

`UHFManager` maps device families to power manager names, power commands, and serial ports. Confirmed serial evidence includes:

| Evidence | Location |
| --- | --- |
| `/dev/ttyS1` for several iData UHF cases | `java_src/sources/com/uhf/base/UHFManager.java:343` |
| `/dev/ttyS1` for T1U-style cases | `java_src/sources/com/uhf/base/UHFManager.java:355` |
| RM module `setPort(mKeyInfo.getSerialPortName())` | `java_src/sources/rm/rfidlib/RMLib.java:754` |
| RM module `setBaudRate(115200)` | `java_src/sources/rm/rfidlib/RMLib.java:755` |

Smali anchors:

- `apktool_project/smali/com/uhf/base/UHFManager.smali`
- `apktool_project/smali/rm/rfidlib/RMLib.smali:2082`
- `apktool_project/smali/rm/rfidlib/RMLib.smali:2106`

## Power-On Path

RM module:

```text
RMLib.powerOn()
  -> UHFManager.powerOn()
  -> serialHelper.setPort(...)
  -> serialHelper.setBaudRate(115200)
  -> serialHelper.open()
```

References:

- `java_src/sources/rm/rfidlib/RMLib.java:752`
- `java_src/sources/rm/rfidlib/RMLib.java:754`
- `java_src/sources/rm/rfidlib/RMLib.java:756`
- `apktool_project/smali/rm/rfidlib/RMLib.smali:2082`

SLR module:

```text
SLRLib.powerOn()
  -> UHFManager.powerOn()
  -> Reader.InitReader_Notype(serial + ":115200", rtype)
```

References:

- `java_src/sources/slr/rfidlib/SLRLib.java:366`
- `java_src/sources/slr/rfidlib/SLRLib.java:373`
- `java_src/sources/com/uhf/api/cls/Reader.java:1292`
- `apktool_project/smali/slr/rfidlib/SLRLib.smali:2669`

## Inventory Start/Stop

UI start/stop entry:

- `java_src/sources/com/uhf/uhfdemo/LeftFragment.java:251`
- `java_src/sources/com/uhf/uhfdemo/LeftFragment.java:262`
- `java_src/sources/com/uhf/uhfdemo/LeftFragment.java:301`
- `java_src/sources/com/uhf/uhfdemo/InventoryFragment.java:88`
- `java_src/sources/com/uhf/uhfdemo/InventoryFragment.java:97`

RM module start:

```text
RMLib.startInventoryTag()
  -> clear Alstr buffer
  -> if protocolType == 0:
       HSURM_INVENTORYISO_CONTINUE(2, 0, callback)
     else:
       IDATA_INVENTORY_GB(0, 0, callback)
```

References:

- `java_src/sources/rm/rfidlib/RMLib.java:822`
- `java_src/sources/rm/rfidlib/RMLib.java:827`
- `java_src/sources/rm/rfidlib/RMLib.java:830`
- `apktool_project/smali/rm/rfidlib/RMLib.smali:2813`
- `apktool_project/smali/rm/rfidlib/RMLib.smali:2845`
- `apktool_project/smali/rm/rfidlib/RMLib.smali:2855`

RM module stop:

```text
RMLib.stopInventory()
  -> if protocolType == 0:
       HSURM_STOP_INVENTORY()
     else:
       IDATA_STOP_INVENTORY_GB()
```

References:

- `java_src/sources/rm/rfidlib/RMLib.java:835`
- `java_src/sources/rm/rfidlib/RMLib.java:837`
- `java_src/sources/rm/rfidlib/RMLib.java:839`
- `apktool_project/smali/rm/rfidlib/RMLib.smali:2863`

SLR module start/stop:

- `java_src/sources/slr/rfidlib/SLRLib.java:861` is not fully decompiled by JADX.
- Use smali source of truth:
  - `apktool_project/smali/slr/rfidlib/SLRLib.smali:4901`
  - `apktool_project/smali/slr/rfidlib/SLRLib.smali:5766`
- SDK bridge:
  - `java_src/sources/com/uhf/api/cls/Reader.java:2087`
  - `java_src/sources/com/uhf/api/cls/Reader.java:2096`
  - `apktool_project/smali/com/uhf/api/cls/JniModuleAPI.smali`

## Tag Buffer and UI Posting

`GetRFIDThread` is the polling bridge between the active inventory session and fragments implementing `BackResult`:

```text
GetRFIDThread.run()
  -> if ifPostMsg:
       readTagFromBuffer()
       postInventoryRate(...)
       postResult(...)
```

References:

- `java_src/sources/com/uhf/event/GetRFIDThread.java:46`
- `java_src/sources/com/uhf/event/GetRFIDThread.java:80`
- `java_src/sources/com/uhf/event/GetRFIDThread.java:84`
- `java_src/sources/com/uhf/event/GetRFIDThread.java:100`
- `java_src/sources/com/uhf/event/BackResult.java:5`
- `java_src/sources/com/uhf/event/BackResult.java:7`

Primary fragment consumers:

- `java_src/sources/com/uhf/uhfdemo/LeftFragment.java:320`
- `java_src/sources/com/uhf/uhfdemo/LeftFragment.java:367`
- `java_src/sources/com/uhf/uhfdemo/InventoryFragment.java:134`
- `java_src/sources/com/uhf/uhfdemo/InventoryFragment.java:151`

## Export Flow

Export is only allowed after inventory is stopped:

- `java_src/sources/com/uhf/uhfdemo/LeftFragment.java:228`
- `java_src/sources/com/uhf/uhfdemo/LeftFragment.java:231`

Workbook flow:

```text
LeftFragment.exportData()
  -> UHFDemo_yyyyMMdd_HH_mm_ss.xls
  -> ExcelUtil.initExcel(...)
  -> ExcelUtil.writeObjListToExcel(...)
  -> /sdcard/Export/
```

References:

- `java_src/sources/com/uhf/uhfdemo/LeftFragment.java:621`
- `java_src/sources/com/uhf/uhfdemo/LeftFragment.java:623`
- `java_src/sources/com/uhf/uhfdemo/LeftFragment.java:628`
- `java_src/sources/com/uhf/util/ExcelUtil.java:61`
- `apktool_project/smali/com/uhf/util/ExcelUtil.smali:383`
- `apktool_project/smali/com/uhf/util/ExcelUtil.smali:427`
- `apktool_project/smali/com/uhf/util/ExcelUtil.smali:437`

`ExcelUtil.writeObjListToExcel(...)` is not fully decompiled in JADX; use smali for behavior-preserving edits.

## Barcode Scanner Flow

The barcode scanner wrapper is separate from UHF inventory:

- `java_src/sources/com/example/iscandemo/iScanInterface.java`
- `apktool_project/smali/com/example/iscandemo/iScanInterface.smali`

Left trigger key handling:

- `java_src/sources/com/uhf/uhfdemo/LeftFragment.java:384`
- `java_src/sources/com/uhf/uhfdemo/LeftFragment.java:396`

Scanner methods:

- `iScanInterface.open()`
- `iScanInterface.close()`
- `iScanInterface.scan_start()`
- `iScanInterface.scan_stop()`

## Native Boundaries

| Java/smali owner | Library | Purpose |
| --- | --- | --- |
| `com.uhf.api.cls.JniModuleAPI` | `ModuleAPIJni` | SLR/Reader SDK native bridge |
| `cn.com.example.rfid.driver.RfidDriver` | `jni_rfid_driver` | UM-style RFID native driver |
| `com.idata.gxwl.device.reader.dal.SerialPort` | `UhfSerialPort` | GX serial bridge |
| `android.serialport.SerialPort` | `serial_port` | generic serial bridge |
| `com.cyd.serialport.SerialPortControl` | `serialportJni` | UART/control bridge |
| `com.tencent.mmkv.MMKV` | `mmkv` | MMKV persistence |

## Safe Patch Anchors

Common patch targets:

| Task | Prefer editing |
| --- | --- |
| Change visible text | `apktool_project/res/values*/strings.xml` |
| Change inventory button layout | `apktool_project/res/layout/fragment_left.xml` or `fragment_inventory.xml` |
| Change RM inventory behavior | `apktool_project/smali/rm/rfidlib/RMLib.smali` |
| Change SLR inventory behavior | `apktool_project/smali/slr/rfidlib/SLRLib.smali` |
| Change export behavior | `apktool_project/smali/com/uhf/uhfdemo/LeftFragment.smali` and `apktool_project/smali/com/uhf/util/ExcelUtil.smali` |
| Change module selection defaults | `apktool_project/smali/com/uhf/uhfdemo/SelectActivity.smali` |

Patch process:

1. Locate behavior in `java_src/`.
2. Confirm exact method in `apktool_project/smali/`.
3. Make the smallest smali/resource change.
4. Rebuild with `.\build_apk.ps1`.
5. Keep unsigned APK handling separate from any device install/signing workflow.
