---
subject: Software Engineering
Studied: true
revised: 0
Weightage: LOW
Comments: Focus on drawing diagrams
Links:
---

> Check [[#Related files]]

# UML & Software Modeling
Software engineering is the discipline that primarily deals in the application of computer science and engineering knowledge for designing, building, and sustaining software products. Models can be classified into two broad categories: static and dynamic. This article analyzes the definitions, characteristics, and differences between the static and dynamic models in software engineering.

```mermaid
flowchart TD
    A[UML Diagram]

    A --> B
    A --> C
    A --> D

    subgraph S[" "]
        direction TB
        B["Structural / Static"]
        B1[Class Diagram]
        B2[ER Diagram]
        B3[Component Diagram]
        B4[Deployment Diagram]
        B --> B1
        B1 ~~~ B2
        B2 ~~~ B3
        B3 ~~~ B4
    end

    subgraph T[" "]
        direction TB
        C["Behavioural / Dynamic"]
        C1[Sequence Diagram]
        C2[State Machine Diagram]
        C3[Activity Diagram]
        C4[Use Case Diagram]
        C --> C1
        C1 ~~~ C2
        C2 ~~~ C3
        C3 ~~~ C4
    end

    subgraph U[" "]
        direction TB
        D[Interaction]
        D1[Sequence Diagram]
        D2["Communication /<br/>Collaboration Diagram"]
        D --> D1
        D1 ~~~ D2
    end

    style S fill:none,stroke:none
    style T fill:none,stroke:none
    style U fill:none,stroke:none
```
## 5.1 Static Models
In software engineering, a **static model is concerned with the architectural characteristics of a system**. **It describes the system's elements and how they are connected at a given time. Static models model the state.** Some of the well-known static models are:

- **Class Diagrams:** [Class Diagrams](https://www.geeksforgeeks.org/system-design/unified-modeling-language-uml-class-diagrams/) are the *residual classes, interfaces, and relationships between them in an Object-Oriented System.* They incorporate attributes, methods, and the relationships of one class with another.
- **Entity-Relationship Diagrams (ERD)**: Mainly employed in database-related work, *entity relationship diagrams depict the entities in a database, their characteristics and the connections they share*.
- **Component Diagrams:** [Component Diagram](https://www.geeksforgeeks.org/software-engineering/component-based-diagram/) diagrams *depict how the entire software is organized and the relationship* that these components of the software have with one another.
- **Deployment Diagrams:** A [Deployment Diagram](https://www.geeksforgeeks.org/system-design/deployment-diagram-unified-modeling-languageuml/) illustrates *how software architecture, designed on a conceptual level, translates into the physical system architecture* where the software will run as nodes.
## 5.2 Dynamic Models
**Dynamic model describes the behavior of complex systems in addition to time and comprises a group of models that give the current state of the system.** It describes how the system evolves with regards to certain events, the control flow and how the various components of the system interact. They are particularly crucial in that they describe the real-time character, execution of activities, roles, and occurrences within the system.

- **Sequence Diagrams**: [Sequence diagrams](https://www.geeksforgeeks.org/system-design/unified-modeling-language-uml-sequence-diagrams/) represent the *flow of messages between the objects to achieve a particular task* or a process.
- **State Machine Diagrams:** Applied to specify the possible conditions that an object can be in and the change of these conditions based on events.
- **Activity Diagrams:** [Activity](https://www.geeksforgeeks.org/dsa/activity-selection-problem-greedy-algo-1/) diagrams *illustrate the actions or processes in a system* as well as show when and if each activity/operation occurs.
- **Use Case Diagrams:** [Use Case Diagram](https://www.geeksforgeeks.org/system-design/use-case-diagram/) are principally used to *document requirements but also give a dynamic view* since they depict the utilization of the system by the users

> [!note] ## Static Model vs Dynamic Model
> 
> 
> | Aspect           | Static Model                                           | Dynamic Model                                                      |
> | ---------------- | ------------------------------------------------------ | ------------------------------------------------------------------ |
> | Focus            | Structure and relationships                            | Behavior and interactions                                          |
> | Time Perspective | Snapshot at a specific point in time                   | Changes and evolution over time                                    |
> | Examples         | Class diagrams, ER diagrams, component diagrams        | Sequence diagrams, state machine diagrams, activity diagrams       |
> | Usage            | Architecture, design, documentation                    | Behavior analysis, workflow modeling                               |
> | Nature           | Descriptive                                            | Behavioral                                                         |
> | Primary Concern  | Static relationships and dependencies                  | Dynamic processes and state changes                                |
> | Level of Detail  | High-level structural details                          | Detailed behavioral interactions                                   |
> | Purpose          | Define system architecture and data structures         | Analyze and validate system behavior                               |
> | Suitability      | Design and specification phases                        | Simulation, testing, and validation phases                         |
> | Tools            | UML class diagrams, ERD tools, architecture frameworks | UML sequence diagrams, state machine tools, activity diagram tools |
## 5.3 Why Modelling
Software modelling is needed to represent the structure, behavior, and functionality of a software system before its actual implementation. It helps developers understand, design, and manage complex systems effectively.

Importance of Software Modelling:
1. **Simplifies Complexity:** Breaks down complex software systems into understandable parts.
2. **Better Communication:** Provides a common visual language for developers, designers, and clients.
3. **Improves Design**: Helps identify design flaws and make necessary changes before implementation.
4. **Documentation:** Provides a clear representation of system architecture and behavior.
5. **Reduces Cost:** Detecting errors during the design phase reduces the cost of fixing them later.
6. **Better Maintenance**: Makes the system easier to understand, modify, and maintain.

**Conclusion:** Software modelling helps in developing reliable, maintainable, and well-structured software by providing a blueprint before implementation.
## 5.4 Class Diagram
A UML class diagram shows the structure of a system by displaying its classes, their attributes, methods, and the relationships between them. It helps the team understand how the system is organized and how components interact.
- Represents classes, attributes, methods, and relationships within a system.
- Helps developers understand, communicate, and document the software structure more effectively.
### 5.4.1 UML Class Notation
Classes are depicted as boxes, each containing three compartments for the class name, attributes, and methods.
- **Class Name:** The name of the class is typically written in the top compartment of the class box and is centered and bold.
- **Attributes:** Attributes, also known as properties or fields, represent the data members of the class. They are listed in the second compartment of the class box and often include the visibility (e.g., public, private) and the data type of each attribute.
- **Methods:** Methods, also known as functions or operations, represent the behavior or functionality of the class. They are listed in the third compartment of the class box and include the visibility (e.g., public, private), return type, and parameters of each method.
### 5.4.2 Visibility Notation
Visibility notations indicate the access level of attributes and methods. Common visibility notations include:
- `+` for public (visible to all classes)
- `-` for private (visible only within the class)
- `#` for protected (visible to sub-classes)
- `~` for package or default visibility (visible to classes in the same package)
### 5.4.3 Parameter Directionality
- In class diagrams, parameter directionality refers to the indication of the flow of information between classes through method parameters.
- It helps to specify whether a parameter is an input, an output, or both. This information is crucial for understanding how data is passed between objects during method calls.

There are three main parameter directionality notations used in class diagrams:
- **In (Input):** A parameter sent from the caller to the method being executed.
- **Out (Output):** A parameter sent from the method back to the caller after execution.
- **InOut (Input and Output):** A parameter that is sent to the method and also returns back to the caller.
### 5.4.4 Advantages of UML Class Diagram
- Helps in faster and more efficient system design and analysis.
- Improves understanding of object-oriented programming (OOP) concepts.
- Enhances communication between developers, designers, and stakeholders.
- Supports forward and reverse engineering during software development.
- Provides proper documentation of the system structure and components.
### 5.4.5 Applications of UML Class Diagram
- Used in software design and system architecture planning.
- Helps in database modeling and representing data structures.
- Useful for system documentation and maintenance.
- Widely used in object-oriented analysis and design.
- Commonly used in enterprise and large-scale application development.
### 5.4.6 Association Between Different Classes
| Basis               | Unary Association                                          | Binary Association                                  | N-ary Association                                              |
| ------------------- | ---------------------------------------------------------- | --------------------------------------------------- | -------------------------------------------------------------- |
| *Definition*        | A relationship in which a class is associated with itself. | A relationship between exactly two classes.         | A relationship involving three or more classes simultaneously. |
| *Number of classes* | One class.                                                 | Two classes.                                        | Three or more classes.                                         |
| *Objects involved*  | Different objects of the same class.                       | Objects belonging to two different classes.         | Objects belonging to three or more classes.                    |
| *Representation*    | A loop connecting the class to itself.                     | A straight association line connecting two classes. | A diamond connected to all participating classes.              |
| *Relationship*      | Represents a self-referencing relationship.                | Represents a relationship between two classes.      | Represents a complex relationship among multiple classes.      |
| *Usage*             | Used for hierarchical or recursive relationships.          | Used for simple relationships between classes.      | Used when a relationship depends on multiple classes together. |
| *Example*           | An Employee manages another Employee.                      | A Student enrolls in a Course.                      | A Supplier supplies a Product to a Project.                    |
![[class-associations.excalidraw]]
## 5.5 Interaction Diagram
An Interaction Overview Diagram (IOD) is a UML diagram that provides a high-level view of interactions and control flow within a system. It shows how components or objects communicate and collaborate to achieve a specific goal.
- Provides a high-level overview of system interactions without focusing on detailed message exchanges.
- Helps in requirements analysis, system design, documentation, and stakeholder communication.
### 5.5.1 Notations for Interaction Diagram
| Notation             | Symbol / Representation                     | Description                                      |
| -------------------- | ------------------------------------------- | ------------------------------------------------ |
| Initial Node         | Filled black circle (●)                     | Represents the starting point of an interaction. |
| Final Node           | Bullseye symbol (◉)                         | Represents the end of the interaction.           |
| Interaction Use      | Rectangle with `ref`                        | References an existing interaction diagram.      |
| Interaction          | Rectangular frame containing an interaction | Represents an inline interaction diagram.        |
| Interaction Fragment | Rectangular frame                           | Groups related interaction elements.             |
| Control Flow         | Solid arrow (→)                             | Shows the sequence and direction of execution.   |
| Decision Node        | Diamond (◇)                                 | Divides the flow based on a condition.           |
| Merge Node           | Diamond (◇)                                 | Combines alternative flows into one flow.        |
| Fork Node            | Thick horizontal/vertical bar               | Divides one flow into multiple parallel flows.   |
| Join Node            | Thick horizontal/vertical bar               | Synchronizes multiple parallel flows.            |
| Note                 | Rectangle with folded corner                | Provides additional information or comments.     |
### 5.5.2 Benefits
An Interaction Overview Diagram provides a high-level view of interactions and control flow within a system, making complex processes easier to understand and analyze.

- **Improves Understanding:** Provides a clear visual representation of the system's control flow and interactions.
- **Reduces Complexity:** Simplifies complex processes by presenting them at a high level.
- **Enhances Communication:** Helps stakeholders share and discuss system behavior effectively.
- **Supports Analysis and Improvement:** Makes it easier to identify issues, optimize workflows, and evaluate design decisions.
### 5.5.3 Use Cases
Interaction Overview Diagrams are used to visualize the overall flow of interactions in a system, helping in design, analysis, documentation, and testing.

- **System Design:** Provides a high-level view of system interactions and control flow.
- **Requirements Analysis:** Helps validate and understand system requirements and user needs.
- **Documentation:** Serves as a visual reference for system behavior and architecture.
- **Testing:** Assists in creating test cases and identifying important test scenarios.
## 5.6 Collaboration Diagram
In UML, a Collaboration Diagram is a type of Interaction Diagram that visualizes the interactions and relationships between objects in a system. It shows how objects collaborate to achieve a specific task or behavior. Collaboration diagrams are used to model the dynamic behavior of a system and illustrate the flow of messages between objects during a particular scenario or use case.
### 5.6.1 Notations of Collaboration Diagram

| Notation        | Representation                        | Description                                                            |
| --------------- | ------------------------------------- | ---------------------------------------------------------------------- |
| Object          | Rectangle with `objectName:ClassName` | Represents an instance of a class.                                     |
| Actor           | Stick figure                          | Represents an external user or entity interacting with the system.     |
| Link            | Solid line between objects            | Represents a connection between objects.                               |
| Message         | Arrow along a link                    | Represents communication between objects.                              |
| Sequence Number | `1`, `1.1`, `1.2`                     | Indicates the order in which messages are sent.                        |
| Guard Condition | `[condition]`                         | Specifies a condition that must be satisfied before a message is sent. |
| Iteration       | `*`                                   | Indicates repeated execution of a message.                             |
| Self Message    | Arrow looping back to the same object | Represents an object communicating with itself.                        |
### 5.6.2 Use cases of Collaboration Diagrams
- Collaboration diagrams help developers see how various parts of a system work together, making it easier to build and test software.
- They assist in visualizing interactions within the system, helping analysts and designers improve the system’s architecture.
- They are crucial for documenting system architecture and design choices, serving as useful reference materials for developers and testers.
- Collaboration diagrams help trace message flow and spot system issues, helping in debugging and troubleshooting tasks
## 5.7 Sequence Diagram
A Sequence Diagram focuses on the **time sequence of messages** exchanged between objects.
- Objects are arranged horizontally.
- Time progresses vertically from top to bottom.
- Messages are represented using arrows.
- Clearly shows the order of execution.

In a UML **Sequence Diagram**, messages represent communication between objects. The main types are,

|Message Type|Description|Representation|
|---|---|---|
|Synchronous Message|Sender waits until the receiver finishes executing the operation.|Solid line with filled arrowhead|
|Asynchronous Message|Sender does not wait for the receiver to finish.|Solid line with open arrowhead|
|Return Message|Represents the response or return of control from the receiver to the sender.|Dashed line with open arrowhead|
|Self Message|An object sends a message to itself, usually to execute an internal operation.|Arrow looping back to the same lifeline|
|Create Message|Creates a new object during the interaction.|Arrow pointing to the new object's lifeline|
|Delete Message|Destroys or terminates an object.|Arrow ending with an X at the lifeline|
>[!abstract] Difference between Sequence and COllaboration Diagram
>|Sequence Diagram|Communication Diagram|
|---|---|
|Focuses on time sequence.|Focuses on object relationships.|
|Shows messages in chronological order.|Shows messages through object connections.|
|Time progresses vertically.|No explicit time axis.|
|Uses lifelines.|Uses links between objects.|
|Message order is indicated by vertical positioning.|Message order is indicated by numbering.|
|Easier to understand complex message sequences.|Easier to understand object collaboration.|

## Related files
- [[01 - System Analysis and Design]]
- [[02 - System Design]]
- [[03 - Coding, Documentation and Testing]]
- [[04 - Software Project Management]]
- [[UML Diagram Examples]]

[[05 - UML and Software Modeling#UML & Software Modeling|Go to top]]
