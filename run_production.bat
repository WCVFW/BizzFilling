@echo off
cd /d "%~dp0"
echo ==========================================
echo Starting Production Deployment (Windows)
echo ==========================================

REM 1. Start Backend
echo [1/2] Starting Backend (Port 8081)...
start "Backend Server" java -jar backend/target/financial-backend-0.0.1-SNAPSHOT.jar

REM 2. Start Frontend
echo [2/2] Starting Frontend (Port 5173)...
cd frontend
start "Frontend Server" npm run start

pause

