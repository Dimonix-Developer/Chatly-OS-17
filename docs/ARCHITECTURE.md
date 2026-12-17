# Chatly OS architecture and SystemBox image contract

## Goal

Produce a small ARM64 Linux guest that boots in SystemBox using its bundled QEMU/QubeVM runtime. The first implementation uses Alpine Linux and a UEFI-bootable QCOW2 disk image.

## First image

- Guest: Alpine Linux ARM64 / AArch64
- Machine: QEMU `virt`
- CPU baseline: Cortex-A57
- Firmware: AArch64 UEFI
- Disk: QCOW2 with GPT, EFI system partition and ext4 root filesystem
- Kernel: Alpine `linux-virt`
- Console: serial console enabled for diagnostics
- Virtual disk capacity: 2 GiB
- SystemBox target memory: 1536 MiB default, 2048 MiB maximum

## SystemBox integration

The Android app routes ARM64 disk images to its bundled QubeVM QGE activity. The image extension must be supported by the importer and guest engine. QCOW2 is accepted by the current Android import route. The guest uses the QEMU `virt` board, virtio storage/network devices and UEFI firmware.

The first image is deliberately minimal. It establishes a reproducible ARM64 guest disk before adding a graphical desktop. The graphical stage must verify virtio-gpu/KMS support, display output, pointer/keyboard input and stability under software emulation.

## Build and verification

GitHub Actions uses the upstream `alpine-make-vm-image` utility, with its published checksum verified before execution. The workflow creates the disk, checks it with `qemu-img info`, creates a ZIP containing the QCOW2 disk and SHA-256 checksum, and uploads the ZIP as an artifact.

A successful image-build job confirms that the image was created and packaged. It does not by itself prove that it boots on the phone. End-to-end boot testing in SystemBox remains a release requirement.

## Milestones

1. [x] Choose a lightweight ARM64 guest base.
2. [x] Add automated UEFI/QCOW2 image creation.
3. [ ] Produce the first ZIP artifact.
4. [ ] Boot the image in QEMU and SystemBox.
5. [ ] Add a lightweight graphical desktop and verify QGE display support.
6. [ ] Publish a verified release.

No placeholder archive is to be described as a working operating system.
