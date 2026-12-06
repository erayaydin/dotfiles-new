#!/bin/sh
# Copies environment.d into launchd, so apps started from the GUI get the same
# variables as shells.
set -eu

for conf in "$HOME"/.local/etc/environment.d/*.conf; do
    set -a
    # shellcheck source=/dev/null
    . "$conf"
    set +a
    grep -E '^[A-Za-z_][A-Za-z0-9_]*=' "$conf" | cut -d= -f1 | while read -r name; do
        launchctl setenv "$name" "$(printenv "$name")"
    done
done
