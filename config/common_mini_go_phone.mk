# Set Cosmic-OS specific identifier for Android Go enabled products
PRODUCT_TYPE := go

# Inherit mini common Cosmic-OS stuff
$(call inherit-product, vendor/cos/config/common_mini_phone.mk)
