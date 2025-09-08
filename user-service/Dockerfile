FROM openjdk:17-jdk-slim

WORKDIR /app
RUN apt-get update && apt-get install -y curl && rm -rf /var/lib/apt/lists/*

COPY mvnw .
COPY .mvn .mvn
COPY pom.xml .

RUN chmod +x mvnw
RUN ./mvnw dependency:go-offline -B || true

COPY src src
RUN ./mvnw clean package -DskipTests || true

EXPOSE 8080 8090

ENV JAVA_OPTS="-Xmx512m -Xms256m"

HEALTHCHECK --interval=30s --timeout=3s --start-period=60s --retries=3     CMD curl -f http://localhost:8080/user-service/actuator/health || exit 1

CMD ["sh", "-c", "java $JAVA_OPTS -jar target/user-service-*.jar"]
