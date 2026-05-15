#!/bin/bash
set -e

echo "🚀 Starting PRISM-AI setup..."

if [ ! -f infra/docker/.env ]; then
  echo "📦 Creating .env file..."
  cp docker/.env.example infra/docker/.env
fi

echo "🐳 Building and starting containers..."

docker compose -f infra/docker/docker-compose.yml up --build -d

echo ""
echo "✅ PRISM-AI started successfully!"
echo ""

echo "API Docs:  http://localhost:8000/docs"
echo "Qdrant:    http://localhost:6333/dashboard"