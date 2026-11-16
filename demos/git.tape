# Git: the status with the diff of the file under the cursor, a file
# staged, the message written in an editor window and committed, then the
# log with the diff of a commit.
Source ../settings.tape

Hide
Type "bluerig calc.c" Enter
Sleep 1.5s
Show

Sleep 800ms
Escape
Type "C"
Sleep 2.5s
Down@600ms 1
Sleep 1.5s
Up@600ms 1
Sleep 800ms
Enter
Sleep 1.5s
Type "c"
Sleep 800ms
Type@50ms "calc: divide by zero gives the sign of the divisor"
Sleep 1s
Escape
Type "2"
Sleep 2.5s
Type "2"
Sleep 2s
Down@600ms 2
Sleep 1.5s
Enter
Sleep 2.5s
