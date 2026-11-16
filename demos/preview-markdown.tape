# The Preview (Ctrl-Alt-P): the markdown at the right of its text, drawn
# again as it is typed and following the cursor.
Source ../settings.tape

Hide
Type "bluerig README.md" Enter
Sleep 1.5s
Show

Sleep 800ms
Ctrl+Alt+P
Sleep 2s
Escape
Type "l"
Sleep 300ms
Type "11" Enter
Sleep 500ms
Escape
Type "x"
Enter
Type@40ms "| `9 3 /`     |      3 | quotient             |"
Sleep 1.5s
Down@250ms 10
Sleep 2s
Down@150ms 14
Sleep 3s
