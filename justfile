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

# lint all
lint: lint-yaml lint-toml lint-sh lint-just lint-actions secrets

lint-yaml:
    mise x -- yamllint -s $(git ls-files '*.yml' '*.yaml')

lint-toml:
    mise x -- taplo fmt --check $(git ls-files '*.toml')

lint-sh:
    mise x -- shellcheck -x $(git ls-files '*.sh' '*/xinitrc' '*/xprofile' '*post-new' '*/neomutt/scripts/*')
    mise x -- shfmt -d $(git ls-files '*.sh' '*/xinitrc' '*/xprofile' '*post-new' '*/neomutt/scripts/*')

lint-just:
    just --fmt --check

lint-actions:
    mise x -- jactionlint

secrets:
    mise x -- gitleaks git --redact --no-banner
