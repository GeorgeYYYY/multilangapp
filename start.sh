#!/bin/bash

echo "🚀 Starting Multi-Language Backend Application..."
echo ""

# Check if Docker network exists
if ! docker network ls | grep -q "app-network"; then
    echo "📡 Creating Docker network..."
    docker network create app-network
    echo "✅ Network created successfully!"
    echo ""
fi

# Check if .env file exists
if [ ! -f ".env" ]; then
    echo "⚠️  .env file not found!"
    if [ -f ".env.example" ]; then
        echo "📄 Copying .env.example to .env..."
        cp .env.example .env
        echo "✅ Please edit .env file with your configuration before continuing."
        echo ""
    else
        echo "❌ Please create a .env file before starting the application."
        exit 1
    fi
fi

echo "🐳 Starting Docker containers..."
echo ""
echo "Services that will be started:"
echo "  • Frontend (Nuxt.js)      -> https://localhost"
echo "  • Python Backend (FastAPI) -> https://localhost/api/python"
echo "  • C# Backend (ASP.NET)     -> https://localhost/api/csharp"
echo "  • PostgreSQL Database      -> localhost:5432"
echo "  • PgAdmin                  -> https://localhost/pgadmin"
echo "  • Traefik Dashboard        -> http://localhost:8080"
echo ""

docker-compose up --build -d

echo ""
echo "🎉 Application started successfully!"
echo ""
echo "📋 Access URLs:"
echo "   Frontend:           https://localhost"
echo "   Python API Docs:    https://localhost/api/python/docs"
echo "   C# API Docs:        https://localhost/api/csharp/"
echo "   PgAdmin:            https://localhost/pgadmin"
echo "   Traefik Dashboard:  http://localhost:8080"
echo ""
echo "📝 Note: If using self-signed certificates, your browser will show a security warning."
echo "         Click 'Advanced' and 'Proceed' to continue."
echo ""
echo "🛑 To stop all services, run: docker-compose down"
