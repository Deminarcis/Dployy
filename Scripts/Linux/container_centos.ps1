function setup_centos {
    podman image pull quay.io/centos/centos:stream10
    # container dir to share
    mkdir -p ~/containers/home/centos
    podman create --name centos --volume ~/containers/home/centos:/home/centos --volume /tmp/.X11-unix:/tmp/.X11-unix
}

if (get-command podman) {
    Write-Host " [+] Podman installed, continuing"
    setup_centos
    Write-Host "[+] Done!"
}
else {
    Write-Host "This script deploys podman containers. please install that and try again"
    break
}
