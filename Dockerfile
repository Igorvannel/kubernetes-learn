#  STAGE 1 : Build
FROM maven:3.9-eclipse-temurin-17 AS builder
WORKDIR /app
# Copier le pom en premier (cache des dépendances Maven)
COPY pom.xml .
RUN mvn dependency:go-offline -B
# Copier les sources et compiler
COPY src ./src
RUN mvn clean package -DskipTests
#  STAGE 2 : Runtime
FROM eclipse-temurin:17-jre-alpine
WORKDIR /app
# Créer un utilisateur non-root (bonne pratique sécurité)
RUN addgroup -S appgroup && adduser -S appuser -G appgroup
USER appuser
# Copier le JAR depuis le stage builder
COPY --from=builder /app/target/*.jar app.jar
# Port exposé
EXPOSE 8080
# Healthcheck Docker
HEALTHCHECK --interval=30s --timeout=10s --retries=3 \
CMD wget -qO- http://localhost:8080/actuator/health || exit 1
ENTRYPOINT ["java", "-jar", "-Xms256m", "-Xmx512m", "app.jar"]