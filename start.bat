@echo off
echo 🚀 Starting Multi-Language Backend Application...
echo.

REM Check if Docker is running
echo 🐳 Checking Docker Desktop status...
docker info >nul 2>&1
if errorlevel 1 (
    echo ⚠️  Docker Desktop is not running!
    echo 📲 Please start Docker Desktop first, then run this script again.
    echo You can start Docker Desktop from the Start menu or desktop shortcut.
    pause
    exit /b 1
)

REM Check if Docker network exists
docker network ls | findstr "app-network" >nul
if errorlevel 1 (
    echo 📡 Creating Docker network...
    docker network create app-network
    if errorlevel 1 (
        echo ❌ Failed to create Docker network. Please check Docker is running properly.
        pause
        exit /b 1
    )
    echo ✅ Network created successfully!
    echo.
)

REM Check if .env file exists
if not exist ".env" (
    echo ⚠️  .env file not found!
    if exist ".env.example" (
        echo 📄 Copying .env.example to .env...
        copy ".env.example" ".env" >nul
        echo ✅ Please edit .env file with your configuration before continuing.
        echo.
    ) else (
        echo ❌ Please create a .env file before starting the application.
        pause
        exit /b 1
    )
)

echo 🐳 Starting Docker containers...
echo.
echo Services that will be started:
echo   • Frontend (Nuxt.js^)      -^> https://localhost
echo   • Python Backend (FastAPI^) -^> https://localhost/api/python
echo   • C# Backend (ASP.NET^)     -^> https://localhost/api/csharp
echo   • PostgreSQL Database      -^> localhost:5432
echo   • PgAdmin                  -^> https://localhost/pgadmin
echo   • Traefik Dashboard        -^> http://localhost:8080
echo.

docker-compose up --build -d

echo.
echo 🎉 Application started successfully!
echo.
echo 📋 Access URLs:
echo    Frontend:           https://localhost
echo    Python API Docs:    https://localhost/api/python/docs
echo    C# API Docs:        https://localhost/api/csharp/
echo    PgAdmin:            https://localhost/pgadmin
echo    Traefik Dashboard:  http://localhost:8080
echo.
echo 📝 Note: If using self-signed certificates, your browser will show a security warning.
echo          Click 'Advanced' and 'Proceed' to continue.
echo.
echo 🛑 To stop all services, run: docker-compose down
echo.
pause
