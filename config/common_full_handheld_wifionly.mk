# Inherit tablet full common wifi-only Lineage stuff
$(call inherit-product, vendor/cos/config/common_full_tablet_wifionly.mk)

# Inherit common handheld Lineage stuff
$(call inherit-product, vendor/cos/config/common_handheld.mk)
