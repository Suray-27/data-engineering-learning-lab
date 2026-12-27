# Linux Text Processing (`awk`, `sed`, `cut`, `sort`, `uniq`)

Quick reference for inspecting CSVs, cleaning malformed data, deduplicating values, and aggregating columns directly from the terminal before reaching for Python or PySpark.

## Command Comparison

| Command | Best For | Common Data Engineering Use Case |
| :--- | :--- | :--- |
| `cut` | Extracting fixed columns by delimiter or character position | Pull specific columns (e.g., `region`, `user_id`) from a CSV |
| `sort` + `uniq` | Ordering lines and counting/removing adjacent duplicates | Build frequency counts or deduplicate ID lists |
| `sed` | Stream editing (find-and-replace, deleting lines) | Replace `NULL` placeholders, strip `\r`, or drop bad rows |
| `awk` | Pattern scanning, column filtering, and numeric aggregation | Filter rows by condition or sum a numeric column across a file |

---

## Core Patterns

### `sed` — Search, replace, and transform streams

```bash
# Replace all occurrences of NULL with 0 and write to a new file
sed 's/NULL/0/g' orders.csv > cleaned_orders.csv

# Edit in-place (-i) and delete line 1 (e.g., drop a header)
sed -i '1d' dirty.csv
```

- `s/old/new/g`: Substitute `old` with `new` globally (`g`) across every match on each line
- Prefer `>` (overwrite) over `>>` (append) when generating clean files so re-runs stay idempotent

### `cut`, `sort`, and `uniq` — Extract columns and count frequencies

```bash
# Skip CSV header, extract column 2, count occurrences, sort highest to lowest
tail -n +2 cleaned_orders.csv | cut -d',' -f2 | sort | uniq -c | sort -nr
```

- `tail -n +2`: Output starting from line 2 (skips header row)
- `cut -d',' -f2`: Split on comma delimiter (`-d','`) and take field 2 (`-f2`)
- `sort | uniq -c`: `uniq` only collapses adjacent duplicates, so always `sort` first; `-c` prefixes each line with its count
- `sort -nr`: Numeric (`-n`) reverse (`-r`) sort

### `awk` — Filter rows and compute aggregates

```bash
# Filter rows (skip header, status == COMPLETED, amount > 500)
awk -F',' 'NR>1 && $3 == "COMPLETED" && $4 > 500 {print $1, $4}' cleaned_orders.csv

# Sum column 4 for COMPLETED orders only
awk -F',' 'NR>1 && $3 == "COMPLETED" {sum += $4} END {print "Total:", sum}' cleaned_orders.csv
```

- `-F','`: Set input field separator to comma
- `NR>1`: Skip the header row (`NR` = current record/line number)
- `$1`, `$2`, `$NF`: First, second, and last column (`$0` = full line)
- `END { ... }`: Runs once after all lines are processed (ideal for totals and summaries)
