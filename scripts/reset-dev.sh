#!/bin/bash
echo "🔄 Resetting Local Services Platform"
echo "⚠️  This will remove all data and rebuild everything!"
read -p "Are you sure? (y/N): " confirm

if [[ $confirm == [yY] || $confirm == [yY][eE][sS] ]]; then
    echo "🧹 Cleaning up..."
    docker-compose down -v --remove-orphans
    docker-compose down --rmi local 2>/dev/null || true
    docker image prune -f

    echo "🏗️  Rebuilding platform..."
    docker-compose up --build -d

    echo "✅ Platform reset complete!"
    echo "🔗 Services will be ready in a few minutes"
else
    echo "❌ Reset cancelled"
fi
