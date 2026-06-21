.PHONY: help build up down logs clean restart shell-api shell-db db-dump

help:
	@echo "Available commands:"
	@echo "  make build       - Build Docker images"
	@echo "  make up          - Start all services"
	@echo "  make down        - Stop all services"
	@echo "  make logs        - View logs from all services"
	@echo "  make clean       - Stop services and remove volumes"
	@echo "  make restart     - Restart all services"
	@echo "  make shell-api   - Open shell in API container"
	@echo "  make shell-db    - Open PostgreSQL shell"
	@echo "  make db-dump     - Dump database to SQL file"

build:
	docker-compose build

up:
	docker-compose up -d
	@echo "Services started. Access:"
	@echo "  Frontend: http://localhost:5173"
	@echo "  Backend:  http://localhost:3000"

down:
	docker-compose down

logs:
	docker-compose logs -f

clean:
	docker-compose down -v
	@echo "Services stopped and volumes removed"

restart:
	docker-compose restart

shell-api:
	docker-compose exec api sh

shell-db:
	docker-compose exec db psql -U postgres -d todo_db

db-dump:
	docker-compose exec db pg_dump -U postgres -d todo_db > backup.sql
	@echo "Database dumped to backup.sql"

status:
	docker-compose ps

rebuild:
	docker-compose build --no-cache
	docker-compose up -d

logs-api:
	docker-compose logs -f api

logs-db:
	docker-compose logs -f db

logs-frontend:
	docker-compose logs -f frontend
