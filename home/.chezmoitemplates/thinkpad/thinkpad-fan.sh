#!/bin/sh
# ThinkPad fan level: auto or 1-7 (no 0, full-speed or disengaged)
set -eu

case "${1:-}" in
    auto | [1-7]) ;;
    *)
        echo "usage: thinkpad-fan auto|1-7" >&2
        exit 2
        ;;
esac

echo "level $1" >/proc/acpi/ibm/fan
