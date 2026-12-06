#!/bin/sh
# Set login shell to `zsh`
set -eu

user=$(id -un)
if [ "$(getent passwd "$user" | cut -d: -f7)" = /usr/bin/zsh ]; then
    exit 0
fi

sudo usermod --shell /usr/bin/zsh "$user"
