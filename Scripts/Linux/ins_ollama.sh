#!/usr/bin/env bash

# Install Ollama via Quadlet
echo -e "[+] Pulling container image: ollama/ollama:latest"
podman pull ollama/ollama:latest || { 
    echo -e "[!!] Failed to pull Ollama image. Check your network/name."
    exit 1
}

echo -e "[+] Setting up folder structure in ~/srv/ollama"
mkdir -p ~/srv/ollama/root/.ollama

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
echo -e "[+] Setting permissions for ~/srv/ollama"
chgrp -R ollama ~/srv/ollama/
chmod -R 2770 ~/srv/ollama/

# 6. Define container via quadlet
if [ -f "quadlets/ollama.container" ]; then
    echo -e "[+] Copying Quadlet configuration from quadlets/ollama.container to ~/.config/containers/systemd/"
    cp -vf quadlets/ollama.container "$HOME/.config/containers/systemd/"
else
    echo -e "[!!] Error: Quadlet file quadlets/ollama.container not found! Cannot proceed with service definition."
    exit 1
fi

# 7. Starting service
echo -e "[+] Defining and starting ollama service..."
systemctl --user daemon-reload
systemctl --user enable ollama.service
systemctl --user start ollama.service

echo -e "[+] Ollama setup complete! Check service status."