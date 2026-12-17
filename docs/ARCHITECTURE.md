# Chatly OS 17 architecture and image contract

## Goal

Produce a real ARM64 Android guest for SystemBox, not a mock ZIP. The guest must boot as a QEMU virtual machine and expose a usable Android UI.

## Required image components

The final package must contain the exact set of artifacts produced by one reproducible build, including (as applicable to the selected boot flow):

- AArch64 Linux/Android kernel and its matching configuration
- boot and/or vendor_boot ramdisk images
- system, product, system_ext and vendor partition images
- partition metadata and boot configuration required by the selected QEMU machine
- a machine-readable Chatly/SystemBox profile descriptor
- SHA-256 checksums and build provenance

The final list is not fixed until the AOSP product, kernel, init/ramdisk and QEMU boot path are proven compatible.

## QEMU integration constraints

The intended initial machine is QEMU `virt` with AArch64 CPU emulation. This is not the same as a Pixel factory image or an Android Emulator SDK package. A Pixel factory ZIP must not be renamed and presented as a QEMU disk image.

The integration must validate:

1. Kernel architecture and supported QEMU machine.
2. Device tree and virtual hardware expectations.
3. Console and boot arguments.
4. Partition layout and filesystem formats.
5. Graphics/display path supported by SystemBox's QEMU frontend.
6. Input, storage and networking devices.
7. Guest RAM use and stability at the SystemBox 1536–2048 MiB settings.

## Size and memory

The approximately 1 GiB ZIP goal is a compressed storage target, not a RAM requirement. It may require reducing optional packages and assets, but core Android services and dependencies must remain intact. The actual archive size must be measured after packaging; no size is guaranteed in advance.

## Release gate

A release is allowed only when:

- all required artifacts come from the same successful build;
- archive structure and checksums validate;
- the image boots in the intended QEMU configuration;
- the Android UI reaches a usable state;
- known limitations are documented.

Until those checks pass, releases must remain unpublished.
