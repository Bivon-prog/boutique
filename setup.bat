@echo off
echo ============================================
echo Boutique E-commerce Setup Script
echo ============================================
echo.

echo Step 1: Checking Node.js installation...
node --version > nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Node.js is not installed!
    echo Please install Node.js from https://nodejs.org/
    echo Recommended version: Node.js 18 or later
    pause
    exit /b 1
)
echo ✅ Node.js found: 
node --version

echo.
echo Step 2: Installing backend dependencies...
cd backend
call npm install
cd ..

echo.
echo Step 3: Copying environment files...
if not exist ".env" (
    copy ".env.example" ".env"
    echo ⚠️ Created .env file from template
    echo Please edit .env with your M-Pesa and email settings
) else (
    echo ✅ .env file already exists
)

echo.
echo Step 4: Creating necessary directories...
if not exist "data" mkdir data
if not exist "uploads" mkdir uploads

echo.
echo Step 5: Starting the application...
echo.
echo ============================================
echo ✅ Setup complete!
echo.
echo To start the application:
echo   1. Open a new terminal
echo   2. Run: cd "C:\Users\PC\Desktop\Boutique"
echo   3. Run: start-server.bat
echo.
echo Application will be available at:
echo   • Frontend: http://localhost:3000
echo   • Admin:    http://localhost:3000/admin/dashboard.html
echo.
echo Test credentials:
echo   • Customer: customer@example.com / customer123
echo   • Admin: admin@luxeboutique.com / admin123
echo ============================================
echo.
pause