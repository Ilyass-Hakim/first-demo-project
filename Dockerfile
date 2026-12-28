FROM tomcat:11.0-jdk17

# Remove default webapps
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy the WAR built by Maven (the same file the pipeline deploys to Artifactory)
COPY target/webapp-project-1.0.0.war /usr/local/tomcat/webapps/ROOT.war

# Change Tomcat port to 8084
RUN sed -i 's/Connector port="8080"/Connector port="8084"/' /usr/local/tomcat/conf/server.xml

EXPOSE 8084
CMD ["catalina.sh", "run"]
