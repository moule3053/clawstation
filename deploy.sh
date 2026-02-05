#!/bin/bash

# ClawStation Installer
set -e

echo "⚡ Starting ClawStation Deployment..."

# 1. Install Docker if not present
if ! [ -x "$(command -v docker)" ]; then
  echo "📦 Installing Docker..."
  curl -fsSL https://get.docker.com -o get-docker.sh
  sh get-docker.sh
  rm get-docker.sh
fi

# 2. Setup directory structure
mkdir -p openclaw/workspace
cd openclaw

# 3. Create Docker Compose
cat <<EOF > docker-compose.yml
version: '3.8'
services:
  gateway:
    image: openclaw/gateway:latest
    container_name: openclaw-gateway
    restart: always
    ports:
      - "8080:8080"
    volumes:
      - ./workspace:/root/.openclaw/workspace
      - ./config.json:/root/.openclaw/config.json
    environment:
      - NODE_ENV=production
EOF

# 4. Initialize Config if missing
if [ ! -f config.json ]; then
  echo "⚙️ Initializing config.json..."
  cat <<EOF > config.json
{
  "gateway": {
    "port": 8080
  },
  "web": {
    "enabled": true
  },
  "models": {
    "default": "google/gemini-3-pro-preview"
  }
}
EOF
fi

echo "🚀 Launching ClawStation..."
docker compose up -d

echo "✅ Done! OpenClaw is running on port 8080."
echo "📝 Workspace is at: $(pwd)/workspace"
