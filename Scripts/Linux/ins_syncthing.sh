#!/usr/bin/env bash

echo -e "[+] Pulling container"
podman pull docker.io/syncthing/syncthing:latest
echo -e "[+] Setting up folder structure"
mkdir -p /home/"$USER"/.config/syncthing
mkdir -p /home/"$USER"/Sync
if [ -e "/usr/sbin/sestatus" ]; then
    echo -e "[!!] SELinux detected. Setting file label of container_file_t to everything under the srv directory \n You will need to do the same if you want to host files outside the srv directory"
    sudo semanage fcontext -a -t container_file_t '/home/$USER/.config/syncthing(/.*)?'
    sudo semanage fcontext -a -t container_file_t '/home/$USER/Sync(/.*)?'
    sudo restorecon -RFv /home/"$USER"/.config/syncthing
    sudo restorecon -RFv /home/"$USER"/Sync
fi
mkdir -p /home/"$USER"/.config/containers/systemd
echo -e "[+] Defining container via quadlet"
cp -vf quadlets/syncthing.container "$HOME"/.config/containers/systemd/
echo -e "[+] Starting Syncthing service"
systemctl --user daemon-reload
systemctl --user start syncthing.service
echo -e "[!!] Service should now be accessible from 'http://127.0.0.1:8384' - some configuration will be needed to access it on the LAN or WAN"
