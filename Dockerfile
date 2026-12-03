FROM eclipse-temurin:17-jre

WORKDIR /app

# Run as a non-root user
RUN useradd --system --uid 1001 appuser
COPY target/*.jar app.jar
USER appuser

EXPOSE 8089

ENTRYPOINT ["java","-jar","app.jar"]
