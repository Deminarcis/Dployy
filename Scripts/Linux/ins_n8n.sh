#!/usr/bin/env bash

# Install N8N via Quadlet
echo -e "[+] Pulling container image: n8nio/n8n:latest"
podman pull n8nio/n8n:latest || { 
    echo -e "[!!] Failed to pull N8N image. Check your network/name."
    exit 1
}

echo -e "[+] Setting up folder structure in ~/srv/n8n"
mkdir -p ~/srv/n8n/home/node/.n8n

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
echo -e "[+] Setting permissions for ~/srv/n8n"
chgrp -R n8n ~/srv/n8n/
chmod -R 2770 ~/srv/n8n/

# 6. Define container via quadlet
if [ -f "quadlets/n8n.container" ]; then
    echo -e "[+] Copying Quadlet configuration from quadlets/n8n.container to ~/.config/containers/systemd/"
    cp -vf quadlets/n8n.container "$HOME/.config/containers/systemd/"
else
    echo -e "[!!] Error: Quadlet file quadlets/n8n.container not found! Cannot proceed with service definition."
    exit 1
fi

# 7. Starting service
echo -e "[+] Defining and starting n8n service..."
systemctl --user daemon-reload
systemctl --user enable n8n.service
systemctl --user start n8n.service

echo -e "[+] N8N setup complete! Check service status."