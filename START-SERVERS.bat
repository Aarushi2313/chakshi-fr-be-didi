@echo off
echo ========================================
echo Starting Chakshi Application
echo ========================================
echo.

cd /d "%~dp0"

echo Starting Backend Server...
start "Chakshi Backend" cmd /k "cd backend && npm run dev"
timeout /t 5 /nobreak > nul

echo Starting Frontend Server...
start "Chakshi Frontend" cmd /k "cd frontend && npm start"

echo.
echo ========================================
echo Both servers are starting...
echo Backend will be on: http://localhost:5000
echo Frontend will be on: http://localhost:3000
echo ========================================
echo.
echo Press any key to exit this window (servers will keep running)
pause > nul
