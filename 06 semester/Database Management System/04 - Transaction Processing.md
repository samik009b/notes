---
subject: Database Management System
Studied: false
revised: 0
Weightage:
Comments:
Links:
---

# Transaction Processing
## 4.1 Transactions and ACID Properties
A transaction is a logical unit of database work consisting of one or more reads and writes. It should transform the database from one consistent state to another when its logic is correct and it executes under suitable concurrency guarantees. A bank transfer illustrates why two modifications must be treated together: debiting one account without crediting the other is not a valid completed transfer.

```sql
START TRANSACTION;
UPDATE Account SET Balance = Balance - 500 WHERE AccountID = 1;
UPDATE Account SET Balance = Balance + 500 WHERE AccountID = 2;
COMMIT;
```

This illustrative transaction assumes both accounts exist, adequate funds and appropriate constraints/validation. Real transfers must check affected rows, authorization, balance rules, failure handling and safe retry behavior. Transaction-start syntax differs by DBMS; some use `BEGIN` or `BEGIN TRANSACTION`.

### 4.1.1 ACID properties
| Property | Definition | Example |
|---|---|---|
| Atomicity | All effects of a transaction commit, or none remain after abort/recovery | Both debit and credit or neither |
| Consistency | A correct transaction preserves declared integrity constraints and business invariants | Total balance preserved by transfer |
| Isolation | Concurrent transactions are constrained according to an isolation level | Prevent conflicting updates from producing an invalid result |
| Durability | Committed effects survive failures within the configured durability guarantees | A committed transfer survives a process crash |

Atomicity and durability are commonly supported by recovery logging. Isolation uses locks, timestamps, MVCC or related protocols. Consistency is not automatic correctness: the DBMS cannot enforce business rules that are not represented by constraints or transaction logic. ACID isolation at the strongest level is serializability; real systems also offer weaker levels for performance. Durability depends on logging configuration, storage guarantees and the failure model; a backup strategy remains necessary for media loss.

### 4.1.2 Transaction states
```mermaid
%%{init: {'flowchart': {'curve': 'step'}}}%%
flowchart TD
    A["Active"] --> P["Partially committed"]
    P --> C["Committed"]
    A --> F["Failed"]
    P --> F
    F --> B["Aborted"]
    B -->|Retry| A
    B --> T["Terminated"]
    C --> T
```

An active transaction executes statements. Partially committed means its last statement has executed but the commit is not yet assured. After commit, its effects meet the durability conditions. Failure prevents normal completion; rollback moves the transaction to aborted. It may then restart or terminate. A savepoint marks an intermediate point for partial rollback without ending the whole transaction, subject to engine support. Autocommit treats individual statements as transactions when no explicit transaction is open.

---
## 4.2 Concurrency Control and Schedules
Concurrency improves throughput, resource utilization and responsiveness by allowing transactions to overlap. However, unconstrained interleaving can violate correctness. A schedule is an ordering of operations of multiple transactions that preserves each individual transaction's operation order. Notation: $r_i(X)$ reads X, $w_i(X)$ writes X, $c_i$ commits and $a_i$ aborts transaction i.

A serial schedule executes one whole transaction before the next. A nonserial schedule interleaves operations. A serializable schedule is equivalent, under a chosen equivalence notion, to some serial schedule. It need not actually execute serially. Serializability addresses concurrent execution correctness, assuming each serial transaction is correct in isolation.

### 4.2.1 Concurrency anomalies
| Anomaly | Meaning |
|---|---|
| Lost update | Two transactions calculate from an old value; one overwrites the other's effect |
| Dirty read | A transaction reads data written by an uncommitted transaction |
| Dirty write | A transaction overwrites another transaction's uncommitted write |
| Nonrepeatable read | Re-reading a row yields a changed or deleted committed version |
| Phantom read | Repeating a predicate query produces a changed set of matching rows |
| Incorrect summary | An aggregate sees inconsistent portions of concurrent changes |
| Write skew | Transactions read overlapping data and modify different rows, jointly violating an invariant |

