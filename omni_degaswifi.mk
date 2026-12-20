$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base.mk)

# TWRP/Omni common config
$(call inherit-product-if-exists, vendor/omni/config/common.mk)
$(call inherit-product-if-exists, vendor/twrp/config/common.mk)

PRODUCT_NAME := omni_degaswifi
PRODUCT_DEVICE := degaswifi
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-T230NU
PRODUCT_MANUFACTURER := samsung
PRODUCT_RELEASE_NAME := degaswifi

PRODUCT_DEFAULT_PROPERTY_OVERRIDES += \
    ro.secure=0 \
    ro.adb.secure=0 \
    ro.debuggable=1 \
    persist.sys.usb.config=adb
