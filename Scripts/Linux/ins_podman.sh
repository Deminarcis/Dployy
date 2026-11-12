#!/usr/bin/env bash
set -euo pipefail

os_release=/etc/os-release
if [[ ! -r "$os_release" ]]; then
  echo "Cannot read $os_release" >&2
  exit 1
fi

# shellcheck disable=SC1091
source "$os_release"

case "${ID:-}" in
  ubuntu|debian|linuxmint|elementary)
    pm=apt
    install_args=(install -y)
    ;;
  fedora)
    pm=dnf
    install_args=(install -y)
    ;;
  rhel|centos|rocky|almalinux)
    pm=dnf
    install_args=(install -y)
    ;;
  alpine)
    pm=apk
    install_args=(add)
    ;;
  arch|manjaro)
    pm=pacman
    install_args=(-S --noconfirm)
    ;;
  opensuse-tumbleweed|opensuse-leap|sles)
    pm=zypper
    install_args=(--non-interactive install)
    ;;
  *)
    echo "Unsupported distribution: ID=${ID:-unset}" >&2
    exit 1
    ;;
esac

if ! command -v "$pm" >/dev/null 2>&1; then
  echo "Expected package manager '$pm' for ID=${ID:-unset}, but it isn't installed" >&2
  exit 1
fi

# Replace "curl" with the package name you need.
sudo "$pm" "${install_args[@]}" podman
