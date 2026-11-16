# bluerig -Q on PostgreSQL: a query run with its rows in Table, the menu of
# the queries and the plan of the query, and the schema of the database.
# It needs a PostgreSQL on 127.0.0.1:55432 with the database shop: customers,
# products and orders.
Source ../settings.tape

Env MC_QUERY_KIND "postgres"
Env PGHOST "127.0.0.1"
Env PGPORT "55432"
Env PGUSER "tester"
Env PGPASSWORD "secret"
Env PGDATABASE "shop"

Hide
# the language server of PostgreSQL the user may have in ~/.local/bin is left
# out: its path would show in Output
Type `PATH=$(printf %s "$PATH" | tr : '\n' | grep -v /.local/bin | paste -sd :) bluerig -Q shop.sql` Enter
Sleep 4s
Show

Sleep 1.2s
# F5: the query, its rows in Table
Escape
Type "5"
Sleep 3.5s
# the menu of the queries (F11), then EXPLAIN
Escape
Type "Y"
Sleep 1.5s
Type "e"
Sleep 4s
# the menu Query, Schema
Escape
Type "9"
Sleep 500ms
Right@250ms 5
Down
Sleep 400ms
Down@250ms 6
Sleep 700ms
Enter
Sleep 2s
Down@400ms 3
Sleep 600ms
Enter
Sleep 3s
