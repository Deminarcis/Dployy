#!/usr/bin/env bash

# Install Home Assistant via Quadlet
echo -e "[+] Pulling container image: ghcr.io/home-assistant/home-assistant:stable"
podman pull ghcr.io/home-assistant/home-assistant:stable || { 
    echo -e "[!!] Failed to pull Home Assistant image. Check your network/name."
    exit 1
}

echo -e "[+] Setting up folder structure in ~/srv/home-assistant"
mkdir -p ~/srv/home-assistant/config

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
echo -e "[+] Setting permissions for ~/srv/home-assistant"
chgrp -R homeassistant ~/srv/home-assistant/
chmod -R 2770 ~/srv/home-assistant/

# 6. Define container via quadlet
if [ -f "quadlets/home-assistant.container" ]; then
    echo -e "[+] Copying Quadlet configuration from quadlets/home-assistant.container to ~/.config/containers/systemd/"
    cp -vf quadlets/home-assistant.container "$HOME/.config/containers/systemd/"
else
    echo -e "[!!] Error: Quadlet file quadlets/home-assistant.container not found! Cannot proceed with service definition."
    exit 1
fi

# 7. Starting service
echo -e "[+] Defining and starting home-assistant service..."
systemctl --user daemon-reload
systemctl --user enable home-assistant.service
systemctl --user start home-assistant.service

echo -e "[+] Home Assistant setup complete! Check service status."