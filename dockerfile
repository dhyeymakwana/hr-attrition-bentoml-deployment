# Base image
FROM python:3.9-slim

# Set working directory
WORKDIR /app

# Copy dependency file
COPY requirements.txt .

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy project files
COPY . .

# Expose BentoML default port
EXPOSE 3000

# Start BentoML service
CMD ["bentoml", "serve", "--production", "codes/predict.py:svc"]
