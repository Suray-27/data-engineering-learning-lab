# Session 03 Exercise: Linux Text Processing

**Goal:** Practice `sed`, `cut`, `sort`, `uniq`, and `awk` on a sample `orders.csv` dataset with `NULL` values, mixed statuses, and numeric amounts.

---

## Task 1 — Replace `NULL` values with `0` (`sed`)

**Prompt:** Replace all `NULL` values in `orders.csv` with `0` and save the cleaned output to `cleaned_orders.csv` without modifying the original file.

**Commands:**

```bash
sed 's/NULL/0/g' orders.csv > cleaned_orders.csv
cat cleaned_orders.csv
```

**Output:**

```text
order_id,region,status,amount
1001,South,COMPLETED,450
1002,North,FAILED,1200
1003,South,COMPLETED,0
1004,West,COMPLETED,890
1005,North,COMPLETED,1500
1006,South,FAILED,300
1007,East,COMPLETED,2100
1008,North,COMPLETED,0
1009,South,COMPLETED,750
1010,West,FAILED,620
```

---

## Task 2 — Count orders per region (`tail`, `cut`, `sort`, `uniq`)

**Prompt:** Skip the header row, count how many orders belong to each `region`, and sort from highest count to lowest.

**Command:**

```bash
tail -n +2 cleaned_orders.csv | cut -d',' -f2 | sort | uniq -c | sort -nr
```

**Output:**

```text
      4 South
      3 North
      2 West
      1 East
```

---

## Task 3 — Filter completed high-value orders (`awk`)

**Prompt:** Print `order_id` and `amount` for all `COMPLETED` orders where `amount` is greater than `500`.

**Command:**

```bash
awk -F',' 'NR>1 && $3 == "COMPLETED" && $4 > 500 {print $1, $4}' cleaned_orders.csv
```

**Output:**

```text
1004 890
1005 1500
1007 2100
1009 750
```

---

## Task 4 — Aggregate total revenue for completed orders (`awk`)

**Prompt:** Calculate the sum of `amount` for `COMPLETED` orders only.

**Command:**

```bash
awk -F',' 'NR>1 && $3 == "COMPLETED" {sum += $4} END {print "Total:", sum}' cleaned_orders.csv
```

**Output:**

```text
Total: 5690
```
