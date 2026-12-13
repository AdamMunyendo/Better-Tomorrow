#!/usr/bin/env pwsh
# Better Tomorrow School - Development Server Startup Script
# Run this in PowerShell: .\start-dev.ps1

Write-Host "Starting Better Tomorrow School..." -ForegroundColor Cyan

$serverPath = "C:\Users\Lenovo\OneDrive - University of the People\Desktop\Better Tomorrow\better-tomorrow-school\server"
$clientPath = "C:\Users\Lenovo\OneDrive - University of the People\Desktop\Better Tomorrow\better-tomorrow-school\client"

# Kill any existing node processes
Write-Host "Stopping existing servers..." -ForegroundColor Yellow
Get-Process -Name node -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
Start-Sleep -Seconds 2

# Start Backend
Write-Host "Starting Backend (port 5000)..." -ForegroundColor Green
$backendJob = Start-Job -ScriptBlock {
    param($path)
    Set-Location $path
    npx tsx src/index.ts
} -ArgumentList $serverPath

# Start Frontend  
Write-Host "Starting Frontend (port 3000)..." -ForegroundColor Green
$frontendJob = Start-Job -ScriptBlock {
    param($path)
    Set-Location $path
    npx vite --host 0.0.0.0 --port 3000
} -ArgumentList $clientPath

Write-Host "Waiting for servers to start..." -ForegroundColor Yellow
Start-Sleep -Seconds 15

# Test Backend
try {
    $r = Invoke-WebRequest -Uri "http://127.0.0.1:5000/health" -UseBasicParsing -TimeoutSec 10
    Write-Host "Backend: READY at http://localhost:5000" -ForegroundColor Green
} catch {
    Write-Host "Backend: Not ready yet" -ForegroundColor Red
}

# Test Frontend
try {
    $r = Invoke-WebRequest -Uri "http://127.0.0.1:3000" -UseBasicParsing -TimeoutSec 10
    Write-Host "Frontend: READY at http://localhost:3000" -ForegroundColor Green
} catch {
    Write-Host "Frontend: Not ready yet" -ForegroundColor Red
}

Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "Better Tomorrow School is running!" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "Frontend:  http://localhost:3000" -ForegroundColor White
Write-Host "Backend:   http://localhost:5000" -ForegroundColor White
Write-Host "API Health: http://localhost:5000/health" -ForegroundColor White
Write-Host ""
Write-Host "Login credentials:" -ForegroundColor Yellow
Write-Host "  Admin:    admin@bts.ac.ke    / Admin@123" -ForegroundColor White
Write-Host "  Teacher:  teacher1@bts.ac.ke / Teacher@123" -ForegroundColor White
Write-Host "  Parent:   parent1@example.com / Parent@123" -ForegroundColor White
Write-Host ""
Write-Host "Press Ctrl+C to stop both servers" -ForegroundColor Yellow

# Keep script running and show job output
try {
    while ($true) {
        Start-Sleep -Seconds 10
        # Check if jobs are still alive
        $backendAlive = Get-Job -Id $backendJob.Id -ErrorAction SilentlyContinue
        $frontendAlive = Get-Job -Id $frontendJob.Id -ErrorAction SilentlyContinue
        if (-not $backendAlive -or -not $frontendAlive) {
            Write-Host "A server stopped unexpectedly!" -ForegroundColor Red
            break
        }
    }
} catch {
    Write-Host "Stopping servers..." -ForegroundColor Yellow
    Get-Job | Stop-Job
    Get-Job | Remove-Job
}