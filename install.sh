#!/bin/sh
set -eu

script_dir=$(CDPATH='' cd "$(dirname "$0")" && pwd)
source_dir="$script_dir/gemini-neko-beach-theme"
target_dir="$HOME/.gemini/config/plugins/gemini-neko-beach-theme"

if [ ! -f "$source_dir/plugin.json" ]; then
    printf '%s\n' 'Theme files are missing. Extract the entire release ZIP first.' >&2
    exit 1
fi

mkdir -p "$target_dir"
cp -R "$source_dir/." "$target_dir/"
printf '%s\n' 'Starlight Beach installed successfully.'
printf '%s\n' 'Restart or reload Antigravity, then select Gemini Starlight Beach in Theme Settings.'
