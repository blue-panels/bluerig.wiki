# The debugger: bluerig -D opens the project to debug it; F6 puts a
# breakpoint, F5 builds and runs the program in a terminal tab, and when it
# stops the panel shows the variables and the call stack; F8 steps over.
Source ../settings.tape

Hide
Type "bluerig -D ." Enter
Sleep 2s
Show

Sleep 1s
Escape
Type "P"
Sleep 600ms
Type@120ms "calc.c"
Sleep 600ms
Enter
Sleep 1s
Escape
Type "l"
Sleep 300ms
Type "11" Enter
Sleep 600ms
Escape
Type "6"
Sleep 1.2s
Escape
Type "5"
Sleep 2s
Enter
Sleep 5s
Type "6 7 *" Enter
Sleep 1.5s
Type "1 0 /" Enter
Sleep 3s
Escape
Type "8"
Sleep 2s
Escape
Type "8"
Sleep 2s
Escape
Type "8"
Sleep 2s
Escape
Type "5"
Sleep 3s
