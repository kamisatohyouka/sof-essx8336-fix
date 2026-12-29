#!/usr/bin/env bash
# Auto-detect ES8336/ESSX8336 sound card, wake amplifier, and set DAC volume to 100%

CARD_NAME=$(awk -F'[][]' '/es8336|essx8336/ {print $2; exit}' /proc/asound/cards | xargs)

if [[ -n "$CARD_NAME" ]]; then
    # Toggle mute -> unmute to trigger hardware amplifier GPIO wake-up
    amixer -c "$CARD_NAME" sset 'Speaker' mute 2>/dev/null
    sleep 0.2
    amixer -c "$CARD_NAME" sset 'Speaker' unmute 100% 2>/dev/null

    # Set DAC and other primary playback channels to 100%
    amixer -c "$CARD_NAME" sset 'DAC' unmute 100% 2>/dev/null
    amixer -c "$CARD_NAME" sset 'Headphone' unmute 100% 2>/dev/null
    amixer -c "$CARD_NAME" sset 'Left Speaker Mixer Left DAC' on 2>/dev/null
    amixer -c "$CARD_NAME" sset 'Right Speaker Mixer Right DAC' on 2>/dev/null

    alsactl store 2>/dev/null
    echo "[OK] ALSA mixer for '$CARD_NAME' initialized (DAC 100% & Speaker toggled)."
else
    echo "[WARN] No ES8336/ESSX8336 sound card detected."
fi
