#!/bin/bash

set -e

sudo pacman -S --needed keyd

sudo mkdir -p /etc/keyd
sudo tee /etc/keyd/default.conf > /dev/null << 'EOF'
[ids]
*

[main]
capslock = layer(hyper)

[hyper:C-A-S-M]
EOF

sudo mkdir -p /etc/libinput

sudo tee /etc/libinput/local-overrides.quirks > /dev/null << 'EOF'
[Serial Keyboards]
MatchUdevType=keyboard
MatchName=keyd*keyboard
AttrKeyboardIntegration=internal
EOF

sudo systemctl enable --now keyd

echo "Success."
