#!/usr/bin/env bash
set -euo pipefail

root=$(cd "$(dirname "$0")" && pwd)
install -D -m 0755 "$root/write-log.sh" /usr/local/libexec/sr4/write-log.sh
install -D -m 0644 "$root/mytest.service" /etc/systemd/system/mytest.service
systemctl daemon-reload
systemctl start mytest.service
