# Inherit tablet full common wifi-only Lineage stuff
$(call inherit-product, vendor/lineage/config/common_full_tablet_wifionly.mk)

# Inherit common handheld Lineage stuff
$(call inherit-product, vendor/lineage/config/common_handheld.mk)
