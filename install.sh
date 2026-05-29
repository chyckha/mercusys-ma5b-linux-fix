#!/bin/bash
if [[ $EUID -ne 0 ]]; then
   exit 1
fi
KERNEL_VER=$(uname -r)
patch -p1 -d /usr/src/linux-$KERNEL_VER/ < mercusys.patch
make -C /usr/lib/modules/$KERNEL_VER/build M=$(pwd)/drivers/bluetooth modules
mkdir -p /usr/lib/modules/$KERNEL_VER/kernel/drivers/bluetooth/
cp drivers/bluetooth/btusb.ko /usr/lib/modules/$KERNEL_VER/kernel/drivers/bluetooth/btusb.ko
depmod -a
