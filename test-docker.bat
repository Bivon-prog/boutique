@echo off
echo Testing Docker setup...

echo 1. Checking Docker Desktop...
docker --version
if %errorlevel% neq 0 (
    echo ❌ Docker is not installed or not in PATH
    goto :error
)

echo 2. Checking Docker Compose...
docker-compose --version
if %errorlevel% neq 0 (
    echo ❌ Docker Compose is not installed
    goto :error
)

echo 3. Testing Docker daemon...
docker info > nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Docker Desktop is not running
    echo Please start Docker Desktop from the system tray
    goto :error
)

echo.
echo ✅ All Docker checks passed!
echo.
echo You can now run:
echo   run-docker.bat    - To build and start your application
echo.
echo Or manually:
echo   docker-compose -f docker-simple.yml up --build
echo.
pause
exit /b 0

:error
echo.
echo ❌ Docker setup failed
echo.
echo Please ensure:
echo   1. Docker Desktop is installed
echo   2. Docker Desktop is running (check system tray)
echo   3. Docker is added to your PATH
echo.
pause
exit /b 1