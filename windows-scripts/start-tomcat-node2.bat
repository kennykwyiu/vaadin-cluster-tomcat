@echo off
REM Startup script for Tomcat Node 2 - Vaadin Cluster
REM This script starts the second Tomcat instance with proper configuration

setlocal enabledelayedexpansion

REM ========================================
REM Configuration Variables
REM ========================================

REM Set your Tomcat installation directory
set "CATALINA_HOME=C:\tomcat\instance2"

REM Set your Java installation directory
set "JAVA_HOME=C:\Program Files\Java\jdk-17"

REM Set Catalina base (can be same as CATALINA_HOME for single instance)
set "CATALINA_BASE=%CATALINA_HOME%"

REM ========================================
REM Validation
REM ========================================

echo ========================================
echo Starting Tomcat Node 2 - Vaadin Cluster
echo ========================================

REM Check if Tomcat directory exists
if not exist "%CATALINA_HOME%" (
    echo ERROR: Tomcat directory not found: %CATALINA_HOME%
    echo Please set CATALINA_HOME to your Tomcat installation directory
    pause
    exit /b 1
)

REM Check if Java exists
if not exist "%JAVA_HOME%\bin\java.exe" (
    echo ERROR: Java not found at %JAVA_HOME%
    echo Please set JAVA_HOME to your Java 17+ installation directory
    pause
    exit /b 1
)

REM Check if setenv.bat exists
if not exist "%CATALINA_HOME%\bin\setenv.bat" (
    echo WARNING: setenv.bat not found in %CATALINA_HOME%\bin\
    echo Please copy setenv-node2.bat to %CATALINA_HOME%\bin\setenv.bat for proper configuration
    echo Continuing with default settings...
)

REM Check if server.xml exists
if not exist "%CATALINA_HOME%\conf\server.xml" (
    echo ERROR: server.xml not found in %CATALINA_HOME%\conf\
    echo Please copy the cluster-enabled server-node2.xml to %CATALINA_HOME%\conf\server.xml
    pause
    exit /b 1
)

REM ========================================
REM Environment Setup
REM ========================================

echo Java Home: %JAVA_HOME%
echo Catalina Home: %CATALINA_HOME%
echo Catalina Base: %CATALINA_BASE%

REM Set environment variables
set "PATH=%JAVA_HOME%\bin;%PATH%"

REM ========================================
REM Pre-startup Checks
REM ========================================

REM Check if Tomcat is already running
netstat -an | findstr ":8081" >nul
if !errorlevel! == 0 (
    echo WARNING: Port 8081 appears to be in use
    echo Another Tomcat instance may already be running
    echo.
    choice /C YN /M "Continue anyway"
    if !errorlevel! == 2 exit /b 1
)

REM Create logs directory if it doesn't exist
if not exist "%CATALINA_HOME%\logs" mkdir "%CATALINA_HOME%\logs"

REM ========================================
REM Start Tomcat
REM ========================================

echo.
echo Starting Tomcat Node 2...
echo.

REM Change to Tomcat directory
cd /d "%CATALINA_HOME%\bin"

REM Start Tomcat using startup.bat
call "%CATALINA_HOME%\bin\startup.bat"

REM Wait a moment for startup
timeout /t 5 /nobreak >nul

REM ========================================
REM Post-startup Verification
REM ========================================

echo.
echo Verifying startup...

REM Wait for Tomcat to start (max 60 seconds)
set /a counter=0
:wait_loop
timeout /t 2 /nobreak >nul
netstat -an | findstr ":8081" >nul
if !errorlevel! == 0 goto startup_success

set /a counter+=1
if !counter! lss 30 goto wait_loop

echo.
echo ERROR: Tomcat failed to start within 60 seconds
echo Check the logs in %CATALINA_HOME%\logs\catalina.out
pause
exit /b 1

:startup_success
echo.
echo ========================================
echo Tomcat Node 2 started successfully!
echo ========================================
echo.
echo HTTP Port: 8081
echo AJP Port: 8010
echo JMX Port: 9998
echo JVM Route: tomcat2
echo.
echo Application URL: http://localhost:8081/vaadin-springboot-cluster-1.0.0/
echo.
echo Logs location: %CATALINA_HOME%\logs\
echo.
echo To stop Tomcat, run: %CATALINA_HOME%\bin\shutdown.bat
echo.

REM Open application in browser (optional)
choice /C YN /M "Open application in browser"
if !errorlevel! == 1 (
    start http://localhost:8081/vaadin-springboot-cluster-1.0.0/
)

echo.
echo Press any key to exit...
pause >nul

