@echo off
setlocal
cd /d "%~dp0"
echo Building and publishing RIVO AI update to Cloudflare R2...
call npm install
if errorlevel 1 goto error
call npm run publish:win
if errorlevel 1 goto error
echo.
echo Update published successfully to Cloudflare R2.
pause
exit /b 0
:error
echo.
echo Publish failed. Check the error above.
pause
exit /b 1
