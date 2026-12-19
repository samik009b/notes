---
subject: Industrial Management
Studied: false
revised: 0
Weightage: LOW
Comments:
Links:
---

> Check [[#Related files]]

# Production Planning & Control

## 4.1 Types of production

Production transforms inputs (materials, labour, capital, information and energy) into goods or services with greater utility. A production system includes resources, processing, storage, inspection and outputs. Its design depends on variety, volume, demand, process and flexibility.

```mermaid
%%{init: {"flowchart": {"curve": "step"}}}%%
flowchart TD
    A[Production systems] --> B[Intermittent]
    A --> C[Continuous]
    A --> D[One-time project]
    B --> E[Job shop]
    B --> F[Batch]
    C --> G[Mass or flow]
    C --> H[Process]
```

### 4.1.1 Job production (job shop)

Individual or small-quantity, customer-specific products use general-purpose machines grouped by function. Routes vary; typically make-to-order, high-variety and low-volume. Examples: repair shops, custom machine tools, dies, furniture and engineering components. Open shops accept external work; closed shops mainly serve internal needs.

**Advantages:** Flexible, customized, varied skilled work and effective general-purpose equipment use. **Disadvantages:** Complex routing/scheduling, high unit cost, setups, long throughput and WIP waiting.

### 4.1.2 Batch production

Identical products are made in finite lots; equipment may be reset between batches. Suits moderate volume/variety and recurring demand, e.g. garments, medicines, bakery products and components. It combines repetition with flexibility, but setup time, batch size, waiting and inventory matter. Economic batch quantity balances setup and holding costs (see [[03 - Materials Management#3.4.4 Replenishment model]]).

### 4.1.3 Mass or flow production

Standardized discrete products are made in large quantities through a fixed sequence, specialized equipment and product/line layout. Examples: cars, televisions, refrigerators and appliances. It offers high output, low unit cost, short processing times and consistent methods, but needs high investment, has low flexibility and repetitive work, and is vulnerable to station disruption. Line balance and maintenance matter.

### 4.1.4 Continuous process production

Materials undergo nearly continuous physical or chemical transformation in integrated equipment, e.g. refining, chemicals, cement, power and paper. It provides high throughput and consistent output with low handling, but requires high capital, stable demand and specialized control. Shutdowns are costly and changes difficult.

### 4.1.5 Project production

A unique product or facility is built through coordinated activities. In fixed-position layout it stays at the site while people, equipment and materials move. Examples: bridges, ships and plant installations. CPM/PERT, milestones and resource scheduling suit projects. Customization is high, but coordination, uncertainty and delay costs are significant.

### 4.1.6 Comparison of production systems

| Factor | Job | Batch | Mass | Continuous process |
|---|---|---|---|---|
| Volume / variety | Low / high | Medium / medium | High / low | Very high / very low |
| Layout | Process | Process/cellular | Product | Integrated process |
| Equipment / labour | General-purpose; skilled | General and special; mixed | Specialized; repetitive | Integrated; process monitoring |
| Flow | Variable | Intermittent lots | Standard line | Continuous |
| Unit cost / flexibility | High / high | Medium / moderate | Low at scale / low | Low at scale / very low |
| PPC emphasis | Routing and priorities | Lot size and setups | Line balance and rate | Process continuity |

This classification follows the textbook's intermittent/continuous distinction; mass production can be discrete, while process production transforms materials continuously.

## 4.2 Production Planning and Control (PPC)

**Production Planning and Control (PPC)** plans, coordinates, executes and monitors production to make the required products, quantity and quality, on time and economically, using available resources effectively.

### 4.2.1 Need and importance of PPC

- Complete orders on time and make reliable delivery commitments.
- Coordinate materials, people, machines and tools for smooth flow.
- Reduce idle time, waiting, movement, setups and WIP.
- Improve capacity use through balanced loading and schedules.
- Reduce costs, emergency purchases, overtime and excess stock.
- Detect deviations, shortages and bottlenecks early.
- Coordinate production, purchasing, stores, maintenance, quality and sales.
- Maintain output and quality while reporting progress.

PPC matters when products compete for shared resources: a department can appear productive while orders remain incomplete because a required part is missing.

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
    I --> J{Deviation?}
    J -->|Yes| K[Expediting or replanning]
    K --> E
    J -->|No| L[Continue or close order]
```

**Planning phase:**

| Function | Explanation |
|---|---|
| Forecasting | Estimate demand for output, inventory and capacity. |
| Order writing | Authorize and define product, quantity and due date. |
| Design/process planning | Set specifications, materials, operations, equipment and times. |
| Routing | Choose operation sequence and work centres. |
| Materials/tool control | Ensure materials, tools, jigs, fixtures and gauges are available. |
| Loading | Assign work against capacity. |
| Scheduling | Set job sequence and start/finish times. |

**Action phase — dispatching:** Release work to the shop floor; issue orders, drawings, route sheets, material/tool requisitions and authorize operations.

Prior planning also includes product/process design and order writing, while routing selects work centres and operation sequence.

**Control phase:** Follow up actual progress against plan; expedite obstacles such as shortages or breakdowns; inspect quality; take corrective action or replan when deviations persist. This feedback loop covers time, quantity, cost and quality—not just final inspection.

### 4.2.3 Routing, loading, scheduling and dispatching

| Function | Key question | Output |
|---|---|---|
| Routing | Which path and operations? | Route sheet |
| Loading | Which resource and how much work? | Load plan |
| Scheduling | When and in what order? | Timetable |
| Dispatching | When may the authorized job start? | Released job order |
| Follow-up | Is work on plan? | Progress/exception report |

For a shaft, cutting → turning → drilling → grinding → inspection is the route; loading assigns a machine, scheduling sets times, dispatching issues work/materials, and follow-up checks completion.

### 4.2.4 Forms and records used in PPC

| Form | Use |
|---|---|
| Bill of materials | Parts, quantities and specifications for material planning. |
| Production/work order | Product, job, quantity, due date and authorization. |
| Route sheet | Operation sequence, machines, tools and times. |
| Operation/instruction sheet | Method, settings and quality requirements. |
| Material/tool requisition | Authorizes issue to job. |
| Load analysis | Work assigned to machine/department in hours or days. |
| Master schedule | Overall quantities and completion periods. |
| Job card/time ticket | Work performed and actual time. |
| Move order | Transfer of material/WIP to next operation. |
| Inspection report | Accepted, rejected and rework quantities. |
| Progress report/Gantt chart | Planned versus actual completion and delays. |

### 4.2.5 General PPC approach for different production types

| System | PPC approach |
|---|---|
| Job shop | Plan orders separately; detailed routing, capacity loading, priorities and close follow-up. |
| Batch | Plan lot sizes and release dates; coordinate materials and reduce setups. |
| Mass | Standard routes, line balancing, rate scheduling and component supply. |
| Continuous | Stable forecasts, continuous feed, process monitoring and planned shutdowns. |
| Project | Break into activities; plan dependencies, milestones and resources using CPM/PERT. |

## 4.3 Scheduling

**Scheduling** assigns start/finish times, sequence and resources to planned jobs and operations. Inputs include orders/due dates, routes, operation/setup times, capacity, material and priorities. A feasible schedule respects precedence and does not overlap jobs on a single-capacity machine.

### 4.3.1 Importance for productivity and utilization

Scheduling reduces idle time, queues, changeovers and lateness; balances workloads, improves delivery and exposes overloads. Maximizing every station's utilization can create excess WIP if downstream capacity is constrained.

$$\text{Utilization}=\frac{\text{Actual operating time}}{\text{Available time}}\times100\%,\qquad \text{Productivity}=\frac{\text{Output}}{\text{Input}}$$

Utilization measures capacity use; productivity measures output per input. A busy machine producing unnecessary stock may not improve system productivity. Scheduling also sets realistic completion dates and enables early overload detection.

### 4.3.2 Scheduling methods

- **Master production schedule (MPS):** finished-product quantities and periods, based on demand and capacity; input to MRP.
- **Perpetual scheduling:** continuously updated aggregate loads by department or machine, often shown in a Gantt load chart.
- **Order scheduling:** detailed operation times for each order; may be forward or backward.
- **Forward:** schedule from earliest available time to find earliest completion.
- **Backward:** schedule from due date to find latest starts; avoids unnecessary early production but may expose infeasible dates.

Priority rules include FCFS (first come), SPT (shortest processing), EDD (earliest due date) and CR (critical ratio). SPT tends to reduce mean flow time; EDD minimizes maximum lateness in the basic single-machine setting; CR compares urgency with remaining work. No rule is best for every objective.

### 4.3.3 Critical ratio scheduling

**Critical ratio (CR)** compares time until due with remaining processing time:

$$\boxed{CR=\frac{\text{Due date}-\text{Current date}}{\text{Remaining processing time}}}$$

Use matching time units and positive remaining time; exclude completed jobs. Include setup/movement only as directed by the problem.

| CR | Interpretation |
|---|---|
| $CR<0$ | Overdue |
| $CR=0$ | Due now with work remaining |
| $0<CR<1$ | Behind schedule |
| $CR=1$ | Exactly enough time |
| $CR>1$ | Ahead of schedule in CR terms |

Prioritize the lowest CR, subject to feasibility, and recalculate as time or job status changes. Negative CR signals lateness, not a reason to discard the job; CR is a heuristic, not an optimality proof.

> [!example]- Supplementary: Today is day 10. Due dates A–D: 18, 13, 16, 12; remaining times: 4, 6, 6, 1 days. Find CR and priority.
> | Job | Time until due | Remaining time | CR |
> |---|---:|---:|---:|
> | A | 8 | 4 | 2.00 |
> | B | 3 | 6 | 0.50 |
> | C | 6 | 6 | 1.00 |
> | D | 2 | 1 | 2.00 |
>
> Initial order: B → C → A/D (tie); EDD tie-break gives B → C → D → A. If B runs first from day 10 to 16, recalculate: A .50, C 0, D −4, so D becomes most urgent. Dynamic scheduling can differ from initial ranking.

## 4.4 Gantt chart

A **Gantt chart** is a time-scaled bar chart of planned/actual work by job, activity, machine or department. Time runs horizontally; activities/resources vertically; bars show start, finish and duration.

### 4.4.1 Format and types

| Component | Meaning |
|---|---|
| Time/activity axes | Time scale and listed jobs, resources or tasks. |
| Planned bar | Scheduled start, finish and duration. |
| Actual/progress bar | Actual start, finish or completion. |
| Status-date line | Current point for comparison. |
| Legend | Symbols for status, delay and milestones. |

### 4.4.2 Preparation method

1. List jobs/operations/resources and durations.
2. Identify predecessors, material dates and due dates.
3. Choose scale and list jobs/resources.
4. Assign feasible starts using precedence and capacity.
5. Draw bars without machine conflicts.
6. Mark actual progress/status date and update against the baseline.

Charts are easy to read and reveal overlap, idle time and workload, but large dependency networks and critical paths require network analysis or scheduling software; charts do not automatically resolve resource conflicts.

### 4.4.3 Scheduling using a Gantt chart

> [!example]- Supplementary: Jobs A, B, C use M1 then M2. Times: A 3,2; B 2,4; C 4,1 days. Fixed sequence A → B → C on both machines. Find schedule, makespan and utilization.
> | Job | M1 | M2 |
> |---|---|---|
> | A | 0–3 | 3–5 |
> | B | 3–5 | 5–9 |
> | C | 5–9 | 9–10 |
>
> ```mermaid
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
> Makespan = 10 days. M1 busy 9 days, M2 busy 7; utilization is 90% and 70%. The given sequence is feasible; optimal sequencing is not assumed.

## 4.5 Bottlenecking

A **bottleneck** is a resource whose effective capacity limits system throughput relative to workload. In a serial line, output cannot exceed the slowest station's capacity. For one machine taking $t$ minutes/unit, nominal capacity is $60/t$ units/hour; for $m$ identical parallel machines, $60m/t$. Downtime, setup and defects reduce effective capacity.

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

Causes include unequal operation time, inadequate machines/staff, breakdowns, setups, shortages, rework and poor layout/scheduling. Constraints move as product mix, demand or capacity changes. Effects include queues before the constraint, downstream starvation, longer lead time, lower throughput, late delivery, higher holding costs and overtime. Assess total system capacity, not average machine capacity.

### 4.5.2 Reduction methods

1. Identify constraints using capacity/workload, queues, downtime and output records.
2. Exploit the bottleneck: reduce setups, avoidable downtime and defects; prepare materials, tools and operators.
3. Pace other work to its capacity and protect it from starvation with a suitable buffer.
4. Elevate capacity with shifts, parallel machines, alternate routes, cross-training or economical outsourcing.
5. Rebalance tasks within precedence/cycle-time limits; improve methods, layout and maintenance.
6. Reassess, since another resource may become the constraint.

This resembles the Theory of Constraints; textbook line balancing groups tasks subject to precedence and cycle time. For an assembly line:

$$CT=\frac{\text{Available production time}}{\text{Required output}},\qquad N_{min}=\left\lceil\frac{\sum t_i}{CT}\right\rceil$$

Actual stations may exceed $N_{min}$ due to precedence or indivisible tasks. Efficiency $=\sum t_i/(N\times CT)\times100\%$.

> [!example]- Supplementary: Serial cutting, drilling, finishing take 2, 4, 3 minutes/unit. Find bottleneck/capacity; effect of second drilling machine?
> Capacities are 30, 15 and 20 units/hour. Drilling limits output to **15/hour**. A second drill gives 30/hour; new line capacity is $\min(30,30,20)=20$/hour, so finishing becomes the bottleneck. Gain = $(20-15)/15=33.33\%$, not 100%. Assumes no downtime and adequate demand, labour and materials.

## Related files
- [[01 - Introduction and Organization Management]]
- [[02 - CPM and PERT]]
- [[03 - Materials Management]]

[[04 - Production Planning and Control#Production Planning & Control|Go to top]]
