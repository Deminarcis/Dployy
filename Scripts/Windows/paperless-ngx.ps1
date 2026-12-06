# Pull the Paperless NGINX container image
wslc pull paperless-ngx

# Define the container with volumes and environment variables
define-container.ps1 -containerName "paperless-ngx" -volume @(
    @{ "MountPoint" = "/data"; "HostPath" = "$env:USERPROFILE\srv\paperless-ngx\data" },
    @{ "MountPoint" = "/config"; "HostPath" = "$env:USERPROFILE\srv\paperless-ngx\config" }
)
    -envVars @{
        "PUID" = "1000"
        "PGID" = "1000"
        "TZ" = "Europe/London"
        "PAPERLESS_DB_PATH" = "$env:USERPROFILE\srv\paperless-ngx\data"
    }