@echo off
echo Starting Boutique E-commerce with Simple Docker Setup...

REM Check if Docker is running
docker info > nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Docker Desktop is not running!
    echo Please start Docker Desktop and try again.
    pause
    exit /b 1
)

echo Building Docker image...
docker-compose -f docker-compose.simple.yml build

echo Starting container...
docker-compose -f docker-compose.simple.yml up -d

echo.
echo ============================================
echo ✅ Boutique is now running in Docker!
echo.
echo 📍 Access your application at:
echo    Frontend: http://localhost:3000
echo    API:      http://localhost:3000/api
echo    Admin:    http://localhost:3000/admin/dashboard.html
echo.
echo 🔧 Useful commands:
echo    View logs: docker-compose -f docker-compose.simple.yml logs -f
echo    Stop:      docker-compose -f docker-compose.simple.yml down
echo    Restart:   docker-compose -f docker-compose.simple.yml restart
echo ============================================
echo.
pause