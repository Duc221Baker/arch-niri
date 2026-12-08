#!/bin/bash

set -e

sudo pacman -S --needed noctalia-greeter niri noctalia kitty xwayland-satellite xdg-desktop-portal-gnome xdg-desktop-portal-gtk pipewire wireplumber qt6-multimedia-ffmpeg pipewire-pulse rtkit

# Configure greetd
sudo mkdir -p /etc/greetd

sudo tee /etc/greetd/config.toml > /dev/null <<'EOF'
[terminal]
vt = 1

[default_session]
command = "/usr/bin/noctalia-greeter-session"
user = "greeter"
EOF

# Initialize Noctalia Greeter state
sudo systemd-tmpfiles --create noctalia-greeter.conf
sudo noctalia-greeter-apply-appearance --setup-system

sudo systemctl enable greetd

mkdir -p ~/.config/niri

echo "Success. Configure niri then reboot system."
