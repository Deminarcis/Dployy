# Pull the Vaultwarden container image
wslc pull vaultwarden

# Define the container with volumes and environment variables
define-container.ps1 -containerName "vaultwarden" -volume @(
    @{ "MountPoint" = "/config"; "HostPath" = "$env:USERPROFILE\srv\vaultwarden\config" },
    @{ "MountPoint" = "/data"; "HostPath" = "$env:USERPROFILE\srv\vaultwarden\data" }
)
    -envVars @{
        "PUID" = "1000"
        "PGID" = "1000"
        "TZ" = "Europe/London"
        "VAULTWARDEN_DB_PATH" = "$env:USERPROFILE\srv\vaultwarden\data"
    }
