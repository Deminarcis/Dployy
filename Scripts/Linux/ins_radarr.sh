#!/usr/bin/env bash

# Install Radarr via Quadlet
echo -e "[+] Pulling container image: linuxserver/radarr:latest"
podman pull linuxserver/radarr:latest || { 
    echo -e "[!!] Failed to pull Radarr image. Check your network/name."
    exit 1
}

echo -e "[+] Setting up folder structure in ~/srv/radarr"
mkdir -p ~/srv/radarr/config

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
echo -e "[+] Setting permissions for ~/srv/radarr"
chgrp -R radarr ~/srv/radarr/
chmod -R 2770 ~/srv/radarr/

# 6. Define container via quadlet
if [ -f "quadlets/radarr.container" ]; then
    echo -e "[+] Copying Quadlet configuration from quadlets/radarr.container to ~/.config/containers/systemd/"
    cp -vf quadlets/radarr.container "$HOME/.config/containers/systemd/"
else
    echo -e "[!!] Error: Quadlet file quadlets/radarr.container not found! Cannot proceed with service definition."
    exit 1
fi

# 7. Starting service
echo -e "[+] Defining and starting radarr service..."
systemctl --user daemon-reload
systemctl --user enable radarr.service
systemctl --user start radarr.service

echo -e "[+] Radarr setup complete! Check service status."