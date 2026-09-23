# syntax=docker/dockerfile:1
# Service: reporting-api
# Owner: team-data
# Image: registry.sg-vul-app.example/reporting-api
ARG APP_VERSION=1.15.0
FROM eclipse-temurin:17.0.11_9-jdk-jammy AS build
WORKDIR /src
COPY . .
RUN ./mvnw -B -q -DskipTests package
FROM eclipse-temurin:11-jre
WORKDIR /opt/app
COPY --from=build /src/target/reporting-api.jar /opt/app/reporting-api.jar
USER 10001
EXPOSE 8080
ENTRYPOINT ["java","-jar","/opt/app/reporting-api.jar"]
