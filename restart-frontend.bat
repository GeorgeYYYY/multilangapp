@echo off
echo 🔄 Restarting Frontend to fix Vue Router warnings...
echo.

cd /d "c:\Users\george-admin\Desktop\projects\create_project\playaround"

echo 📋 This will restart the frontend with fixed routing configuration
echo.

echo 🛑 Stopping frontend container...
docker-compose stop frontend 2>nul

echo 🗑️ Removing frontend container...
docker-compose rm -f frontend 2>nul

echo 🏗️ Rebuilding frontend image...
docker-compose build --no-cache frontend

if %ERRORLEVEL% EQU 0 (
    echo ✅ Build successful!
    echo.
    echo 🚀 Starting frontend service...
    docker-compose up -d frontend
    
    if %ERRORLEVEL% EQU 0 (
        echo ✅ Frontend restarted successfully!
        echo.
        echo 📋 Service URLs:
        echo    Frontend:           https://localhost/
        echo    API Demo:           https://localhost/api-demo
        echo    Python API Docs:    https://localhost/api/python/docs
        echo    C# API Docs:        https://localhost/api/csharp/
        echo.
        echo 📝 Waiting for service to start...
        timeout /t 15 /nobreak >nul
        echo.
        echo 📋 Testing frontend...
        curl -k -s "https://localhost/" -w "Response time: %%{time_total}s\n" --max-time 10 | findstr "playaround" || echo "Frontend not responding properly"
        echo.
        echo 📃 Container logs:
        docker-compose logs --tail=20 frontend
    ) else (
        echo ❌ Failed to start frontend service!
    )
) else (
    echo ❌ Build failed!
)

echo.
echo 💡 Note: The Vue Router warnings should now be resolved.
echo    API documentation links will open in new windows to avoid routing conflicts.
echo.
pause
