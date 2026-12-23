# 1. Processes

A **process** is a program in execution. It includes the program code, data, resources and current execution state.

## 1.1 Contents of a Process

| Component | Purpose |
| --- | --- |
| Text | Executable program instructions. |
| Data | Global and static variables. |
| Heap | Dynamically allocated memory. |
| Stack | Local variables, parameters and return addresses. |
| Program counter (PC) | Address of the next instruction. |
| CPU registers | Current execution values. |

## 1.2 Process Relationships

- **Parent process:** Creates another process.
- **Child process:** Created by a parent process.
- **Independent process:** Cannot affect or be affected by other processes.
- **Cooperating process:** Can affect or be affected by other processes through shared data or communication.

**Advantages of cooperating processes:**

- Information sharing.
- Computation speedup.
- Modularity.
- Convenience.

## 1.3 Process States

| State | Description |
| --- | --- |
| New | Process is being created. |
| Ready | Waiting for CPU allocation. |
| Running | Currently executing on the CPU. |
| Waiting / Blocked | Waiting for I/O or another event. |
| Terminated | Execution has finished. |

```mermaid
stateDiagram-v2
    [*] --> New
    New --> Ready: Admitted
    Ready --> Running: Dispatch
    Running --> Ready: Preemption
    Running --> Waiting: I/O or event wait
    Waiting --> Ready: Event completed
    Running --> Terminated: Exit
    Terminated --> [*]
```

**Suspended processes:** Temporarily removed from main memory or prevented from running. A suspended-ready process is logically ready but must be resumed before execution.

## 1.4 Process Control Block (PCB)

A **PCB** is a data structure used by the OS to store all information required to manage and resume a process.

**Contents:**

- Process ID (PID).
- Process state.
- Program counter.
- CPU registers and stack pointer.
- Scheduling information (priority, queue pointers).
- Memory information (page-table or segment-table pointers).
- I/O status and open files.
- Accounting information.

## 1.5 Context Switching

Context switching is the process of switching the CPU from one process or thread to another.

1. Save the current execution context.
2. Update the current process state.
3. Select another ready process.
4. Restore its saved context.
5. Resume its execution.

It is an **overhead** because the CPU spends time saving and restoring state instead of executing application instructions.

# 2. Threads

A **thread** is the smallest unit of CPU execution within a process.

- Each thread has its own program counter, registers and stack.
- Threads of the same process share code, data, heap and open files.

## 2.1 Benefits of Threads

- **Responsiveness:** One thread can continue while another waits.
- **Resource sharing:** Threads share the same process resources.
- **Economy:** Thread creation and switching are generally cheaper than process creation and switching.
- **Parallelism:** Multiple threads can execute on different cores.

## 2.2 Thread States

- **New:** Thread is created.
- **Ready:** Waiting for CPU.
- **Running:** Executing.
- **Blocked:** Waiting for an event or resource.
- **Terminated:** Execution complete.

## 2.3 Types of Threads

| User-level threads | Kernel-level threads |
| --- | --- |
| Managed by a user-space library. | Managed by the OS kernel. |
| Switching can be faster. | Switching may require kernel intervention. |
| Pure many-to-one mapping can block all threads during a blocking system call. | Other threads can run when one blocks. |
| Pure many-to-one mapping cannot use multiple cores simultaneously. | Supports true parallel execution. |

## 2.4 Multithreading

Multithreading allows multiple threads to execute within a single process.

**Multithreading models:**

- **Many-to-one:** Many user threads mapped to one kernel thread.
- **One-to-one:** Each user thread mapped to one kernel thread.
- **Many-to-many:** Many user threads mapped to multiple kernel threads.

## 2.5 Process vs Thread

| Process | Thread |
| --- | --- |
| Independent execution environment. | Execution unit within a process. |
| Has its own address space. | Shares process address space. |
| Creation and switching are costlier. | Generally cheaper to create and switch. |
| Communication requires IPC. | Communication can use shared memory. |
| More isolated from other processes. | A thread fault may affect its process. |

