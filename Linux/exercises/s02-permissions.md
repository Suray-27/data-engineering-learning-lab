# Session 02 Exercise: Linux Permissions

**Goal:** Practice `chmod`, `chown`, and `umask` on a simulated ETL script, `.env` secrets file, and staging directory.

---

## Task 1 — Make an ETL script executable (`chmod 750`)

**Prompt:** Run `./run_etl.sh` to observe the permission error, set permissions to `750`, verify with `ls -l`, and execute it again.

**Commands:**

```bash
./run_etl.sh
chmod 750 ./run_etl.sh
ls -l
./run_etl.sh
```

**Output:**

```text
-bash: ./run_etl.sh: Permission denied
-rwxr-x--- 1 xander xander   81 Dec 27 11:29 run_etl.sh
drwxr-xr-x 2 xander xander 4096 Dec 27 11:28 staging
ETL job executed successfully by xander at Sun Dec 27 11:32:13 UTC 2026
```

---

## Task 2 — Lock down a secrets file (`chmod 600`)

**Prompt:** Inspect `.env`, restrict it so only the owner can read and write it, and verify.

**Commands:**

```bash
ls -la .env
chmod 600 .env
ls -la .env
```

**Output:**

```text
-rw-r--r-- 1 xander xander 61 Dec 27 11:29 .env
-rw------- 1 xander xander 61 Dec 27 11:29 .env
```

---

## Task 3 — Test `umask 027` on newly created files and folders

**Prompt:** Check current `umask`, set `umask 027`, create `staging/sensitive.csv` and `staging/export`, and inspect the resulting permissions.

**Commands:**

```bash
umask
(umask 027 && touch staging/sensitive.csv && mkdir staging/export)
ls -la staging/
```

**Output:**

```text
0022
total 12
drwxr-xr-x 3 xander xander 4096 Dec 27 11:38 .
drwxr-xr-x 3 xander xander 4096 Dec 27 11:29 ..
drwxr-x--- 2 xander xander 4096 Dec 27 11:38 export
-rw-r----- 1 xander xander    0 Dec 27 11:38 sensitive.csv
```

---

## Task 4 — Change and restore directory ownership (`chown -R`)

**Prompt:** Recursively change `staging/` ownership to `root:root`, verify, and revert back to `$USER:$USER`.

**Commands:**

```bash
sudo chown -R root:root staging
ls -la staging/
sudo chown -R $USER:$USER staging
ls -la staging/
```

**Output:**

```text
total 12
drwxr-xr-x 3 root   root   4096 Dec 27 11:38 .
drwxr-xr-x 3 xander xander 4096 Dec 27 11:29 ..
drwxr-x--- 2 root   root   4096 Dec 27 11:38 export
-rw-r----- 1 root   root      0 Dec 27 11:38 sensitive.csv

total 12
drwxr-xr-x 3 xander xander 4096 Dec 27 11:38 .
drwxr-xr-x 3 xander xander 4096 Dec 27 11:29 ..
drwxr-x--- 2 xander xander 4096 Dec 27 11:38 export
-rw-r----- 1 xander xander    0 Dec 27 11:38 sensitive.csv
```
