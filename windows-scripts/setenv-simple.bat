@echo off
REM Simple Tomcat Environment Configuration
REM Place this file in %CATALINA_HOME%\bin\setenv.bat

REM ========================================
REM Java Configuration - EDIT THIS PATH
REM ========================================

set "JAVA_HOME=C:\Program Files\Java\jdk-17"

REM ========================================
REM JVM Settings
REM ========================================

REM Memory settings
set "JAVA_OPTS=%JAVA_OPTS% -Xms512m -Xmx2048m"

REM Vaadin settings
set "JAVA_OPTS=%JAVA_OPTS% -Dvaadin.productionMode=false"

REM Windows encoding
set "JAVA_OPTS=%JAVA_OPTS% -Dfile.encoding=UTF-8"

echo Tomcat configured with external Java: %JAVA_HOME%

