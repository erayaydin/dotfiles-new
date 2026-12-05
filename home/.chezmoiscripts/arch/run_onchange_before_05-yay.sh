#!/usr/bin/env bash
# Installs yay
set -euo pipefail

command -v yay >/dev/null && exit 0

sudo pacman -S --needed --noconfirm git base-devel
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
git clone https://aur.archlinux.org/yay-bin.git "$tmp/yay-bin"
(cd "$tmp/yay-bin" && makepkg -si --noconfirm)
