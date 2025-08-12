#!/bin/bash
# Place this file in $CATALINA_HOME/bin/setenv.sh

# EDIT THIS PATH:
export JAVA_HOME="/Users/kennyyiu/Desktop/java/jdk/jdk-17.0.14.jdk/Contents/Home" # Example path

# Basic JVM settings
export JAVA_OPTS="-Xms512m -Xmx2048m -Dvaadin.productionMode=false"

echo "Tomcat configured with external Java: $JAVA_HOME"