> [!example]- Demonstrate a lost update with balance X=100.
> T1 reads 100 and plans to add 20. T2 reads 100 and plans to subtract 10. T1 writes 120 and commits. T2 writes 90 and commits. Final X=90 rather than the serially correct 110. An atomic SQL update such as `SET X = X + 20` avoids this particular read-modify-write pattern on systems that serialize conflicting row updates; transactions spanning more data may need stronger isolation or explicit locking.

> [!example]- Show the difference between nonrepeatable and phantom reads.
> T1 reads salary of employee 7 as 40,000. T2 updates it to 45,000 and commits; T1 reads employee 7 again and sees 45,000: nonrepeatable read.
>
> T1 queries all employees with salary above 50,000 and finds 10 rows. T2 inserts a matching employee and commits; T1 repeats the predicate and finds 11 rows: phantom read. Predicate/range protection may be needed beyond locking existing rows.

### 4.2.2 SQL isolation levels
The traditional SQL-standard anomaly table describes minimum guarantees. Engines may implement stronger behavior and additional phenomena are not captured by these three columns alone.

| Isolation level | Dirty read possible? | Nonrepeatable read possible? | Phantom possible? |
|---|---|---|---|
| Read Uncommitted | Yes | Yes | Yes |
| Read Committed | No | Yes | Yes |
| Repeatable Read | No | No | Yes |
| Serializable | No | No | No |

Read Committed often uses a new committed snapshot per statement or short read locks. Repeatable Read commonly provides stable reads but its exact guarantees differ. Serializable requires effects equivalent to serial execution, possibly by locking predicates or detecting and aborting unsafe dependencies. Snapshot isolation is not automatically serializable; it can permit write skew. Transaction isolation settings, default isolation, autocommit and snapshot timing vary by DBMS.

---
## 4.3 Serializability of Schedules
### 4.3.1 Conflict equivalence and conflict serializability
Two operations conflict if they belong to different transactions, access the same data item and at least one is a write. Read-read pairs do not conflict. The three conflict types are read-write (RW), write-read (WR) and write-write (WW). Two schedules are conflict-equivalent when they contain the same operations and preserve the relative ordering of every conflicting pair. A schedule is conflict-serializable if it is conflict-equivalent to a serial schedule.

### 4.3.2 Precedence (serialization) graph
Construct a vertex for every transaction. Add a directed edge Ti→Tj whenever a conflicting operation of Ti occurs before one of Tj on the same item. The schedule is conflict-serializable if and only if the graph is acyclic. Any topological ordering provides an equivalent serial order. Ignore commit/abort operations for this graph's conflict test, but assess recoverability separately.

> [!example]- Test S = r1(X), w1(X), r2(X), w2(X), r1(Y), w1(Y), r3(Y), w3(Y).
> Conflicts on X yield T1→T2. Conflicts on Y yield T1→T3. T2 and T3 have no common data item.
> ```mermaid
> %%{init: {'flowchart': {'curve': 'step'}}}%%
> flowchart LR
>     T1 --> T2
>     T1 --> T3
> ```
> No cycle exists. Valid serial orders are T1,T2,T3 and T1,T3,T2.

> [!example]- Test S = r1(X), r2(Y), w1(Y), w2(X).
> On X, r1(X) before w2(X) gives T1→T2. On Y, r2(Y) before w1(Y) gives T2→T1.
> ```mermaid
> %%{init: {'flowchart': {'curve': 'step'}}}%%
> flowchart LR
>     T1 --> T2
>     T2 --> T1
> ```
> A directed cycle exists, so the schedule is not conflict-serializable.

### 4.3.3 View serializability
Two schedules are view-equivalent if (1) every read of an initial value remains an initial-value read, (2) every read obtains its value from the same transaction's write in both schedules (more precisely the corresponding write), and (3) the final writer of each item is the same. A view-serializable schedule is view-equivalent to a serial schedule. Conflict serializability implies view serializability, but the converse need not hold because blind writes can create conflict cycles without changing any observed reads or final writers.

