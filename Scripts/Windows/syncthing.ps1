# Pull the Syncthing container image
wslc pull syncthing

# Define the container with volumes and environment variables
define-container.ps1 -containerName "syncthing" -volume @(
    @{ "MountPoint" = "/config"; "HostPath" = "$env:USERPROFILE\srv\syncthing\config" },
    @{ "MountPoint" = "/data"; "HostPath" = "$env:USERPROFILE\srv\syncthing\data" }
)
    -envVars @{
        "PUID" = "1000"
        "PGID" = "1000"
        "TZ" = "Europe/London"
        "SYNCTHING_DATA_PATH" = "$env:USERPROFILE\srv\syncthing\data"
    }
