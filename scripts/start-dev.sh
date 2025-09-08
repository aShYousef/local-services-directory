#!/bin/bash
echo "🚀 Starting Local Services Platform..."

if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker not running. Please start Docker Desktop."
    exit 1
fi

docker network create local-services-network 2>/dev/null || true

if [ ! -f .env ]; then
    echo "📝 Creating .env file from template..."
    cp .env.example .env
    echo "⚠️  Please edit .env file with your Stripe keys!"
    echo "   You can continue with test keys for development."
    read -p "Press Enter to continue..."
fi

echo "🏗️  Building and starting services..."
docker-compose up --build -d

echo "⏳ Waiting for services to start..."
sleep 30

check_health() {
    local service=$1
    local url=$2
    local max_attempts=30
    local attempt=1

    while [ $attempt -le $max_attempts ]; do
        if curl -f -s $url > /dev/null 2>&1; then
            echo "✅ $service is ready"
            return 0
        fi
        echo "   Checking $service... ($attempt/$max_attempts)"
        sleep 5
        ((attempt++))
    done
    echo "❌ $service health check failed"
    return 1
}

check_health "User Service" "http://localhost:8080/user-service/actuator/health"
check_health "Provider Service" "http://localhost:8081/provider-service/actuator/health"

echo ""
echo "🎉 Local Services Platform Ready!"
echo "========================================"
echo "📋 API Documentation:"
echo "   🔗 User Service:    http://localhost:8080/user-service/swagger-ui.html"
echo "   🔗 Provider Service: http://localhost:8081/provider-service/swagger-ui.html"
echo ""
echo "📊 Monitoring:"
echo "   📈 Prometheus:      http://localhost:9090"
echo "   📊 Grafana:         http://localhost:3000"
echo "      Username: admin  |  Password: admin_password_2024"
echo ""
echo "🗄️  Database:"
echo "   🔗 PostgreSQL:      localhost:5432"
echo "   🔗 Redis:           localhost:6379"
echo ""
echo "🛠️  Management:"
echo "   📋 View logs:       docker-compose logs -f [service-name]"
echo "   ⏹️  Stop platform:   ./scripts/stop-dev.sh"
echo "   🔄 Reset platform:  ./scripts/reset-dev.sh"
echo "========================================"
echo ""
echo "💡 Check README.md for sample API calls"
