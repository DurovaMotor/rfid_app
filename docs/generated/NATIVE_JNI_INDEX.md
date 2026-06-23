# Native JNI Index

Generated from Java, smali, and ELF files. No device interaction was performed.

## Loaded Libraries

| Library | APK status | ABI / expected file | File | Line |
| --- | --- | --- | --- | --- |
| (unknown) | (unknown) | (unknown) | apktool_project/smali/com/tencent/mmkv/MMKV.smali | 936 |
| ModuleAPIJni | present in APK | arm64-v8a, armeabi-v7a | apktool_project/smali/com/uhf/api/cls/JniModuleAPI.smali | 13 |
| ModuleAPIJni | present in APK | arm64-v8a, armeabi-v7a | java_src/sources/com/uhf/api/cls/JniModuleAPI.java | 88 |
| NTEventLogAppender | missing from APK | libNTEventLogAppender.so | apktool_project/smali/org/apache/log4j/nt/NTEventLogAppender.smali | 78 |
| NTEventLogAppender | missing from APK | libNTEventLogAppender.so | java_src/sources/org/apache/log4j/nt/NTEventLogAppender.java | 37 |
| SerialPortLib | missing from APK | libSerialPortLib.so | apktool_project/smali/com/idata/gxwl/device/reader/dal/SerialPortJNI.smali | 13 |
| SerialPortLib | missing from APK | libSerialPortLib.so | java_src/sources/com/idata/gxwl/device/reader/dal/SerialPortJNI.java | 16 |
| UhfSerialPort | present in APK | arm64-v8a, armeabi-v7a | apktool_project/smali/com/idata/gxwl/device/reader/dal/SerialPort.smali | 43 |
| UhfSerialPort | present in APK | arm64-v8a, armeabi-v7a | java_src/sources/com/idata/gxwl/device/reader/dal/SerialPort.java | 73 |
| devapi | missing from APK | libdevapi.so | apktool_project/smali/idata/cn/pda/serialport/SerialPort.smali | 33 |
| devapi | missing from APK | libdevapi.so | java_src/sources/idata/cn/pda/serialport/SerialPort.java | 143 |
| irdaSerialPort | missing from APK | libirdaSerialPort.so | apktool_project/smali/idata/cn/pda/serialport/SerialPort.smali | 38 |
| irdaSerialPort | missing from APK | libirdaSerialPort.so | java_src/sources/idata/cn/pda/serialport/SerialPort.java | 144 |
| jni_rfid_driver | present in APK | arm64-v8a, armeabi-v7a | apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 18 |
| jni_rfid_driver | present in APK | arm64-v8a, armeabi-v7a | java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 167 |
| mmkv | present in APK | arm64-v8a, armeabi-v7a, x86, x86_64 | java_src/sources/com/tencent/mmkv/MMKV.java | 225 |
| native-lib | missing from APK | libnative-lib.so | apktool_project/smali/com/idata/gg/reader/api/utils/HksPower.smali | 13 |
| native-lib | missing from APK | libnative-lib.so | java_src/sources/com/idata/gg/reader/api/utils/HksPower.java | 10 |
| serial_port | present in APK | arm64-v8a, armeabi-v7a | apktool_project/smali/android/serialport/SerialPort.smali | 29 |
| serial_port | present in APK | arm64-v8a, armeabi-v7a | java_src/sources/android/serialport/SerialPort.java | 64 |
| serialportJni | present in APK | arm64-v8a, armeabi-v7a | apktool_project/smali/com/cyd/serialport/SerialPortControl.smali | 26 |
| serialportJni | present in APK | arm64-v8a, armeabi-v7a | java_src/sources/com/cyd/serialport/SerialPortControl.java | 19 |

## Loaded Libraries Missing From APK

| loadLibrary name | Expected APK file | References |
| --- | --- | --- |
| NTEventLogAppender | libNTEventLogAppender.so | apktool_project/smali/org/apache/log4j/nt/NTEventLogAppender.smali:78<br>java_src/sources/org/apache/log4j/nt/NTEventLogAppender.java:37 |
| SerialPortLib | libSerialPortLib.so | apktool_project/smali/com/idata/gxwl/device/reader/dal/SerialPortJNI.smali:13<br>java_src/sources/com/idata/gxwl/device/reader/dal/SerialPortJNI.java:16 |
| devapi | libdevapi.so | apktool_project/smali/idata/cn/pda/serialport/SerialPort.smali:33<br>java_src/sources/idata/cn/pda/serialport/SerialPort.java:143 |
| irdaSerialPort | libirdaSerialPort.so | apktool_project/smali/idata/cn/pda/serialport/SerialPort.smali:38<br>java_src/sources/idata/cn/pda/serialport/SerialPort.java:144 |
| native-lib | libnative-lib.so | apktool_project/smali/com/idata/gg/reader/api/utils/HksPower.smali:13<br>java_src/sources/com/idata/gg/reader/api/utils/HksPower.java:10 |

## Native Method Owners

