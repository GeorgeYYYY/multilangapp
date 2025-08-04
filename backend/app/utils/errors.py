class CustomException(Exception):
    """Custom exception class for API errors."""
    
    def __init__(self, message: str, status: int = 400):
        self.message = message
        self.status = status
        super().__init__(self.message)

class ValidationError(CustomException):
    """Validation error exception."""
    
    def __init__(self, message: str = "Validation failed"):
        super().__init__(message, 400)

class NotFoundError(CustomException):
    """Not found error exception."""
    
    def __init__(self, message: str = "Resource not found"):
        super().__init__(message, 404)

class UnauthorizedError(CustomException):
    """Unauthorized error exception."""
    
    def __init__(self, message: str = "Unauthorized"):
        super().__init__(message, 401)

class ForbiddenError(CustomException):
    """Forbidden error exception."""
    
    def __init__(self, message: str = "Forbidden"):
        super().__init__(message, 403)
