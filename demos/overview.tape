# A tour for the front page: a C file with the tree of its project, the
# markdown of the project with its Preview, and the shell under them.
Source ../settings.tape

Hide
Type "bluerig calc.c" Enter
Sleep 1.5s
Show

Sleep 1.5s
Escape
Type "T"
Sleep 1.2s
Down@300ms 3
Sleep 400ms
Enter
Sleep 1.2s
Down@120ms 12
Sleep 800ms
Escape
Type "P"
Sleep 600ms
Type@120ms "readme"
Sleep 800ms
Enter
Sleep 1s
Ctrl+Alt+P
Sleep 2.5s
Ctrl+O
Sleep 1.2s
Type "git log --oneline" Enter
Sleep 1.5s
Type "cc -o calc *.c && echo '6 7 *' | ./calc" Enter
Sleep 3s
Ctrl+O
Sleep 3s
