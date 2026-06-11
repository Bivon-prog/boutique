@echo off
echo ============================================
echo M-Pesa Integration Test
echo ============================================
echo.
echo This script tests the M-Pesa payment functionality
echo.

echo 1. Testing server connectivity...
curl -s -o nul -w "HTTP Status: %%{http_code}\n" http://localhost:3000/api/products
if %errorlevel% neq 0 (
    echo ❌ Server is not running
    echo Please start the server first: start-server.bat
    pause
    exit /b 1
)

echo.
echo 2. Testing M-Pesa API endpoint...
echo Note: This requires a valid JWT token and order ID
echo.
echo To test M-Pesa payment:
echo   1. Login as customer: customer@example.com / customer123
echo   2. Add items to cart and proceed to checkout
echo   3. Use test phone: 254708374149 (PIN: 1234)
echo   4. The payment should prompt on your M-Pesa app
echo.
echo Important M-Pesa configuration:
echo   - Callback URL: http://localhost:3000/api/payments/mpesa-callback
echo   - Sandbox environment
echo   - Shortcode: 174379
echo.
echo Test Credentials Summary:
echo   • Customer: customer@example.com / customer123
echo   • Admin: admin@luxeboutique.com / admin123
echo   • M-Pesa Test Phone: 254708374149 (PIN: 1234)
echo.
pause