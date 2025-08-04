# playaround

A full stack web application built with Nuxt.js frontend and multiple backend services (Python FastAPI and C# ASP.NET Core), containerized with Docker and served over HTTPS with Traefik.

## Tech Stack

- **Frontend**: Nuxt.js 3 with Tailwind CSS
- **Backend**: 
  - FastAPI (Python) 
  - ASP.NET Core Web API (C#)
- **Database**: PostgreSQL (shared by both backends)
- **Containerization**: Docker & Docker Compose
- **Reverse Proxy**: Traefik with HTTPS

## Prerequisites

- Docker and Docker Compose
- Create the external network: `docker network create app-network`

## Quick Start

### Option 1: Use with Your Own SSL Certificates

1. **Add your SSL certificates:**
   - Place your SSL certificate files in `traefik/ssl/`:
     - `server.crt` (your SSL certificate from GoDaddy/other CA)
     - `server.key` (your SSL private key)
   
2. **Enable the certificates:**
   - Edit `traefik/certificates.yml`
   - Uncomment the TLS configuration section
   
3. **Start the application:**
   ```bash
   docker-compose up --build
   ```

### Option 2: Quick Start (Temporary Certificates)

1. **Start immediately with auto-generated certificates:**
   ```bash
   docker-compose up --build
   ```
   
   Traefik will automatically generate temporary self-signed certificates.

2. **Access the application:**
   - Frontend: https://localhost (or your domain)
   - Python Backend API Documentation: https://localhost/api/python/docs (or your domain)
   - C# Backend API Documentation: https://localhost/api/csharp/ (or your domain)
   - PgAdmin Database Interface: https://localhost/pgadmin (or your domain)
   - Traefik Dashboard: http://localhost:8080

**Note:** With temporary certificates, browsers will show a security warning. Click "Advanced" and "Proceed" to continue.

## Development

### Local Development (without Docker)

#### Python Backend
```bash
cd backend
pip install -r requirements.txt
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
```

#### C# Backend
```bash
cd backend-csharp
dotnet restore
dotnet run
```

#### Frontend
```bash
cd frontend
npm install
npm run dev
```

### With Docker (recommended)
```bash
docker-compose up --build
```

## Project Structure

```
playaround/
├── backend/                 # FastAPI backend (Python)
│   ├── app/
│   │   ├── api/            # API routes
│   │   ├── core/           # Core configurations
│   │   └── main.py         # FastAPI application
│   ├── backend.dockerfile  # Backend container configuration
│   └── requirements.txt
├── backend-csharp/         # ASP.NET Core backend (C#)
│   ├── Controllers/        # API controllers
│   ├── Data/              # Entity Framework DbContext
│   ├── Models/            # Data models and DTOs
│   ├── Services/          # Business logic services
│   ├── Program.cs         # Application entry point
│   ├── Dockerfile         # C# backend container configuration
│   └── BackendCSharp.csproj
├── frontend/               # Nuxt.js frontend
│   ├── pages/             # Vue pages
│   ├── Dockerfile
│   └── package.json
├── worker/                # Background worker service
│   ├── worker.py          # Worker script
│   ├── worker.dockerfile  # Worker container configuration
│   └── requirements.txt
├── traefik/               # Traefik reverse proxy
│   ├── ssl/              # SSL certificates directory
│   │   ├── server.crt    # Your SSL certificate (place your GoDaddy cert here)
│   │   ├── server.key    # Your SSL private key (place your GoDaddy key here)
│   │   └── README.md     # Instructions for SSL certificates
│   ├── certificates.yml  # TLS certificate configuration
│   └── traefik.yml       # Traefik configuration
├── docker-compose.yml     # Docker services configuration
└── .env                   # Environment variables
```

## Services

- **Frontend**: Nuxt.js application served via Traefik
- **Python Backend**: FastAPI application with auto-reload (路径: `/api/python/*`)
- **C# Backend**: ASP.NET Core Web API with Entity Framework (路径: `/api/csharp/*`)
- **Database**: PostgreSQL with persistent storage (shared by both backends)
- **PgAdmin**: Web-based PostgreSQL administration
- **Worker**: Background task processor with cron scheduling
- **Traefik**: Reverse proxy with HTTPS termination and path-based routing

## API Routing

The application uses path-based routing to distinguish between different backend services:

- **Python FastAPI**: `https://your-domain.com/api/python/*`
  - Example: `https://your-domain.com/api/python/docs` (Swagger documentation)
  
- **C# ASP.NET Core**: `https://your-domain.com/api/csharp/*` 
  - Example: `https://your-domain.com/api/csharp/api/items` (Items API)
  - Example: `https://your-domain.com/api/csharp/` (Swagger documentation)

## Environment Variables

Copy `.env.example` to `.env` and configure:

- `PROJECT_SUFFIX` - Project container prefix
- `DOMAIN` - Domain name (localhost)
- `CERT_CONFIG` - Certificate configuration path
- `POSTGRES_DB` - Database name
- `POSTGRES_USER` - Database user
- `POSTGRES_PASSWORD` - Database password
- `PGADMIN_DEFAULT_EMAIL` - PgAdmin login email
- `PGADMIN_DEFAULT_PASSWORD` - PgAdmin login password
- `SECRET_KEY` - JWT secret key
- `API_KEY` - Worker service API key

## License

This project is licensed under the MIT License.
