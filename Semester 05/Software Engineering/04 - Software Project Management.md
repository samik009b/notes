---
subject: Software Engineering
Studied: true
revised: 0
Weightage: LOW
Comments: focus on functions of SPM, SCM and 4P
Links:
---

> Check [[#Related files]]

# Software Project Management

> ***Software Project Management (SPM)*** is all about planning, organizing, and observing the software development process to make sure the project is completed successfully, on time, and within budget. It involves tasks like planning, defining the project scope, calculating how much time and resources are needed, scheduling tasks, allocating resources, and tracking progress.
## 4.1 Functions of Software Project Management
- **Task Management:** Task management is a key part of project management. It involves <font color="#00b050"> using tools that help project managers keep track of schedules, project details, and deliverables in one place. </font> These tools help ensure everything stays <font color="#00b050">organized and on track</font>, making it easier to manage the project and meet deadlines. As a part of project management, task management accomplishes the following goals:
	- Easy-to-use ==task checklists== for creating task lists.
	- Making ==notes about project tasks== for yourself and other people.
	- Leaving ==comments or suggestions== on any aspect of the project.
	- Examining or adding details for every assignment.
	- ==Assigning meta-tags or keywords to assignments== for simpler tracking.

- **Time Tracking:** Time tracking is very important in project management. <font color="#00b050">It helps project managers meet deadlines for complex projects.</font> Project management software includes features that allow them to monitor how much time is spent on tasks, communication, emails, and calls. This tracking <font color="#00b050">ensures that projects stay on schedule and helps in billing clients accurately for the work done.</font> By keeping a close eye on time, project managers can better manage team productivity and project progress.

- **Project Scheduling:** Project scheduling helps <font color="#00b050">organize work based on deadlines or specific dates.</font> Tasks and projects can be planned simultaneously while keeping track of ongoing activities. When a task is created, it can be added to the schedule automatically, and reminders can be set. This feature is crucial for project managers to monitor important tasks and meet deadlines efficiently. It ensures that everything stays on track and nothing is missed.

- **Communication:** Communication is essential in project management. It <font color="#00b050">involves sharing information, instructions, feedback, and guidance with team members.</font> Good communication helps everyone work together and stay focused on project goals. It ensures that team members know *what to do* and *understand the project's objectives.* Clear communication also helps align project goals with the client's expectations.

- **Reporting:** Reporting is a key part of successful project management. It <font color="#00b050">provides a clear picture of how resources are used and how well the project is progressing toward its goals</font>. Regular reporting helps maintain quality control by tracking performance and sharing updates with the appropriate people. Reports allow project managers to monitor progress and keep *stakeholders, such as managers, financiers, donors, and government officials,* informed. <font color="#00b050">This keeps everyone on the same page, reducing the risk of conflicts and financial losses.</font>
### 4.1.1 Rayleigh Curve
![[Drawing 2026-11-23 18.00.57.excalidraw]]
In software engineering, the **Rayleigh curve** ==models how effort (manpower) or defect detection changes over a project's lifecycle==. It starts low during early planning, rises to a peak during core development or testing, and tapers off as the project
$$
L = C_k K^{1/3} t_d^{4/3})
$$
where,
- K = totla effort expanded in product development.
- L = product estimate in KLOC.
- $t_d$ = correlates to the time required for developing the product.
- $C_k$ = the state of technology constant that reflects requirements that impede the development of the program (*2 = poor dev env, 8 = good, 11 = excellent*). 
Exact values of $C_k$ can be calculated from historical data of the organization.
Putnam's model proposes that an ideal number of staff required to develop a project should follow the Rayleigh distribution. As the project progresses the staff requirement increases and after implementation and testing is done, the number of project staff reduces.

### 4.1.2 4 P's of Software Project Management
1. **People**: Refers to the individuals involved in software development and management. Includes: *Project managers, Developers, Testers, Customers, Stakeholders.* Focuses on team organisation, communication, leadership and coordination.
2. **Product**: Defines what needs to be developed. Includes: *Project objectives, Requirements, Scope, Features and functionality, Constraints.* Focuses on understanding what the customer expects from the software.
3. **Process**: Defines the methodology and activities used to develop the software. Includes: *Requirement analysis, Design, Coding, Testing, Maintenance.* Focuses on how the software will be developed.
4. **Project**: Deals with planning, organising and controlling the software development project. Includes: *Project planning, Cost estimation, Scheduling, Risk management, Monitoring and tracking.* Focuses on completing the project within the allocated time, budget and resources.
## 4.2 Software Quality
> Software quality is the degree of conformance to explicit or implicit requirements and expectations.

They can be categorised into two groups - **Factors that can be directly measured** & **Factors that can be measured indirectly**.
### 4.2.1 McCall's Quality Factors
McCall, Richards and Walters propose a useful categorization of factors that affect software quality. There software quality factors, focus on three important aspects of a software product:
	1. Operational characteristics
	2. Ability to undergo change.
	3. Adaptability to new environments.
Referring to the factors noted in figure above McCall and his colleagues provide the following descriptions:
**1. Correctness:** extent to which a program satisfies its specifications and fulfills the customer'sobjectives.
**2. Reliability:** expectation to perform it's inteded function with required precision.
**3. Efficiency:** amount of resources required by a program to function.
**4. Integrity:** extent to which data can be accessed by unauthorized persons.
**5. Usability:** effort required learning, operating, preparing input for and interpreting outout of a program.
**6. Maintainability:** effort required to fix an error in program.
**7. Flexibility:** effort required to modify an operational program.
**8. Testability:** effort required to test a program to ensure that it performs it's intended function.
**9. Portability:** effort required to transfer the program from one hardware or software system environment to another.

> [!YELLOW] LOC (Lines of Code)
LOC is the **simplest among all metrics available to estimate project size**. This metric is very popular because it is the simplest to use. Using this metric, the project size is estimated by counting the number of source instructions in the developed program. Obviously, while counting the number of source instructions, **lines used for commenting the code and the header lines should be ignored.** Determining the LOC count at the end of a project is a very simple job. However, accurate estimation of the LOC count at the beginning of a project is very difficult. In order to estimate the LOC count at the beginning of a project, **project managers usually divide the problem into modules, and each module into sub modules and so on, until the sizes of the different leaf-level modules can be approximately predicted**. To be able to do this, past experience in developing similar products is helpful. By using the estimation of the lowest level modules, project managers arrive at the total size estimation.
>
Lines-of-code (LOC) metrics **offer a gross measure of code**, but do not measure content well. However, LOC in combination with Halstead measures may help relate program size to functionality.

## 4.3 System Configuration Management (SCM)

**System Configuration Management (SCM)** is the process of managing, maintaining, tracking, and controlling the configuration of computer systems throughout their lifecycle.

In simple terms, it ensures that computers and servers have the correct software, settings, services, dependencies, and security configurations — and that these configurations remain consistent.
### **Key Objectives of SCM**

- **Control the evolution of software systems:** Ensure that changes to a software system are properly planned, tested, and integrated into the final product.
- **Enable collaboration and coordination:** Help teams collaborate and coordinate their work so that changes are properly integrated and everyone works from the same version of the software system.
- **Provide version control:** Enable teams to manage and track different versions of the system and revert to earlier versions if necessary.
- **Facilitate replication and distribution:** Ensure that software systems can be easily replicated and distributed to other environments, such as test, production, and customer sites.
- **Effective Bug Tracking:** Linking code modifications to issues that have been reported, makes bug tracking more effective.
- **Continuous Deployment and Integration:** SCM combines with continuous processes to automate deployment and testing, resulting in more dependable and timely software delivery.
- **Parallel Development:** SCM facilitates parallel development by enabling several developers to collaborate on various branches at once.
## 4.5 Project Monitoring

### 4.5.1 PERT Chart
The **PERT (Program Evaluation and Review Technique) Chart** is used for planning and mapping a project to determine its length.

Project managers often use PERT charts to:
1. break down tasks and responsibilities and simplify complex projects having too many moving parts.
2. assess risks and bottlenecks that could be associated with the project and cause delays.
3. find out whether a task requires more than one individual working on it and if their work is dependent on another.
#### Formulas
$$
Expected \space Time \space (T_e) = \frac {a + 4m + b}{6} \\
Variance (\sigma^2) = (\frac{b-a}{6})^2
$$
### 4.5.2 Gantt Chart
Project managers use Gantt charts right from the start to the end of a project. At times, this management tool is also used to break down tasks into subtasks in case of larger projects. The chart is represented via an X and Y axis that depicts the list of tasks and the timeline of the project, respectively.

A Gantt chart has the following features:
1. Displays tasks linearly on a **bar chart**.
2. Displays the **anticipated duration** of each task within a project as well as its entire timeline.
3. Aids in **coordinating** project resources and **scheduling** team member responsibility.
4. Provides clear **visualization of progress** and dependencies to easily identify problematic issues that take too much time and block progress on other tasks.
> [!danger] Problem:  A project has activities A-H with precedence and (Optimistic, Most-likely, Pessimistic) durations in days: A(-)=1,1,7; B(-)=1,4,7; C(-)=2,2,8; D(A)=1,1,1; E(B)=2,5,14; F(C)=2,5,8; G(D,E)=3,6,15; H(F,G)=1,2,3. Draw the activity diagram, identify the critical path, and calculate expected project completion and expected variation.
> *Answer:*
> #### 1. Calculate expected time and variance
> | Activity | \(a\) | \(m\) | \(b\) | Expected time $(t_e)$ | Variance $(\sigma^2)$ |
| -------- | ----- | ----- | ----- | --------------------- | --------------------- |
| A        | 1     | 1     | 7     | 2                     | 1                     |
| B        | 1     | 4     | 7     | 4                     | 1                     |
| C        | 2     | 2     | 8     | 3                     | 1                     |
| D        | 1     | 1     | 1     | 1                     | 0                     |
| E        | 2     | 5     | 14    | 6                     | 4                     |
| F        | 2     | 5     | 8     | 5                     | 1                     |
| G        | 3     | 6     | 15    | 7                     | 4                     |
| H        | 1     | 2     | 3     | 2                     | 0.111                 |
> ![[pert-problem-1.excalidraw]]
> Calculate the duration of every possible path.
>
>|Path|Calculation|Duration|
|---|---|---|
|A → D → G → H|2 + 1 + 7 + 2|12 days|
|B → E → G → H|4 + 6 + 7 + 2|**19 days**|
|C → F → H|3 + 5 + 2|10 days|
>The longest path is the critical path.
>*B -> E -> G -> H*
Therefore, the **expected project completion time is 19 days**.
> Expected project variation $(\sigma^2)$ = $(1 + 4 + 4 + 0.111) = 9.111 \space days^2$

## Related files
- [[01 - System Analysis and Design]]
- [[02 - System Design]]
- [[03 - Coding, Documentation and Testing]]
- [[05 - UML and Software Modeling]]
- [[UML Diagram Examples]]

[[04 - Software Project Management#Software Project Management|Go to top]]
