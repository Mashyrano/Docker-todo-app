# Docker Todo App Helper Script for PowerShell

param(
    [Parameter(Mandatory=$false)]
    [string]$Command = ""
)

function Show-Help {
    Write-Host "Docker Todo App Helper" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Usage: .\docker-commands.ps1 -Command [command]" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Available commands:" -ForegroundColor Cyan
    Write-Host "  build       - Build Docker images"
    Write-Host "  up          - Start all services"
    Write-Host "  down        - Stop all services"
    Write-Host "  logs        - View logs from all services"
    Write-Host "  clean       - Stop services and remove volumes"
    Write-Host "  restart     - Restart all services"
    Write-Host "  shell-api   - Open shell in API container"
    Write-Host "  shell-db    - Open PostgreSQL shell"
    Write-Host "  status      - Show running containers"
    Write-Host "  rebuild     - Rebuild images without cache"
}

function Invoke-Command {
    param([string]$Cmd)
    
    switch ($Cmd) {
        "build" {
            Write-Host "Building Docker images..." -ForegroundColor Green
            docker-compose build
        }
        "up" {
            Write-Host "Starting all services..." -ForegroundColor Green
            docker-compose up -d
            Write-Host ""
            Write-Host "Services started. Access:" -ForegroundColor Cyan
            Write-Host "  Frontend: http://localhost:5173"
            Write-Host "  Backend:  http://localhost:3000"
        }
        "down" {
            Write-Host "Stopping all services..." -ForegroundColor Green
            docker-compose down
        }
        "logs" {
            Write-Host "Showing logs from all services..." -ForegroundColor Green
            docker-compose logs -f
        }
        "clean" {
            Write-Host "Stopping services and removing volumes..." -ForegroundColor Yellow
            docker-compose down -v
            Write-Host "Services stopped and volumes removed" -ForegroundColor Green
        }
        "restart" {
            Write-Host "Restarting all services..." -ForegroundColor Green
            docker-compose restart
        }
        "shell-api" {
            Write-Host "Opening shell in API container..." -ForegroundColor Green
            docker-compose exec api sh
        }
        "shell-db" {
            Write-Host "Opening PostgreSQL shell..." -ForegroundColor Green
            docker-compose exec db psql -U postgres -d todo_db
        }
        "status" {
            Write-Host "Container status:" -ForegroundColor Green
            docker-compose ps
        }
        "rebuild" {
            Write-Host "Rebuilding images without cache..." -ForegroundColor Green
            docker-compose build --no-cache
            docker-compose up -d
        }
        default {
            Write-Host "Unknown command: $Cmd" -ForegroundColor Red
            Write-Host ""
            Show-Help
        }
    }
}

if ([string]::IsNullOrWhiteSpace($Command)) {
    Show-Help
} else {
    Invoke-Command -Cmd $Command
}
