# Chatly OS 17

Chatly OS 17 is a lightweight, customized Linux guest built for the 32-bit x86 PC emulated by SystemBox's integrated v86 engine.

## Included
- Verified Alpine Linux Virtual 3.25.1 x86 boot base.
- Chatly OS 17 hostname and welcome banner.
- Automatic first-boot setup for the Openbox desktop.
- Tint2 panel, Xterm terminal, PCManFM file manager, Nano editor and htop.
- Automatic desktop launch after setup; text-console fallback if desktop packages cannot be downloaded.
- DHCP networking for the guest and v86 network-relay configuration in SystemBox.
- BIOS-bootable live ISO for SystemBox v86.

The first boot needs network access to install the desktop packages and may take several minutes. SystemBox enables the v86 VirtIO network adapter through the public relay at relay.widgetry.org; guest network traffic passes through that relay. If the relay or package servers are unavailable, Chatly OS falls back to a text shell. This is live media: installed packages and user changes are not guaranteed to persist after reboot.

## Build
GitHub Actions workflow: `.github/workflows/build-chatly-os.yml`.
Artifact: `Chatly-OS-17-v86-ISO` (contains the `.iso` file directly, plus checksum and README; no nested ZIP).

The workflow verifies the upstream ISO checksum, adds the Chatly OS configuration overlay while replaying the original BIOS boot settings, and publishes the bootable ISO directly as a GitHub Actions artifact with a checksum.

## SystemBox
- Emulator: built-in v86
- Architecture: x86 (32-bit)
- Firmware: legacy PC BIOS
- Download and extract the GitHub Actions artifact, then import `Chatly-OS-17-v86.iso` itself into SystemBox. The Actions artifact now contains the ISO directly, avoiding a ZIP-inside-ZIP package-detection problem.
- The Chatly OS profile is routed to SystemBox's built-in v86 engine.
- Boot media: `Chatly-OS-17-v86.iso` as CD-ROM
- RAM: 512 MB (the current SystemBox v86 screen caps memory at 512 MB).

## Limitations
This is an early Chatly-branded Alpine-based guest, not Android 17 and not yet a complete independent distribution. Network access is required for the initial desktop setup. Persistent storage, offline package inclusion, and an in-app boot test remain future work. A successful CI artifact does not alone prove successful boot in SystemBox.
