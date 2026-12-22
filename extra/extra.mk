# Files that don't come from the stock firmware as is, so extract-files.py
# can't generate them. It leaves this directory alone.
# Included by device/motorola/vegas26/device.mk.

VEGAS26_EXTRA := vendor/motorola/vegas26/extra

# The camera picks its config (assets/mcf_config_vegas) by
# ro.product.device.canonical, set in the stock product build.prop.
PRODUCT_PRODUCT_PROPERTIES += \
    ro.product.device.canonical=vegas

# Camera library, in /system on stock
PRODUCT_COPY_FILES += \
    $(VEGAS26_EXTRA)/permissions/com.motorola.motosignature.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/com.motorola.motosignature.xml

# Google apps, optional (MindTheGapps, branch cinnamonbun, in vendor/gapps;
# see the local manifest in the device README). Not needed by the eSIM app
# (EuiccGoogle, below). Android Auto needs GMS and a preinstalled AndroidAutoStub.
$(call inherit-product-if-exists, vendor/gapps/arm64/arm64-vendor.mk)

# Google eSIM LPA. The euicc feature is declared by the stock vendor.
PRODUCT_PACKAGES += \
    EuiccGoogle

PRODUCT_COPY_FILES += \
    $(VEGAS26_EXTRA)/permissions/privapp-permissions-com.google.android.euicc.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/privapp-permissions-com.google.android.euicc.xml \
    $(VEGAS26_EXTRA)/permissions/default-permissions-com.google.android.euicc.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/default-permissions/default-permissions-com.google.android.euicc.xml

# MTK IMS permissions, from the stock system-ext-permissions-mediatek.xml
PRODUCT_COPY_FILES += \
    $(VEGAS26_EXTRA)/permissions/privapp-permissions-com.mediatek.ims.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/privapp-permissions-com.mediatek.ims.xml \
    $(VEGAS26_EXTRA)/permissions/privapp-permissions-com.mediatek.telephony.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/privapp-permissions-com.mediatek.telephony.xml

# Keep Android 17 libraries out of the vendor partition, see Android.bp
PRODUCT_PACKAGES += \
    vegas26_vendor_overrides

# Modem files link, see Android.bp
PRODUCT_PACKAGES += \
    vendor_etc_mdota
