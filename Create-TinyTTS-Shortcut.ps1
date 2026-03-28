param(
    [string]$ShortcutName = "TinyTTS",
    [string]$DestinationFolder = [Environment]::GetFolderPath("Desktop"),
    [switch]$Center
)

$ErrorActionPreference = "Stop"

$projectDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$exePath = Join-Path $projectDir "bin\Debug\net8.0-windows10.0.19041.0\win-x64\TinyTTS.exe"

if (-not (Test-Path $exePath)) {
    throw "TinyTTS.exe not found: $exePath"
}

if (-not (Test-Path $DestinationFolder)) {
    New-Item -ItemType Directory -Path $DestinationFolder -Force | Out-Null
}

$shortcutPath = Join-Path $DestinationFolder ("{0}.lnk" -f $ShortcutName)
$wsh = New-Object -ComObject WScript.Shell
$shortcut = $wsh.CreateShortcut($shortcutPath)
$shortcut.TargetPath = $exePath
$shortcut.Arguments = if ($Center) { "--center" } else { "" }
$shortcut.WorkingDirectory = Split-Path -Parent $exePath
$shortcut.IconLocation = "$exePath,0"
$shortcut.WindowStyle = 1
$shortcut.Description = "Launch tinyTTS accessibility TTS app"
$shortcut.Save()

Write-Host "Shortcut created: $shortcutPath"
