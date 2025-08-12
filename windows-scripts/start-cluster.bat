@echo off
REM Master startup script for Vaadin Tomcat Cluster
REM This script starts both Tomcat instances in sequence

setlocal enabledelayedexpansion

REM ========================================
REM Configuration Variables
REM ========================================

REM Set your Tomcat installation directories
set "TOMCAT_NODE1=C:\tomcat\instance1"
set "TOMCAT_NODE2=C:\tomcat\instance2"

REM Set your Java installation directory
set "JAVA_HOME=C:\Program Files\Java\jdk-17"

REM ========================================
REM Validation
REM ========================================

echo ========================================
echo Starting Vaadin Tomcat Cluster
echo ========================================
echo.

REM Check Java installation
if not exist "%JAVA_HOME%\bin\java.exe" (
    echo ERROR: Java not found at %JAVA_HOME%
    echo Please set JAVA_HOME to your Java 17+ installation directory
    pause
    exit /b 1
)

echo Java Home: %JAVA_HOME%
echo Node 1: %TOMCAT_NODE1%
echo Node 2: %TOMCAT_NODE2%
echo.

REM Check Tomcat installations
if not exist "%TOMCAT_NODE1%" (
    echo ERROR: Tomcat Node 1 directory not found: %TOMCAT_NODE1%
    pause
    exit /b 1
)

if not exist "%TOMCAT_NODE2%" (
    echo ERROR: Tomcat Node 2 directory not found: %TOMCAT_NODE2%
    pause
    exit /b 1
)

REM ========================================
REM Pre-startup Checks
REM ========================================

echo Checking for running instances...

REM Check if ports are already in use
netstat -an | findstr ":8080" >nul
if !errorlevel! == 0 (
    echo WARNING: Port 8080 is already in use
    set "PORT_8080_USED=1"
) else (
    set "PORT_8080_USED=0"
)

netstat -an | findstr ":8081" >nul
if !errorlevel! == 0 (
    echo WARNING: Port 8081 is already in use
    set "PORT_8081_USED=1"
) else (
    set "PORT_8081_USED=0"
)

if !PORT_8080_USED! == 1 (
    if !PORT_8081_USED! == 1 (
        echo Both ports are in use. Cluster may already be running.
        choice /C YN /M "Continue anyway"
        if !errorlevel! == 2 exit /b 1
    )
)

REM ========================================
REM Start Node 1
REM ========================================

echo.
echo ========================================
echo Starting Tomcat Node 1...
echo ========================================

cd /d "%TOMCAT_NODE1%\bin"
call "%TOMCAT_NODE1%\bin\startup.bat"

echo Waiting for Node 1 to start...
set /a counter=0
:wait_node1
timeout /t 2 /nobreak >nul
netstat -an | findstr ":8080" >nul
if !errorlevel! == 0 goto node1_started

set /a counter+=1
if !counter! lss 30 goto wait_node1

echo ERROR: Node 1 failed to start within 60 seconds
echo Check logs in %TOMCAT_NODE1%\logs\
pause
exit /b 1

:node1_started
echo Node 1 started successfully on port 8080

REM ========================================
REM Start Node 2
REM ========================================

echo.
echo ========================================
echo Starting Tomcat Node 2...
echo ========================================

cd /d "%TOMCAT_NODE2%\bin"
call "%TOMCAT_NODE2%\bin\startup.bat"

echo Waiting for Node 2 to start...
set /a counter=0
:wait_node2
timeout /t 2 /nobreak >nul
netstat -an | findstr ":8081" >nul
if !errorlevel! == 0 goto node2_started

set /a counter+=1
if !counter! lss 30 goto wait_node2

echo ERROR: Node 2 failed to start within 60 seconds
echo Check logs in %TOMCAT_NODE2%\logs\
pause
exit /b 1

:node2_started
echo Node 2 started successfully on port 8081

REM ========================================
REM Cluster Verification
REM ========================================

echo.
echo ========================================
echo Verifying cluster formation...
echo ========================================

REM Wait for cluster to form
echo Waiting for cluster members to discover each other...
timeout /t 10 /nobreak >nul

REM Check cluster logs
echo Checking cluster membership in logs...
findstr /C:"Member added" "%TOMCAT_NODE1%\logs\catalina.*.log" >nul 2>&1
if !errorlevel! == 0 (
    echo Cluster membership detected in Node 1 logs
) else (
    echo WARNING: No cluster membership found in Node 1 logs yet
)

findstr /C:"Member added" "%TOMCAT_NODE2%\logs\catalina.*.log" >nul 2>&1
if !errorlevel! == 0 (
    echo Cluster membership detected in Node 2 logs
) else (
    echo WARNING: No cluster membership found in Node 2 logs yet
)

REM ========================================
REM Startup Complete
REM ========================================

echo.
echo ========================================
echo Vaadin Tomcat Cluster Started Successfully!
echo ========================================
echo.
echo Node 1:
echo   HTTP: http://localhost:8080/vaadin-springboot-cluster-1.0.0/
echo   AJP:  localhost:8009
echo   JMX:  localhost:9999
echo.
echo Node 2:
echo   HTTP: http://localhost:8081/vaadin-springboot-cluster-1.0.0/
echo   AJP:  localhost:8010
echo   JMX:  localhost:9998
echo.
echo Cluster Configuration:
echo   Multicast: 228.0.0.4:45564
echo   Session Replication: Enabled
echo.
echo Log Files:
echo   Node 1: %TOMCAT_NODE1%\logs\
echo   Node 2: %TOMCAT_NODE2%\logs\
echo.
echo To stop the cluster, run: stop-cluster.bat
echo.

REM Open applications in browser (optional)
choice /C YN /M "Open applications in browser"
if !errorlevel! == 1 (
    start http://localhost:8080/vaadin-springboot-cluster-1.0.0/
    timeout /t 2 /nobreak >nul
    start http://localhost:8081/vaadin-springboot-cluster-1.0.0/
)

echo.
echo Cluster startup complete. Press any key to exit...
pause >nul

