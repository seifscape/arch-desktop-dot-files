#!/usr/bin/env bash
# Music player on the special:music workspace (SUPER+SHIFT+A). First press starts a
# ghostty (title "cliamp", sent to that workspace by the cliamp-floating rule in
# hyprwizrd.lua); after that the key just shows and hides it, instead of stacking
# another silent cliamp window on every press.
if hyprctl clients | grep -q 'title: cliamp'; then
    hyprctl dispatch 'hl.dsp.workspace.toggle_special("music")' >/dev/null
else
    # Not silent in the rule, so the new window lands on a visible special:music.
    ghostty --title=cliamp --window-width=111 --window-height=30 -e cliamp 'https://www.youtube.com/watch?v=or047P2NOjc&list=RDor047P2NOjc&start_radio=1' >/dev/null 2>&1 &
fi
