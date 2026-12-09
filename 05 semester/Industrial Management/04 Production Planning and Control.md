---
subject: Industrial Management
Weightage:
Comments:
Links:
---

# Production Planning & Control

> [!info] Sources
> O. P. Khanna and A. Sarup, *Industrial Engineering and Management*, pp. 2-2–2-4 (production systems), 7-1–7-5 and 7-25–7-46 (PPC and scheduling), and 4-31–4-35 (line balancing); MGMT-syllabus.md, Unit 4; MGMT-QB.md, A20–A25 and B35–B38. Critical-ratio scheduling, the worked scheduling examples and the bottleneck capacity formulas are supplementary. The QB provides no Unit 4 numerical data, so original practice examples are used.

## 4.1 Types of production
Production is the transformation of inputs (materials, labour, capital, information and energy) into goods or services with greater utility. A production system comprises resources, processing activities, storage, inspection and outputs. Its design depends on product variety, volume, demand, process characteristics and flexibility requirements.

```mermaid
%%{init: {"flowchart": {"curve": "step"}}}%%
flowchart TD
    A[Production systems] --> B[Intermittent production]
    A --> C[Continuous production]
    A --> D[One-time project production]
    B --> E[Job or job shop]
    B --> F[Batch production]
    C --> G[Mass or flow production]
    C --> H[Process production]
```

This classification follows the textbook's distinction between intermittent and continuous production, with one-time large projects treated separately. Mass production may consist of discrete units, whereas process production commonly involves continuous transformation of materials.

### 4.1.1 Job production (job shop)
Job shop production manufactures individual products or small quantities according to specific customer requirements. Different jobs may follow different processing routes through general-purpose machines grouped by function (process layout). It is generally a make-to-order system with high variety and low volume.

Examples: custom machine tools, repair workshops, specialized dies, tailor-made furniture and custom engineering components. An open job shop accepts work for external customers, while a closed job shop mainly produces parts for internal requirements.

Advantages include flexibility, customization, effective use of general-purpose equipment and opportunity for skilled workers to perform varied tasks. Disadvantages include complex routing and scheduling, higher unit costs, frequent setups, longer throughput times and potentially high WIP due to waiting between operations.

### 4.1.2 Batch production
Identical products are manufactured in finite groups or lots. After completion of one batch, the equipment may be adjusted for another product. Batch production is suitable for moderate volume and variety, with recurring demand for several product types.

