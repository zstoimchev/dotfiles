#!/usr/bin/env bash

set -eu

repo="$(cd -- "$(dirname -- "$0")" && pwd -P)"
config="${XDG_CONFIG_HOME:-$HOME/.config}"

link_file() {
    local source="$1"
    local target="$2"

    mkdir -p "$(dirname "$target")"

    if [[ -L "$target" && "$(readlink -f "$target")" == "$source" ]]; then
        return
    fi

    ln -sT --backup=numbered "$source" "$target"
}

# WezTerm
link_file "$repo/config/wezterm/wezterm.lua" "$config/wezterm/wezterm.lua"

# Starship
link_file "$repo/config/starship.toml" "$config/starship.toml"

# DMS
mkdir -p "$config/dms"

if [[ ! -e "$config/dms/settings.json" ]]; then
    cp "$repo/config/dms/settings.json" "$config/dms/"
fi

if [[ ! -e "$config/dms/plugins.lock.json" ]]; then
    cp "$repo/config/dms/plugins.lock.json" "$config/dms/"
fi

# Machine-specific display configuration
mkdir -p "$config/hypr/dms"

if [[ ! -s "$config/hypr/dms/outputs.lua" ]]; then
    printf '%s\n' \
        'hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })' > "$config/hypr/dms/outputs.lua"
fi

# Hyprland
link_file "$repo/config/hypr/modules" "config/hypr/modules"\
link_file "$repo/config/hypr/hyprland.lua" "$config/hypr/hyprland.lua"

echo "Dotfiles configured successfully."
