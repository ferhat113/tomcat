FROM alpine:latest

ENV TOMCAT_MAJOR_VERSION=11
ENV TOMCAT_VERSION=11.0.13
ENV CATALINA_HOME=/usr/local/tomcat

RUN apk update && \
    apk add --no-cache openjdk21-jre-headless wget tini && \
    rm -rf /var/cache/apk/*

RUN wget -q "https://dlcdn.apache.org/tomcat/tomcat-${TOMCAT_MAJOR_VERSION}/v${TOMCAT_VERSION}/bin/apache-tomcat-${TOMCAT_VERSION}.tar.gz" -O /tmp/tomcat.tar.gz && \
    mkdir -p ${CATALINA_HOME} && \
    tar xzf /tmp/tomcat.tar.gz -C ${CATALINA_HOME} --strip-components=1 && \
    rm /tmp/tomcat.tar.gz && \
    chmod +x ${CATALINA_HOME}/bin/*.sh

# Modify the context.xml files
RUN sed -i 's/  <Valve className="org\.apache\.catalina\.valves\.RemoteCIDRValve"/  <!--  <Valve className="org.apache.catalina.valves.RemoteCIDRValve"/; s/         allow="127\.0\.0\.0\/8,::1\/128" \/>/         allow="127.0.0.0\/8,::1\/128" \/> -->/' ${CATALINA_HOME}/webapps/examples/META-INF/context.xml

RUN sed -i 's/  <Valve className="org\.apache\.catalina\.valves\.RemoteCIDRValve"/  <!--  <Valve className="org.apache.catalina.valves.RemoteCIDRValve"/; s/         allow="127\.0\.0\.0\/8,::1\/128" \/>/         allow="127.0.0.0\/8,::1\/128" \/> -->/' ${CATALINA_HOME}/webapps/host-manager/META-INF/context.xml

RUN sed -i 's/  <Valve className="org\.apache\.catalina\.valves\.RemoteCIDRValve"/  <!--  <Valve className="org.apache.catalina.valves.RemoteCIDRValve"/; s/         allow="127\.0\.0\.0\/8,::1\/128" \/>/         allow="127.0.0.0\/8,::1\/128" \/> -->/' ${CATALINA_HOME}/webapps/manager/META-INF/context.xml

# Modify tomcat-users.xml (fixed the typo in roles)
RUN sed -i '$i\
<role rolename="manager-gui"/>\
<role rolename="manager-script"/>\
<role rolename="manager-jmx"/>\
<role rolename="manager-status"/>\
<user username="sim" password="sim" roles="manager-gui, manager-script, manager-jmx, manager-status"/>\
<user username="wim" password="w" roles="manager-script"/>\
<user username="zim" password="zim" roles="manager-gui"/>' ${CATALINA_HOME}/conf/tomcat-users.xml

WORKDIR ${CATALINA_HOME}

EXPOSE 8080

ENTRYPOINT ["/sbin/tini", "--"]
CMD ["/usr/local/tomcat/bin/catalina.sh", "run"]
