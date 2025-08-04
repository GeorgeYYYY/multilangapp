from pydantic import BaseModel
from typing import Optional, List
from datetime import datetime

class BaseSchema(BaseModel):
    """Base schema with common fields."""
    
    class Config:
        from_attributes = True

class ItemBase(BaseSchema):
    """Base item schema."""
    name: str
    description: Optional[str] = None

class ItemCreate(ItemBase):
    """Item creation schema."""
    pass

class ItemUpdate(ItemBase):
    """Item update schema."""
    name: Optional[str] = None

class Item(ItemBase):
    """Item response schema."""
    id: int
    created_at: datetime
    updated_at: Optional[datetime] = None

class HealthCheck(BaseSchema):
    """Health check response schema."""
    status: str
    timestamp: datetime
