# Pull the Home Assistant container image
wslc pull home-assistant

# Define the container with volumes and environment variables
define-container.ps1 -containerName "home-assistant" -volume @(
    @{ "MountPoint" = "/config"; "HostPath" = "$env:USERPROFILE\srv\home-assistant\config" },
    @{ "MountPoint" = "/www"; "HostPath" = "$env:USERPROFILE\srv\home-assistant\www" }
)
    -envVars @{
        "PUID" = "1000"
        "PGID" = "1000"
        "TZ" = "Europe/London"
        "HOME_ASSISTANT_DATA_DIR" = "$env:USERPROFILE\srv\home-assistant\config"
    }
