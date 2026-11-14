#!/usr/bin/env bash

# Install Tailscale via Quadlet
echo -e "[+] Pulling container image: linuxserver/tailscale:latest"
podman pull linuxserver/tailscale:latest || { 
    echo -e "[!!] Failed to pull Tailscale image. Check your network/name."
    exit 1
}

echo -e "[+] Setting up folder structure in ~/srv/tailscale"
mkdir -p ~/srv/tailscale/config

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
echo -e "[+] Setting permissions for ~/srv/tailscale"
chgrp -R tailscale ~/srv/tailscale/
chmod -R 2770 ~/srv/tailscale/

# 6. Define container via quadlet
if [ -f "quadlets/tailscale.container" ]; then
    echo -e "[+] Copying Quadlet configuration from quadlets/tailscale.container to ~/.config/containers/systemd/"
    cp -vf quadlets/tailscale.container "$HOME/.config/containers/systemd/"
else
    echo -e "[!!] Error: Quadlet file quadlets/tailscale.container not found! Cannot proceed with service definition."
    exit 1
fi

# 7. Starting service
echo -e "[+] Defining and starting tailscale service..."
systemctl --user daemon-reload
systemctl --user enable tailscale.service
systemctl --user start tailscale.service

echo -e "[+] Tailscale setup complete! Check service status."