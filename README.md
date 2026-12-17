# Chatly OS 17

**Status: early development — no bootable image or release published yet.**

Chatly OS 17 is a minimal ARM64 Android 17 project intended to produce a guest image that can eventually be imported into SystemBox and run inside its QEMU-based virtual machine.

## Target

- Android base: AOSP Android 17 QPR2
- Architecture: ARM64 (AArch64)
- Virtual machine target: QEMU `virt` machine, subject to kernel/device-tree and graphics integration
- Initial memory target in SystemBox: 1536 MiB; configurable up to 2048 MiB
- Compressed distribution goal: approximately 1 GiB (a goal, **not a verified size**)
- Product name: Chatly OS 17

## Important status note

This repository currently contains the project definition and build scaffolding only. It does **not** contain Android system images, a kernel, a bootable ZIP, or a tested VM package. A GitHub Release will be published only after a real image has been built, packaged, checksum-verified, and boot-tested. We will not label a placeholder archive as an operating system.

## Source

The Android source manifest is pinned to the AOSP Android 17 QPR2 release branch. The Android source tree is fetched by the build process; it is not copied into this repository.

## Build host requirements

AOSP builds are large. Use a dedicated Linux x86-64 build host with substantial SSD space, memory, CPU and network bandwidth. The repository's small GitHub Actions checks validate project metadata only; they do not compile Android.

## Project layout

- `manifest/default.xml` — AOSP source manifest
- `build/config.env` — version and build target settings
- `build/prepare-source.sh` — initializes and syncs the AOSP checkout
- `docs/ARCHITECTURE.md` — guest image and SystemBox integration plan
- `.github/workflows/validate.yml` — lightweight metadata validation

## Current milestones

1. [x] Create the Chatly OS 17 repository and pin the AOSP source branch.
2. [ ] Define a reproducible ARM64 product and kernel configuration for QEMU.
3. [ ] Build system, vendor, boot and supporting partitions.
4. [ ] Package a SystemBox-compatible archive and generate SHA-256 checksums.
5. [ ] Boot-test the image in SystemBox/QEMU and fix compatibility issues.
6. [ ] Publish the verified archive as a GitHub Release.

## License

AOSP components retain their upstream licenses. Chatly-specific files in this repository are provided under Apache-2.0 unless a file states otherwise.
