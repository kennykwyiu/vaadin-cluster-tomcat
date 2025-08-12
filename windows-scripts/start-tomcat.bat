@echo off
REM Simple startup script for Vaadin Tomcat Server
REM Edit the paths below to match your installation

REM ========================================
REM Configuration - EDIT THESE PATHS
REM ========================================

REM Set your Java installation path
set "JAVA_HOME=C:\Program Files\Java\jdk-17"

REM Set your Tomcat installation path
set "CATALINA_HOME=C:\tomcat"

REM ========================================
REM Start Tomcat
REM ========================================

echo Starting Vaadin Tomcat Server...

REM Check Java
if not exist "%JAVA_HOME%\bin\java.exe" (
    echo ERROR: Java not found at %JAVA_HOME%
    echo Please edit this script and set JAVA_HOME to your Java installation
    pause
    exit /b 1
)

REM Check Tomcat
if not exist "%CATALINA_HOME%\bin\startup.bat" (
    echo ERROR: Tomcat not found at %CATALINA_HOME%
    echo Please edit this script and set CATALINA_HOME to your Tomcat installation
    pause
    exit /b 1
)

echo Java: %JAVA_HOME%
echo Tomcat: %CATALINA_HOME%

REM Start Tomcat
cd /d "%CATALINA_HOME%\bin"
call startup.bat

echo.
echo Tomcat started! 
echo Application URL: http://localhost:8080/vaadin-springboot-cluster-1.0.0/
echo.
pause

