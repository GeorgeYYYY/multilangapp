FROM python:3.11-slim

WORKDIR /app

# Copy requirements first for better caching
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy application code
COPY . .

# Create start-reload script with minimal memory usage
RUN echo '#!/bin/bash' > /start-reload.sh && \
    echo 'uvicorn app.main:app --host 0.0.0.0 --port 80 --reload --reload-dir /app/app --reload-exclude="*.pyc" --reload-exclude="__pycache__" --workers 1 --access-log --log-level warning' >> /start-reload.sh && \
    chmod +x /start-reload.sh

# Create lightweight start script without reload for memory-constrained environments
RUN echo '#!/bin/bash' > /start-light.sh && \
    echo 'uvicorn app.main:app --host 0.0.0.0 --port 80 --workers 1 --access-log --log-level warning' >> /start-light.sh && \
    chmod +x /start-light.sh

# Create start script without reload for production
RUN echo '#!/bin/bash' > /start.sh && \
    echo 'uvicorn app.main:app --host 0.0.0.0 --port 80 --access-log --log-level info' >> /start.sh && \
    chmod +x /start.sh

EXPOSE 80

CMD ["/start-reload.sh"]
