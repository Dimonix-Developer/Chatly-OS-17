# Chatly OS 17

Chatly OS 17 is a lightweight Alpine Linux guest customized for the 32-bit x86 PC emulated by SystemBox's integrated v86 engine.

## Included
- Alpine Linux Virtual x86 boot base.
- Chatly OS hostname and welcome banner.
- Openbox desktop setup with Tint2, Xterm, PCManFM, Nano and htop.
- Desktop APK packages bundled in the ISO for offline first boot.
- First-boot diagnostic log at /var/log/chatly-firstboot.log.
- BIOS-bootable live ISO for SystemBox v86.

## Boot and overlay
The ISO contains `alpine.apkovl.tar.gz` at its root. The kernel command line explicitly passes `apkovl=/media/cdrom/alpine.apkovl.tar.gz` so Alpine initramfs loads the Chatly OS configuration from the CD-ROM instead of depending only on automatic overlay discovery.

The overlay enables the OpenRC local service. On first boot it installs the bundled desktop packages from `/root/chatly-apks`, configures the chatly user and starts Openbox on tty1. If package setup fails, the system leaves a text console and writes diagnostics to `/var/log/chatly-firstboot.log`.

## SystemBox
- Emulator: built-in v86
- Architecture: x86 (32-bit)
- Firmware: legacy PC BIOS
- Boot media: `Chatly-OS-17-v86.iso` as CD-ROM
- Guest RAM: up to 512 MB in the current SystemBox v86 screen.
- Import the ISO file itself, not the Actions ZIP or README.

## Android 17 ARM64 track

The AOSP-based Android guest work is documented in [docs/ANDROID_ARM64.md](docs/ANDROID_ARM64.md). The legacy Alpine/x86 ISO remains the fallback until an ARM64 Android guest is verified inside SystemBox.

## Limitations
This is an early Alpine-based Chatly OS 17 preview, not Android 17. It runs as live media; installed package changes and user files may not persist after restart. A successful CI build confirms ISO creation, not successful boot on every device.


## Touch, keyboard and self-test controls in SystemBox
The SystemBox v86 screen includes an on-screen keyboard, Enter/Tab/Esc and Ctrl+Alt+Del shortcuts, a text-input test, and a diagnostics panel. Touches on the guest graphics canvas are translated into virtual mouse movement and clicks. If the guest is showing a text-only console, use the on-screen keyboard; mouse/touch clicks require a graphical desktop.