# 3. Process Scheduling

CPU scheduling selects a process from the ready queue and allocates the CPU to it.

## 3.1 Scheduling Queues

- **Job queue:** Jobs awaiting admission to the system.
- **Ready queue:** Processes ready to execute.
- **Waiting queue:** Processes waiting for I/O or events.

Scheduling decisions can occur when a process:

- Changes from running to waiting.
- Changes from running to ready.
- Changes from waiting to ready.
- Terminates.

## 3.2 Types of Schedulers

| Scheduler | Function |
| --- | --- |
| Long-term (job) | Admits jobs into memory; controls degree of multiprogramming. |
| Short-term (CPU) | Selects a ready process for CPU execution. |
| Medium-term (swapper) | Suspends or swaps processes out and later resumes them. |

**Degree of multiprogramming:** Number of processes kept in memory.

**Dispatcher:** Gives CPU control to the process selected by the short-term scheduler.

**Dispatch latency:** Time required to stop one process and start another.

## 3.3 Scheduling Objectives and Criteria

| Criterion | Meaning | Goal |
| --- | --- | --- |
| CPU utilization | Percentage of time CPU is busy. | Maximize |
| Throughput | Processes completed per unit time. | Maximize |
| Turnaround time | Total time from arrival to completion. | Minimize |
| Waiting time | Total time spent in ready queue. | Minimize |
| Response time | Time from arrival to first CPU allocation. | Minimize |
| Fairness | Fair access to CPU for all processes. | Improve |

## 3.4 Scheduling Formulas

- **AT:** Arrival Time
- **BT:** Burst Time (total CPU execution time)
- **CT:** Completion Time
- **ST:** First Start Time

$$TAT = CT - AT$$

$$WT = TAT - BT$$

$$RT = ST - AT$$

The waiting-time formula assumes there are no separate I/O blocking periods.

$$Average\ TAT = \frac{\sum TAT}{n}$$

$$Average\ WT = \frac{\sum WT}{n}$$

## 3.5 Preemptive vs Non-Preemptive Scheduling

| Preemptive | Non-preemptive |
| --- | --- |
| CPU can be taken from a running process. | Process retains CPU until it finishes or blocks. |
| Better responsiveness. | Lower switching overhead. |
| More context switches. | Long processes may delay shorter ones. |
| RR, SRTF. | FCFS, SJF. |

# 4. Scheduling Algorithms

## 4.1 First Come First Served (FCFS)

Executes processes in order of arrival using a FIFO queue.

- Non-preemptive.
- Simple and fair in arrival order.
- May cause the **convoy effect**: short processes wait behind a long process.

## 4.2 Shortest Job First (SJF)

Selects the ready process with the smallest CPU burst time.

- Non-preemptive version.
- Minimizes average waiting time when all jobs are available together and burst times are known.
- Long processes may suffer starvation.

## 4.3 Shortest Remaining Time First (SRTF)

Preemptive version of SJF. Selects the process with the smallest remaining CPU burst time.

- A newly arrived shorter process can preempt the running process.
- Reduces average waiting and turnaround time under standard scheduling assumptions.
- More context switches; long processes may starve.

## 4.4 Priority Scheduling

Executes the ready process with the highest priority.

- Can be preemptive or non-preemptive.
- Low-priority processes may suffer starvation.
- **Ageing:** Gradually increases the priority of waiting processes to prevent starvation.

SJF is a form of priority scheduling where a shorter burst time means a higher priority.

## 4.5 Round Robin (RR)

Each ready process receives the CPU for a fixed **time quantum**. If unfinished, it is preempted and moved to the end of the ready queue.

- Preemptive and suitable for time-sharing.
- **Small quantum:** Better responsiveness but more context switches.
- **Large quantum:** Less switching; behaves like FCFS if large enough.

## 4.6 Multilevel Queue (MLQ)

