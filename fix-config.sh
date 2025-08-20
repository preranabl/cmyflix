#!/bin/bash

# Fix cmyflix configuration
echo "Fixing cmyflix configuration..."

# Stop the current container
echo "Stopping current container..."
docker-compose down

# Generate proper config using cmyflix itself
echo "Generating proper configuration file..."
docker run --rm cmyflix-cmyflix:latest /usr/local/bin/cmyflix --gen-config > cmyflix.cfg.new

# Get your TMDB API key
echo "Enter your TMDB API key:"
read -r TMDB_API_KEY

# Replace the default key with yours in the generated config
sed -i.bak "s/your_api_key_here/$TMDB_API_KEY/g" cmyflix.cfg.new || \
sed -i.bak "s/INSERT_YOUR_API_KEY_HERE/$TMDB_API_KEY/g" cmyflix.cfg.new || \
sed -i.bak "s/api_key = .*/api_key = $TMDB_API_KEY/g" cmyflix.cfg.new

# Update paths in the config for Docker environment
sed -i.bak "s|/path/to/movies|/media/movies/Movies|g" cmyflix.cfg.new
sed -i.bak "s|/path/to/tv|/media/movies/TV-Shows|g" cmyflix.cfg.new
sed -i.bak "s|bind_address = .*|bind_address = 0.0.0.0|g" cmyflix.cfg.new
sed -i.bak "s|port = .*|port = 8080|g" cmyflix.cfg.new

# Replace the old config
mv cmyflix.cfg.new cmyflix.cfg
rm -f cmyflix.cfg.bak

echo "✓ Updated configuration file"
echo "✓ TMDB API key: $TMDB_API_KEY"

# Show the config for verification
echo ""
echo "Configuration preview:"
echo "===================="
head -20 cmyflix.cfg
echo "===================="

# Rebuild and start
echo ""
echo "Rebuilding and starting container..."
docker-compose up --build -d

echo ""
echo "Container started! Check logs with: docker-compose logs -f"
echo "Access cmyflix at: http://localhost:8080"
