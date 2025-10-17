@echo off
title Chakshi - Complete Setup and Start
color 0A

echo.
echo ============================================================
echo               CHAKSHI - COMPLETE SETUP
echo ============================================================
echo.

cd /d "%~dp0"

echo [1/5] Stopping any existing servers...
taskkill /F /IM node.exe 2>nul
timeout /t 2 /nobreak > nul
echo     Done!

echo.
echo [2/5] Installing Backend Dependencies...
cd backend
if not exist node_modules (
    call npm install
) else (
    echo     Already installed, skipping...
)

echo.
echo [3/5] Installing Frontend Dependencies...
cd ..\frontend
if not exist node_modules (
    call npm install
) else (
    echo     Already installed, skipping...
)

echo.
echo [4/5] Starting Backend Server...
cd ..\backend
start "Chakshi Backend" cmd /k "color 0B && echo Starting Backend... && npm run dev"
timeout /t 5 /nobreak > nul

echo.
echo [5/5] Starting Frontend Server...
cd ..\frontend
start "Chakshi Frontend" cmd /k "color 0E && echo Starting Frontend... && npm start"

echo.
echo ============================================================
echo                    SETUP COMPLETE!
echo ============================================================
echo.
echo Backend will be ready at: http://localhost:5000
echo Frontend will be ready at: http://localhost:3000
echo.
echo Wait 30-60 seconds for React to compile...
echo Browser will open automatically when ready.
echo.
echo Press any key to close this window (servers will keep running)
echo ============================================================
pause >nul
