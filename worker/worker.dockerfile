FROM python:3.11-slim

WORKDIR /app

# Install cron
RUN apt-get update && apt-get install -y cron && rm -rf /var/lib/apt/lists/*

# Copy requirements and install dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy application code
COPY . .

# Setup cron job
RUN echo "*/5 * * * * cd /app && python worker.py >> /var/log/cron.log 2>&1" | crontab -

# Create log file
RUN touch /var/log/cron.log

CMD ["cron", "-f"]
