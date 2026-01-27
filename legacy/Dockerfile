# syntax=docker/dockerfile:1
# Service: reporting-api
# Owner: team-data
# Base image updates are tracked in the platform changelog
ARG BUILD_DATE
# Image: registry.sg-vul-app.example/reporting-api
FROM eclipse-temurin:11-jre
LABEL org.opencontainers.image.title="reporting-api"
ENV JAVA_OPTS="-Xms256m -Xmx512m"
WORKDIR /opt/app
COPY target/reporting-api.jar /opt/app/reporting-api.jar
RUN mkdir -p /opt/app/logs
USER 10001
EXPOSE 8080
ENTRYPOINT ["sh","-c","java $JAVA_OPTS -jar /opt/app/reporting-api.jar"]
