# SPDX-License-Identifier: GPL-2.0-only
#
# ZTE ZXHN F4607P / F7607P (ZX279132, vid=15) RAM-boot bring-up profile.
#
# The board DTS follows the ZX279132 G7615 network topology and inherits the
# normal ZTE PON/NPPT/direct-GE userspace package set.  The OEM U-Boot uses the
# ZX279132 64-bit FIT configuration conf@132SG.  No kernel command-line,
# NUMA, or CMA override is applied by this profile.
#
# Only initramfs.itb is produced until flash persistence and rollback are
# verified.  Load it from OEM U-Boot with TFTP or XMODEM into RAM and boot it
# with `bootm 0x88000000#conf@132SG`.

define Device/zte_f4607p
  $(Device/zte-xgpon-onu-nand-ubi)
  BOARD_NAME := zte_f4607p
  DEVICE_VENDOR := ZTE
  DEVICE_MODEL := ZXHN F4607P
  DEVICE_DTS := zx279132-zte-f4607p
  DEVICE_DTS_CONFIG := conf@132SG
  KERNEL_INITRAMFS = kernel-bin | gzip | fit-64bit gzip $$(KDIR)/image-$$(firstword $$(DEVICE_DTS)).dtb with-initrd
  KERNEL = kernel-bin | gzip | fit-64bit gzip $$(KDIR)/image-$$(firstword $$(DEVICE_DTS)).dtb
  # Wired/PON bring-up, panel LEDs and physical keys only; no Wi-Fi stack.
  DEVICE_PACKAGES += \
	kmod-leds-zx279133-sr \
	zte-f4607p-bob-caldata
  SUPPORTED_DEVICES := zte,f4607p zte,zxhn-f4607p zte,f7607p zte,zxhn-f7607p

  # RAM-only until flash persistence and rollback are verified on hardware.
  IMAGES :=
endef
TARGET_DEVICES += zte_f4607p
