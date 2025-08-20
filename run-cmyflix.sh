#!/bin/bash

# Start cmyflix using docker-compose
echo "Starting cmyflix..."

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    echo "Error: Docker is not running. Please start Docker Desktop."
    exit 1
fi

# Build and start the container
docker-compose up --build -d

echo "cmyflix is starting..."
echo "Access it at: http://localhost:8080"
echo ""
echo "To view logs: docker-compose logs -f"
echo "To stop: docker-compose down"