> [!example]- Give a view-serializable schedule that is not conflict-serializable.
> S = w1(X), w2(X), w1(X). There are no reads. The final writer is T1. Conflict edges T1→T2 and T2→T1 form a cycle. The serial schedule T2,T1 preserves the final writer T1 and has no reads to constrain it, so S is view-serializable. This relies on blind writes (writes without prior reads of X).

View-serializability testing is NP-complete in general, whereas conflict-serializability can be checked efficiently through cycle detection. Equal final values alone are insufficient to prove either equivalence.

### 4.3.4 Recoverability, cascadelessness and strictness
A recoverable schedule requires that if Tj reads a value written by Ti, then Tj cannot commit before Ti commits. A cascadeless schedule permits reading a written value only after its writer commits; thus aborting a writer cannot force readers of its uncommitted data to abort. A strict schedule prevents other transactions from reading or writing an item written by an uncommitted transaction until that writer commits or aborts.

```mermaid
%%{init: {'flowchart': {'curve': 'step'}}}%%
flowchart TD
    A["Strict schedules"] --> B["Cascadeless schedules"]
    B --> C["Recoverable schedules"]
```

The arrows indicate implication; converses are not guaranteed. Strictness concerns uncommitted writes and is not by itself a proof of serializability. A concurrency protocol is designed to provide the desired combination.

> [!example]- Classify schedules for a transaction writing X and another reading it.
> `w1(X), r2(X), c2, a1`: nonrecoverable because T2 commits before its dependency T1 commits (T1 actually aborts).
>
> `w1(X), r2(X), c1, c2`: recoverable but not cascadeless, because T2 reads before T1 commits.
>
> `w1(X), w2(X), c1, c2`: cascadeless vacuously (no reads), but not strict because T2 writes X before T1 completes.
>
> `w1(X), c1, r2(X), w2(X), c2`: strict, cascadeless and recoverable. It is also conflict-serializable with order T1,T2.

Cascading rollback occurs when a transaction aborts after another reads its uncommitted writes, forcing dependent transactions to abort and possibly their dependents too. Strict schedules simplify undo by avoiding interference with uncommitted writes.

---
## 4.4 Lock-Based Concurrency Control
A lock restricts access to a data item while a transaction performs operations. A shared (S) lock permits reading; an exclusive (X) lock permits writing and reading by the holder. Multiple transactions may hold compatible locks simultaneously. When a requested lock conflicts with an existing one, the requester may wait or be aborted according to the protocol.

| Requested / held | S | X |
|---|---|---|
| S | Compatible | Conflict |
| X | Conflict | Conflict |

A lock manager maintains granted locks, waiting requests and ownership. Locks may cover a row, key, page, table or predicate/range. Binary locking is a simpler abstraction with locked/unlocked states, without distinguishing readers and writers. Lock conversion allows S→X upgrades and X→S downgrades when compatible and permitted by protocol.

### 4.4.1 Two-phase locking (2PL)
Two-phase locking divides a transaction into a growing phase, during which it acquires locks and releases none, and a shrinking phase, during which it releases locks and acquires none. Upgrades occur only in growing phase; downgrades occur only in shrinking phase. The lock point is the instant at which the last required lock is acquired. The ordering of lock points provides a serial order for schedules generated by standard 2PL over the locked items.

```mermaid
%%{init: {'flowchart': {'curve': 'step'}}}%%
flowchart LR
    A["Begin"] --> B["Growing: acquire or upgrade"]
    B --> C["Lock point"]
    C --> D["Shrinking: release or downgrade"]
    D --> E["End"]
```

Basic 2PL guarantees conflict serializability but can allow deadlocks and cascading aborts. A transaction cannot release a lock and later obtain another lock under basic 2PL. Correct locking must protect all relevant logical items, including predicates if phantom prevention is needed.

