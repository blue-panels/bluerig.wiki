# The line filter: the Filter button of the search dialog hides the lines
# that do not match; Alt-S lifts the filter and puts it back.
Source ../settings.tape

Hide
Type "bluerig calc.c" Enter
Sleep 1.5s
Show

Sleep 1s
Escape
Type "7"
Sleep 600ms
Type "stack_"
Sleep 500ms
Tab@250ms 9
Sleep 600ms
Enter
Sleep 3s
Down@300ms 4
Sleep 1s
Escape
Type "s"
Sleep 2.5s
Escape
Type "s"
Sleep 3s
