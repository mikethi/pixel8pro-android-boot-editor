# Pixel 8 Pro / husky local compatibility layer

This branch provides a separate local workspace for Pixel 8 Pro
image inspection and future compatibility work.

Target:

- Device: Google Pixel 8 Pro
- Codename: husky
- SoC: Google Tensor G3
- Kernel family of interest: Android GKI 6.1

Image types of interest:

- boot.img
- init_boot.img
- vendor_boot.img
- vbmeta.img
- dtbo.img
- payload.bin

The local changes in this initial port do not claim that every Pixel 8 Pro
Android release is fully supported by the upstream parser.

The inspection utility is read-only.

It does not:

- flash images
- invoke fastboot
- invoke adb
- disable AVB
- resign images
- overwrite input images
- rebuild the Android kernel
- modify the upstream parser implementation

Future parser changes should be based on actual Pixel 8 Pro images from
the Android build being targeted.
