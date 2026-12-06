#!/bin/sh

pkill -x polybar
while pgrep -u "$(id -u)" -x polybar >/dev/null; do
    sleep 0.2
done

for monitor in $(polybar --list-monitors | cut -d: -f1); do
    MONITOR=$monitor polybar -c "$XDG_CONFIG_HOME/polybar/config.ini" top &
done
