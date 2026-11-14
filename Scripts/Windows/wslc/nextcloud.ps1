param([string]$ServiceName)

# --- Configuration Paths ---
$BASEDir = "C:\Users\$env:USERNAME\srv\$ServiceName"
$ConfigDir = "$BASEDir\config"
$CacheDir = "$BASEDir\cache"
$ConfigFile = Join-Path $ConfigDir "container_config.ps1"

# --- Setup Directories ---
New-Item -ItemType Directory -Force -Path $BaseDir
New-Item -ItemType Directory -Force -Path $ConfigDir
New-Item -ItemType Directory -Force -Path $CacheDir

# --- Define the Container Command ---\n# This script defines the exact command to run the container persistently.\n$CommandDefinition = \"wslc run -d --name $ServiceName $ImageName --env CONTAINER_CONFIG=`\"$ConfigDir`\" --env CONTAINER_CACHE=`\"$CacheDir`\" -it bash -c `\"echo 'Container service started successfully.'\"\"

# --- Write the executable configuration script ---\n# The Task Scheduler will execute this file. \n\"$CommandDefinition\" | Out-File $ConfigFile -Encoding ASCII

Write-Host "[SUCCESS] Configuration generated in $ConfigFile. This file should be used as the Scheduled Task action."
