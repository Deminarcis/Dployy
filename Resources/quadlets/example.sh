#!/usr/bin/env bash

# Service installer script for [SERVICE_NAME]
SERVICE_NAME="[SERVICE_NAME]"
QUADLET_FILE="quadlets/${SERVICE_NAME}.container"
CONFIG_DIR="/home/$USER/srv/$SERVICE_NAME/config"
CACHE_DIR="/home/$USER/srv/$SERVICE_NAME/cache"
DOWNLOADS_DIR="/home/$USER/srv/$SERVICE_NAME/Downloads"

echo -e "[+] Pulling container image" 
podman pull [SERVICE_NAME]/latest || { echo -e "[!!] Failed to pull image. Check image name."; exit 1; }

echo -e "[+] Setting up folder structure" 
mkdir -p "$CONFIG_DIR"
mkdir -p "$CACHE_DIR"
mkdir -p "$DOWNLOADS_DIR"

if [ -e "/usr/sbin/sestatus" ]; then
    echo -e "[!!] SELinux detected. Setting file label."
    # SELinux context applied to service directory AND Downloads directory
    sudo semanage fcontext -a -t container_file_t '/home/$USER/srv(/.*)?' '/home/$USER/srv/Downloads(/.*)?'
    sudo restorecon -RFv /home/$USER/srv
fi

echo -e "[+] Defining container via quadlet" 
cp -vf quadlets/${SERVICE_NAME}.container "$HOME"/.config/containers/systemd/"

echo -e "[+] Starting $SERVICE_NAME service" 
systemctl --user daemon-reload
systemctl --user start ${SERVICE_NAME}.service

echo -e "[+] Setup complete. Service should be running now."
