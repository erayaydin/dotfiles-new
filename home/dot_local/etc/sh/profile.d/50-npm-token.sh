# shellcheck shell=sh
# GitHub Packages read token

if [ -r "$XDG_STATE_HOME/npm/github-packages-read" ]; then
    NODE_AUTH_TOKEN=$(cat "$XDG_STATE_HOME/npm/github-packages-read")
    export NODE_AUTH_TOKEN
fi
