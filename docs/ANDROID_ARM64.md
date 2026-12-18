# Android 17 ARM64 guest track

This is the planned Android-based Chatly OS track. The existing Alpine/x86 ISO remains available as a fallback until the Android guest is proven to boot inside SystemBox.

## AOSP base

- Android branch: `android17-qpr2-release`
- Guest architecture: ARM64 / AArch64
- Virtual-device family: Cuttlefish ARM64 phone
- AOSP CI target: `aosp_cf_arm64_only_phone-userdebug`

The source checkout helper is `build/prepare-source.sh`. It defaults to the official AOSP manifest and the branch above. It downloads source only; it does not produce a bootable image.

## Important boot compatibility

A Cuttlefish image ZIP is not a standalone disk image. The official workflow pairs it with a matching `cvd-host_package.tar.gz` and starts it through `launch_cvd`. Cuttlefish expects host virtualization support (KVM); therefore its output must not be sent directly to SystemBox's generic QEMU launcher and assumed to boot.

SystemBox's Android app already bundles the QubeVM/QEMU ARM64 engine. The SystemBox profile routing now sends Chatly OS ARM64 profiles to that engine, while keeping the legacy Alpine/x86 image on v86. The remaining engineering task is a guest-image/boot adapter compatible with QubeVM's ARM64 machine, including the correct kernel, boot configuration, partitions and graphics/input devices.

## Release gate

Do not replace the known x86 fallback or label an Android image as working until all of these are verified on the target Android device:

1. The guest kernel boots under the embedded ARM64 QEMU machine.
2. Android init mounts the guest system/vendor partitions.
3. The Android framework reaches the launcher.
4. Touch, keyboard, storage and networking work.
5. The guest can restart without losing its configured virtual disk.

A successful AOSP source sync or APK compilation alone does not prove that Android boots.
