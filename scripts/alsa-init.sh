#!/usr/bin/env bash
# Mengaktifkan kanal output utama pada card sof-essx8336

CARD_NAME="sofessx8336"

if aplay -l | grep -q "$CARD_NAME"; then
    amixer -c "$CARD_NAME" sset 'Speaker' unmute 100% 2>/dev/null
    amixer -c "$CARD_NAME" sset 'Headphone' unmute 100% 2>/dev/null
    amixer -c "$CARD_NAME" sset 'DAC' unmute 100% 2>/dev/null
    amixer -c "$CARD_NAME" sset 'Left Speaker Mixer Left DAC' on 2>/dev/null
    amixer -c "$CARD_NAME" sset 'Right Speaker Mixer Right DAC' on 2>/dev/null
    alsactl store 2>/dev/null
    echo "[OK] Konfigurasi ALSA untuk $CARD_NAME berhasil diterapkan."
else
    echo "[WARN] Sound card $CARD_NAME belum terdeteksi. Pastikan sudah reboot."
fi
