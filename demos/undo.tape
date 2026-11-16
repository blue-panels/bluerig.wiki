# The undo history browser (Ctrl-T, Alt-Shift-U): every group of changes
# with its line and a preview, and a jump back to any point of the history.
Source ../settings.tape

Hide
Type "bluerig calc.c" Enter
Sleep 1.5s
Show

Sleep 800ms
Escape
Type "l"
Sleep 300ms
Type "11" Enter
Sleep 500ms
Escape
Type "x"
Sleep 300ms
Left
Type " /* undefined */"
Sleep 500ms
Down@200ms 6
Sleep 300ms
Ctrl+Y
Sleep 500ms
Ctrl+Y
Sleep 500ms
Down@200ms 2
Ctrl+W
Type "    /* pop two operands, apply the operator */"
Enter
Sleep 800ms
Ctrl+T
Sleep 2s
Down@500ms 4
Sleep 1.5s
Enter
Sleep 3s
