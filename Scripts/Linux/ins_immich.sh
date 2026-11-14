#!/usr/bin/env bash

# Install Immich via Quadlet
echo -e "[+] Pulling container image: ghcr.io/immich-app/immich:latest"
podman pull ghcr.io/immich-app/immich:latest || { 
    echo -e "[!!] Failed to pull Immich image. Check your network/name."
    exit 1
}

echo -e "[+] Setting up folder structure in ~/srv/immich"
mkdir -p ~/srv/immich/upload
mkdir -p ~/srv/immich/database
mkdir -p ~/srv/immich/config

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
echo -e "[+] Setting permissions for ~/srv/immich"
chgrp -R immich ~/srv/immich/
chmod -R 2770 ~/srv/immich/

# 6. Define container via quadlet
if [ -f "quadlets/immich.container" ]; then
    echo -e "[+] Copying Quadlet configuration from quadlets/immich.container to ~/.config/containers/systemd/"
    cp -vf quadlets/immich.container "$HOME/.config/containers/systemd/"
else
    echo -e "[!!] Error: Quadlet file quadlets/immich.container not found! Cannot proceed with service definition."
    exit 1
fi

# 7. Starting service
echo -e "[+] Defining and starting immich service..."
systemctl --user daemon-reload
systemctl --user enable immich.service
systemctl --user start immich.service

echo -e "[+] Immich setup complete! Check service status."