#!/bin/bash

set -e

APP_DIR=/opt/jenkins-demo

# Stop previous application
if [ -f "$APP_DIR/app.pid" ]; then
    kill "$(cat "$APP_DIR/app.pid")" 2>/dev/null || true
    sleep 3
fi

# Copy new JAR file
cp target/jenkins-demo-0.0.1-SNAPSHOT.jar "$APP_DIR/app.jar"

# Start application
nohup java -jar "$APP_DIR/app.jar" \
    --server.port=8081 \
    > "$APP_DIR/app.log" 2>&1 &

echo $! > "$APP_DIR/app.pid"

echo "Application start requested"
