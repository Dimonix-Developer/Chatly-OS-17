# Chatly OS

**Target: v86-compatible 32-bit x86 guest, packaged as a RAW `.img` disk.**

Chatly OS is a lightweight Alpine Linux guest tailored for the built-in v86 emulator in SystemBox. The v86-compatible build must use 32-bit x86; ARM64 and x86_64 guest images are not suitable for the standard v86 CPU core. The disk is exported as RAW `.img`, not QCOW2.

## First v86 target

- Name: Chatly OS
- Base: Alpine Linux x86 (32-bit)
- CPU: x86 / i386
- Disk: RAW `.img`, 1 GiB virtual capacity
- Firmware: legacy PC BIOS
- Emulator: v86
- Initial build: minimal console system; graphical desktop is a later milestone

## Build and verification

GitHub Actions creates the RAW disk image, runs a QEMU i386 BIOS smoke test, packages it as `Chatly-OS-v86-IMG.zip`, and uploads it as an artifact. The archive contains the `.img` disk, a README and a SHA-256 checksum.

The QEMU smoke test is a compatibility check, but final boot behavior still must be checked inside SystemBox's exact v86 integration. A successful build alone does not guarantee phone-side boot.

## Current limitations

- The first build is console-first, not a finished graphical desktop.
- No Android components are included.
- Network, keyboard, display and persistent-storage behavior must be checked in SystemBox.
- The guest uses a temporary development password; change it before enabling inbound network access.

## Project layout

- `build/alpine/packages.txt` — minimal guest packages
- `build/alpine/rootfs/` — files copied into the guest
- `build/alpine/configure.sh` — guest customization
- `.github/workflows/build-chatly-os.yml` — x86 RAW image build, smoke test and ZIP packaging
- `docs/ARCHITECTURE.md` — v86 image contract

## Milestones

1. [x] Select 32-bit x86 suitable for v86.
2. [x] Switch output to RAW `.img`.
3. [ ] Produce the 32-bit x86 artifact.
4. [ ] Pass the BIOS boot smoke test.
5. [ ] Boot inside SystemBox's built-in v86.
6. [ ] Add a lightweight graphical environment and verify display/input.
7. [ ] Publish a verified release.

No QCOW2, VDI, VMDK or ARM64 image is to be advertised as the v86 guest image.
