#!/usr/bin/env bash

# Install Jellyfin via Quadlet
echo -e "[+] Pulling container image: ghcr.io/linuxserver/jellyfin:latest"
podman pull ghcr.io/linuxserver/jellyfin:latest || { 
    echo -e "[!!] Failed to pull Jellyfin image. Check your network/name."
    exit 1
}

echo -e "[+] Setting up folder structure in ~/srv/jellyfin"
mkdir -p ~/srv/jellyfin/config
mkdir -p ~/srv/jellyfin/media

# 3. SELinux check (If applicable)
if [ -e "/usr/sbin/sestatus" ]; then
    echo -e "[!!] SELinux detected. Setting file label for the srv directory."
    sudo semanage fcontext -a -t container_file_t "/home/$USER/srv(/.*)?"
    sudo restorecon -RFv ~/srv
fi
# fi

# 4. Container config directory setup
mkdir -p ~/.config/containers/systemd

# 5. Setting permissions
echo -e "[+] Setting permissions for ~/srv/jellyfin"
chgrp -R jellyfin ~/srv/jellyfin/
chmod -R 2770 ~/srv/jellyfin/

# 6. Define container via quadlet
if [ -f "quadlets/jellyfin.container" ]; then
    echo -e "[+] Copying Quadlet configuration from quadlets/jellyfin.container to ~/.config/containers/systemd/"
    cp -vf quadlets/jellyfin.container "$HOME/.config/containers/systemd/"
else
    echo -e "[!!] Error: Quadlet file quadlets/jellyfin.container not found! Cannot proceed with service definition."
    exit 1
fi

# 7. Starting service
echo -e "[+] Defining and starting jellyfin service..."
systemctl --user daemon-reload
systemctl --user enable jellyfin.service
systemctl --user start jellyfin.service

echo -e "[+] Jellyfin setup complete! Check service status."