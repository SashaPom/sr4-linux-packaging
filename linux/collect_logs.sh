#!/usr/bin/env bash
set -euo pipefail

output=${1:-logs.txt}
{
    printf '%s\n' '--- Останні 10 записів системного журналу ---'
    journalctl --system -n 10 --no-pager -o short-iso
    printf '\n%s\n' '--- OpenSSH, юніт ssh.service ---'
    journalctl -u ssh.service -n 10 --no-pager -o short-iso
} > "$output"
cat "$output"
