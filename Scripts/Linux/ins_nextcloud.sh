#!/usr/bin/env bash

# Install Nextcloud via Quadlet
echo -e "[+] Pulling container image: nextcloud:latest"
podman pull docker.io/nextcloud/all-in-one:latest || { 
    echo -e "[!!] Failed to pull Nextcloud image. Check your network/name."
    exit 1
}

echo -e "[+] Setting up folder structure in ~/srv/nextcloud"
mkdir -p ~/srv/nextcloud/config
mkdir -p ~/srv/nextcloud/data
mkdir -p ~/srv/nextcloud/custom_data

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
echo -e "[+] Setting permissions for ~/srv/nextcloud"
chgrp -R nextcloud ~/srv/nextcloud/
chmod -R 2770 ~/srv/nextcloud/

# 6. Define container via quadlet
if [ -f "quadlets/nextcloud.container" ]; then
    echo -e "[+] Copying Quadlet configuration from quadlets/nextcloud.container to ~/.config/containers/systemd/"
    # NOTE: This assumes the Quadlet file uses %h for paths correctly.
    cp -vf quadlets/nextcloud.container "$HOME/.config/containers/systemd/"
else
    echo -e "[!!] Error: Quadlet file quadlets/nextcloud.container not found! Cannot proceed with service definition."
    exit 1
fi

# 7. Starting service
echo -e "[+] Defining and starting nextcloud service..."
systemctl --user daemon-reload
systemctl --user enable nextcloud.service
systemctl --user start nextcloud.service

echo -e "[+] Nextcloud setup complete! Check service status."
