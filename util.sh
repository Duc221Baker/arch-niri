#!/bin/bash

set -e

sudo pacman -S --needed --noconfirm power-profiles-daemon
sudo systemctl enable --now power-profiles-daemon

sudo pacman -S --needed --noconfirm bluez bluez-utils
sudo pacman -S --needed --noconfirm pacman-contrib

sudo sed -i 's/^#\?SystemMaxUse=.*/SystemMaxUse=300M/' /etc/systemd/journald.conf
sudo sed -i 's/^#\?SystemMaxFileSize=.*/SystemMaxFileSize=100M/' /etc/systemd/journald.conf

sudo systemctl restart systemd-journald
sudo pacman -S --needed --noconfirm cpupower

sudo sed -i 's/^#\?HandlePowerKey=.*/HandlePowerKey=ignore/' /etc/systemd/logind.conf

sudo pacman -S --needed --noconfirm intel-gpu-tools

sudo pacman -S --needed --noconfirm lm_sensors smartmontools
sudo sensors-detect --auto

sudo systemctl enable --now fstrim.timer

sudo pacman -S --needed --noconfirm less wl-clipboard

sudo pacman -S --needed --noconfirm rsync

echo "Success."
