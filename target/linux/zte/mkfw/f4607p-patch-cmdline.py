#!/usr/bin/env python3
"""Disable CMA for the F4607P bring-up kernel without changing other boards.

The ZTE target compiles CONFIG_CMDLINE into the kernel with
CONFIG_CMDLINE_FORCE=y, so FIT and U-Boot bootargs cannot disable CMA.  On the
F4607P's 512 MiB RAM layout the default 32 MiB early CMA reservation makes
folio_pgdat() return NULL during the first userspace allocations.  Replace the
unused pci=pcie_bus_safe token in the built-in cmdline, in place and at the same
length, with numa=off cma=0.  Only the first occurrence (the kernel .rodata
command line) is changed; the second copy is file data inside the initramfs.
"""

import sys
from pathlib import Path


def main() -> None:
    source, output = map(Path, sys.argv[1:3])
    image = bytearray(source.read_bytes())
    token = b"pci=pcie_bus_safe"
    replacement = b"numa=off cma=0"
    marker = b"rootwait " + token + b"\0"
    marker_offset = image.find(marker)
    if marker_offset < 0:
        raise SystemExit("F4607P built-in command line marker not found")
    offset = marker_offset + len(b"rootwait ")
    image[offset:offset + len(token)] = replacement + b" " * (len(token) - len(replacement))
    output.write_bytes(image)


if __name__ == "__main__":
    main()
