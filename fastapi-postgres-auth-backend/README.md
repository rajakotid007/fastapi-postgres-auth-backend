<div align="center">

# FastAPI PostgreSQL Auth Backend

**A production-ready Python REST API backend — FastAPI, async PostgreSQL, JWT authentication, Alembic migrations, and Docker.**

[![FastAPI](https://img.shields.io/badge/FastAPI-0.100+-00d4aa?style=for-the-badge&logo=fastapi&logoColor=white)](https://fastapi.tiangolo.com)
[![Python](https://img.shields.io/badge/Python-3.11+-3776AB?style=for-the-badge&logo=python&logoColor=white)](https://python.org)
[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-15-336791?style=for-the-badge&logo=postgresql&logoColor=white)](https://postgresql.org)
[![SQLAlchemy](https://img.shields.io/badge/SQLAlchemy-Async-D71F00?style=for-the-badge&logo=sqlalchemy&logoColor=white)](https://sqlalchemy.org)
[![Docker](https://img.shields.io/badge/Docker-Ready-2496ED?style=for-the-badge&logo=docker&logoColor=white)](https://docker.com)
[![License](https://img.shields.io/badge/License-MIT-22c55e?style=for-the-badge)](LICENSE.md)

**Clone → Configure → Ship a secure, async Python API in minutes.**

</div>

---

## What Is This?

A production-grade FastAPI backend template with everything you need to build a real-world REST API — without spending days on boilerplate. It features async PostgreSQL access, layered architecture, JWT authentication with double-hashing security, Alembic database migrations, environment-based configuration, Docker deployment, and a comprehensive test setup.

This is a **pure backend** — no frontend included. Ideal as the API layer for any web app, mobile app, or microservice.

---

## Screenshots

### Swagger API Documentation — Auto-Generated at `/docs`
![Swagger Docs](./docs/images/swagger-docs.png)

### System Architecture — Layered Design
![Architecture](./docs/images/architecture.png)

### Docker Setup — One-Command Deployment
![Docker Setup](./docs/images/docker-setup.png)

### JWT Authentication Flow
![Auth Flow](./docs/images/auth-flow.png)

---

## Why This Backend?

| Without This | With This |
|---|---|
| Weeks setting up async SQLAlchemy | Async DB layer ready from day 1 |
| Manual JWT implementation | Double-layer JWT auth built in |
| Single bcrypt hashing | bcrypt + argon2 double-hashing |
| No environment separation | DEV / STAGING / PRODUCTION configs |
| No migration strategy | Alembic migrations wired up |
| No test infrastructure | pytest + coverage + async tests |
| Complex Docker setup | Single `docker compose up` |

---

## Tech Stack

### Core Framework
| Technology | Version | Role |
|---|---|---|
| **FastAPI** | 0.100+ | High-performance async Python web framework |
| **Python** | 3.11+ | Runtime with full async/await support |
| **Uvicorn** | latest | ASGI server with auto-reload for development |
| **Pydantic v2** | latest | Data validation, serialization & settings |

### Database
| Technology | Version | Role |
|---|---|---|
| **PostgreSQL** | 15 | Primary production database |
| **SQLAlchemy** | 2.x | Async ORM with connection pooling |
| **asyncpg** | latest | High-performance async PostgreSQL driver |
| **Alembic** | latest | Database schema migration tool |

### Security
| Technology | Role |
|---|---|
| **python-jose** | JWT token creation, signing & verification |
| **bcrypt** | Layer 1 password hashing |
| **argon2-cffi** | Layer 2 password hashing (double security) |
| **passlib** | Password hashing abstraction layer |

### Developer Tools
| Technology | Role |
|---|---|
| **pytest + pytest-asyncio** | Async-aware test framework |
| **pytest-cov** | Code coverage reporting |
| **black + isort** | Code formatting |
| **mypy** | Static type checking |
| **pre-commit** | Git hooks for code quality |
| **Docker + Compose** | Containerized development & deployment |
| **Codecov** | Coverage tracking & reporting |

---

## Features

### Authentication & Security
- [x] JWT access token generation with configurable expiry
- [x] Double-layer password hashing — bcrypt + argon2
- [x] Environment-specific JWT configuration
- [x] API token & auth token validation
- [x] CORS middleware with configurable origins
- [x] Secure credential verification layer

### Account Management
- [x] User registration with email validation
- [x] User login — returns JWT access token
- [x] Read current user profile (authenticated)
- [x] Update account information
- [x] Delete account permanently

### Database & Migrations
- [x] Fully async SQLAlchemy 2.x ORM
- [x] asyncpg driver — fastest Python PostgreSQL driver
- [x] Connection pooling — max=100, overflow=20
- [x] Alembic migration scripts auto-generated from models
- [x] Force rollback mode for testing (no test data pollution)
- [x] Schema-level separation (configurable PostgreSQL schema)

### API Design
- [x] Auto-generated Swagger UI at `/docs`
- [x] ReDoc documentation at `/redoc`
- [x] OpenAPI 3.1 JSON schema at `/openapi.json`
- [x] Consistent error responses — 400, 401, 403, 404
- [x] Custom exception handlers for all HTTP errors
- [x] Request/response schemas with full Pydantic validation

### Configuration
- [x] Environment-based settings — DEV, STAGING, PRODUCTION
- [x] python-decouple for `.env` file management
- [x] Separate settings classes per environment
- [x] Configurable server host, port, and workers
- [x] Lifecycle events — startup and shutdown handlers

### Testing
- [x] pytest with async support
- [x] Unit test structure — `unit_tests/`
- [x] Integration test structure — `integration_tests/`
- [x] End-to-end test structure — `end_to_end_tests/`
- [x] Security test structure — `security_tests/`
- [x] Coverage reporting — HTML + XML output
- [x] Minimum coverage gate — 63% enforced

---

## Project Structure

```
fastapi-postgres-auth-backend/
│
├── backend/
│   ├── src/
│   │   ├── api/
│   │   │   ├── dependencies/
│   │   │   │   ├── repository.py       # Inject repository into routes
│   │   │   │   └── session.py          # Async DB session dependency
│   │   │   ├── routes/
│   │   │   │   ├── account.py          # GET/PUT/DELETE /api/account/
│   │   │   │   └── authentication.py   # POST /api/auth/register/ & login/
│   │   │   └── endpoints.py            # Router aggregation
│   │   │
│   │   ├── config/
│   │   │   ├── settings/
│   │   │   │   ├── base.py             # Base settings with all config vars
│   │   │   │   ├── development.py      # DEV overrides (debug=True)
│   │   │   │   ├── staging.py          # STAGING overrides
│   │   │   │   ├── production.py       # PROD overrides (debug=False)
│   │   │   │   └── environment.py      # Environment enum
│   │   │   ├── manager.py              # Settings factory — picks right class
│   │   │   └── events.py               # Startup/shutdown event handlers
│   │   │
│   │   ├── models/
│   │   │   ├── db/
│   │   │   │   └── account.py          # SQLAlchemy ORM model (Account table)
│   │   │   └── schemas/
│   │   │       ├── account.py          # Pydantic request/response schemas
│   │   │       ├── base.py             # Base schema with common fields
│   │   │       └── jwt.py              # JWT payload schema
│   │   │
│   │   ├── repository/
│   │   │   ├── crud/
│   │   │   │   ├── account.py          # Account CRUD operations
│   │   │   │   └── base.py             # Base CRUD class
│   │   │   ├── migrations/
│   │   │   │   └── versions/           # Alembic migration files
│   │   │   ├── database.py             # Async engine + session factory
│   │   │   ├── events.py               # DB startup/shutdown events
│   │   │   └── table.py                # SQLAlchemy metadata
│   │   │
│   │   ├── securities/
│   │   │   ├── authorizations/
│   │   │   │   └── jwt.py              # JWT creation & verification
│   │   │   ├── hashing/
│   │   │   │   └── password.py         # bcrypt + argon2 double hashing
│   │   │   └── verifications/
│   │   │       └── credentials.py      # Credential check logic
│   │   │
│   │   └── utilities/
│   │       ├── exceptions/
│   │       │   ├── http/               # Custom 400, 401, 403, 404 exceptions
│   │       │   └── database.py         # Database exception handlers
│   │       ├── formatters/             # DateTime and field formatters
│   │       └── messages/               # Exception message constants
│   │
│   ├── tests/
│   │   ├── unit_tests/                 # Unit tests
│   │   ├── integration_tests/          # Integration tests
│   │   ├── end_to_end_tests/           # E2E tests
│   │   ├── security_tests/             # Security tests
│   │   └── conftest.py                 # Shared test fixtures
│   │
│   ├── Dockerfile                      # Backend Docker image
│   ├── pyproject.toml                  # Project config + tool settings
│   ├── requirements.txt                # Python dependencies
│   └── alembic.ini                     # Alembic configuration
│
├── docs/images/                        # Screenshots & diagrams
├── .env.example                        # Environment template
├── docker-compose.yaml                 # Full stack Docker setup
└── README.md
```

---

## Getting Started

### Prerequisites
- **Python 3.11+** — [Download](https://python.org/downloads)
- **Docker Desktop** — [Download](https://docker.com/products/docker-desktop)
- **PostgreSQL 15** (only if running without Docker)

### Option 1 — Docker (Recommended — Quickest)

```bash
# 1. Clone the repository
git clone https://github.com/rajakotid007/fastapi-postgres-auth-backend.git
cd fastapi-postgres-auth-backend

# 2. Set up environment
cp .env.example .env
# Edit .env — change JWT_SECRET_KEY, API_TOKEN, HASHING_SALT

# 3. Build and start
docker compose up --build

# 4. Run database migrations
docker compose exec backend alembic upgrade head
```

The API is now live at **http://localhost:8000**

| URL | Description |
|---|---|
| http://localhost:8000/docs | Swagger UI |
| http://localhost:8000/redoc | ReDoc |
| http://localhost:8000/openapi.json | OpenAPI JSON |

### Option 2 — Local Development

```bash
# Clone the repo
git clone https://github.com/rajakotid007/fastapi-postgres-auth-backend.git
cd fastapi-postgres-auth-backend/backend

# Create virtual environment
python -m venv .venv
source .venv/bin/activate        # Windows: .venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt

# Set up .env (copy from root)
cp ../.env.example ../.env
# Update POSTGRES_HOST=localhost in .env

# Run migrations
alembic upgrade head

# Start the server
python src/main.py
# OR: uvicorn src.main:backend_app --reload --host 0.0.0.0 --port 8000
```

### Environment Variables

```env
# Server
ENVIRONMENT=DEV                         # DEV | STAGING | PRODUCTION
DEBUG=True
BACKEND_SERVER_HOST=0.0.0.0
BACKEND_SERVER_PORT=8000
BACKEND_SERVER_WORKERS=4

# Database
POSTGRES_HOST=db                        # Use 'localhost' for local dev
POSTGRES_PORT=5432
POSTGRES_DB=fastapi_auth_db
POSTGRES_USERNAME=postgres
POSTGRES_PASSWORD=your-db-password
POSTGRES_SCHEMA=postgresql

# Connection Pool
DB_POOL_SIZE=100
DB_MAX_POOL_CON=80
DB_POOL_OVERFLOW=20
DB_TIMEOUT=5

# Security — CHANGE ALL OF THESE
API_TOKEN=your-api-token
AUTH_TOKEN=your-auth-token
JWT_SECRET_KEY=your-very-secret-jwt-key
JWT_SUBJECT=your-jwt-subject
JWT_TOKEN_PREFIX=Bearer
JWT_MIN=60
JWT_HOUR=23
JWT_DAY=6

# Hashing — CHANGE THESE TOO
HASHING_ALGORITHM_LAYER_1=bcrypt
HASHING_ALGORITHM_LAYER_2=argon2
HASHING_SALT=your-random-salt
```

---

## API Endpoints

| Method | Endpoint | Description | Auth Required |
|---|---|---|---|
| `POST` | `/api/auth/register/` | Register new user account | No |
| `POST` | `/api/auth/login/` | Login — returns JWT token | No |
| `GET` | `/api/account/read/` | Get current user profile | Yes (JWT) |
| `PUT` | `/api/account/update/` | Update account info | Yes (JWT) |
| `DELETE` | `/api/account/delete/` | Delete account | Yes (JWT) |

### Example — Register

```bash
curl -X POST http://localhost:8000/api/auth/register/ \
  -H "Content-Type: application/json" \
  -d '{"email": "user@example.com", "password": "SecurePass123!"}'
```

### Example — Login

```bash
curl -X POST http://localhost:8000/api/auth/login/ \
  -H "Content-Type: application/json" \
  -d '{"email": "user@example.com", "password": "SecurePass123!"}'

# Response:
# {"access_token": "eyJhbGc...", "token_type": "Bearer"}
```

### Example — Get Profile

```bash
curl http://localhost:8000/api/account/read/ \
  -H "Authorization: Bearer eyJhbGc..."
```

---

## Running Tests

```bash
cd backend

# Run all tests with coverage
pytest

# Run only unit tests
pytest tests/unit_tests/

# Run with HTML coverage report
pytest --cov=src --cov-report=html
open coverage/cov.html

# Run with verbose output
pytest -v

# Run specific test file
pytest tests/unit_tests/test_src.py
```

---

## Database Migrations

```bash
cd backend

# Apply all pending migrations
alembic upgrade head

# Create a new migration
alembic revision --autogenerate -m "add_new_column"

# Rollback one migration
alembic downgrade -1

# View migration history
alembic history

# Check current migration version
alembic current
```

---

## 🔮 Roadmap

| Feature | Priority | Complexity | Description |
|---|---|---|---|
| Refresh Tokens | High | Low | JWT refresh token rotation |
| Email Verification | High | Medium | Confirm email on registration |
| Password Reset | High | Medium | Forgot password via email |
| Rate Limiting | High | Low | Per-IP and per-user throttling |
| Redis Caching | Medium | Medium | Cache frequently accessed data |
| Role-Based Access | Medium | Medium | Admin, user, guest roles |
| OAuth2 Social Login | Medium | High | Google, GitHub sign-in |
| File Uploads | Low | Medium | S3-compatible file storage |

---

## Contributing

1. Fork the repository
2. Create your branch — `git checkout -b feat/your-feature`
3. Install pre-commit hooks — `pre-commit install`
4. Commit — `git commit -m 'feat: add your feature'`
5. Push — `git push origin feat/your-feature`
6. Open a Pull Request

---

## License

MIT License — see [LICENSE.md](LICENSE.md) for details.

---

<div align="center">

**FastAPI · Python 3.11 · Async PostgreSQL · JWT Auth · bcrypt + argon2 · Docker · Alembic**

If this helped you ship faster, please give it a ⭐ on GitHub!

</div>
