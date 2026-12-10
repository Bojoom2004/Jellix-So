#!/bin/bash
# build.sh — jx_probe.app, зарезервированный слот 0x65400000.
set -e
HERE=$(cd "$(dirname "$0")" && pwd)
N=jx_probe
V=0x65400000
O=${1:-"$HERE/out"}
B=/tmp/claude-0/b66
mkdir -p "$O"
cd /tmp/claude-0/t40c/T40_new
python3 scripts/t40m.py "$HERE/jx_probe.c" --type app --vaddr "$V" --name "$N" \
  -I "$B/act" -I "$B/core" -I "$B/ui" --out "$O" \
  --cflag=-std=gnu99 --cflag=-include --cflag=types.h -D JX_TARGET_ACT