Divides processes into separate ready queues. Each queue has its own scheduling algorithm.

- Processes remain in their assigned queue.
- Scheduling between queues uses priority or time sharing.

## 4.7 Multilevel Feedback Queue (MLFQ)

Allows processes to move between queues based on their behavior.

- New and interactive processes generally receive higher priority.
- CPU-intensive processes may move to lower-priority queues.
- Ageing or priority boosts prevent starvation.

## 4.8 Comparison of Scheduling Algorithms

| Algorithm | Selection basis | Type | Main drawback |
| --- | --- | --- | --- |
| FCFS | Earliest arrival | Non-preemptive | Convoy effect |
| SJF | Shortest burst | Non-preemptive | Starvation |
| SRTF | Shortest remaining time | Preemptive | Switching overhead |
| Priority | Highest priority | Both | Starvation |
| RR | Fixed time quantum | Preemptive | Quantum-dependent performance |
| MLFQ | Dynamic queue priority | Usually preemptive | Complex configuration |

Under multiprogramming, short I/O-bound jobs can finish sooner, while long CPU-bound jobs may take somewhat longer due to sharing.

## 4.9 Scheduling and Synchronization

Scheduling decides which ready process runs. Synchronization controls access to shared resources. A process waiting for a resource may block, allowing the scheduler to run another process.

## 4.10 Round Robin CPU Efficiency

Let $q$ = time quantum, $s$ = context-switch time and $r$ = CPU execution time before blocking.

Using the usual simplified model (one switch after each quantum or I/O block):

$$E = \frac{\min(q,r)}{\min(q,r)+s}$$

| Condition | CPU efficiency |
| --- | --- |
| $q=\infty$ | $r/(r+s)$ |
| $q>r$ | $r/(r+s)$ |
| $s<q<r$ | $q/(q+s)$ |
| $s=q<r$ | $1/2$ |
| $q\to 0$ | $0$ (for fixed $s>0$) |

# 5. Multiprocessor Scheduling

Allocates processes or threads among multiple CPUs or cores.

- **Asymmetric multiprocessing:** One processor handles scheduling and system control.
- **Symmetric multiprocessing (SMP):** Each processor can participate in scheduling.
- **Load balancing:** Distributes work among processors.
- **Processor affinity:** Attempts to keep a process on the same CPU to reuse its cache.

# 6. Real-Time Scheduling

Schedules tasks to meet deadlines. General-purpose scheduling prioritizes fairness and average performance rather than guaranteed deadlines.

## 6.1 Rate Monotonic (RM)

A fixed-priority, preemptive scheduling algorithm for periodic tasks.

- Shorter period = higher priority.
- Lower-priority tasks are preempted by higher-priority tasks.

For $n$ independent periodic tasks with deadlines equal to periods, a sufficient schedulability condition is:

$$\sum_{i=1}^{n}\frac{C_i}{T_i}\le n(2^{1/n}-1)$$

$C_i$ = execution time, $T_i$ = period. Exceeding the bound does not necessarily mean RM fails.

## 6.2 Earliest Deadline First (EDF)

A dynamic-priority, preemptive scheduling algorithm.

- Task with the nearest absolute deadline receives highest priority.
- Priorities change as deadlines and new tasks arrive.

For independent, preemptible periodic tasks on one CPU with deadlines equal to periods:

$$\sum_{i=1}^{n}\frac{C_i}{T_i}\le 1$$

| RM | EDF |
| --- | --- |
| Fixed priority. | Dynamic priority. |
| Priority based on period. | Priority based on absolute deadline. |
| Simpler priority assignment. | Can fully utilize a CPU under the stated assumptions. |

# 7. Scheduling Numericals

