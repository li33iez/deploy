# Use an official Python runtime as a parent image
FROM python:3.12-slim

# Set working directory
WORKDIR /app

# Copy requirements and install dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy your Flask app file
COPY app.py .


# Expose Flask port
EXPOSE 5000

# Run Flask (it will detect app.py automatically)
CMD ["flask", "run", "--host=0.0.0.0"]
