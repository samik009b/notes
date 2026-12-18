# System Analysis & Overview
[[01 - System Analysis and Design|Link]]
#### SDLC
*req. analysis -> system design -> implement -> testing -> deploy & maintain*
#### waterfall model
*req. analysis -> system design -> implement -> testing  -> deploy & maintain*
**adv:** simple, structured, understandable, defined, requirements clear.
**disadv:** rigid, late testing, frequent change expensive.
#### spiral model
*plan -> risk analysis -> engineering -> evaluation*
**adv:** risk identify, allows change on feedback, prototype possible for large & complex project.
**disadv:** expensive, complex, skilled personnel, number of iteration uncertain. 
#### cocomo model
software cost estimation model (effort, development time, cost).
**types:** organic *(small software)*, semi-detached *(medium complexity, familiar & unfamiliar requirements)* , embedded *(complex, strict constraints)*.
#### feasibility analysis
1. **technical** 
2. **economic**
3. **operational**
4. **schedule**
5. **legal**
# System Design
[[02 - System Design|Link]]
#### context diagram
interaction between system, ext. entities (user, other system, process). no internal details.
*scope, requirement, communication, risk identify*
**steps** define, ext. entity, flow, sketch, label, review, maintain
#### DFD
movement of data. data inputs, outputs, stores, process.
**characteristics:** graphical, abstract, hierarchy, problem analysis
**level (details increase):** 0 (context diagram), 1, 2
#### data dictionary
component that stores collections. metadata *(info about db)* 
**adv:** right knowledge of entity, consistent, data standards, naming convention
**types:** *physical* (system implementation - describe, sequence, temp store, specify, CRUD matrix), *logical* (business process implementation - communication, stable, understanding, flexibility, eliminate redundancy)
#### top-down
- system into smaller system
- dev begins with HLD
- focus on overall architecture
- planning is easier, maintain consistency
#### bottom-up
- individual components into system
- focus on smaller components
- allows reusing components
#### decision tree
graphical representation of processing logic
#### decision table
software testing technique used to represent combinations of conditions and their corresponding actions in tabular format
**steps:** identify, alternative, actions, map rules, fill table, simplify
#### coupling
data, stamp, functional, component, control
#### cohesion
functional, sequential, communicational, procedural, logical
# Coding, Documentation & Testing
[[03 - Coding, Documentation and Testing|Link]]
# Software Project Management
[[04 - Software Project Management|Link]]
#### software project manaegment
planning, organizing, observing. task planning, scheduling, scope defnining, resouree allocating.

**functions** first we *schedule project* to organize deadlines where tasks and project can be planned simultaneously with reminders. Then we *manage tasks* for employees using different tools for managers which keeps track of project, it's details in one place. Then we *track time* for complex projects to monitor time spent on task, calls, emails etc. help billing clients and managing productivity. Then we also do some *communication* which helps us sharing info, feedback, instruction, guidance etc. Helps understanding project goals among teams and keeps align with client's expectation. *Reporting* provides idea about the project progress, resource utilization to managers, stakeholders, clients. reduce risk of conflict and financial loss.

**rayleigh curve** tool to estimate project effort, schedule, defect. K, L, $t_d, c_k$ 
#### McCall's quality factors
I'm always *correct* & *efficient* so people call me *reliable*. I *maintain integrity* and take it everywhere so it's *portable*. But I'm *usable & testable* so my relationships are all *flexible*.
#### SCM
manage, maintain, track, control configs of computer system throughout lifecycle.
*objectives:* control evolution, collaboration, version control, replication & distribution, bug track ,CI/CD
#### project monitoring
**PERT**
planning & mapping project. breakdown task to simplify, assess risk, estimate manpower needed.

**Gantt**
represented in X, Y axis. displays bar chart amd expected duration, aids coordination, visualize progree.
****
# UML & Software Modeling
[[05 - UML and Software Modeling|Link]]
#### static model
architectural characteristics of a system. describes connections of entity at a given time and their states.
*example -* class diagram, ERD, component diagram
#### dynamic model
behaviour, interaction, evolution of system components.
*example -* sequence diagram, state machine diagram, use case diagram.
#### class diagram
1. UML
	class name, attributes, methods.
	fast design, analysis, communication, understanding, documentation.
#### interaction diagram
high level view of interaction and control at different times. *requirement analysis, system design, documentation, communication*. Imagine the fighting timeline in thanos vs avengers.
#### collaboration diagram
Imagine every avengers fighting with thanos. this diagram shows the collaboration between them. it models their behaviour and flow of message b/w them. *observation, documentation, tract msg, visualize interactions*

### All 14 UML Diagrams (T_T)

|Diagram|What you need to remember|
|---|---|
|Class|Classes, attributes, methods, relationships|
|Object|Objects and their links|
|Component|Software components and dependencies|
|Deployment|Hardware nodes and deployed software|
|Package|Groups of related elements|
|Composite Structure|Internal structure of a component|
|Profile|UML extensions|
|Use Case|Actors, use cases, system boundary|
|Activity|Workflow, decisions, start/end|
|State Machine|States and transitions|
|Sequence|Lifelines and chronological messages|
|Communication|Objects, links and numbered messages|
|Timing|State/value changes over time|
|Interaction Overview|Overall flow between interactions|
### The symbols

|Symbol|Meaning|
|---|---|
|Rectangle|Class, object, component or activity (depending on context)|
|Stick figure|Actor|
|Oval|Use case|
|Diamond|Decision or branching|
|Solid arrow|Message or direction of flow|
|Dashed arrow|Often a return or dependency|
|Dashed rectangle|Lifeline activation/frame, depending on diagram|
|Solid circle|Initial node|
|Bullseye|Final node|

## Related files
- [[Software Engineering CA3 Questions and Answers]]
- [[Software Engineering Question Bank]]
- [[01 - System Analysis and Design]]
- [[02 - System Design]]
- [[03 - Coding, Documentation and Testing]]
- [[04 - Software Project Management]]
- [[05 - UML and Software Modeling]]
- [[Software Engineering Syllabus]]
- [[UML Diagram Examples]]
