# sof-essx8336-fix

Automated scripts and configuration to fix **Dummy Output**, **no audio**, or **muted speaker amplifier** issues on laptops equipped with the **Everest Semiconductor ES8336 (`ESSX8336`)** audio codec on Arch Linux and Arch-based distributions (CachyOS, EndeavourOS, Manjaro).

> **Note:** This project was *vibe coded* with AI assistance and tested on real hardware. Feel free to inspect the scripts before running them with `sudo`, and PRs/issues are always welcome!

## Features
- Installs required firmware and UCM packages (`sof-firmware`, `alsa-ucm-conf`, `alsa-utils`).
- Automatically detects if `sof-essx8336` is already recognized by the kernel to avoid unnecessary `modprobe.d` overrides.
- Includes `essx8336-alsa-init` with an automatic `mute -> unmute` toggle cycle to wake the speaker amplifier GPIO.
- Installs a universal XDG Autostart entry (`/etc/xdg/autostart/essx8336-autostart.desktop`).

## Installation

1. Clone this repository:
   ```bash
   git clone [https://github.com/kamisatohyouka/sof-essx8336-fix.git](https://github.com/kamisatohyouka/sof-essx8336-fix.git)
   cd sof-essx8336-fix

2. Make the scripts executable and run the installer:
   ```bash
   chmod +x install.sh uninstall.sh
   sudo ./install.sh

4. Reboot to take effect:
   ```bash
   sudo reboot
