#!/usr/bin/env bash

# Install Audiobookshelf via Quadlet
echo -e "[+] Pulling container image: linuxserver/audiobookshelf:latest"
podman pull linuxserver/audiobookshelf:latest || { 
    echo -e "[!!] Failed to pull Audiobookshelf image. Check your network/name."
    exit 1
}

echo -e "[+] Setting up folder structure in ~/srv/audiobookshelf"
mkdir -p ~/srv/audiobookshelf/config

# 3. SELinux check (If applicable)
if [ -e "/usr/sbin/sestatus" ]; then
    echo -e "[!!] SELinux detected. Setting file label for the srv directory."
    sudo semanage fcontext -a -t container_file_t "/home/$USER/srv(/.*)?"
    sudo restorecon -RFv ~/srv
fi

# 4. Container config directory setup
mkdir -p ~/.config/containers/systemd

# 5. Setting permissions
echo -e "[+] Setting permissions for ~/srv/audiobookshelf"
chgrp -R audiobookshelf ~/srv/audiobookshelf/
chmod -R 2770 ~/srv/audiobookshelf/

# 6. Define container via quadlet
if [ -f "quadlets/audiobookshelf.container" ]; then
    echo -e "[+] Copying Quadlet configuration from quadlets/audiobookshelf.container to ~/.config/containers/systemd/"
    cp -vf quadlets/audiobookshelf.container "$HOME/.config/containers/systemd/"
else
    echo -e "[!!] Error: Quadlet file quadlets/audiobookshelf.container not found! Cannot proceed with service definition."
    exit 1
fi

# 7. Starting service
echo -e "[+] Defining and starting audiobookshelf service..."
systemctl --user daemon-reload
systemctl --user enable audiobookshelf.service
systemctl --user start audiobookshelf.service

echo -e "[+] Audiobookshelf setup complete! Check service status."