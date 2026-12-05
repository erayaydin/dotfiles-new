#!/usr/bin/env bash
set -euo pipefail

sudo tee /etc/zsh/zshenv >/dev/null <<'EOF'
# /etc/zsh/zshenv: managed by chezmoi
# Users with ~/.local/etc/zsh keep their zsh config there instead of in $HOME.
if [[ -d "$HOME/.local/etc/zsh" ]]; then
    export XDG_CONFIG_HOME="$HOME/.local/etc"
    export ZDOTDIR="$XDG_CONFIG_HOME/zsh"
fi
EOF
