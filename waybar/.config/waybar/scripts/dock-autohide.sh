#!/usr/bin/env bash
# Show the dock when the pointer touches the bottom edge, close it after the pointer leaves.
# Polls because Waybar can't hide on hover itself. One monitor setup.
dir=$HOME/.config/waybar
exec 9>"${XDG_RUNTIME_DIR:-/tmp}/dock-autohide.lock"
flock -n 9 || exit 0

half=200   # half the width of the zone under the dock, logical pixels
keep=80    # height above the bottom edge that keeps it open
pid=""
away=0

hide() { [[ -n $pid ]] && kill "$pid" 2>/dev/null; pid=""; }
trap hide EXIT
trap exit INT TERM

# Logical centre and bottom edge of the monitor.
read -r cx bottom < <(hyprctl monitors | awk '
    / at / && !w { split($1, m, /[x@]/); w = m[1]; h = m[2]; split($3, o, "x") }
    $1 == "scale:" && !s { s = $2 }
    END { printf "%d %d\n", o[1] + w / s / 2, o[2] + h / s }')

while pos=$(hyprctl cursorpos); do
    x=${pos%,*} y=${pos#*, }
    dx=$(( x - cx )); dx=${dx#-}
    if [[ -z $pid ]]; then
        if (( y >= bottom - 2 && dx <= half )); then
            waybar -c "$dir/dock.jsonc" -s "$dir/dock.css" >/dev/null 2>&1 9>&- &
            pid=$!
            away=0
        fi
    elif (( y >= bottom - keep && dx <= half )); then
        away=0
    elif (( ++away >= 3 )); then
        hide
    fi
    sleep 0.2 9>&-
done
