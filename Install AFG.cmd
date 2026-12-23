@echo off
setlocal
set "AFG_DIR=%LOCALAPPDATA%\Juicy RS\AFG"
if not exist "%~dp0AFG.html" goto missing
if not exist "%~dp0Launch AFG.cmd" goto missing
if not exist "%AFG_DIR%" mkdir "%AFG_DIR%" || goto failed
copy /y "%~dp0AFG.html" "%AFG_DIR%\AFG.html" >nul || goto failed
copy /y "%~dp0Launch AFG.cmd" "%AFG_DIR%\Launch AFG.cmd" >nul || goto failed
powershell.exe -NoProfile -NonInteractive -Command "$ErrorActionPreference='Stop'; $menu=[Environment]::GetFolderPath('Programs'); $shell=New-Object -ComObject WScript.Shell; $link=$shell.CreateShortcut((Join-Path $menu 'AFG.lnk')); $link.TargetPath=(Join-Path $env:AFG_DIR 'Launch AFG.cmd'); $link.WorkingDirectory=$env:AFG_DIR; $link.Save()" || goto failed
echo AFG is installed. Open AFG from your Start menu.
pause
exit /b 0
:missing
echo Extract all files from the ZIP first, then run Install AFG.cmd again.
pause
exit /b 1
:failed
echo Setup could not finish. Close AFG and try the installer again.
pause
exit /b 1
