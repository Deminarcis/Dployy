# Pull the Jellyfin container image
wslc pull jellyfin

# Define the container with volumes and environment variables
define-container.ps1 -containerName "jellyfin" -volume @(
    @{ "MountPoint" = "/var/lib/jellyfin"; "HostPath" = "$env:USERPROFILE\srv\jellyfin\data" },
    @{ "MountPoint" = "/config"; "HostPath" = "$env:USERPROFILE\srv\jellyfin\config" }
)
    -envVars @{
        "PUID" = "1000"
        "PGID" = "1000"
        "TZ" = "Europe/London"
        "JELLYFIN_DB_PATH" = "$env:USERPROFILE\srv\jellyfin\data"
    }
