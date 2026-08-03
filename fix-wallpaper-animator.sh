#!/bin/bash

while true; do
    if wmctrl -lx | grep -q wallpaper-gtk-helper; then
        wmctrl -lx | awk '/nemo-desktop/ {print $1}' | while read -r win; do
            xdotool windowraise "$win" >/dev/null 2>&1
            wmctrl -i -r "$win" -b add,above >/dev/null 2>&1
        done

        sleep 1
    else
        sleep 5
    fi
done
