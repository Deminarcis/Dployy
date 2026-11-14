#!/usr/bin/env bash

# Install Uptime Kuma via Quadlet
echo -e "[+] Pulling container image: louislam/uptime-kuma:latest"
podman pull louislam/uptime-kuma:latest || { 
    echo -e "[!!] Failed to pull Uptime Kuma image. Check your network/name."
    exit 1
}

echo -e "[+] Setting up folder structure in ~/srv/uptime-kuma"
mkdir -p ~/srv/uptime-kuma/data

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
echo -e "[+] Setting permissions for ~/srv/uptime-kuma"
chgrp -R uptime-kuma ~/srv/uptime-kuma/
chmod -R 2770 ~/srv/uptime-kuma/

# 6. Define container via quadlet
if [ -f "quadlets/uptime-kuma.container" ]; then
    echo -e "[+] Copying Quadlet configuration from quadlets/uptime-kuma.container to ~/.config/containers/systemd/"
    cp -vf quadlets/uptime-kuma.container "$HOME/.config/containers/systemd/"
else
    echo -e "[!!] Error: Quadlet file quadlets/uptime-kuma.container not found! Cannot proceed with service definition."
    exit 1
fi

# 7. Starting service
echo -e "[+] Defining and starting uptime-kuma service..."
systemctl --user daemon-reload
systemctl --user enable uptime-kuma.service
systemctl --user start uptime-kuma.service

echo -e "[+] Uptime Kuma setup complete! Check service status."