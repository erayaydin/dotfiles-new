# shellcheck shell=sh
# External only: main + side monitor, built-in panel off

if [ "$EXTERNAL_ONLY" = "1" ]; then
    xrandr --output DP-1 --mode 2560x1440 --rate 60 --primary \
        --output DP-4 --mode 1920x1080 --right-of DP-1 \
        --output eDP-1 --off
fi
