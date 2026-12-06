# Pull the OpenCloud container image
wslc pull opencloud

# Define the container with volumes and environment variables
define-container.ps1 -containerName "opencloud" -volume @(
    @{ "MountPoint" = "/data"; "HostPath" = "$env:USERPROFILE\srv\opencloud\data" },
    @{ "MountPoint" = "/config"; "HostPath" = "$env:USERPROFILE\srv\opencloud\config" }
)
    -envVars @{
        "PUID" = "1000"
        "PGID" = "1000"
        "TZ" = "Europe/London"
        "OPENCLD_DATA_DIR" = "$env:USERPROFILE\srv\opencloud\data"
    }
