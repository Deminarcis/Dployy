#!/usr/bin/env bash

# Install Paperless-ngx via Quadlet
echo -e "[+] Pulling container image: paperless-ngx/paperless-ngx:latest"
podman pull paperless-ngx/paperless-ngx:latest || { 
    echo -e "[!!] Failed to pull Paperless-ngx image. Check your network/name."
    exit 1
}

echo -e "[+] Setting up folder structure in ~/srv/paperless"
mkdir -p ~/srv/paperless/usr/src/paperless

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
echo -e "[+] Setting permissions for ~/srv/paperless"
chgrp -R paperless ~/srv/paperless/
chmod -R 2770 ~/srv/paperless/

# 6. Define container via quadlet
if [ -f "quadlets/paperless-ngx.container" ]; then
    echo -e "[+] Copying Quadlet configuration from quadlets/paperless-ngx.container to ~/.config/containers/systemd/"
    cp -vf quadlets/paperless-ngx.container "$HOME/.config/containers/systemd/"
else
    echo -e "[!!] Error: Quadlet file quadlets/paperless-ngx.container not found! Cannot proceed with service definition."
    exit 1
fi

# 7. Starting service
echo -e "[+] Defining and starting paperless-ngx service..."
systemctl --user daemon-reload
systemctl --user enable paperless-ngx.service
systemctl --user start paperless-ngx.service

echo -e "[+] Paperless-ngx setup complete! Check service status."