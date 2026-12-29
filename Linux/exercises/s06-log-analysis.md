# Session 06 Exercise: Log Analysis (`log-analyzer.sh`)

**Goal:** Build a reusable Bash log analysis script (`Linux/shell-scripting/log-analyzer.sh`) that summarizes log volume, counts `ERROR` and `WARNING` entries safely under strict mode, ranks the top 3 recurring errors, and optionally exports alert lines to a separate file.

---

## Script Location

- `Linux/shell-scripting/log-analyzer.sh` (permissions: `750`)

## Key Engineering Practices Applied

- `set -euo pipefail`: Enforces fail-fast execution while guarding zero-match `grep` calls with `|| true`.
- `[[ ! -f "$LOG_FILE" ]]`: Validates that the input path exists and is a regular file.
- `grep "ERROR" "$LOG_FILE" | cut -d' ' -f4- | sort | uniq -c | sort -nr | head -n 3`: Strips date, time, and severity columns so identical errors across different timestamps group together accurately.
- Optional `[output_file]` parameter (`OUTPUT_FILE="${2:-}"`) using `>` overwrite so repeated runs stay idempotent.

---

## Verification 1 — Analyze Failure Log & Export Alerts

**Command:**

```bash
./Linux/shell-scripting/log-analyzer.sh Linux/exercises/s06-sandbox/etl_pipeline.log Linux/exercises/s06-sandbox/alerts.log
```

**Output:**

```text
file_name: 'Linux/exercises/s06-sandbox/etl_pipeline.log'
total_lines: '12'
error_count: '5'
warning_count: '3'
      3 Connection timeout to Snowflake warehouse
      2 Failed to parse JSON record in batch_04

saved ERROR/WARNING line to: 'Linux/exercises/s06-sandbox/alerts.log'
```

**Exported `alerts.log`:**

```text
2026-12-29 02:01:05 WARNING Null values detected in customer_id (4 rows)
2026-12-29 02:01:30 ERROR Connection timeout to Snowflake warehouse
2026-12-29 02:02:15 ERROR Connection timeout to Snowflake warehouse
2026-12-29 02:03:00 WARNING Schema drift detected on column: discount_pct
2026-12-29 02:03:20 ERROR Failed to parse JSON record in batch_04
2026-12-29 02:04:10 ERROR Connection timeout to Snowflake warehouse
2026-12-29 02:04:55 WARNING Slow query execution (>30s) on staging_orders
2026-12-29 02:05:10 ERROR Failed to parse JSON record in batch_04
```

---

## Verification 2 — Clean Log (Zero-Match Edge Case)

**Command:**

```bash
./Linux/shell-scripting/log-analyzer.sh Linux/exercises/s06-sandbox/clean_pipeline.log
```

**Output:**

```text
file_name: 'Linux/exercises/s06-sandbox/clean_pipeline.log'
total_lines: '3'
error_count: '0'
warning_count: '0'
None
```
