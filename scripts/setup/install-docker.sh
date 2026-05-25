#!/bin/bash
# install-docker.sh
# Helper script to download and install Docker CE on Raspberry Pi OS Lite (armhf/Bullseye).
# Run as root or with sudo.
#
# Usage:
#   chmod +x install-docker.sh
#   sudo ./install-docker.sh

set -e

DOCKER_REPO="https://download.docker.com/linux/raspbian/dists/bullseye/pool/stable/armhf"

echo "[*] Fetching available Docker package versions..."
PACKAGES=$(curl -s "$DOCKER_REPO/" | grep -oP 'href="\K[^"]+\.deb' | sort -V)

# Extract latest version string (assumes packages share the same version prefix)
LATEST_VERSION=$(echo "$PACKAGES" | grep "docker-ce_" | tail -1 | grep -oP '(?<=docker-ce_)[^_]+')

echo "[*] Latest Docker CE version: $LATEST_VERSION"

DEBS=(
    "containerd.io"
    "docker-ce"
    "docker-ce-cli"
    "docker-buildx-plugin"
    "docker-compose-plugin"
)

mkdir -p /tmp/docker-install
cd /tmp/docker-install

for pkg in "${DEBS[@]}"; do
    FILE=$(echo "$PACKAGES" | grep "^${pkg}_" | tail -1)
    if [[ -z "$FILE" ]]; then
        echo "[!] Could not find package: $pkg"
        exit 1
    fi
    echo "[*] Downloading $FILE ..."
    curl -fLO "$DOCKER_REPO/$FILE"
done

echo "[*] Installing packages..."
sudo dpkg -i ./*.deb

echo "[*] Docker installation complete."
docker --version
