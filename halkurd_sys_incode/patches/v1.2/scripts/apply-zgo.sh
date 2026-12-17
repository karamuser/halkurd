#!/bin/bash
# apply-zgo.sh — One-time setup for Halkurd v1.2 (ZGO)
# Runs via patch op: script

set -e

GREEN='\033[0;32m'; YELLOW='\033[1;33m'; NC='\033[0m'
log()  { echo -e "${GREEN}[ZGO]${NC} $*"; }
warn() { echo -e "${YELLOW}[ZGO]${NC} $*"; }

# 1. Locales (keep LANG=en_US.UTF-8; add ar_IQ, ckb_IQ if available)
log "Configuring locales..."
touch /etc/locale.gen
if ! grep -q "^ar_IQ.UTF-8" /etc/locale.gen; then
    echo "ar_IQ.UTF-8 UTF-8" >> /etc/locale.gen
fi
if grep -q "^# *ckb_IQ.UTF-8" /etc/locale.gen; then
    sed -i 's/^# *ckb_IQ\.UTF-8/ckb_IQ.UTF-8/' /etc/locale.gen
elif ! grep -q "^ckb_IQ.UTF-8" /etc/locale.gen; then
    warn "ckb_IQ.UTF-8 not in locale.gen — skipping"
fi
locale-gen

# 2. Keyboard layout (US + Arabic, toggle Alt+Shift)
log "Configuring keyboard..."
if [ -f /etc/default/keyboard ]; then
    if ! grep -q "ara" /etc/default/keyboard; then
        sed -i 's/^XKBLAYOUT=.*/XKBLAYOUT="us,ara"/' /etc/default/keyboard
        sed -i 's/^XKBOPTIONS=.*/XKBOPTIONS="grp:alt_shift_toggle"/' /etc/default/keyboard
    fi
fi

# 3. nm-applet autostart (easy WiFi)
log "Adding nm-applet to autostart..."
cat > /etc/xdg/autostart/nm-applet.desktop << 'DESK'
[Desktop Entry]
Type=Application
Name=Network Manager Applet
Exec=nm-applet
Hidden=false
NoDisplay=false
X-GNOME-Autostart-enabled=true
DESK
chmod 644 /etc/xdg/autostart/nm-applet.desktop

# 4. Remove Debian wallpapers (dpkg-safe)
log "Cleaning Debian wallpapers..."
for f in /usr/share/backgrounds/*debian* /usr/share/backgrounds/*spacefun*; do
    [ -e "$f" ] || continue
    if dpkg -S "$f" >/dev/null 2>&1; then
        pkg=$(dpkg -S "$f" | cut -d: -f1)
        if [ "$pkg" = "desktop-base" ]; then
            DEBIAN_FRONTEND=noninteractive apt-get purge -y desktop-base || warn "Could not purge desktop-base"
        else
            warn "Wallpaper $f owned by $pkg — skipping"
        fi
    else
        rm -f "$f"
    fi
done

# 5. Halkurd wallpaper for new users
log "Setting Halkurd wallpaper..."
WALL_PATH=""
for cand in /usr/share/backgrounds/halkurd* /usr/share/backgrounds/halgurd* /usr/share/backgrounds/*halkurd*.jpg; do
    [ -f "$cand" ] && WALL_PATH="$cand" && break
done
if [ -n "$WALL_PATH" ]; then
    mkdir -p /etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml
    cat > /etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml/xfce4-desktop.xml << XEOF
<?xml version="1.0" encoding="UTF-8"?>
<channel name="xfce4-desktop" version="1.0">
  <property name="backdrop" type="empty">
    <property name="screen0" type="empty">
      <property name="monitor0" type="empty">
        <property name="workspace0" type="empty">
          <property name="last-image" type="string" value="$WALL_PATH"/>
          <property name="image-style" type="int" value="5"/>
        </property>
      </property>
    </property>
  </property>
</channel>
XEOF
    log "Wallpaper set for new users (skel)"
else
    warn "No Halkurd wallpaper found"
fi

# 6. Pinning for backports (safe: priority 100, not auto-pulled)
log "Setting APT pinning..."
mkdir -p /etc/apt/preferences.d
cat > /etc/apt/preferences.d/halkurd-backports << 'PIN'
Package: *
Pin: release a=bookworm-backports
Pin-Priority: 100
PIN

if ! grep -rq "bookworm-backports" /etc/apt/sources.list /etc/apt/sources.list.d/ 2>/dev/null; then
    echo "deb http://deb.debian.org/debian bookworm-backports main contrib non-free non-free-firmware" \
        > /etc/apt/sources.list.d/halkurd-backports.list
fi

# 7. Auto-update timer (systemd, hourly)
log "Setting up auto-update timer..."
if command -v systemctl &>/dev/null; then
    cat > /etc/systemd/system/halkurd-update.service << 'SVC'
[Unit]
Description=Halkurd Update Check
After=network-online.target
Wants=network-online.target

[Service]
Type=oneshot
ExecStart=/usr/local/bin/halkurd-update --auto
StandardOutput=journal
StandardError=journal
SVC
    cat > /etc/systemd/system/halkurd-update.timer << 'TMR'
[Unit]
Description=Halkurd Auto Update Timer

[Timer]
OnBootSec=5min
OnUnitActiveSec=1h
Persistent=true

[Install]
WantedBy=timers.target
TMR
    systemctl daemon-reload || true
    systemctl enable --now halkurd-update.timer || warn "Could not enable timer"
fi

# 8. Version
log "Updating version..."
echo "1.2" > /etc/halkurd/version

log "=== ZGO apply complete ==="
