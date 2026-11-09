#!/usr/bin/env bash

set -euo pipefail

DOTFILES_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

link() {
    local src="$1"
    local dest="$2"

    mkdir -p "$(dirname "$dest")"

    if [[ -L "$dest" && "$(readlink "$dest")" == "$src" ]]; then
        echo "Already linked: $dest"
        return
    fi

    if [[ -e "$dest" || -L "$dest" ]]; then
        echo "Skipped: $dest already exists"
        return 0
    fi

    ln -s "$src" "$dest"
    echo "Linked: $dest -> $src"
}

link "$DOTFILES_DIR/.zshrc" "$HOME/.zshrc"
link "$DOTFILES_DIR/config/starship.toml" "$HOME/.config/starship.toml"
link "$DOTFILES_DIR/config/alacritty" "$HOME/.config/alacritty"
link "$DOTFILES_DIR/config/git" "$HOME/.config/git"
link "$DOTFILES_DIR/config/nvim" "$HOME/.config/nvim"
link "$DOTFILES_DIR/config/xremap" "$HOME/.config/xremap"
link "$DOTFILES_DIR/config/zellij" "$HOME/.config/zellij"

echo "Setup completed!"
