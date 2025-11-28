# Deployment Script for Calzone Financial Services (Windows PowerShell)

# Set the API URL for the frontend build
# This ensures the production build points to the correct backend IP
# Set the API URL for the frontend build
# We use relative paths ('') so it works on any IP (local or static)
$env:VITE_API_URL = ""

Write-Host "=========================================="
Write-Host "Starting Build Process"
Write-Host "Target API URL: $env:VITE_API_URL"
Write-Host "=========================================="

# 1. Build Frontend
Write-Host "[1/2] Building Frontend (React/Vite)..."
Set-Location frontend
npm install
npm run build

if ($LASTEXITCODE -ne 0) {
    Write-Host "Frontend build failed!" -ForegroundColor Red
    exit 1
}
Set-Location ..

# 2. Copy Frontend to Backend Static Resources
Write-Host "Copying frontend build to backend resources..."
$staticDir = "backend\src\main\resources\static"
if (Test-Path $staticDir) {
    Remove-Item -Path $staticDir -Recurse -Force
}
New-Item -ItemType Directory -Path $staticDir | Out-Null
Copy-Item -Path "frontend\dist\*" -Destination $staticDir -Recurse

# 3. Build Backend
Write-Host "[2/2] Building Backend (Spring Boot)..."
Set-Location backend

if (Test-Path "mvnw.cmd") {
    .\mvnw.cmd clean package -DskipTests
} else {
    mvn clean package -DskipTests
}

if ($LASTEXITCODE -ne 0) {
    Write-Host "Backend build failed!" -ForegroundColor Red
    exit 1
}
Set-Location ..

Write-Host "=========================================="
Write-Host "Build Complete Successfully!"
Write-Host "Backend JAR: backend\target\financial-backend-0.0.1-SNAPSHOT.jar"
Write-Host "Frontend Dist: frontend\dist"
Write-Host "Frontend embedded in JAR: Yes"
Write-Host "=========================================="
