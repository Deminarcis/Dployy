# Pull the Prowlarr container image
wslc pull prowlarr

# Define the container with volumes and environment variables
define-container.ps1 -containerName "prowlarr" -volume @(
    @{ "MountPoint" = "/config"; "HostPath" = "$env:USERPROFILE\srv\prowlarr\config" },
    @{ "MountPoint" = "/data"; "HostPath" = "$env:USERPROFILE\srv\prowlarr\data" }
)
    -envVars @{
        "PUID" = "1000"
        "PGID" = "1000"
        "TZ" = "Europe/London"
        "PROWLARR_DB_PATH" = "$env:USERPROFILE\srv\prowlarr\data"
    }