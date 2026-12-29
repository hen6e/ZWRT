# SPDX-License-Identifier: GPL-2.0-only
include $(TOPDIR)/rules.mk

PKG_NAME:=zte-f4607p-bob-caldata
PKG_VERSION:=1
PKG_RELEASE:=1
PKG_LICENSE:=Proprietary
PKG_FILE_DEPENDS:=$(CURDIR)/files

include $(INCLUDE_DIR)/package.mk

define Package/zte-f4607p-bob-caldata
  SECTION:=firmware
  CATEGORY:=Firmware
  TITLE:=ZTE F4607P GN25L95 GPON BOB calibration
  DEPENDS:=+zte-pon-tools
endef

define Package/zte-f4607p-bob-caldata/description
  Factory GN25L95 GPON optical calibration image for ZTE F4607P.
  Installed as a calibrated userspace override for zte-pon-calibrate.
endef

define Build/Compile
	true
endef

define Package/zte-f4607p-bob-caldata/install
	$(INSTALL_DIR) $(1)/etc/zte-pon/bob
	$(INSTALL_DATA) ./files/BOB_GN25L95_GPON.bin \
		$(1)/etc/zte-pon/bob/BOB_GN25L95_GPON.bin
endef

$(eval $(call BuildPackage,zte-f4607p-bob-caldata))
