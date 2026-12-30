#!/usr/bin/env bash
# Installs Hypr Monitors for the current user (no root needed).
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
bin="$HOME/.local/bin"
apps="${XDG_DATA_HOME:-$HOME/.local/share}/applications"
mkdir -p "$bin" "$apps"
ln -sf "$here/hypr-monitors" "$bin/hypr-monitors"
sed "s|^Exec=.*|Exec=$bin/hypr-monitors|" "$here/hypr-monitors.desktop" > "$apps/hypr-monitors.desktop"
echo "Installed: $bin/hypr-monitors"
echo "Launcher:  $apps/hypr-monitors.desktop"
