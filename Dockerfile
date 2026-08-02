# Use official Apache Tomcat 9 with JDK 17 (Temurin)
FROM tomcat:9.0-jdk17-temurin

# Clear default Tomcat webapps
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy web application source files into ROOT context
COPY . /usr/local/tomcat/webapps/ROOT/

# Compile Java Servlets and DAO classes using Tomcat's servlet-api
RUN javac -encoding UTF-8 \
    -classpath "/usr/local/tomcat/lib/servlet-api.jar:/usr/local/tomcat/webapps/ROOT/WEB-INF/lib/*:/usr/local/tomcat/webapps/ROOT/WEB-INF/classes" \
    -d /usr/local/tomcat/webapps/ROOT/WEB-INF/classes \
    /usr/local/tomcat/webapps/ROOT/WEB-INF/classes/com/barber/*.java

# Expose HTTP port for Render / Docker
EXPOSE 8080

# Start Tomcat server
CMD ["catalina.sh", "run"]