### 4.4.2 Variants of 2PL
| Variant | Rule | Main effect |
|---|---|---|
| Basic 2PL | Acquire then release, with no acquisition after release | Conflict serializability |
| Conservative/static 2PL | Acquire all required locks before executing; wait without holding a partial set | Prevents deadlock; requires advance lock set |
| Strict 2PL | Hold all X locks until commit/abort; otherwise follow 2PL | Conflict serializability and strict schedules |
| Rigorous 2PL | Hold both S and X locks until commit/abort | Stronger locking discipline; serialization order follows commit order for completed transactions |

Some textbooks use "strict 2PL" for holding all locks until termination; explicitly state whether only X or both S and X are retained. Strict 2PL does not eliminate deadlock.

> [!example]- Explain why releasing and reacquiring locks breaks 2PL.
> T1 obtains X(A), writes A, releases X(A), then obtains X(B). The final acquisition happens after a release, so T1 violates 2PL. Even if this particular schedule happens to be serializable, the protocol no longer guarantees it. Holding X(A) until commit is required by strict 2PL.

### 4.4.3 Multiple-granularity locking
Coarse locks reduce lock-management overhead but restrict concurrency. Fine-grained locks increase concurrency but consume memory and CPU. A hierarchy may contain database→table→page→row. Intention locks announce planned locks on descendants: IS means intention shared, IX intention exclusive, SIX shared on the current object plus intention exclusive on descendants.

| Held / requested | IS | IX | S | SIX | X |
|---|---|---|---|---|---|
| IS | Yes | Yes | Yes | Yes | No |
| IX | Yes | Yes | No | No | No |
| S | Yes | No | Yes | No | No |
| SIX | Yes | No | No | No | No |
| X | No | No | No | No | No |

Acquire locks top-down and release bottom-up under the applicable granularity and 2PL rules. Before acquiring an X row lock, hold appropriate intention-exclusive locks on ancestors. Lock escalation combines many fine-grained locks into a coarser one, reducing overhead but potentially blocking unrelated work. Predicate locking protects all rows satisfying a condition; key-range/next-key locking approximates predicate protection using index ranges, including gaps, in some engines.

### 4.4.4 Deadlocks and wait-for graphs
A deadlock occurs when transactions wait cyclically for resources held by one another. The four Coffman conditions are mutual exclusion, hold-and-wait, no preemption and circular wait. A wait-for graph has edge Ti→Tj if Ti waits for a lock held by Tj. A cycle indicates deadlock in the conventional lock-manager model.

> [!example]- Detect a deadlock between T1 and T2.
> T1 holds X(A); T2 holds X(B). T1 requests X(B), so T1 waits for T2. T2 requests X(A), so T2 waits for T1.
> ```mermaid
> %%{init: {'flowchart': {'curve': 'step'}}}%%
> flowchart LR
>     T1 -->|waits for B| T2
>     T2 -->|waits for A| T1
> ```
> The cycle is a deadlock. Abort a selected victim (e.g. T2), undo its changes, release its locks, and let T1 proceed. Retry the victim if appropriate. Unlike a precedence graph, a wait-for graph describes current resource waiting, not historical conflicting operation order.

### 4.4.5 Deadlock handling
Prevention eliminates a necessary deadlock condition. Acquire locks in a consistent global order to prevent circular wait, or use conservative 2PL. Timestamp-based prevention uses transaction age:

| Scheme | Older requester vs younger holder | Younger requester vs older holder |
|---|---|---|
| Wait-die | Older waits | Younger aborts (dies) |
| Wound-wait | Older forces younger to abort (wounds) | Younger waits |

A smaller timestamp represents an older transaction. Wait-die is nonpreemptive; wound-wait is preemptive. Retaining the original timestamp on retry helps prevent starvation. In detection-based schemes, periodically examine wait-for cycles, choose a victim based on rollback cost/age/resources and abort it. Timeouts are simpler but can abort transactions that are merely slow. Starvation means a transaction is indefinitely delayed, not necessarily because of a cycle; fairness and retry policies mitigate it.

In applications, keep transactions short, access rows in a consistent order and retry entire aborted transactions using bounded backoff. A deadlock is often a normal concurrency failure mode rather than database corruption.

