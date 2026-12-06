#
# SPDX-FileCopyrightText: 2026 Langsdorff
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := device/samsung/a13

# Inherit from the common tree
$(call inherit-product, device/samsung/s5e3830-common/common.mk)

# Prebuilt kernel
PRODUCT_COPY_FILES += \
    kernel/samsung/a13/kernel:kernel

# Audio - Effects - SoundBooster
$(call soong_config_set,samsungAudioVars,soundbooster_dsp_library,//vendor/samsung/a13:lib_SoundBooster_ver1100)

# Fingerprint
PRODUCT_PACKAGES += \
    android.hardware.biometrics.fingerprint-service.samsung32

# Overlays
PRODUCT_PACKAGES += \
    FrameworkResOverlayA13

PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/fstab.s5e3830:$(TARGET_COPY_OUT_VENDOR)/etc/fstab.s5e3830 \
    $(LOCAL_PATH)/fstab.s5e3830:$(TARGET_COPY_OUT_RAMDISK)/fstab.s5e3830 \
    $(LOCAL_PATH)/fstab.s5e3830:$(TARGET_COPY_OUT_RAMDISK)/first_stage_ramdisk/fstab.s5e3830

# Touch, grip and sensorhub firmware, requested before /vendor is mounted
PRODUCT_COPY_FILES += \
    $(foreach f,abov/a96t396_a13_main.bin sensorhub/shub_nacho_a13.bin tsp_himax/hx83112f_a13.bin tsp_novatek/nt36672_a13_csot.bin tsp_novatek/nt36672_a13_csot_mp.bin tsp_novatek/nt36672_a13_tianma.bin tsp_novatek/nt36672_a13_tianma_mp.bin tsp_ovt/td4375_a13_boe.bin,\
        vendor/samsung/a13/proprietary/vendor/firmware/$(f):$(TARGET_COPY_OUT_RAMDISK)/lib/firmware/$(f) \
        vendor/samsung/a13/proprietary/vendor/firmware/$(f):$(TARGET_COPY_OUT_RECOVERY)/root/lib/firmware/$(f))

# NXP NFC from the A13 stock vendor
PRODUCT_PACKAGES += \
    android.hardware.nfc-service.nxp-samsung \
    android.hardware.nfc@1.0.vendor \
    android.hardware.nfc@1.1.vendor \
    android.hardware.nfc@1.2.vendor \
    android.hardware.nfc-V1-ndk.vendor \
    libhardware_legacy.vendor

PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)/nfc/nxp

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/nfc/com.nxp.mifare.xml:$(TARGET_COPY_OUT_ODM)/etc/permissions/com.nxp.mifare.xml

# keep the thermal hal alive if init fails, the failing step shows up in logcat
PRODUCT_VENDOR_PROPERTIES += \
    vendor.disable.thermalhal.control=1

# Prune embedded kernel build-tools/mkbootimg Android.bp files and sibling a12s trees from Soong/Kati
PRODUCT_SOURCE_ROOT_DIRS += \
    -kernel/samsung/a13 \
    -device/samsung/a12s \
    -device/samsung/a12s-common \
    -vendor/samsung/a12s \
    -vendor/samsung/a12s-common

# Device overlays
DEVICE_PACKAGE_OVERLAYS += $(LOCAL_PATH)/overlay

# Consistent release signing keys (stored under vendor/lineage-priv/keys)
PRODUCT_DEFAULT_DEV_CERTIFICATE := vendor/lineage-priv/keys/releasekey
PRODUCT_EXTRA_RECOVERY_KEYS := vendor/lineage-priv/keys/releasekey
PRODUCT_MAINLINE_SEPOLICY_DEV_CERTIFICATES := vendor/lineage-priv/keys
PRODUCT_MAINLINE_BLUETOOTH_SEPOLICY_DEV_CERTIFICATES := vendor/lineage-priv/keys
PRODUCT_OTACERT := vendor/lineage-priv/keys/releasekey.x509.pem

$(call inherit-product, vendor/samsung/a13/a13-vendor.mk)
