# Coming from mcedit

bluerig is the editor of Midnight Commander grown into a program of its own, so
the hands remember it: **F2** saves, **F3** marks, **F5** and **F6** copy and
move the block, **F7** searches, **F4** replaces, **F9** opens the menu,
**F10** quits, **Ctrl-Y** deletes a line, **Ctrl-U** undoes. The syntax
files, the skins and the user menu have the formats you know.

## What moved

| What | mcedit | bluerig |
|---|---|---|
| The program | `mcedit` | `bluerig` |
| Settings | `~/.config/mc/ini` | `~/.config/bluerig/ini` |
| Key bindings | `~/.config/mc/mc.keymap` | `~/.config/bluerig/keymap.ini` |
| Your syntax rules | `~/.local/share/mc/syntax/Syntax` | `~/.local/share/bluerig/syntax/Syntax` |
| Macros | `~/.local/share/mc/mc.macros` | `~/.local/share/bluerig/macros` |
| User menu | `~/.config/mc/mcedit/menu` | `~/.config/bluerig/menu`, or `.bluerig.menu` in the directory |
| Skins | `~/.local/share/mc/skins/` | `~/.local/share/bluerig/skins/` |
| Environment | `MC_SKIN`, `MC_KEYMAP` | `BLUERIG_SKIN`, `BLUERIG_KEYMAP` |

Nothing is copied over by itself; bluerig and mcedit can live side by side.

**Your syntax file:** keep in `~/.local/share/bluerig/syntax/Syntax` only the
entries you wrote or changed. bluerig reads the installed rules after it for
every file type it does not name, so a full copy of an old system file would
hide every type added since.

## What is new

- Several files in windows at once, with docks for the plugins and layouts
  that are kept per project.
- [Folding](Editing#folding), the [line filter](Editing#search-replace-and-the-line-filter)
  and the [undo history](Editing#the-undo-history).
- The [Macro Explorer](Macros-and-user-menu#the-macro-explorer).
- [Syntax rules](Syntax-highlighting) that embed one language in another and
  lay one over another.
- The [Preview](Preview), the [project](Project), the [build](Build),
  [git](Git), the [debugger](Debugger) and the [terminal](Terminal).
- [Lua scripts](Lua-scripts).
- Scrollbars on the frames of windows that are not full screen; a window
  shown full screen keeps every column for the text.

## What is not there

bluerig edits files on the disk. The virtual file systems of Midnight Commander
(archives, ftp, sftp) are not part of it, and the shell is no subshell under
the panels but a [terminal](Terminal) in a window.
