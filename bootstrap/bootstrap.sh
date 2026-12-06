#!/usr/bin/env bash
set -euo pipefail

repo="${DOTFILES_REPO:-erayaydin/dotfiles-new}"
export XDG_CONFIG_HOME="$HOME/.local/etc"
export GNUPGHOME="$HOME/.local/var/lib/gnupg"
here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
os=$(uname)
if [ "$os" = Darwin ]; then
    host=$(scutil --get ComputerName)
else
    host=$(uname -n)
fi

say() {
    printf '\n==> %s\n' "$*"
}

github_ok() {
    ssh -T -o BatchMode=yes git@github.com 2>&1 | grep -q 'successfully authenticated'
}

say "1/7 prerequisites"
case "$os" in
    Linux)
        # shellcheck source=/dev/null
        . /etc/os-release
        if [ "$ID" != arch ]; then
            echo "only Arch Linux is supported"
            exit 1
        fi
        sudo pacman -Syu --needed --noconfirm git openssh gnupg github-cli chezmoi curl jq
        ;;
    Darwin)
        if ! xcode-select -p >/dev/null 2>&1; then
            xcode-select --install
            echo "re-run this script when the Command Line Tools are installed"
            exit 1
        fi
        # official installer: https://github.com/Homebrew/install
        if ! command -v brew >/dev/null; then
            /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
        fi
        eval "$(/opt/homebrew/bin/brew shellenv)"
        brew install git gnupg gh chezmoi jq
        ;;
esac

say "2/7 directories"
mkdir -p "$XDG_CONFIG_HOME" "$HOME/.ssh" "$GNUPGHOME"
chmod 700 "$HOME/.ssh" "$GNUPGHOME"

say "3/7 GitHub host keys"
kh="$HOME/.ssh/known_hosts"
if ! ssh-keygen -F github.com -f "$kh" >/dev/null 2>&1; then
    curl -fsSL https://api.github.com/meta | jq -r '.ssh_keys[] | "github.com " + .' >>"$kh"
fi
ssh-keygen -l -F github.com -f "$kh" | grep -i ed25519 || true

say "4/7 SSH key for this machine"
key="$HOME/.ssh/id_ed25519"
if [ ! -f "$key" ]; then
    ssh-keygen -t ed25519 -a 100 -C "eray@$host" -f "$key"
fi
if [ -z "${SSH_AUTH_SOCK:-}" ]; then
    eval "$(ssh-agent -s)" >/dev/null
fi
if [ "$os" = Darwin ]; then
    ssh-add --apple-use-keychain "$key"
else
    ssh-add -t 4h "$key"
fi

say "5/7 register the key on GitHub"
if [ -n "${BOOTSTRAP_SKIP_GITHUB:-}" ]; then
    echo "skipped (BOOTSTRAP_SKIP_GITHUB set)"
elif github_ok; then
    echo "already registered"
else
    if ! gh auth status >/dev/null 2>&1; then
        gh auth login --hostname github.com --web --git-protocol ssh --skip-ssh-key --scopes admin:public_key
    fi
    gh ssh-key add "$key.pub" --title "$host" --type authentication
    until github_ok; do
        read -r -p "GitHub doesn't accept the key yet. Press Enter to retry. "
    done
fi

say "6/7 GPG keys"
bundle=""
for d in "$here/active" "$here"; do
    if [ -f "$d/keys.asc" ]; then
        bundle="$d"
        break
    fi
done
if gpg --list-secret-keys 1ADCAE732A0FC5A8 >/dev/null 2>&1; then
    echo "personal key already present"
elif [ -n "$bundle" ]; then
    gpg --import "$bundle/keys.asc"
    if [ -f "$bundle/ownertrust.txt" ]; then
        gpg --import-ownertrust "$bundle/ownertrust.txt"
    fi
else
    echo "no keys.asc next to the script: skipped. Import later, then run: chezmoi apply"
fi

say "7/7 chezmoi"
if [ -d "$HOME/.local/share/chezmoi/.git" ]; then
    chezmoi init --apply
else
    chezmoi init --apply --ssh "$repo"
fi
