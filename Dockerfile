FROM tomcat:10

COPY target/*.war /usr/local/tomcat/webapps/ROOT.war

EXPOSE 8080
