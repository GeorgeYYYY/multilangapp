import os
from typing import List
from pydantic_settings import BaseSettings

class Settings(BaseSettings):
    PROJECT_NAME: str = "playaround"
    VERSION: str = "1.0.0"
    SECRET_KEY: str = os.getenv("SECRET_KEY", "your-secret-key-here")
    DATABASE_URL: str = os.getenv("DATABASE_URL", "postgresql://user:password@database:5432/dbname")
    DOMAIN: str = os.getenv("DOMAIN", "localhost")

settings = Settings()

# Export settings as individual variables for compatibility
PROJECT_NAME = settings.PROJECT_NAME
VERSION = settings.VERSION
SECRET_KEY = settings.SECRET_KEY
DATABASE_URL = settings.DATABASE_URL
DOMAIN = settings.DOMAIN
