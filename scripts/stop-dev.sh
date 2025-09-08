#!/bin/bash
echo "⏹️  Stopping Local Services Platform..."
docker-compose down --remove-orphans
echo "✅ Platform stopped."
echo "💡 Use ./scripts/start-dev.sh to restart"
