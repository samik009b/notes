---
subject: Software Engineering
Studied: false
revised: 0
Weightage: HIGH
Comments: Most important chapter
Links:
---

> Check [[#Related files]]

# System Design
## Context Diagram
### 2.1.1 What are Context Diagrams ?
Context Diagrams are **high-level visual representations that show the interactions between a system being developed and its external entities, such as users, other systems, or processes**. They provide a big-picture view of how the system fits into its environment without diving into the internal details of the system itself. 
Typically, they consist of a central system surrounded by external entities, with arrows representing data flow or interactions between them. They’re useful for understanding system boundaries and dependencies.
### 2.1.2 Inportance of context diagrams in system analysis 
- **Scope Definition:** Context diagrams define the system’s boundaries by highlighting its *interactions with external entities,* ensuring that the analysis focuses on pertinent components and processes. 
- **Requirement Gathering:** These *diagrams visualize how the system interacts with its environment, aiding in identifying both functional and non-functional requirements.* They offer clarity on the system’s objectives and its external interactions. 
- **Communication:** *Acting as a bridge between stakeholders, such as business users, developers, and project managers, context diagrams foster shared understanding of the system’s scope and context.* They streamline discussions and decision-making throughout the development process. 
- **Risk Identification:** Context diagrams *assist in spotting potential risks stemming from the system’s interactions with external entities*. They help stakeholders assess the implications of external factors on the system’s performance, security, and reliability.
### 2.1.3 Steps to create a context diagram
1. **Define the System:** Start by clearly defining the system you’re analyzing or designing, outlining its boundaries and objectives.
2. **Identify External Entities**: Recognize all external entities that interact with the system, including users, other systems, or processes that exchange data with it.
3. **View the Data Flows**: Determine how data flows between the system and external entities, specifying the types of data and their direction (input or output). 
4. **Sketch the Diagram:** Utilize standardized symbols and notation to create the context diagram. Position the system at the center and surround it with external entities, using arrows to depict data flow. 
5. **Label the Components**: Ensure each element of the diagram is clearly labeled, including the system, external entities, and data flows, providing concise descriptions for clarity. 
6. **Review and Verify:** Collaborate with stakeholders to review the context diagram, confirming its accuracy and completeness in representing the system’s interactions. 
7. **Maintain Stage**: Regularly update the diagram to reflect changes in the system or its external environment, ensuring it remains an accurate depiction of the system’s context.
### 2.1.4 Benefits of using context diagram 
Below are the benefits of using Context Diagram: 
- **Clarity:** Context diagrams offer a straightforward and clear snapshot of how the system interacts with its surroundings, aiding stakeholders in grasping its scope and context with ease.
- **Communication:** Serving as effective communication aids, these diagrams streamline discussions and decision-making among stakeholders, fostering collaboration between business users, developers, and project managers. 
- **Scope Definition**: By delineating the system’s boundaries and external entities, context diagrams assist in defining the project’s scope, ensuring that efforts are focused on pertinent components and processes.
- **Dependency Management:** Understanding the system’s relationships with external entities facilitates the management of dependencies, empowering stakeholders to anticipate and prepare for potential impacts of external changes. 
- **Risk Identification:** Context diagrams help pinpoint potential risks stemming from the system’s interactions with external elements, empowering stakeholders to identify, assess, and mitigate risks effectively. 
### 2.1.5 Challenges of using context diagram Below are the challenges of using Context Diagram: 
1. **Scope Creep:** Maintaining focus on relevant external entities and interactions can be challenging amidst attempts to expand the diagram’s scope beyond necessity. 
2. **Complexity Management:** Diagrams for intricate systems may become convoluted, making it difficult to sustain simplicity and clarity. 
3. **Accuracy:** Ensuring the diagram faithfully represents the system’s interactions demands rigorous analysis and validation, which can consume significant time and resources.
4. **Dependency Identification:** Understanding dynamic dependencies between the system and external entities poses a challenge, especially in environments where dependencies frequently change.
5. **Consensus Building:** Reaching agreement among stakeholders on the diagram’s content and representation proves challenging, particularly when differing perspectives and priorities come into play.
6. **Maintenance:** Keeping diagrams current as systems evolve and external factors shift demands ongoing effort and coordination among stakeholders
## 2.2 Data Flow Diagram
A Data Flow Diagram (DFD) is a graphical tool used to represent how data moves through a system. It shows *data inputs, outputs, data stores, and the processes that transform the data.* DFDs *provide a high-level overview of system functionality and are widely used in structured analysis due to their simplicity and clarity for both technical and non-technical users.*
DFDs help visualize the major steps in a system and illustrate how information flows between different components.

> [!example]- Context Level and Level-1 DFD — Paint/Hardware Store
> **External Entities:**
> - Supplier
> - Customer
> - Store Manager
>
> **Context Level DFD (Level 0)**
>
> ```mermaid
> flowchart LR
>     S[Supplier] -->|Registration and Item Details| P((0. Store Management System))
>     P -->|Registration Confirmation| S
>     C[Customer] -->|Phone or In-person Order| P
>     P -->|Bill or Unavailability Notice| C
>     M[Store Manager] -->|Discount and Scheme Details| P
>     P -->|Daily Transaction Report| M
> ```
>
> **Level-1 DFD**
>
> ```mermaid
> flowchart TD
>     S[Supplier] -->|Registration Details| P1((1.0 Register Supplier))
>     P1 --> D1[(Supplier Records)]
>     P1 -->|Registration Confirmation| S
>     S -->|Item and Price Details| P2((2.0 Manage Inventory))
>     P2 --> D2[(Inventory Records)]
>     C[Customer] -->|Phone or In-person Order| P3((3.0 Process Order))
>     D2 -->|Stock and Price Details| P3
>     P3 -->|Unavailability Notice| C
>     P3 -->|Available Order| P4((4.0 Billing and Discount))
>     D3[(Customer Records)] -->|Customer Status| P4
>     M[Store Manager] -->|Discount and Scheme Details| P5((5.0 Manage Schemes))
>     P5 --> D4[(Scheme Records)]
>     D4 -->|Applicable Discounts| P4
>     P4 -->|Bill| C
>     P4 -->|Stock Update| D2
>     P4 -->|Transaction Details| D5[(Transaction Records)]
>     D5 --> P6((6.0 Generate Daily Report))
>     P6 -->|Daily Transaction Report| M
> ```
>
> **Working:**
> 1. Suppliers register and provide item and price details.
> 2. Customers place orders by phone or in person.
> 3. Inventory is checked for availability.
> 4. If unavailable, a notice is sent to the customer.
> 5. Regular customers receive applicable discounts.
> 6. Bills are generated and inventory is updated.
> 7. Daily transactions and discount schemes are recorded.
>
> **Assumption:** The store manager manages discount schemes and receives daily transaction reports.

> [!example]- Data Flow Diagram (DFD) — Library Management System
> A DFD represents how data flows between external entities, processes and data stores within a system.
>
> **Level 0 DFD (Context Diagram)**
>
> ```mermaid
> flowchart LR
>     A[Student] -->|Book Request| B((Library System))
>     B -->|Book Details| A
>     C[Librarian] -->|Book Updates| B
>     B -->|Reports| C
> ```
>
> **Level 1 DFD**
>
> ```mermaid
> flowchart TD
>     A[Student] -->|Book Request| B((1. Search Book))
>     B -->|Search Query| D[(Book Database)]
>     D -->|Book Details| B
>     B -->|Availability| A
>     A -->|Issue Request| C((2. Issue Book))
>     C -->|Update Stock| D
>     C -->|Issue Record| E[(Transaction Database)]
>     C -->|Confirmation| A
> ```
>
> **Components:**
> - Rectangle — External entity
> - Circle — Process
> - Cylinder — Data store
> - Arrow — Data flow
>
> **Difference:** Level 0 represents the entire system as a single process, whereas Level 1 decomposes it into smaller processes.
### 2.2.1 Characteristics of Data Flow Diagram
1. **Graphical Representation:** DFDs use standard symbols (processes, data stores, data flows, external entities) to simplify complex systems into easy-to-read diagrams.
2. **Problem Analysis:** They help analyze system requirements by clarifying how data is processed, stored, and transferred.
3. **Abstraction:** DFDs focus on what the system does, not how it is implemented. Technical details are intentionally omitted.
4. **Hierarchy:** DFDs are built in levels: <font color="#974806">Level 0</font> (Context Diagram) → High-level overview and<font color="#974806"> Level 1+</font> → More detailed breakdown of system processes.
### 2.2.2 Levels of DFD
DFDs are categorized into various levels, with each level providing different degrees of detail. The levels are numbered from 0 and onward. The higher the level, the more detailed the diagram becomes.
1. **Level 0 DFD (Context Diagram):** Represents the entire system as one single process, showing its interaction with external entities. It highlights major inputs and outputs without internal details.
2. **Level 1 DFD:** Breaks the Level 0 process into major sub-processes. Shows internal data flows and data stores.
3. **Level 2 and Beyond:** Further decomposes Level 1 sub-processes for a detailed view of specific functional areas. Useful for large or complex systems requiring deeper analysis.
### 2.2.3 Components of DFD
#### 1. Process
Represents input to output transformation in a system that takes place because of process function.
- **Symbol:** Circle or rounded rectangle
- **Example:** "Validate User," "Generate Bill"
#### 2. Data Flow
Shows the movement of information between processes, entities, or data stores. The arrow symbol is the symbol of data flow. A relatable name should be given to the flow to determine the information which is being moved.
- **Symbol:** Arrow
- Each flow should represent one type of data.
#### 3. Data Store (Warehouse)
Represents where data is stored for later use. Two horizontal lines represent the symbol of the store. The warehouse is simply not restricted to being a data file rather it can be anything like a folder with documents, an optical disc, a filing cabinet.
- **Symbol:** Two horizontal lines 
- **Examples:** Database, file system, document folder
#### 4. External Entity (Terminator)
Users or systems outside the boundary that interact with the system. It can be, for example, organizations like banks, groups of people like customers or different departments of the same organization, which is not a part of the model system and is an external entity. Modeled systems also communicate with terminator.
### 2.2.4 Data Dictionary
In a database management system (DBMS), a data dictionary can be defined as <font color="#974806">a component that stores a collection of names, definitions, and attributes for data elements used in the database.</font> The database stores metadata, that is, *information about the database*. These data elements are then used as part of a database, research project, or information system.
It stores all information about *relationships or tables, from the schema and constraints used.* All metadata is preserved. In general, metadata refers to information about data. Thus, storing the connection scheme and other metadata in a single structure called a data dictionary or system directory. 

| **Field Name**  | **Data-Type** | **Field Size for Display** |      **Description**       |  **Example**  |
| :-------------: | :-----------: | :------------------------: | :------------------------: | :-----------: |
| **EmployeeID**  |    Integer    |             8              | Unique ID of each employee |    100025     |
|  **FullName**   |     Text      |             30             | Full name of the employee  | Emily Johnson |
|     **DOB**     |   Date/Time   |             10             | Date of birth of employee  |  1990-05-15   |
| **PhoneNumber** |    Integer    |             10             |  Phone number of employee  | 555-123-4567  |

> [!green] Some of the advantages of using a data dictionary are:
> 
> - In DBMS, the data model provides very little information about the database, so the data dictionary is very important to get the right knowledge about the entities, relationships, and attributes that exist in the data model.
> - The data dictionary provides consistency by reducing data redundancy in data collection and use among different team members.
> - Data dictionaries provide structured analysis and design tools by implementing data standards. Data standards are sets of rules that govern the collection, recording, and presentation of data.
> - Using a data dictionary helps define the naming convention used in the model.

### 2.2.5 Types of DFD

#### Physical DFD
Shows how the system operates or how the new system will be implemented.
- Clarifying which processes are manual and which are automated
- Describing processes in greater detail
- Sequencing processes in the order they must be executed
- Temporary data stores and transaction files
- Specifying actual document and file names
- Controls to ensure accuracy and completeness
- Describes processes for adding, reading, changing, and deleting records
- A CRUD matrix shows which programs or processes add, read, update, or delete master file records.
#### Logical DFD
Show how the business operates: It shows the processes that would exist regardless of the type of system implemented.

**The progression of creating data flow diagrams is:**
- Create a logical DFD of the current system
- Next add all the data and processes not in the current system which must be present in the new system
- Finally derive the physical data flow diagram for the new system

**Advantages of logical DFDs are:**
- Better communication with users
- More stable systems, since the design is based on a business framework
- Increased understanding of the business by analysts
- The system will have increased flexibility and be easier to maintain
- Elimination of redundancy
## 2.3 Top-Down and Bottom-Up Models
Top-down and bottom-up are two different approaches used for designing, developing, and analyzing systems. The top-down approach starts with the overall system and breaks it into smaller components, whereas the bottom-up approach starts with individual components and combines them to form the complete system.
### 2.3.1 Top-Down approach:
Requirements -> Design -> Implementation -> Verification -> Maintainance

### 2.3.2 Difference between Top-Down and Bottom-Up approach:

|Top-Down Model|Bottom-Up Model|
|---|---|
|The top-down model starts with the complete system and divides it into smaller subsystems or components.|The bottom-up model starts with individual components and combines them to form the complete system.|
|It follows a general-to-specific approach, moving from the overall system towards detailed components. Development begins with the main system or high-level requirements.|It follows a specific-to-general approach, moving from individual components towards the complete system. Development begins with low-level components, modules, or basic building blocks.|
|The system is progressively decomposed into smaller and more manageable parts until the required level of detail is reached.|Small components are developed independently and progressively integrated to construct larger subsystems and finally the complete system.|
|The primary focus is on the overall architecture, system structure, and high-level functionality.|The primary focus is on individual components, their functionality, and their integration.|
|It provides a clear overall structure, makes system planning easier, and helps maintain consistency with the main objectives.|It encourages component reuse, allows independent development of modules, and makes testing of individual components easier.|
|Low-level implementation details may be overlooked initially, and changes to the high-level design can affect many lower-level components.|The overall system architecture may not be clear initially, and integrating independently developed components can be difficult.|
|Testing generally proceeds from higher-level modules towards lower-level modules, often requiring stubs for unavailable lower-level components.|Testing generally begins with individual lower-level components and proceeds towards integrated modules, often using drivers to test them.|
|It is suitable for systems where requirements and overall architecture are clearly understood before implementation begins.|It is suitable when reusable components are available or when development can proceed incrementally from smaller components.|
|In a banking system, the developer may first design the complete banking system, then divide it into modules such as accounts, transactions, and loans.|In a banking system, the developer may first develop components such as account management and transaction processing, and then integrate them into larger modules and the complete system.|

## 2.4 Decision Tree
A Decision Tree offers a graphic read of the processing logic concerned in a higher cognitive process and therefore the corresponding actions are taken. The perimeters of a choice tree represent conditions and therefore the leaf nodes represent the actions to be performed looking at the result of testing the condition.
For example, consider Library Membership Automation Software (LMS) where it ought to support the following three options: New member, Renewal, and Cancel membership. These are explained as following below.
1. **New Member Option:**
    - **Decision:** Once the "new member" possibility is chosen, the software system asks for details concerning the member just like the member’s name, address, number, etc.
    - **Action:** If correct info is entered then a membership record for the member is made and a bill is written for the annual membership charge and the protection deposit collectible.
        
2. **Renewal Option:**
    - **Decision:** If the "renewal" possibility is chosen, the LMS asks for the member's name and his membership range to test whether or not he’s a sound member or not.
    - **Action:** If the membership is valid then the membership ending date is updated and therefore the annual membership bill is written, otherwise, a slip-up message is displayed.
        
3. **Cancel Membership Option:**
    - **Decision:** If the "cancel membership" possibility is chosen, then the software system asks for a member’s name and his membership range.
    - **Action:** The membership is off, a cheque for the balance quantity because of the member is written and at last, the membership record is deleted from the information.  

> [!example]- Decision Tree — Bank Loan Approval
> A bank approves loans based on the applicant's credit score, income and employment status.
>
> **Business rules:**
> - Credit score below 650 → Reject.
> - Credit score ≥ 650 and monthly income ≥ ₹50,000 → Approve.
> - Credit score ≥ 650 and lower income with permanent employment → Manual review.
> - Otherwise → Reject.
>
> ```mermaid
> flowchart TD
>     A{Credit Score ≥ 650}
>     A -->|Yes| B{Income ≥ ₹50,000}
>     A -->|No| C[Reject]
>     B -->|Yes| D[Approve]
>     B -->|No| E{Permanent Employee?}
>     E -->|Yes| F[Manual Review]
>     E -->|No| G[Reject]
> ```
## 2.5 Decision Table
A **Decision Table** is a tabular representation of decision-making logic that maps different combinations of conditions to their corresponding actions or outcomes.

- Each column represents a decision rule.
- Simplifies complex business logic.
- Helps identify missing or contradictory rules.
- Facilitates systematic test case generation.
### 2.5.1 Steps to Create a Decision Table
- **Identify Conditions:** Determine inputs affecting decisions.
- **Define Condition Alternatives:** List possible states for each condition.
- **Define Actions:** Identify the outcomes triggered by conditions.
- **Map Rules:** Create rows representing all combinations of conditions. 
- **Fill the Table:** Assign corresponding actions to each combination. 
- **Simplify:** Remove redundancies and resolve conflicts for clarity.
### 2.5.2 Components of Decision Table
A decision table generally contains the following elements:
- **Conditions:** Input factors or variables that affect the decision-making process.
- **Condition Alternatives:** Possible values for each condition, such as Yes/No, True/False, or value ranges.
- **Actions:** Operations or outputs produced based on specific condition combinations.
- **Decision Rules:** Unique combinations of conditions that determine which action should occur. 
- **Action Entries:** Indicators showing which actions are executed for each rule. 
- **Decision Outcome:** The final result obtained after evaluating conditions and actions, helping verify correct system behavior.

> [!example]- Decision Table — Bookstore Discount System
> **Assumptions:** Since quantity ranges and discount combination rules are not specified:
> - 1–2 copies per title: 5% discount.
> - 3–5 copies per title: 10% discount.
> - 6 or more copies per title: 15% discount.
> - Orders exceeding 6 books receive an additional 25% discount.
>
> | Conditions | R1 | R2 | R3 | R4 | R5 | R6 |
> |---|---|---|---|---|---|---|
> | Total books > 6 | Y | Y | Y | N | N | N |
> | Copies per title | 1–2 | 3–5 | ≥6 | 1–2 | 3–5 | 6 |
> | **Actions** | | | | | | |
> | 25% order discount | ✓ | ✓ | ✓ | | | |
> | 5% title discount | ✓ | | | ✓ | | |
> | 10% title discount | | ✓ | | | ✓ | |
> | 15% title discount | | | ✓ | | | ✓ |
>
> **Components:**
> - **Condition Stub:** Lists the conditions.
> - **Condition Entry:** Specifies condition values.
> - **Action Stub:** Lists possible actions.
> - **Action Entry:** Specifies applicable actions.
>
> Each column represents a decision rule that determines the applicable discounts.

> [!example]- Decision Table — E-commerce Discount System
> An e-commerce website provides discounts based on premium membership, order value and coupon availability.
>
> **Business rules:**
> - Premium members receive 10% discount.
> - Orders worth ₹5,000 or more receive an additional 5%.
> - A valid coupon provides an additional 5%.
> - All applicable discounts are added together.
>
> | Conditions | R1 | R2 | R3 | R4 | R5 | R6 | R7 | R8 |
> |---|---|---|---|---|---|---|---|---|
> | Premium member | Y | Y | Y | Y | N | N | N | N |
> | Order ≥ ₹5,000 | Y | Y | N | N | Y | Y | N | N |
> | Valid coupon | Y | N | Y | N | Y | N | Y | N |
> | **Actions** | | | | | | | | |
> | 20% discount | ✓ | | | | | | | |
> | 15% discount | | ✓ | ✓ | | | | | |
> | 10% discount | | | | ✓ | ✓ | | | |
> | 5% discount | | | | | | ✓ | ✓ | |
> | No discount | | | | | | | | ✓ |
>
> With 3 binary conditions, there are 2³ = 8 possible decision rules.
## 2.6 Structured English
## 2.7 Functional & Object Oriented Design Approach
>[!blue] What is Function Oriented Design?
> Function-oriented design is the result of ==focusing attention on the function of the program==. This is based on the stepwise refinement. Stepwise refinement is based on the iterative procedural decomposition. Stepwise refinement is a top-down strategy where a program is refined as a hierarchy of increasing levels of detail.   
> *We start with a high-level description of what the program does. Then, in each step, we take one part of our high-level description and refine it.* Refinement is actually a process of elaboration. The process should proceed from a highly conceptual model to lower-level details. *The refinement of each module is done until we reach the statement level of our programming language.*

> [!blue] What is Object Oriented Design ?
> Object-oriented design is the result of focusing attention on the ==data that are to be manipulated by the program.== Thus, it is orthogonal to function-oriented design. *The object-oriented design begins with an examination of real-world "things". These things have individual characteristics in terms of their attributes and behaviors.* 
> Objects are independent entities that may readily be changed because all state and representation information is held within the object itself. Objects may be distributed and may execute sequentially or in parallel. Object-oriented technology contains the following three keywords - 
> - **Objects:** Software packages are designed and developed to correspond with real-world entities that *contain all the data and services to function as their associated entity messages.* 
> - **Communication:** Communication mechanisms are established that *provide how objects work together.* 
> - **Methods:** Methods are *services that objects perform to satisfy the functional requirements of the problem domain.* Objects request services of the other objects through messages.

| **COMPARISON FACTORS** |                                 **FUNCTION ORIENTED DESIGN**                                 |                                                              **OBJECT ORIENTED DESIGN**                                                               |
| :--------------------: | :------------------------------------------------------------------------------------------: | :---------------------------------------------------------------------------------------------------------------------------------------------------: |
|    **Abstraction**     |        The basic abstractions, which are given to the user, are real world functions.        |          The basic abstractions are not the real world functions but are the data abstraction where the real world entities are represented.          |
|      **Function**      |         Functions are grouped together by which a higher level function is obtained.         |               Functions are grouped together on the basis of the data they operate since the classes are associated with their methods.               |
|      **Execute**       | Carried out using structured analysis and structured design, i.e., Data Flow Diagram (DFD).  |                                                                Carried out using UML.                                                                 |
| **State Information**  | In this approach, the state information is often represented in a centralized shared memory. | In this approach, the state information is not represented in a centralized memory but is implemented or distributed among the objects of the system. |
|      **Approach**      |                                  It is a top-down approach.                                  |                                                              It is a bottom-up approach.                                                              |
|    **Begins Basis**    |                Begins by considering the use case diagrams and the scenarios.                |                                                      Begins by identifying objects and classes.                                                       |
|     **Decompose**      |          In function-oriented design, we decompose at the function/procedure level.          |                                                           We decompose at the class level.                                                            |
|        **Use**         |             This approach is mainly used for computation-sensitive applications.             |                              This approach is mainly used for evolving systems which mimic a business or business case.                               |
## 2.8 Coupling & Cohesion
### 2.8.1 Coupling
****Coupling**** refers to the degree of interdependence between software modules. High coupling means that modules are closely connected and changes in one module may affect other modules. Low coupling means that modules are independent, and changes in one module have little impact on other modules.
### 2.8.2 Cohesion
****Cohesion**** refers to the degree to which elements within a module work together to fulfill a single, well-defined purpose. High cohesion means that elements are closely related and focused on a single purpose, while low cohesion means that elements are loosely related and serve multiple purposes.
### 2.8.3 Types of Coupling
- **Data Coupling:** If the dependency between the modules is based on the fact that they communicate by passing only data, then the modules are said to be data coupled. In data coupling, the components are independent of each other and communicate through data. Module communications don't contain tramp data. Example-customer billing system.
- **Stamp Coupling** In stamp coupling, the complete data structure is passed from one module to another module. Therefore, it involves tramp data. It may be necessary due to efficiency factors- this choice was made by the insightful designer, not a lazy programmer.
- **Control Coupling:** If the modules communicate by passing control information, then they are said to be control coupled. It can be bad if parameters indicate completely different behavior and good if parameters allow factoring and reuse of functionality. Example- sort function that takes comparison function as an argument.
- **Common Coupling:** The modules have shared data such as global data structures. The changes in global data mean tracing back to all modules which access that data to evaluate the effect of the change. So it has got disadvantages like difficulty in reusing modules, reduced ability to control data accesses, and reduced maintainability.
- **Content Coupling:** In a content coupling, one module can modify the data of another module, or control flow is passed from one module to the other module. This is the worst form of coupling and should be avoided.
- **Functional Coupling:** Functional coupling occurs when two modules depend on each other's functionality, such as one module calling a function from another module. This type of coupling can result in tightly-coupled code that is difficult to modify and maintain.
- **Component Coupling:** Component coupling refers to the interaction between two classes where a class has variables of the other class. Three clear situations exist as to how this can happen. A class C can be component coupled with another class C1, if C has an instance variable of type C1, or C has a method whose parameter is of type C1,or if C has a method which has a local variable of type C1. It should be clear that whenever there is component coupling, there is likely to be interaction coupling.
### 2.8.4 Types of Cohesion
- **Functional Cohesion:** Every essential element for a single computation is contained in the component. A functional cohesion performs the task and functions. It is an ideal situation.
- **Sequential Cohesion:** An element outputs some data that becomes the input for other element, i.e., data flow between the parts. It occurs naturally in functional programming languages.
- **Communicational Cohesion:** Two elements operate on the same input data or contribute towards the same output data. Example- update record in the database and send it to the printer.
- **Procedural Cohesion:** Elements of procedural cohesion ensure the order of execution. Actions are still weakly connected and unlikely to be reusable. Ex- calculate student GPA, print student record, calculate cumulative GPA, print cumulative GPA.
- **Temporal Cohesion:** The elements are related by their timing involved. A module connected with temporal cohesion all the tasks must be executed in the same time span. This cohesion contains the code for initializing all the parts of the system. Lots of different activities occur, all at unit time.
- **Logical Cohesion:** The elements are logically related and not functionally. Ex- A component reads inputs from tape, disk, and network. All the code for these functions is in the same component. Operations are related, but the functions are significantly different.
### 2.8.5 Advantages of Low Coupling and High Cohesion
#### Advantages of Low coupling
- **Improved maintainability:** Low coupling *reduces the impact of changes in one module on other modules*, making it easier to modify or replace individual components without affecting the entire system.
- **Enhanced modularity:** Low coupling *allows modules to be developed and tested in isolation,* improving the modularity and reusability of code.
- **Better scalability:** Low coupling *facilitates the addition of new modules and the removal of existing ones*, making it easier to scale the system as needed.
#### Advantages of High cohesion
- **Improved readability and understandability:** High cohesion *results in clear, focused modules with a single, well-defined purpose,* making it easier for developers to understand the code and make changes.
- **Better error isolation:** High cohesion *reduces the likelihood that a change in one part of a module will affect other parts,* making it easier to
- **Improved reliability:** High cohesion *leads to modules that are less prone to errors* and that function more consistently, 
- leading to an overall improvement in the reliability of the system.

## Related files
- [[01 - System Analysis and Design]]
- [[03 - Coding, Documentation and Testing]]
- [[04 - Software Project Management]]
- [[05 - UML and Software Modeling]]
- [[UML Diagram Examples]]

[[02 - System Design#System Design|Go to top]]
