# Linux Process Management (`ps`, `top`, `kill`, `jobs`)

Quick reference for inspecting running ETL jobs, monitoring CPU/memory pressure, controlling background shell jobs, and gracefully terminating stuck processes.

## Command Comparison

| Command | Purpose | Common Data Engineering Use Case |
| :--- | :--- | :--- |
| `ps` | Point-in-time snapshot of running processes | Find the exact PID and state of a hung Python or Spark job |
| `top` | Live monitor of CPU, memory, load, and tasks | Identify which worker or executor is spiking RAM/CPU |
| `kill` | Send a signal (`SIGTERM`, `SIGKILL`) to a PID | Gracefully stop or force-kill a frozen pipeline |
| `jobs` / `fg` / `bg` | Manage background and suspended jobs in the current shell | Run a long script in the background and bring it back when needed |

---

## Core Patterns

### `ps` — Inspect running processes

```bash
# Snapshot of all processes (user, PID, CPU%, MEM%, state, command)
ps aux

# Filter by process name without matching the grep process itself
ps aux | grep "[e]tl_worker"

# Quick PID + command lookup by name
pgrep -af "etl_worker"
```

**Common `STAT` (Process State) Codes:**
- `R`: Running or runnable
- `S`: Interruptible sleep (waiting for an event or `sleep`)
- `T`: Stopped/suspended (e.g., paused with `Ctrl+Z`)
- `Z`: Zombie (terminated, waiting for parent process to reap it)

### `top` — Resource monitoring

```bash
# Interactive mode (press M to sort by Memory, P by CPU, q to quit)
top

# Non-interactive single snapshot (-b batch mode, -n 1 iteration)
top -b -n 1 | head -n 15
```

### `kill` — Terminate or signal a process

```bash
# Graceful stop (SIGTERM / signal 15 — default). Allows cleanup and flushing buffers.
kill <PID>

# Force kill (SIGKILL / signal 9). Last resort — immediate termination.
kill -9 <PID>
```

### `jobs`, `&`, `bg`, `fg` — Shell job control

```bash
# Start a script in the background
./etl_worker.sh &

# List active/stopped jobs with their PIDs (-l)
jobs -l

# Resume a stopped job in the background or foreground
bg %1
fg %1
```
