#!/bin/bash
# build.sh — jx_probe.app, слот 0x65400000
set -e
HERE=$(cd "$(dirname "$0")" && pwd)
O=${1:-"$HERE/out"}
: "${JX_SRC:?каталог source Jellix}"
: "${JX_T40:?каталог T40_tool}"
JX_SRC=$(cd "$JX_SRC" && pwd); JX_T40=$(cd "$JX_T40" && pwd)
DRV=${DRV:-}
INC=()
if [ -n "$DRV" ]; then INC=(-I "$(cd "$DRV" && pwd)"); fi
S="$JX_T40/scripts/t40m.py"
[ -f "$S" ] || S="$JX_T40/scripts/t40.py"
if [ ! -f "$S" ]; then
  echo "Нет t40m.py/t40.py. Запусти: python3 \\$JX_SRC/tools/patch_t40.py \\$JX_T40" >&2; exit 1
fi
test -f "$JX_SRC/act/act_hal.c"; test -f "$JX_SRC/act/act_audio.c"
mkdir -p "$O"; cd "$JX_T40"
python3 "$S" "$HERE/jx_probe.c" "$JX_SRC/act/act_hal.c" "$JX_SRC/act/act_audio.c" \
  --type app --vaddr 0x65400000 --name jx_probe \
  -I "$JX_SRC/act" -I "$JX_SRC/core" -I "$JX_SRC/ui" "${INC[@]}" \
  --out "$O" --cflag=-std=gnu99 --cflag=-include --cflag=types.h -D JX_TARGET_ACT
