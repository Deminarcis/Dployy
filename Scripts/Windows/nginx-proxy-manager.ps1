# Pull the NGINX Proxy Manager container image
wslc pull nginx-proxy-manager

# Define the container with volumes and environment variables
define-container.ps1 -containerName "nginx-proxy-manager" -volume @(
    @{ "MountPoint" = "/data"; "HostPath" = "$env:USERPROFILE\srv\nginx-proxy-manager\data" },
    @{ "MountPoint" = "/config"; "HostPath" = "$env:USERPROFILE\srv\nginx-proxy-manager\config" }
)
    -envVars @{
        "PUID" = "1000"
        "PGID" = "1000"
        "TZ" = "Europe/London"
        "NGINX_PROXY_MANAGER_DATA_DIR" = "$env:USERPROFILE\srv\nginx-proxy-manager\data"
    }
