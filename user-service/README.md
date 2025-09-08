# user-service

This is a minimal skeleton of the user-service. It contains:
- Spring Boot application class
- Basic entities (User, Role, ServiceEntity)
- Minimal repository and health endpoint

To build locally (requires Maven and Java 17):
```
cd user-service
./mvnw clean package -DskipTests
java -jar target/user-service-*.jar
```

When used with Docker Compose the scripts in the repository will attempt to build and run the service.
