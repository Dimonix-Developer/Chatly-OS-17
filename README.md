# Chatly OS 17

Chatly OS 17 is a lightweight, customized Linux guest built for the 32-bit x86 PC emulated by SystemBox's integrated v86 engine.

## Included
- Verified Alpine Linux Virtual 3.25.1 x86 boot base.
- Chatly OS 17 hostname and welcome banner.
- First-boot setup for Openbox, Tint2, Xterm and PCManFM.
- BIOS-bootable live ISO for SystemBox v86.

The first boot needs network access to install the desktop packages and may take several minutes. This is live media; package changes are not guaranteed to persist after reboot.

## Build
GitHub Actions workflow: `.github/workflows/build-chatly-os.yml`.
Artifact: `Chatly-OS-17-v86`.

The workflow verifies the upstream ISO checksum, adds the Chatly OS configuration overlay while replaying the original BIOS boot settings, and packages the ISO with checksums.

## SystemBox
- Emulator: built-in v86
- Architecture: x86 (32-bit)
- Firmware: legacy PC BIOS
- Boot media: `Chatly-OS-17-v86.iso` as CD-ROM
- RAM: start at 512 MB; try 768–1024 MB if available

## Limitations
This is an early Chatly-branded Alpine-based guest, not Android 17 and not yet a complete independent distribution. Network access is required for the initial desktop setup. Persistent storage, offline package inclusion, and an in-app boot test remain future work. A successful CI artifact does not alone prove successful boot in SystemBox.
