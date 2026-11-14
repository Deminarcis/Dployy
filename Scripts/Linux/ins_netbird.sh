#!/usr/bin/env bash

# Install Netbird via Quadlet
echo -e "[+] Pulling container image: netbird/netbird:latest"
podman pull netbird/netbird:latest || { 
    echo -e "[!!] Failed to pull Netbird image. Check your network/name."
    exit 1
}

echo -e "[+] Setting up folder structure in ~/srv/netbird"
mkdir -p ~/srv/netbird/config

# 3. SELinux check (If applicable)
if [ -e "/usr/sbin/sestatus" ]; then
    echo -e "[!!] SELinux detected. Setting file label for the srv directory."
    sudo semanage fcontext -a -t container_file_t "/home/$USER/srv(/.*)?"
    sudo restorecon -RFv ~/srv
fi

# 4. Container config directory setup
mkdir -p ~/.config/containers/systemd

# 5. Setting permissions
echo -e "[+] Setting permissions for ~/srv/netbird"
chgrp -R netbird ~/srv/netbird/
chmod -R 2770 ~/srv/netbird/

# 6. Define container via quadlet
if [ -f "quadlets/netbird.container" ]; then
    echo -e "[+] Copying Quadlet configuration from quadlets/netbird.container to ~/.config/containers/systemd/"
    cp -vf quadlets/netbird.container "$HOME/.config/containers/systemd/"
else
    echo -e "[!!] Error: Quadlet file quadlets/netbird.container not found! Cannot proceed with service definition."
    exit 1
fi

# 7. Starting service
echo -e "[+] Defining and starting netbird service..."
systemctl --user daemon-reload
systemctl --user enable netbird.service
systemctl --user start netbird.service

echo -e "[+] Netbird setup complete! Check service status."