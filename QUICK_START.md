# 🚀 Quick Start Guide

## For the Impatient

### Windows Users (PowerShell)
```powershell
# Run setup
.\setup.ps1

# Wait for services to start...
# Then visit http://localhost:5173
```

### Mac/Linux Users
```bash
# Run setup
bash setup.sh

# Wait for services to start...
# Then visit http://localhost:5173
```

### Manual Start (All Platforms)
```bash
docker-compose up -d
```

## Stop Everything
```bash
docker-compose down
```

## View Logs
```bash
docker-compose logs -f
```

## Access Points
- **Frontend**: http://localhost:5173
- **API**: http://localhost:3000/api/todos
- **Database**: localhost:5432 (psql)

## Common Issues

### "Cannot connect to backend"
```bash
docker-compose logs api
# Check that the API container is running
docker-compose ps
```

### "Ports already in use"
Edit `.env` and change the port numbers, then rebuild:
```bash
docker-compose down
docker-compose build
docker-compose up -d
```

### "Database not ready"
Wait a bit longer (30 seconds) and check:
```bash
docker-compose logs db
```

## Docker Commands Cheat Sheet

| Command | Action |
|---------|--------|
| `docker-compose up -d` | Start all services |
| `docker-compose down` | Stop all services |
| `docker-compose logs -f` | View all logs |
| `docker-compose restart` | Restart all services |
| `docker-compose ps` | Show running containers |
| `docker-compose exec api sh` | Open API container shell |
| `docker-compose exec db psql -U postgres -d todo_db` | Open database shell |
| `docker-compose build --no-cache` | Rebuild all images |

## Directory Structure

```
todo-lesson/
├── src/                    # Frontend React code
│   ├── components/
│   ├── reducers/
│   └── *.jsx/css
├── backend/                # Backend Node.js code
│   ├── server.js
│   ├── package.json
│   └── Dockerfile
├── docker-compose.yml      # Docker Compose config
├── .env                    # Environment variables
└── Dockerfile              # Frontend container config
```

## Environment Variables

Edit `.env` to customize:
```env
DB_PASSWORD=postgres       # Change PostgreSQL password
API_PORT=3000              # Change API port
FRONTEND_PORT=5173         # Change frontend port
```

## Stopping and Cleaning Up

```bash
# Stop services but keep data
docker-compose down

# Stop services and DELETE all data
docker-compose down -v

# Remove all Docker images (careful!)
docker-compose down -v --rmi all
```

## Need More Help?

See these files for detailed information:
- **DOCKER_SETUP.md** - Full Docker documentation
- **SETUP_SUMMARY.md** - Complete setup summary
- **docker-compose.yml** - Service configuration

## What's Running?

After `docker-compose up -d`:

```
Frontend Container (React)
    ↓
    Makes HTTP requests to
    ↓
Backend Container (Node.js/Express)
    ↓
    Connects to
    ↓
Database Container (PostgreSQL)
```

Each runs in its own isolated container and communicates over Docker's internal network.

---

That's it! You're ready to go. 🎉
