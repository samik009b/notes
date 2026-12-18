---
links: https://youtu.be/7xBcVtjmGwM
subject: Software Engineering
Studied: false
revised: 0
Weightage: HIGH
Comments: Highly theoritical chapter, focus on COCOMO for numericals. FPA numericals if possible
Links:
---

> Check [[#Related files]]
# System Analysis & Design
## 1.1 Overview of System Analysis & Design
> [!note] **Software Engineer**
> The IEEE defines software engineering as "the application of a systematic, disciplined, quantifiable approach to the development, operation, and maintenance of software; that is, the application of engineering to software".
### 1.1.1 System Analysis
It is a process of **collecting and interpreting facts, identifying the problems, and decomposition of a system into its components**.  
System analysis is conducted for the purpose of studying a system or its parts in order to identify its objectives. It is a problem solving technique that improves the system and ensures that all the components of the system work efficiently to accomplish their purpose. Analysis specifies what the system should do.
### 1.1.2 System Design
It is a process of planning a new business system or replacing an existing system by defining its components or modules to satisfy the specific requirements. Before planning, you need to understand the old system thoroughly and determine how computers can best be used in order to operate efficiently.  
System Design focuses on how to accomplish the objective of the system. System Analysis and Design (SAD) mainly focuses on:
- **Systems**
- **Processes**
- **Technology**

## 1.2 System Development Life Cycle (SDLC)
### 1.2.1 Definition
The Software Development Life Cycle (SDLC) is a systematic process used to develop, deliver, and maintain software. It defines a series of phases through which a software system passes, starting from the identification of requirements and continuing until its maintenance. The main objective of SDLC is to develop reliable, high-quality software within the required time and cost.
### 1.2.2 Requirement Analysis
In this phase, the requirements of the software are collected from the customer and other stakeholders. The requirements are analyzed, clarified, and documented in the form of a Software Requirements Specification (SRS) document. This phase establishes what the system is expected to do.
### 1.2.3 System Design
The requirements are converted into a detailed design of the software system. The architecture, database, modules, interfaces, data flow, and other technical aspects of the system are planned. The design provides a blueprint for the development team.
### 1.2.4 Implementation
In this phase, developers convert the system design into actual source code using appropriate programming languages and technologies. The software is usually developed in smaller modules, which are implemented and tested individually.
### 1.2.5 Testing
The developed software is systematically tested to identify defects and verify that it satisfies the specified requirements. Different types of testing, such as unit testing, integration testing, system testing, and acceptance testing, may be performed.
### 1.2.6 Deployment and Maintenance
After successful testing, the software is deployed in the target environment and made available to users. During maintenance, errors are corrected and necessary modifications or improvements are made according to changing requirements and the operating environment.
## 1.3 Waterfall Model
### 1.3.1 Introduction
The Waterfall Model is a traditional Software Development Life Cycle (SDLC) model in which software development proceeds through a sequence of well-defined phases. Each phase is completed before the next phase begins, and the process generally flows downward like a waterfall. It is suitable when the requirements are clearly understood and unlikely to change.
### 1.3.2 Requirement Analysis
In this phase, all the requirements of the software are collected, analyzed, and documented. The development team discusses with the customer to understand the required features, functions, constraints, and expected behavior of the system. The final requirements are documented in a **Software Requirements Specification (SRS) document**.
### 1.3.3 System Design
The requirements obtained in the previous phase are converted into a detailed design of the software system. The overall architecture, database structure, modules, interfaces, data flow, and technologies to be used are decided. The design acts as a blueprint for the implementation phase.
### 1.3.4 Implementation
In this phase, developers write the actual program code based on the system design. The system is divided into smaller modules, and each module is developed separately. After implementation, the modules are generally tested individually to ensure that they work according to their specifications.
### 1.3.5 Testing
The developed modules are integrated and the complete system is tested. Different types of testing, such as unit testing, integration testing, system testing, and acceptance testing, are performed to identify and correct errors. The objective is to ensure that the software satisfies the specified requirements.
### 1.3.6 Deployment
After successful testing, the software is delivered and installed in the customer’s or user’s environment. The system is made available for actual use. Necessary configuration, installation, and user training may also be carried out during this phase.
### 1.3.7 Maintenance
After deployment, the software enters the maintenance phase. Errors discovered during actual use are corrected, and necessary modifications or improvements are made. Maintenance may also be required when the operating environment or user requirements change.
### 1.3.8 Advantages
The Waterfall Model is simple, structured, and easy to understand. Its clearly defined phases and extensive documentation make project management and progress tracking relatively straightforward. It works well for projects with stable and clearly defined requirements.
### 1.3.9 Disadvantages
The model is relatively rigid because changes to requirements become difficult and costly once development has progressed to later phases. Testing occurs relatively late in the development process, so major problems may be discovered after significant development work has already been completed. Therefore, it is less suitable for projects where requirements are uncertain or frequently changing.
## 1.4 Spiral Model
### 1.4.1 Introduction
The Spiral Model is a risk-driven Software Development Life Cycle (SDLC) model that combines the iterative nature of prototyping with the systematic approach of the Waterfall Model. Software development takes place through repeated cycles called spirals. Each cycle focuses on planning, identifying and analyzing risks, development, and evaluation of the software.
### 1.4.2 Planning
In this phase, the objectives, requirements, constraints, and resources for the current cycle are identified. The development team determines what needs to be achieved during that iteration. Requirements may be refined as the project progresses through subsequent cycles.
### 1.4.3 Risk Analysis
Risk analysis is the most important feature of the Spiral Model. Potential technical, financial, schedule, and requirement-related risks are identified and evaluated. Prototypes or experiments may be developed to reduce major uncertainties and determine suitable solutions before proceeding with further development.
### 1.4.4 Engineering
In this phase, the actual software is designed, developed, and tested based on the objectives and decisions made in the previous phases. The functionality selected for the current cycle is implemented and integrated into the developing system.
### 1.4.5 Evaluation
The developed product or prototype is evaluated by the customer and other stakeholders. Their feedback is collected to determine whether the objectives of the current cycle have been achieved. Based on the feedback and remaining requirements, the next cycle of the spiral is planned.
### 1.4.6 Advantages
The Spiral Model provides strong emphasis on risk identification and management. It allows requirements to change during development and enables customers to provide feedback at different stages. Prototypes can be developed to clarify uncertain requirements, making the model suitable for large and complex projects with significant risks.
### 1.4.7 Disadvantages
The Spiral Model can be expensive and complex because each cycle requires detailed planning, risk analysis, development, and evaluation. It requires skilled personnel to identify and manage risks effectively. The number of iterations may also be difficult to determine in advance, which can make project scheduling and cost estimation challenging.
### 1.4.8 Applications
The Spiral Model is generally suitable for large, complex, and high-risk software projects where requirements may evolve during development. It is particularly useful when risk assessment and continuous customer feedback are important.
![[spiral-model.excalidraw]]

> [!NOTE] **Comparison of Waterfall, Prototype & Spiral Model in Software Engineering**
> | Feature | Waterfall Model | Prototype Model | Spiral Model |
|---|---|---|---|
| Approach | Linear and sequential | Prototype-based iterative | Risk-driven iterative |
| Requirement clarity | Requirements must be clear initially | Suitable when requirements are unclear | Requirements may evolve during iterations |
| Development | Each phase is completed before the next | Prototype is built, evaluated and refined | System develops through multiple spiral cycles |
| Customer involvement | Low, mainly at beginning and end | High, throughout prototyping | High, during each spiral cycle |
| Risk analysis | Minimal | Not its primary focus | Major focus in every cycle |
| Flexibility | Low | High | High |
| Cost | Low to moderate | Moderate | High |
| Complexity | Simple | Moderate | High |
| Suitable for | Small projects with fixed requirements | Projects with unclear requirements | Large, complex and high-risk projects |
| Major drawback | Difficult to accommodate changes | Prototype may create unrealistic expectations | Expensive and requires risk-analysis expertise |

> [!warning] In Software Engineering, prototypes are commonly classified into **4 types**:
> |Type|Description|
|---|---|
|Throwaway (Rapid) Prototype|A prototype is created to understand requirements, evaluated and then discarded. The actual system is developed separately.|
|Evolutionary Prototype|The prototype is continuously refined until it gradually becomes the final working system.|
|Incremental Prototype|Different parts of the system are prototyped separately and eventually integrated into one complete system.|
|Extreme Prototype|Mainly used in web development. It develops the UI first, then simulated services, and finally integrates real backend functionality.|

## 1.5 COCOMO Model
### 1.5.1 COCOMO Model
The Constructive Cost Model (COCOMO) is a software cost estimation model developed by Barry W. Boehm. It is used to estimate the effort, development time, and approximate cost required to develop a software project. The estimation is mainly based on the size of the software, usually measured in KLOC (Kilo Lines of Code).
### 1.5.2 Basic COCOMO Model
The Basic COCOMO model estimates the effort and development time using mathematical equations based on the size of the software.  
$$
E=a(KLOC)^b
$$
where **E** represents the effort in person-months, and **a** and **b** are constants determined by the type of software project.  
The development time can be estimated using:  
$$
D=c(E)^d
$$
where **D** represents the development time in months, and **c** and **d** are model-specific constants.
> [!warning] Example 1
> Consider the size of an organic type s/w product that has been estimated as 32000 lines of source code. The average salary of s/w developers is 15000 p.m. Determine the effort required to develop the s/w, the nomunal development time and the cost to develop the product.
> 
> *Answer:*
> Effort = $2.4 (KLOC)^{1.05}$ PM = $2.4 \times 32^{1.05}$ PM = $91.331$ PM
> T<sub>dev</sub> = $2.5(Effort)^{0.38}$ months = $2.5 \times 91.331$ months = $13.898$ months
> Average no. of developers = $91.33 \div 13.90 = 6.57$ 
> Cost requirede =  $91.33 \times 15,000 = 13.69,950/-$
### 1.5.3 Types of COCOMO Projects
COCOMO classifies software projects into three categories.  
**Organic Mode:** This mode is used for relatively small and simple software projects where the development team has considerable experience and the requirements are well understood.  
**Semi-Detached Mode:** This mode is used for projects of medium complexity. The team may have varying levels of experience, and the project may contain a mixture of familiar and unfamiliar requirements.  
**Embedded Mode:** This mode is used for complex software systems that operate under strict hardware, software, or operational constraints. Such projects generally involve significant technical complexity.

| Type          | a   | b    | c   | d    |
| ------------- | --- | ---- | --- | ---- |
| Organic       | 2.4 | 1.05 | 2.5 | 0.38 |
| Semi-Detached | 3.0 | 1.12 | 2.5 | 0.35 |
| Embedded      | 3.6 | 1.20 | 2.5 | 0.32 |
### 1.5.4 Advantages
COCOMO provides a systematic and quantitative approach to estimating software development effort and time. It helps project managers in planning resources, scheduling development activities, and estimating project costs. It can also be used to compare different project estimates.
### 1.5.5 Limitations
The accuracy of COCOMO depends heavily on the accuracy of the estimated software size and the suitability of the selected project mode. Traditional COCOMO also relies strongly on Lines of Code, which can be difficult to estimate accurately before development begins. Therefore, inaccurate initial estimates can lead to inaccurate effort and cost predictions.
## 1.6 Feasibility Analysis
### 1.6.1 Feasibility Analysis
Feasibility Analysis is the process of evaluating whether a proposed software project is practical, achievable, and worth developing. It is generally performed during the early stages of software development to determine whether the project can be completed successfully within the available technical, financial, operational, and time constraints. It helps organizations make informed decisions before investing significant resources in the project.
### 1.6.2 Technical Feasibility
Technical feasibility determines whether the required technology, hardware, software, infrastructure, and technical expertise are available to develop and operate the proposed system. It also considers whether the development team has the necessary skills and whether the proposed technology can satisfy the system requirements.
### 1.6.3 Economic Feasibility
Economic feasibility evaluates whether the project is financially viable. The expected development, implementation, operation, and maintenance costs are compared with the expected benefits of the system. A project is considered economically feasible when its expected benefits justify the required investment.
### 1.6.4 Operational Feasibility
Operational feasibility determines whether the proposed system can function effectively within the organization’s existing environment. It considers factors such as user acceptance, organizational processes, usability, and the ability of employees to use and support the new system.
### 1.6.5 Schedule Feasibility
Schedule feasibility evaluates whether the project can be completed within the required time period. The estimated development activities, available resources, dependencies, and deadlines are analyzed to determine whether the proposed schedule is realistic.
### 1.6.6 Legal Feasibility
Legal feasibility determines whether the proposed system complies with relevant laws, regulations, contracts, licenses, and organizational policies. Issues related to data protection, intellectual property, software licensing, and regulatory requirements may be considered.
### 1.6.7 Importance
Feasibility analysis helps identify major problems and risks before development begins. It reduces the possibility of investing resources in an impractical project and provides management with a basis for deciding whether the proposed software project should proceed.
## 1.7 Technical Feasibility
Technical Feasibility is the evaluation of whether a proposed software system can be *successfully developed and operated using the available technology and technical resources.* It determines whether the required hardware, software, infrastructure, tools, and technical expertise are available to meet the system requirements.  
It considers factors such as the **availability** of suitable technologies, the **technical skills** of the development team, **system performance requirements**, **integration with existing systems**, and **technical risks**. It also examines whether the proposed solution can be implemented within the project’s technical constraints.  
The main objective of technical feasibility is to determine whether the project is technically achievable and whether the organization has the necessary resources and expertise to develop and maintain the system.

## 1.8 Prototyping
Prototyping is an iterative process of quickly building a simplified version of a product or system to test ideas, gather feedback, and refine the final solution. Prototyping is done before the development of the product to get clear solutions to improve the product. It ensures that the product meets the needs of the user. Prototypes are important during the design process as they allow testing and revising a design before it becomes final.
### 1.8.1 Prototyping Advantages
1. **Testing:** It allows designers and developers to evaluate the feasibility and effectiveness of their ideas before investing significant resources into full-scale production.
2. **Iterating:** Prototypes enable rapid iteration and refinement based on feedback from users or stakeholders, leading to better final products.
3. **Communication:** They serve as a communication tool, helping teams convey their ideas and concepts more effectively to clients, stakeholders, or other team members.
4. **Risk Reduction:** By identifying potential issues early in the development process, prototyping helps reduce the risk of costly errors or failures later on.
## 1.9 Software Requirement Specification (SRS)
as the name suggests, is a complete specification and description of requirements of the software that need to be fulfilled for the successful development of the software system. These requirements can be functional as well as non-functional depending upon the type of requirement.
### 1.9.1 Features of a Good SRS Document
#### Functional Requirements
Functional requirements describe the expected behavior of the software system, specifying how inputs are processed to produce outputs. They include calculations, data processing, valid input ranges, data sources and expected results.
#### Interface Requirements
Interface requirements describe how the software communicates with users, hardware or other software systems. They specify the interfaces, languages, codes and messages used for communication. Examples include shared memory and data streams.
#### Performance Requirements
Performance requirements specify how efficiently the software should perform under given conditions, including execution time, memory usage and error rate. They are classified into two types: static and dynamic. Static requirements do not impose constraints on execution characteristics, whereas dynamic requirements specify constraints on the execution behavior of the system.
#### Design Constraints
Design constraints specify the limitations or restrictions that affect software design. These may include hardware and software limitations, standards, resource availability, operating environment, security and reliability requirements, and other client-specific policies.
#### Non-Functional Attributes
In this, non-functional attributes are explained that are required by software system for better performance. An example may include Security, Portability, Reliability, Reusability, Application compatibility, Data integrity, Scalability capacity, etc.

## 1.10 Function Point Analysis
**Function Point Analysis (FPA)** is a software size estimation methodology that measures the functionality provided by a software system from the user's perspective, independent of the programming language or implementation technology.

FPA measures software functionality based on five components:
- **External Inputs (EI):** Data entering the system.
- **External Outputs (EO):** Processed information generated by the system.
- **External Inquiries (EQ):** Requests for information without significant processing.
- **Internal Logical Files (ILF):** Data maintained within the system.
- **External Interface Files (EIF):** Data maintained by other systems but referenced by the software.
### **Methodology**
1. Identify and count the five functional components.
2. Classify each component as simple, average or complex.
3. Assign appropriate weights to calculate Unadjusted Function Points (UFP).
4. In the traditional adjusted FPA method, calculate the Value Adjustment Factor (VAF).
5. Calculate the final Function Points (FP).

$$FP=UFP\times VAF$$

### 1.10.1 Why FPA is better than LOC

|Function Point Analysis (FPA)|Lines of Code (LOC)|
|---|---|
|Language independent|Language dependent|
|Measures functionality|Measures code length|
|Estimation possible during requirement analysis|Accurate counting requires implementation|
|User-oriented|Developer-oriented|
|Unaffected by coding style|Affected by coding style|
|Better for cross-language productivity comparison|Difficult to compare across languages|

> [!example]- B4. Function Point Analysis Numerical
> **Step 1: Standard FPA Weight Table**
>
> | Component | Low | Average | High |
> |---|---:|---:|---:|
> | EI | 3 | 4 | 6 |
> | EO | 4 | 5 | 7 |
> | ILF | 7 | 10 | 15 |
> | EIF | 5 | 7 | 10 |
> | EQ | 3 | 4 | 6 |
>
> **Step 2: Calculate Unadjusted Function Points (UFP)**
>
> | Component | Count | Complexity | Weight | Total |
> |---|---:|---|---:|---:|
> | EI | 10 | Low | 3 | 30 |
> | EO | 12 | High | 7 | 84 |
> | ILF | 20 | Low | 7 | 140 |
> | EIF | 15 | High | 10 | 150 |
> | EQ | 12 | Average | 4 | 48 |
>
> $$UFP = \sum(Count \times Weight)$$
>
> $$UFP = 30+84+140+150+48$$
>
> $$\boxed{UFP=452}$$
>
> **Step 3: Calculate Adjusted Function Points (AFP)**
>
> Given, Value Adjustment Factor (VAF) = 1.10
>
> $$AFP=UFP\times VAF$$
>
> $$AFP=452\times1.10$$
>
> $$\boxed{AFP=497.2}$$
>
> **Final Answer:**
> - Unadjusted Function Points = **452**
> - Adjusted Function Points = **497.2**

> [!example]- Function Point Calculation
> **Step 1: Calculate UFP**
>
> Since all complexities are average, use the average weights.
>
> | Component | Count | Weight | Total |
> |---|---:|---:|---:|
> | EI | 30 | 4 | 120 |
> | EO | 62 | 5 | 310 |
> | EQ | 24 | 4 | 96 |
> | ILF | 8 | 10 | 80 |
> | EIF | 2 | 7 | 14 |
>
> $$UFP=120+310+96+80+14=620$$
>
> **Step 2: Calculate VAF**
>
> There are 14 general system characteristics.
> Assuming average adjustment, each has a rating of 3.
>
> $$\sum F_i=14\times3=42$$
>
> $$VAF=0.65+0.01\times\sum F_i$$
>
> $$VAF=0.65+0.42=1.07$$
>
> **Step 3: Calculate FP**
>
> $$FP=UFP\times VAF$$
>
> $$FP=620\times1.07$$
>
> $$\boxed{FP=663.4}$$
>
> **Final Answer:**
> - UFP = 620
> - VAF = 1.07
> - FP = 663.4

---
## Related files
- [[02 - System Design]]
- [[03 - Coding, Documentation and Testing]]
- [[04 - Software Project Management]]
- [[05 - UML and Software Modeling]]
- [[UML Diagram Examples]]

[[01 - System Analysis and Design#System Analysis & Design|Go to top]]