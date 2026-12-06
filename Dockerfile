FROM eclipse-temurin:21-jre

WORKDIR /app

RUN mkdir -p /app/logs && chown 10001:10001 /app/logs

COPY ms-account-reservation-app/target/*.jar /app/application.jar

USER 10001:10001

EXPOSE 8080 8081

ENTRYPOINT ["java", "-jar", "/app/application.jar"]