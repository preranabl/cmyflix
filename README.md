# cmyflix Docker Setup

This setup provides a containerized version of cmyflix for macOS.

## Quick Start

1. **Run the setup** (already completed):
   ```bash
   ./setup-cmyflix.sh
   ```

2. **Add your media files** to:
   - Movies: `/Users/preranablownlama/Movies/cmyflix/Movies/`
   - TV Shows: `/Users/preranablownlama/Movies/cmyflix/TV-Shows/`

3. **Start cmyflix**:
   ```bash
   ./run-cmyflix.sh
   ```

4. **Access cmyflix** at: http://localhost:8080

## Directory Structure

- `/Users/preranablownlama/.config/cmyflix/` - Configuration files
- `/Users/preranablownlama/Movies/cmyflix/` - Your media files
- `./logs/` - Application logs

## Commands

- Start: `./run-cmyflix.sh`
- Stop: `docker-compose down`
- View logs: `docker-compose logs -f`
- Rebuild: `docker-compose up --build -d`

## Configuration

Edit `/Users/preranablownlama/.config/cmyflix/cmyflix.cfg` to modify settings.
