# Inherit common mobile Cosmic-OS stuff
$(call inherit-product, vendor/cos/config/common.mk)

# Include AOSP audio files
$(call inherit-product-if-exists, frameworks/base/data/sounds/AudioPackage14.mk)
include vendor/cos/config/aosp_audio.mk

# Include Cosmic-OS audio files
include vendor/cos/config/cos_audio.mk
$(call inherit-product, vendor/cos/audio/audio.mk)

# Default notification/alarm sounds
PRODUCT_PRODUCT_PROPERTIES += \
    ro.config.notification_sound=Argon.ogg \
    ro.config.alarm_alert=Hassium.ogg

# Apps
PRODUCT_PACKAGES += \
    AvatarPicker \
    Backgrounds \
    Canvas \
    Gallery \
    LatinIME

ifeq ($(PRODUCT_TYPE), go)
PRODUCT_PACKAGES += \
    Launcher3QuickStepGo

PRODUCT_DEXPREOPT_SPEED_APPS += \
    Launcher3QuickStepGo
else
PRODUCT_PACKAGES += \
    Launcher3QuickStep

PRODUCT_DEXPREOPT_SPEED_APPS += \
    Launcher3QuickStep
endif

PRODUCT_PACKAGES += \
    Launcher3Overlay

# Lock screen
PRODUCT_PACKAGES += \
    cosmic_scenes

# Charger
PRODUCT_PACKAGES += \
    charger_res_images

ifneq ($(WITH_COS_CHARGER),false)
PRODUCT_PACKAGES += \
    cos_charger_animation \
    cos_charger_animation_vendor
endif

# Credential storage
PRODUCT_PACKAGES += \
    android.software.credentials.prebuilt.xml

# Freeform window management
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.software.freeform_window_management.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/android.software.freeform_window_management.xml

# Legal
PRODUCT_PRODUCT_PROPERTIES += \
    ro.lineagelegal.url=https://github.com/Cosmic-OS

# Media
PRODUCT_PRODUCT_PROPERTIES += \
    media.recorder.show_manufacturer_and_model=true

# SystemUI plugins
PRODUCT_PACKAGES += \
    QuickAccessWallet

# TextClassifier
PRODUCT_PACKAGES += \
    libtextclassifier_annotator_en_model \
    libtextclassifier_annotator_universal_model \
    libtextclassifier_actions_suggestions_universal_model \
    libtextclassifier_lang_id_model

PRODUCT_ARTIFACT_PATH_REQUIREMENT_ALLOWED_LIST += \
    system/etc/textclassifier/actions_suggestions.universal.model \
    system/etc/textclassifier/lang_id.model \
    system/etc/textclassifier/textclassifier.en.model \
    system/etc/textclassifier/textclassifier.universal.model

# Themes
PRODUCT_PACKAGES += \
    LineageBlackTheme \
    ThemePicker \
    ThemesStub

# Wi-Fi Display
ifneq ($(TARGET_PROVIDES_WFD),true)
$(call inherit-product, hardware/cosmic/wfd/wfd.mk)
endif
