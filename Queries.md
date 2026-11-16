# Queries

`bluerig -Q` runs the queries of a file in a database: PostgreSQL through
libpq, MongoDB through mongosh. The file is an ordinary window of the editor;
the rows come into **Table**, what the database said into **Output**, and every
query run is kept in **History**. **Schema** shows the tables, the views, the
columns and the keys of the database.

![bluerig -Q on a PostgreSQL database: F5 runs a query and its rows come into Table, the menu of the queries runs EXPLAIN of it, and the menu Query shows the schema with the columns of a table](https://raw.githubusercontent.com/wiki/blue-panels/bluerig/assets/query.gif)

## The keys

| Key | Does |
|---|---|
| **F5** | Run the selection, else the file |
| **Esc** | Ask whether to stop the query that runs |
| **F11** | The menu of the queries: `EXPLAIN`, the count of the rows, a command of your own |
| **Ctrl-F6** | Export the rows to CSV, JSON, SQL or Markdown |
| **F6** | Write the query by AI from a request in a comment |
| **Alt-Ctrl-S** | Show or hide the schema |

**Ctrl-F6**, or **Query > Export the rows**, writes the rows of the last query
to a file next to the queries, in the format chosen at the top of the dialog.

![The rows of a query exported from the menu Query as a Markdown table, then the file opened from File > Open file](https://raw.githubusercontent.com/wiki/blue-panels/bluerig/assets/query-export.gif)

What to connect to comes from the environment: `MC_QUERY_KIND=postgres` and the
variables of libpq (`PGHOST`, `PGDATABASE`, `PGSERVICE` and the others), or
`MC_MONGO_URI` for MongoDB. F1 in the editor has the whole help of the plugin.
