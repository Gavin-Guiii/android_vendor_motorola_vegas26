# vegas26 proprietary files, from the stock W1WEOS36.48-22-3-3-4-7 images.
# Included by device/motorola/vegas26/device.mk.

VEGAS26_PROPRIETARY := vendor/motorola/vegas26/proprietary

# Moto camera
PRODUCT_PACKAGES += \
    MotCamera5

PRODUCT_COPY_FILES += \
    $(VEGAS26_PROPRIETARY)/product/framework/com.motorola.motosignature.jar:$(TARGET_COPY_OUT_PRODUCT)/framework/com.motorola.motosignature.jar \
    $(VEGAS26_PROPRIETARY)/product/etc/permissions/com.motorola.motosignature.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/com.motorola.motosignature.xml \
    $(VEGAS26_PROPRIETARY)/product/etc/permissions/privapp-permissions-com.motorola.camera5.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/privapp-permissions-com.motorola.camera5.xml \
    $(VEGAS26_PROPRIETARY)/product/etc/permissions/com.motorola.camera5.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/com.motorola.camera5.xml \
    $(VEGAS26_PROPRIETARY)/product/etc/permissions/com.motorola.camera5.vegas.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/com.motorola.camera5.vegas.xml \
    $(VEGAS26_PROPRIETARY)/product/etc/sysconfig/hiddenapi-whitelist-com.motorola.camera5.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/sysconfig/hiddenapi-whitelist-com.motorola.camera5.xml

# The camera picks its config (assets/mcf_config_vegas) by
# ro.product.device.canonical, set in the stock product build.prop.
PRODUCT_PRODUCT_PROPERTIES += \
    ro.product.device.canonical=vegas


# Google apps, optional (MindTheGapps, branch cinnamonbun, in vendor/gapps;
# see the local manifest in the device README). Not needed by the eSIM app
# (EuiccGoogle, below). Android Auto needs GMS and a preinstalled AndroidAutoStub.
$(call inherit-product-if-exists, vendor/gapps/arm64/arm64-vendor.mk)

# Google eSIM LPA. The euicc feature is declared by the stock vendor.
PRODUCT_PACKAGES += \
    EuiccGoogle

PRODUCT_COPY_FILES += \
    $(VEGAS26_PROPRIETARY)/product/etc/permissions/privapp-permissions-com.google.android.euicc.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/privapp-permissions-com.google.android.euicc.xml \
    $(VEGAS26_PROPRIETARY)/product/etc/default-permissions/default-permissions-com.google.android.euicc.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/default-permissions/default-permissions-com.google.android.euicc.xml

# MTK IMS (VoLTE / VoWiFi): stock ImsService and dependencies, see Android.bp
PRODUCT_PACKAGES += \
    ImsService \
    MtkTelephonyAssist \
    mediatek-ims-base \
    libmtk_vt_wrapper \
    vendor.mediatek.hardware.videotelephony@1.0 \
    vendor.mediatek.hardware.videotelephony-V1-ndk \
    libvcodec_cap \
    libvcodec_capenc

PRODUCT_BOOT_JARS += \
    system_ext:mediatek-ims-base

PRODUCT_COPY_FILES += \
    $(VEGAS26_PROPRIETARY)/system_ext/etc/permissions/privapp-permissions-com.mediatek.ims.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/privapp-permissions-com.mediatek.ims.xml \
    $(VEGAS26_PROPRIETARY)/system_ext/etc/permissions/privapp-permissions-com.mediatek.telephony.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/privapp-permissions-com.mediatek.telephony.xml \
    $(VEGAS26_PROPRIETARY)/system_ext/etc/sysconfig/com.mediatek.ims.config.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/sysconfig/com.mediatek.ims.config.xml
