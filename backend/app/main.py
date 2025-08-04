import glob
from os import path
from fastapi import FastAPI, Depends, Request, APIRouter
from importlib import import_module
from fastapi.middleware.cors import CORSMiddleware
from fastapi.middleware.gzip import GZipMiddleware
from fastapi.openapi.docs import get_swagger_ui_html
from fastapi.responses import JSONResponse, RedirectResponse

import logging
from sqlalchemy.orm import Session
from app.utils.db import get_db
from app.core import config
from app import schemas
from app.utils import errors

logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)

app = FastAPI(
    title=config.PROJECT_NAME,
    description='playaround API',
    docs_url="/docs",
    redoc_url="/redoc",
    openapi_url="/openapi.json",
    root_path="/api/python",  # 设置root_path以便Traefik代理
    # 移除root_path以避免路径问题
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=[
        "http://localhost", 
        "https://localhost",
        "http://localhost:3000",
        "https://localhost:3000",
        "https://localhost:443",
        "http://localhost:80",
        "*"  # Allow all origins for development - restrict in production
    ],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
    expose_headers=["*"],
)

# -------------------------------------------

app.add_middleware(GZipMiddleware, minimum_size=5000)

# Add CORS preflight handling
@app.options("/{path:path}")
async def options_handler(path: str):
    return JSONResponse(
        content={},
        headers={
            "Access-Control-Allow-Origin": "*",
            "Access-Control-Allow-Methods": "GET, POST, PUT, DELETE, OPTIONS",
            "Access-Control-Allow-Headers": "*",
        }
    )

files = glob.glob("app/routes/*.py")

files.sort()
for f in files:
    route = path.basename(f[:-3])
    if not route.startswith("__"):
        app.include_router(
            import_module("app.routes." + route).router,
            prefix="/" + route,
            tags=[route],
        )

# -------------------------------------------

@app.get("/openapi.json", include_in_schema=False)
async def custom_openapi():
    openapi_schema = app.openapi()
    return openapi_schema

@app.get("/docs", include_in_schema=False)
async def custom_swagger_ui_html(request: Request):
    # 检测是否通过代理访问
    host = request.headers.get("host", "")
    x_forwarded_host = request.headers.get("x-forwarded-host", "")
    
    if x_forwarded_host or "localhost" in host and not ("8083" in host):
        # 通过Traefik代理访问，使用完整路径
        openapi_url = "/api/python/openapi.json"
    else:
        # 直接访问（如localhost:8083），使用相对路径
        openapi_url = "/openapi.json"
    
    return get_swagger_ui_html(
        openapi_url=openapi_url,
        title=f"{app.title} - Swagger UI",
    )

@app.get("/")
async def root():
    return {"message": "Welcome to playaround API"}

@app.get("/health")
async def health_check():
    return {"status": "healthy"}

@app.exception_handler(errors.CustomException)
async def custom_exception_handler(request, exc):
    return JSONResponse(status_code=exc.status, content={"message": exc.message})