> [!example]- RR and SRTF
> | Process | AT | BT |
> | --- | ---: | ---: |
> | P1 | 0 | 3 |
> | P2 | 1 | 6 |
> | P3 | 4 | 4 |
> | P4 | 6 | 2 |
>
> **RR ($q=2$)** — arrivals at quantum expiry enter the ready queue before the expired process.
>
> ```text
> 0 P1 2 P2 4 P1 5 P3 7 P2 9 P4 11 P3 13 P2 15
> ```
>
> | Process | CT | TAT | WT |
> | --- | ---: | ---: | ---: |
> | P1 | 5 | 5 | 2 |
> | P2 | 15 | 14 | 8 |
> | P3 | 13 | 9 | 5 |
> | P4 | 11 | 5 | 3 |
>
> Average TAT = 8.25; Average WT = 4.5.
>
> **SRTF** — continue the running process if remaining times are tied.
>
> ```text
> 0 P1 3 P2 4 P3 8 P4 10 P2 15
> ```
>
> | Process | CT | TAT | WT |
> | --- | ---: | ---: | ---: |
> | P1 | 3 | 3 | 0 |
> | P2 | 15 | 14 | 8 |
> | P3 | 8 | 4 | 0 |
> | P4 | 10 | 4 | 2 |
>
> Average TAT = 6.25; Average WT = 2.5.

> [!example]- Non-preemptive Priority and RR
> | Process | AT | BT | Priority |
> | --- | ---: | ---: | ---: |
> | P1 | 0 | 10 | 3 |
> | P2 | 1 | 1 | 1 |
> | P3 | 2 | 2 | 3 |
> | P4 | 2 | 1 | 4 |
> | P5 | 3 | 5 | 2 |
>
> Smaller priority number means higher priority.
>
> ```text
> 0 P1 10 P2 11 P5 16 P3 18 P4 19
> ```
>
> | Process | CT | TAT | WT |
> | --- | ---: | ---: | ---: |
> | P1 | 10 | 10 | 0 |
> | P2 | 11 | 10 | 9 |
> | P3 | 18 | 16 | 14 |
> | P4 | 19 | 17 | 16 |
> | P5 | 16 | 13 | 8 |
>
> Average TAT = 13.2; Average WT = 9.4.
>
> **RR ($q=1$)** — same arrival convention as above.
>
> ```text
> 0 P1 1 P2 2 P1 3 P3 4 P4 5 P5 6
> 6 P1 7 P3 8 P5 9 P1 10 P5 11 P1 12
> 12 P5 13 P1 14 P5 15 P1 19
> ```
>
> | Process | CT | TAT | WT |
> | --- | ---: | ---: | ---: |
> | P1 | 19 | 19 | 9 |
> | P2 | 2 | 1 | 0 |
> | P3 | 8 | 6 | 4 |
> | P4 | 5 | 3 | 2 |
> | P5 | 15 | 12 | 7 |
>
> Average TAT = 8.2; Average WT = 4.4.

> [!example]- RM and EDF
> | Task | Execution time | Period = Deadline |
> | --- | ---: | ---: |
> | A | 2 | 10 |
> | B | 1 | 4 |
> | C | 1 | 5 |
>
> All tasks first arrive at time 0.
>
> $$U=\frac{2}{10}+\frac{1}{4}+\frac{1}{5}=0.65$$
>
> RM bound for 3 tasks = $3(2^{1/3}-1)\approx0.780$.
>
> Both RM and EDF can schedule the tasks.
>
> RM priority: B > C > A.
>
> EDF selects the task with the earliest absolute deadline.
>
> During the first 20 units (one repeating cycle), both can follow:
>
> ```text
> 0 B 1 C 2 A 4 B 5 C 6 Idle 8 B 9 Idle 10
> 10 C 11 A 12 B 13 A 14 Idle 15 C 16 B 17 Idle 20
> ```
>
> **EDF succeeds but RM fails:** Tasks X = (2,5) and Y = (4,7), in (execution time, period) format.
>
> Utilization $=2/5+4/7\approx0.971<1$, so EDF succeeds. RM runs X at 0–2 and 5–7, leaving Y only 3 units by its deadline at 7; Y needs 4.
