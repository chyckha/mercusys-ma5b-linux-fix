# Mercusys MA5B Bluetooth Fix

patch for ID 0x2c4e:0x0115.

## compatibility
works with linux,zen,lts

## installation on arch 
1. install headers (run one of these based on your kernel):
   sudo pacman -S linux-headers
   sudo pacman -S linux-zen-headers
   sudo pacman -S linux-lts-headers
2. run script:
   sudo ./install.sh
3. re-plug device.
