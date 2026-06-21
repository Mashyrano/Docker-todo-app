@echo off
REM Docker Todo App Helper Script for Windows

if "%1"=="" (
    echo Docker Todo App Helper
    echo.
    echo Usage: docker-commands.bat [command]
    echo.
    echo Available commands:
    echo   build       - Build Docker images
    echo   up          - Start all services
    echo   down        - Stop all services
    echo   logs        - View logs from all services
    echo   clean       - Stop services and remove volumes
    echo   restart     - Restart all services
    echo   shell-api   - Open shell in API container
    echo   shell-db    - Open PostgreSQL shell
    echo   status      - Show running containers
    echo   rebuild     - Rebuild images without cache
    goto end
)

if "%1"=="build" (
    docker-compose build
    goto end
)

if "%1"=="up" (
    docker-compose up -d
    echo.
    echo Services started. Access:
    echo   Frontend: http://localhost:5173
    echo   Backend:  http://localhost:3000
    goto end
)

if "%1"=="down" (
    docker-compose down
    goto end
)

if "%1"=="logs" (
    docker-compose logs -f
    goto end
)

if "%1"=="clean" (
    docker-compose down -v
    echo Services stopped and volumes removed
    goto end
)

if "%1"=="restart" (
    docker-compose restart
    goto end
)

if "%1"=="shell-api" (
    docker-compose exec api sh
    goto end
)

if "%1"=="shell-db" (
    docker-compose exec db psql -U postgres -d todo_db
    goto end
)

if "%1"=="status" (
    docker-compose ps
    goto end
)

if "%1"=="rebuild" (
    docker-compose build --no-cache
    docker-compose up -d
    goto end
)

echo Unknown command: %1
echo Type: docker-commands.bat (without arguments) for help
goto end

:end
