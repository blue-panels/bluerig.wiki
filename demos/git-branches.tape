# The branches of git: the graph of the window Git, then the window of the
# branches with its filter, a branch compared with the current one, a new
# branch made and switched to, and the graph again.
Source ../settings.tape

Hide
Type "bluerig calc.c" Enter
Sleep 1.5s
Show

Sleep 800ms
# the window Git on Log, then its tab Graph
Escape
Type "L"
Sleep 2s
Type "3"
Sleep 3s
Down@500ms 4
Sleep 1.5s
# the window of the branches
Type "b"
Sleep 2.5s
Type@200ms "hot"
Sleep 1.5s
# F3: what hotfix/divide has that master has not
Escape
Type "3"
Sleep 3.5s
Escape
Sleep 800ms
Backspace@100ms 3
Sleep 800ms
# F7: a new branch from the one under the cursor
Escape
Type "7"
Sleep 1s
Type@120ms "feature/sign"
Sleep 800ms
Enter
Sleep 2s
# Enter on it switches to it, and the graph shows HEAD there
Down
Sleep 800ms
Enter
Sleep 4s
