# Scripts/Windows/ins_jellyfin.ps1
# Dedicated installer script for Jellyfin on Windows via WSLC.

param(
    [string]$ServiceName = "jellyfin"
)

Write-Host "=======================================================" -ForegroundColor Cyan
Write-Host "[+] Starting installation for $ServiceName on Windows (wslc)..." -ForegroundColor Cyan
Write-Host "======================================================="

# 1. Pull container image
Write-Host "[+] Pulling container image: ghcr.io/linuxserver/jellyfin:latest" -ForegroundColor Yellow
try {
    wslc pull ghcr.io/linuxserver/jellyfin:latest
    Write-Host "[+] Image pulled successfully." -ForegroundColor Green
} catch {
    Write-Host "[!!] Failed to pull Jellyfin image via wslc. Check network/WSLC setup." -ForegroundColor Red
    exit 1
}

# 2. Setting up folder structure
$baseDir = "C:\Users\$env:USERNAME\srv\$ServiceName"
Write-Host "[+] Setting up folder structure at $baseDir" -ForegroundColor Yellow
New-Item -ItemType Directory -Path $baseDir -Force | Out-Null

# 3. Container Definition/Running
Write-Host "[+] Running container definition for $ServiceName..." -ForegroundColor Yellow

$volumes = "C:\Users\$env:USERNAME\srv\$ServiceName\config:/config,C:\Users\$env:USERNAME\srv\$ServiceName\media:/media"
$ports = "8096:8096" 

try {
    wslc run ghcr.io/linuxserver/jellyfin:latest -d --name $ServiceName --volume $volumes --publish $ports
    Write-Host "[+] Container started successfully for $ServiceName." -ForegroundColor Green
} catch {
    Write-Host "[!!] Failed to start container $ServiceName via wslc. Check wslc configuration." -ForegroundColor Red
    exit 1
}

# 4. Scheduling for Startup (Conceptual)
Write-Host "[+] WARNING: Task Scheduler registration is skipped. Manually register $ServiceName to start on boot." -ForegroundColor Red
Write-Host "[+] $ServiceName setup complete!" -ForegroundColor Green