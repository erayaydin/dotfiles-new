#!/bin/sh
# dnscrypt-proxy blocklist: HaGeZi Multi PRO
set -eu

url=https://raw.githubusercontent.com/hagezi/dns-blocklists/main/wildcard/pro-onlydomains.txt
dest=/etc/dnscrypt-proxy/blocked-names.txt

tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT

curl -fsSL --retry 3 -o "$tmp" "$url"

# A truncated download must not replace a working list
entries=$(grep -c -v '^#' "$tmp" || true)
if [ "$entries" -lt 100000 ]; then
    echo "dnscrypt-blocklist: only $entries entries, keeping the old list" >&2
    exit 1
fi

install -m 0644 "$tmp" "$dest"
if systemctl is-active --quiet dnscrypt-proxy.service; then
    systemctl restart dnscrypt-proxy.service
fi
