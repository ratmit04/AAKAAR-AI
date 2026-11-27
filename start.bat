@echo off
echo ==========================================
echo   Aakaar AI — Starting Server
echo ==========================================
echo.
echo [1/2] Checking frontend build...
if not exist "%~dp0frontend\dist\index.html" (
    echo Frontend not built! Building now...
    cd "%~dp0frontend"
    call npm install
    call npm run build
    cd "%~dp0"
)
echo.
echo [2/2] Starting Aakaar AI server on http://localhost:8000
echo       Press Ctrl+C to stop.
echo.
python "%~dp0server.py"
pause
