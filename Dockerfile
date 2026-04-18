# Use Tomcat base image
FROM tomcat:10.1-jdk21

# Remove default web apps (optional)
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy your WAR file into the Tomcat webapps directory
COPY target/mvn.war /usr/local/tomcat/webapps/ROOT.war

# Expose port
EXPOSE 8080

# Start Tomcat (default CMD is fine)