Examples: garments, machine components, bakery products, medicines and different sizes of fasteners. It combines some economies of repetition with product flexibility, but setup time, batch-size decisions, inter-batch waiting and inventory remain important. Economic batch quantity balances setup and inventory holding costs (see [[Unit 3 - Materials Management#3.4.4 Replenishment model]]).

### 4.1.3 Mass or flow production
Mass production manufactures standardized discrete products in large quantities using a predetermined sequence of operations, specialized equipment and a product/line layout. The products flow from one workstation to the next at a planned rate.

Examples: automobiles, televisions, refrigerators and standard consumer appliances. It offers high output, low unit cost, short processing times, consistent methods and simpler routing. Its disadvantages include high initial investment, low flexibility, repetitive work and vulnerability to disruptions at individual stations. Line balancing and reliable maintenance are especially important.

### 4.1.4 Continuous process production
Materials undergo a continuous or nearly continuous sequence of physical or chemical transformations in dedicated, highly integrated equipment. Production often operates for long periods with few changes or stoppages.

Examples: oil refining, chemical production, cement, power generation and paper manufacture. It provides high throughput, low handling cost and consistent output, but requires high capital investment, stable demand, specialized process control and planned maintenance. Shutdowns may be expensive; changing the product or process is relatively difficult.

### 4.1.5 Project production
A unique, large-scale product or facility is completed through a coordinated set of activities. In a fixed-position layout, the product remains at its site and labour, equipment and materials move to it.

Examples: bridges, dams, shipbuilding, large construction projects and specialized plant installations. Each project has a defined scope and completion date; CPM/PERT, milestone planning and resource scheduling are appropriate. Projects allow extensive customization but involve complex coordination, uncertainty and high cost if delays occur.

### 4.1.6 Comparison of production systems
| Factor | Job | Batch | Mass | Continuous process |
|---|---|---|---|---|
| Volume | Low | Medium | High | Very high |
| Variety | High | Medium | Low | Very low |
| Layout | Process | Process/cellular | Product | Integrated process |
| Equipment | General-purpose | General/special-purpose | Dedicated/specialized | Highly integrated |
| Labour | Highly skilled | Mixed skills | Specialized repetitive work | Skilled process monitoring |
| Flow | Variable, intermittent | Intermittent lots | Standardized line flow | Continuous |
| Unit cost | High | Medium | Low at scale | Low at scale |
| Flexibility | High | Moderate | Low | Very low |
| PPC emphasis | Job routing, priorities | Batch size, setups | Line balancing, rate | Process continuity |

---
## 4.2 Production Planning and Control (PPC)
**Production Planning and Control (PPC)** is the systematic planning, coordination, execution and monitoring of production activities to manufacture the required products in the right quantity and quality, at the required time and at economical cost, using available resources effectively.
### 4.2.1 Need and importance of PPC
- Ensures timely completion of orders and reliable delivery commitments.
- Maintains a smooth production flow by coordinating materials, manpower, machines and tools.
- Minimizes idle time, waiting, unnecessary movement, setup losses and WIP.
- Improves capacity utilization and productivity through balanced loading and scheduling.
- Reduces production costs, emergency purchases, overtime and excess inventory.
- Detects deviations, shortages and bottlenecks early so corrective measures can be taken.
- Coordinates production, purchasing, stores, maintenance, quality and sales departments.
- Maintains required output and quality while providing management with progress information.

PPC is particularly necessary when multiple products compete for common resources. Without it, local departments may appear productive while final orders remain incomplete because essential parts are unavailable.

### 4.2.2 Functions and phases of PPC
```mermaid
%%{init: {"flowchart": {"curve": "step"}}}%%
flowchart TD
    A[Forecast and customer orders] --> B[Prior planning: design and order writing]
    B --> C[Process planning and routing]
    C --> D[Materials and tool planning]
    D --> E[Loading]
    E --> F[Scheduling]
    F --> G[Dispatching]
    G --> H[Production execution]
    H --> I[Progress reporting and inspection]
    I --> J{Deviation from plan?}
    J -->|Yes| K[Expediting or replanning]
    K --> E
    J -->|No| L[Continue or close order]
```

**Planning phase:**

| Function | Explanation |
|---|---|
| Forecasting | Estimate future demand to plan output, inventory and capacity. |
| Order writing | Authorize and define the work required, specifying product, quantity and delivery. |
| Product design and process planning | Establish specifications, materials, operations, machines, tools and standard times. |
| Routing | Determine the sequence and work centres through which each job must pass. |
| Materials control | Ensure required materials are available in correct quantities and at required times. |
| Tool control | Plan tools, jigs, fixtures and gauges required by operations. |
| Loading | Assign work to machines, workers or departments according to available capacity. |
| Scheduling | Establish start and finish times and sequence jobs on resources. |

**Action phase — Dispatching:** release work to the shop floor according to the plan. Issue work orders, drawings, route sheets, material requisitions and tool instructions; authorize the start of operations and coordinate movement of materials and jobs.

**Control phase:**
- Progress reporting / follow-up: collect actual quantities, timings and status; compare them with planned targets.
- Expediting: remove obstacles causing delays, such as missing material, breakdowns or overdue operations.
- Inspection: verify conformity to quality requirements; report rejected or rework quantities.
- Corrective action and replanning: adjust resources, priorities, routes or schedules when deviations cannot be corrected within the original plan.

The control phase closes the feedback loop. It is not limited to inspection of finished products; it continuously evaluates production against quantity, time, cost and quality requirements.

### 4.2.3 Routing, loading, scheduling and dispatching
| Function | Key question | Output |
|---|---|---|
| Routing | Which operations and path? | Route sheet |
| Loading | Which machine or worker, and how much work? | Load plan |
| Scheduling | When and in what order? | Timetable / schedule |
| Dispatching | When should the authorized job actually start? | Released job order |
| Follow-up | Is work proceeding as planned? | Progress and exception reports |

For example, a shaft may require cutting → turning → drilling → grinding → inspection. Routing defines this sequence; loading assigns a particular machine; scheduling sets start and finish times; dispatching issues the instructions and materials; follow-up verifies completion.

### 4.2.4 Forms and records used in PPC
| Form | Typical contents and use |
|---|---|
| Bill of materials | Parts, quantities and material specifications; basis for material planning. |
| Production / work order | Product, job number, quantity, due date and authorization. |
| Route sheet | Operation sequence, machines, tools, setup and operation times. |
| Operation / instruction sheet | Detailed method, settings and quality requirements. |
| Material requisition | Authorizes issue of specified quantities to a job. |
| Tool requisition | Authorizes issue of tools, fixtures and gauges. |
| Load analysis sheet | Workload assigned to each department or machine in hours/days. |
| Master schedule | Overall product quantities and completion periods. |
| Job card / time ticket | Actual work performed and time spent by worker or machine. |
| Move order | Authorizes transfer of materials or partly completed work to the next operation. |
| Inspection report | Accepted, rejected and rework quantities. |
| Progress report / Gantt chart | Actual versus planned completion, delay and resource status. |

### 4.2.5 General PPC approach for different production types
| Production system | PPC approach |
|---|---|
| Job shop | Plan each order separately; detailed routing, finite-capacity loading, priority-based dispatching and close follow-up. |
| Batch | Plan batch quantity and release dates; coordinate material availability and minimize setup/changeover losses. |
| Mass | Standardize routing; balance assembly stations, schedule the production rate, maintain buffers where necessary and coordinate component supply. |
| Continuous process | Forecast stable demand; maintain continuous material/feed supply, monitor process parameters and schedule shutdowns. |
| Project | Break down project into activities; identify dependencies and milestones; use CPM/PERT and resource planning. |

---
## 4.3 Scheduling
**Scheduling** is the assignment of planned starting and finishing times to jobs and operations, with a defined sequence and allocation of available resources. It translates the production plan into an executable timetable.

Inputs include orders and due dates, routing, operation and setup times, available capacity, material availability and job priorities. A feasible schedule must not assign overlapping work to a single-capacity machine or violate operation precedence.

### 4.3.1 Importance for productivity and utilization
Scheduling reduces machine and labour idle time, waiting, unnecessary changeovers and order delays. It balances workloads, improves on-time delivery, establishes realistic completion dates and enables early detection of overloads. It supports higher productivity and effective capacity utilization, but maximizing utilization at every station can cause excess WIP and long queues if downstream capacity is limited.

$$\text{Utilization}=\frac{\text{Actual operating time}}{\text{Available time}}\times100\%$$

$$\text{Productivity}=\frac{\text{Output}}{\text{Input}}$$

Utilization measures the extent to which capacity is used; productivity measures output per unit input. A busy machine producing unnecessary inventory is not necessarily improving overall productivity.

### 4.3.2 Scheduling methods
- **Master production scheduling (MPS):** specifies finished product quantities and completion periods, based on forecasts, orders and capacity; a key input to MRP.
- **Perpetual scheduling:** maintains a continually updated aggregate load schedule for each department or machine, often using a load analysis sheet and Gantt load chart.
- **Order scheduling:** specifies detailed operations, starting and finishing times for each order; may use forward or backward scheduling.
- **Forward scheduling:** start at the earliest available time and determine earliest feasible completion.
- **Backward scheduling:** start from the due date and schedule operations backwards to determine latest required start dates. This reduces unnecessary early production but may reveal infeasible dates.

Priority rules for competing jobs include FCFS (first come, first served), SPT (shortest processing time), EDD (earliest due date) and CR (critical ratio). FCFS is simple, SPT tends to reduce mean flow time, EDD minimizes maximum lateness in the basic single-machine setting, and CR balances due-date urgency against remaining work. No single rule is best under all objectives and constraints.

### 4.3.3 Critical ratio scheduling
**Critical ratio (CR)** is a dynamic priority index comparing the time remaining until an order is due with the remaining processing time required to complete it.

$$\boxed{CR=\frac{\text{Due date}-\text{Current date}}{\text{Remaining processing time}}}$$

Use the same time units in numerator and denominator. Remaining processing time must be positive; completed jobs are excluded. Where appropriate, remaining work can include estimated setup, movement or other required time, but use the convention stated in the question.

| CR | Interpretation |
|---|---|
| $CR<0$ | Due date has passed; order is already overdue. |
| $CR=0$ | Due now, but work remains. |
| $0<CR<1$ | Insufficient time to finish at the current work estimate; behind schedule. |
| $CR=1$ | Exactly enough time; no allowance for delay. |
| $CR>1$ | More time available than work required; ahead of schedule in the CR sense. |

Schedule the lowest CR first, subject to feasibility and operational constraints. Recalculate after completion of a job or whenever time remaining, job status or due dates change. A negative ratio is not a reason to discard a job; it signals lateness. CR is a heuristic, not proof of an optimal schedule.

> [!example]- Supplementary practice: Today is day 10. Jobs A, B, C and D have due dates 18, 13, 16 and 12, and remaining processing times 4, 6, 6 and 1 days respectively. Find the critical ratios and initial priority order.
> | Job | Time until due | Remaining time | CR |
> |---|---:|---:|---:|
> | A | 8 | 4 | 2.00 |
> | B | 3 | 6 | 0.50 |
> | C | 6 | 6 | 1.00 |
> | D | 2 | 1 | 2.00 |
>
> Priority: B → C → A/D (tie). If earliest due date is the tie-breaker, the initial ranking is **B → C → D → A**. B is behind schedule; C is exactly on schedule; A and D have spare time relative to their processing times.
>
> If a single machine processes B first from day 10 to day 16, recompute all remaining ratios: A = $(18-16)/4=0.5$, C = $(16-16)/6=0$, D = $(12-16)/1=-4$. D now has highest priority. The dynamic sequence is therefore B → D → C → A (after D completes at day 17, C has CR $-1/6$ and A $1/4$). An initial priority list and a dynamically recalculated schedule need not be identical.

---
## 4.4 Gantt chart
A **Gantt chart** is a time-scaled bar chart showing planned and/or actual work for jobs, activities, machines or departments. The horizontal axis represents time; the vertical axis lists activities or resources. A horizontal bar starts at the scheduled start time and ends at the scheduled finish time; its length represents duration.

### 4.4.1 Format and types
| Component                     | Meaning                                         |
| ----------------------------- | ----------------------------------------------- |
| Time axis                     | Hours, days, weeks or months                    |
| Job/activity or resource axis | Tasks, orders, machines, workers or departments |
| Planned bar                   | Scheduled start, finish and duration            |
| Actual bar / progress shading | Actual start, finish or work accomplished       |
| Status-date line              | Current date for comparing plan and progress    |
| Legend                        | Defines symbols, colours, delays and milestones |
### 4.4.2 Preparation method
1. List all jobs, operations, resources and durations.
2. Identify immediate predecessors, material availability and due dates.
3. Choose a suitable time scale and list jobs or machines on the vertical axis.
4. Assign each operation a feasible start time based on its predecessors and resource availability.
5. Draw a bar from start to finish for every operation, avoiding machine conflicts.
6. Mark actual progress or a status-date line; compare with the baseline and update when needed.

Gantt charts are widely used because they are easy to prepare, understand and communicate, reveal overlapping operations, idle periods and workload, and allow planned progress to be compared with actual work. Basic bar charts become cumbersome for large dependency networks and do not automatically identify the critical path or account for resource conflicts; network analysis or scheduling software can complement them.

### 4.4.3 Scheduling using a Gantt chart
> [!example]- Supplementary practice: Three jobs require processing first on M1 and then on M2. Processing times (days) are A: 3, 2; B: 2, 4; C: 4, 1. For the fixed sequence A → B → C on both machines, prepare a feasible Gantt schedule, find makespan and machine utilization.
> Schedule M1 consecutively. On M2 each job starts only after its M1 operation finishes and M2 is free.
>
> | Job | M1 start–finish | M2 start–finish |
> |---|---|---|
> | A | 0–3 | 3–5 |
> | B | 3–5 | 5–9 |
> | C | 5–9 | 9–10 |
>
> The horizontal time units below are days, and day 0 is the beginning of the first day. The arbitrary calendar dates are used only to render Mermaid's Gantt chart.
>
> ```mermaid
> %%{init: {"flowchart": {"curve": "step"}}}%%
> gantt
>     title Machine loading schedule
>     dateFormat YYYY-MM-DD
>     axisFormat %d
>     section M1
>     A : a1, 2026-01-01, 3d
>     B : b1, after a1, 2d
>     C : c1, after b1, 4d
>     section M2
>     Idle : idle2, 2026-01-01, 3d
>     A : a2, after a1, 2d
>     B : b2, after a2, 4d
>     C : c2, after b2, 1d
> ```
>
> Gantt bars have no connecting flowchart arrows, so the step curve configuration applies only to the flowchart diagrams.
>
> Makespan = latest completion time = **10 days**. M1 busy time = 9 days; M2 busy time = 7 days. Utilization over the 10-day schedule: M1 = $9/10\times100=90\%$, M2 = $7/10\times100=70\%$. M1 idle time = 1 day, M2 idle time = 3 days. The given job order is a feasible schedule; optimal sequencing is not assumed.

---
## 4.5 Bottlenecking
A **bottleneck** is a resource or operation whose effective capacity limits the throughput of a production system relative to the required workload. In a serial line with one unit passing through each station, long-run maximum output cannot exceed the capacity of the slowest station.

For a workstation with a processing time of $t$ minutes/unit and one continuously available machine, capacity = $60/t$ units/hour. With $m$ identical parallel machines, nominal capacity = $60m/t$. Effective capacity is lower when downtime, setups and yield losses are present.

```mermaid
%%{init: {"flowchart": {"curve": "step"}}}%%
flowchart LR
    A[Cutting: 30 units/h] --> B[Queue or WIP]
    B --> C[Drilling: 15 units/h]
    C --> D[Finishing: 20 units/h]
    D --> E[Output: at most 15 units/h]
    style C stroke:#e05a47,stroke-width:3px
```

### 4.5.1 Causes and effects
Typical causes are unequal operation times, insufficient machines or skilled workers, breakdowns, long setup times, material shortages, rework and poor layouts or scheduling. Bottlenecks can move when product mix, staffing, demand or capacity changes.

Effects include accumulation of WIP before the constrained resource, starvation of downstream operations, longer lead times, lower throughput, late deliveries, higher holding costs and emergency overtime. The constraint may be overloaded while other machines are idle, so overall capacity must be assessed at system level rather than by averaging machine capacities.

### 4.5.2 Reduction methods
1. Identify the constraint using workload/capacity ratios, persistent queues, downtime and production records.
2. Exploit available bottleneck capacity: reduce setups, interruptions, avoidable downtime and defective work; ensure materials, tools and operators are ready.
3. Subordinate other operations to the constraint by releasing work at a sustainable rate and protecting the bottleneck against starvation with an appropriate buffer.
4. Elevate bottleneck capacity by adding shifts, parallel machines, alternative routes, cross-training workers or outsourcing selected operations when economical.
5. Rebalance the line by redistributing tasks within precedence and cycle-time constraints; redesign methods or layouts and maintain equipment preventively.
6. Recalculate capacity and repeat the process because another resource may become the constraint.

This sequence resembles the Theory of Constraints (supplementary framework). The textbook's line-balancing discussion (p. 4-31) similarly shows that unequal station rates cause idle time and restrict line output. Its heuristic method groups elemental tasks subject to precedence and allowable station cycle time.

For assembly lines, required cycle time = available production time / required output. If task times total $\sum t_i$, a theoretical minimum number of workstations is $\lceil\sum t_i/CT\rceil$, where $CT$ is cycle time. Actual stations may exceed this minimum because of precedence or indivisible tasks. Line efficiency is $\sum t_i/(N\times CT)\times100\%$.

> [!example]- Supplementary practice: A serial line has cutting, drilling and finishing operation times of 2, 4 and 3 minutes/unit respectively. Find the bottleneck and capacity; what happens if a second identical drilling machine is added?
> Nominal capacities are cutting $60/2=30$, drilling $60/4=15$ and finishing $60/3=20$ units/hour. Drilling is the bottleneck and line capacity is **15 units/hour**.
>
> Two drilling machines working in parallel provide $2(15)=30$ units/hour. The new capacity is $\min(30,30,20)=20$ units/hour; finishing becomes the new bottleneck. Improvement = $(20-15)/15\times100=33.33\%$, not 100%, because the constraint shifts. Assumptions: one visit to each stage, no downtime, sufficient demand, labour and materials.

## Related files
- [[01 Introduction]]
- [[02 CPM and PERT]]
- [[03 Materials Management]]
- [[MGMT-syllabus]]
- [[MGMT-CA3-QNA]]
- [[MGMT-QB]]
