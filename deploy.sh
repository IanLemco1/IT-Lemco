#!/bin/bash

set -e

echo "🚀 Starting containerised n8n..."

# Make sure .n8n directory exists
if [ ! -d ".n8n" ]; then
  echo "📁 Creating .n8n folder..."
  mkdir .n8n
fi

# Load env vars
if [ -f .env ]; then
  echo "📦 Loading environment..."
  export $(grep -v '^#' .env | xargs)
fi

# Pull images and start containers
docker compose pull
docker compose up -d

echo "✅ n8n is running at: http://localhost"
