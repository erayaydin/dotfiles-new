# shellcheck shell=sh
# Interactive shells

for snippet in "$XDG_CONFIG_HOME"/sh/interactive.d/*.sh; do
    if [ -r "$snippet" ]; then
        # shellcheck source=/dev/null
        . "$snippet"
    fi
done
unset snippet
