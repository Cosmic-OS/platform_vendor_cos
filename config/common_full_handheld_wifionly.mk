# Inherit tablet full common wifi-only Cosmic-OS stuff
$(call inherit-product, vendor/cos/config/common_full_tablet_wifionly.mk)

# Inherit common handheld Cosmic-OS stuff
$(call inherit-product, vendor/cos/config/common_handheld.mk)
