# Inherit common Cosmic-OS stuff
$(call inherit-product, vendor/cos/config/common.mk)

SYSTEM_OPTIMIZE_JAVA := false

# Inherit Cosmic-OS car device tree
$(call inherit-product, device/cosmic/car/lineage_car.mk)
