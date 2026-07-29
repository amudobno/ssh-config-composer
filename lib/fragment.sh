#!/usr/bin/env bash
# Fragment discovery and ordering helpers.

list_fragments() {
    local dir=$1
    [ -d "$dir" ] || return 0
    find "$dir" -maxdepth 1 -type f -name '*.conf' -print | LC_ALL=C sort
}

fragment_count() {
    local dir=$1
    list_fragments "$dir" | wc -l | tr -d ' '
}
