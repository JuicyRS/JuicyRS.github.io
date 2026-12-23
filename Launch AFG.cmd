@echo off
setlocal
set "AFG_HTML=%~dp0AFG.html"
set "AFG_PROFILE=%LOCALAPPDATA%\Juicy RS\AFG Player Data"
set "EDGE=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
if not exist "%EDGE%" set "EDGE=%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"
if not exist "%EDGE%" (
  echo Microsoft Edge is required to run AFG.
  pause
  exit /b 1
)
if not exist "%AFG_HTML%" (
  echo Run Install AFG.cmd to restore the game files.
  pause
  exit /b 1
)
for /f "usebackq delims=" %%U in (`powershell.exe -NoProfile -NonInteractive -Command "([uri]$env:AFG_HTML).AbsoluteUri"`) do set "AFG_URL=%%U"
if not defined AFG_URL exit /b 1
start "" "%EDGE%" "--user-data-dir=%AFG_PROFILE%" "--app=%AFG_URL%" --no-first-run
