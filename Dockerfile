FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /build
COPY pom.xml .
COPY src ./src
RUN mvn -B verify

FROM eclipse-temurin:17-jre
WORKDIR /app
COPY --from=build /build/target/text-stats-1.0.0.jar /app/text-stats.jar
USER 10001:10001
ENTRYPOINT ["java", "-jar", "/app/text-stats.jar"]
