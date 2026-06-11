#!/bin/bash

# Docker Build Script for Boutique E-commerce

set -e

echo "🐳 Building Boutique Docker images..."

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker is not running. Please start Docker Desktop."
    exit 1
fi

# Build backend image
echo "🔨 Building backend image..."
docker build -f Dockerfile.backend -t boutique-backend:latest .

# Build frontend image  
echo "🔨 Building frontend image..."
docker build -f Dockerfile.frontend -t boutique-frontend:latest .

echo "✅ Build complete!"
echo ""
echo "To run the application:"
echo "1. Development: docker-compose -f docker-compose.dev.yml up"
echo "2. Production:  docker-compose up"
echo ""
echo "Quick start (development):"
echo "  docker-compose -f docker-compose.dev.yml up -d"
echo ""
echo "Access the application:"
echo "  Frontend: http://localhost:3001"
echo "  Backend API: http://localhost:3000/api"
echo "  Admin: http://localhost:3001/admin/dashboard.html"