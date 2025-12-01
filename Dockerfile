# ====== 1. Use official JDK image ======
FROM eclipse-temurin:17-jdk


# ====== 2. Set working directory ======
WORKDIR /app

# ====== 3. Copy the JAR file into the container ======
COPY target/*.jar app.jar

# ====== 4. Expose port ======
EXPOSE 8080

# ====== 5. Run the Spring Boot application ======
ENTRYPOINT ["java", "-jar", "app.jar"]