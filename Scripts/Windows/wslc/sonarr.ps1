# Pull the Sonarr container image
wslc pull sonarr

# Define the container with volumes and environment variables
define-container.ps1 -containerName "sonarr" -volume @(
    @{ "MountPoint" = "/config"; "HostPath" = "$env:USERPROFILE\srv\sonarr\config" },
    @{ "MountPoint" = "/data"; "HostPath" = "$env:USERPROFILE\srv\sonarr\data" }
)
    -envVars @{
        "PUID" = "1000"
        "PGID" = "1000"
        "TZ" = "Europe/London"
        "DATA_PATH" = "$env:USERPROFILE\srv\sonarr\data"
    }