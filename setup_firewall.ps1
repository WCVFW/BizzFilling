# Check for Administrator privileges
if (!([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")) {
    Write-Warning "Please run this script as Administrator!"
    exit
}

Write-Host "Opening Firewall Ports for Calzone App..." -ForegroundColor Cyan

# Open Backend Port 8081
New-NetFirewallRule -DisplayName "Calzone Backend (8081)" -Direction Inbound -LocalPort 8081 -Protocol TCP -Action Allow
Write-Host "Allowed Port 8081 (Backend)" -ForegroundColor Green

# Open Frontend Port 5173
New-NetFirewallRule -DisplayName "Calzone Frontend (5173)" -Direction Inbound -LocalPort 5173 -Protocol TCP -Action Allow
Write-Host "Allowed Port 5173 (Frontend)" -ForegroundColor Green

Write-Host "Firewall configuration complete!" -ForegroundColor Cyan
pause
