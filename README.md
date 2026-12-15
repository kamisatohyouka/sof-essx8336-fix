# sof-essx8336-fix

Automated scripts and kernel configuration to fix **Dummy Output** or **no audio** issues on laptops equipped with the **Everest Semiconductor ES8336 (`ESSX8336`)** audio codec on Arch Linux and Arch-based distributions (CachyOS, EndeavourOS, Manjaro).

> **Note:** This project was *vibe coded* with AI assistance and tested on real hardware. Feel free to inspect the scripts before running them with `sudo`. Issues are open and welcomed.

## Features
- Installs required firmware and UCM packages (`sof-firmware`, `alsa-ucm-conf`, `alsa-utils`).
- Configures `snd-intel-dspcfg` and `snd_soc_sof_es8336` kernel module parameters.
- Clears corrupted or outdated ALSA state files.
- Includes a helper script (`essx8336-alsa-init`) to unmute and initialize ALSA mixer channels.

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
