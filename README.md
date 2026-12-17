# Chatly OS

**Status: first ARM64 image is being built automatically. Boot and SystemBox compatibility are not yet verified.**

Chatly OS is a lightweight ARM64 guest operating system based on Alpine Linux, prepared specifically for the QEMU virtual machine inside SystemBox. This is the practical route chosen instead of a full Android/AOSP build, which is much larger and more difficult to build and run under software emulation.

## First target

- Name: Chatly OS
- Base: Alpine Linux (latest stable at build time)
- Architecture: ARM64 / AArch64
- Disk: QCOW2, 2 GiB virtual disk
- Firmware: UEFI
- VM: QEMU `virt`
- Initial build: minimal console system; graphical desktop is a later milestone

## Build

GitHub Actions builds the guest image and packages it as `Chatly-OS-ARM64-SystemBox.zip`. The workflow uses the upstream Alpine VM image builder and verifies its published SHA-1 checksum before running it.

The ZIP contains the QCOW2 guest disk, a short README and a SHA-256 checksum. It is uploaded as a workflow artifact; it is not called a stable release until it has been boot-tested in SystemBox.

## Current limitations

- The first build is console-first, not a finished graphical desktop.
- SystemBox's Android QEMU display and guest boot path still need end-to-end testing with this image.
- A successful GitHub build proves the disk image was created; it does not by itself prove that it boots on the phone.
- The guest is configured with a temporary local root password for initial console access. Change it before enabling any inbound network access.

## Project layout

- `build/alpine/packages.txt` — minimal guest packages
- `build/alpine/rootfs/` — files copied into the guest
- `build/alpine/configure.sh` — first-boot customization
- `.github/workflows/build-chatly-os.yml` — ARM64 disk build and ZIP packaging
- `docs/ARCHITECTURE.md` — SystemBox integration notes

## Milestones

1. [x] Choose a lightweight ARM64 base suitable for QEMU.
2. [x] Add an automated ARM64 disk-image build.
3. [ ] Produce the first ZIP artifact.
4. [ ] Boot-test the image with QEMU and SystemBox.
5. [ ] Add a lightweight graphical desktop and integrate display output.
6. [ ] Publish a verified release.

## Upstream

Alpine Linux is distributed under its respective upstream licenses. The image builder is the MIT-licensed `alpine-make-vm-image` project. Chatly-specific files are provided under Apache-2.0 unless a file states otherwise.
