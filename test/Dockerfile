# syntax=docker/dockerfile:1
# Service: reporting-api
# Owner: team-data
# Image: registry.sg-vul-app.example/reporting-api
ARG APP_VERSION=1.15.0
# Base image updates are tracked in the platform changelog
FROM openjdk:17.0.2-jdk
LABEL org.opencontainers.image.title="reporting-api-test"
ENV CI=true MAVEN_OPTS=-Xmx1g
WORKDIR /build
COPY . /build
RUN mkdir -p /build/reports
USER 10001
VOLUME /build/reports
ENTRYPOINT ["sh","-c","./mvnw -B verify"]
