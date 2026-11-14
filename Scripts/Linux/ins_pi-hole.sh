#!/usr/bin/env bash

# Install Pi-hole via Quadlet
echo -e "[+] Pulling container image: pihole/pihole:latest"
podman pull pihole/pihole:latest || { 
    echo -e "[!!] Failed to pull Pi-hole image. Check your network/name."
    exit 1
}

echo -e "[+] Setting up folder structure in ~/srv/pi-hole"
mkdir -p ~/srv/pi-hole/etc/pihole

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
echo -e "[+] Setting permissions for ~/srv/pi-hole"
chgrp -R pihole ~/srv/pi-hole/
chmod -R 2770 ~/srv/pi-hole/

# 6. Define container via quadlet
if [ -f "quadlets/pi-hole.container" ]; then
    echo -e "[+] Copying Quadlet configuration from quadlets/pi-hole.container to ~/.config/containers/systemd/"
    cp -vf quadlets/pi-hole.container "$HOME/.config/containers/systemd/"
else
    echo -e "[!!] Error: Quadlet file quadlets/pi-hole.container not found! Cannot proceed with service definition."
    exit 1
fi

# 7. Starting service
echo -e "[+] Defining and starting pi-hole service..."
systemctl --user daemon-reload
systemctl --user enable pi-hole.service
systemctl --user start pi-hole.service

echo -e "[+] Pi-hole setup complete! Check service status."