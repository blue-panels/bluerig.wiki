# The Preview of JSON: one value to a line with the sizes of objects and
# arrays, an array of objects as a table, and base64 shown for what it holds.
Source ../settings.tape

Hide
Type "bluerig tests.json" Enter
Sleep 1.5s
Show

Sleep 800ms
Ctrl+Alt+P
Sleep 2.5s
Escape
Type "l"
Sleep 300ms
Type "8" Enter
Sleep 400ms
Escape
Type "x"
Left@150ms 2
Sleep 300ms
Type ', "slow": true'
Sleep 2.5s
Backspace@120ms 5
Sleep 3s
Type "true"
Sleep 3s
