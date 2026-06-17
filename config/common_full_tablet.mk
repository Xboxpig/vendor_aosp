# Telephony (cellular tablet)
# Backported for PixelOS 12: PixelOS 13 ships this file but the 12 branch only
# provides common_full_tablet_wifionly.mk. TB-8703N has an LTE modem, so it needs
# the telephony-enabled tablet config.

# World APN list
PRODUCT_PACKAGES += \
    apns-conf.xml

# Telephony packages
PRODUCT_PACKAGES += \
    Stk

# Tethering - allow without requiring a provisioning app
# (for devices that check this)
PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    net.tethering.noprovisioning=true

# Inherit full common PixelExperience stuff
$(call inherit-product, vendor/aosp/config/common_full.mk)
