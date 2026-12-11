#!/usr/bin/env bash
# 下载 Loyalsoldier/surge-rules 的 direct.txt，按每 9999 行切分为 direct_part_NN.txt
set -euo pipefail

SRC="https://cdn.jsdelivr.net/gh/Loyalsoldier/surge-rules@release/ruleset/direct.txt"
LINES=9999
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

echo "==> 下载 $SRC"
curl -fsSL "$SRC" -o "$TMP/direct.txt"

TOTAL=$(wc -l < "$TMP/direct.txt" | tr -d ' ')
echo "==> 共 $TOTAL 行，按每 $LINES 行切分"

rm -f "$DIR"/direct_part_*.txt
split -l "$LINES" -a 2 "$TMP/direct.txt" "$TMP/part_"

i=1
for f in "$TMP"/part_*; do
  n=$(printf "%02d" "$i")
  mv "$f" "$DIR/direct_part_${n}.txt"
  i=$((i + 1))
done

echo "==> 生成 $((i - 1)) 个文件"
wc -l "$DIR"/direct_part_*.txt
