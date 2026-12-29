# Pull the Pihole container image
wslc pull pihole

# Define the container with volumes and environment variables
define-container.ps1 -containerName "pihole" -volume @(
    @{ "MountPoint" = "/etc/pihole"; "HostPath" = "$env:USERPROFILE\srv\pihole\etc" },
    @{ "MountPoint" = "/var/lib/pihole"; "HostPath" = "$env:USERPROFILE\srv\pihole\var" }
)
    -envVars @{
        "PUID" = "1000"
        "PGID" = "1000"
        "TZ" = "Europe/London"
        "PIHOLE_DOMAIN" = "pi.hole"
        "PIHOLE_ADMIN_PASSWORD" = "pihole"
    }