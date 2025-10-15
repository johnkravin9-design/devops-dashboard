#!/bin/bash
echo "🔍 Checking services..."

# Check Python API
if curl -f http://localhost:8000/health > /dev/null; then
    echo "✅ Python API: OK"
else
    echo "❌ Python API: DOWN"
fi

# Check Java
if curl -f http://localhost:8080/trends > /dev/null; then
    echo "✅ Java Analytics: OK"
else
    echo "❌ Java Analytics: DOWN"
fi

echo "Health check complete."
