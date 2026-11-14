#!/usr/bin/env bash

# Install Prowlarr via Quadlet
echo -e "[+] Pulling container image: linuxserver/prowlarr:latest"
podman pull linuxserver/prowlarr:latest || { 
    echo -e "[!!] Failed to pull Prowlarr image. Check your network/name."
    exit 1
}

echo -e "[+] Setting up folder structure in ~/srv/prowlarr"
mkdir -p ~/srv/prowlarr/config

# 3. SELinux check (If applicable)
if [ -e "/usr/sbin/sestatus" ]; then
    echo -e "[!!] SELinux detected. Setting file label for the srv directory."
    sudo semanage fcontext -a -t container_file_t "/home/$USER/srv(/.*)?"
    sudo restorecon -RFv ~/srv
fi

# 4. Container config directory setup
mkdir -p ~/.config/containers/systemd

# 5. Setting permissions
echo -e "[+] Setting permissions for ~/srv/prowlarr"
chgrp -R prowlarr ~/srv/prowlarr/
chmod -R 2770 ~/srv/prowlarr/

# 6. Define container via quadlet
if [ -f "quadlets/prowlarr.container" ]; then
    echo -e "[+] Copying Quadlet configuration from quadlets/prowlarr.container to ~/.config/containers/systemd/"
    cp -vf quadlets/prowlarr.container "$HOME/.config/containers/systemd/"
else
    echo -e "[!!] Error: Quadlet file quadlets/prowlarr.container not found! Cannot proceed with service definition."
    exit 1
fi

# 7. Starting service
echo -e "[+] Defining and starting prowlarr service..."
systemctl --user daemon-reload
systemctl --user enable prowlarr.service
systemctl --user start prowlarr.service

echo -e "[+] Prowlarr setup complete! Check service status."