---
## 4.5 Timestamp-Based Concurrency Control
Timestamp ordering assigns each transaction a unique timestamp TS(Ti), defining its intended serial order. Each data item X has a read timestamp RTS(X), the greatest timestamp of a successful reader, and a write timestamp WTS(X), the greatest timestamp of a successful writer. Initially both may be zero. This basic algorithm is a theoretical single-version protocol, separate from wall-clock timestamp columns in application tables.

### 4.5.1 Basic timestamp ordering (TO)
For $r_i(X)$: if TS(Ti)<WTS(X), reject and abort Ti because it would read a value overwritten by a logically later transaction. Otherwise allow the read and set RTS(X)=max(RTS(X),TS(Ti)).

For $w_i(X)$: if TS(Ti)<RTS(X), abort because a later transaction already read a value that should have reflected this earlier write. If TS(Ti)<WTS(X), abort because a later write already occurred. Otherwise perform the write and set WTS(X)=TS(Ti).

Basic TO guarantees conflict serializability in timestamp order. It avoids lock-wait deadlocks in the immediate-abort abstraction, but transactions may repeatedly abort. Basic TO need not guarantee recoverability or strictness without additional rules. Strict timestamp ordering delays access to an item written by an uncommitted transaction as needed to avoid dirty dependencies while preserving timestamp order.

> [!example]- Apply basic TO with TS(T1)=5, TS(T2)=10, RTS(X)=WTS(X)=0.
> T2 executes r2(X): 10≥WTS=0, so allow and set RTS(X)=10. T1 attempts w1(X): 5<RTS=10, so abort T1. If allowed, the earlier logical writer T1 would invalidate the already performed read by later T2. X remains unchanged by T1.

### 4.5.2 Thomas write rule
Thomas's write rule modifies basic TO: if TS(Ti)<RTS(X), abort; otherwise if TS(Ti)<WTS(X), ignore the obsolete write instead of aborting; otherwise execute it. An obsolete write would already have been overwritten by a later logical write. The rule can admit schedules that are view-serializable but not conflict-serializable (when ignored writes are considered as attempted operations). It does not authorize ignoring a write that violates the read-timestamp check.

> [!example]- Compare basic TO and Thomas write rule for TS(T1)=5, TS(T2)=10.
> Suppose T2 writes X first, WTS(X)=10 and RTS(X)=0. T1 attempts to write X. Basic TO aborts T1 because 5<10. Thomas write rule ignores T1's write because it is obsolete and does not violate RTS. X retains T2's value, matching the intended order T1 then T2 for this item.

---
## 4.6 Multiversion Concurrency Control (MVCC)
MVCC maintains multiple versions of logical data items so readers can access an appropriate version while writers create newer versions. A transaction or statement obtains a visibility snapshot according to its isolation level. Readers need not wait for many concurrent writers, and writers need not wait for many readers, although write-write conflicts, explicit locks and other waits still occur.

In a simplified multiversion timestamp ordering protocol, version Xk has write timestamp WTS(Xk) and read timestamp RTS(Xk). A read by Ti chooses the version with greatest WTS≤TS(Ti) and updates its RTS. A write chooses that same predecessor; if TS(Ti)<RTS(Xk), abort, since a later reader already observed a version that this write would invalidate; otherwise create a new version with Ti's timestamp, or update the version with the same timestamp. Real MVCC systems use transaction IDs, visibility metadata, undo chains or other mechanisms instead of literally this textbook scheme.

### 4.6.1 Snapshot visibility and garbage collection
```mermaid
%%{init: {'flowchart': {'curve': 'step'}}}%%
flowchart LR
    V1["Version 1: balance 100"] --> V2["Version 2: balance 120"]
    V2 --> V3["Version 3: balance 90"]
    S1["Older snapshot"] --> V1
    S2["Newer snapshot"] --> V3
```

An older snapshot may read version 1 even after version 3 commits, while a newer snapshot sees version 3. Uncommitted versions normally remain invisible to other transactions except under engine-specific weak isolation. Old versions cannot be reclaimed while active snapshots can still see them. Vacuum/purge/garbage collection eventually reclaims obsolete versions. Long-running transactions can retain large version histories, increase storage and reduce maintenance efficiency.

