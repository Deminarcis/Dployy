# Pull the Netbird container image
wslc pull netbird

# Define the container with volumes and environment variables
define-container.ps1 -containerName "netbird" -volume @(
    @{ "MountPoint" = "/data"; "HostPath" = "$env:USERPROFILE\srv\netbird\data" },
    @{ "MountPoint" = "/config"; "HostPath" = "$env:USERPROFILE\srv\netbird\config" }
)
    -envVars @{
        "PUID" = "1000"
        "PGID" = "1000"
        "TZ" = "Europe/London"
        "NETBIRD_DATA_DIR" = "$env:USERPROFILE\srv\netbird\data"
    }
