# Set Cosmic-OS specific identifier for Android Go enabled products
PRODUCT_TYPE := go

# Inherit full common Cosmic-OS stuff
$(call inherit-product, vendor/cos/config/common_full_phone.mk)
