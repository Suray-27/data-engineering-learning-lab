# Session 01 Exercise: Linux File Management

**Goal:** Practice `find`, `grep`, `du`, and `locate` against a simulated ETL directory (`logs/`, `staging/`, `archive/`).

---

## Task 1 — Find large, old CSV files

**Prompt:** List all `.csv` files larger than 10MB and older than 7 days.

**Command:**

```bash
find . -type f -iname "*.csv" -size +10M -mtime +7
```

**Output:**

```text
./archive/old_dump.csv
```

---

## Task 2 — Extract `ERROR` and `WARN` entries from logs

**Prompt:** Search across `logs/` and return the filename, line number, and text for every `ERROR` or `WARN` line.

**Command:**

```bash
grep -rnE "ERROR|WARN" ./logs/
```

**Output:**

```text
./logs/etl_2026_12_25.log:2:2026-12-25 02:01:14 WARN  Null values detected in customer_id (4 rows)
./logs/etl_2026_12_25.log:3:2026-12-25 02:03:45 ERROR Connection timeout to upstream API
./logs/etl_2026_12_25.log:5:2026-12-25 02:05:12 ERROR Failed to write batch_04.parquet: Disk quota exceeded
./logs/etl_2026_12_26.log:2:2026-12-26 02:00:50 WARN  Schema drift detected on column: discount_pct
```

---

## Task 3 — Audit directory disk usage

**Prompt:** Print the size of each subfolder inside `s01-sandbox/` sorted from largest to smallest.

**Command:**

```bash
du -h --max-depth=1 . | sort -hr
```

**Output:**

```text
18M     .
13M     ./archive
5.1M    ./staging
12K     ./logs
```

---

## Task 4 — Locate a log file via system index

**Prompt:** Update the file index and locate `etl_2026_12_26.log`.

**Command:**

```bash
sudo updatedb
locate -i "etl_2026_12_26.log"
```

**Output:**

```text
/home/xander/projects/data-engineering-learning-lab/Linux/exercises/s01-sandbox/logs/etl_2026_12_26.log
```
