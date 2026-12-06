#!/bin/sh
# Enables [multilib]
set -eu

if grep -q '^\[multilib\]' /etc/pacman.conf; then
    exit 0
fi

sudo sed -i '/^#\[multilib\]$/,/^#Include/ s/^#//' /etc/pacman.conf
sudo pacman -Syu --noconfirm
