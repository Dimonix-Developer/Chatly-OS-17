# Chatly OS v86 architecture and image contract

## Goal

Produce a small 32-bit x86 Linux guest that boots in SystemBox's built-in v86 emulator.

## Current preview media

- Base: Alpine Linux Virtual 3.25.1
- Architecture: x86 (32-bit)
- Format: ISO 9660 boot media
- Firmware: legacy PC BIOS
- Emulator: v86
- Boot mode: live ISO; changes are not guaranteed to persist

## v86 compatibility

The standard v86 CPU emulates an x86 PC and does not support ARM64 or 64-bit guest kernels. It accepts bootable ISO media and raw disk images, not QCOW2, VDI or VMDK. The previous ARM64/QCOW2 build is therefore incompatible with the SystemBox v86 path.

The current pipeline packages the official Alpine 32-bit virtual ISO and verifies its published SHA-256 checksum. This provides a real x86 boot-media preview, but is not yet a customized Chatly OS installation.

## Next engineering steps

1. Boot the verified ISO using the exact v86 settings embedded in SystemBox.
2. Build a customized 32-bit x86 image with Chatly branding.
3. Add a persistent RAW `.img` disk option.
4. Verify BIOS boot, display, keyboard, storage and network behavior.
5. Add a lightweight graphical environment only after console boot is reliable.

## Release gate

A release must be tested in SystemBox itself. Successful downloading, packaging or checksum verification alone does not establish that the guest boots in the app.
