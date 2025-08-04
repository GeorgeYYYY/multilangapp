from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session
from typing import List
from app.utils.db import get_db
from app import schemas
from app.utils.errors import NotFoundError

router = APIRouter()

@router.get("/")
@router.get("")  # Handle both /items/ and /items
async def get_items(db: Session = Depends(get_db)):
    """Get all items."""
    # This is a sample implementation
    # Replace with your actual database queries
    sample_items = [
        {
            "id": 1,
            "name": "Item 1",
            "description": "First item",
            "created_at": "2025-01-01T00:00:00",
            "updated_at": None
        },
        {
            "id": 2,
            "name": "Item 2", 
            "description": "Second item",
            "created_at": "2025-01-01T00:00:00",
            "updated_at": None
        }
    ]
    return sample_items

@router.get("/{item_id}")
async def get_item(item_id: int, db: Session = Depends(get_db)):
    """Get item by ID."""
    if item_id > 2:
        raise NotFoundError(f"Item with id {{item_id}} not found")
    
    return {
        "id": item_id,
        "name": f"Item {{item_id}}",
        "description": f"Item {{item_id}} description",
        "created_at": "2025-01-01T00:00:00",
        "updated_at": None
    }

@router.post("/")
@router.post("")  # Handle both /items/ and /items
async def create_item(item: schemas.ItemCreate, db: Session = Depends(get_db)):
    """Create new item."""
    # Implement your item creation logic here
    return {
        "id": 999,
        "name": item.name,
        "description": item.description,
        "created_at": "2025-01-01T00:00:00",
        "updated_at": None
    }
