#!/usr/bin/env bash
# Unmute and initialize primary output channels for sof-essx8336

CARD_NAME="sofessx8336"

if aplay -l | grep -q "$CARD_NAME"; then
    amixer -c "$CARD_NAME" sset 'Speaker' mute 2>/dev/null
    sleep 0.2
    amixer -c "$CARD_NAME" sset 'Speaker' unmute 100% 2>/dev/null
    amixer -c "$CARD_NAME" sset 'Headphone' unmute 100% 2>/dev/null
    amixer -c "$CARD_NAME" sset 'DAC' unmute 100% 2>/dev/null
    amixer -c "$CARD_NAME" sset 'Left Speaker Mixer Left DAC' on 2>/dev/null
    amixer -c "$CARD_NAME" sset 'Right Speaker Mixer Right DAC' on 2>/dev/null
    alsactl store 2>/dev/null
    echo "[OK] ALSA mixer configuration for $CARD_NAME applied successfully."
else
    echo "[WARN] Sound card $CARD_NAME not detected yet. Make sure you have rebooted."
fi
