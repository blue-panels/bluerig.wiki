# Macros: Ctrl-R records the keys and binds them to a key, Alt-Z here; the Macro
# Explorer (Alt-Shift-M) lists them with their actions.
Source ../settings.tape

Hide
Type "bluerig ops.txt" Enter
Sleep 1.5s
Show

Sleep 800ms
Ctrl+R
Sleep 600ms
Type "    { "
Type '"'
Escape
Type "x"
Type '", 2 },'
Down
Ctrl+W
Sleep 300ms
Ctrl+R
Sleep 1s
Escape
Type "z"
Sleep 1s
Escape
Type "z"
Sleep 700ms
Escape
Type "z"
Sleep 700ms
Escape
Type "z"
Sleep 1.2s
Escape
Type "M"
Sleep 3s
Escape
Sleep 1s
