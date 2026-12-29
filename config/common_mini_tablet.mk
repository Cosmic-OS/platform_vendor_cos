# Inherit mobile mini common Lineage stuff
$(call inherit-product, vendor/cos/config/common_mobile_mini.mk)

# Inherit tablet common Lineage stuff
$(call inherit-product, vendor/cos/config/tablet.mk)

$(call inherit-product, vendor/cos/config/telephony.mk)
