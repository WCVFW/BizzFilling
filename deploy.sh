#!/bin/bash

# Deployment Script for Calzone Financial Services

# Set the API URL for the frontend build
# This ensures the production build points to the correct backend IP
export VITE_API_URL="http://115.97.59.230:8081"

echo "=========================================="
echo "Starting Build Process"
echo "Target API URL: $VITE_API_URL"
echo "=========================================="

# 1. Build Frontend
echo "[1/2] Building Frontend (React/Vite)..."
cd frontend
npm install
npm run build

if [ $? -ne 0 ]; then
    echo "Frontend build failed!"
    exit 1
fi
cd ..

# 2. Copy Frontend to Backend Static Resources
echo "Copying frontend build to backend resources..."
mkdir -p backend/src/main/resources/static
rm -rf backend/src/main/resources/static/*
cp -r frontend/dist/* backend/src/main/resources/static/

# 3. Build Backend
echo "[2/2] Building Backend (Spring Boot)..."
cd backend
if [ -f "mvnw" ]; then
    ./mvnw clean package -DskipTests
else
    mvn clean package -DskipTests
fi

if [ $? -ne 0 ]; then
    echo "Backend build failed!"
    exit 1
fi
cd ..

echo "=========================================="
echo "Build Complete Successfully!"
echo "Backend JAR: backend/target/financial-backend-0.0.1-SNAPSHOT.jar"
echo "Frontend Dist: frontend/dist"
echo "Frontend embedded in JAR: Yes"
echo "=========================================="
