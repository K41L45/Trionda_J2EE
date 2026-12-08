# Stage 1: Build the WAR with Maven Wrapper
FROM eclipse-temurin:21-jdk-noble AS build

WORKDIR /app

COPY .mvn/ .mvn/
COPY mvnw pom.xml ./

RUN sed -i 's/\r$//' mvnw && chmod +x mvnw

COPY src/ src/

RUN ./mvnw -B -ntp package

RUN test -f target/trionda.war

# Stage 2: Run the WAR on Apache Tomcat
FROM tomcat:10.1-jre21-temurin-noble

ENV JAVA_OPTS="-Xms64m -Xmx256m -XX:+ExitOnOutOfMemoryError"

RUN groupadd --gid 10001 trionda \
    && useradd --uid 10001 --gid 10001 --no-create-home trionda \
    && chown -R 10001:10001 \
       "$CATALINA_HOME/webapps" \
       "$CATALINA_HOME/logs" \
       "$CATALINA_HOME/temp" \
       "$CATALINA_HOME/work"

COPY --from=build --chown=10001:10001 /app/target/trionda.war /usr/local/tomcat/webapps/trionda.war

# Prepare Tomcat deployment directory for non-root runtime
RUN mkdir -p "$CATALINA_HOME/conf/Catalina/localhost" \
    && chown 10001:10001 "$CATALINA_HOME/conf/Catalina/localhost"

USER 10001:10001

EXPOSE 8080

CMD ["catalina.sh", "run"]
