#! /usr/bin/env bash

set -euo pipefail

if [[ $# -lt 1 ]]; then
   echo "log file required: <log_file> [output_file]" >&2
   exit 1
fi

LOG_FILE="$1"
OUTPUT_FILE="${2:-}"

if [[ ! -f "$LOG_FILE" ]]; then
   echo "Invalid file: '$LOG_FILE'" >&2
   exit 1
fi

ERROR_COUNT="$(grep -c "ERROR" "$LOG_FILE" || true)"
WARNING_COUNT="$(grep -c "WARNING" "$LOG_FILE" || true)"
TOTAL_LINES="$(wc -l < "$LOG_FILE")"

echo "file_name: '$LOG_FILE'"
echo "total_lines: '$TOTAL_LINES'"
echo "error_count: '$ERROR_COUNT'"
echo "warning_count: '$WARNING_COUNT'"

if [[ "$ERROR_COUNT" -eq 0 ]]; then
   echo "None"
else
grep "ERROR" "$LOG_FILE" | cut -d' ' -f4- | sort | uniq -c | sort -nr | head -n 33
fi

if [[ -n "$OUTPUT_FILE" ]]; then
   grep -E "ERROR|WARNING" "$LOG_FILE" > "$OUTPUT_FILE" || true
   echo ""
   echo "saved ERROR/WARNING line to: '$OUTPUT_FILE'"
fi

