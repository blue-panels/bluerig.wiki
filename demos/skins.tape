# Skins: the same windows drawn by several of the skins coole installs,
# 16-colour, 256-colour and true-colour ones (Options -> Appearance).
# The windows of a project come back when coole starts again, so the
# Preview is opened only once.
Source ../settings.tape
Set Theme { "black": "#000000", "red": "#aa0000", "green": "#00aa00", "yellow": "#aa5500", "blue": "#0000aa", "magenta": "#aa00aa", "cyan": "#00aaaa", "white": "#aaaaaa", "brightBlack": "#555555", "brightRed": "#ff5555", "brightGreen": "#55ff55", "brightYellow": "#ffff55", "brightBlue": "#5555ff", "brightMagenta": "#ff55ff", "brightCyan": "#55ffff", "brightWhite": "#ffffff", "background": "#000000", "foreground": "#aaaaaa", "cursor": "#aaaaaa", "selection": "#0000aa" }

Hide
Type "clear; COLORTERM=truecolor coole -S default README.md" Enter
Sleep 1.5s
Ctrl+Alt+P
Sleep 1.5s
Show
Sleep 3s

Hide
Escape
Type "0"
Sleep 500ms
Type "clear; COLORTERM=truecolor coole -S gruvbox256 README.md" Enter
Sleep 1.5s
Show
Sleep 3s

Hide
Escape
Type "0"
Sleep 500ms
Type "clear; COLORTERM=truecolor coole -S nord256 README.md" Enter
Sleep 1.5s
Show
Sleep 3s

Hide
Escape
Type "0"
Sleep 500ms
Type "clear; COLORTERM=truecolor coole -S tokyo-night-16M README.md" Enter
Sleep 1.5s
Show
Sleep 3s

Hide
Escape
Type "0"
Sleep 500ms
Type "clear; COLORTERM=truecolor coole -S catppuccin256 README.md" Enter
Sleep 1.5s
Show
Sleep 3s

Hide
Escape
Type "0"
Sleep 500ms
Type "clear; COLORTERM=truecolor coole -S julia256 README.md" Enter
Sleep 1.5s
Show
Sleep 3s