| Owner | Native method count |
| --- | --- |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 79 |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 79 |
| java_src/sources/com/tencent/mmkv/MMKV.java | 59 |
| apktool_project/smali/com/tencent/mmkv/MMKV.smali | 59 |
| java_src/sources/com/uhf/api/cls/JniModuleAPI.java | 41 |
| apktool_project/smali/com/uhf/api/cls/JniModuleAPI.smali | 41 |
| java_src/sources/idata/cn/pda/serialport/SerialPort.java | 22 |
| apktool_project/smali/idata/cn/pda/serialport/SerialPort.smali | 22 |
| java_src/sources/com/idata/gxwl/device/reader/dal/SerialPortJNI.java | 5 |
| apktool_project/smali/com/idata/gxwl/device/reader/dal/SerialPortJNI.smali | 5 |
| java_src/sources/com/cyd/serialport/SerialPortControl.java | 4 |
| apktool_project/smali/com/cyd/serialport/SerialPortControl.smali | 4 |
| java_src/sources/com/idata/gxwl/device/reader/dal/SerialPort.java | 3 |
| java_src/sources/org/apache/log4j/nt/NTEventLogAppender.java | 3 |
| apktool_project/smali/com/idata/gxwl/device/reader/dal/SerialPort.smali | 3 |
| apktool_project/smali/org/apache/log4j/nt/NTEventLogAppender.smali | 3 |
| java_src/sources/android/serialport/SerialPort.java | 2 |
| java_src/sources/com/idata/gg/reader/api/utils/HksPower.java | 2 |
| apktool_project/smali/android/serialport/SerialPort.smali | 2 |
| apktool_project/smali/com/idata/gg/reader/api/utils/HksPower.smali | 2 |

## ELF Summary

| Library path | Bytes | Symbol count | Keyword symbols | Keyword strings | First sections |
| --- | --- | --- | --- | --- | --- |
| apktool_project/lib/arm64-v8a/libjni_rfid_driver.so | 112632 | 193 | 94 | 186 | , .note.gnu.build-id, .hash, .gnu.hash, .dynsym, .dynstr, .gnu.version, .gnu.version_r |
| apktool_project/lib/arm64-v8a/libmmkv.so | 483120 | 680 | 2 | 5 | , .note.gnu.build-id, .hash, .gnu.hash, .dynsym, .dynstr, .gnu.version, .gnu.version_r |
| apktool_project/lib/arm64-v8a/libModuleAPIJni.so | 595864 | 1271 | 205 | 314 | , .note.gnu.build-id, .hash, .gnu.hash, .dynsym, .dynstr, .gnu.version, .gnu.version_r |
| apktool_project/lib/arm64-v8a/libserial_port.so | 9992 | 20 | 2 | 7 | , .note.gnu.build-id, .hash, .gnu.hash, .dynsym, .dynstr, .gnu.version, .gnu.version_r |
| apktool_project/lib/arm64-v8a/libserialportJni.so | 8224 | 18 | 3 | 10 | , .note.android.ident, .note.gnu.build-id, .dynsym, .gnu.version, .gnu.version_r, .gnu.hash, .dynstr |
| apktool_project/lib/arm64-v8a/libUhfSerialPort.so | 11376 | 22 | 14 | 19 | , .note.android.ident, .note.gnu.build-id, .dynsym, .gnu.version, .gnu.version_r, .gnu.hash, .hash |
| apktool_project/lib/armeabi-v7a/libjni_rfid_driver.so | 83636 | 193 | 94 | 186 | , .note.android.ident, .note.gnu.build-id, .dynsym, .dynstr, .gnu.hash, .hash, .gnu.version |
| apktool_project/lib/armeabi-v7a/libmmkv.so | 281168 | 684 | 2 | 6 | , .note.android.ident, .note.gnu.build-id, .dynsym, .dynstr, .gnu.hash, .hash, .gnu.version |
| apktool_project/lib/armeabi-v7a/libModuleAPIJni.so | 317068 | 1306 | 205 | 236 | , .note.android.ident, .note.gnu.build-id, .dynsym, .dynstr, .gnu.hash, .hash, .gnu.version |
| apktool_project/lib/armeabi-v7a/libserial_port.so | 13904 | 26 | 2 | 7 | , .note.android.ident, .note.gnu.build-id, .dynsym, .dynstr, .gnu.hash, .hash, .gnu.version |
| apktool_project/lib/armeabi-v7a/libserialportJni.so | 5672 | 19 | 3 | 10 | , .note.android.ident, .note.gnu.build-id, .dynsym, .gnu.version, .gnu.version_r, .gnu.hash, .dynstr |
| apktool_project/lib/armeabi-v7a/libUhfSerialPort.so | 7336 | 23 | 14 | 19 | , .note.android.ident, .note.gnu.build-id, .dynsym, .gnu.version, .gnu.version_r, .gnu.hash, .hash |
| apktool_project/lib/x86/libmmkv.so | 518752 | 653 | 2 | 5 | , .note.android.ident, .note.gnu.build-id, .dynsym, .dynstr, .gnu.hash, .hash, .gnu.version |
| apktool_project/lib/x86_64/libmmkv.so | 524312 | 665 | 2 | 5 | , .note.android.ident, .note.gnu.build-id, .dynsym, .dynstr, .gnu.hash, .hash, .gnu.version |

## High-Value Native Methods

