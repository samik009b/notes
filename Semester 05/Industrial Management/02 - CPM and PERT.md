---

subject: Industrial Management
Studied: false
revised: 0
weightage: HIGH
comments: Focus on the numericals on CPM and PERT. Draw networks. Network crashing has no yet covered in exams.
Links:
---

> Check [[#Related files]]


# CPM & PERT

> [!info] Sources
> O. P. Khanna and A. Sarup, *Industrial Engineering and Management*, chapter 10 (printed pp. 10-1–10-22; PDF pp. 340–361); MGMT-syllabus.md, Unit 2; MGMT-QB.md, A6–A12 and B16–B23. EPO/LPO notation, interfering float and some practice examples supplement the textbook's terminology.

## 2.1 CPM and PERT
Project scheduling determines the sequence, starting times and completion times of activities in a project while respecting dependencies and available resources. A project is a temporary undertaking with a defined objective, beginning and end.

Network analysis represents activities and their interdependencies as a directed network. It helps plan, schedule, monitor and control complex projects by identifying activities that determine the completion date and activities that can be delayed without affecting it.

### 2.1.1 Critical Path Method (CPM)
**Critical Path Method (CPM)** is a network scheduling technique that uses known or estimated deterministic activity durations to determine project duration, critical activities and scheduling flexibility. It was developed in the late 1950s for industrial project planning and maintenance.

The critical path is the longest-duration path from the starting event to the finishing event. It determines the earliest possible completion time under the given activity durations and precedence constraints. A delay in a critical activity normally delays the project unless corrective action is taken.

Features:
- Uses one duration estimate for each activity.
- Identifies critical and non-critical activities and their floats.
- Supports time–cost trade-off analysis through crashing.
- Suitable for projects where durations can be estimated reasonably accurately.

Applications: construction, plant installation, shutdown maintenance, overhauling machinery and civil engineering projects.

### 2.1.2 Programme Evaluation and Review Technique (PERT)
**Programme Evaluation and Review Technique (PERT)** is a probabilistic network scheduling technique used when activity durations are uncertain. It was developed in 1958 for the US Navy's Polaris programme (the textbook traces its initial development to 1957).

For each activity, three estimates are used:
- Optimistic time ($t_o$): shortest plausible duration under favourable conditions.
- Most likely time ($t_m$): duration expected under normal conditions.
- Pessimistic time ($t_p$): longest plausible duration under unfavourable conditions.

Expected duration, standard deviation and variance:

$$t_e=\frac{t_o+4t_m+t_p}{6}$$

$$\sigma=\frac{t_p-t_o}{6},\qquad \sigma^2=\left(\frac{t_p-t_o}{6}\right)^2$$

PERT gives greater weight to the most likely duration and uses the range of estimates to measure uncertainty. It traditionally assumes a beta-like activity-duration distribution and approximates the project completion distribution using a normal distribution.

Applications: research and development, new product development, defence projects, space programmes and other non-repetitive projects with uncertain durations.

### 2.1.3 Difference between CPM and PERT
| Basis | CPM | PERT |
|---|---|---|
| Full form | Critical Path Method | Programme Evaluation and Review Technique |
| Nature | Deterministic | Probabilistic |
| Time estimates | One | Three |
| Traditional orientation | Activity-oriented | Event-oriented |
| Emphasis | Time and cost optimization | Time and uncertainty |
| Typical project | Construction, maintenance | R&D, novel projects |
| Probability of meeting deadline | Not directly calculated in basic CPM | Estimated from duration variance |
| Crashing | Explicit time–cost trade-off | Not the primary emphasis |

The event/activity distinction describes the traditional presentation in the textbook; modern implementations of both methods can use activity-on-node networks. Both identify critical paths and scheduling flexibility.

### 2.1.4 Six steps common to CPM and PERT
1. Define the project and list all significant activities.
2. Determine their sequence and immediate predecessors.
3. Draw the network connecting all activities.
4. Assign estimated durations (and relevant costs) to activities.
5. Calculate the critical path and project duration.
6. Use the network to plan, schedule, monitor and control the project.

```mermaid
%%{init: {"flowchart": {"curve": "step"}}}%%
flowchart TD
    A[Define activities] --> B[Determine dependencies]
    B --> C[Draw network]
    C --> D[Estimate activity times]
    D --> E[Calculate critical path and floats]
    E --> F[Execute and monitor]
    F --> G{Deviation from plan?}
    G -->|Yes| H[Update network]
    H --> E
    G -->|No| I[Continue to completion]
```

Network methods make dependencies and bottlenecks visible, establish realistic deadlines, support resource allocation and show the effect of schedule changes. Their accuracy depends on correct precedence information, realistic durations and regular updating. Basic CPM/PERT does not itself resolve limited-resource conflicts.

---
## 2.2 Network diagrams
### 2.2.1 Terminology
The textbook primarily uses activity-on-arrow (AOA) networks.

| Term | Meaning |
|---|---|
| Activity | A task consuming time and usually resources; represented by an arrow in AOA. |
| Event | An instantaneous milestone marking the beginning or end of one or more activities; represented by a circle (node). |
| Predecessor | An activity that must finish before a dependent activity can start, under finish-to-start precedence. |
| Successor | An activity following another activity. |
| Critical activity | An activity with zero total float under the normal project deadline; lies on a critical path. |
| Non-critical activity | An activity with positive total float and some scheduling flexibility. |
| Dummy activity | A dashed arrow of zero duration and zero resource consumption, used only to express logical dependencies in AOA. |
| Path | A connected sequence of activities from one event to another. |
| Critical path | Longest-duration start-to-finish path in the network. |
| Merge event | Event with two or more incoming activities. |
| Burst event | Event with two or more outgoing activities. |

An event cannot occur until every activity entering it has been completed. Activities leaving an event may begin when that event occurs. In activity-on-node (AON), nodes represent activities and arrows represent dependencies; dummy activities are generally unnecessary.

### 2.2.2 Rules for constructing a network
- List activities with their immediate predecessors and durations before drawing.
- Use arrows directed from earlier to later events, normally left to right; arrow length has no time significance.
- Avoid loops, disconnected activities and unintended dependencies.
- Use one start and one finish event; introduce zero-time dummy links if necessary.
- Number events so the head event number exceeds the tail event number (topological/Fulkerson numbering).
- In AOA, do not represent two distinct activities with the same pair of event numbers; introduce a dummy if required.

For example, in a construction project, foundation must be completed before structural work, while procurement may proceed independently. Both structure and procurement must finish before installation.

```mermaid
%%{init: {"flowchart": {"curve": "step"}}}%%
flowchart LR
    n1((1)) -->|Foundation| n2((2))
    n2 -->|Structure| n3((3))
    n1 -->|Procurement| n3
    n3 -->|Installation| n4((4))
```

A dummy prevents false dependencies. Suppose C requires A and B, but D requires only B. The following AOA network uses a dummy to link completion of B to the start of C without making D depend on A.

```mermaid
%%{init: {"flowchart": {"curve": "step"}}}%%
flowchart LR
    n1((1)) -->|B| n2((2))
    n1 -->|A| n3((3))
    n2 -.->|Dummy 0| n3
    n3 -->|C| n4((4))
    n2 -->|D| n4
```

---
## 2.3 Network time calculations
### 2.3.1 EPO and LPO (event times)
Let $E_i$ be the earliest possible occurrence (EPO) of event $i$ and $L_i$ its latest permissible occurrence (LPO). The textbook also expresses timing using earliest/latest start and finish times. EPO and LPO are event quantities, not durations.

**Forward pass (EPO):** start with $E_1=0$. Traverse the network in the arrow direction. For each event $j$, take the maximum of all incoming completion times:

$$E_j=\max_{i\to j}(E_i+t_{ij})$$

At a merge event, use the maximum because all predecessors must finish. The EPO of the final event gives the project duration $T$.

**Backward pass (LPO):** set $L_{\text{finish}}=E_{\text{finish}}$ when the target is earliest completion. Move backwards. For each event $i$, take the minimum of all outgoing permissible start times:

$$L_i=\min_{i\to j}(L_j-t_{ij})$$

At a burst event, use the minimum to avoid delaying any successor. If a fixed external deadline is given instead, use that deadline at the finish; negative slack can indicate a schedule that cannot meet it.

Event slack is $L_i-E_i$. Zero event slack alone does not prove that an activity connecting two zero-slack events is critical; check its total float.

### 2.3.2 Activity times
For activity $i\to j$ with duration $t_{ij}$:

| Quantity | Formula |
|---|---|
| Earliest start time (EST/ES) | $E_i$ |
| Earliest finish time (EFT/EF) | $E_i+t_{ij}$ |
| Latest finish time (LFT/LF) | $L_j$ |
| Latest start time (LST/LS) | $L_j-t_{ij}$ |

For AON, ES is the maximum EF of all predecessors; LF is the minimum LS of all successors. EF = ES + duration; LS = LF − duration.

### 2.3.3 Floats
**Float** is the allowable scheduling flexibility of an activity. Slack is often used for the corresponding flexibility of an event (although some books use the terms interchangeably).

| Type | Meaning | Formula for activity $i\to j$ |
|---|---|---|
| Total float (TF) | Delay possible without delaying project completion | $L_j-E_i-t_{ij}=LS-ES=LF-EF$ |
| Free float (FF) | Delay possible without delaying the earliest start of any successor | $E_j-E_i-t_{ij}$ |
| Independent float (IF) | Delay possible even if the preceding event occurs at its latest time and successor event must occur at its earliest time | $\max(0,E_j-L_i-t_{ij})$ |
| Interfering float (IntF) | Portion of total float whose use may delay successors' early starts, but not project finish | $TF-FF=L_j-E_j$ |

Under ordinary feasible earliest-completion scheduling, $0\le IF\le FF\le TF$. Total float may be shared among activities on the same path, so using one activity's float can reduce another's. Critical activities have TF = 0; several critical paths may exist.

---
## 2.4 PERT numerical problems
### 2.4.1 Probability of project completion
First calculate expected durations and variances for each activity. Perform CPM calculations using expected durations to identify the critical path. Assuming independent durations and treating that path as fixed:

$$\mu=\sum_{k\in CP}t_{e,k},\qquad \sigma_P=\sqrt{\sum_{k\in CP}\sigma_k^2}$$

For a deadline $D$:

$$Z=\frac{D-\mu}{\sigma_P},\qquad P(T\le D)\approx \Phi(Z)$$

Here $\Phi$ is the standard normal cumulative distribution function. Probability of missing the deadline is $1-\Phi(Z)$. Do not sum activity standard deviations; sum variances first. This is an exam approximation: near-critical paths, correlated durations and path switching can change the actual probability.

> [!example]- MAKAUT 2022–23 Q10 (B20–B23): Draw the seven-activity network, calculate expected times and variances, determine the critical path and project duration, and find the probabilities of finishing at least three weeks early and missing an 18-week deadline.
> Given estimates (weeks) and calculations:
>
> | Activity | $t_o$ | $t_m$ | $t_p$ | $t_e$ | Variance |
> |---|---:|---:|---:|---:|---:|
> | 1–2 | 1 | 1 | 7 | 2 | 1 |
> | 1–3 | 1 | 4 | 7 | 4 | 1 |
> | 1–4 | 2 | 2 | 8 | 3 | 1 |
> | 2–5 | 1 | 1 | 1 | 1 | 0 |
> | 3–5 | 2 | 5 | 14 | 6 | 4 |
> | 4–6 | 2 | 5 | 8 | 5 | 1 |
> | 5–6 | 3 | 6 | 15 | 7 | 4 |
>
> Example calculation for activity 3–5: $t_e=(2+4(5)+14)/6=6$ weeks; variance $=((14-2)/6)^2=4$ weeks².
>
> ```mermaid
> %%{init: {"flowchart": {"curve": "step"}}}%%
> flowchart LR
>     n1((1)) -->|2| n2((2))
>     n1 -->|4| n3((3))
>     n1 -->|3| n4((4))
>     n2 -->|1| n5((5))
>     n3 -->|6| n5
>     n4 -->|5| n6((6))
>     n5 -->|7| n6
>     linkStyle 1,4,6 stroke:#e05a47,stroke-width:3px
> ```
>
> Forward pass: $E_1=0$, $E_2=2$, $E_3=4$, $E_4=3$, $E_5=\max(2+1,4+6)=10$, $E_6=\max(3+5,10+7)=17$.
>
> Backward pass: $L_6=17$, $L_5=10$, $L_4=12$, $L_3=4$, $L_2=9$, $L_1=\min(9-2,4-4,12-3)=0$.
>
> | Event | EPO | LPO | Slack |
> |---|---:|---:|---:|
> | 1 | 0 | 0 | 0 |
> | 2 | 2 | 9 | 7 |
> | 3 | 4 | 4 | 0 |
> | 4 | 3 | 12 | 9 |
> | 5 | 10 | 10 | 0 |
> | 6 | 17 | 17 | 0 |
>
> | Activity | ES | EF | LS | LF | TF | FF | IF | IntF |
> |---|---:|---:|---:|---:|---:|---:|---:|---:|
> | 1–2 | 0 | 2 | 7 | 9 | 7 | 0 | 0 | 7 |
> | 1–3 | 0 | 4 | 0 | 4 | 0 | 0 | 0 | 0 |
> | 1–4 | 0 | 3 | 9 | 12 | 9 | 0 | 0 | 9 |
> | 2–5 | 2 | 3 | 9 | 10 | 7 | 7 | 0 | 0 |
> | 3–5 | 4 | 10 | 4 | 10 | 0 | 0 | 0 | 0 |
> | 4–6 | 3 | 8 | 12 | 17 | 9 | 9 | 0 | 0 |
> | 5–6 | 10 | 17 | 10 | 17 | 0 | 0 | 0 | 0 |
>
> Paths: 1–2–5–6 = 10 weeks; 1–3–5–6 = 17 weeks; 1–4–6 = 8 weeks. Therefore the critical path is **1–3–5–6**, with expected duration **17 weeks**.
>
> Project variance = $1+4+4=9$ weeks²; project SD = $\sqrt9=3$ weeks.
>
> (a) At least three weeks earlier means completion by week 14. $Z=(14-17)/3=-1$. From the normal table, $\Phi(-1)=0.1587$. Probability = **15.87%**.
>
> (b) For deadline 18, $Z=(18-17)/3=0.3333$. $\Phi(0.3333)\approx0.6306$. Probability of not meeting the due date = $1-0.6306=0.3694$, or **36.94%** (approximately 37.07% if Z is rounded to 0.33 before using a two-decimal table).

---
## 2.5 Network crashing
Crashing reduces project duration by spending additional direct cost to shorten selected activities (e.g. overtime, additional machinery or crews). It seeks a shorter completion time or minimum total project cost.

### 2.5.1 Time–cost relationship
Normal time ($T_n$) is the duration under normal working conditions; normal cost ($C_n$) is the corresponding direct cost. Crash time ($T_c$) is the shortest feasible duration; crash cost ($C_c$) is its corresponding direct cost.

$$\text{Cost slope}=\frac{C_c-C_n}{T_n-T_c}$$

Cost slope is the extra direct cost per unit of time saved, assuming a linear relationship. Maximum compression is $T_n-T_c$. Total cost = direct activity costs + indirect project costs (e.g. overhead per day). Direct cost usually increases as time decreases, while time-dependent indirect cost decreases. The economic optimum is the feasible duration with minimum total cost, not necessarily the shortest duration.

### 2.5.2 Crashing procedure
1. Calculate the normal critical path, project duration and direct cost.
2. Compute crash limits and slopes of crashable activities.
3. Select the cheapest feasible compression that shortens every current critical path. If one activity is common to all paths, it may suffice; otherwise crash a suitable combination.
4. Reduce duration within crash limits and recalculate the network after each change, especially when another path becomes critical.
5. Record direct, indirect and total costs at each feasible duration. Stop at the target, minimum total cost (if optimizing), or when no further project reduction is feasible.

> [!example]- Supplementary practice: A→B and C are parallel paths (A followed by B; C alone). Normal/crash times and costs are A: 4/2 days, ₹400/₹600; B: 3/2 days, ₹300/₹450; C: 6/4 days, ₹500/₹620. Indirect cost is ₹180/day. Find the minimum-cost duration.
> Slopes: A = ₹100/day; B = ₹150/day; C = ₹60/day. Initial paths AB = 7 days and C = 6 days. Direct cost = ₹1200.
>
> | Duration | Action | Direct cost | Indirect cost | Total |
> |---|---|---:|---:|---:|
> | 7 | Normal | 1200 | 1260 | 2460 |
> | 6 | Crash A by 1 | 1300 | 1080 | 2380 |
> | 5 | Crash A and C each by 1 | 1460 | 900 | 2360 |
> | 4 | Crash B and C each by 1 | 1670 | 720 | 2390 |
>
> After reaching 6 days, both paths are critical, so shortening C alone saves no project time. The minimum feasible duration is 4 days; the minimum total cost occurs at **5 days, ₹2360**.

---
## 2.6 Network updating and applications
Network updating is the revision of a project network and schedule based on actual progress, changes in activity durations, resource availability or scope. The textbook discusses updating explicitly on pp. 10-17–10-18.

At a chosen status date, record completed activities, actual start/finish dates, activities in progress and estimated remaining durations. Revise the remaining network and dependencies, calculate a new forward/backward pass, identify the revised critical path, compare the projected finish with the baseline and decide corrective actions. Preserve the original baseline for comparison; do not simply restart the project clock or ignore work already done.

Updating detects emerging critical paths, forecasts delays, supports expediting and resource reallocation, and keeps management informed. The frequency depends on project size, risk and pace of change.

Resource smoothing uses available floats to reduce fluctuations in resource demand without changing the project deadline. Resource levelling resolves resource over-allocation and may extend the deadline. These differ from crashing, whose immediate objective is reducing duration.

Network techniques are used for construction, plant repairs, new product launches, software development, research, equipment installation and large engineering projects. For a small independent task, a simple bar chart may be sufficient; networks are valuable when dependencies, critical activities and changing schedules matter.

## Related files
- [[01 - Introduction and Organization Management]]
- [[03 - Materials Management]]
- [[04 - Production Planning and Control]]
- [[Industrial Management Syllabus]]
- [[Industrial Management CA3 Questions and Answers]]
- [[Industrial Management Question Bank]]

[[02 - CPM and PERT#CPM & PERT|Go to top]]
