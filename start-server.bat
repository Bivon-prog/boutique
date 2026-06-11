@echo off
echo ============================================
echo Boutique E-commerce Server
echo ============================================
echo.

echo Checking Node.js...
node --version > nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Node.js is not installed or not in PATH
    pause
    exit /b 1
)

echo Starting backend server on port 3000...
cd backend
node --experimental-sqlite index.js