### 4.6.2 Snapshot isolation and write skew
Snapshot isolation (SI) gives transactions a consistent snapshot of committed data and normally prevents concurrent transactions from successfully updating the same logical item based on incompatible snapshots. However, concurrent writes to different rows can jointly violate a cross-row invariant.

> [!example]- Demonstrate write skew using two on-call doctors.
> Invariant: at least one of A and B must remain on call. Both initially on call. T1 reads both and decides to take A off call because B is on call. T2 reads the same snapshot and takes B off call because A is on call. The transactions modify different rows, so under ordinary snapshot isolation both may commit. Final state violates the invariant. No serial execution of these checks would allow both updates. Use serializable isolation, correctly designed explicit locking on the shared invariant, or an appropriate database constraint/transaction design.

Serializable snapshot isolation (SSI) detects dangerous read-write dependency structures and aborts transactions to avoid nonserializable outcomes. MVCC is a versioning mechanism, not a specific isolation level: different products can use MVCC for Read Committed, Repeatable Read, Snapshot or Serializable behavior.

---
## 4.7 Optimistic Concurrency Control (OCC)
OCC assumes conflicts are infrequent and allows transactions to perform work without long-lived pessimistic data locks, checking for conflicts before committing. It can improve concurrency for read-heavy or low-contention workloads, but under high contention repeated validation failures waste work.

### 4.7.1 Three-phase validation protocol
```mermaid
%%{init: {'flowchart': {'curve': 'step'}}}%%
flowchart TD
    A["Read phase: read and buffer writes"] --> B["Validation phase: check conflicts"]
    B --> C{Valid?}
    C -->|Yes| D["Write phase: apply changes atomically"]
    C -->|No| E["Abort and retry"]
```

The read phase collects a read set RS(T) and write set WS(T), with changes buffered privately. Validation checks whether overlapping transactions violate the chosen serial order. In one simplified validation scheme where validation and writes are serialized and validation order defines serialization, a transaction is rejected if an earlier validated transaction that committed after its read phase began wrote an item it read. More general OCC protocols also check write-set overlap and distinguish timing of read, validation and write phases. Validation and publication must be synchronized so conflicting transactions cannot both pass independently.

> [!example]- Validate an optimistic transaction T2 that reads X and writes Y while T1 updates X.
> T2's read set is {X}; T1's write set is {X}. T1 commits after T2's read phase started, before T2 validates. WS(T1)∩RS(T2)={X}, so T2 fails the simplified validation rule and must retry using the new X value. A transaction that reads only Z would not conflict on X under this rule.

### 4.7.2 Application-level optimistic locking
An application can maintain a row version to prevent overwriting a stale edit. This is a common interview pattern, narrower than a full database OCC protocol.

```sql
UPDATE Product
SET Price = 120, Version = Version + 1
WHERE ProductID = 10 AND Version = 7;
```

If one row is affected, the expected version matched; if zero rows are affected, the row was deleted or changed (or did not exist), so reload/reconcile or retry appropriately. The version check and update must be atomic. A per-row version does not protect arbitrary cross-row invariants or predicate reads by itself.

### 4.7.3 Compare concurrency schemes
| Scheme | Core principle | Strength | Limitation |
|---|---|---|---|
| Locking / 2PL | Block incompatible accesses | Clear conflict control; useful at high contention | Waiting, deadlocks |
| Timestamp ordering | Enforce timestamp order | No waits in basic TO | Abort/restart overhead |
| MVCC | Retain multiple visible versions | Readers and writers can often overlap | Version maintenance; isolation depends on protocol |
| OCC | Validate before commit | Low conflict overhead when contention is rare | Wasted work under frequent conflicts |

These techniques can coexist: a database may use MVCC for readers, locks for writers, and optimistic validation for serializable transactions. Do not treat them as mutually exclusive product categories.

