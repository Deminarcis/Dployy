# Pull the Uptime Kuma container image
wslc pull uptime-kuma

# Define the container with volumes and environment variables
define-container.ps1 -containerName "uptime-kuma" -volume @(
    @{ "MountPoint" = "/app"; "HostPath" = "$env:USERPROFILE\srv\uptime-kuma\app" },
    @{ "MountPoint" = "/data"; "HostPath" = "$env:USERPROFILE\srv\uptime-kuma\data" }
)
    -envVars @{
        "PUID" = "1000"
        "PGID" = "1000"
        "TZ" = "Europe/London"
        "KUMA_DATA_PATH" = "$env:USERPROFILE\srv\uptime-kuma\data"
    }
