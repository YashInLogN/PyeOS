#!/bin/sh

set -e

ROOT=build/initramfs

rm -rf $ROOT

mkdir -p $ROOT/bin $ROOT/proc $ROOT/sys $ROOT/dev

cp /bin/busybox $ROOT/bin/busybox

cp scripts/init $ROOT/init
chmod +x $ROOT/init

(cd $ROOT && find . | cpio -o -H newc --quiet | gzip) > build/initramfs.cpio.gz

echo "build build/initramfs.cpio.gz"
