set shell := ["bash", "-euo", "pipefail", "-c"]
set positional-arguments

root := justfile_directory()
sandbox := root / ".sandbox"

default:
    @just --list

# chezmoi against a throwaway home: `just sb diff`, `just sb apply -v`, `just sb managed`
sb *args:
    @scripts/sandbox.sh "$@"

# forget the sandbox
sb-reset:
    rm -rf "{{ sandbox }}"

# render one template with the sandbox data: `just render home/.chezmoiscripts/arch/...tmpl [--override-data '{...}']`
render file *args:
    @just sb execute-template "${@:2}" < "{{ file }}"
