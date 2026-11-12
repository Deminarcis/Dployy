#!/usr/bin/env bash

echo -e "[+] Pulling container"
podman pull docker.io/jellyfin/jellyfin:latest
echo -e "[+] Setting up folder structure"
mkdir -p /home/"$USER"/srv/jellyfin/config
mkdir -p /home/"$USER"/srv/jellyfin/cache
mkdir -p /home/"$USER"/srv/jellyfin/media
if [ -e "/usr/sbin/sestatus" ]; then
    echo -e "[!!] SELinux detected. Setting file label of container_file_t to everything under the srv directory \n You will need to do the same if you want to host files outside the srv directory"
    sudo semanage fcontext -a -t container_file_t '/home/$USER/srv(/.*)?'
    sudo restorecon -RFv /home/"$USER"/srv
fi
mkdir -p /home/"$USER"/.config/containers/systemd
echo -e "[+] Setting permissions"
chgrp -R jellyfin /home/"$USER"/srv/jellyfin/
chmod -R 2770 /home/"$USER"/srv/
echo -e "[+] Defining container via quadlet"
cp -vf quadlets/jellyfin.container "$HOME"/.config/containers/systemd/
echo -e "[+] Starting Jellyfin service"
systemctl --user daemon-reload
systemctl --user start jellyfin.service
echo -e "[!!] Service should now be accessible from 'http://127.0.0.1:8096' - As well as on the LAN. further configuration is needed for WAN access"
