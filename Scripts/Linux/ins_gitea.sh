#!/usr/bin/env bash

# Install Gitea via Quadlet
echo -e "[+] Pulling container image: gitea/gitea:latest"
podman pull gitea/gitea:latest || { 
    echo -e "[!!] Failed to pull Gitea image. Check your network/name."
    exit 1
}

echo -e "[+] Setting up folder structure in ~/srv/gitea"
mkdir -p ~/srv/gitea/data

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
echo -e "[+] Setting permissions for ~/srv/gitea"
chgrp -R gitea ~/srv/gitea/
chmod -R 2770 ~/srv/gitea/

# 6. Define container via quadlet
if [ -f "quadlets/gitea.container" ]; then
    echo -e "[+] Copying Quadlet configuration from quadlets/gitea.container to ~/.config/containers/systemd/"
    cp -vf quadlets/gitea.container "$HOME/.config/containers/systemd/"
else
    echo -e "[!!] Error: Quadlet file quadlets/gitea.container not found! Cannot proceed with service definition."
    exit 1
fi

# 7. Starting service
echo -e "[+] Defining and starting gitea service..."
systemctl --user daemon-reload
systemctl --user enable gitea.service
systemctl --user start gitea.service

echo -e "[+] Gitea setup complete! Check service status."