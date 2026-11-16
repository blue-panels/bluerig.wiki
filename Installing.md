# Installing

There are no releases of bluerig yet. It is built from source with
[meson](https://mesonbuild.com) (0.61 or newer) and ninja. The recipes for
Debian and Ubuntu, Fedora, Arch and Gentoo packages are in
[`packaging/`](https://github.com/blue-panels/bluerig/tree/master/packaging),
and a release will build them from its tag.

## Dependencies

Required: a C compiler, meson, ninja, pkg-config, gettext, GLib 2.58 or newer,
and S-Lang or ncurses.

Optional: Lua 5.3 or newer (for the [Lua scripts](Lua-scripts) and the
renderers of the [Preview](Preview)), gpm, the X11 headers, and the check
library for the tests. At run time the plugins use ctags (Universal Ctags is
best), aspell or hunspell, gdb and git when they are there.

| System | Command |
|---|---|
| Debian, Ubuntu | `sudo apt install build-essential meson ninja-build pkg-config gettext libglib2.0-dev libslang2-dev libgpm-dev libx11-dev liblua5.4-dev check` |
| Fedora | `sudo dnf install gcc meson pkgconf-pkg-config gettext glib2-devel slang-devel gpm-devel libX11-devel lua-devel check-devel` |
| Arch Linux | `sudo pacman -S base-devel meson pkgconf gettext glib2 slang gpm libx11 lua check` |
| Alpine | `sudo apk add build-base meson pkgconf gettext-dev glib-dev slang-dev gpm-dev lua5.4-dev check-dev` |
| FreeBSD | `sudo pkg install meson ninja pkgconf gettext glib libslang2 libX11 lua54 check` |
| macOS (Homebrew) | `brew install meson pkg-config gettext glib s-lang check` |

## Build, test and run

The build happens in a directory of its own; the source tree stays clean.

```sh
meson setup build
meson compile -C build
meson test -C build            # the unit tests, needs the check library
```

To run the program straight from the build directory, with the plugins it has
just built rather than installed ones:

```sh
meson devenv -C build bluerig file.c
```

## Install

```sh
meson configure build --prefix=/usr --sysconfdir=/etc
meson compile -C build         # as yourself, before installing
sudo meson install -C build
```

The installation directories are compiled into the program, so build as
yourself before `sudo meson install`, or the build directory gets files owned
by root. To install into your home directory without sudo, use
`--prefix=$HOME/.local`. `sudo ninja -C build uninstall` removes what the last
install put in place.

## Build options

`meson configure build` lists them. The ones you are most likely to want:

| Option | Meaning |
|---|---|
| `-Dscreen=ncurses` | Use ncurses instead of S-Lang |
| `-Dlua=disabled` | Build without the Lua runtime |
| `--buildtype=debug` / `release` | The usual meson build types |
| `-Db_sanitize=address` | AddressSanitizer; the tests pass under it |

## Where bluerig keeps things

| What | Where |
|---|---|
| Settings (`ini`, `keymap.ini`, `layouts.ini`) | `~/.config/bluerig/` |
| Data: history, macros, positions in files, your syntax rules and skins | `~/.local/share/bluerig/` |
| Temporary files | `~/.cache/bluerig/` |
| System configuration | `/etc/bluerig/` (with `--sysconfdir=/etc`) |

`bluerig -F` prints all of these directories, with the plugins it found.

## Reporting problems

Open an [issue](https://github.com/blue-panels/bluerig/issues) with
`bluerig --version`, your system, and the build options if you know them
(`bluerig --configure-options`). For a crash, attach a backtrace
(`gdb bluerig core`, then `where`).
