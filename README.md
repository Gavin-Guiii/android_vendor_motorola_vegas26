# Proprietary files for the Moto G Power 2026 (vegas26)

From the stock firmware `XT2617-1_VEGAS_RETUS_16_W1WEOS36.48-22-3-3-4-7`.
Used by `device/motorola/vegas26` (`vegas26-vendor.mk`, `Android.bp`).
These files belong to Motorola, MediaTek and Google.

| Path | What |
|---|---|
| `proprietary/` | files extracted from the stock firmware |
| `Android.bp`, `Android.mk`, `*.mk` | generated build files, don't edit |
| `extra/` | files that aren't in the stock firmware as is: newer Google eSIM LPA (EuiccGoogle), permission files. Maintained by hand |
| `images/vendor.img` | stock vendor partition (Android 13, VNDK 33), until the vendor partition is built from `proprietary/` |

Everything except `extra/`, `images/` and this file is regenerated from the
stock firmware zip by the scripts in the device tree:

```
cd device/motorola/vegas26
./extract-files.py <stock firmware>.zip   # extract and generate
./setup-makefiles.py                      # only generate the build files
```

`images/vendor.img` and `MotCamera5.apk` are larger than 100 MB and are
stored with Git LFS. Clone with LFS (`repo init --git-lfs`).
