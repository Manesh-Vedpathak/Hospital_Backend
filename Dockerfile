# ==========================================
# STAGE 1: BUILD SPRING BOOT APPLICATION
# ==========================================

FROM maven:3.9-eclipse-temurin-21 AS build

WORKDIR /app

# Copy Maven project files
COPY pom.xml .

# Download dependencies
RUN mvn dependency:go-offline

# Copy application source code
COPY src ./src

# Build executable JAR
RUN mvn clean package -DskipTests


# ==========================================
# STAGE 2: RUN SPRING BOOT APPLICATION
# ==========================================

FROM eclipse-temurin:21-jre

WORKDIR /app

# Copy generated JAR
COPY --from=build /app/target/hospital-management-system-0.0.1-SNAPSHOT.jar app.jar

# Application port
EXPOSE 8080

# Start application
ENTRYPOINT ["java", "-jar", "app.jar"]