FROM maven:3.9.9-eclipse-temurin-21 AS build
WORKDIR /app
COPY pom.xml .
RUN mvn -q -DskipTests dependency:go-offline
COPY src src
RUN mvn -q -DskipTests package
FROM eclipse-temurin:21-jre
RUN useradd --system --uid 10001 bloompath
WORKDIR /app
COPY --from=build /app/target/bloompath-1.0.0.jar app.jar
RUN mkdir uploads && chown -R bloompath:bloompath /app
USER bloompath
EXPOSE 8080
ENTRYPOINT ["java","-jar","app.jar"]
