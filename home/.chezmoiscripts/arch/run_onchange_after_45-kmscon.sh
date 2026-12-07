#!/bin/sh
# kmscon on tty2-6; tty1 keeps getty (startx needs a real VT)
set -eu

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

cat >"$tmp/kmscon.conf" <<'EOF'
hwaccel
font-name=JetBrains Mono
xkb-layout=tr
EOF

sudo install -D -o root -g root -m 0644 "$tmp/kmscon.conf" /etc/kmscon/kmscon.conf

# logind starts autovt@ on VT switch; getty@tty1 stays enabled
sudo ln -sf /usr/lib/systemd/system/kmsconvt@.service /etc/systemd/system/autovt@.service
sudo systemctl daemon-reload
