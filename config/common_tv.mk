# Inherit common Cosmic-OS stuff
$(call inherit-product, vendor/cos/config/common.mk)

# Include AOSP audio files
$(call inherit-product-if-exists, frameworks/base/data/sounds/AudioTv.mk)

# Inherit Cosmic-OS atv device tree
$(call inherit-product, device/cosmic/atv/lineage_atv.mk)

# AOSP packages
PRODUCT_PACKAGES += \
    LeanbackIME

# Cosmic-OS packages
PRODUCT_PACKAGES += \
    Catapult \
    LineageCustomizer

PRODUCT_PACKAGE_OVERLAYS += vendor/cos/overlay/tv
