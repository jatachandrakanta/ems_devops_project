
# Python base image
FROM python:3.12-slim

# Container working directory
WORKDIR /app

# Python environment settings
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Install dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy project files
COPY . .

# Start Django using Gunicorn
CMD ["gunicorn", "ems.wsgi:application", "--bind", "0.0.0.0:8000"]
