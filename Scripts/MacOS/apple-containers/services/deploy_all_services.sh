#!/usr/bin/env zsh

# Dployy Service Deployment Orchestrator
# This script automates the deployment of the self-hosted application stack 
# using the Dployy Apple Container management tool.

# Configuration
DEPLOY_SCRIPT="/Users/jmaher/Dev/git/Dployy/Scripts/MacOS/apple-containers/manage_container.sh"

# Check if the deployment script exists
if [[ ! -f "$DEPLOY_SCRIPT" ]]; then
    echo "[!!] Deployment script not found at $DEPLOY_SCRIPT"
    exit 1
fi

chmod +x "$DEPLOY_SCRIPT"

# Function to deploy a service
# Usage: deploy <service_name> <image_name> [additional_args...]
deploy() {
    local name=$1
    local image=$2
    shift 2
    local args=$@

    echo "------------------------------------------------------------"
    echo "[+] Deploying: $name"
    echo "    Image: $image"
    echo "    Args:  $args"
    echo "------------------------------------------------------------"
    
    "$DEPLOY_SCRIPT" "$name" "$image" $args
}

# --- SERVICE DEFINITIONS ---
# IMPORTANT: Update the IMAGE_NAME and ADDITIONAL_ARGS for each service.
# For most services, the image name follows the pattern 'docker.io/library/<name>:latest' 
# or 'docker.io/<vendor>/<name>:latest'.

# 1. Nextcloud
deploy "nextcloud" "docker.io/nextcloud:latest" \
    "-p 8080:80" \
    "-v ~/nextcloud_data:/var/www/html/data"

# 2. Immich
deploy "immich" "docker.io/immich-app/immich-server:latest" \
    "-p 2283:2283"

# 3. Vaultwarden
deploy "vaultwarden" "docker.io/vaultwarden/server:latest" \
    "-p 8081:80" \
    "-v ~/vaultwarden_data:/data"

# 4. Home Assistant
deploy "home-assistant" "docker.io/homeassistant/home-assistant:latest" \
    "-p 8123:8123"

# 5. Uptime Kuma
deploy "uptime-kuma" "docker.io/louislam/uptime-kuma:latest" \
    "-p 3001:3001"

# 6. Paperless-ngx
deploy "paperless-ngx" "docker.io/paperlessngx/paperless-ngx:latest"

# 7. n8n
deploy "n8n" "docker.io/n8nio/n8n:latest" \
    "-p 5678:5678"

# 8. Pi-hole
deploy "pi-hole" "docker.io/pihole/pihole:latest" \
    "-p 53:53/udp" \
    "-p 53:53/tcp" \
    "-p 80:80"

# 9. AdGuard Home
deploy "adguard-home" "docker.io/adguard/adguardhome:latest" \
    "-p 3000:3000"

# 10. Plex
deploy "plex" "docker.io/plexinc/pms-docker:latest" \
    "-p 32400:32400"

# 11. Gitea
deploy "gitea" "docker.io/gitea/gitea:latest" \
    "-p 3000:3000"

# 12. Ollama
deploy "ollama" "docker.io/ollama/ollama:latest" \
    "-p 11434:11434"

# 13. Nginx Proxy Manager
deploy "nginx-proxy-manager" "docker.io/jc21/nginx-proxy-manager:latest" \
    "-p 80:80" \
    "-p 81:81" \
    "-p 443:443"

# 14. Tailscale
deploy "tailscale" "docker.io/tailscale/tailscale:latest"

# 15. Sonarr
deploy "sonarr" "docker.io/linuxserver/sonarr:latest" \
    "-p 8989:8989"

# 16. Radarr
deploy "radarr" "docker.io/linuxserver/radarr:latest" \
    "-p 7878:7878"

# 17. Prowlarr
deploy "prowlarr" "docker.io/linuxserver/prowlarr:latest" \
    "-p 9696:9696"

# 18. Audiobookshelf
deploy "audiobookshelf" "docker.io/advplyr/audiobookshelf:latest" \
    "-p 13378:80"

# 19. Transmission Bittorrent
deploy "transmission" "docker.io/linuxserver/transmission:latest" \
    "-p 9091:9091"

# 20. Qbittorrent
deploy "qbittorrent" "docker.io/linuxserver/qbittorrent:latest" \
    "-p 8080:8080"

echo "------------------------------------------------------------"
echo "[SUCCESS] All services have been processed!"
echo "------------------------------------------------------------"
