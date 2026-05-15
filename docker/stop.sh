#!/bin/bash

echo "🛑 Stopping PRISM-AI..."

docker compose -f infra/docker/docker-compose.yml down

echo "✅ All services stopped."