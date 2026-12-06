#!/bin/sh
# ThinkPad platform profile and CPU EPP; runtime only, balanced after reboot
#   power-profile [status|performance|balanced|low-power|toggle|auto]
set -u

PROFILE=/sys/firmware/acpi/platform_profile

on_ac() {
    for s in /sys/class/power_supply/*; do
        if [ "$(cat "$s/type" 2>/dev/null)" = Mains ] && [ "$(cat "$s/online" 2>/dev/null)" = 1 ]; then
            return 0
        fi
    done
    return 1
}

status() {
    epp=$(cat /sys/devices/system/cpu/cpu0/cpufreq/energy_performance_preference 2>/dev/null)
    ac=battery
    if on_ac; then
        ac=AC
    fi
    echo "profile: $(cat "$PROFILE")  epp: $epp  power: $ac"
}

# $1 platform profile, $2 EPP
apply() {
    if ! echo "$1" >"$PROFILE"; then
        exit 1
    fi
    for f in /sys/devices/system/cpu/cpu*/cpufreq/energy_performance_preference; do
        echo "$2" >"$f"
    done
}

case "${1:-status}" in
    status)
        status
        exit 0
        ;;
    performance | balanced | low-power | toggle | auto) ;;
    *)
        echo "usage: power-profile [status|performance|balanced|low-power|toggle|auto]" >&2
        exit 2
        ;;
esac

if [ "$(id -u)" -ne 0 ]; then
    exec sudo -n /usr/local/bin/power-profile "$1"
fi

target=$1
case $target in
    toggle)
        if [ "$(cat "$PROFILE")" = performance ]; then
            target=balanced
        else
            target=performance
        fi
        ;;
    auto)
        if on_ac; then
            target=performance
        else
            target=balanced
        fi
        ;;
esac

case $target in
    performance) apply performance performance ;;
    balanced) apply balanced balance_performance ;;
    low-power) apply low-power balance_power ;;
esac

status
