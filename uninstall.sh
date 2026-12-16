#!/usr/bin/env bash
set -e

if [[ $EUID -ne 0 ]]; then
   echo "Please run this script with sudo: sudo ./uninstall.sh"
   exit 1
fi

echo "==> Removing ESSX8336 configuration, helper script, and autostart entry..."
rm -f /etc/modprobe.d/essx8336.conf
rm -f /usr/local/bin/essx8336-alsa-init
rm -f /etc/xdg/autostart/essx8336-autostart.desktop

echo "==> Regenerating initramfs..."
if command -v mkinitcpio >/dev/null 2>&1; then
    mkinitcpio -P
fi

echo ""
echo "Uninstall complete! Please REBOOT your system."
