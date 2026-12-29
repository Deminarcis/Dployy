# Pull the Gitea container image
wslc pull gitea

# Define the container with volumes and environment variables
define-container.ps1 -containerName "gitea" -volume @(
    @{ "MountPoint" = "/data"; "HostPath" = "$env:USERPROFILE\srv\gitea\data" },
    @{ "MountPoint" = "/config"; "HostPath" = "$env:USERPROFILE\srv\gitea\config" }
)
    -envVars @{
        "PUID" = "1000"
        "PGID" = "1000"
        "TZ" = "Europe/London"
        "GIT_DATA_DIR" = "$env:USERPROFILE\srv\gitea\data"
    }
