#!/usr/bin/env bash

# Install Nginx Proxy Manager via Quadlet
echo -e "[+] Pulling container image: jhomberg/nginx-proxy-manager:latest"
podman pull jhomberg/nginx-proxy-manager:latest || { 
    echo -e "[!!] Failed to pull Nginx Proxy Manager image. Check your network/name."
    exit 1
}

echo -e "[+] Setting up folder structure in ~/srv/nginx-proxy-manager"
mkdir -p ~/srv/nginx-proxy-manager/data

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
echo -e "[+] Setting permissions for ~/srv/nginx-proxy-manager"
chgrp -R nginx-proxy-manager ~/srv/nginx-proxy-manager/
chmod -R 2770 ~/srv/nginx-proxy-manager/

# 6. Define container via quadlet
if [ -f "quadlets/nginx-proxy-manager.container" ]; then
    echo -e "[+] Copying Quadlet configuration from quadlets/nginx-proxy-manager.container to ~/.config/containers/systemd/"
    cp -vf quadlets/nginx-proxy-manager.container "$HOME/.config/containers/systemd/"
else
    echo -e "[!!] Error: Quadlet file quadlets/nginx-proxy-manager.container not found! Cannot proceed with service definition."
    exit 1
fi

# 7. Starting service
echo -e "[+] Defining and starting nginx-proxy-manager service..."
systemctl --user daemon-reload
systemctl --user enable nginx-proxy-manager.service
systemctl --user start nginx-proxy-manager.service

echo -e "[+] Nginx Proxy Manager setup complete! Check service status."