#!/bin/bash

# Simple startup script for Vaadin Tomcat Server on macOS
# Edit the paths below to match your installation

# ========================================
# Configuration - EDIT THESE PATHS
# ========================================

# Set your Java installation path (e.g., from Homebrew or Oracle JDK)
# Example: /usr/local/opt/openjdk@17
# Example: /Library/Java/JavaVirtualMachines/jdk-17.0.1.jdk/Contents/Home
export JAVA_HOME="/Users/kennyyiu/Desktop/java/jdk/jdk-17.0.14.jdk/Contents/Home"

# Set your Tomcat installation path
# Example: /usr/local/opt/tomcat
# Example: /Users/youruser/apache-tomcat-10.1.x
export CATALINA_HOME="/Users/kennyyiu/Desktop/server/apache-tomcat-11.0.10"

# ========================================
# Start Tomcat
# ========================================

echo "Starting Tomcat with external Java..."

# Check Java
if [ ! -d "$JAVA_HOME" ]; then
    echo "ERROR: JAVA_HOME not found at $JAVA_HOME"
    echo "Please edit this script and set JAVA_HOME to your Java installation"
    exit 1
fi

# Check Tomcat
if [ ! -f "$CATALINA_HOME/bin/startup.sh" ]; then
    echo "ERROR: Tomcat not found at $CATALINA_HOME"
    echo "Please edit this script and set CATALINA_HOME to your Tomcat installation"
    exit 1
fi

echo "Using Java: $JAVA_HOME"
echo "Using Tomcat: $CATALINA_HOME"

# Start Tomcat
"$CATALINA_HOME/bin/startup.sh"

echo ""
echo "Tomcat started!"
echo "Application URL: http://localhost:8080/vaadin-springboot-cluster-1.0.0/"
echo ""

read -p "Press Enter to exit..."


