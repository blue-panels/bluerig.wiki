#!/bin/sh
# Record the demo GIFs of the wiki into ../assets/.
#
#   ./record.sh                  record every tape
#   ./record.sh fold git         record those tapes
#
# BLUERIG_BUILD names the meson build directory of bluerig whose program is
# recorded (default ~/dev/coole-build); the program runs through
# "meson devenv", so the editor plugins of that build are the ones loaded.
# BLUERIG_SRC is its source tree (default ~/dev/coole), whose syntax files,
# skins and keymap the program is given.
#
# Every tape gets a fresh scratch directory: its own HOME and XDG
# directories, so the configuration of the user is never read or written,
# and a copy of the demo project in ~/calc of that home, made a git
# repository with a short history.

set -eu

here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
assets=$here/../assets
build=${BLUERIG_BUILD:-$HOME/dev/coole-build}
src=${BLUERIG_SRC:-$HOME/dev/coole}
work=${TMPDIR:-/tmp}/bluerig-demos
project=$work/home/calc

tapes='overview syntax fold filter undo macros preview-markdown preview-json
project build git debugger terminal skins nested find lsp query git-branches query-export'

[ $# -gt 0 ] && tapes=$*

# The demo project as a repository: four commits, then the changes the
# git tape shows (one file modified, one not tracked).
make_project ()
{
    cp -r "$here/fixtures/calc" "$project"
    cd "$project"
    git init -q -b master
    git config user.name 'Ada Lovelace'
    git config user.email 'ada@example.org'
    git add meson.build stack.c stack.h
    GIT_AUTHOR_DATE='2026-10-01T10:00:00' GIT_COMMITTER_DATE='2026-10-01T10:00:00' \
        git commit -q -m 'stack: a fixed stack of doubles'
    git add calc.c calc.h
    GIT_AUTHOR_DATE='2026-10-03T15:20:00' GIT_COMMITTER_DATE='2026-10-03T15:20:00' \
        git commit -q -m 'calc: tokenize and evaluate RPN'
    git add main.c README.md NESTED.md tests.json page.html ops.txt deploy.sh report.tpl
    GIT_AUTHOR_DATE='2026-10-05T09:45:00' GIT_COMMITTER_DATE='2026-10-05T09:45:00' \
        git commit -q -m 'main: read expressions from stdin'
    printf 'build/\n' > .gitignore
    git add .gitignore
    GIT_AUTHOR_DATE='2026-10-06T18:05:00' GIT_COMMITTER_DATE='2026-10-06T18:05:00' \
        git commit -q -m 'ignore the build directory'
    cd - >/dev/null
}

setup_git ()
{
    cd "$project"
    sed -i 's/return 0.0;/return b < 0.0 ? -1.0 : 1.0;/' calc.c
    printf '6 7 *\n' > sample.txt
    cd - >/dev/null
}

# branches for the graph and the window of the branches: develop with a
# feature merged into it, a hotfix not merged, a tag, and master gone on
setup_git_branches ()
{
    cd "$project"
    commit_at () { GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit -q -am "$2"; }
    git tag -a v0.9 -m 'calc 0.9'
    git switch -q -c develop
    printf 'modulo\n' >> ops.txt
    commit_at '2026-10-08T10:00:00' 'ops: modulo'
    git switch -q -c feature/parser
    sed -i 's/char \*end;/char *end = NULL;/' calc.c
    commit_at '2026-10-09T11:30:00' 'calc: end starts as NULL'
    printf '\n' >> calc.h
    commit_at '2026-10-10T16:10:00' 'calc: room for the parser'
    git switch -q develop
    GIT_AUTHOR_DATE='2026-10-11T09:00:00' GIT_COMMITTER_DATE='2026-10-11T09:00:00' \
        git merge -q --no-ff -m "Merge branch 'feature/parser' into develop" feature/parser
    git branch -q -d feature/parser
    git switch -q master
    git switch -q -c hotfix/divide
    sed -i 's/return 0.0;/return b < 0.0 ? -1.0 : 1.0;/' calc.c
    GIT_AUTHOR_NAME='Grace Hopper' GIT_AUTHOR_EMAIL='grace@example.org' \
        commit_at '2026-10-12T14:45:00' 'calc: divide by zero gives the sign'
    git switch -q master
    printf '\nAn empty line quits.\n' >> README.md
    commit_at '2026-10-13T08:20:00' 'README: how it quits'
    cd - >/dev/null
}

setup_build ()
{
    meson setup "$project/build" "$project" >/dev/null
}

# a query of the database shop, whose tables a PostgreSQL on 127.0.0.1:55432
# has: see the tape
setup_query ()
{
    cat > "$project/shop.sql" <<'SQL'
select c.name, c.city, count(*) as orders, sum(o.qty * p.price) as total
from orders o
join customers c on c.id = o.customer_id
join products p on p.id = o.product_id
group by c.name, c.city
order by total desc;
SQL
}

setup_query_export ()
{
    setup_query
}

# clangd reads compile_commands.json of the build directory
setup_lsp ()
{
    meson setup "$project/build" "$project" >/dev/null
}

setup_debugger ()
{
    meson setup --buildtype=debug "$project/build" "$project" >/dev/null
    meson compile -C "$project/build" >/dev/null
}

mkdir -p "$assets"

for tape in $tapes; do
    if [ ! -f "$here/$tape.tape" ]; then
        echo "$0: no such tape: $tape" >&2
        exit 1
    fi

    rm -rf "$work"
    mkdir -p "$work/home/.config" "$work/home/.local/share" "$work/home/.cache"
    # A plain prompt, so the shell does not stand out in the demos.
    printf 'PS1="\\$ "\n' > "$work/home/.bashrc"
    cp -r "$here/config/." "$work/home/.config/bluerig/"
    # The program of the build runs with the data of the installed one, which
    # may be older: the syntax files, the skins and the keymap of the source
    # tree are put where the user's own go, and they come first.  The keymap
    # gives Home and End keys VHS can send, Ctrl-W and Alt-X.
    mkdir -p "$work/home/.local/share/bluerig/syntax" "$work/home/.local/share/bluerig/skins" \
        "$work/home/.local/lib/bluerig/runtime-plugins"
    cp "$src"/misc/syntax/*.syntax "$work/home/.local/share/bluerig/syntax/"
    cp "$src"/misc/skins/*.ini "$work/home/.local/share/bluerig/skins/"
    sed -e 's/^Home = home$/Home = home; ctrl-w/' -e 's/^End = end$/End = end; alt-x/' \
        -e 's/^UserMenu = f11$/UserMenu = f11; alt-shift-y/' \
        "$src/misc/keymap.default.ini" > "$work/home/.config/bluerig/keymap.ini"
    # and the Lua runtime of the build, which runs the scripts of the editor
    if [ -f "$build/src/plugins/lua/mc-lua.so" ]; then
        ln -s "$build/src/plugins/lua/mc-lua.so" "$work/home/.local/lib/bluerig/runtime-plugins/"
    fi
    # VHS drives a chromium it keeps in ~/.cache/rod: share the one
    # already downloaded instead of fetching it into every scratch home.
    if [ -d "$HOME/.cache/rod" ]; then
        ln -s "$HOME/.cache/rod" "$work/home/.cache/rod"
    fi
    cp "$here/settings.tape" "$work/home/settings.tape"
    # bash says how to use sudo in a home that never ran it
    touch "$work/home/.sudo_as_admin_successful"
    make_project
    setup=setup_$(printf %s "$tape" | tr - _)
    if command -v "$setup" >/dev/null 2>&1; then
        "$setup"
    fi

    echo "recording $tape"
    HOME=$work/home \
    XDG_CONFIG_HOME=$work/home/.config \
    XDG_DATA_HOME=$work/home/.local/share \
    XDG_CACHE_HOME=$work/home/.cache \
    SHELL=/bin/bash \
    GIT_PAGER=cat \
    TERM=xterm-256color \
        meson devenv -C "$build" -w "$project" \
        vhs -q -o "$assets/$tape.gif" "$here/$tape.tape"
done

rm -rf "$work"
