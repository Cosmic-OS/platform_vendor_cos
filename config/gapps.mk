# SPDX-FileCopyrightText: Cosmic-OS
# SPDX-License-Identifier: Apache-2.0

# The few Google apps that phones need for Google Play, and for Gemini and Circle to Search. Everything else can be
# installed from Google Play. Our own apps stay: none of these replaces one.
#
# The apps come from vendor/gapps (MindTheGapps). Build with WITH_GMS=false to leave them out.

GAPPS_ARCH ?= arm64

ifeq ($(wildcard vendor/gapps/$(GAPPS_ARCH)/Android.bp),)
    $(error There are no Google apps for $(GAPPS_ARCH) in vendor/gapps. Sync it, or build with WITH_GMS=false)
endif

PRODUCT_SOONG_NAMESPACES += \
    vendor/gapps/$(GAPPS_ARCH) \
    vendor/gapps/common \
    vendor/gapps/overlay

# Google Play and its services
PRODUCT_PACKAGES += \
    com.google.android.gmssystem.prodvic \
    GoogleServicesFramework \
    Phonesky

# Gemini, Circle to Search, and the voices and ears of both
PRODUCT_PACKAGES += \
    SpeechServicesByGoogle \
    Velvet

# Signing in and moving from another phone during setup
PRODUCT_PACKAGES += \
    GooglePartnerSetup \
    GoogleRestore \
    SetupWizard

# Google accounts in our Calendar and Contacts
PRODUCT_PACKAGES += \
    GoogleCalendarSyncAdapter \
    GoogleContactsSyncAdapter

# What apps from Google Play can't bring themselves: the system half of Android Auto and of Google's Phone app, and
# gliding over our keyboard
PRODUCT_PACKAGES += \
    AndroidAutoStub \
    com.google.android.dialer.support \
    com.google.android.dialer.support.xml \
    libjni_latinimegoogle

# Permissions and settings
PRODUCT_PACKAGES += \
    allowed_apex_com.google.android.gmssystem.xml \
    d2d_cable_migration_feature.xml \
    default-permissions-google.xml \
    default-permissions-mtg.xml \
    gapps.rc \
    gms_fsverity_cert.der \
    google.xml \
    google-hiddenapi-package-allowlist.xml \
    privapp-permissions-google-product.xml \
    privapp-permissions-google-system_ext.xml \
    privapp-permissions-mtg.xml \
    sysconfig-mtg.xml \
    GmsOverlay \
    GmsSettingsOverlay \
    GmsSettingsProviderOverlay
