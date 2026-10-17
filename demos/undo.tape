# The undo history browser (Edit -> Undo history, Alt-Shift-U): every group
# of changes with its line and a preview, and a jump back to any point of
# the history.
Source ../settings.tape

Hide
Type "coole calc.c" Enter
Sleep 1.5s
Show

Sleep 800ms
Escape
Type "l"
Sleep 300ms
Type "11" Enter
Sleep 500ms
Ctrl+T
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
Escape
Type "9"
Sleep 500ms
Right
Sleep 500ms
Down@400ms 3
Sleep 600ms
Enter
Sleep 2s
Down@500ms 4
Sleep 1.5s
Enter
Sleep 3s
