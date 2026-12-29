#!/bin/sh
# SPDX-License-Identifier: MIT
# Build the helpers into build/. measure is required; the two language hosts are
# built only when the matching system library is present.
set -eu
cd "$(dirname "$0")/.."
CC=${CC:-cc}
CFLAGS=${NATIVE_CFLAGS:--O2 -std=c11 -Wall -Wextra -Werror}
mkdir -p build

$CC $CFLAGS -o build/measure native/measure.c

find_lib() {
    for d in /usr/lib /usr/lib64 /usr/local/lib /usr/lib/*-linux-gnu "${PREFIX:-/nonexistent}/lib"; do
        for f in "$d"/$1; do
            if [ -f "$f" ]; then echo "$f"; return 0; fi
        done
    done
    return 1
}

host() { # name source library-pattern
    rm -f "build/$1"
    if lib=$(find_lib "$3"); then
        if $CC $CFLAGS -o "build/$1" "native/$2" "$lib" -lm; then
            echo "built build/$1 against $lib"
        else
            echo "warning: could not build build/$1 (skipped)" >&2
            rm -f "build/$1"
        fi
    else
        echo "note: $3 not found, build/$1 skipped"
    fi
}

host lua_host lua_host.c 'liblua5.4.so*'
host duk_host duk_host.c 'libduktape.so*'
