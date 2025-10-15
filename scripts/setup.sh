#!/bin/bash
set -e  # Exit on error, but we'll add checks

echo "🚀 Setting up DevOps Dashboard in Termux..."

# Install Python dependencies directly (no requirements.txt needed yet)
echo "📦 Installing Python deps..."
pip install fastapi uvicorn requests pyyaml jinja2

# Install Maven if needed (for Java build)
echo "🔨 Checking Maven..."
if ! command -v mvn &> /dev/null; then
    echo "Installing Maven..."
    pkg install maven -y
fi

# Build Java service
echo "🏗️ Building Java microservice..."
cd backend/java
mvn clean package -DskipTests || { echo "⚠️ Java build failed (Maven issue? Run manually: cd backend/java && mvn package)"; exit 1; }
cd ../..

# Optional Docker setup (skip if not configured in Termux)
if command -v docker &> /dev/null && command -v docker-compose &> /dev/null; then
    echo "🐳 Building Docker containers..."
    docker-compose build || echo "⚠️ Docker build skipped (network/permissions?)"
else
    echo "⚠️ Docker not available in Termux - install via proot-distro or skip. Run 'docker-compose up' later."
fi

echo "✅ Setup complete!"
echo "Next: Add GitHub token to config.yaml, then run 'uvicorn app:app --reload' for Python API."
echo "For full stack: docker-compose up -d (after Docker setup)."