---
## 4.8 Database Recovery
Recovery restores transaction consistency after failures while preserving committed effects according to the configured durability model. Distinguish transaction failure (constraint error, deadlock, explicit abort), system crash (loss of volatile memory while persistent storage survives) and media failure (loss/corruption of storage requiring backups or replicas).

### 4.8.1 Logs and write-ahead logging (WAL)
A recovery log records transaction start, updates and commit/abort information. Textbook update records may look like `<T1, X, old, new>`. Undo restores the old value for an incomplete transaction; redo reapplies the new value for a committed or previously logged update when necessary. Real logs may use physical, logical or physiological records rather than storing complete old/new values.

Write-ahead logging imposes two fundamental ordering rules: the log describing a page modification must reach durable storage before that modified page is written to durable storage; and required transaction log records including commit must be durable before a durable commit is acknowledged. Group commit can flush records for several transactions together. WAL is not a substitute for backups against storage destruction.

### 4.8.2 Steal/no-steal and force/no-force
Steal permits eviction/flushing of pages containing uncommitted changes; no-steal forbids such flushing. Force requires modified data pages to be made durable by commit; no-force allows them to be flushed later. This leads to textbook recovery requirements:

| Buffer policy | Undo needed after crash? | Redo needed after crash? |
|---|---|---|
| No-steal + force | No | No |
| No-steal + no-force | No | Yes |
| Steal + force | Yes | No |
| Steal + no-force | Yes | Yes |

These are conceptual requirements under assumptions of reliable atomic page writes/logging and no media failure; practical engines may still log or redo for other reasons. Steal/no-force is attractive because it permits flexible buffer eviction and avoids flushing every data page at commit, but requires both undo and redo support.

### 4.8.3 Deferred and immediate update
Deferred update postpones database-page updates until commit in its classic form, so recovery need not undo uncommitted database-page effects but may redo committed transactions (NO-UNDO/REDO). Immediate update permits pages to reflect changes before commit, requiring undo for uncommitted changes and redo for committed changes under a no-force policy (UNDO/REDO). WAL must be obeyed.

> [!example]- Recover after a crash with log records `<START T1>`, `<T1,A,100,80>`, `<START T2>`, `<T2,B,50,90>`, `<COMMIT T1>`, `<T2,C,20,30>`, then crash.
> T1 committed: redo A=80 if needed. T2 did not commit: undo in reverse update order, C=20 then B=50, if its changes reached storage. Final logical values are A=80, B=50, C=20, assuming no other updates. Under deferred update, T2's effects would never have been installed and only redo of T1 may be necessary. This is a simplified undo/redo exercise; ARIES repeats history before undoing losers.

### 4.8.4 Checkpoints
A checkpoint records recovery metadata to reduce the log history that must be examined on restart. A simple quiescent checkpoint pauses work, flushes required log/data pages and records the checkpoint. A fuzzy checkpoint records active transactions and dirty-page information without stopping normal execution or flushing every dirty page immediately. Recovery may need to inspect records before a fuzzy checkpoint because of older active transactions or dirty pages.

> [!example]- Interpret a simplified checkpoint log.
> T1 commits before a fully flushed quiescent checkpoint. After checkpoint T2 starts, writes X and commits; T3 starts, writes Y and has no commit record when the system crashes. Assuming checkpoint guarantees all earlier committed pages durable and an immediate-update undo/redo scheme, T1 needs no action, redo T2 as required, undo T3 as required. With fuzzy checkpoints, additional earlier log records may be necessary.

### 4.8.5 ARIES recovery algorithm
ARIES (Algorithms for Recovery and Isolation Exploiting Semantics) is a WAL-based recovery method designed for steal/no-force systems. Each log record has a log sequence number (LSN); pages store pageLSN to indicate the most recent applied logged modification. A transaction table tracks active transaction state and lastLSN. The dirty page table (DPT) tracks dirty pages and recLSN, the earliest log record that may need redo for that page.

```mermaid
%%{init: {'flowchart': {'curve': 'step'}}}%%
flowchart TD
    A["Crash and restart"] --> B["Analysis: rebuild transaction and dirty-page tables"]
    B --> C["Redo: repeat history from earliest relevant recLSN"]
    C --> D["Undo: roll back loser transactions"]
    D --> E["Consistent recovered database"]
```

