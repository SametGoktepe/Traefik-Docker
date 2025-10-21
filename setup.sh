#!/bin/bash

# Traefik Proxy Manager Setup Script

echo "Setting up Traefik Proxy Manager..."

# Create Docker network
echo "Creating Docker network 'proxy'..."
docker network create proxy 2>/dev/null || echo "Network 'proxy' already exists"

# Copy environment file
if [ ! -f .env ]; then
    echo "Copying environment template..."
    cp environment.env .env
    echo "Please edit .env file with your actual configuration values"
else
    echo ".env file already exists"
fi

# Set proper permissions for acme.json
chmod 600 data/acme.json
echo "Set permissions for acme.json"

# Create logs directory if it doesn't exist
mkdir -p logs

echo "Setup completed!"
echo ""
echo "Next steps:"
echo "1. Edit the .env file with your actual domain and API credentials"
echo "2. Update data/traefik.yml with your email address"
echo "3. Run: docker-compose up -d"
echo "4. Access Traefik dashboard at: https://traefik.nexileth.com"
echo ""
echo "For additional services, add them to data/config.yml"
