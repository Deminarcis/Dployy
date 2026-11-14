# --- Script Configuration ---
# >>> CHANGE THIS VARIABLE TO THE DESIRED SERVICE NAME <<<
$ServiceName = "immich"

# --- Configuration Paths ---
$BASEDir = "C:\Users\$env:USERNAME\srv\$ServiceName"
$ConfigDir = "$BASEDir\config"
$CacheDir = "$BASEDir\cache"
$ConfigFile = Join-Path $ConfigDir "container_config.ps1"

# --- Helper Functions ---
function Write-Log { 
    param([string]$Message, [string]$Type = "INFO") 
    Write-Host "[[$Type]] $Message" -ForegroundColor switch { 
        "INFO" { Green } 
        "WARN" { Yellow } 
        "ERROR" { Red } 
        default { White } 
    }
}

# --- Main Installation Logic ---
Write-Log "Starting installation for $ServiceName..."

# 1. Setting up folder structure
Write-Log "Setting up folder structure at $BASEDir"
New-Item -ItemType Directory -Force -Path $BaseDir
New-Item -ItemType Directory -Force -Path $ConfigDir
New-Item -ItemType Directory -Force -Path $CacheDir

# 2. Pull container image via wslc
Write-Log "Pulling container image: $ServiceName/all-in-one:latest"
try { 
    wslc pull "$ServiceName/all-in-one:latest" 
    Write-Log "Image pull successful."
} catch { 
    Write-Log "Failed to pull image $ServiceName/all-in-one:latest. Check your wslc configuration.", "ERROR"
    exit 1 
}

# 3. Define the Container Command (PERSISTENT)
Write-Log "Creating container start script: $ConfigFile"
# Command updated to remove --rm for persistence.
$ImageName = "$ServiceName/all-in-one:latest"
$CommandDefinition = "wslc run -d --name $ServiceName $ImageName --env CONTAINER_CONFIG=`\"$ConfigDir`\" --env CONTAINER_CACHE=`\"$CacheDir`\" -it bash -c `\"echo 'Container service started successfully.'\""
$CommandDefinition | Out-File $ConfigFile -Encoding ASCII

# 4. Registering as a Scheduled Task for automatic startup
Write-Log "Registering service $TaskName with Windows Task Scheduler..."
try { 
    $Action = New-ScheduledTaskAction -Execute "PowerShell.exe" -Argument "-File $ConfigFile"
    $Trigger = New-ScheduledTaskTrigger -AtLogon
    
    Register-ScheduledTask -TaskName $TaskName -Action $Action -Trigger $Trigger -User $env:USERNAME -RunLevel Highest -Description "Runs $ServiceName container service via wslc."
    Write-Log "Service $TaskName registered successfully! It will start on user logon.", "INFO"
} catch { 
    Write-Log "Failed to register Scheduled Task. Run as Administrator.", "ERROR"
}

# 5. Immediate start (The Quadlet equivalent)
Write-Log "Starting service immediately for testing..."
& $ConfigFile

Write-Log "$ServiceName setup complete!"
Write-Host "======================================================="
Write-Host "NOTE: For $ServiceName, check service status using: Get-ScheduledTask -TaskName $TaskName"
