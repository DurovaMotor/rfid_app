$ErrorActionPreference = 'Stop'

$ProjectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$DefaultJavaHome = 'C:\Users\ooo\.jdks\jdk-21.0.11+10'

if (-not $env:JAVA_HOME -and (Test-Path -LiteralPath $DefaultJavaHome)) {
    $env:JAVA_HOME = $DefaultJavaHome
}

if ($env:JAVA_HOME) {
    $env:Path = "$env:JAVA_HOME\bin;$env:Path"
}

Push-Location $ProjectRoot
try {
    .\gradlew.bat apktoolBuild
} finally {
    Pop-Location
}
