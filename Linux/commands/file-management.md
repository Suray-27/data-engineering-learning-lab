# Linux File Management (`find`, `grep`, `locate`, `du`)

Quick reference for locating files, inspecting pipeline logs, and auditing disk usage in data engineering environments.

## Command Comparison

| Command | Searches | Speed | Common Data Engineering Use Case |
| :--- | :--- | :--- | :--- |
| `find` | File metadata (name, size, age, type) live on disk | Slower | Identify old `.csv`/`.parquet` staging files for cleanup or archiving |
| `grep` | Text patterns inside files | Fast | Extract `ERROR`, `WARN`, or `Timeout` lines from ETL/Airflow logs |
| `locate` | Filenames via a pre-built index (`mlocate`/`plocate`) | Instant | Quickly locate config files (`airflow.cfg`, `spark-defaults.conf`) |
| `du` | Disk usage of files and directories | Fast | Audit which staging or temp directory is consuming disk space |

---

## Core Patterns

### `find` — Search by metadata

```bash
# Find all CSV files larger than 10MB and older than 7 days
find . -type f -iname "*.csv" -size +10M -mtime +7
```

- `-type f`: Files only (`d` for directories)
- `-iname`: Case-insensitive filename match
- `-size +10M`: Larger than 10 megabytes (`-10M` for smaller)
- `-mtime +7`: Modified more than 7 days ago

### `grep` — Search inside files

```bash
# Recursive search with line numbers and extended regex
grep -rnE "ERROR|WARN" ./logs/

# Show 2 lines of context before and after each match
grep -n -C 2 "Exception" ./logs/pipeline.log
```

- `-r`: Recursive through subdirectories
- `-n`: Print line numbers
- `-E`: Extended regex (enables `|` OR operator)
- `-i`: Case-insensitive match
- `-c`: Count matching lines per file

### `locate` — Instant indexed search

```bash
# Refresh the local file index before searching new files
sudo updatedb

# Case-insensitive filename lookup
locate -i "etl_2026_12_26.log"
```

### `du` — Disk usage audit

```bash
# Folder sizes (1 level deep), human-readable, sorted largest to smallest
du -h --max-depth=1 . | sort -hr
```

- `-h`: Human-readable units (`K`, `M`, `G`)
- `--max-depth=1`: Limit output to immediate subdirectories
- `sort -hr`: Reverse human-numeric sort
