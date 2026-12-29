# Pull the Immich container image
wslc pull immich

# Define the container with volumes and environment variables
define-container.ps1 -containerName "immich" -volume @(
    @{ "MountPoint" = "/data"; "HostPath" = "$env:USERPROFILE\srv\immich\data" },
    @{ "MountPoint" = "/config"; "HostPath" = "$env:USERPROFILE\srv\immich\config" }
)
    -envVars @{
        "PUID" = "1000"
        "PGID" = "1000"
        "TZ" = "Europe/London"
        "IMMICH_DB_PASSWORD" = "immich"
    }
