# Session 04 Exercise: Linux Process Management

**Goal:** Practice backgrounding a simulated ETL worker, inspecting process states with `ps`, capturing a batch resource snapshot with `top`, and gracefully stopping the job with `kill`.

---

## Task 1 — Run a background job and verify logs (`jobs`, `tail`)

**Prompt:** Start `./etl_worker.sh` in the background, inspect active jobs with `jobs -l`, and verify log output with `tail`.

**Commands:**

```bash
./etl_worker.sh &
jobs -l
tail -n 3 worker.log
```

**Output:**

```text
[1]+   790 Stopped                    ./etl_worker.sh
[2]-   828 Running                    ./etl_worker.sh &

2026-12-28 14:34:59 INFO  Processing batch 12...
2026-12-28 14:35:09 INFO  Processing batch 13...
2026-12-28 14:35:19 INFO  Processing batch 14...
```

---

## Task 2 — Inspect running processes (`ps aux`)

**Prompt:** Filter `ps aux` for `etl_worker` without matching the `grep` command itself.

**Command:**

```bash
ps aux | grep "[e]tl_worker"
```

**Output:**

```text
xander       790  0.0  0.0   4948  3720 pts/0    T    14:32   0:00 bash ./etl_worker.sh
xander       828  0.0  0.0   4948  3732 pts/0    S    14:33   0:00 bash ./etl_worker.sh
```

*Note: PID `790` is in state `T` (Stopped) while PID `828` is in state `S` (Sleeping/waiting between batches).*

---

## Task 3 — Capture a non-interactive resource snapshot (`top`)

**Prompt:** Run `top` in batch mode for 1 iteration and display the top 15 lines.

**Command:**

```bash
top -b -n 1 | head -n 15
```

**Output:**

```text
top - 14:36:51 up 17 min,  1 user,  load average: 0.01, 0.01, 0.00
Tasks:  30 total,   1 running,  27 sleeping,   2 stopped,   0 zombie
%Cpu(s):  0.0 us,  0.0 sy,  0.0 ni,100.0 id,  0.0 wa,  0.0 hi,  0.0 si,  0.0 st
MiB Mem :   5928.6 total,   5454.5 free,    484.2 used,    132.0 buff/cache
MiB Swap:   4096.0 total,   4096.0 free,      0.0 used.   5444.4 avail Mem

    PID USER      PR  NI    VIRT    RES    SHR S  %CPU  %MEM     TIME+ COMMAND
      1 root      20   0   24248  12320   8492 S   0.0   0.2   0:00.65 systemd
      2 root      20   0    3804   2504   2376 S   0.0   0.0   0:00.01 init-sy+
      3 root      20   0    3664   2136   2040 S   0.0   0.0   0:00.00 init-wa+
      8 root      20   0    3804   2276   2168 S   0.0   0.0   0:00.00 init
     48 root      19  -1   50668  13200  11912 S   0.0   0.2   0:00.20 systemd+
     65 systemd+  20   0   22308   9680   7236 S   0.0   0.2   0:00.08 systemd+
     90 root      20   0   35052   9152   6380 S   0.0   0.2   0:00.76 systemd+
    110 root      20   0    2888   1488   1356 S   0.0   0.0   0:00.04 chronyd+
```

---

## Task 4 — Gracefully terminate the worker (`kill`)

**Prompt:** Send `SIGTERM` to the background worker PID and verify no `etl_worker` processes remain.

**Commands:**

```bash
kill 828
ps aux | grep "[e]tl_worker"
```

**Output:**

```text
[2]-  Terminated                 ./etl_worker.sh
```
