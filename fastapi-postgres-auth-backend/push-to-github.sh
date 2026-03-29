#!/bin/bash
USERNAME=${1:-"rajakotid007"}
REPO="fastapi-postgres-auth-backend"
echo "Pushing $REPO to GitHub..."
git init && git add .
git commit -m "feat: FastAPI PostgreSQL Auth Backend — async SQLAlchemy, JWT, bcrypt+argon2, Alembic, Docker"
git branch -M main
git remote remove origin 2>/dev/null || true
git remote add origin "https://github.com/$USERNAME/$REPO.git"
git push -u origin main
echo "Live at: https://github.com/$USERNAME/$REPO"
