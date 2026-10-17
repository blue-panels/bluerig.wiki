#!/bin/sh
# Build calc and copy it to the hosts named on the command line.
set -eu

prefix=${PREFIX:-/usr/local}
build=${BUILD_DIR:-build}
name=${0##*/}

if [ $# -eq 0 ]; then
    echo "usage: $name HOST..." >&2
    exit 1
fi

meson compile -C "$build"

for host in "$@"; do
    echo "deploying to ${host%%.*} ($(date +%H:%M))"
    scp "$build/calc" "$host:${prefix}/bin/" || continue
    ssh "$host" <<EOS
chmod 755 ${prefix}/bin/calc
echo "installed on \$(hostname)"
EOS
done
