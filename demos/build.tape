# The build: Alt-Shift-B builds the project with what it finds (meson here),
# the output comes at the bottom, the lines of the errors and warnings are
# marked in the gutter, and Alt-Shift-J goes from one to the next.
Source ../settings.tape

Hide
Type "bluerig calc.c" Enter
Sleep 1.5s
Show

Sleep 800ms
Escape
Type "l"
Sleep 300ms
Type "18" Enter
Sleep 400ms
Escape
Type "x"
Left
Type ", unused"
Sleep 600ms
Escape
Type "l"
Sleep 300ms
Type "12" Enter
Sleep 400ms
Escape
Type "x"
Left@150ms 1
Backspace
Type "c"
Sleep 800ms
Escape
Type "2"
Sleep 600ms
Escape
Type "B"
Sleep 5s
Escape
Type "J"
Sleep 2s
Escape
Type "J"
Sleep 2s
Escape
Type "x"
Left@150ms 1
Backspace
Type "b"
Sleep 600ms
Escape
Type "l"
Sleep 300ms
Type "18" Enter
Sleep 400ms
Escape
Type "x"
Left
Backspace@80ms 8
Sleep 600ms
Escape
Type "2"
Sleep 600ms
Escape
Type "B"
Sleep 5s
