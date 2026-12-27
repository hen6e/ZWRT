# SPDX-License-Identifier: GPL-2.0-only
#
# ZTE ZXHN F4607P / F7607P (ZX279132, vid=15) RAM-boot bring-up profile.
#
# The OEM U-Boot recognizes the ZX279132 64-bit FIT configuration conf@132SG.
# No flash image is produced: this profile exists to build an initramfs.itb that
# can be loaded with OEM `xmodem 0x88000000` (or TFTP when a link is available)
# and started with `bootm 0x88000000#conf@132SG`.

define Build/f4607p-cmdline
	$(STAGING_DIR_HOST)/bin/python3 \
		$(TOPDIR)/target/linux/zte/mkfw/f4607p-patch-cmdline.py \
		"$@" "$@.new"
	mv "$@.new" "$@"
endef

define Device/zte_f4607p
  DEVICE_VENDOR := ZTE
  DEVICE_MODEL := ZXHN F4607P
  BOARD_NAME := zte_f4607p
  DEVICE_DTS_DIR := $(DTS_DIR)/zte
  DEVICE_DTS := zx279132-zte-f4607p
  DEVICE_DTS_CONFIG := conf@132SG
  KERNEL_NAME := Image
  KERNEL_INITRAMFS = kernel-bin | f4607p-cmdline | gzip | fit-64bit gzip $$(KDIR)/image-$$(firstword $$(DEVICE_DTS)).dtb with-initrd
  KERNEL = kernel-bin | f4607p-cmdline | gzip | fit-64bit gzip $$(KDIR)/image-$$(firstword $$(DEVICE_DTS)).dtb
  SUPPORTED_DEVICES := zte,f4607p zte,zxhn-f4607p zte,f7607p zte,zxhn-f7607p

  # Keep the first bring-up initramfs small enough for serial XMODEM.  The
  # target's hardware-acceleration and LuCI defaults can be re-enabled once
  # the console boot path is verified.
  DEVICE_PACKAGES := \
	-kmod-zte-npu -kmod-npu-tun -kmod-zte-fnoffload \
	-zte-core -zte-client-limits -zte-wan-ports \
	-kmod-nf-flow -kmod-nft-offload -kmod-nft-compat \
	-kmod-ipt-core -kmod-ipt-conntrack -kmod-ipt-conntrack-extra \
	-kmod-ipt-ipopt -kmod-ipt-ipset -kmod-nf-nat6 \
	-kmod-ip6-tunnel -kmod-sit -kmod-ipip -kmod-gre -kmod-gre6 \
	-kmod-wireguard -kmod-vxlan -ds-lite -6in4 -6rd -gre \
	-wireguard-tools -luci-proto-ipv6 -luci-proto-wireguard \
	-luci-proto-gre -ethtool -kmod-inet-diag -kmod-tcp-bbr \
	-kmod-ipsec -kmod-ipsec4 -kmod-ipsec6 -kmod-xfrm-interface \
	-kmod-nft-xfrm -xfrm -luci-proto-xfrm -kmod-tls -kmod-dm \
	-kmod-crypto-essiv -kmod-macsec -kmod-crypto-aead \
	-kmod-crypto-authenc -kmod-crypto-cbc -kmod-crypto-ccm \
	-kmod-crypto-cmac -kmod-crypto-ctr -kmod-crypto-des \
	-kmod-crypto-ecb -kmod-crypto-echainiv -kmod-crypto-gcm \
	-kmod-crypto-hmac -kmod-crypto-md5 -kmod-crypto-seqiv \
	-kmod-crypto-sha1 -kmod-crypto-sha256 -kmod-crypto-sha512 \
	-kmod-crypto-user -zx-sec-ctl -libopenssl-conf \
	-libopenssl-devcrypto -openssl-util -autocore -cpufreq \
	-luci-app-cpufreq -luci-i18n-cpufreq-zh-cn

  # RAM-only until console boot, flash persistence and rollback are verified.
  IMAGES :=
endef
TARGET_DEVICES += zte_f4607p
