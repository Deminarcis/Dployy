# Pull the Seerr container image
wslc pull seerr

# Define the container with volumes and environment variables
define-container.ps1 -containerName "seerr" -volume @(
    @{ "MountPoint" = "/config"; "HostPath" = "$env:USERPROFILE\srv\seerr\config" },
    @{ "MountPoint" = "/data"; "HostPath" = "$env:USERPROFILE\srv\seerr\data" }
)
    -envVars @{
        "PUID" = "1000"
        "PGID" = "1000"
        "TZ" = "Europe/London"
        "SEERR_DB_PATH" = "$env:USERPROFILE\srv\seerr\data"
    }