#!/usr/bin/env bash
set -e

if [[ $EUID -ne 0 ]]; then
   echo "Please run this script with sudo: sudo ./install.sh"
   exit 1
fi

FORCE_CONFIG=false
if [[ "$1" == "--force-config" ]]; then
    FORCE_CONFIG=true
fi

echo "==> 1. Installing SOF firmware and Arch Linux UCM packages..."
pacman -S --needed --noconfirm sof-firmware alsa-ucm-conf alsa-utils

echo "==> 2. Removing old ALSA state files..."
rm -f /var/lib/alsa/asound.state /etc/asound.state

echo "==> 3. Installing ALSA init script and XDG autostart..."
install -Dm755 scripts/alsa-init.sh /usr/local/bin/essx8336-alsa-init
install -Dm644 configs/essx8336-autostart.desktop /etc/xdg/autostart/essx8336-autostart.desktop

if aplay -l 2>/dev/null | grep -qiE "es8336|essx8336" && [[ "$FORCE_CONFIG" == false ]]; then
    echo "==> [INFO] Sound card ES8336/ESSX8336 is already detected by the kernel."
    echo "==> Skipping modprobe.d override to prevent triggering Dummy Output."
    /usr/local/bin/essx8336-alsa-init
else
    echo "==> [INFO] Installing modprobe configuration..."
    install -Dm644 configs/essx8336.conf /etc/modprobe.d/essx8336.conf
    if command -v mkinitcpio >/dev/null 2>&1; then
        mkinitcpio -P
    fi
fi

echo ""
echo "Done! Please REBOOT your system."
