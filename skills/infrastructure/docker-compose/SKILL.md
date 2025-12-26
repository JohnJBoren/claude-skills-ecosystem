---
name: docker-compose
description: Docker Compose patterns for multi-container applications, volumes, networks, and orchestration
version: 1.0.0
category: infrastructure
---

# Docker Compose

## When to Use

- Local development environments
- Multi-container applications
- Service orchestration
- Consistent dev/prod parity

## Basic Structure

```yaml
# docker-compose.yml
version: '3.8'

services:
  app:
    build: .
    ports:
      - "3000:3000"
    environment:
      - NODE_ENV=development
    volumes:
      - .:/app
      - /app/node_modules
    depends_on:
      - db

  db:
    image: postgres:15
    environment:
      POSTGRES_PASSWORD: secret
    volumes:
      - postgres_data:/var/lib/postgresql/data

volumes:
  postgres_data:
```

## Service Patterns

### Build from Dockerfile

```yaml
services:
  api:
    build:
      context: .
      dockerfile: Dockerfile
      args:
        NODE_VERSION: 20
    image: myapp:latest
```

### Use Existing Image

```yaml
services:
  redis:
    image: redis:7-alpine
    command: redis-server --appendonly yes
```

### Environment Configuration

```yaml
services:
  app:
    environment:
      - NODE_ENV=production
      - DATABASE_URL=postgres://db:5432/app
    env_file:
      - .env
      - .env.local
```

### Health Checks

```yaml
services:
  api:
    healthcheck:
      test: ["CMD", "curl", "-f", "http://localhost:3000/health"]
      interval: 30s
      timeout: 10s
      retries: 3
      start_period: 40s
```

## Volume Patterns

### Named Volumes (Persistent)

```yaml
services:
  db:
    volumes:
      - postgres_data:/var/lib/postgresql/data

volumes:
  postgres_data:
    driver: local
```

### Bind Mounts (Development)

```yaml
services:
  app:
    volumes:
      - ./src:/app/src           # Code sync
      - ./config:/app/config:ro  # Read-only config
      - /app/node_modules        # Exclude node_modules
```

### tmpfs (In-Memory)

```yaml
services:
  app:
    tmpfs:
      - /tmp
      - /run
```

## Network Patterns

### Custom Networks

```yaml
services:
  frontend:
    networks:
      - frontend

  backend:
    networks:
      - frontend
      - backend

  db:
    networks:
      - backend

networks:
  frontend:
  backend:
    internal: true  # No external access
```

### External Networks

```yaml
networks:
  shared:
    external: true
    name: my-shared-network
```

## Dependency Management

### Simple Dependencies

```yaml
services:
  app:
    depends_on:
      - db
      - redis
```

### With Conditions

```yaml
services:
  app:
    depends_on:
      db:
        condition: service_healthy
      redis:
        condition: service_started
```

## Common Stacks

### Node.js + PostgreSQL + Redis

```yaml
version: '3.8'

services:
  app:
    build: .
    ports:
      - "3000:3000"
    environment:
      - DATABASE_URL=postgres://postgres:secret@db:5432/app
      - REDIS_URL=redis://redis:6379
    depends_on:
      - db
      - redis
    volumes:
      - .:/app
      - /app/node_modules

  db:
    image: postgres:15
    environment:
      POSTGRES_PASSWORD: secret
      POSTGRES_DB: app
    volumes:
      - postgres_data:/var/lib/postgresql/data
    ports:
      - "5432:5432"

  redis:
    image: redis:7-alpine
    ports:
      - "6379:6379"

volumes:
  postgres_data:
```

### Python + MongoDB

```yaml
version: '3.8'

services:
  api:
    build: .
    ports:
      - "8000:8000"
    environment:
      - MONGO_URL=mongodb://mongo:27017/app
    depends_on:
      - mongo

  mongo:
    image: mongo:6
    volumes:
      - mongo_data:/data/db
    ports:
      - "27017:27017"

volumes:
  mongo_data:
```

## Quick Reference

| Command | Purpose |
|---------|---------|
| `docker compose up` | Start services |
| `docker compose up -d` | Start detached |
| `docker compose down` | Stop and remove |
| `docker compose down -v` | Also remove volumes |
| `docker compose logs -f` | Follow logs |
| `docker compose ps` | List services |
| `docker compose exec app sh` | Shell into container |
| `docker compose build` | Rebuild images |
| `docker compose pull` | Pull latest images |

## Multi-Environment Setup

```yaml
# docker-compose.yml (base)
services:
  app:
    build: .

# docker-compose.override.yml (dev, auto-loaded)
services:
  app:
    volumes:
      - .:/app
    environment:
      - DEBUG=true

# docker-compose.prod.yml
services:
  app:
    restart: always
    environment:
      - DEBUG=false
```

```bash
# Development (uses override automatically)
docker compose up

# Production
docker compose -f docker-compose.yml -f docker-compose.prod.yml up -d
```

## Common Pitfalls

| Issue | Solution |
|-------|----------|
| Port conflicts | Change host port: `"3001:3000"` |
| Data loss on down | Use named volumes |
| Slow builds | Use .dockerignore, layer caching |
| Service not ready | Add health checks + conditions |
| Can't connect services | Use service name as hostname |

## Related Skills

- `cdk-architect` - AWS infrastructure
- `terraform-infra` - IaC patterns
- `ci-cd` - Container deployment
