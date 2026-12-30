#!/usr/bin/env bash
# Turn the auto-hiding dock off, or back on.
pkill -f '^bash .*dock-autohide\.sh' && exit 0
exec "$HOME/.config/waybar/scripts/dock-autohide.sh"
