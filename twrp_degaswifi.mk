# Inherit from common AOSP config
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_minimal.mk)

# Inherit TWRP common config
$(call inherit-product-if-exists, vendor/twrp/config/common.mk)
$(call inherit-product-if-exists, vendor/omni/config/common.mk)

PRODUCT_NAME := twrp_degaswifi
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
