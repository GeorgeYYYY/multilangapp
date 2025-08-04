#!/usr/bin/env python3
"""
Worker service for playaround
Handles background tasks and scheduled jobs.
"""

import os
import requests
import time
from datetime import datetime
from dotenv import load_dotenv

# Load environment variables
load_dotenv()

API_KEY = os.getenv('API_KEY', 'default-api-key')
API_BASE_URL = os.getenv('API_BASE_URL', 'http://backend:80')

def log_message(message):
    """Log a message with timestamp."""
    timestamp = datetime.now().strftime('%Y-%m-%d %H:%M:%S')
    print(f"[{timestamp}] {message}")

def health_check():
    """Check if the backend API is healthy."""
    try:
        response = requests.get(f"{API_BASE_URL}/health", timeout=10)
        if response.status_code == 200:
            log_message("Backend API is healthy")
            return True
        else:
            log_message(f"Backend API returned status {response.status_code}")
            return False
    except Exception as e:
        log_message(f"Failed to check backend health: {str(e)}")
        return False

def process_background_tasks():
    """Process any background tasks."""
    log_message("Processing background tasks...")
    
    # Add your background task logic here
    # Example: cleanup old data, send notifications, etc.
    
    log_message("Background tasks completed")

def main():
    """Main worker function."""
    log_message("Worker started")
    
    # Perform health check
    health_check()
    
    # Process background tasks
    process_background_tasks()
    
    log_message("Worker cycle completed")

if __name__ == "__main__":
    main()
