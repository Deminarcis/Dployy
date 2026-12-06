# Pull the Radarr container image
wslc pull radarr

# Define the container with volumes and environment variables
define-container.ps1 -containerName "radarr" -volume @(
    @{ "MountPoint" = "/config"; "HostPath" = "$env:USERPROFILE\srv\radarr\config" },
    @{ "MountPoint" = "/data"; "HostPath" = "$env:USERPROFILE\srv\radarr\data" }
)
    -envVars @{
        "PUID" = "1000"
        "PGID" = "1000"
        "TZ" = "Europe/London"
        "DATA_PATH" = "$env:USERPROFILE\srv\radarr\data"
    }