#!/usr/bin/env bash

# Install Syncthing via Quadlet
echo -e "[+] Pulling container image: linuxserver/syncthing:latest"
podman pull linuxserver/syncthing:latest || { 
    echo -e "[!!] Failed to pull Syncthing image. Check your network/name."
    exit 1
}

echo -e "[+] Setting up folder structure in ~/srv/syncthing"
mkdir -p ~/srv/syncthing/var/lib/syncthing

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
echo -e "[+] Setting permissions for ~/srv/syncthing"
chgrp -R syncthing ~/srv/syncthing/
chmod -R 2770 ~/srv/syncthing/

# 6. Define container via quadlet
if [ -f "quadlets/syncthing.container" ]; then
    echo -e "[+] Copying Quadlet configuration from quadlets/syncthing.container to ~/.config/containers/systemd/"
    cp -vf quadlets/syncthing.container "$HOME/.config/containers/systemd/"
else
    echo -e "[!!] Error: Quadlet file quadlets/syncthing.container not found! Cannot proceed with service definition."
    exit 1
fi

# 7. Starting service
echo -e "[+] Defining and starting syncthing service..."
systemctl --user daemon-reload
systemctl --user enable syncthing.service
systemctl --user start syncthing.service

echo -e "[+] Syncthing setup complete! Check service status."