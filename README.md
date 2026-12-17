# Chatly OS

**Current target: v86-compatible 32-bit x86 boot ISO.**

Chatly OS is being developed as a lightweight guest for the built-in v86 emulator in SystemBox. The standard v86 CPU emulates a 32-bit x86 PC; it is not an ARM64 emulator and does not boot 64-bit Linux kernels. The previous ARM64/QCOW2 artifact is incompatible and must not be imported into v86.

## Current preview

- Boot base: Alpine Linux Virtual 3.25.1
- Architecture: x86 (32-bit)
- Format: ISO 9660
- Firmware: legacy PC BIOS
- Emulator target: SystemBox built-in v86
- Mode: live boot media; persistent installation is not included yet

## Build and artifact

GitHub Actions downloads the official Alpine 32-bit virtual ISO, verifies it against Alpine's published SHA-256 checksum, and packages it as `Chatly-OS-v86-ISO.zip` with a README and a local SHA-256 checksum.

This is a compatible boot-media preview, not yet a custom-branded Chatly OS distribution. The next development step is creating a customized image and testing it in SystemBox itself.

## Limitations

- No Android components are included.
- The current preview is live media, so changes may not persist after restart.
- It does not yet include Chatly-specific branding or a graphical desktop.
- Successful download and checksum verification do not prove that the image boots in the app; in-app v86 testing remains necessary.

## Milestones

1. [x] Correct architecture to 32-bit x86 for v86.
2. [x] Switch from QCOW2 to ISO boot media.
3. [ ] Produce the v86-compatible ISO artifact.
4. [ ] Boot-test in SystemBox v86.
5. [ ] Create a customized Chatly OS image with persistent storage.
6. [ ] Add and verify a lightweight desktop.
7. [ ] Publish a verified release.

No QCOW2, VDI, VMDK, ARM64 or x86_64 image is to be advertised as the v86 guest image.
