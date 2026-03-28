# tinyTTS (WinUI 3 Accessibility TTS)

## What it does
- Compact window (300px tall, half desktop width minimum 560px)
- Multi-line text box
- `Speak` accent button (same row as text box)
- Voice dropdown, output device dropdown, volume slider (next row)
- `Clear` button on the bottom row
- Starts docked to the left side of the primary display and stays on top

## Run
```powershell
dotnet build
.\Launch-TinyTTS.ps1
```

## Quick launch options
- Pin `Launch-TinyTTS.ps1` to Start/Taskbar (via a shortcut) for one-click launch.
- Or publish and pin the generated `TinyTTS.exe`:
```powershell
dotnet publish -c Release
```
Exe output is under:
`bin\Release\net8.0-windows10.0.19041.0\win-x64\publish\TinyTTS.exe`

## Optional
- Launch centered instead of left-docked:
```powershell
.\Launch-TinyTTS.ps1 -Center
```
