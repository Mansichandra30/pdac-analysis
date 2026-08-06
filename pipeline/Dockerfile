FROM python:3.11-slim

LABEL maintainer="Mansi Chandra"
LABEL description="PDAC scRNA-seq analysis pipeline"

# Install system dependencies
RUN apt-get update && apt-get install -y \
    gcc \
    g++ \
    && rm -rf /var/lib/apt/lists/*

# Copy and install Python dependencies
COPY requirements.txt /tmp/requirements.txt
RUN pip install --no-cache-dir -r /tmp/requirements.txt

# Set working directory
WORKDIR /pipeline

# Copy scripts
COPY scripts/ /pipeline/scripts/