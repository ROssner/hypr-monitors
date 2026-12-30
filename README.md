# Hypr Monitors

A small, safe GUI for arranging and configuring monitors on [Hyprland](https://hypr.land).
Built with Python, GTK 4 and libadwaita. It works well with [Omarchy](https://omarchy.org) but doesn't need it.

![Hypr Monitors: three monitors on a canvas, one rotated, with the settings panel](docs/screenshot.png)

It was written after another monitor tool wrote a phantom, closed laptop panel into the
config and dropped a real monitor. This one is built to be hard to break your setup with.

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
- **Checks that the file is loaded:** if your `hyprland.conf` doesn't `source` `monitors.conf`,
  Save says so and offers to add the line (backing up `hyprland.conf` first).
- **The laptop panel (`eDP-*`) is never written,** so lid-close handling (such as
  Omarchy's internal-monitor toggle) stays in control of it.
- If they're running, Waybar and `swaybg` are restarted with their original command line
  after a change, because their layers don't follow monitors that move.

## Requirements

- Hyprland (`hyprctl` on `PATH`)
- Python 3, PyGObject, GTK 4 and libadwaita ≥ 1.5
- `gtk4-layer-shell` (only for the Identify button)

  - Arch: `sudo pacman -S python-gobject gtk4 libadwaita gtk4-layer-shell`
  - Fedora: `sudo dnf install python3-gobject gtk4 libadwaita gtk4-layer-shell`
  - Debian/Ubuntu: `sudo apt install python3-gi gir1.2-gtk-4.0 gir1.2-adw-1 gir1.2-gtk4layershell-1.0`

## Install

```sh
git clone https://github.com/ROssner/hypr-monitors.git && cd hypr-monitors
./install.sh
```

This links `hypr-monitors` into `~/.local/bin` and adds a **Hypr Monitors** launcher entry.

## Usage

1. Open **Hypr Monitors** from your launcher (or run `hypr-monitors`).
2. Drag or edit monitors, then click **Apply** and **Keep**.
3. Click **Save** to make the setup survive a reboot.

To test against a different config file, set `HYPR_MONITORS_CONF=/path/to/monitors.conf`.

## Tested on

So far it's only been tested on **Arch / CachyOS + Omarchy, Hyprland 0.56**, with a laptop
(lid closed) and three external 1080p monitors. It should work on any Hyprland setup
with a `hyprland.conf`, but that hasn't been checked yet.

Not supported yet:

- **Lua configs (`hyprland.lua`)**: Save only writes `monitors.conf`. The app warns you if it finds a `hyprland.lua`.
- **Mirroring, 10-bit and HDR, VRR**: not shown in the UI. Saving writes rules without them.
- Wallpaper daemons other than `swaybg` aren't restarted after a change (most, like
  `hyprpaper`, follow monitor changes on their own).

If something doesn't work on your setup, please
[open an issue](https://github.com/ROssner/hypr-monitors/issues) with your distro,
Hyprland version (`hyprctl version`) and `hyprctl monitors all` output.

## License

MIT
