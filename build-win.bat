@echo off
setlocal
cd /d "%~dp0"
echo Building RIVO AI for Windows x64...
call npm install
if errorlevel 1 goto error
call npm run dist:win
if errorlevel 1 goto error
echo.
echo Done. Installer is in the release folder.
pause
exit /b 0
:error
echo.
echo Build failed. Check the error above.
pause
exit /b 1
