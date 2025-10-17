@echo off
cls
echo ========================================
echo    CHAKSHI - FRESH START
echo ========================================
echo.

echo [1/4] Stopping old processes...
taskkill /F /IM node.exe 2>nul
timeout /t 2 /nobreak >nul

echo [2/4] Starting Backend Server...
start "CHAKSHI BACKEND" cmd /k "cd /d "%~dp0backend" && color 0A && echo ===== BACKEND SERVER ===== && npm run dev"
timeout /t 3 /nobreak >nul

echo [3/4] Starting Frontend Server...
start "CHAKSHI FRONTEND" cmd /k "cd /d "%~dp0frontend" && color 0B && echo ===== FRONTEND SERVER ===== && npm start"

echo [4/4] Done!
echo.
echo ========================================
echo   Servers are starting...
echo ========================================
echo.
echo Backend:  http://localhost:5000
echo Frontend: http://localhost:3000
echo.
echo Wait 30 seconds, then check:
echo   http://localhost:3000
echo.
echo Both terminal windows will stay open.
echo Press Ctrl+C in each to stop.
echo.
pause
