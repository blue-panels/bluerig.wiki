# The language server of C, clangd, on a project of bluerig -D: the list of
# completion as a name is typed, the problem of a call left unfinished, what
# the server says of a name, and the jump to its definition.
Source ../settings.tape

Hide
Type "bluerig -D . main.c" Enter
Sleep 6s
Show

Sleep 1s
# a new line before line 33
Escape
Type "l"
Sleep 500ms
Type "33" Enter
Sleep 600ms
Enter
Up
Sleep 500ms
Type@120ms "        calc_"
Sleep 2s
Down
Sleep 800ms
Enter
Sleep 1.2s
Type@120ms "line"
Sleep 600ms
Escape
Sleep 3.5s
# what clangd says of calc_eval, and its definition
Escape
Type "l"
Sleep 500ms
Type "27" Enter
Sleep 600ms
Right@40ms 16
Sleep 600ms
Escape
Type ","
Sleep 3.5s
Escape
Sleep 800ms
Escape
Type "."
Sleep 3s
