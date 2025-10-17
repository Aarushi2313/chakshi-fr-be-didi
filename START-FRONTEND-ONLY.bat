@echo off
echo ========================================
echo    STARTING CHAKSHI FRONTEND
echo ========================================
echo.
cd /d "%~dp0frontend"
echo Current directory: %CD%
echo.
echo Starting React development server...
echo This may take 30-60 seconds to compile.
echo.
echo Once you see "Compiled successfully!", 
echo your browser will open automatically.
echo.
echo Keep this window open!
echo.
npm start
pause
