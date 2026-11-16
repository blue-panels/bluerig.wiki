# Find in project: the lines of the files of the project that have a text,
# listed as it is typed, the file around the one of the cursor under them.
Source ../settings.tape

Hide
Type "bluerig calc.c" Enter
Sleep 1.5s
Show

Sleep 800ms
# F9, the menu Project, Find in project
Escape
Type "9"
Sleep 600ms
Right@300ms 4
Sleep 800ms
# open it, then the sixth item
Down
Sleep 400ms
Down@250ms 5
Sleep 700ms
Enter
Sleep 1.2s
# the word of the cursor is offered: typed over
Backspace@60ms 10
Type@150ms "stack"
Sleep 2s
Down@500ms 4
Sleep 1.5s
Type@150ms "_pop"
Sleep 2s
Down@500ms 2
Sleep 1.2s
Enter
Sleep 2.5s
