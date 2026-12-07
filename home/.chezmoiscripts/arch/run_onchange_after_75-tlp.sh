#!/bin/sh
set -eu

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

cat >"$tmp/battery.conf" <<'EOF'
# managed by chezmoi
START_CHARGE_THRESH_BAT0=75
STOP_CHARGE_THRESH_BAT0=80
EOF

sudo install -D -o root -g root -m 0644 "$tmp/battery.conf" /etc/tlp.d/10-battery.conf

# Conflicts with TLP's radio switching
sudo systemctl mask systemd-rfkill.service systemd-rfkill.socket
sudo systemctl enable tlp.service
sudo tlp start
