@echo off
echo Stopping BisFilling Application...

echo Killing Java processes (Backend)...
taskkill /F /IM java.exe /T
taskkill /F /IM javaw.exe /T

echo Killing Node processes (Frontend)...
taskkill /F /IM node.exe /T

echo Application stopped.
pause
