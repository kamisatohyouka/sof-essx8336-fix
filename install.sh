#!/usr/bin/env bash
set -e

if [[ $EUID -ne 0 ]]; then
   echo "Jalankan skrip ini dengan sudo: sudo ./install.sh"
   exit 1
fi

echo "==> 1. Menginstal firmware SOF dan paket audio Arch Linux..."
pacman -S --needed --noconfirm sof-firmware alsa-ucm-conf alsa-utils

echo "==> 2. Membersihkan state ALSA lama..."
rm -f /var/lib/alsa/asound.state /etc/asound.state

echo "==> 3. Memasang konfigurasi modprobe..."
install -Dm644 configs/essx8336.conf /etc/modprobe.d/essx8336.conf

echo "==> 4. Memperbarui initramfs (mkinitcpio)..."
if command -v mkinitcpio >/dev/null 2>&1; then
    mkinitcpio -P
fi

echo "==> 5. Menyalin skrip inisialisasi ALSA..."
install -Dm755 scripts/alsa-init.sh /usr/local/bin/essx8336-alsa-init

echo ""
echo "Selesai! Silakan REBOOT sistem kamu."
echo "Setelah reboot, jalankan 'sudo essx8336-alsa-init' jika suara masih belum keluar."
