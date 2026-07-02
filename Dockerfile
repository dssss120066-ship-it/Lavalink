FROM eclipse-temurin:17-jdk AS build

WORKDIR /app

# Copy Gradle wrapper and config files first for better caching
COPY gradlew settings.gradle.kts build.gradle.kts gradle.properties ./
COPY gradle/ gradle/

# Copy .git directory for version detection (required by grgit plugin)
COPY .git/ .git/

# Copy source code
COPY . .

# Build the project
RUN chmod +x gradlew && ./gradlew clean build -x check -x test -Pproduction

# Runtime stage
FROM eclipse-temurin:17-jre

WORKDIR /app

COPY --from=build /app/LavalinkServer/build/libs/Lavalink.jar Lavalink.jar

EXPOSE 2333

ENTRYPOINT ["java", "-jar", "Lavalink.jar"]
