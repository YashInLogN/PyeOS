#!/bin/sh

qemu-system-aarch64 \
	-M virt -cpu max -m 512 -nographic \
	-kernel build/Image \
	-initrd build/initramfs.cpio.gz \
	-append "console=ttyAMA0 rdinit=/init"
