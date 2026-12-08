#!/bin/bash

set -e

yay -S cloudflare-warp-bin

sudo systemctl start warp-svc

systemctl --user start warp-taskbar

echo "Success."
