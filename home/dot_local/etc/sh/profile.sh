# shellcheck shell=sh
# Login shells

# path prepend|append DIR: adds DIR to PATH once, if it exists
path() {
    if [ ! -d "$2" ]; then
        return
    fi
    case ":$PATH:" in
        *":$2:"*) ;;
        *)
            case "$1" in
                prepend) PATH="$2:$PATH" ;;
                append) PATH="$PATH:$2" ;;
            esac
            ;;
    esac
}

for snippet in "$XDG_CONFIG_HOME"/sh/profile.d/*.sh; do
    if [ -r "$snippet" ]; then
        # shellcheck source=/dev/null
        . "$snippet"
    fi
done
unset snippet
export PATH
