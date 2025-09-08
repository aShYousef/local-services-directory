# Local Services Directory - Microservices Platform

A production-ready microservices platform connecting service providers with customers through geo-location based search, subscription management, and integrated payment processing.

## 🚀 Quick Start

```bash
# 1. Setup environment
cp .env.example .env
# Edit .env with your Stripe keys

# 2. Start platform
chmod +x scripts/*.sh
./scripts/start-dev.sh

# 3. Access services
# User API: http://localhost:8080/user-service/swagger-ui.html
# Provider API: http://localhost:8081/provider-service/swagger-ui.html
# Grafana: http://localhost:3000 (admin/admin_password_2024)
```

## 🏗 Architecture

### User Service (Port 8080)
- User registration & JWT authentication
- Geo-location service search (Haversine formula)
- Category/filter-based search
- Provider profile viewing

### Provider Service (Port 8081)  
- Provider registration & profile management
- Subscription plans (Free/Basic/Premium/Enterprise)
- Stripe payment integration
- Payment processing & refunds

## 📊 Features

- **Advanced Search**: Geo-location, category, price, rating filters
- **Payment System**: Stripe integration, subscription tiers, trials
- **Production Ready**: Docker, monitoring, security, health checks
- **Scalable**: Microservices architecture with load balancing

## 🔧 Sample API Usage

```bash
# Register user
curl -X POST http://localhost:8080/user-service/api/users/register \
  -H "Content-Type: application/json" \
  -d '{"username":"testuser","email":"test@example.com","password":"password123","firstName":"Test","lastName":"User","city":"New York","state":"NY"}'

# Search nearby services
curl "http://localhost:8080/user-service/api/search/services/nearby?latitude=40.7589&longitude=-73.9851&radiusKm=25"

# Login provider (get JWT token)
curl -X POST http://localhost:8081/provider-service/api/providers/login \
  -H "Content-Type: application/json" \
  -d '{"username":"nycplumbingpro","password":"password123"}'

# Create subscription (use JWT from login)
curl -X POST http://localhost:8081/provider-service/api/subscriptions \
  -H "Authorization: Bearer <JWT_TOKEN>" \
  -H "Content-Type: application/json" \
  -d '{"providerId":1,"planType":"BASIC","billingCycle":"MONTHLY"}'
```

## 🛠 Management

```bash
./scripts/start-dev.sh    # Start all services
./scripts/stop-dev.sh     # Stop all services  
./scripts/reset-dev.sh    # Reset with fresh data
./scripts/backup-db.sh    # Backup databases
```

## 🔒 Security
- JWT authentication & role-based access
- BCrypt password encryption
- CORS & rate limiting
- Input validation & SQL injection prevention

Built with ❤️ for local service communities