Analysis begins from checkpoint information, reconstructing transaction and dirty-page tables and identifying winners/losers. Redo starts at the minimum recLSN in the DPT, repeating applicable logged history including uncommitted updates and compensation records. A pageLSN check prevents reapplying an already reflected update. Undo traverses loser transactions' log chains backward and reverses their updates, writing compensation log records (CLRs). CLRs are redoable and contain information such as undoNextLSN so that a crash during recovery does not require undoing the undo again. Commit/end and abort/end records have distinct roles in a complete implementation.

A common mistake is saying ARIES redo applies only committed transactions. ARIES repeats history and then removes the remaining loser effects during undo.

### 4.8.6 Shadow paging
Shadow paging maintains a stable shadow page table and a current page table. Updates use copy-on-write pages, with the current table pointing to modified copies while the shadow table retains the old committed state. Commit makes the new page-table root durable and atomically switches the persistent root pointer. On failure before the switch, discard uncommitted pages and continue from the shadow state. Classical shadow paging can avoid traditional undo/redo logging for page updates, but introduces fragmentation, garbage collection, page-table copying and concurrency challenges. Practical copy-on-write systems use more sophisticated metadata structures and logging where appropriate.

### 4.8.7 Backup and point-in-time recovery
Crash recovery from WAL assumes required storage survives; media recovery requires durable backups and retained log/archive data. A full backup captures the database state, incremental backups capture changes since a chosen earlier backup, and differential backups generally capture changes since the last full backup (terminology varies). Point-in-time recovery restores a suitable backup and replays logs to a chosen recovery point. RPO (recovery point objective) describes acceptable data loss measured in time; RTO (recovery time objective) describes acceptable restoration time. Replication improves availability but can replicate accidental deletion or corruption, so it does not replace independent backups. Test restores, not only backup completion.

---
## 4.9 Exam and Interview Revision
| Question | Answer cue |
|---|---|
| ACID consistency vs isolation? | Invariant preservation vs concurrent-execution guarantees |
| Conflict serializability test? | Build precedence graph; acyclic iff conflict-serializable |
| View vs conflict serializability? | Preserve read-from/final writers vs conflict ordering; view is broader |
| Strict vs recoverable schedule? | Strict blocks access to uncommitted writes; recoverable orders dependent commits |
| Does 2PL prevent deadlock? | Basic/strict 2PL do not; conservative 2PL can |
| Wait-die vs wound-wait? | Older waits or wounds; younger dies or waits respectively |
| Timestamp ordering write checks? | Compare transaction TS with RTS and WTS |
| MVCC vs serializable? | MVCC is versioning, not an isolation guarantee |
| Optimistic vs pessimistic locking? | Validate stale/conflicting updates vs acquire locks before access |
| WAL vs backup? | Recovery ordering and replay vs independent restorable copy |
| Why steal/no-force needs undo/redo? | Uncommitted pages may persist and committed pages may not |
| ARIES phases? | Analysis, redo history, undo losers with CLRs |

For schedule numericals, draw the transaction operations in order and test serializability and recoverability separately. For locking numericals, track granted locks, waiting requests and release/commit points. For recovery questions, identify buffer policy, log records, committed/loser transactions and whether the algorithm uses simple undo/redo or ARIES. For interviews, explain isolation anomalies using concrete schedules rather than only memorizing ACID definitions.

## Related files
- [[01 - Data Communication]]
- [[02 - Data Link Layer and Medium Access]]
- [[03 - Network Layer]]
- [[04 - Transport Layer]]
- [[05 - Application Layer]]
- [[CN Syllabus]]
- [[01 - Database System Architecture]]
- [[02 - Relational Query Languages and Database Design]]
- [[03 - Storage Strategies]]
- [[05 - Database Security]]
- [[06 - Advanced Topics]]
- [[DBMS Syllabus]]
- [[Semester 6]]
- [[RM Syllabus]]
