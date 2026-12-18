---

Subject: Operating System
Studied: false
Revised: 0
Weightage: MEDIUM
Comments: weightage is medium but conceptually important
Links: https://youtube.com/playlist?list=PLIyxZNQjmmYU&si=0BihKrwsfmot6hTe
---

> Check [[#Related files]]


# Unit 3 – Inter-Process Communication and Synchronisation

## 3.1 Concurrent Processes and IPC
Inter-process communication (IPC) allows processes to exchange information and coordinate their execution. Independent processes do not affect one another's execution; cooperating processes can share data or exchange messages. Cooperation enables information sharing, computation speedup and modularity, but introduces problems when concurrent operations access shared state.

| IPC model | Principle | Characteristics |
|---|---|---|
| Shared memory | Processes access a common memory region | Fast after setup; explicit synchronisation needed |
| Message passing | Processes exchange messages through communication primitives | Suitable for isolated or distributed processes; kernel-mediated communication may cost more |

A race condition occurs when the result of concurrent execution depends on the relative timing or interleaving of operations on shared data. For example, `count++` is not necessarily atomic: it involves reading, incrementing and writing. If two processes read `count = 5` and both write `6`, one increment is lost instead of obtaining `7`.

---
## 3.2 Critical Section Problem
A critical section is the portion of a program that accesses shared data or resources and must not execute concurrently with a conflicting critical section.

```mermaid
%%{init: {"flowchart": {"curve": "step"}}}%%
flowchart TD
    A[Entry section] --> B[Critical section]
    B --> C[Exit section]
    C --> D[Remainder section]
    D --> A
```

A correct solution must satisfy three conditions:
- **Mutual exclusion:** at most one participating process executes its critical section at a time.
- **Progress:** if no process is in its critical section and some processes wish to enter, selection of the next entrant cannot be postponed indefinitely; processes not interested in entering must not obstruct the decision.
- **Bounded waiting:** after a process requests entry, there is a bound on how many times other processes may enter before it is granted entry.

Deadlock means processes are unable to proceed because they wait for one another; starvation means an individual process can be postponed indefinitely even though others proceed. Busy waiting consumes CPU cycles while repeatedly checking a condition.

---
## 3.3 Software Solutions
### 3.3.1 Lock Variables and Strict Alternation
A shared Boolean lock checked and then set using separate ordinary instructions is incorrect: two processes can observe `false` simultaneously and both enter. The check and acquisition must be atomic or otherwise coordinated.

Strict alternation uses a shared `turn` variable initially set to 0. Process `Pi` uses the following code, with `j = 1-i`:

```c
while (LOCK == 1);
```

It guarantees mutual exclusion but violates progress: P0 cannot enter twice in succession if P1 remains in its remainder section. It also busy-waits.

### 3.3.2 Peterson's Solution
Peterson's algorithm combines an intention flag for each process and a turn variable. It assumes two processes, atomic reads/writes and sequentially consistent memory ordering. Initially `flag[0] = flag[1] = false`.

```c
flag[i] = true;
turn = j;

while (flag[j] && turn == j);

// Critical section

flag[i] = false;

// Remainder section
```

**Working:**
1. Pi declares its intention to enter.
2. Pi gives priority to Pj.
3. Pi waits if Pj also wants to enter and has priority.
4. Pi enters the critical section when the waiting condition becomes false.
5. Pi resets its flag upon exiting.

**Proof of correctness:**
- **Mutual exclusion:** assume both processes are in their critical sections. Both flags must be true. The process that wrote `turn` last before entry gave the other process priority. Its waiting condition would remain true while the other process is interested, so it cannot also enter. This contradicts simultaneous entry.
- **Progress:** if only one wants to enter, it proceeds. If both want to enter, `turn` has one value, so at least one waiting condition is false.
- **Bounded waiting:** when Pi is waiting, Pj can enter at most once before Pi gains priority, because Pj resets its flag on exit and assigns `turn = i` if it tries again.

Modern processors and compilers may reorder ordinary memory operations; real implementations require appropriate atomic operations and memory ordering. The textbook proof assumes the classical memory model.

### 3.3.3 Dekker's Algorithm
Dekker's algorithm is another two-process software solution. Both processes indicate interest, but in case of conflict the process without priority temporarily withdraws its flag and waits until its turn.

```c
flag[i] = true;

while (flag[j]) {
    if (turn == j) {
        flag[i] = false;
        while (turn == j);
        flag[i] = true;
    }
}

// Critical section

turn = j;
flag[i] = false;

// Remainder section
```

*Mutual exclusion* follows because entry requires the other flag to be false, while a process inside keeps its own flag true. If both flags are true, only the process without priority withdraws, allowing the other to enter. Giving the waiting process priority on exit ensures progress and bounded waiting under the classical assumptions.

| Feature             | Dekker                            | Peterson                       |
| ------------------- | --------------------------------- | ------------------------------ |
| Conflict resolution | Withdraws and reasserts intention | Waits using flags and turn     |
| Complexity          | Nested loops                      | Single waiting loop            |
| Processes           | Two                               | Two                            |
| Busy waiting        | Yes                               | Yes                            |
| Waiting Condition   | Nested                            | Simpler                        |
| Priority            | Gives priority after exiting      | Gives priority before entering |

---
## 3.4 Hardware Solutions
Disabling interrupts on a single processor prevents involuntary interrupt-driven switching during a short critical section, but is privileged, increases interrupt latency and does not protect against concurrent access on another processor.

Atomic hardware instructions perform an indivisible read-modify-write operation. Common primitives include test-and-set (TAS), compare-and-swap (CAS) and exchange.

```c
// Conceptual atomic instruction
bool test_and_set(bool *lock) {
    bool old = *lock;
    *lock = true;
    return old;
}
// shared lock initially false
while (test_and_set(&lock)) { }
// critical section
atomic_store_release(&lock, false);
```

Only one process can receive the old value `false` for each acquisition. CAS atomically changes a value only if its current value equals an expected value. A spinlock is appropriate when the expected waiting time is very short and another processor can release it. Simple TAS/CAS locks do not inherently guarantee bounded waiting; fair queue locks can address starvation. Atomic acquisition and release also require suitable memory ordering.

---
## 3.5 Semaphores
A semaphore is a synchronisation abstraction represented by a value and accessed using atomic operations `wait(S)` (P/down) and `signal(S)` (V/up). A binary semaphore has permits 0 or 1; a counting semaphore represents multiple available instances of a resource.

Abstract semantics: `wait` consumes a permit if one exists or waits until one is available; `signal` releases a permit or grants it to a waiting process. Operations must be atomic. An ordinary integer with non-atomic decrement and increment does not constitute a correct semaphore.

```c
semaphore mutex = 1;
wait(mutex);
// critical section
signal(mutex);
```

The initial single permit ensures that at most one process enters. Unlike a mutex with ownership, a semaphore may be signalled by a different process, which is useful for event coordination. A counting semaphore initialised to N permits up to N concurrent resource users.

### 3.5.1 Busy-Wait and Blocking Implementations
Busy-wait implementations repeatedly check the availability of a permit. They waste CPU time during long waits, generate memory contention, and may cause priority-related problems. Blocking implementations place a waiting process in a queue and schedule another ready process.

```text
wait(S):                   // atomically with queue operations
    S.value--
    if S.value < 0:
        enqueue current process in S.queue
        block current process

signal(S):                 // atomically with queue operations
    S.value++
    if S.value <= 0:
        P = dequeue S.queue
        wakeup(P)
```

Here negative values represent the number of waiting processes. Blocking and queue changes must be coordinated to prevent lost wakeups. FIFO queueing can provide fairness under normal scheduling assumptions. Blocking avoids prolonged spinning but has context-switch and scheduling overhead. Short internal spinlocks may still protect semaphore metadata.

---
## 3.6 Event Counters
An event counter is a monotonically increasing integer used to synchronise processes according to the number of occurrences of an event. Typical operations are `read(E)` (return current value), `advance(E)` (atomically increment and wake eligible waiters), and `await(E, v)` (block until E is at least v). Unlike an ordinary semaphore, event counts are not consumed by waiting.

For a single producer and single consumer sharing a circular buffer of N slots, use event counters `produced` and `consumed`, initially zero, and private item numbers p and c initially zero.

```text
Producer:                        Consumer:
repeat:                          repeat:
    item = produce()                 await(produced, c+1)
    await(consumed, max(0,p-N+1))     item = buffer[c mod N]
    buffer[p mod N] = item           c = c+1
    p = p+1                          advance(consumed)
    advance(produced)                consume(item)
```

The producer cannot overwrite an unconsumed slot, and the consumer cannot read an unproduced item. Multiple producers/consumers require additional coordination to reserve unique slots and preserve publication order.

---
## 3.7 Monitors
A monitor is a high-level synchronisation construct encapsulating shared data, procedures and condition variables. At most one process can actively execute a monitor procedure at a time. The language/runtime enforces mutual exclusion, so callers do not manually lock and unlock shared monitor state.

A condition variable `x` supports `x.wait()` (atomically release monitor access and suspend until notified; reacquire before continuing) and `x.signal()` (wake one waiting process). A signal with no waiting process usually has no stored effect, unlike a semaphore permit. Under Mesa semantics, the signalled process becomes eligible to run later; it must recheck the condition using a `while` loop. Hoare semantics transfers monitor execution immediately to the signalled process.

```mermaid
%%{init: {"flowchart": {"curve": "step"}}}%%
flowchart TD
    A[Calling processes] --> B[Monitor entry queue]
    B --> C[One active monitor procedure]
    C --> D[Shared protected data]
    C -->|wait releases monitor| E[Condition wait queue]
    E -->|signal then reacquire| B
```

| Semaphore | Monitor |
|---|---|
| Explicit wait/signal by programmer | Implicit mutual exclusion |
| Permit count controls access | Condition variables control waiting |
| Misordered operations can cause errors | Encapsulation reduces synchronisation errors |
| Can coordinate unrelated code regions | Access through monitor procedures |

---
## 3.8 Message Passing
A message is a unit of information sent between processes, usually containing a payload and communication metadata. The basic operations are `send(destination, message)` and `receive(source, message)`.

Direct communication names a process explicitly. Indirect communication uses mailboxes or ports. Blocking send/receive suspend until the specified communication condition is met; non-blocking operations return without waiting. A rendezvous occurs when sender and receiver synchronise directly. Buffering may have zero capacity, bounded capacity or conceptually unbounded capacity. The blocking behaviour of send depends on the communication system, not merely on whether receive blocks.

---
## 3.9 Classical IPC Problems
### 3.9.1 Producer–Consumer Problem (Bounded Buffer)
Producers insert items into a shared buffer of N slots; consumers remove them. The solution must prevent overflow, underflow and concurrent corruption of the buffer.

Semaphore solution: `empty = N`, `full = 0`, `mutex = 1`. Empty/full count available slots/items, while mutex protects insertion/removal.

```text
Producer:                  Consumer:
repeat:                    repeat:
    item = produce()           wait(full)
    wait(empty)                wait(mutex)
    wait(mutex)                item = remove()
    insert(item)               signal(mutex)
    signal(mutex)              signal(empty)
    signal(full)               consume(item)
```

The counting semaphore must be acquired before mutex. Otherwise, a producer waiting for an empty slot while holding mutex prevents a consumer from freeing one, causing deadlock. Production and consumption outside the critical section improve concurrency.

Message-based solution: use a mailbox `empty` containing N empty-slot tokens and a mailbox `full` initially empty. Messages can carry the produced item, avoiding a separate shared buffer. Assume atomic mailbox operations and blocking receives, with mailbox capacity at least N.

```text
Producer:                  Consumer:
repeat:                    repeat:
    item = produce()           item = receive(full)
    receive(empty)             send(empty, token)
    send(full, item)           consume(item)
```

At most N items can be outstanding because every produced message requires an empty token and every received item returns one.

### 3.9.2 Readers–Writers Problem
Several readers may read a shared data object simultaneously, but a writer requires exclusive access, excluding all readers and other writers. The first readers–writers problem gives preference to readers.

```text
semaphore mutex = 1, wrt = 1
int read_count = 0

Reader:                         Writer:
wait(mutex)                     wait(wrt)
read_count++                    write_data()
if read_count == 1:             signal(wrt)
    wait(wrt)
signal(mutex)
read_data()
wait(mutex)
read_count--
if read_count == 0:
    signal(wrt)
signal(mutex)
```

The first reader locks out writers, and the last reader releases the writer semaphore. The mutex serialises updates to `read_count`. New readers can join an existing reader group even when a writer is waiting, so writers may starve. Writer-priority variants can instead starve readers; fair solutions use an arrival queue or turnstile to balance both.

### 3.9.3 Dining Philosophers Problem
Five philosophers alternate between thinking and eating. There are five forks arranged in a ring, and each philosopher requires both adjacent forks to eat. If everyone acquires one fork and waits for the other, circular wait causes deadlock.

Semaphore solution: allow at most four philosophers to compete for forks simultaneously.

```text
semaphore fork[5] = {1,1,1,1,1}
semaphore room = 4

Philosopher i:
repeat:
    think()
    wait(room)
    wait(fork[i])
    wait(fork[(i+1) mod 5])
    eat()
    signal(fork[(i+1) mod 5])
    signal(fork[i])
    signal(room)
```

With at most four contenders, the full circular wait cannot form. Mutual exclusion is maintained by each fork's binary semaphore. Deadlock freedom does not imply starvation freedom; fairness depends on admission and semaphore scheduling.

Monitor solution: record each philosopher's state (`THINKING`, `HUNGRY`, `EATING`). A philosopher may eat only if neither neighbour is eating. All procedures below are monitor procedures, so state changes are mutually exclusive.

```text
monitor DiningPhilosophers:
    state[5] = THINKING
    condition self[5]

    test(i):
        if state[i] == HUNGRY and
           state[(i+4) mod 5] != EATING and
           state[(i+1) mod 5] != EATING:
            state[i] = EATING
            self[i].signal()

    pickup(i):
        state[i] = HUNGRY
        test(i)
        while state[i] != EATING:
            self[i].wait()

    putdown(i):
        state[i] = THINKING
        test((i+4) mod 5)
        test((i+1) mod 5)
```

Each philosopher calls `pickup(i)`, eats outside the monitor, then calls `putdown(i)`. The monitor grants both forks together, eliminating hold-and-wait. Adjacent philosophers never eat together, but nonadjacent philosophers may. Starvation remains possible without an explicit fairness rule.

## Related files
- [[05 - Memory Management and Virtual Memory]]
- [[06 - IO File and Disk Management]]

[[03 - Inter-Process Communication and Synchronisation#Unit 3 – Inter-Process Communication and Synchronisation|Go to top]]
