@echo off
echo ========================================
echo    CHAKSHI - LEGAL PLATFORM LAUNCHER
echo ========================================
echo.

REM Kill any existing node processes
echo [1/4] Stopping existing servers...
taskkill /F /IM node.exe 2>nul
timeout /t 2 /nobreak >nul

REM Start Backend Server
echo.
echo [2/4] Starting Backend Server (Port 5000)...
start "Chakshi Backend" cmd /k "cd backend && npm run dev"
timeout /t 5 /nobreak >nul

REM Start Frontend Server
echo.
echo [3/4] Starting Frontend Server (Port 3000)...
start "Chakshi Frontend" cmd /k "cd frontend && npm start"

echo.
echo [4/4] Servers are starting...
echo.
echo ========================================
echo   CHAKSHI IS LAUNCHING!
echo ========================================
echo.
echo Backend:  http://localhost:5000
echo Frontend: http://localhost:3000
echo API Docs: http://localhost:5000/api/docs
echo.
echo Tip: Wait 10-15 seconds for servers to fully start
echo.
pause
