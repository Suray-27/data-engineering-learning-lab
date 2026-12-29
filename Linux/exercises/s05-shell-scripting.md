# Session 05 Exercise: Shell Scripting (`backup.sh`)

**Goal:** Build a reusable, production-style Bash backup script (`Linux/shell-scripting/backup.sh`) with strict mode, argument validation, timestamped `.tar.gz` archiving, and retention cleanup.

---

## Script Location

- `Linux/shell-scripting/backup.sh` (permissions: `750`)

## Key Engineering Practices Applied

- `set -euo pipefail`: Fails fast on command errors, unset variables, or broken pipes.
- Positional arguments with defaults: `<source_dir>`, `<backup_dir>`, and `[retention_days]` (defaults to `7`).
- `tar -czf "$ARCHIVE_PATH" -C "$SOURCE_DIR" .`: Packs directory contents cleanly without embedding parent paths.
- `find "$BACKUP_DIR" -type f -iname "*.tar.gz" -mtime +"$RETENTION_DAYS" -delete`: Enforces backup retention automatically.

---

## Verification 1 — Argument Validation (Error Handling)

**Command:**

```bash
./Linux/shell-scripting/backup.sh
```

**Output (exit code `1`):**

```text
Usage: ./Linux/shell-scripting/backup.sh <source_dir> <backup_dir> [retention_days]
```

---

## Verification 2 — Backup Creation & Retention Cleanup

**Command:**

```bash
./Linux/shell-scripting/backup.sh Linux/exercises/s05-sandbox/source_data Linux/exercises/s05-sandbox/backups 7
```

**Output:**

```text
[2026-12-29 14:48:20] Starting backup of 'Linux/exercises/s05-sandbox/source_data'...
[2026-12-29 14:48:20] Backup created: 'Linux/exercises/s05-sandbox/backups/backup_20261229_144820.tar.gz' (size: 4.0K)
[2026-12-29 14:48:20] Retention cleanup complete (>7 days)
```

---

## Verification 3 — Inspect Backup Directory

**Command:**

```bash
ls -lh Linux/exercises/s05-sandbox/backups
```

**Output:**

```text
total 12K
-rw-r--r-- 1 xander xander 306 Dec 29 14:39 backup_20261229_143927.tar.gz
-rw-r--r-- 1 xander xander 306 Dec 29 14:41 backup_20261229_144143.tar.gz
-rw-r--r-- 1 xander xander 273 Dec 29 14:48 backup_20261229_144820.tar.gz
```

*`backup_old_test.tar.gz` (10 days old) was automatically deleted by the retention step.*
