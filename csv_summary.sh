#!/usr/bin/env bash
# Inspect a CSV file's line count, byte size, and column count.
# Optionally normalize decimal commas -> dots ONLY for semicolon-delimited CSVs
# (common in Brazilian/European Excel exports), preventing delimiter corruption.
#
# Usage:
#   ./csv_summary.sh input.csv
#   ./csv_summary.sh input.csv --delimiter ';' --normalize output_clean.csv

set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <input.csv> [--delimiter <char>] [--normalize <output.csv>]" >&2
  exit 1
fi

INPUT_CSV="$1"
shift
DELIMITER=","
NORMALIZE=false
OUTPUT_CSV=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --delimiter)
      DELIMITER="${2:-}"
      shift 2
      ;;
    --normalize)
      NORMALIZE=true
      OUTPUT_CSV="${2:-}"
      shift 2
      ;;
    *)
      echo "Error: unknown argument '$1'" >&2
      exit 1
      ;;
  esac
done

if [[ ! -f "$INPUT_CSV" ]]; then
  echo "Error: file not found: $INPUT_CSV" >&2
  exit 1
fi

LINES=$(wc -l < "$INPUT_CSV" | tr -d ' ')
BYTES=$(wc -c < "$INPUT_CSV" | tr -d ' ')
COLS=$(head -n1 "$INPUT_CSV" | tr "$DELIMITER" '\n' | wc -l | tr -d ' ')

echo "File:      $INPUT_CSV"
echo "Delimiter: '$DELIMITER'"
echo "Lines:     $LINES"
echo "Size:      $BYTES bytes"
echo "Columns:   $COLS"

if [[ "$NORMALIZE" == true ]]; then
  if [[ -z "$OUTPUT_CSV" ]]; then
    echo "Error: provide an output file path after --normalize" >&2
    exit 1
  fi
  if [[ "$DELIMITER" == "," ]]; then
    echo "Error: refusing to convert decimal commas inside a comma-delimited CSV (would corrupt delimiters). Pass --delimiter ';' for semicolon-delimited exports." >&2
    exit 1
  fi
  if [[ "$INPUT_CSV" -ef "$OUTPUT_CSV" ]]; then
    echo "Error: input and output must be different files" >&2
    exit 1
  fi
  
  sed -E 's/([0-9]),([0-9])/\1.\2/g' "$INPUT_CSV" > "$OUTPUT_CSV"
  echo "Normalized decimal commas -> $OUTPUT_CSV"
fi
