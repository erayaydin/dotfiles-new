#!/bin/sh
# TLP (installed by 10-packages): battery care, power profiles
set -eu

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

cat >"$tmp/battery.conf" <<'EOF'
# managed by chezmoi
START_CHARGE_THRESH_BAT0=75
STOP_CHARGE_THRESH_BAT0=80
EOF

cat >"$tmp/profiles.conf" <<'EOF'
# managed by chezmoi
# Performance profile (AC): full speed
CPU_ENERGY_PERF_POLICY_ON_PRF=performance
CPU_HWP_DYN_BOOST_ON_PRF=1
EOF

sudo install -D -o root -g root -m 0644 "$tmp/battery.conf" /etc/tlp.d/10-battery.conf
sudo install -D -o root -g root -m 0644 "$tmp/profiles.conf" /etc/tlp.d/20-profiles.conf

# Conflicts with TLP's radio switching (ArchWiki)
sudo systemctl mask systemd-rfkill.service systemd-rfkill.socket

# tlpctl: profiles without root; before tlp start, which checks for it
sudo systemctl enable --now tlp-pd.service
sudo systemctl enable tlp.service
sudo tlp start
