$ErrorActionPreference = 'Stop'

$ProjectRoot = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
$SourceProject = Join-Path $ProjectRoot 'apktool_project'
$VariantProject = Join-Path $ProjectRoot 'work\rebuilt_variant\apktool_project'
$ApktoolJar = Join-Path $ProjectRoot 'tools\apktool_3.0.1.jar'
$BuildTools = 'C:\Users\ooo\AppData\Local\Android\Sdk\build-tools\37.0.0'
$Zipalign = Join-Path $BuildTools 'zipalign.exe'
$ApkSigner = Join-Path $BuildTools 'apksigner.bat'
$Keytool = 'C:\Users\ooo\.jdks\jdk-21.0.11+10\bin\keytool.exe'
$JavaHome = 'C:\Users\ooo\.jdks\jdk-21.0.11+10'
$OutputDir = Join-Path $ProjectRoot 'build\outputs\apk'
$UnsignedApk = Join-Path $OutputDir 'rebuilt_unsigned.apk'
$AlignedApk = Join-Path $OutputDir 'rebuilt_aligned_unsigned.apk'
$SignedApk = Join-Path $OutputDir 'rebuilt.apk'
$KeystoreDir = Join-Path $ProjectRoot 'work\signing'
$Keystore = Join-Path $KeystoreDir 'rebuilt-debug.keystore'
$Alias = 'rebuilt'
$StorePass = 'rebuiltpass'
$KeyPass = 'rebuiltpass'

if (-not (Test-Path -LiteralPath $SourceProject)) {
    throw "Missing source Apktool project: $SourceProject"
}
if (-not (Test-Path -LiteralPath $ApktoolJar)) {
    throw "Missing Apktool jar: $ApktoolJar"
}
if (-not (Test-Path -LiteralPath $Zipalign)) {
    throw "Missing zipalign: $Zipalign"
}
if (-not (Test-Path -LiteralPath $ApkSigner)) {
    throw "Missing apksigner: $ApkSigner"
}
if (-not (Test-Path -LiteralPath $Keytool)) {
    throw "Missing keytool: $Keytool"
}

$env:JAVA_HOME = $JavaHome
$env:Path = "$env:JAVA_HOME\bin;$env:Path"

$WorkRoot = (Resolve-Path -LiteralPath (Join-Path $ProjectRoot 'work')).Path
$VariantParent = Join-Path $ProjectRoot 'work\rebuilt_variant'
$ResolvedVariantParent = if (Test-Path -LiteralPath $VariantParent) {
    (Resolve-Path -LiteralPath $VariantParent).Path
} else {
    [System.IO.Path]::GetFullPath($VariantParent)
}
if (-not $ResolvedVariantParent.StartsWith($WorkRoot, [System.StringComparison]::OrdinalIgnoreCase)) {
    throw "Refusing to modify path outside work directory: $ResolvedVariantParent"
}

foreach ($dir in @((Split-Path -Parent $VariantProject), $OutputDir, $KeystoreDir)) {
    New-Item -ItemType Directory -Force -Path $dir | Out-Null
}

if (Test-Path -LiteralPath $VariantProject) {
    $ResolvedVariantProject = (Resolve-Path -LiteralPath $VariantProject).Path
    if (-not $ResolvedVariantProject.StartsWith($WorkRoot, [System.StringComparison]::OrdinalIgnoreCase)) {
        throw "Refusing to delete path outside work directory: $ResolvedVariantProject"
    }
    Remove-Item -LiteralPath $VariantProject -Recurse -Force
}
Copy-Item -LiteralPath $SourceProject -Destination $VariantProject -Recurse

$Manifest = Join-Path $VariantProject 'AndroidManifest.xml'
$ManifestText = Get-Content -LiteralPath $Manifest -Raw -Encoding UTF8
$ManifestText = $ManifestText.Replace('package="com.uhf.uhfdemo"', 'package="com.uhf.uhfdemo.rebuilt"')
$ManifestText = $ManifestText.Replace('android:authorities="com.uhf.uhfdemo.InitProvider"', 'android:authorities="com.uhf.uhfdemo.rebuilt.InitProvider"')
Set-Content -LiteralPath $Manifest -Value $ManifestText -Encoding UTF8

foreach ($strings in @(
    (Join-Path $VariantProject 'res\values\strings.xml'),
    (Join-Path $VariantProject 'res\values-zh\strings.xml')
)) {
    if (Test-Path -LiteralPath $strings) {
        $text = Get-Content -LiteralPath $strings -Raw -Encoding UTF8
        $text = [regex]::Replace($text, '<string name="app_name">.*?</string>', '<string name="app_name">UHFDemo rebuilt</string>')
        Set-Content -LiteralPath $strings -Value $text -Encoding UTF8
    }
}

if (Test-Path -LiteralPath $UnsignedApk) { Remove-Item -LiteralPath $UnsignedApk -Force }
if (Test-Path -LiteralPath $AlignedApk) { Remove-Item -LiteralPath $AlignedApk -Force }
if (Test-Path -LiteralPath $SignedApk) { Remove-Item -LiteralPath $SignedApk -Force }

& java -jar $ApktoolJar b $VariantProject -o $UnsignedApk
if ($LASTEXITCODE -ne 0) {
    throw "Apktool build failed with exit code $LASTEXITCODE"
}

& $Zipalign -p -f 4 $UnsignedApk $AlignedApk
if ($LASTEXITCODE -ne 0) {
    throw "zipalign failed with exit code $LASTEXITCODE"
}

if (-not (Test-Path -LiteralPath $Keystore)) {
    & $Keytool -genkeypair `
        -keystore $Keystore `
        -storepass $StorePass `
        -keypass $KeyPass `
        -alias $Alias `
        -keyalg RSA `
        -keysize 2048 `
        -validity 3650 `
        -dname 'CN=RFID Rebuilt,O=Codex,C=CN'
    if ($LASTEXITCODE -ne 0) {
        throw "keytool failed with exit code $LASTEXITCODE"
    }
}

& $ApkSigner sign `
    --ks $Keystore `
    --ks-key-alias $Alias `
    --ks-pass "pass:$StorePass" `
    --key-pass "pass:$KeyPass" `
    --out $SignedApk `
    $AlignedApk
if ($LASTEXITCODE -ne 0) {
    throw "apksigner sign failed with exit code $LASTEXITCODE"
}

& $ApkSigner verify --verbose --print-certs $SignedApk
if ($LASTEXITCODE -ne 0) {
    throw "apksigner verify failed with exit code $LASTEXITCODE"
}

$OutputsDir = 'C:\Users\ooo\Documents\Codex\2026-06-18\rfid-app\outputs'
New-Item -ItemType Directory -Force -Path $OutputsDir | Out-Null
Copy-Item -LiteralPath $SignedApk -Destination (Join-Path $OutputsDir 'rebuilt.apk') -Force

Write-Output "SIGNED_APK=$SignedApk"
