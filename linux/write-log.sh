#!/usr/bin/env sh
set -eu

while :; do
    line="$(date -Is) mytest: сервіс працює"
    printf '%s\n' "$line" >> test.log
    printf '%s\n' "$line"
    sleep 60
done
