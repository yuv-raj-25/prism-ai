#!/bin/bash

echo "⚠️ Resetting PRISM-AI..."

docker compose -f infra/docker/docker-compose.yml down -v

docker system prune -f

rm -f infra/docker/.env

echo "🧹 Reset complete."