# Proprietary files for the Moto G Power 2026 (vegas26)

From the stock firmware `XT2617-1_VEGAS_RETUS_16_W1WEOS36.48-22-3-3-4-7`.
Used by `device/motorola/vegas26` (`vegas26-vendor.mk`, `Android.bp`).
These files belong to Motorola, MediaTek and Google.

| Path | What |
|---|---|
| `proprietary/` | files extracted from the stock firmware |
| `Android.bp`, `Android.mk`, `*.mk` | generated build files, don't edit |
| `extra/` | maintained by hand: newer Google eSIM LPA (EuiccGoogle), permission files, a link for the modem files |
| `extra/vndk33/` | Android 13 libraries from AOSP's `prebuilts/vndk/v33` for blobs that don't work with the current ones |

The vendor partition is built from these files and AOSP, there is no stock
`vendor.img`. Some blobs are changed or renamed (`-mtk`, `-v33`); the reasons are
in `extract-files.py` in the device tree.

Everything except `extra/` and this file is regenerated from the stock firmware
zip:

```
cd device/motorola/vegas26
./extract-files.py <stock firmware>.zip   # extract and generate
./setup-makefiles.py                      # only generate the build files
```

`MotCamera5.apk` is larger than 100 MB and is stored with Git LFS. Clone with LFS
(`repo init --git-lfs`).
