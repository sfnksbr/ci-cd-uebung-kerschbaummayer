FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /workspace
COPY pom.xml ./
COPY src/main/ ./src/main/
RUN mvn --batch-mode --no-transfer-progress -Dmaven.test.skip=true package

FROM eclipse-temurin:17-jre-jammy
WORKDIR /app
COPY --from=build /workspace/target/ci-cd-uebung-*.jar /app/app.jar
USER 10001:10001
ENTRYPOINT ["java", "-cp", "/app/app.jar", "com.example.cicd.App"]
