function setup_leap {
    podman image pull opensuse/leap:latest
    # container dir to share
    mkdir -p ~/containers/home/opensuse
    podman create --name Kali --volume ~/containers/home/opensuse:/home/opensuse --volume /tmp/.X11-unix:/tmp/.X11-unix
}

if (get-command podman) {
    Write-Host " [+] Podman installed, continuing"
    setup_leap
    Write-Host "[+] Done!"
}
else {
    Write-Host "This script deploys podman containers. please install that and try again"
    break
}
