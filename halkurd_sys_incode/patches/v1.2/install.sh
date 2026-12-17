#!/bin/bash
# install.sh — Fallback installer (for v1.1 updater compatibility)
# Runs from extracted tarball root

if [ "$EUID" -ne 0 ]; then
    exec sudo bash "$0" "$@"
fi

set -e
log() { echo "[install.sh] $*"; }

log "Installing packages..."
DEBIAN_FRONTEND=noninteractive apt-get update
DEBIAN_FRONTEND=noninteractive apt-get install -y \
    fonts-noto-core fonts-sil-scheherazade network-manager-gnome

log "Installing tools..."
for tool in halkurd-update halkurd-ltd halkurd-rollback halkurd-selftest halkurd-net; do
    if [ -f "files/$tool" ]; then
        cp "files/$tool" /usr/local/bin/
        chmod 755 "/usr/local/bin/$tool"
    fi
done

if [ -f "files/update.conf" ]; then
    mkdir -p /etc/halkurd
    cp "files/update.conf" /etc/halkurd/update.conf
    chmod 644 /etc/halkurd/update.conf
fi

if [ -f "scripts/apply-zgo.sh" ]; then
    log "Running apply-zgo.sh..."
    bash scripts/apply-zgo.sh
fi

echo "1.2" > /etc/halkurd/version
log "=== v1.2 install complete ==="
