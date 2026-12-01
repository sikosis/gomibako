<p align="center">
  <img src="resources/icon.png" alt="gomibako woven wastebasket icon" width="256">
</p>

<h1 align="center">gomibako</h1>

<p align="center">
  <img src="https://img.shields.io/badge/version-v0.26-f5a623" alt="Version v0.26">
  <img src="https://img.shields.io/badge/platform-Haiku-ffcc00" alt="Platform: Haiku">
  <img src="https://img.shields.io/badge/C%2B%2B-17-00599c" alt="C++17">
  <img src="https://img.shields.io/badge/Deskbar-00599c" alt="Deskbar">
</p>

gomibako is a lightweight Trash manager for the Haiku Deskbar. The current
prototype installs a compact Trash replicant using Tracker's native empty and
full Trash icons, shows the live top-level item count across mounted writable
volumes and removes itself cleanly when the background app exits.

## Build

On Haiku with the standard development tools installed:

```sh
make
```

Install the executable for the current Haiku installation with:

```sh
make install
```

### Destinations

The default destination is `/boot/home/config/non-packaged/apps`. Override it
when using another application directory, for example
`make install INSTALL_DIR=/path/to/apps`.

### HPKG

Run `make hpkg` on x86_64 Haiku to build a standalone package in `build/`
(for example, `build/gomibako-0.26-1-x86_64.hpkg`). Open the package on Haiku
to install it, then launch gomibako from the Deskbar Applications menu.

### Icons

The executable contains branded 16 px and 32 px Tracker icons generated from
`resources/icon.png`. Maintainers with Python 3 and FFmpeg can regenerate them
with `make icons`.

### Deskbar App

Run `./gomibako` to add the prototype to Deskbar. Right-click its icon to open
the Trash, empty or restore its contents, open the About window, or quit
gomibako. Files dropped on the icon are moved to the Trash.

## Settings

Open **Settings** from the Deskbar menu to schedule automatic emptying on
startup, once a day, or every one to six hours. Scheduling is off by default.
Unless disabled in Settings, gomibako gives a 30-second warning that can be
skipped before permanently emptying the Trash. Preferences are saved in
`~/config/settings/DeskTrash_settings`.

## Scripting

gomibako supports the Haiku scripting suite `hey`. Below are some examples:

```sh
hey gomibako GETSUITES
hey gomibako GET TrashCount
hey gomibako DO OpenTrash
hey gomibako DO EmptyTrash
hey gomibako DO RestoreAll
hey gomibako DO ShowSettings

hey gomibako GET AutoEmptyMode
hey gomibako SET AutoEmptyMode TO "daily"
hey gomibako SET DailyTime TO "18:00"
hey gomibako SET IntervalHours TO 3
hey gomibako SET WarnBeforeEmpty TO true
hey gomibako SET ShowCount TO true
```

## Licence

gomibako is distributed under the [MIT License](LICENSE).
