@echo off
setlocal
set "APPDIR=%LOCALAPPDATA%\AgentSpace\FactoryConsole"
if not exist "%APPDIR%" mkdir "%APPDIR%"
if not exist "%APPDIR%" goto fail
copy /y "%~dp0FactoryConsole.html" "%APPDIR%\FactoryConsole.html" >nul
if errorlevel 1 goto fail
powershell.exe -NoProfile -NonInteractive -Command "$ErrorActionPreference='Stop'; $menu=[Environment]::GetFolderPath('Programs'); $shortcut=(New-Object -ComObject WScript.Shell).CreateShortcut((Join-Path $menu 'Factory Console.lnk')); $shortcut.TargetPath=(Join-Path $env:APPDIR 'FactoryConsole.html'); $shortcut.WorkingDirectory=$env:APPDIR; $shortcut.Save()"
if errorlevel 1 echo Start menu shortcut unavailable. Open "%APPDIR%\FactoryConsole.html" directly.
start "" "%APPDIR%\FactoryConsole.html"
exit /b 0
:fail
echo Copy failed. Open FactoryConsole.html directly in Edge or Chrome.
pause
exit /b 1
