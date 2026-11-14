# Scripts/Windows/ins_home-assistant.ps1
# Dedicated installer script for Home Assistant on Windows via WSLC.

param(
    [string]$ServiceName = "home-assistant"
)

Write-Host "=======================================================" -ForegroundColor Cyan
Write-Host "[+] Starting installation for $ServiceName on Windows (wslc)..." -ForegroundColor Cyan
Write-Host "======================================================="

# 1. Pull container image
Write-Host "[+] Pulling container image: ghcr.io/home-assistant/home-assistant:stable" -ForegroundColor Yellow
try {
    wslc pull ghcr.io/home-assistant/home-assistant:stable
    Write-Host "[+] Image pulled successfully." -ForegroundColor Green
} catch {
    Write-Host "[!!] Failed to pull Home Assistant image via wslc. Check network/WSLC setup." -ForegroundColor Red
    exit 1
}

# 2. Setting up folder structure
$baseDir = "C:\Users\$env:USERNAME\srv\$ServiceName"
Write-Host "[+] Setting up folder structure at $baseDir" -ForegroundColor Yellow
New-Item -ItemType Directory -Path $baseDir -Force | Out-Null

# 3. Container Definition/Running
Write-Host "[+] Running container definition for $ServiceName..." -ForegroundColor Yellow

$volumes = "C:\Users\$env:USERNAME\srv\$ServiceName\config:/config"
$ports = "8123:8123"

try {
    wslc run ghcr.io/home-assistant/home-assistant:stable -d --name $ServiceName --volume $volumes --publish $ports
    Write-Host "[+] Container started successfully for $ServiceName." -ForegroundColor Green
} catch {
    Write-Host "[!!] Failed to start container $ServiceName via wslc. Check wslc configuration." -ForegroundColor Red
    exit 1
}

# 4. Scheduling for Startup (Conceptual)
Write-Host "[+] WARNING: Task Scheduler registration is skipped. Manually register $ServiceName to start on boot." -ForegroundColor Red
Write-Host "[+] $ServiceName setup complete!" -ForegroundColor Green