| File | Line | Method | Source |
| --- | --- | --- | --- |
| apktool_project/smali/android/serialport/SerialPort.smali | 126 | open | smali |
| apktool_project/smali/android/serialport/SerialPort.smali | 145 | close | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 48 | CloseNet | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 51 | CloseUart | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 66 | GetRFIDAccessControlEAS | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 69 | GetRFIDAccessControlNumberOfPeople | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 72 | GetRFIDAccessControlTriggerPara | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 75 | GetRFIDAntenna | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 78 | GetRFIDCWStatus | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 81 | GetRFIDDualSingelStatus | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 84 | GetRFIDEnvRssi | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 87 | GetRFIDFastIDStatus | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 90 | GetRFIDFreqTable | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 93 | GetRFIDGPIOStatus | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 96 | GetRFIDGen2Para | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 99 | GetRFIDInventoryBankDataTogether | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 102 | GetRFIDLinkCombination | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 105 | GetRFIDQuerWorkingMode | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 108 | GetRFIDTagFocusStatus | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 111 | GetRFIDWhiteList | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 135 | InventorySingle | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 138 | Kill | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 141 | LockMemory | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 147 | RFIDAuthenticate | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 150 | RFIDBlockEraseMemory | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 153 | RFIDBlockPerMalock | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 156 | RFIDBlockWriteMemory | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 159 | RFIDGetQTPara | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 162 | RFIDQTReadMemory | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 165 | RFIDQTWriteMemory | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 168 | RFIDSetQTPara | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 171 | RFIDTransmissionCMD | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 174 | RFIDUntraceable | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 177 | RFIDWriteEPCRFUUSRAndLock | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 180 | Read_Data | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 183 | SetRFIDAccessControlEAS | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 186 | SetRFIDAccessControlNumberOfPeople | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 189 | SetRFIDAccessControlTriggerPara | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 192 | SetRFIDAntenna | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 195 | SetRFIDBuzzerRing | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 198 | SetRFIDCWStatus | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 201 | SetRFIDCommunicationBaud | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 204 | SetRFIDDualSingelStatus | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 207 | SetRFIDFastIDStatus | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 210 | SetRFIDFreqTable | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 213 | SetRFIDGPIOStatus | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 216 | SetRFIDGen2Para | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 219 | SetRFIDInventoryBankDataTogether | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 222 | SetRFIDInventoryFilter | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 225 | SetRFIDLinkCombination | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 228 | SetRFIDNetPara | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 231 | SetRFIDQuerWorkingMode | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 234 | SetRFIDRestoreFactory | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 237 | SetRFIDSoftReset | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 240 | SetRFIDSubCommand | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 243 | SetRFIDTagFocusStatus | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 246 | SetRFIDWhiteList | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 249 | SetRFIDWiFiPara | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 261 | StopContinueRead | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 264 | Uartinit | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 267 | Write_Data | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 270 | Write_Epc | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 273 | getTxPower | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 276 | readmore | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 279 | setRFIDTxPower | smali |
| apktool_project/smali/cn/com/example/rfid/driver/RfidDriver.smali | 282 | unLockMemory | smali |
| apktool_project/smali/com/cyd/serialport/SerialPortControl.smali | 72 | writeFile | smali |
| apktool_project/smali/com/cyd/serialport/SerialPortControl.smali | 77 | closeUart | smali |
| apktool_project/smali/com/cyd/serialport/SerialPortControl.smali | 93 | openUart | smali |
| apktool_project/smali/com/idata/gg/reader/api/utils/HksPower.smali | 30 | uhf_power | smali |
| apktool_project/smali/com/idata/gxwl/device/reader/dal/SerialPort.smali | 235 | open | smali |
| apktool_project/smali/com/idata/gxwl/device/reader/dal/SerialPort.smali | 243 | close | smali |
| apktool_project/smali/com/idata/gxwl/device/reader/dal/SerialPortJNI.smali | 27 | closePort | smali |
| apktool_project/smali/com/idata/gxwl/device/reader/dal/SerialPortJNI.smali | 30 | openPort | smali |
| apktool_project/smali/com/idata/gxwl/device/reader/dal/SerialPortJNI.smali | 33 | readPort | smali |
| apktool_project/smali/com/idata/gxwl/device/reader/dal/SerialPortJNI.smali | 39 | writePort | smali |
| apktool_project/smali/com/tencent/mmkv/MMKV.smali | 2974 | writeValueToNB | smali |
| apktool_project/smali/com/tencent/mmkv/MMKV.smali | 3068 | close | smali |
| apktool_project/smali/com/tencent/mmkv/MMKV.smali | 4628 | lock | smali |
| apktool_project/smali/com/tencent/mmkv/MMKV.smali | 4900 | tryLock | smali |
| apktool_project/smali/com/tencent/mmkv/MMKV.smali | 4903 | unlock | smali |
| apktool_project/smali/com/uhf/api/cls/JniModuleAPI.smali | 27 | FirmwareLoadFromSerialPort | smali |
| apktool_project/smali/com/uhf/api/cls/JniModuleAPI.smali | 36 | RebootReader | smali |
| apktool_project/smali/com/uhf/api/cls/JniModuleAPI.smali | 41 | AsyncGetNextTag_BaseType | smali |
| apktool_project/smali/com/uhf/api/cls/JniModuleAPI.smali | 44 | AsyncGetTagCount | smali |
| apktool_project/smali/com/uhf/api/cls/JniModuleAPI.smali | 47 | AsyncStartReading | smali |
| apktool_project/smali/com/uhf/api/cls/JniModuleAPI.smali | 50 | AsyncStopReading | smali |
| apktool_project/smali/com/uhf/api/cls/JniModuleAPI.smali | 53 | BlockErase | smali |
| apktool_project/smali/com/uhf/api/cls/JniModuleAPI.smali | 56 | BlockPermaLock | smali |
| apktool_project/smali/com/uhf/api/cls/JniModuleAPI.smali | 59 | CloseReader | smali |
| apktool_project/smali/com/uhf/api/cls/JniModuleAPI.smali | 71 | EraseDataOnReader | smali |
| apktool_project/smali/com/uhf/api/cls/JniModuleAPI.smali | 89 | GetNextTag_BaseType | smali |
| apktool_project/smali/com/uhf/api/cls/JniModuleAPI.smali | 92 | GetTagData | smali |
| apktool_project/smali/com/uhf/api/cls/JniModuleAPI.smali | 98 | InitReader | smali |
| apktool_project/smali/com/uhf/api/cls/JniModuleAPI.smali | 101 | InitReader_Notype | smali |
| apktool_project/smali/com/uhf/api/cls/JniModuleAPI.smali | 104 | KillTag | smali |
| apktool_project/smali/com/uhf/api/cls/JniModuleAPI.smali | 107 | Lock180006BTag | smali |
| apktool_project/smali/com/uhf/api/cls/JniModuleAPI.smali | 110 | LockTag | smali |
| apktool_project/smali/com/uhf/api/cls/JniModuleAPI.smali | 122 | ReadDataOnReader | smali |
| apktool_project/smali/com/uhf/api/cls/JniModuleAPI.smali | 125 | ReadTagLED | smali |
| apktool_project/smali/com/uhf/api/cls/JniModuleAPI.smali | 128 | ReadTagTemperature | smali |
| apktool_project/smali/com/uhf/api/cls/JniModuleAPI.smali | 131 | ResetRfidModule | smali |
| apktool_project/smali/com/uhf/api/cls/JniModuleAPI.smali | 134 | SaveDataOnReader | smali |
| apktool_project/smali/com/uhf/api/cls/JniModuleAPI.smali | 140 | TagInventory_BaseType | smali |
| apktool_project/smali/com/uhf/api/cls/JniModuleAPI.smali | 143 | TagInventory_Raw | smali |
| apktool_project/smali/com/uhf/api/cls/JniModuleAPI.smali | 146 | WriteTagData | smali |
| apktool_project/smali/com/uhf/api/cls/JniModuleAPI.smali | 149 | WriteTagEpcEx | smali |
| apktool_project/smali/idata/cn/pda/serialport/SerialPort.smali | 119 | open | smali |
| apktool_project/smali/idata/cn/pda/serialport/SerialPort.smali | 122 | open | smali |
| apktool_project/smali/idata/cn/pda/serialport/SerialPort.smali | 127 | close | smali |
| apktool_project/smali/idata/cn/pda/serialport/SerialPort.smali | 148 | irdapoweroff | smali |
| apktool_project/smali/idata/cn/pda/serialport/SerialPort.smali | 151 | irdapoweron | smali |
| apktool_project/smali/idata/cn/pda/serialport/SerialPort.smali | 154 | power3v3off | smali |
| apktool_project/smali/idata/cn/pda/serialport/SerialPort.smali | 157 | power3v3on | smali |
| apktool_project/smali/idata/cn/pda/serialport/SerialPort.smali | 214 | psampoweroff | smali |
| apktool_project/smali/idata/cn/pda/serialport/SerialPort.smali | 217 | psampoweron | smali |
| apktool_project/smali/idata/cn/pda/serialport/SerialPort.smali | 220 | rfidPoweroff | smali |
| apktool_project/smali/idata/cn/pda/serialport/SerialPort.smali | 223 | rfidPoweron | smali |
| apktool_project/smali/idata/cn/pda/serialport/SerialPort.smali | 302 | scanerpoweroff | smali |
| apktool_project/smali/idata/cn/pda/serialport/SerialPort.smali | 305 | scanerpoweron | smali |
| apktool_project/smali/idata/cn/pda/serialport/SerialPort.smali | 314 | setGPIOhigh | smali |
| apktool_project/smali/idata/cn/pda/serialport/SerialPort.smali | 317 | setGPIOlow | smali |
| apktool_project/smali/idata/cn/pda/serialport/SerialPort.smali | 323 | usbOTGpowerOff | smali |
| apktool_project/smali/idata/cn/pda/serialport/SerialPort.smali | 326 | usbOTGpowerOn | smali |
| apktool_project/smali/idata/cn/pda/serialport/SerialPort.smali | 329 | zigbeepoweroff | smali |
| apktool_project/smali/idata/cn/pda/serialport/SerialPort.smali | 332 | zigbeepoweron | smali |
| java_src/sources/android/serialport/SerialPort.java | 21 | open | java |
| java_src/sources/android/serialport/SerialPort.java | 23 | close | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 7 | CloseNet | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 9 | CloseUart | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 19 | GetRFIDAccessControlEAS | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 21 | GetRFIDAccessControlNumberOfPeople | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 23 | GetRFIDAccessControlTriggerPara | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 25 | GetRFIDAntenna | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 27 | GetRFIDCWStatus | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 29 | GetRFIDDualSingelStatus | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 31 | GetRFIDEnvRssi | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 33 | GetRFIDFastIDStatus | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 35 | GetRFIDFreqTable | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 37 | GetRFIDGPIOStatus | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 39 | GetRFIDGen2Para | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 41 | GetRFIDInventoryBankDataTogether | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 43 | GetRFIDLinkCombination | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 45 | GetRFIDQuerWorkingMode | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 47 | GetRFIDTagFocusStatus | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 49 | GetRFIDWhiteList | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 65 | InventorySingle | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 67 | Kill | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 69 | LockMemory | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 73 | RFIDAuthenticate | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 75 | RFIDBlockEraseMemory | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 77 | RFIDBlockPerMalock | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 79 | RFIDBlockWriteMemory | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 81 | RFIDGetQTPara | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 83 | RFIDQTReadMemory | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 85 | RFIDQTWriteMemory | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 87 | RFIDSetQTPara | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 89 | RFIDTransmissionCMD | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 91 | RFIDUntraceable | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 93 | RFIDWriteEPCRFUUSRAndLock | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 95 | Read_Data | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 97 | SetRFIDAccessControlEAS | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 99 | SetRFIDAccessControlNumberOfPeople | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 101 | SetRFIDAccessControlTriggerPara | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 103 | SetRFIDAntenna | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 105 | SetRFIDBuzzerRing | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 107 | SetRFIDCWStatus | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 109 | SetRFIDCommunicationBaud | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 111 | SetRFIDDualSingelStatus | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 113 | SetRFIDFastIDStatus | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 115 | SetRFIDFreqTable | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 117 | SetRFIDGPIOStatus | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 119 | SetRFIDGen2Para | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 121 | SetRFIDInventoryBankDataTogether | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 123 | SetRFIDInventoryFilter | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 125 | SetRFIDLinkCombination | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 127 | SetRFIDNetPara | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 129 | SetRFIDQuerWorkingMode | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 131 | SetRFIDRestoreFactory | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 133 | SetRFIDSoftReset | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 135 | SetRFIDSubCommand | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 137 | SetRFIDTagFocusStatus | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 139 | SetRFIDWhiteList | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 141 | SetRFIDWiFiPara | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 149 | StopContinueRead | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 151 | Uartinit | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 153 | Write_Data | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 155 | Write_Epc | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 157 | getTxPower | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 159 | readmore | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 161 | setRFIDTxPower | java |
| java_src/sources/cn/com/example/rfid/driver/RfidDriver.java | 163 | unLockMemory | java |
| java_src/sources/com/cyd/serialport/SerialPortControl.java | 11 | writeFile | java |
| java_src/sources/com/cyd/serialport/SerialPortControl.java | 13 | closeUart | java |
| java_src/sources/com/cyd/serialport/SerialPortControl.java | 15 | openUart | java |
| java_src/sources/com/idata/gg/reader/api/utils/HksPower.java | 7 | uhf_power | java |
| java_src/sources/com/idata/gxwl/device/reader/dal/SerialPort.java | 27 | open | java |
| java_src/sources/com/idata/gxwl/device/reader/dal/SerialPort.java | 31 | close | java |
| java_src/sources/com/idata/gxwl/device/reader/dal/SerialPortJNI.java | 5 | closePort | java |
| java_src/sources/com/idata/gxwl/device/reader/dal/SerialPortJNI.java | 7 | openPort | java |
| java_src/sources/com/idata/gxwl/device/reader/dal/SerialPortJNI.java | 9 | readPort | java |
| java_src/sources/com/idata/gxwl/device/reader/dal/SerialPortJNI.java | 13 | writePort | java |
| java_src/sources/com/tencent/mmkv/MMKV.java | 125 | writeValueToNB | java |
| java_src/sources/com/tencent/mmkv/MMKV.java | 141 | close | java |
| java_src/sources/com/tencent/mmkv/MMKV.java | 150 | lock | java |
| java_src/sources/com/tencent/mmkv/MMKV.java | 160 | tryLock | java |
| java_src/sources/com/tencent/mmkv/MMKV.java | 162 | unlock | java |
| java_src/sources/com/uhf/api/cls/JniModuleAPI.java | 5 | FirmwareLoadFromSerialPort | java |
| java_src/sources/com/uhf/api/cls/JniModuleAPI.java | 11 | RebootReader | java |
| java_src/sources/com/uhf/api/cls/JniModuleAPI.java | 13 | AsyncGetNextTag_BaseType | java |
| java_src/sources/com/uhf/api/cls/JniModuleAPI.java | 15 | AsyncGetTagCount | java |
| java_src/sources/com/uhf/api/cls/JniModuleAPI.java | 17 | AsyncStartReading | java |
| java_src/sources/com/uhf/api/cls/JniModuleAPI.java | 19 | AsyncStopReading | java |
| java_src/sources/com/uhf/api/cls/JniModuleAPI.java | 21 | BlockErase | java |
| java_src/sources/com/uhf/api/cls/JniModuleAPI.java | 23 | BlockPermaLock | java |
| java_src/sources/com/uhf/api/cls/JniModuleAPI.java | 25 | CloseReader | java |
| java_src/sources/com/uhf/api/cls/JniModuleAPI.java | 33 | EraseDataOnReader | java |
| java_src/sources/com/uhf/api/cls/JniModuleAPI.java | 45 | GetNextTag_BaseType | java |
| java_src/sources/com/uhf/api/cls/JniModuleAPI.java | 47 | GetTagData | java |
| java_src/sources/com/uhf/api/cls/JniModuleAPI.java | 51 | InitReader | java |

