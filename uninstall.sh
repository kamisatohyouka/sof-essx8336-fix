#!/usr/bin/env bash
set -e

if [[ $EUID -ne 0 ]]; then
   echo "Jalankan dengan sudo: sudo ./uninstall.sh"
   exit 1
fi

rm -f /etc/modprobe.d/essx8336.conf
rm -f /usr/local/bin/essx8336-alsa-init

if command -v mkinitcpio >/dev/null 2>&1; then
    mkinitcpio -P
fi

echo "Konfigurasi berhasil dihapus. Silakan reboot."
