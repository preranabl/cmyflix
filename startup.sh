#!/bin/bash
echo "Starting cmyflix..."
echo "Configuration:"
cat /etc/cmyflix/cmyflix.cfg

echo ""
echo "Checking media directories..."
ls -la /media/movies/

echo ""
echo "Creating output directories..."
mkdir -p /app/html/shows /app/html/movies

echo ""
echo "Running cmyflix..."
cd /app
exec /usr/local/bin/cmyflix "$@"