## Native Symbol/String Evidence

| Library path | Keyword evidence sample |
| --- | --- |
| apktool_project/lib/arm64-v8a/libjni_rfid_driver.so | Java_cn_com_example_rfid_driver_RfidDriver_CloseNet<br>Java_cn_com_example_rfid_driver_RfidDriver_CloseUart<br>Java_cn_com_example_rfid_driver_RfidDriver_DownLoad<br>Java_cn_com_example_rfid_driver_RfidDriver_GetAntStatus<br>Java_cn_com_example_rfid_driver_RfidDriver_GetDataFromBuf<br>Java_cn_com_example_rfid_driver_RfidDriver_GetLoss<br>Java_cn_com_example_rfid_driver_RfidDriver_GetRFIDAccessControlEAS<br>Java_cn_com_example_rfid_driver_RfidDriver_GetRFIDAccessControlNumberOfPeople<br>Java_cn_com_example_rfid_driver_RfidDriver_GetRFIDAccessControlTriggerPara<br>Java_cn_com_example_rfid_driver_RfidDriver_GetRFIDAntenna<br>Java_cn_com_example_rfid_driver_RfidDriver_GetRFIDCWStatus<br>Java_cn_com_example_rfid_driver_RfidDriver_GetRFIDDualSingelStatus<br>Java_cn_com_example_rfid_driver_RfidDriver_GetRFIDEnvRssi<br>Java_cn_com_example_rfid_driver_RfidDriver_GetRFIDFastIDStatus<br>Java_cn_com_example_rfid_driver_RfidDriver_GetRFIDFreqTable<br>Java_cn_com_example_rfid_driver_RfidDriver_GetRFIDGPIOStatus<br>Java_cn_com_example_rfid_driver_RfidDriver_GetRFIDGen2Para<br>Java_cn_com_example_rfid_driver_RfidDriver_GetRFIDInventoryBankDataTogether<br>Java_cn_com_example_rfid_driver_RfidDriver_GetRFIDLinkCombination<br>Java_cn_com_example_rfid_driver_RfidDriver_GetRFIDQuerWorkingMode<br>Java_cn_com_example_rfid_driver_RfidDriver_GetRFIDTagFocusStatus<br>Java_cn_com_example_rfid_driver_RfidDriver_GetRFIDWhiteList<br>Java_cn_com_example_rfid_driver_RfidDriver_GetScanWorkWaitTime<br>Java_cn_com_example_rfid_driver_RfidDriver_GetTemp<br>Java_cn_com_example_rfid_driver_RfidDriver_GetTempProt<br>Java_cn_com_example_rfid_driver_RfidDriver_GetUm7Fw<br>Java_cn_com_example_rfid_driver_RfidDriver_GetUm7Hw<br>Java_cn_com_example_rfid_driver_RfidDriver_GetUm7ModuleID<br>Java_cn_com_example_rfid_driver_RfidDriver_GetUm7Region<br>Java_cn_com_example_rfid_driver_RfidDriver_InventorySingle |
| apktool_project/lib/arm64-v8a/libmmkv.so | /dev/ashmem<br>JNI_OnLoad<br>fail to get current JNIEnv: %d<br>pthread_mutexattr_settype |
| apktool_project/lib/arm64-v8a/libModuleAPIJni.so | FirmwareLoadFromSerialPort<br>GetAntsPower<br>GetPowerLimit<br>Java_com_uhf_api_cls_JniModuleAPI_AsyncGetNextTag<br>Java_com_uhf_api_cls_JniModuleAPI_AsyncGetNextTag_1BaseType<br>Java_com_uhf_api_cls_JniModuleAPI_AsyncGetTagCount<br>Java_com_uhf_api_cls_JniModuleAPI_AsyncStartReading<br>Java_com_uhf_api_cls_JniModuleAPI_AsyncStopReading<br>Java_com_uhf_api_cls_JniModuleAPI_BlockErase<br>Java_com_uhf_api_cls_JniModuleAPI_BlockPermaLock<br>Java_com_uhf_api_cls_JniModuleAPI_CloseReader<br>Java_com_uhf_api_cls_JniModuleAPI_CustomCmd_1BaseType<br>Java_com_uhf_api_cls_JniModuleAPI_DataTransportRecv<br>Java_com_uhf_api_cls_JniModuleAPI_DataTransportSend<br>Java_com_uhf_api_cls_JniModuleAPI_EraseDataOnReader<br>Java_com_uhf_api_cls_JniModuleAPI_FirmwareLoadFromSerialPort<br>Java_com_uhf_api_cls_JniModuleAPI_GetDeviceVersion<br>Java_com_uhf_api_cls_JniModuleAPI_GetGPI<br>Java_com_uhf_api_cls_JniModuleAPI_GetGPIEx_1BaseType<br>Java_com_uhf_api_cls_JniModuleAPI_GetHardwareDetails<br>Java_com_uhf_api_cls_JniModuleAPI_GetHardwareDetails_1BaseType<br>Java_com_uhf_api_cls_JniModuleAPI_GetLastDetailError<br>Java_com_uhf_api_cls_JniModuleAPI_GetLastDetailError_1BaseType<br>Java_com_uhf_api_cls_JniModuleAPI_GetNextTag_1BaseType<br>Java_com_uhf_api_cls_JniModuleAPI_GetSDKVersion<br>Java_com_uhf_api_cls_JniModuleAPI_GetTagData<br>Java_com_uhf_api_cls_JniModuleAPI_Get_1GPIEx<br>Java_com_uhf_api_cls_JniModuleAPI_InitReader<br>Java_com_uhf_api_cls_JniModuleAPI_InitReader_1Notype<br>Java_com_uhf_api_cls_JniModuleAPI_KillTag<br>TMR_SR_SerialReader_init<br>TMR_SR_msgAddGEN2DataRead<br>TMR_TF_init_ISO180006B_select<br>TMR_TLA_init_ISO180006B<br>TMR_TagOp_init_GEN2_SecurePassWord<br>TMR_TagOp_init_GEN2_SecureReadData<br>TMR_Tagop_init_GEN2_BlockPermaLock<br>TMR_Tagop_init_GEN2_BlockWrite<br>TMR_Tagop_init_GEN2_Kill<br>TMR_Tagop_init_GEN2_Lock |
| apktool_project/lib/arm64-v8a/libserial_port.so | Configuring serial port<br>Invalid baudrate<br>Java_android_serialport_SerialPort_close<br>Java_android_serialport_SerialPort_open<br>Opening serial port %s with flags 0x%x<br>libserial_port.so<br>serial_port |
| apktool_project/lib/arm64-v8a/libserialportJni.so | /dev/ttyS0<br>======cyd openUart re_uart_newtio = %d /n<br>======cyd openUart uartName =%s uart = %d /n<br>Java_com_cyd_serialport_SerialPortControl_closeUart<br>Java_com_cyd_serialport_SerialPortControl_ioControl<br>Java_com_cyd_serialport_SerialPortControl_openUart<br>baudrate error,Unsupported baudrate size = %d <br>closeUart<br>idata_serialport_jni<br>libserialportJni.so |
| apktool_project/lib/arm64-v8a/libUhfSerialPort.so | Configuring serial port<br>Invalid baudrate<br>Java_com_idata_gxwl_device_reader_dal_SerialPort_close<br>Java_com_idata_gxwl_device_reader_dal_SerialPort_open<br>Opening serial port %s with flags 0x%x<br>_ZN7_JNIEnv10GetFieldIDEP7_jclassPKcS3_<br>_ZN7_JNIEnv11GetIntFieldEP8_jobjectP9_jfieldID<br>_ZN7_JNIEnv11GetMethodIDEP7_jclassPKcS3_<br>_ZN7_JNIEnv11SetIntFieldEP8_jobjectP9_jfieldIDi<br>_ZN7_JNIEnv14DeleteLocalRefEP8_jobject<br>_ZN7_JNIEnv14GetObjectClassEP8_jobject<br>_ZN7_JNIEnv14GetObjectFieldEP8_jobjectP9_jfieldID<br>_ZN7_JNIEnv17GetStringUTFCharsEP8_jstringPh<br>_ZN7_JNIEnv21ReleaseStringUTFCharsEP8_jstringPKc<br>_ZN7_JNIEnv8ThrowNewEP7_jclassPKc<br>_ZN7_JNIEnv9FindClassEPKc<br>_ZN7_JNIEnv9NewObjectEP7_jclassP10_jmethodIDz<br>libUhfSerialPort.so<br>serial_port |
| apktool_project/lib/armeabi-v7a/libjni_rfid_driver.so | Java_cn_com_example_rfid_driver_RfidDriver_CloseNet<br>Java_cn_com_example_rfid_driver_RfidDriver_CloseUart<br>Java_cn_com_example_rfid_driver_RfidDriver_DownLoad<br>Java_cn_com_example_rfid_driver_RfidDriver_GetAntStatus<br>Java_cn_com_example_rfid_driver_RfidDriver_GetDataFromBuf<br>Java_cn_com_example_rfid_driver_RfidDriver_GetLoss<br>Java_cn_com_example_rfid_driver_RfidDriver_GetRFIDAccessControlEAS<br>Java_cn_com_example_rfid_driver_RfidDriver_GetRFIDAccessControlNumberOfPeople<br>Java_cn_com_example_rfid_driver_RfidDriver_GetRFIDAccessControlTriggerPara<br>Java_cn_com_example_rfid_driver_RfidDriver_GetRFIDAntenna<br>Java_cn_com_example_rfid_driver_RfidDriver_GetRFIDCWStatus<br>Java_cn_com_example_rfid_driver_RfidDriver_GetRFIDDualSingelStatus<br>Java_cn_com_example_rfid_driver_RfidDriver_GetRFIDEnvRssi<br>Java_cn_com_example_rfid_driver_RfidDriver_GetRFIDFastIDStatus<br>Java_cn_com_example_rfid_driver_RfidDriver_GetRFIDFreqTable<br>Java_cn_com_example_rfid_driver_RfidDriver_GetRFIDGPIOStatus<br>Java_cn_com_example_rfid_driver_RfidDriver_GetRFIDGen2Para<br>Java_cn_com_example_rfid_driver_RfidDriver_GetRFIDInventoryBankDataTogether<br>Java_cn_com_example_rfid_driver_RfidDriver_GetRFIDLinkCombination<br>Java_cn_com_example_rfid_driver_RfidDriver_GetRFIDQuerWorkingMode<br>Java_cn_com_example_rfid_driver_RfidDriver_GetRFIDTagFocusStatus<br>Java_cn_com_example_rfid_driver_RfidDriver_GetRFIDWhiteList<br>Java_cn_com_example_rfid_driver_RfidDriver_GetScanWorkWaitTime<br>Java_cn_com_example_rfid_driver_RfidDriver_GetTemp<br>Java_cn_com_example_rfid_driver_RfidDriver_GetTempProt<br>Java_cn_com_example_rfid_driver_RfidDriver_GetUm7Fw<br>Java_cn_com_example_rfid_driver_RfidDriver_GetUm7Hw<br>Java_cn_com_example_rfid_driver_RfidDriver_GetUm7ModuleID<br>Java_cn_com_example_rfid_driver_RfidDriver_GetUm7Region<br>Java_cn_com_example_rfid_driver_RfidDriver_InventorySingle<br>libjni_rfid_driver.so |
| apktool_project/lib/armeabi-v7a/libmmkv.so |  (UHFAF<br>/dev/ashmem<br>JNI_OnLoad<br>fail to get current JNIEnv: %d<br>pthread_mutexattr_settype |
| apktool_project/lib/armeabi-v7a/libModuleAPIJni.so | FirmwareLoadFromSerialPort<br>GetAntsPower<br>GetPowerLimit<br>Java_com_uhf_api_cls_JniModuleAPI_AsyncGetNextTag<br>Java_com_uhf_api_cls_JniModuleAPI_AsyncGetNextTag_1BaseType<br>Java_com_uhf_api_cls_JniModuleAPI_AsyncGetTagCount<br>Java_com_uhf_api_cls_JniModuleAPI_AsyncStartReading<br>Java_com_uhf_api_cls_JniModuleAPI_AsyncStopReading<br>Java_com_uhf_api_cls_JniModuleAPI_BlockErase<br>Java_com_uhf_api_cls_JniModuleAPI_BlockPermaLock<br>Java_com_uhf_api_cls_JniModuleAPI_CloseReader<br>Java_com_uhf_api_cls_JniModuleAPI_CustomCmd_1BaseType<br>Java_com_uhf_api_cls_JniModuleAPI_DataTransportRecv<br>Java_com_uhf_api_cls_JniModuleAPI_DataTransportSend<br>Java_com_uhf_api_cls_JniModuleAPI_EraseDataOnReader<br>Java_com_uhf_api_cls_JniModuleAPI_FirmwareLoadFromSerialPort<br>Java_com_uhf_api_cls_JniModuleAPI_GetDeviceVersion<br>Java_com_uhf_api_cls_JniModuleAPI_GetGPI<br>Java_com_uhf_api_cls_JniModuleAPI_GetGPIEx_1BaseType<br>Java_com_uhf_api_cls_JniModuleAPI_GetHardwareDetails<br>Java_com_uhf_api_cls_JniModuleAPI_GetHardwareDetails_1BaseType<br>Java_com_uhf_api_cls_JniModuleAPI_GetLastDetailError<br>Java_com_uhf_api_cls_JniModuleAPI_GetLastDetailError_1BaseType<br>Java_com_uhf_api_cls_JniModuleAPI_GetNextTag_1BaseType<br>Java_com_uhf_api_cls_JniModuleAPI_GetSDKVersion<br>Java_com_uhf_api_cls_JniModuleAPI_GetTagData<br>Java_com_uhf_api_cls_JniModuleAPI_Get_1GPIEx<br>Java_com_uhf_api_cls_JniModuleAPI_InitReader<br>Java_com_uhf_api_cls_JniModuleAPI_InitReader_1Notype<br>Java_com_uhf_api_cls_JniModuleAPI_KillTag<br>TMR_SR_SerialReader_init<br>TMR_SR_msgAddGEN2DataRead<br>TMR_TF_init_ISO180006B_select<br>TMR_TLA_init_ISO180006B<br>TMR_TagOp_init_GEN2_SecurePassWord<br>TMR_TagOp_init_GEN2_SecureReadData<br>TMR_Tagop_init_GEN2_BlockPermaLock<br>TMR_Tagop_init_GEN2_BlockWrite<br>TMR_Tagop_init_GEN2_Kill<br>TMR_Tagop_init_GEN2_Lock |
| apktool_project/lib/armeabi-v7a/libserial_port.so | Configuring serial port<br>Invalid baudrate<br>Java_android_serialport_SerialPort_close<br>Java_android_serialport_SerialPort_open<br>Opening serial port %s with flags 0x%x<br>libserial_port.so<br>serial_port |
| apktool_project/lib/armeabi-v7a/libserialportJni.so | /dev/ttyS0<br>======cyd openUart re_uart_newtio = %d /n<br>======cyd openUart uartName =%s uart = %d /n<br>Java_com_cyd_serialport_SerialPortControl_closeUart<br>Java_com_cyd_serialport_SerialPortControl_ioControl<br>Java_com_cyd_serialport_SerialPortControl_openUart<br>baudrate error,Unsupported baudrate size = %d <br>closeUart<br>idata_serialport_jni<br>libserialportJni.so |
| apktool_project/lib/armeabi-v7a/libUhfSerialPort.so | Configuring serial port<br>Invalid baudrate<br>Java_com_idata_gxwl_device_reader_dal_SerialPort_close<br>Java_com_idata_gxwl_device_reader_dal_SerialPort_open<br>Opening serial port %s with flags 0x%x<br>_ZN7_JNIEnv10GetFieldIDEP7_jclassPKcS3_<br>_ZN7_JNIEnv11GetIntFieldEP8_jobjectP9_jfieldID<br>_ZN7_JNIEnv11GetMethodIDEP7_jclassPKcS3_<br>_ZN7_JNIEnv11SetIntFieldEP8_jobjectP9_jfieldIDi<br>_ZN7_JNIEnv14DeleteLocalRefEP8_jobject<br>_ZN7_JNIEnv14GetObjectClassEP8_jobject<br>_ZN7_JNIEnv14GetObjectFieldEP8_jobjectP9_jfieldID<br>_ZN7_JNIEnv17GetStringUTFCharsEP8_jstringPh<br>_ZN7_JNIEnv21ReleaseStringUTFCharsEP8_jstringPKc<br>_ZN7_JNIEnv8ThrowNewEP7_jclassPKc<br>_ZN7_JNIEnv9FindClassEPKc<br>_ZN7_JNIEnv9NewObjectEP7_jclassP10_jmethodIDz<br>libUhfSerialPort.so<br>serial_port |
| apktool_project/lib/x86/libmmkv.so | /dev/ashmem<br>JNI_OnLoad<br>fail to get current JNIEnv: %d<br>pthread_mutexattr_settype |
| apktool_project/lib/x86_64/libmmkv.so | /dev/ashmem<br>JNI_OnLoad<br>fail to get current JNIEnv: %d<br>pthread_mutexattr_settype |

## Remaining Native Gap

The JNI boundary is mapped, but native C/C++ source is not recovered. A true 100% source restoration would require vendor source or deeper manual disassembly/decompilation of `libModuleAPIJni.so`, `libjni_rfid_driver.so`, and serial bridge libraries.
