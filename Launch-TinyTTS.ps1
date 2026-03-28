param(
    [switch]$Center
)

$ErrorActionPreference = "Stop"

$projectDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$exePath = Join-Path $projectDir "bin\Debug\net8.0-windows10.0.19041.0\win-x64\TinyTTS.exe"
$logPath = Join-Path $projectDir "launch.log"
"[$(Get-Date -Format s)] launcher start" | Set-Content -Encoding UTF8 $logPath

try {
    if (-not (Test-Path $exePath)) {
        throw "TinyTTS.exe not found: $exePath"
    }

    "exe=$exePath" | Add-Content $logPath

    if ($Center) {
        "launching exe with --center" | Add-Content $logPath
        Start-Process -FilePath $exePath -WorkingDirectory (Split-Path -Parent $exePath) -ArgumentList "--center"
    }
    else {
        "launching exe" | Add-Content $logPath
        Start-Process -FilePath $exePath -WorkingDirectory (Split-Path -Parent $exePath)
    }

    "launch request submitted" | Add-Content $logPath
}
catch {
    "ERROR: $($_.Exception.Message)" | Add-Content $logPath
    "STACK: $($_.ScriptStackTrace)" | Add-Content $logPath
}
