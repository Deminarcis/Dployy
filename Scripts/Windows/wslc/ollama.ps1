# Pull the Ollama container image
wslc pull ollama

# Define the container with volumes and environment variables
define-container.ps1 -containerName "ollama" -volume @(
    @{ "MountPoint" = "/models"; "HostPath" = "$env:USERPROFILE\srv\ollama\models" },
    @{ "MountPoint" = "/config"; "HostPath" = "$env:USERPROFILE\srv\ollama\config" }
)
    -envVars @{
        "PUID" = "1000"
        "PGID" = "1000"
        "TZ" = "Europe/London"
        "OLLAMA_MODEL_DIR" = "$env:USERPROFILE\srv\ollama\models"
    }