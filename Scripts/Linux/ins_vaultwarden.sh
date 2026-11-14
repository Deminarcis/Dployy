#!/usr/bin/env bash

# Install Vaultwarden via Quadlet
echo -e "[+] Pulling container image: vaultwarden/server:latest"
podman pull vaultwarden/server:latest || { 
    echo -e "[!!] Failed to pull Vaultwarden image. Check your network/name."
    exit 1
}

echo -e "[+] Setting up folder structure in ~/srv/vaultwarden"
mkdir -p ~/srv/vaultwarden/data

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
echo -e "[+] Setting permissions for ~/srv/vaultwarden"
chgrp -R vaultwarden ~/srv/vaultwarden/
chmod -R 2770 ~/srv/vaultwarden/

# 6. Define container via quadlet
if [ -f "quadlets/vaultwarden.container" ]; then
    echo -e "[+] Copying Quadlet configuration from quadlets/vaultwarden.container to ~/.config/containers/systemd/"
    cp -vf quadlets/vaultwarden.container "$HOME/.config/containers/systemd/"
else
    echo -e "[!!] Error: Quadlet file quadlets/vaultwarden.container not found! Cannot proceed with service definition."
    exit 1
fi

# 7. Starting service
echo -e "[+] Defining and starting vaultwarden service..."
systemctl --user daemon-reload
systemctl --user enable vaultwarden.service
systemctl --user start vaultwarden.service

echo -e "[+] Vaultwarden setup complete! Check service status."