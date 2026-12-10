#!/bin/bash
# build.sh — jx_probe.app, зарезервированный слот 0x65400000.
set -e

HERE=$(cd "$(dirname "$0")" && pwd)
N=jx_probe
V=0x65400000
O=${1:-"$HERE/out"}

: "${JX_SRC:?Укажите JX_SRC — каталог source Jellix}"
: "${JX_T40:?Укажите JX_T40 — каталог T40_new}"
: "${DRV:?Укажите DRV — каталог заголовков/драйверов}"

JX_SRC=$(cd "$JX_SRC" && pwd)
JX_T40=$(cd "$JX_T40" && pwd)
DRV=$(cd "$DRV" && pwd)
mkdir -p "$O"

test -f "$JX_SRC/act/act_hal.c"
test -f "$JX_SRC/act/act_audio.c"
test -f "$JX_T40/scripts/t40m.py"

cd "$JX_T40"
python3 "$JX_T40/scripts/t40m.py" \
  "$HERE/jx_probe.c" \
  "$JX_SRC/act/act_hal.c" \
  "$JX_SRC/act/act_audio.c" \
  --type app --vaddr "$V" --name "$N" \
  -I "$JX_SRC/act" -I "$JX_SRC/core" -I "$JX_SRC/ui" -I "$DRV" \
  --out "$O" --cflag=-std=gnu99 --cflag=-include --cflag=types.h \
  -D JX_TARGET_ACT
