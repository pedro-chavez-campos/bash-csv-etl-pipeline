#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
printf 'name;value\nalpha;1,25\n' > "$tmp/input.csv"
cp "$tmp/input.csv" "$tmp/original.csv"
printf 'name;value\nalpha;1.25\n' > "$tmp/expected.csv"
bash csv_summary.sh "$tmp/input.csv" --delimiter ';' --normalize "$tmp/output.csv" > "$tmp/summary"
cmp "$tmp/expected.csv" "$tmp/output.csv"
cmp "$tmp/original.csv" "$tmp/input.csv"
grep -Eq 'Lines: *2$' "$tmp/summary"
grep -Eq 'Columns: *2$' "$tmp/summary"
if bash csv_summary.sh "$tmp/input.csv" --delimiter ';' --normalize "$tmp/input.csv" > /dev/null 2>&1; then echo "same path accepted" >&2; exit 1; fi
cmp "$tmp/original.csv" "$tmp/input.csv"
ln "$tmp/input.csv" "$tmp/alias.csv"
if bash csv_summary.sh "$tmp/input.csv" --delimiter ';' --normalize "$tmp/alias.csv" > /dev/null 2>&1; then echo "same inode accepted" >&2; exit 1; fi
cmp "$tmp/original.csv" "$tmp/input.csv"
if bash csv_summary.sh "$tmp/input.csv" --normalize "$tmp/comma.csv" > /dev/null 2>&1; then echo "comma delimiter accepted" >&2; exit 1; fi
test ! -e "$tmp/comma.csv"
if bash csv_summary.sh "$tmp/missing.csv" > /dev/null 2>&1; then echo "missing input accepted" >&2; exit 1; fi
echo "csv_summary tests passed"
