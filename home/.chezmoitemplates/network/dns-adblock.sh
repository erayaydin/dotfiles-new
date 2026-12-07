#!/bin/sh
# Ad-blocking DNS on the current network: dns-adblock [status|on|off|auto]
#   on/off: override the default on this network (interface + Wi-Fi name) until reboot
#   auto: drop all overrides
set -eu

RUN=/run/systemd/network

uplink() {
    ip route get 9.9.9.9 2>/dev/null | sed -n 's/.* dev \([^ ]*\).*/\1/p'
}

ssid() {
    iw dev "$1" link 2>/dev/null | sed -n 's/^\tSSID: //p'
}

wired_body() {
    if [ "$1" = on ]; then
        cat <<'BODY'
{{ includeTemplate "network/wired.network" (dict "adblock" true) -}}
BODY
    else
        cat <<'BODY'
{{ includeTemplate "network/wired.network" (dict "adblock" false) -}}
BODY
    fi
}

wireless_body() {
    if [ "$1" = on ]; then
        cat <<'BODY'
{{ includeTemplate "network/wireless.network" (dict "adblock" true) -}}
BODY
    else
        cat <<'BODY'
{{ includeTemplate "network/wireless.network" (dict "adblock" false) -}}
BODY
    fi
}

status() {
    dev=$(uplink)
    if [ -z "$dev" ]; then
        echo "ad blocking: no network"
        return
    fi
    state=off
    case " $(resolvectl dns "$dev" | sed 's/^[^:]*://') " in
        *" 127.0.0.1 "*) state=on ;;
    esac
    mode=default
    if [ -e "$RUN/10-dns-adblock-$dev.network" ]; then
        mode=override
    fi
    net=$dev
    name=$(ssid "$dev")
    if [ -n "$name" ]; then
        net="$dev ($name)"
    fi
    echo "ad blocking: $state ($mode) on $net"
}

case "${1:-status}" in
    status)
        status
        exit 0
        ;;
    on | off | auto) ;;
    *)
        echo "usage: dns-adblock [status|on|off|auto]" >&2
        exit 2
        ;;
esac

if [ "$(id -u)" -ne 0 ]; then
    exec sudo -n /usr/local/bin/dns-adblock "$1"
fi

dev=$(uplink)
if [ -z "$dev" ]; then
    echo "dns-adblock: no network" >&2
    exit 1
fi

if [ "$1" = auto ]; then
    rm -f "$RUN"/10-dns-adblock-*.network
else
    tmp=$(mktemp)
    trap 'rm -f "$tmp"' EXIT
    {
        echo "# dns-adblock $1, until reboot or auto"
        echo "[Match]"
        echo "Name=$dev"
        case $dev in
            wl*)
                name=$(ssid "$dev")
                # The name goes into a root-owned file: plain names only (networkd reads globs and quotes)
                case $name in
                    '' | *[!A-Za-z0-9\ _.-]*)
                        echo "dns-adblock: unsupported Wi-Fi name, add it to network.yaml instead" >&2
                        exit 1
                        ;;
                esac
                echo "SSID=\"$name\""
                echo
                wireless_body "$1"
                ;;
            *)
                echo
                wired_body "$1"
                ;;
        esac
    } >"$tmp"
    install -D -m 0644 "$tmp" "$RUN/10-dns-adblock-$dev.network"
fi

networkctl reload
networkctl reconfigure "$dev"
status
