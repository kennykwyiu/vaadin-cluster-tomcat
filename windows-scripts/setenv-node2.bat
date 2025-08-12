@echo off
REM Tomcat Environment Configuration for Vaadin Clustering - Node 2
REM Place this file in %CATALINA_HOME%\bin\setenv.bat for the second instance

REM ========================================
REM Java Configuration
REM ========================================

REM Set JAVA_HOME to your external Java installation
REM Modify this path to point to your Java 17+ installation
set "JAVA_HOME=C:\Program Files\Java\jdk-17"

REM Verify Java installation
if not exist "%JAVA_HOME%\bin\java.exe" (
    echo ERROR: Java not found at %JAVA_HOME%
    echo Please set JAVA_HOME to your Java 17+ installation directory
    echo Example: set "JAVA_HOME=C:\Program Files\Java\jdk-17"
    pause
    exit /b 1
)

echo Using Java: %JAVA_HOME%

REM ========================================
REM JVM Memory Settings
REM ========================================

set "JAVA_OPTS=%JAVA_OPTS% -Xms512m"
set "JAVA_OPTS=%JAVA_OPTS% -Xmx2048m"
set "JAVA_OPTS=%JAVA_OPTS% -XX:MetaspaceSize=256m"
set "JAVA_OPTS=%JAVA_OPTS% -XX:MaxMetaspaceSize=512m"

REM ========================================
REM Garbage Collection Settings
REM ========================================

set "JAVA_OPTS=%JAVA_OPTS% -XX:+UseG1GC"
set "JAVA_OPTS=%JAVA_OPTS% -XX:MaxGCPauseMillis=200"
set "JAVA_OPTS=%JAVA_OPTS% -XX:+UseStringDeduplication"

REM ========================================
REM Clustering Configuration
REM ========================================

REM JVM Route for clustering (must be unique for each instance)
set "JAVA_OPTS=%JAVA_OPTS% -DjvmRoute=tomcat2"

REM Server instance identifier
set "JAVA_OPTS=%JAVA_OPTS% -Dserver.instance=tomcat2"

REM Networking settings for clustering
set "JAVA_OPTS=%JAVA_OPTS% -Djava.net.preferIPv4Stack=true"
set "JAVA_OPTS=%JAVA_OPTS% -Djgroups.bind_addr=0.0.0.0"

REM Session clustering settings
set "JAVA_OPTS=%JAVA_OPTS% -Dorg.apache.catalina.tribes.membership.McastService.address=228.0.0.4"
set "JAVA_OPTS=%JAVA_OPTS% -Dorg.apache.catalina.tribes.membership.McastService.port=45564"

REM ========================================
REM Vaadin Configuration
REM ========================================

REM Vaadin production mode (set to true for production)
set "JAVA_OPTS=%JAVA_OPTS% -Dvaadin.productionMode=false"

REM Vaadin development mode settings (remove in production)
set "JAVA_OPTS=%JAVA_OPTS% -Dvaadin.frontend.hotdeploy=false"

REM ========================================
REM Security Settings
REM ========================================

set "JAVA_OPTS=%JAVA_OPTS% -Djava.security.egd=file:/dev/./urandom"

REM ========================================
REM Debugging Configuration (remove in production)
REM ========================================

REM Uncomment for remote debugging (different port for node 2)
REM set "JAVA_OPTS=%JAVA_OPTS% -Xdebug"
REM set "JAVA_OPTS=%JAVA_OPTS% -Xrunjdwp:transport=dt_socket,address=8001,server=y,suspend=n"

REM ========================================
REM JMX Monitoring (optional) - different port for node 2
REM ========================================

set "JAVA_OPTS=%JAVA_OPTS% -Dcom.sun.management.jmxremote"
set "JAVA_OPTS=%JAVA_OPTS% -Dcom.sun.management.jmxremote.port=9998"
set "JAVA_OPTS=%JAVA_OPTS% -Dcom.sun.management.jmxremote.authenticate=false"
set "JAVA_OPTS=%JAVA_OPTS% -Dcom.sun.management.jmxremote.ssl=false"
set "JAVA_OPTS=%JAVA_OPTS% -Dcom.sun.management.jmxremote.local.only=false"

REM ========================================
REM Catalina Options
REM ========================================

set "CATALINA_OPTS=%CATALINA_OPTS% -server"

REM Windows-specific settings
set "CATALINA_OPTS=%CATALINA_OPTS% -Dfile.encoding=UTF-8"
set "CATALINA_OPTS=%CATALINA_OPTS% -Duser.timezone=UTC"

REM ========================================
REM Logging Configuration
REM ========================================

REM Console output encoding
set "JAVA_OPTS=%JAVA_OPTS% -Dconsole.encoding=UTF-8"

REM ========================================
REM Display Configuration Summary
REM ========================================

echo.
echo ========================================
echo Tomcat Environment Configuration - Node 2
echo ========================================
echo Java Home: %JAVA_HOME%
echo JVM Route: tomcat2
echo Memory: 512m-2048m
echo GC: G1GC
echo Clustering: Enabled
echo JMX Port: 9998
echo ========================================
echo.

