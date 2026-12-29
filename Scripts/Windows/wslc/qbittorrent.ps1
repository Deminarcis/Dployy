# Pull the qBittorrent container image
wslc pull qbittorrent

# Define the container with volumes and environment variables
define-container.ps1 -containerName "qbittorrent" -volume @(
    @{ "MountPoint" = "/config"; "HostPath" = "$env:USERPROFILE\srv\qbittorrent\config" },
    @{ "MountPoint" = "/data"; "HostPath" = "$env:USERPROFILE\srv\qbittorrent\data" }
)
    -envVars @{
        "PUID" = "1000"
        "PGID" = "1000"
        "TZ" = "Europe/London"
        "WEBUI_PORT" = "8080"
        "RPC_PORT" = "6800"
    }