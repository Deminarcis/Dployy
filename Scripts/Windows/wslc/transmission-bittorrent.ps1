# Pull the Transmission-Bittorrent container image
wslc pull transmission-bittorrent

# Define the container with volumes and environment variables
define-container.ps1 -containerName "transmission-bittorrent" -volume @(
    @{ "MountPoint" = "/config"; "HostPath" = "$env:USERPROFILE\srv\transmission-bittorrent\config" },
    @{ "MountPoint" = "/downloads"; "HostPath" = "$env:USERPROFILE\srv\transmission-bittorrent\downloads" }
)
    -envVars @{
        "PUID" = "1000"
        "PGID" = "1000"
        "TZ" = "Europe/London"
        "WEBUI_PORT" = "9091"
        "RPC_PORT" = "51413"
    }
