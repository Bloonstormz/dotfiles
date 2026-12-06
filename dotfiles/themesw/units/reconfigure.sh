#!/usr/bin/env bash

set -e

UNITS_DIR="$(dirname "$(realpath "$0")")"
DOTFILES_ROOT="$UNITS_DIR/../../.."

CFG_DISPLAY_THEME="${1^}" "$DOTFILES_ROOT/scripts/link-config.sh"

if command -v swaync-client >/dev/null; then
	swaync-client -rs
fi
if command -v waybar >/dev/null && pidof waybar >/dev/null; then
	pkill waybar
	waybar &>/dev/null &
	disown
fi
