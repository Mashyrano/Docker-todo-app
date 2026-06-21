# 📝 Todo App - Dockerized Full Stack

A complete containerized Todo application with React frontend, Express.js backend, and PostgreSQL database using Docker and Docker Compose.

## 📋 Table of Contents

- [Features](#features)
- [Quick Start](#quick-start)
- [Architecture](#architecture)
- [Technologies](#technologies)
- [Project Structure](#project-structure)
- [Documentation](#documentation)
- [Troubleshooting](#troubleshooting)

## ✨ Features

- ✅ **Create, Read, Update, Delete** todos
- ✅ **Filter** todos (All, Active, Completed)
- ✅ **Clear Completed** todos
- ✅ **Persistent Storage** in PostgreSQL
- ✅ **Full Stack Containerization** with Docker
- ✅ **Auto-healing** health checks
- ✅ **Hot Reload** in development
- ✅ **Production-ready** multi-stage builds

## 🚀 Quick Start

### Prerequisites
- Docker Desktop (Windows, Mac) or Docker + Docker Compose (Linux)
- ~2GB free disk space

### Start in 30 Seconds

**Windows (PowerShell):**
```powershell
.\setup.ps1
```

**Mac/Linux:**
```bash
bash setup.sh
```

**Manual:**
```bash
docker-compose up -d
```

Then visit: **http://localhost:5173**

### Stop Services
```bash
docker-compose down
```

## 🏗️ Architecture

```
┌──────────────────────────────────────────────────┐
│               Docker Network                     │
├──────────────────────────────────────────────────┤
│                                                  │
│  Frontend          API Server      Database     │
│  React/Vite    →  Express.js   →  PostgreSQL   │
│  Port: 5173       Port: 3000       Port: 5432   │
│                                                  │
│  Service: frontend  Service: api  Service: db   │
│  Image: todo:latest  Image: todo:latest         │
│  Volume: ./src       Volume: ./backend          │
│                      Volume: postgres_data      │
│                                                  │
└──────────────────────────────────────────────────┘
```

## 🛠️ Technologies

### Frontend
- **React 19** - UI library
- **Vite** - Build tool
- **CSS3** - Styling

### Backend
- **Node.js 20** - Runtime
- **Express.js 4** - Web framework
- **PostgreSQL 16** - Database
- **pg** - PostgreSQL client

### DevOps
- **Docker** - Containerization
- **Docker Compose** - Orchestration

## 📁 Project Structure

```
todo-lesson/
├── src/                          # Frontend React
│   ├── components/
│   │   ├── FilterBar.jsx
│   │   ├── TodoInput.jsx
│   │   ├── TodoItem.jsx
│   │   └── TodoList.jsx
│   ├── reducers/
│   │   └── todoReducer.js       # (Legacy - using API now)
│   ├── App.jsx                  # Main component (API integration)
│   ├── App.css
│   ├── index.css
│   └── main.jsx                 # Entry point
│
├── backend/                      # Backend Express
│   ├── server.js                # Main server (API endpoints)
│   ├── package.json
│   ├── Dockerfile               # Backend container
│   └── .dockerignore
│
├── public/                       # Static assets
├── Dockerfile                    # Frontend container (multi-stage)
├── docker-compose.yml            # Service orchestration
├── docker-compose.override.yml  # Development overrides
├── vite.config.js               # Frontend build config
├── eslint.config.js
├── package.json                 # Frontend dependencies
│
├── .env                         # Environment variables
├── .env.example                 # Example env file
├── .dockerignore                # Docker build excludes
├── .gitignore
│
├── QUICK_START.md              # Quick start guide ⭐ START HERE
├── DOCKER_SETUP.md             # Detailed Docker guide
├── SETUP_SUMMARY.md            # Complete setup summary
├── Makefile                     # Unix/Mac commands
├── setup.sh                     # Setup script (Unix/Mac)
├── setup.ps1                    # Setup script (Windows PowerShell)
├── docker-commands.bat          # Commands helper (Windows batch)
└── docker-commands.ps1          # Commands helper (Windows PowerShell)
```

## 📚 Documentation

Read these in order:

1. **[QUICK_START.md](QUICK_START.md)** - Get running in 30 seconds
2. **[DOCKER_SETUP.md](DOCKER_SETUP.md)** - Detailed Docker guide
3. **[SETUP_SUMMARY.md](SETUP_SUMMARY.md)** - Complete reference

## 🎯 Common Tasks

### Start Services
```bash
docker-compose up -d
```

### View Logs
```bash
docker-compose logs -f
```

### Connect to Database
```bash
docker-compose exec db psql -U postgres -d todo_db
```

### Open API Container
```bash
docker-compose exec api sh
```

### Stop Everything
```bash
docker-compose down          # Keep data
docker-compose down -v       # Delete data
```

### Rebuild Images
```bash
docker-compose build --no-cache
```

### View Running Containers
```bash
docker-compose ps
```

## 🔌 API Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/todos` | Get all todos |
| POST | `/api/todos` | Create new todo |
| PATCH | `/api/todos/:id` | Update todo completion |
| DELETE | `/api/todos/:id` | Delete specific todo |
| DELETE | `/api/todos` | Clear all completed |
| GET | `/api/health` | Health check |

### Example Requests

**Get all todos:**
```bash
curl http://localhost:3000/api/todos
```

**Create todo:**
```bash
curl -X POST http://localhost:3000/api/todos \
  -H "Content-Type: application/json" \
  -d '{"text":"Buy milk"}'
```

**Toggle completion:**
```bash
curl -X PATCH http://localhost:3000/api/todos/{id} \
  -H "Content-Type: application/json" \
  -d '{"completed":true}'
```

## ⚙️ Configuration

### Environment Variables (.env)

```env
# Database
DB_USER=postgres              # PostgreSQL user
DB_PASSWORD=postgres          # PostgreSQL password (change in production!)
DB_NAME=todo_db              # Database name
DB_PORT=5432                 # PostgreSQL port

# Backend
API_PORT=3000                # Express server port

# Frontend
FRONTEND_PORT=5173           # React dev server port
```

### Ports

| Service | Port | Type |
|---------|------|------|
| Frontend | 5173 | HTTP |
| Backend API | 3000 | HTTP |
| PostgreSQL | 5432 | TCP |

Change ports in `.env` to avoid conflicts.

## 🔍 Database

### Schema

```sql
CREATE TABLE todos (
  id UUID PRIMARY KEY,
  text VARCHAR(255) NOT NULL,
  completed BOOLEAN DEFAULT false,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

### Connect to Database

```bash
docker-compose exec db psql -U postgres -d todo_db
```

### Useful Commands

```sql
-- View all todos
SELECT * FROM todos;

-- Count todos
SELECT COUNT(*) FROM todos;

-- View schema
\d todos

-- Exit
\q
```

## 🚨 Troubleshooting

### Frontend won't load
```bash
# Check containers are running
docker-compose ps

# Check frontend logs
docker-compose logs frontend

# Verify it's accessible
curl http://localhost:5173
```

### Backend API not responding
```bash
# Check API container
docker-compose logs api

# Check health
curl http://localhost:3000/api/health

# Check database connection
docker-compose logs api | grep -i database
```

### Database won't start
```bash
# Check database logs
docker-compose logs db

# Wait longer (30 seconds) and check
docker-compose ps

# Check logs for errors
docker-compose logs db | tail -50
```

### Ports already in use
```bash
# Edit .env and change ports
# FRONTEND_PORT=8173
# API_PORT=8000
# DB_PORT=5433

# Rebuild and restart
docker-compose down
docker-compose build
docker-compose up -d
```

### Can't connect to database (psql command)
```bash
# Windows - may need to install postgresql client
# Download from: https://www.postgresql.org/download/windows/

# Or use direct connection via Docker
docker-compose exec db psql -U postgres -d todo_db
```

## 🔐 Security Notes

### Development vs Production

This setup is optimized for **development**. For production:

1. **Secrets**: Use Docker secrets or environment management
2. **Passwords**: Change `DB_PASSWORD` in `.env`
3. **HTTPS**: Set up SSL/TLS with reverse proxy
4. **Auth**: Add user authentication
5. **Validation**: Add input validation and sanitization
6. **CORS**: Configure proper CORS policies
7. **Backups**: Set up automated database backups
8. **Monitoring**: Add logging and monitoring

### Default Credentials (Change in Production!)

- **PostgreSQL User**: postgres
- **PostgreSQL Password**: postgres

## 🐛 Development Tips

### Hot Reload
Frontend and backend automatically reload when you edit files.

### Debug Mode
```bash
# View real-time logs
docker-compose logs -f

# For specific service
docker-compose logs -f api
docker-compose logs -f frontend
docker-compose logs -f db
```

### Shell Access
```bash
# API Node.js environment
docker-compose exec api sh

# Database PostgreSQL
docker-compose exec db psql -U postgres -d todo_db

# Frontend (if needed)
docker-compose exec frontend sh
```

## 📦 Deployment

### Build Images for Production

```bash
docker-compose build --no-cache
```

### Push to Registry

```bash
docker tag todo:latest myregistry/todo:latest
docker push myregistry/todo:latest
```

### Use in Production

Update `docker-compose.yml` to use remote images:
```yaml
services:
  api:
    image: myregistry/todo:latest
  
  frontend:
    image: myregistry/todo:latest
```

## 📝 Customization

### Change Database Password
```env
DB_PASSWORD=your_secure_password
```

### Change Ports
```env
FRONTEND_PORT=8080
API_PORT=8000
DB_PORT=5433
```

### Change Database Name
```env
DB_NAME=my_todo_db
```

### Add New Environment Variables

1. Add to `.env`
2. Reference in `docker-compose.yml` under `environment:`
3. For backend: `process.env.VARIABLE_NAME`
4. For frontend: `import.meta.env.VITE_VARIABLE_NAME`

## 🤝 Contributing

1. Create a feature branch
2. Make changes
3. Test: `docker-compose up -d && docker-compose logs -f`
4. Commit and push
5. Create pull request

## 📄 License

MIT

## 🆘 Support & Resources

- [Docker Documentation](https://docs.docker.com/)
- [Docker Compose Guide](https://docs.docker.com/compose/)
- [PostgreSQL Docs](https://www.postgresql.org/docs/)
- [Express.js Guide](https://expressjs.com/)
- [React Documentation](https://react.dev/)

## 🎉 Getting Started

1. **Read**: [QUICK_START.md](QUICK_START.md)
2. **Run**: `.\setup.ps1` (Windows) or `bash setup.sh` (Mac/Linux)
3. **Visit**: http://localhost:5173
4. **Create**: Add your first todo
5. **Explore**: Check the database with `docker-compose exec db psql -U postgres -d todo_db`

---

**Happy coding!** 🚀
