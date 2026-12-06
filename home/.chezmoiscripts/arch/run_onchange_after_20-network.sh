#!/usr/bin/env bash
set -euo pipefail

sudo tee /etc/iwd/main.conf >/dev/null <<'EOF'
# managed by chezmoi
[General]
EnableNetworkConfiguration=false
EOF

sudo tee /etc/systemd/network/20-wired.network >/dev/null <<'EOF'
# managed by chezmoi
[Match]
Name=en* eth*

[Link]
RequiredForOnline=no

[Network]
DHCP=yes

[DHCPv4]
RouteMetric=100

[IPv6AcceptRA]
RouteMetric=100
EOF

sudo tee /etc/systemd/network/25-wireless.network >/dev/null <<'EOF'
# managed by chezmoi
[Match]
Type=wlan

[Network]
DHCP=yes
# keep the address while client roams between access points
IgnoreCarrierLoss=3s

[DHCPv4]
RouteMetric=600

[IPv6AcceptRA]
RouteMetric=600
EOF

sudo systemctl enable --now systemd-networkd.service
sudo systemctl restart iwd.service
