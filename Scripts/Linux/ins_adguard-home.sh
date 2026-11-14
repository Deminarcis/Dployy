#!/usr/bin/env bash

# Install AdGuard Home via Quadlet
echo -e "[+] Pulling container image: adguard/adguardhome:latest"
podman pull adguard/adguardhome:latest || { 
    echo -e "[!!] Failed to pull AdGuard Home image. Check your network/name."
    exit 1
}

echo -e "[+] Setting up folder structure in ~/srv/adguard"
mkdir -p ~/srv/adguard/opt/adguard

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
echo -e "[+] Setting permissions for ~/srv/adguard"
chgrp -R adguard ~/srv/adguard/
chmod -R 2770 ~/srv/adguard/

# 6. Define container via quadlet
if [ -f "quadlets/adguard-home.container" ]; then
    echo -e "[+] Copying Quadlet configuration from quadlets/adguard-home.container to ~/.config/containers/systemd/"
    cp -vf quadlets/adguard-home.container "$HOME/.config/containers/systemd/"
else
    echo -e "[!!] Error: Quadlet file quadlets/adguard-home.container not found! Cannot proceed with service definition."
    exit 1
fi

# 7. Starting service
echo -e "[+] Defining and starting adguard-home service..."
systemctl --user daemon-reload
systemctl --user enable adguard-home.service
systemctl --user start adguard-home.service

echo -e "[+] AdGuard Home setup complete! Check service status."