# Business Method Recovery Notes

Updated: 2026-06-18

This document records behavior recovered from smali for business-relevant methods that JADX did not fully decompile. Smali remains the source of truth; these notes are meant to make the methods readable and patchable.

## Recovered Methods

| Method | Smali range | Behavior summary | Remaining uncertainty |
| --- | --- | --- | --- |
| `slr.rfidlib.SLRLib.startInventoryTag()` | `apktool_project/smali/slr/rfidlib/SLRLib.smali:4901-5764` | Clears `Alstr`, then dispatches by `inventoryModel`. Mode `0` uses normal `StartReading`; mode `1` enables fast read with EMD/RSSI/duty-ratio setup; modes `2` and `5` use `AsyncStartReading_IT` CT/E7v2 variants; modes `3` and `6` set `Reader/Ex10fastmode`, then call `AsyncStartReading` and start a background thread; mode `4` starts raw inventory thread behavior. Success follows `Reader.READER_ERR.MT_OK_ERR`. | `Reader` SDK internals, option bits such as `0x8200`, and `ControlT2XPowerConsumption()` need deeper SDK/native analysis. |
| `slr.rfidlib.SLRLib.unlockMen(...)` | `apktool_project/smali/slr/rfidlib/SLRLib.smali:5921-6115` | Calls `filterSet(...)`; maps `p6` to lock object: `0` kill password, `1` access password, `2` EPC/bank 1, `3` TID/bank 2, `4` USER/bank 3. If password is non-empty, converts it with `Reader.Str2Hex` into a 4-byte buffer. Clears filtering, then calls `Reader.LockTag(opant, lockObj, unlockType, pwd, optime)`. | `p7` appears unused in this method. Exact `LockTag` hardware semantics are inside the SDK/native layer. |
| `rm.rfidlib.RMLib.readTag(...)` | `apktool_project/smali/rm/rfidlib/RMLib.smali:2241-2392` | Logs the read, maps `p2` to a filter bank, calls `filterSet(bank, 0, 0, p5, 0)`, sleeps 50 ms, sets `writeType = -1` and `ReadBuf = null`, then calls `RmMoudleApi.HSURM_READ_TAG(password, p6, p7, p8, read_callbacklistener)`. It busy-waits every 2 ms until callback state changes, returns `ReadBuf`, then clears the filter. | Actual RM protocol format and callback string semantics require `RmMoudleApi`/native or live-device validation. |
| `rm.rfidlib.RMLib.killTag(...)` | `apktool_project/smali/rm/rfidlib/RMLib.smali:1662-1776` | Maps `p2` from `0..3` to filter banks `4..7`, sets the filter, sleeps 100 ms, sets `CmdType = 7`, resets write state, calls `RmMoudleApi.HSURM_KILLISO_TAG(password, callbackListener)`, then busy-waits for callback completion and returns the `kill` flag. | Method does not visibly clear the filter at the end. Success/failure interpretation depends on callback parsing. |
| `rm.rfidlib.RMTestLib.readTag(...)` | `apktool_project/smali/rm/rfidlib/RMTestLib.smali:3133-3283` | Same high-level read flow as `RMLib.readTag`, but uses a monitor wait pattern instead of busy-waiting. After `HSURM_READ_TAG(...)`, it waits up to 1000 ms for callback notification, returns `ReadBuf`, then clears the filter. | Timeout and notify ordering need runtime confirmation. |
| `rm.rfidlib.RMTestLib.killTag(...)` | `apktool_project/smali/rm/rfidlib/RMTestLib.smali:2363-2518` | Same high-level kill flow as `RMLib.killTag`, but waits up to 1000 ms on a lock for callback notification. It resets `writeType`/`kill` state and explicitly clears filter with `filterSet(0, 0, 0, "", 0)`. | Callback success parsing and timeout behavior need validation. |
| `com.uhf.util.ExcelUtil.writeObjListToExcel(...)` | `apktool_project/smali/com/uhf/util/ExcelUtil.smali:383-713` | Returns early for empty input. Ensures `/sdcard/Export` and target file exist. Opens the existing workbook with JXL, gets sheet 0, treats the outer list as columns and inner values as rows, writes values starting at row 1, adjusts column width/row height, writes the workbook, and shows a success toast. | Depends on `initExcel()` having created a valid `.xls` file first. |
| `com.uhf.setting.PoweFrequencyFragment.onClick(View)` | `apktool_project/smali/com/uhf/setting/PoweFrequencyFragment.smali:2149-3764` | Large settings-button dispatcher. It handles power, protocol, read/write power, region/frequency, encoding, frequency ranges, inventory modes, inventory intervals, session, target, temperature, FastID, TID de-duplication, auto-stop, and quick-mode parameters. Most branches forward to `UHFManager` and report results through local helpers. | Called helper methods and module-specific SDK result codes still need separate deep dives when changing settings behavior. |

## `PoweFrequencyFragment.onClick` High-Value Branches

| UI branch | Behavior |
| --- | --- |
| `set_inv_mode` | Maps spinner value by module type and calls `slrInventoryModeSet()` or `inventoryModelSet()`; may persist `inventoryMode` in MMKV. |
| `get_inv_mode` | Reads current inventory mode and maps it back to the UI spinner. |
| `set_area_frequency` | Maps region/frequency by R2000, 7100, or generic module behavior, calls `frequencyModeSet()`, and can persist `frequencyModeSet`. |
| `set_inventory_time` / `get_inventory_time` | Sets or reads inventory work/sleep timing. |
| `setProtocol` / `getProtocol` | Maps RM/GX protocol spinner values to `setRFIDProtocolStandard()` / `getRFIDProtocolStandard()`. |
| `set_tid_filter` | Calls `setTidRepetition(true)` when `sp_tid_filter` selected item is `1`. |
| `Bt_set_params` | Parses five quick-mode inputs and calls `setQuickModeParams(times, num, work, sleep, tagNum)`. |

## Practical Use

When editing these methods:

1. Read the Java source for naming and surrounding context.
2. Use the smali range above as the authoritative implementation.
3. Make the smallest possible smali change.
4. Rebuild immediately with `.\build_apk.ps1`.
5. Avoid testing destructive tag operations such as kill/lock/write on real business tags.
