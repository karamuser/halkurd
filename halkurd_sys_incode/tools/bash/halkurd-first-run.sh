#!/bin/bash

if grep -q "boot=live" /proc/cmdline 2>/dev/null; then
    # We are in Live Mode
    python3 /usr/local/bin/halkurd-welcome.py
else
    # We are in Installed Mode
    
    # 1. Remove Live installation shortcuts
    rm -f /home/*/Desktop/install-halkurd.desktop
    rm -f /etc/skel/Desktop/install-halkurd.desktop
    rm -f /usr/share/applications/install-halkurd.desktop
    
    # 2. Show how-to-use guide only ONCE
    if [ ! -f /etc/halkurd/.guide_shown ]; then
        python3 /usr/local/bin/halkurd-how-to-use.py
        touch /etc/halkurd/.guide_shown
    fi
fi
