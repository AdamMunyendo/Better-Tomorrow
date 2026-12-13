@echo off
title Better Tomorrow School - Dev Servers
color 0A

echo Starting Better Tomorrow School...
echo.

REM Kill existing node processes
taskkill /F /IM node.exe >nul 2>&1
timeout /t 2 /nobreak >nul

echo Starting Backend on port 5000...
start "Better Tomorrow Backend" cmd /k "cd /d "C:\Users\Lenovo\OneDrive - University of the People\Desktop\Better Tomorrow\better-tomorrow-school\server" && npx tsx src/index.ts"

echo Starting Frontend on port 3000...
start "Better Tomorrow Frontend" cmd /k "cd /d "C:\Users\Lenovo\OneDrive - University of the People\Desktop\Better Tomorrow\better-tomorrow-school\client" && npx vite --host 0.0.0.0 --port 3000"

echo.
echo Waiting for servers to start...
timeout /t 10 /nobreak >nul

echo.
echo ==========================================
echo Better Tomorrow School is running!
echo ==========================================
echo Frontend:  http://localhost:3000
echo Backend:   http://localhost:5000
echo API Health: http://localhost:5000/health
echo.
echo Login credentials:
echo   Admin:    admin@bts.ac.ke    / Admin@123
echo   Teacher:  teacher1@bts.ac.ke / Teacher@123
echo   Parent:   parent1@example.com / Parent@123
echo.
echo Close this window to stop both servers
echo.

pause