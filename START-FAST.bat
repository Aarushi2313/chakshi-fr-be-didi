@echo off
cls
echo ========================================
echo    FAST FRONTEND START (No Source Maps)
echo ========================================
echo.
echo This version is MUCH FASTER!
echo Disables source maps for quicker compilation.
echo.
cd /d "%~dp0frontend"

echo Setting fast compilation mode...
set GENERATE_SOURCEMAP=false
set FAST_REFRESH=false
set TSC_COMPILE_ON_ERROR=true

echo.
echo Starting React server (FAST MODE)...
echo Wait 30-60 seconds for "Compiled successfully!"
echo.

npm start

pause
