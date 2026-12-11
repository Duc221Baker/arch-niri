#!/bin/bash

set -e

sudo pacman -S --needed wireless-regdb

# Enable wireless regdom VN
sudo sed -i 's/^#WIRELESS_REGDOM="VN"/WIRELESS_REGDOM="VN"/' /etc/conf.d/wireless-regdom
