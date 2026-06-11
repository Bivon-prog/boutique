@echo off
echo ============================================
echo Boutique E-commerce Verification Script
echo ============================================
echo.
echo This script verifies everything is working correctly.
echo.

echo 1. Verifying Node.js installation...
node --version > nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Node.js is not installed!
    echo Please install Node.js from https://nodejs.org/
    goto :end
)
echo ✅ Node.js found:
node --version

echo.
echo 2. Verifying backend dependencies...
if not exist "backend\node_modules" (
    echo ⚠️ Backend dependencies not installed
    echo Run: .\setup.bat or cd backend && npm install
) else (
    echo ✅ Backend dependencies installed
)

echo.
echo 3. Verifying environment configuration...
if not exist ".env" (
    echo ⚠️ .env file not found
    echo Run: .\setup.bat or copy .env.example .env
) else (
    echo ✅ .env file exists
)

echo.
echo 4. Verifying data directories...
if not exist "data" (
    echo ⚠️ data/ directory not found
    echo Run: .\setup.bat or mkdir data
) else (
    echo ✅ data/ directory exists
)

if not exist "uploads" (
    echo ⚠️ uploads/ directory not found
    echo Run: .\setup.bat or mkdir uploads
) else (
    echo ✅ uploads/ directory exists
)

echo.
echo 5. Verifying Docker setup...
docker --version > nul 2>&1
if %errorlevel% neq 0 (
    echo ⚠️ Docker not found (optional)
) else (
    echo ✅ Docker is installed:
    docker --version
)

echo.
echo ============================================
echo ✅ Verification Complete!
echo.
echo Next Steps:
echo.
echo To start the application:
echo   1. Run: .\start-server.bat
echo   2. Open browser to: http://localhost:3000
echo.
echo Test Credentials:
echo   • Customer: customer@example.com / customer123
echo   • Admin: admin@luxeboutique.com / admin123
echo   • M-Pesa Test: 254708374149 (PIN: 1234)
echo.
echo For M-Pesa testing:
echo   1. Login as customer
echo   2. Add items to cart
echo   3. Proceed to checkout
echo   4. Enter test phone: 254708374149
echo   5. Check M-Pesa app for prompt
echo ============================================
echo.

:end
pause