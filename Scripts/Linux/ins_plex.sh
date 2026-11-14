#!/usr/bin/env bash

# Install Plex via Quadlet
echo -e "[+] Pulling container image: ghcr.io/linuxserver/plex:latest"
podman pull ghcr.io/linuxserver/plex:latest || { 
    echo -e "[!!] Failed to pull Plex image. Check your network/name."
    exit 1
}

echo -e "[+] Setting up folder structure in ~/srv/plex"
mkdir -p ~/srv/plex/config
mkdir -p ~/srv/plex/data # For media files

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
echo -e "[+] Setting permissions for ~/srv/plex"
chgrp -R plex ~/srv/plex/
chmod -R 2770 ~/srv/plex/

# 6. Define container via quadlet
if [ -f "quadlets/plex.container" ]; then
    echo -e "[+] Copying Quadlet configuration from quadlets/plex.container to ~/.config/containers/systemd/"
    cp -vf quadlets/plex.container "$HOME/.config/containers/systemd/"
else
    echo -e "[!!] Error: Quadlet file quadlets/plex.container not found! Cannot proceed with service definition."
    exit 1
fi

# 7. Starting service
echo -e "[+] Defining and starting plex service..."
systemctl --user daemon-reload
systemctl --user enable plex.service
systemctl --user start plex.service

echo -e "[+] Plex setup complete! Check service status."