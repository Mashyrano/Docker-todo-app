#!/bin/bash

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}    Todo App - Docker Setup Script${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

# Check if Docker is installed
echo -e "${YELLOW}Checking Docker installation...${NC}"
if ! command -v docker &> /dev/null; then
    echo -e "${RED}Docker is not installed. Please install Docker Desktop.${NC}"
    echo "Visit: https://www.docker.com/products/docker-desktop"
    exit 1
fi
echo -e "${GREEN}✓ Docker found${NC}"

# Check if Docker Compose is installed
echo -e "${YELLOW}Checking Docker Compose installation...${NC}"
if ! command -v docker-compose &> /dev/null; then
    echo -e "${RED}Docker Compose is not installed. Please install Docker Compose.${NC}"
    exit 1
fi
echo -e "${GREEN}✓ Docker Compose found${NC}"

# Check if .env file exists
if [ ! -f .env ]; then
    echo ""
    echo -e "${YELLOW}Creating .env file from .env.example...${NC}"
    cp .env.example .env
    echo -e "${GREEN}✓ .env file created${NC}"
else
    echo -e "${GREEN}✓ .env file already exists${NC}"
fi

# Build images
echo ""
echo -e "${YELLOW}Building Docker images...${NC}"
docker-compose build

if [ $? -ne 0 ]; then
    echo -e "${RED}Failed to build Docker images${NC}"
    exit 1
fi
echo -e "${GREEN}✓ Docker images built successfully${NC}"

# Start services
echo ""
echo -e "${YELLOW}Starting services...${NC}"
docker-compose up -d

if [ $? -ne 0 ]; then
    echo -e "${RED}Failed to start services${NC}"
    exit 1
fi
echo -e "${GREEN}✓ Services started${NC}"

# Wait for services to be ready
echo ""
echo -e "${YELLOW}Waiting for services to be ready...${NC}"
sleep 5

# Check health
echo -e "${YELLOW}Checking service health...${NC}"

# Check database
if docker-compose exec db psql -U postgres -d todo_db -c "SELECT 1" &> /dev/null; then
    echo -e "${GREEN}✓ Database is ready${NC}"
else
    echo -e "${RED}✗ Database is not ready yet${NC}"
    echo "It may take a moment to initialize. Try: docker-compose logs db"
fi

# Check API
if curl -s http://localhost:3000/api/health &> /dev/null; then
    echo -e "${GREEN}✓ Backend API is ready${NC}"
else
    echo -e "${RED}✗ Backend API is not ready yet${NC}"
    echo "It may take a moment to start. Try: docker-compose logs api"
fi

# Display access information
echo ""
echo -e "${BLUE}========================================${NC}"
echo -e "${GREEN}Setup Complete!${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""
echo -e "${YELLOW}Access your application:${NC}"
echo -e "${BLUE}Frontend:${NC}  http://localhost:5173"
echo -e "${BLUE}Backend:${NC}   http://localhost:3000"
echo -e "${BLUE}Database:${NC}  localhost:5432"
echo ""
echo -e "${YELLOW}Useful commands:${NC}"
echo "  View logs:        docker-compose logs -f"
echo "  Stop services:    docker-compose down"
echo "  Stop and cleanup: docker-compose down -v"
echo "  Open API shell:   docker-compose exec api sh"
echo "  Open DB shell:    docker-compose exec db psql -U postgres -d todo_db"
echo ""
echo -e "${BLUE}For more help, see DOCKER_SETUP.md${NC}"
echo ""
