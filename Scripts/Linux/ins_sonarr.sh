#!/usr/bin/env bash

# Install Sonarr via Quadlet
echo -e "[+] Pulling container image: linuxserver/sonarr:latest"
podman pull linuxserver/sonarr:latest || { 
    echo -e "[!!] Failed to pull Sonarr image. Check your network/name."
    exit 1
}

echo -e "[+] Setting up folder structure in ~/srv/sonarr"
mkdir -p ~/srv/sonarr/config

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
echo -e "[+] Setting permissions for ~/srv/sonarr"
chgrp -R sonarr ~/srv/sonarr/
chmod -R 2770 ~/srv/sonarr/

# 6. Define container via quadlet
if [ -f "quadlets/sonarr.container" ]; then
    echo -e "[+] Copying Quadlet configuration from quadlets/sonarr.container to ~/.config/containers/systemd/"
    cp -vf quadlets/sonarr.container "$HOME/.config/containers/systemd/"
else
    echo -e "[!!] Error: Quadlet file quadlets/sonarr.container not found! Cannot proceed with service definition."
    exit 1
fi

# 7. Starting service
echo -e "[+] Defining and starting sonarr service..."
systemctl --user daemon-reload
systemctl --user enable sonarr.service
systemctl --user start sonarr.service

echo -e "[+] Sonarr setup complete! Check service status."