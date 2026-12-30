# Hypr Monitors

A small, safe GUI for arranging and configuring monitors on [Hyprland](https://hypr.land).
Built with Python, GTK 4 and libadwaita. It works well with [Omarchy](https://omarchy.org) but doesn't need it.

## Features

- Drag monitors on a canvas to arrange them; edges snap together.
- Per monitor: resolution and refresh rate, scale, rotation, exact position, on/off.
- **Identify** shows each monitor's name, model and mode in big letters on that screen
  (click a label or wait 4 seconds to dismiss).
- Refuses overlapping layouts and won't let you turn every monitor off.

## Safety

- **Apply tests changes live.** A *Keep these settings?* dialog appears. If you don't
  click **Keep** within 15 seconds, everything reverts automatically.
- **Save only writes a marked block.** It goes at the end of `~/.config/hypr/monitors.conf`,
  after a timestamped backup in `~/.config/hypr/monitor-backups/`. All other lines are kept;
  older `monitor =` lines for the same outputs are commented out, not deleted.
- **Automatic rollback:** if Hyprland reports config errors after saving, the backup is restored.
- **The laptop panel (`eDP-*`) is never written,** so lid-close handling (such as
  Omarchy's internal-monitor toggle) stays in control of it.
- Waybar and the `swaybg` wallpaper are restarted after a change, because their layers
  don't follow monitors that move.

## Requirements

- Hyprland (`hyprctl` on `PATH`)
- Python 3, PyGObject, GTK 4 and libadwaita ≥ 1.5
- `gtk4-layer-shell` (only for the Identify button)

  On Arch: `sudo pacman -S python-gobject gtk4 libadwaita gtk4-layer-shell`

## Install

```sh
git clone <this repo> && cd hypr-monitors
./install.sh
```

This links `hypr-monitors` into `~/.local/bin` and adds a **Hypr Monitors** launcher entry.

## Usage

1. Open **Hypr Monitors** from your launcher (or run `hypr-monitors`).
2. Drag or edit monitors, then click **Apply** and **Keep**.
3. Click **Save** to make the setup survive a reboot.

To test against a different config file, set `HYPR_MONITORS_CONF=/path/to/monitors.conf`.

## License

MIT
