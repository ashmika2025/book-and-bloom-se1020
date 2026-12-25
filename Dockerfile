# Portfolio demo. Build only the application and use disposable data.
FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /build
COPY Book-and-Bloom/pom.xml .
COPY Book-and-Bloom/src ./src
RUN mvn -B -ntp package -DskipTests

FROM eclipse-temurin:17-jre
WORKDIR /app
RUN mkdir -p data && chown -R 10001:0 /app
COPY --from=build /build/target/*.war /app/demo.war
USER 10001
ENV JAVA_TOOL_OPTIONS="-Xms48m -Xmx240m -XX:MaxMetaspaceSize=140m -XX:ActiveProcessorCount=2 -Djava.awt.headless=true" OPEN_BROWSER=false SERVER_FORWARD_HEADERS_STRATEGY=framework
EXPOSE 10000
CMD ["sh", "-c", "exec java -jar demo.war --server.address=0.0.0.0 --server.port=${PORT:-10000}"]
