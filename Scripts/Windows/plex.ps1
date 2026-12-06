# Pull the Plex container image
wslc pull plex

# Define the container with volumes and environment variables
define-container.ps1 -containerName "plex" -volume @(
    @{ "MountPoint" = "/config"; "HostPath" = "$env:USERPROFILE\srv\plex\config" },
    @{ "MountPoint" = "/video"; "HostPath" = "$env:USERPROFILE\srv\plex\video" }
)
    -envVars @{
        "PUID" = "1000"
        "PGID" = "1000"
        "TZ" = "Europe/London"
        "PLEX_MEDIA_DIR" = "$env:USERPROFILE\srv\plex\video"
    }