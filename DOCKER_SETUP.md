# Todo App - Docker Setup

A full-stack Todo application with React frontend, Node.js/Express backend, and PostgreSQL database, all containerized with Docker and Docker Compose.

## Architecture

```
Frontend (React + Vite) → Backend (Express.js) → Database (PostgreSQL)
         Port 5173              Port 3000              Port 5432
```

## Prerequisites

- Docker Desktop (Windows, Mac, or Linux)
- Docker Compose (usually included with Docker Desktop)

## Quick Start

### 1. Clone and Navigate to Project

```bash
cd todo-lesson
```

### 2. Setup Environment Variables

The `.env` file is pre-configured with default values. You can modify it if needed:

```bash
# Database Configuration
DB_USER=postgres
DB_PASSWORD=postgres
DB_NAME=todo_db
DB_PORT=5432

# Backend Configuration
API_PORT=3000

# Frontend Configuration
FRONTEND_PORT=5173
```

### 3. Build and Run with Docker Compose

```bash
# Build all images
docker-compose build

# Start all services
docker-compose up -d

# View logs
docker-compose logs -f
```

### 4. Access the Application

- **Frontend**: http://localhost:5173
- **Backend API**: http://localhost:3000
- **API Documentation**:
  - GET `/api/todos` - Get all todos
  - POST `/api/todos` - Create a new todo
  - PATCH `/api/todos/:id` - Update todo completion status
  - DELETE `/api/todos/:id` - Delete a specific todo
  - DELETE `/api/todos` - Clear all completed todos
  - GET `/api/health` - Health check

## Development Setup

### Run Services Locally (Without Docker)

#### Prerequisites for Local Development:
- Node.js 20+
- PostgreSQL 16+

#### Backend Setup:

```bash
cd backend
npm install
# Create a .env file or use default
NODE_ENV=development npm start
```

#### Frontend Setup:

```bash
npm install
VITE_API_URL=http://localhost:3000 npm run dev
```

## Docker Commands

### Start Services
```bash
docker-compose up
```

### Stop Services
```bash
docker-compose down
```

### Stop and Remove Data
```bash
docker-compose down -v
```

### View Logs
```bash
# All services
docker-compose logs -f

# Specific service
docker-compose logs -f api
docker-compose logs -f db
docker-compose logs -f frontend
```

### Rebuild Images
```bash
docker-compose build --no-cache
```

### Run Commands in Container
```bash
# Backend shell
docker-compose exec api sh

# Database shell
docker-compose exec db psql -U postgres -d todo_db
```

## Project Structure

```
.
├── src/                          # Frontend React code
│   ├── components/              # React components
│   ├── reducers/                # Redux reducers
│   ├── App.jsx                  # Main app component
│   └── main.jsx                 # Entry point
├── backend/                      # Backend Express.js code
│   ├── server.js                # Main server file
│   ├── Dockerfile               # Backend container config
│   └── package.json             # Backend dependencies
├── Dockerfile                    # Frontend container config
├── docker-compose.yml            # Docker Compose config
├── vite.config.js               # Frontend build config
├── eslint.config.js             # ESLint config
├── package.json                 # Frontend dependencies
├── .env                         # Environment variables
├── .env.example                 # Example environment file
└── .dockerignore                # Files to ignore in Docker build
```

## Database

The PostgreSQL database is automatically initialized on first run with the `todos` table.

### Database Schema

```sql
CREATE TABLE todos (
  id UUID PRIMARY KEY,
  text VARCHAR(255) NOT NULL,
  completed BOOLEAN DEFAULT false,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

### Access Database

```bash
# Connect to PostgreSQL
docker-compose exec db psql -U postgres -d todo_db

# Common queries
\dt                              # List tables
SELECT * FROM todos;             # View all todos
\q                               # Exit
```

## Environment Variables

### Database
- `DB_USER` - PostgreSQL username (default: postgres)
- `DB_PASSWORD` - PostgreSQL password (default: postgres)
- `DB_NAME` - Database name (default: todo_db)
- `DB_PORT` - PostgreSQL port (default: 5432)

### Backend
- `PORT` - Backend server port (default: 3000)
- `NODE_ENV` - Environment mode (production/development)

### Frontend
- `VITE_API_URL` - Backend API URL (default: http://localhost:3000)

## Troubleshooting

### Frontend Can't Connect to Backend
- Ensure `VITE_API_URL` is set correctly in docker-compose.yml
- Check that the backend container is running: `docker-compose ps`
- Check backend logs: `docker-compose logs api`

### Database Connection Issues
- Verify the database container is healthy: `docker-compose ps`
- Check database logs: `docker-compose logs db`
- Ensure all environment variables are set correctly

### Port Already in Use
Change the ports in `.env` or docker-compose.yml:
```yaml
ports:
  - "8173:5173"  # Frontend
  - "8000:3000"  # Backend
  - "5433:5432"  # Database
```

### Rebuild After Changes
If you make changes to the code, rebuild the images:
```bash
docker-compose down
docker-compose build --no-cache
docker-compose up
```

## Performance Tips

- Use Docker volumes for persistent database data
- Set resource limits in docker-compose.yml if needed
- Use `.dockerignore` to reduce image size
- Build images locally or use CI/CD for faster deployments

## Production Considerations

- Use secrets management instead of .env files
- Set up proper logging and monitoring
- Use environment-specific configurations
- Implement database backups
- Use a reverse proxy (nginx)
- Enable SSL/TLS certificates
- Set resource limits and requests
- Use health checks

## Contributing

1. Make changes to source files
2. Rebuild containers: `docker-compose build`
3. Test: `docker-compose up`
4. Commit changes

## License

MIT
