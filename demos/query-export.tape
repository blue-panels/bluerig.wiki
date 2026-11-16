# bluerig -Q: the rows of a query exported, here as a Markdown table, from
# the menu Query, and the file opened.
# It needs the PostgreSQL of the tape query.
Source ../settings.tape

Env MC_QUERY_KIND "postgres"
Env PGHOST "127.0.0.1"
Env PGPORT "55432"
Env PGUSER "tester"
Env PGPASSWORD "secret"
Env PGDATABASE "shop"

Hide
Type `PATH=$(printf %s "$PATH" | tr : '\n' | grep -v /.local/bin | paste -sd :) bluerig -Q shop.sql` Enter
Sleep 4s
Show

Sleep 1s
# F5: the rows in Table
Escape
Type "5"
Sleep 3s
# the menu Query, Export the rows
Escape
Type "9"
Sleep 500ms
Right@250ms 5
Down
Sleep 400ms
Down@300ms 3
Sleep 700ms
Enter
Sleep 2s
# Markdown
Right@400ms 4
Enter
Sleep 2s
Down
Sleep 300ms
Enter
Sleep 2.5s
# the file, from File > Open file: the menu bar is still on Query
Escape
Type "9"
Sleep 400ms
Left@250ms 5
Down
Sleep 500ms
Type "o"
Sleep 1.5s
# the exported file is just above the query
Up
Sleep 1s
Enter
Sleep 3.5s
