@echo off
echo ============================================
echo Starting Boutique E-commerce in Docker...
echo ============================================
echo.

REM Check if Docker is running
docker info > nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Docker Desktop is not running!
    echo Please start Docker Desktop and try again.
    pause
    exit /b 1
)

echo Building and starting containers...
docker-compose up --build -d

echo.
echo ============================================
echo ✅ Boutique is now running in Docker!
echo.
echo 📍 Access your application at:
echo    Frontend: http://localhost:3001
echo    API:      http://localhost:3001/api
echo    Admin:    http://localhost:3001/admin/dashboard.html
echo.
echo 🔧 Useful commands:
echo    View logs: docker-compose logs -f
echo    Stop:      docker-compose down
echo ============================================
echo.
