# Pull the Adguard Home container image
wslc pull adguard-home

# Define the container with volumes and environment variables
define-container.ps1 -containerName "adguard-home" -volume @(
    @{ "MountPoint" = "/data"; "HostPath" = "$env:USERPROFILE\srv\adguard-home\data" },
    @{ "MountPoint" = "/config"; "HostPath" = "$env:USERPROFILE\srv\adguard-home\config" }
)
    -envVars @{
        "ADMIN_USERNAME" = "admin"
        "ADMIN_PASSWORD" = "securepassword"
    }