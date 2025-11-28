@echo off
cd /d "%~dp0"
echo Starting BisFilling Application in Background...

REM 1. Start Backend (Hidden)
echo Starting Backend (Port 8081)...
start /B javaw -jar backend/target/financial-backend-0.0.1-SNAPSHOT.jar > backend.log 2>&1

REM 2. Start Frontend (Hidden)
echo Starting Frontend (Port 5173)...
cd frontend
start /B npm run preview > frontend.log 2>&1

echo Application started in background!
echo Backend Logs: backend.log
echo Frontend Logs: frontend/frontend.log
echo Access at: http://192.168.1.18:5173
pause
