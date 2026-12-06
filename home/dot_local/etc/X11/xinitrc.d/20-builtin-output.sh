# shellcheck shell=sh
# Built-in panel, off in external-only sessions

if [ "$EXTERNAL_ONLY" != "1" ]; then
    xrandr --output eDP-1 --mode 2560x1600 --rate 165
fi
