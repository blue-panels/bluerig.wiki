# The terminal (Ctrl-O): the shell in a window under the file, hidden and
# shown again as it was.
Source ../settings.tape

Hide
Type "bluerig main.c" Enter
Sleep 1.5s
Show

Sleep 800ms
Ctrl+O
Sleep 1.5s
Type "git log --oneline" Enter
Sleep 1.5s
Type "cc -o calc *.c && ./calc" Enter
Sleep 1.5s
Type "6 7 *" Enter
Sleep 600ms
Type "2 3 + 4 *" Enter
Sleep 600ms
Enter
Sleep 1.5s
Ctrl+O
Sleep 1.5s
Down@200ms 5
Sleep 600ms
Ctrl+O
Sleep 2s
