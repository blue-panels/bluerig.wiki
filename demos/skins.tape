# Skins: the same file drawn by several of the skins bluerig installs, the
# 16-colour default, 256-colour and true-colour ones (Options -> Appearance).
# The skin colors the code too: the kinds of text the syntax rules name take
# the colors of its [syntax] section.
Source ../settings.tape

Hide
Type "clear; COLORTERM=truecolor bluerig -S default calc.c" Enter
Sleep 1.5s
Show
Sleep 3s

Hide
Escape
Type "0"
Sleep 500ms
Type "clear; COLORTERM=truecolor bluerig -S gruvbox256 calc.c" Enter
Sleep 1.5s
Show
Sleep 3s

Hide
Escape
Type "0"
Sleep 500ms
Type "clear; COLORTERM=truecolor bluerig -S nord256 calc.c" Enter
Sleep 1.5s
Show
Sleep 3s

Hide
Escape
Type "0"
Sleep 500ms
Type "clear; COLORTERM=truecolor bluerig -S catppuccin-latte256 calc.c" Enter
Sleep 1.5s
Show
Sleep 3s

Hide
Escape
Type "0"
Sleep 500ms
Type "clear; COLORTERM=truecolor bluerig -S tokyo-night-16M calc.c" Enter
Sleep 1.5s
Show
Sleep 3s

Hide
Escape
Type "0"
Sleep 500ms
Type "clear; COLORTERM=truecolor bluerig -S rose-pine256 calc.c" Enter
Sleep 1.5s
Show
Sleep 3s
