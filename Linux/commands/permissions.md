# Linux Permissions (`chmod`, `chown`, `umask`)

Quick reference for managing file permissions, ownership, and default creation masks in data engineering environments (Airflow, Cron, Docker, and secrets management).

## Reading `ls -l` Output

```text
-rwxr-x---  1 xander xander  81 Dec 27 11:29 run_etl.sh
│└┬┘└┬┘└┬┘    └──┬─┘ └──┬─┘
│ │  │  │        │      └── Group owner
│ │  │  │        └───────── User owner
│ │  │  └────────────────── Others (o): --- (no access)
│ │  └───────────────────── Group  (g): r-x (read + execute)
│ └──────────────────────── User   (u): rwx (read + write + execute)
└────────────────────────── Type: - (file), d (directory), l (symlink)
```

## Octal Permission Reference (`r=4`, `w=2`, `x=1`)

| Octal | Symbolic | Permission Meaning | Common Data Engineering Use Case |
| :--- | :--- | :--- | :--- |
| `755` | `rwxr-xr-x` | Owner: all; Group/Others: read + execute | Executable scripts (`backup.sh`) and shared directories |
| `750` | `rwxr-x---` | Owner: all; Group: read + execute; Others: none | Team ETL/pipeline scripts |
| `644` | `rw-r--r--` | Owner: read + write; Group/Others: read only | Non-sensitive data files (`.csv`, `.sql`, configs) |
| `640` | `rw-r-----` | Owner: read + write; Group: read only; Others: none | Team-only staging data |
| `600` | `rw-------` | Owner: read + write only | Secrets (`.env`, `.pem` SSH keys, service account JSON) |

---

## Core Patterns

### `chmod` — Change file/directory permissions

```bash
# Octal mode (explicit, preferred in scripts and CI/CD)
chmod 750 ./run_etl.sh
chmod 600 .env
chmod -R 755 ./scripts/

# Symbolic mode (quick edits)
chmod +x run_etl.sh
chmod u+x,go-rwx secrets.env
```

- `-R`: Apply permissions recursively to a directory and its contents

### `chown` — Change user and group ownership

```bash
# Change owner and group recursively (requires sudo when transferring ownership)
sudo chown -R root:root staging
sudo chown -R $USER:$USER staging
```

- Format: `chown [user]:[group] <path>`
- `-R`: Apply ownership changes recursively

### `umask` — Default permission mask for new files and directories

Linux subtracts `umask` from base permissions (`666` for files, `777` for directories):

```bash
# Check current umask
umask

# Apply stricter mask inside a subshell (avoids changing the main shell session)
(umask 027 && touch staging/sensitive.csv && mkdir staging/export)
```

| `umask` | New File Permissions (`666 - mask`) | New Directory Permissions (`777 - mask`) | Use Case |
| :--- | :--- | :--- | :--- |
| `0022` | `644` (`rw-r--r--`) | `755` (`rwxr-xr-x`) | Standard Linux default |
| `0027` | `640` (`rw-r-----`) | `750` (`rwxr-x---`) | Team staging folders |
| `0077` | `600` (`rw-------`) | `700` (`rwx------`) | Private secrets / restricted exports |
