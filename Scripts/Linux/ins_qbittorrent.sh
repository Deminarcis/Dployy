#!/usr/bin/env bash

echo -e "[+] Pulling container"
podman pull lscr.io/linuxserver/qbittorrent:latest
echo -e "[+] Setting up folder structure"
mkdir -p "$HOME"/srv/qbittorrent/config
if [ ! -f "/home/$USER/Downloads" ]; then
    mkdir -p "/home/$USER/Downloads"
fi
if [ -e "/usr/sbin/sestatus" ]; then
    echo -e "[!!] SELinux detected. Setting file label of container_file_t to everything under the srv directory \n You will need to do the same if you want to host files outside the srv directory"
    sudo semanage fcontext -a -t container_file_t '/home/$USER/Downloads(/.*)?'
    sudo restorecon -RFv /home/"$USER"/Downloads
fi
mkdir -p /home/"$USER"/.config/containers/systemd
echo -e "[+] Setting permissions"
chgrp -R qbittorrent /home/"$USER"/Downloads/
chmod -R 2770 /home/"$USER"/Downloads/
echo -e "[+] Defining container via quadlet"
cp -vf ../../Resources/quadlets/qbittorrent.container "$HOME"/.config/containers/systemd/
echo -e "[+] Starting Transmission Bittorrent service"
systemctl --user daemon-reload
systemctl --user start transmissionbt.service
echo -e "[!!] Service should now be accessible from 'http://127.0.0.1:8080' - As well as on the LAN. further configuration is needed for WAN access"
