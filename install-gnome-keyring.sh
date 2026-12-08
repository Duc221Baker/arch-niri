#!/bin/bash

set -e

sudo pacman -S --needed gnome-keyring libsecret seahorse

echo "Success. Please reboot to apply changes."
