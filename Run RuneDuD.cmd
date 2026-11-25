@echo off
setlocal

set "VC_RUNTIME_DIR=%SystemRoot%\System32"
if exist "%VC_RUNTIME_DIR%\vcruntime140.dll" if exist "%VC_RUNTIME_DIR%\vcruntime140_1.dll" if exist "%VC_RUNTIME_DIR%\msvcp140.dll" goto launch

echo Installing Microsoft Visual C++ x64 runtime...
"%~dp0dependencies\VC_redist.x64.exe" /install /quiet /norestart
set "VC_EXIT=%ERRORLEVEL%"
if not "%VC_EXIT%"=="0" if not "%VC_EXIT%"=="1638" if not "%VC_EXIT%"=="3010" (
    echo Microsoft Visual C++ runtime installation failed with exit code %VC_EXIT%.
    echo Please install dependencies\VC_redist.x64.exe manually and try again.
    pause
    exit /b %VC_EXIT%
)

if not exist "%VC_RUNTIME_DIR%\vcruntime140.dll" (
    echo Microsoft Visual C++ runtime is still unavailable. A Windows restart may be required.
    pause
    exit /b 1
)

:launch
start "" "%~dp0RuneDuD_Qt6.exe"
exit /b 0
