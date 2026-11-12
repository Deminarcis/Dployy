function setup_rhel {
    podman image pull redhat:ubi10
    # container dir to share
    mkdir -p ~/containers/home/rhel
    podman create --name rhel --volume ~/containers/home/rhel:/home/rhel --volume /tmp/.X11-unix:/tmp/.X11-unix
}

if (get-command podman) {
    Write-Host " [+] Podman installed, continuing"
    setup_rhel
    Write-Host "[+] Done!"
}
else {
    Write-Host "This script deploys podman containers. please install that and try again"
    break
}
