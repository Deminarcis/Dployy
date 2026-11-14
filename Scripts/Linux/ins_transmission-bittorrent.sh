#!/usr/bin/env bash

# Service installer script for Transmission BitTorrent

SERVICE_NAME="transmission-bittorrent"
QUADLET_FILE="quadlets/${SERVICE_NAME}.container"
CONFIG_DIR="/home/$USER/srv/$SERVICE_NAME/config"
CACHE_DIR="/home/$USER/srv/$SERVICE_NAME/cache"

echo -e "[+] Pulling container image" 
podman pull transmission/transmission-bittorrent:latest || { echo -e "[!!] Failed to pull image. Check image name."; exit 1; }

echo -e "[+] Setting up folder structure" 
mkdir -p "$CONFIG_DIR"
mkdir -p "$CACHE_DIR"

if [ -e "/usr/sbin/sestatus" ]; then
    echo -e "[!!] SELinux detected. Setting file label."
    sudo semanage fcontext -a -t container_file_t '/home/$USER/srv(/.*)?' '/home/$USER/srv/transmission-bittorrent/Downloads(/.*)?'
    sudo restorecon -RFv /home/$USER/srv
fi

echo -e "[+] Defining container via quadlet" 
cp -vf quadlets/${SERVICE_NAME}.container "$HOME"/.config/containers/systemd/

echo -e "[+] Starting $SERVICE_NAME service" 
systemctl --user daemon-reload
systemctl --user start ${SERVICE_NAME}.service

echo -e "[+] Setup complete. Service should be running now."
