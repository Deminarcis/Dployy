function setup_blackarch {
    podman image pull blackarchlinux/blackarch:latest
    # container dir to share
    mkdir -p ~/containers/home/blackarch
    podman create --name blackarch --volume ~/containers/home/blackarch:/home/blackarch --volume /tmp/.X11-unix:/tmp/.X11-unix
}

if (get-command podman) {
    Write-Host " [+] Podman installed, continuing"
    setup_blackarch
    Write-Host "[+] Done!"
} else {
    Write-Host "This script deploys podman containers. please install that and try again"
    break
}
