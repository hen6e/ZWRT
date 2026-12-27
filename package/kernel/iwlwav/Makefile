# SPDX-License-Identifier: GPL-2.0-only
#
# MaxLinear (formerly Intel/Lantiq) WAV600 series PCIe Wi-Fi driver.
# WAV654 exposes PCI ID 8086:09d0 and is the Wi-Fi 6 2+2 chip on ZTE F4607P.

include $(TOPDIR)/rules.mk

PKG_NAME:=iwlwav
PKG_VERSION:=2026.12.21
PKG_RELEASE:=9

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://codeload.github.com/RolandoMagico/iwlwav/tar.gz/v$(PKG_VERSION)?
PKG_HASH:=a542081fcc98491d4b2f0d1927a48f1f882220613b2219db1ccd44937ba0b359

PKG_LICENSE:=GPL-2.0-only OR BSD-2-Clause
PKG_LICENSE_FILES:=LICENSE
PKG_BUILD_PARALLEL:=1

STAMP_CONFIGURED_DEPENDS := $(STAGING_DIR)/usr/include/mac80211-backport/backport/autoconf.h

include $(INCLUDE_DIR)/kernel.mk
include $(INCLUDE_DIR)/package.mk

define KernelPackage/iwlwav
  SUBMENU:=Wireless Drivers
  TITLE:=MaxLinear WAV600/WAV654 PCIe Wi-Fi driver
  DEPENDS:=@PCI_SUPPORT +kmod-mac80211 +@DRIVER_11AC_SUPPORT +@DRIVER_11AX_SUPPORT
  FILES:= \
	$(PKG_BUILD_DIR)/tools/mtlkroot/mtlkroot.ko \
	$(PKG_BUILD_DIR)/mtlk.ko
  AUTOLOAD:=$(call AutoProbe,mtlkroot mtlk)
endef

define KernelPackage/iwlwav/description
 The MaxLinear/Intel WAV600 series PCIe Wi-Fi 6 driver, including WAV654
 (PCI ID 8086:09d0), ported to upstream mac80211/cfg80211. Firmware and
 per-board calibration data are supplied separately.
endef

# Same vendor Kconfig options used by the upstream OpenWrt port.  DirectConnect
# is intentionally off so packets use Linux's normal network stack.  On arm64,
# the backports UAPI include shadows the kernel compat event definitions, so
# provide the two 32-bit-compat layout sizes used by iw_handler.h.
IWLWAV_CFLAGS := \
	-DCPTCFG_IWLWAV_MODULE=1 \
	-DCPTCFG_IWLWAV_BUS_PCI_PCIE=1 \
	-DCPTCFG_IWLWAV_GEN6_USE_LEGACY_INT=1 \
	-DCPTCFG_IWLWAV_EEPROM_SUPPORT=1 \
	-DCPTCFG_IWLWAV_USE_GENL=1 \
	-DCPTCFG_IWLWAV_RT_LOGGER_FUNCTIONS=1 \
	-DCPTCFG_IWLWAV_MAX_DLEVEL=1 \
	-DCPTCFG_IWLWAV_TXMM_HISTORY_LENGTH=0 \
	-DCPTCFG_IWLWAV_TRACER_HISTORY_LENGTH=0 \
	-DCPTCFG_IWLWAV_AVM_HE160_NSS_FIX_TO_TWO=1 \
	-DIW_EV_COMPAT_LCP_LEN=4 \
	-DIW_EV_COMPAT_POINT_LEN=8

NOSTDINC_FLAGS := \
	$(KERNEL_NOSTDINC_FLAGS) \
	-I$(STAGING_DIR)/usr/include/mac80211-backport/uapi \
	-I$(STAGING_DIR)/usr/include/mac80211-backport \
	-I$(STAGING_DIR)/usr/include/mac80211/uapi \
	-I$(STAGING_DIR)/usr/include/mac80211 \
	-include backport/autoconf.h \
	-include backport/backport.h \
	$(IWLWAV_CFLAGS)

define Build/Compile
	+$(KERNEL_MAKE) $(PKG_JOBS) \
		M="$(PKG_BUILD_DIR)" \
		NOSTDINC_FLAGS="$(NOSTDINC_FLAGS)" \
		CPTCFG_IWLWAV=m \
		modules
endef

$(eval $(call KernelPackage,iwlwav))
