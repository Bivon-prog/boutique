#!/bin/bash

# Docker Run Script for Boutique E-commerce

set -e

echo "🚀 Starting Boutique E-commerce with Docker..."

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker is not running. Please start Docker Desktop."
    exit 1
fi

# Parse command line arguments
MODE="dev"
while [[ $# -gt 0 ]]; do
    case $1 in
        -p|--production)
            MODE="prod"
            shift
            ;;
        -d|--detach)
            DETACH="-d"
            shift
            ;;
        -h|--help)
            echo "Usage: ./docker-run.sh [OPTIONS]"
            echo ""
            echo "Options:"
            echo "  -p, --production   Run in production mode"
            echo "  -d, --detach       Run in detached mode"
            echo "  -h, --help         Show this help message"
            exit 0
            ;;
        *)
            echo "Unknown option: $1"
            exit 1
            ;;
    esac
done

# Set compose file based on mode
if [ "$MODE" = "prod" ]; then
    COMPOSE_FILE="docker-compose.yml"
    echo "🏭 Starting in PRODUCTION mode..."
else
    COMPOSE_FILE="docker-compose.dev.yml"
    echo "🔧 Starting in DEVELOPMENT mode..."
fi

# Check if images need to be built
if [ "$MODE" = "prod" ]; then
    echo "🔨 Building images..."
    docker-compose -f $COMPOSE_FILE build
fi

# Start the containers
echo "🚀 Starting containers..."
docker-compose -f $COMPOSE_FILE up $DETACH

if [ -z "$DETACH" ]; then
    echo ""
    echo "📢 Press Ctrl+C to stop the containers"
else
    echo ""
    echo "✅ Containers started in background!"
    echo ""
    echo "Application URLs:"
    echo "  Frontend: http://localhost:3001"
    echo "  Backend API: http://localhost:3000/api"
    echo "  Admin Panel: http://localhost:3001/admin/dashboard.html"
    
    if [ "$MODE" = "dev" ]; then
        echo "  Database Viewer: http://localhost:3002"
        echo "  MailHog (Email Testing): http://localhost:8025"
    fi
    
    echo ""
    echo "Useful commands:"
    echo "  View logs: docker-compose -f $COMPOSE_FILE logs -f"
    echo "  Stop: docker-compose -f $COMPOSE_FILE down"
    echo "  Restart: docker-compose -f $COMPOSE_FILE restart"
fi