# Pull the Tailscale container image
wslc pull tailscale

# Define the container with volumes and environment variables
define-container.ps1 -containerName "tailscale" -volume @(
    @{ "MountPoint" = "/config"; "HostPath" = "$env:USERPROFILE\srv\tailscale\config" }
)
    -envVars @{
        "PUID" = "1000"
        "PGID" = "1000"
        "TZ" = "Europe/London"
        "TUNNEL_NAME" = "user-tunnel"
        "TUNNEL_DOMAIN" = "tailscale.example.com"
    }
