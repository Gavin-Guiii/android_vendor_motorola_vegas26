# Proprietary files for the Moto G Power 2026 (vegas26)

From the stock firmware `XT2617-1_VEGAS_RETUS_16_W1WEOS36.48-22-3-3-4-7`.
Used by `device/motorola/vegas26` (`vegas26-vendor.mk`, `Android.bp`).
These files belong to Motorola, MediaTek and Google.

| Path | What |
|---|---|
| `images/vendor.img` | stock vendor partition (Android 13, VNDK 33), used as is |
| `proprietary/product/` | Moto camera (MotCamera5) and Google eSIM LPA (EuiccGoogle) |
| `proprietary/system_ext/` | MTK IMS (ImsService, MtkTelephonyAssist) and its libraries |
| `proprietary/vendor_dlkm/` | `fpsgo.ko`, the only kernel module without source |

`images/vendor.img` and `MotCamera5.apk` are larger than 100 MB and are
stored with Git LFS. Clone with LFS (`repo init --git-lfs`).

## TODO

Depend less on Motorola's prebuilt files:

- Build the vendor partition from extracted blobs (extract-utils) instead
  of shipping the stock `vendor.img`. This would also let us drop the
  `device_lineage_sepolicy` patches in the device tree.
- Or extract the files from the stock firmware at build time, so this repo
  no longer has to store them.
