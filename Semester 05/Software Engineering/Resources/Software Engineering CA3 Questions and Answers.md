# Very Short Answer Questions
## SDLC Models
1. If the code for the prototype model is used in the actual project, it is called **Evolutionary Prototyping**.
2. Which SDLC model results in successive versions of the system? **Incremental Model**
3. RAD stands for **Rapid Application Development**.
4. What is the primary output of the information gathering phase in software engineering? **Software Requirements Specification (SRS)**
5. The most important feature of the Spiral Model is **Risk Analysis**.
6. What type of feasibility study is required for user-friendliness of a system? **Operational Feasibility**
## DFD, COCOMO, OOP & Project Management
1. Level 0 DFD is also called **Context Diagram**.
2. COCOMO stands for **Constructive Cost Model**.
3. **Coupling** between two modules is a measure of the degree of interaction.
4. In a DFD, if two bubbles are directly connected by a data flow, then they are **Adjacent**.
5. What does a directed arc or line in a DFD signify? **Data Flow**
6. Which feature in OOP helps in code reusability? **Inheritance**
7. If two modules communicate with each other using two integer values and a floating-point value, what can be said about the type of coupling between the two modules? **Data Coupling**
8. PERT stands for **Program Evaluation and Review Technique**.
9. What is a decision table? **A tabular representation of conditions and their corresponding actions used to represent decision logic.**
10. What type of coupling is it if two modules share some global data item? **Common Coupling**
11. The **Egoless** team structure, as the name implies, does not enforce any formal team hierarchy.
## Software Testing
1. What is a minimal test suite? **A test suite containing the minimum number of test cases required to achieve a specified testing objective or coverage.**
2. Alpha and Beta testing are forms of **Acceptance Testing**.
3. Behavioral testing is also known as **Black-Box Testing**.
4. Unit testing is done by **Developer**.
5. V(G) = E − N + 2 is a formula to calculate **Cyclomatic Complexity**.
6. Boundary Value Analysis is a technique of **Black-Box Testing**.
7. CFG stands for **Control Flow Graph**.
## Software Project Management & Reliability
1. Each time a defect gets detected and fixed, the reliability of a software product **increases** (assuming the fix does not introduce new defects).
2. What is not an effective software project management focus? **Focusing solely on coding rather than planning, monitoring and managing the project.**
## UML
1. Class, interface, feature, constraint, etc. are the parts of which UML diagram? **Class Diagram**
2. UML structure diagrams show the **static** structure of the system.
3. Which diagram is time-oriented? **Sequence Diagram**
4. How are constraints represented in UML? **Using curly braces `{}` enclosing the constraint expression.**
# Long Answer Questions
## SDLC Models
#### 1. What is Prototyping? When is it useful in system development? 
[[01 - System Analysis and Design#1.8 Prototyping]]
#### 2. Write the objectives and goals of software engineering. 
- ***Maintainability:*** Software should be easy to update and improve when requirements change.
- ***Efficiency:*** Uses memory, CPU, and other resources without unnecessary waste.
- ***Reliability:*** Works consistently without failures over time.
- ***Correctness:*** Perform exactly as defined in the requirements.
- ***Reusability:*** Components can be used again in other projects.
- ***Testability:*** Easy to test and verify functionality.
- ***Portability:*** Runs smoothly across different systems or environments.
- ***Adaptability:*** Adjusts easily to new requirements or changes.
- ***Interoperability:*** Works well with other systems or software.
#### 3. How is a software product different from a hardware product? 
| Software Product | Hardware Product |
|---|---|
| Software is a collection of programs, instructions and related data. | Hardware is a collection of physical components of a computer or device. |
| It is intangible and cannot be physically touched. | It is tangible and can be physically touched. |
| It is developed through coding, designing and testing. | It is manufactured through physical assembly and fabrication. |
| It does not wear out physically, but may deteriorate due to changes, bugs or obsolescence. | It can wear out due to physical damage, aging and environmental factors. |
| Maintenance mainly involves modification, debugging and updating. | Maintenance mainly involves repair, replacement and servicing. |
| Replication cost is generally very low. | Replication cost generally involves material and manufacturing expenses. |
| Software failures are generally caused by design faults, bugs or logical errors. | Hardware failures are generally caused by physical defects, wear and tear or environmental factors. |
| Examples: Operating systems, applications, games. | Examples: CPU, RAM, motherboard, keyboard. |
#### 4. Explain in detail about the Spiral Model with a neat sketch. 
[[01 - System Analysis and Design#1.4 Spiral Model]]
#### 5. Write the advantages and disadvantages of the Spiral Model. 
[[01 - System Analysis and Design#1.4 Spiral Model]]
#### 6. Discuss the advantages of the Prototype Model over the Waterfall Model. 
[[01 - System Analysis and Design#1.4.8 Applications|comparison]]
#### 7. What is feasibility study? Briefly explain the different types of feasibility study. 
[[01 - System Analysis and Design#1.6 Feasibility Analysis]]
#### 8. What is SRS? Who are the users of SRS? Write the features of a good SRS document. 
[[01 - System Analysis and Design#1.9 Software Requirement Specification (SRS)]]
## DFD, COCOMO, OOP & Project Management
#### 9. Differentiate between object-oriented and function-oriented design approaches. 
[[02 - System Design#2.7 Functional & Object Oriented Design Approach]]
#### 18. What is Object-Oriented Analysis and Design (OOAD)? Give an example. 
[[02 - System Design#2.7 Functional & Object Oriented Design Approach]]
#### 11. What is a Data Flow Diagram (DFD)? Why is it required? 
[[02 - System Design#2.2 Data Flow Diagram]]
#### 12. Discuss why "low coupling and high cohesion" are features of good design. 
[[02 - System Design#2.8.5 Advantages of Low Coupling and High Cohesion]]
#### 13. What is a data dictionary? What is the significance of its use in software design? Give an example. 
[[02 - System Design#2.2.4 Data Dictionary]]
#### 14. What is coupling and cohesion? Briefly explain the different types of cohesion. 
[[02 - System Design#2.8 Coupling & Cohesion]]
## Software Testing
#### 15. Write short notes on verification and validation. 
[[03 - Coding, Documentation and Testing#3.9 Validation & Verification (V&V / V model in SDLC)]]
#### 16. Explain Black-Box Testing and White-Box Testing. 
[[03 - Coding, Documentation and Testing#Types of Software Testing]]
#### 17. What is the difference between Integration Testing and System Testing? What is Functional Testing? What is the difference between a bug and an error?
[[03 - Coding, Documentation and Testing#Levels of Software Testing]]

## Software Project Management & Reliability
#### 18. What are the functions of software project management? 
[[04 - Software Project Management#4.1 Functions of Software Project Management]]
#### 19. Briefly discuss the 4 P's of software project management. 
[[04 - Software Project Management#4.1.2 4 P's of Software Project Management]]
## UML
#### 20. What is a UML Activity Diagram? How is the activity partition shown in an Activity Diagram? 
[[05 - UML and Software Modeling#UML & Software Modeling]]
[[UML Diagram Examples#Activity Diagram]]
#### 21. What is binary and n-ary association in a Class Diagram? 
[[05 - UML and Software Modeling#5.4.6 Association Between Different Classes]]
#### 21. Briefly explain weak aggregation and strong aggregation in a Class Diagram. 
[[UML Diagram Examples#Class Diagram]]
#### 22. Briefly discuss the different types of messages in a UML Sequence Diagram with proper examples. 
[[05 - UML and Software Modeling#5.7 Sequence Diagram]]

## Related files
- [[Software Engineering Cheat Sheet]]
- [[Software Engineering Question Bank]]
- [[01 - System Analysis and Design]]
- [[02 - System Design]]
- [[03 - Coding, Documentation and Testing]]
- [[04 - Software Project Management]]
- [[05 - UML and Software Modeling]]
- [[Software Engineering Syllabus]]
- [[UML Diagram Examples]]
