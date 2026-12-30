#!/usr/bin/env bash
# dock.sh status CLASS          -> Waybar JSON: active, running or neither
# dock.sh open CLASS COMMAND... -> focus the app's window, or start it
mode=$1 class=$2
shift 2

has_window() { hyprctl clients | grep -qxF $'\t'"class: $class"; }

case $mode in
    status)
        state=""
        if hyprctl activewindow | grep -qxF $'\t'"class: $class"; then
            state=active
        elif has_window; then
            state=running
        fi
        printf '{"text":" ","class":"%s"}\n' "$state"
        ;;
    open)
        if has_window; then
            hyprctl dispatch "hl.dsp.focus({ window = 'class:^$class\$' })" >/dev/null
        else
            "$@" >/dev/null 2>&1 &
        fi
        ;;
esac
