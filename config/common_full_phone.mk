# Inherit mobile full common Cosmic-OS stuff
$(call inherit-product, vendor/cos/config/common_mobile_full.mk)

# Enable support of one-handed mode
PRODUCT_PRODUCT_PROPERTIES += \
    ro.support_one_handed_mode?=true

$(call inherit-product, vendor/cos/config/telephony.mk)
