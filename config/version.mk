# Cosmic-OS version
COS_NUM_VER := 17.0
COS_CODENAME := Halley

# LineageOS version we are based on
PRODUCT_VERSION_MAJOR = 24
PRODUCT_VERSION_MINOR = 2

ifeq ($(COS_VERSION_APPEND_TIME_OF_DAY),true)
    COS_BUILD_DATE := $(shell date -u +%Y%m%d_%H%M%S)
else
    COS_BUILD_DATE := $(shell date -u +%Y%m%d)
endif

# Builds are unofficial unless asked otherwise, in the environment or by the device. Only devices that are listed in
# vendor/ota can be official: their phones are told about updates from there, see its README. These updates only install
# on a build that is signed with the same keys, so a build without keys of its own is never official.
ifneq ($(COS_BUILD_TYPE),OFFICIAL)
    COS_BUILD_TYPE := UNOFFICIAL
else ifeq ($(wildcard vendor/ota/devices/$(COS_BUILD).json),)
    $(error $(COS_BUILD) is not an official device. vendor/ota/README.md says how to make it one, or build without COS_BUILD_TYPE=OFFICIAL)
else ifeq ($(wildcard vendor/cos-priv/keys/keys.mk),)
    $(warning This build is UNOFFICIAL, as there are no keys to sign it with. vendor/ota/README.md says how to make them)
    COS_BUILD_TYPE := UNOFFICIAL
endif

COS_VERSION := $(COS_NUM_VER)-$(COS_CODENAME)-$(COS_BUILD)-$(COS_BUILD_TYPE)-$(COS_BUILD_DATE)

# Cosmic-OS version properties
PRODUCT_PRODUCT_PROPERTIES += \
    ro.cos.version=$(COS_VERSION) \
    ro.cos.build.version=$(COS_NUM_VER) \
    ro.cos.codename=$(COS_CODENAME) \
    ro.cos.releasetype=$(COS_BUILD_TYPE)

# Read by cosmic-sdk, Settings, Updater and backuptool
PRODUCT_PRODUCT_PROPERTIES += \
    ro.lineage.version=$(PRODUCT_VERSION_MAJOR).$(PRODUCT_VERSION_MINOR)-$(COS_BUILD_DATE)-$(COS_BUILD_TYPE)-$(COS_BUILD) \
    ro.lineage.display.version=$(COS_VERSION) \
    ro.lineage.build.version=$(PRODUCT_VERSION_MAJOR).$(PRODUCT_VERSION_MINOR) \
    ro.lineage.releasetype=$(COS_BUILD_TYPE)
