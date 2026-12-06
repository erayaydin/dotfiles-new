# shellcheck shell=sh
# Exports `environment.d`.

set -a
for conf in "$XDG_CONFIG_HOME"/environment.d/*.conf; do
    # shellcheck source=/dev/null
    . "$conf"
done
set +a
unset conf
