# Pull the N8n container image
wslc pull n8n

# Define the container with volumes and environment variables
define-container.ps1 -containerName "n8n" -volume @(
    @{ "MountPoint" = "/data"; "HostPath" = "$env:USERPROFILE\srv\n8n\data" },
    @{ "MountPoint" = "/config"; "HostPath" = "$env:USERPROFILE\srv\n8n\config" }
)
    -envVars @{
        "PUID" = "1000"
        "PGID" = "1000"
        "TZ" = "Europe/London"
        "N8N_DATA_DIR" = "$env:USERPROFILE\srv\n8n\data"
    }