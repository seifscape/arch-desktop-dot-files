#!/usr/bin/env bash
# Streams the bell for Waybar from swaync: outline when empty, dot when there are
# notifications, sleeping bell while Do Not Disturb is on.
swaync-client -swb | while read -r line; do
    count=$(jq -r '.text' <<<"$line")
    case $(jq -r '.alt' <<<"$line") in
        dnd*) icon=󰂠 class=paused tip="Do Not Disturb · $count" ;;
        *notification) icon=󰅸 class=unread tip="$count notifications" ;;
        *) icon=󰂜 class=on tip="No notifications" ;;
    esac
    printf '{"text":"%s","class":"%s","tooltip":"%s"}\n' "$icon" "$class" "$tip"
done
