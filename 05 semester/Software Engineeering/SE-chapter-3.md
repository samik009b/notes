---
subject: Software Engineeering
Studied: false
revised: 0
Weightage:
Comments:
Links:
---

# Coding, Documentation & Testing
## 3.1  Structured Programming
### 3.1.1 Coding Standards and Guidelines
Good software development organisations usually develop their own coding standards and guidelines depending on what suits their organisation best. To give an idea about the types of coding standards that are being used, we shall only list some general coding standards and guidelines that are commonly adopted by many software development organisations.
**Rules for limiting the use of globals:** These rules list what types of data can be declared global and what cannot, with a view to limit the data that needs to be defined with global scope.
**Standard headers for different modules:** The header of different modules should have standard format and information for ease of understanding and maintenance. The following is an example of header format that is being used in some companies:
- *Name of the module.*
- *Date on which the module was created.*
- *Author’s name.*
- *Modification history.*
- *Synopsis of the module.*
- *Different functions supported in the module, along with I/O parameters.*
- *Global variables accessed/modified by the module.*
**Naming conventions:** A popular naming convention is that variables are named using mixed case lettering. Global variable names would always start with a capital letter (e.g., GlobalData) and local variable names start with small letters (e.g., localData). Constant names should be formed using capital letters only (e.g., CONSTDATA).
**Conventions on error return values and exception handling mechanisms:** The way error conditions are reported by different functions in a program should be standard within an organisation. For example, all functions while encountering an error condition should either return a 0 or 1 consistently, independent of which programmer has written the code. This facilitates reuse and debugging.
**Code should be well-documented:** As a rule of thumb, there should be at least one comment line on the average for every three source lines of code.

---
## 3.3 Information Hiding

---
## 3.4 Software Reuse

---
## 3.5 System Documentation
Software documentation is written content that accompanies a software product to help developers, testers, users, and maintainers understand how the system works. It can include anything from API references and architecture notes to installation guides and user manuals.
Documentation is a critical part of the software development process because it supports
- *Development, Testing, Maintenance, Debugging, Onboarding, Long-Term Knowledge Transfer.*
### 3.5.1 Types of Software Documentation
- **Requirement Documentation** : Describes what the software should do, expected behaviors, functional and non-functional requirements, and the environment in which it should operate. These documents guide developers and testers during development.
- **Architectural Documentation** : Focuses on the system’s structure, components, data flow, interfaces, and interactions. It contains minimal code but provides a high-level view of how the system is designed.
- **Technical Documentation** : Prepared for developers and engineers. Includes API docs, algorithms, internal logic, database structures, configuration details, and code-level explanations.
- **End-user Documentation** : Targets end-users. Includes installation guides, FAQs, troubleshooting instructions, and user manuals.
> [!abstract] **Internal & External Documentation**
> *Internal documentation* is the code comprehension features provided in the source code itself. **Examples -** comments in code, meaningful variable names, code structuring etc.
> *External documentation* is provided through various types of supporting documents such as **user manual, SRS, DFD, design documentation** etc. 
### 3.5.2 Principles of Software Documentation
1. **Write from reader's POV** - Understand who will read documentation. Developers, testers, stakeholders or users. Use clear language, domain specific terms wherever necessary. Avoid jargons.
2. **Avoid unnecessary repetations** - Duplicate information leads to inconsistency instead use hyperlinks or references. Ensure content remain maintainable.
3. **Avoid ambiguity** - All descriptions must be clear, precise and constant. Define niche technical terms properly to avoid misunderstandings.
4. **Follow certain standard organization** - Stick to recognized format or style guide. This makes documents proifessional and organized.
5. **Review documentation** - DOcumentation can become large and complex. Avoid cluttering documentation with outdated information. Updates must reflect bug fixes, new features and modifications.
### Advantages of Software Documentation
1. Keep track of all aspects of an application and also improves the quality of software product.
2. Main focus is based on development, maintainance and knowledge transfer to other developers.
3. Helps teams during development.
4. Makes easier to understand code.
5. Helps establishing coordinated workflow.
---
## 3.6 Software Testing
**Software testing** is performed at different levels to verify the quality, functionality, and reliability of a software application. Each testing level focuses on a specific stage of the software, from individual components to the complete system, helping identify defects before the software is released.
A **test scenario** is an abstract test case in the sense that it only identifies the aspects of the program that are to be tested without identifying the input, state, or output. 
A **test case** can be said to be an implementation of a test scenario. In the test case, the input, output, and the state at which the input would be applied is designed such that the scenario can be executed.
A **test script** is an encoding of a test case as a short program. Test scripts are developed for automated execution of the test cases.
### 3.6.1 Needs of Software Testing
- Identifies functional and technical issues before release.
- Confirms that implemented features satisfy specified requirements.
- Improves application reliability, usability, and stability.
- Reduces the risk of failures in production.
- Helps identify security vulnerabilities that could expose data or functionality.
- Evaluates application behavior under expected workloads and usage conditions.
### Levels of Software Testing
#### Unit Testing
Unit testing is the first level of software testing in which individual units or components of an application are tested independently. It is usually performed by developers to verify that each unit works correctly before integration.
- Tests *individual functions, methods, or classes* in isolation.
- Detects defects early, reducing debugging time and development cost.
- Ensures *each component behaves as expected*.
#### Integration Testing
Integration testing verifies the interaction and data flow between two or more integrated modules. It ensures that combined components communicate correctly and work together without interface issues.
- Tests *communication* between integrated modules.
- Identifies interface and data exchange defects.
- Ensures *seamless interaction* among software components.
#### System Testing
System testing  evaluates the complete and integrated software application to verify that it meets all specified functional and non-functional requirements. It is performed in an environment similar to production.
- Tests the *complete application* from end to end.
- Verifies functional and non-functional requirements.
- Ensures the software behaves correctly in *real-world scenarios*.
#### Acceptance Testing
Acceptance Testing is the final level of software testing, where customers or end users verify that the software meets business requirements and is ready for release. Successful completion indicates that the application is acceptable for production.
- Validates software against *business and user requirements*.
- *Confirms the application meets customer expectations*.
- Provides final approval before deployment.
---
## Types of Software Testing
### On The Basis of Execution
#### Manual Testing
Manual Testing is a software testing technique in which a tester executes test cases manually without using automation tools or scripts to identify defects and verify software functionality.
#### Automated Testing
Automated Testing is a software testing technique in which test cases are executed automatically using tools, scripts, or software to verify functionality and identify defects with minimal human intervention.
### On Ther Basis of Technique
#### Black Box Testing
Black box testing is a software testing technique that evaluates an application's functionality without examining its internal code or implementation. Testers provide inputs and verify whether the resulting outputs and behavior match the expected results.
#### White Box Testing
White box testing is a software testing technique that examines the internal code, structure, and execution flow of an application. It verifies statements, conditions, loops, and execution paths to determine whether the implementation behaves as expected.

> [!note] Clean Room Testing
> Pioneered by **IBM**
> 
> This type of testing relies heavily on walkthroughs, inspection and formal verification. The programmers are *not allowed to test any of their code by executing the code other than doing some syntax testing using a compiler*.
> 
> This process of testing increased more reliable code and documentation than other execution-based techniques. But the main problem with this approach is that testing effort is *increased as walkthroughs, inspections and verification are time consuming* for detecting all simple errors.
### Difference b/w Black Box and White Box Testing

| Aspect             | Black Box                                                                                               | White Box                                                                                |
| ------------------ | ------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------- |
| Definition         | Evaluates software behavior without examining the internal implementation.                              | Examines the internal code, structure, and execution flow.                               |
| Focus              | Inputs, outputs, and externally observable behavior.                                                    | Statements, conditions, loops, paths, and code logic.                                    |
| KNowledge required | Does not require knowledge of the internal code.                                                        | Requires knowledge of the source code and programming.                                   |
| Performed by       | Testers, QA engineers, and testing professionals.                                                       | Developers, software engineers, and testers with programming knowledge.                  |
| Purpose            | Verify that the software meets functional and business requirements.                                    | Verify the correctness of the internal implementation and code logic.                    |
| Advantages         | Validates functionality from the user's perspective and can be performed without access to source code. | Helps identify logic errors, unreachable code, and inadequate code coverage.             |
| Limitations        | Does not directly verify internal code paths or implementation details.                                 | Requires programming knowledge and may not detect missing requirements or functionality. |
### Comparison of Integration Testing Approaches

| Basis                 | Big Bang                         | Top-Down                                        | Bottom-Up                                         | Mixed (Sandwich)                                        |
| --------------------- | -------------------------------- | ----------------------------------------------- | ------------------------------------------------- | ------------------------------------------------------- |
| **Approach**          | All modules integrated at once.  | Starts with top-level modules.                  | Starts with bottom-level modules.                 | Combines top-down and bottom-up.                        |
| **Testing direction** | All at once.                     | Top → Bottom.                                   | Bottom → Top.                                     | Both directions.                                        |
| **Temporary modules** | Not required.                    | Stubs.                                          | Drivers.                                          | Both Stubs and Drivers.                                 |
| **Testing starts**    | After all modules are developed. | With the main module.                           | With the lowest-level modules.                    | With top-level and bottom-level modules simultaneously. |
| **Error detection**   | Difficult to locate errors.      | Easier to identify errors in control flow.      | Easier to identify errors in lower-level modules. | Allows testing of both high- and low-level modules.     |
| **Complexity**        | Simple for small systems.        | Requires careful planning.                      | Requires careful planning.                        | More complex to implement.                              |
| **Best suited for**   | Small projects.                  | Systems with important top-level control logic. | Systems with important low-level components.      | Large and complex systems.                              |

- **Stub:** Stubs are developed by software developers to use them in place of modules, if the respective *modules aren't developed, missing in developing stage, or are unavailable currently* while Top-down testing of modules. A Stub simulates module which has all the capabilities of the unavailable module.
- **Driver:** Drivers serve the same purpose as stubs, but drivers are used in Bottom-up integration testing and are also more complex than stubs. Drivers are also used *when some modules are missing and unavailable at time of testing of a specific module because of some unavoidable reasons,* to act in absence of required module.

---
## 3.7 Test Case Specification

---
##  3.8 Reliability Assessment
### Software Reliability
Reliability is the probability of failure-free software operation for a specified period of time in a specified environment. It informally denotes a product's trustworthiness or dependability. Software reliability is an important attribute of software quality, together with - *functionality, usability, performance, servicability, capability, maintability, documentation*.

---
##  3.9 Validation & Verification (V&V / V model in SDLC)
### 3.9.1 Verification
Verification is the process of evaluating work products to ensure they meet specified requirements. It checks whether the software is being developed correctly according to design and standards.
- Focuses on process and documentation
- Done without executing the code (static testing)
- Includes reviews, inspections, and walkthroughs

This is where the process begins. The first step is to gather and understand the customer’s needs for the software. The goal is to define the scope of the project clearly to make sure everyone is on the same page.
- Static analysis is performed without executing the code.
- Verifies whether the product meets the specified requirements.
*There are several phases in Verification stage:*
1. Business Requirement Analysis, 2. System Design, 3. Architectural Design, 4. Coding.

> **Example:** Reviewing requirement and design documents of a banking app to ensure all features are correctly planned before development.
### 3.9.2 Validation
Validation is the process of evaluating the final product to ensure it meets user needs and expectations. It checks whether the right product has been built.
- Focuses on final product behavior
- Done by executing the code (dynamic testing)
- Includes system testing, user acceptance testing
*The processes involving validation are:*
1. Unit Testing, Integration Testing, User Acceptance Testing, System testing.

> **Example:** Testing a banking app to verify if users can successfully log in, transfer money, and view transactions.
### 3.9.3 Difference b/w Verification & Validation

| Feature      | Verification                                                                            | Validation                                                                       |
| ------------ | --------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------- |
| Definition   | Evaluates work products to determine whether specified requirements have been fulfilled | Evaluates software to determine whether it satisfies user needs and intended use |
| Focus        | Requirements, design, code, documentation, and other work products                      | Software behavior, user needs, and intended use                                  |
| Execution    | May or may not require execution of software, depending on the verification activity    | Typically involves executing the software                                        |
| Objective    | Identify inconsistencies and defects by checking conformance to specified requirements  | Confirm that the software behaves as expected in its intended environment        |
| Participants | Developers, reviewers, QA engineers, and other technical stakeholders                   | Testers, QA teams, users, and relevant stakeholders                              |
| Timing       | Performed throughout the development lifecycle                                          | Performed whenever relevant executable components or systems are available       |

---
## 3.10 Software Metrics
### 3.10.1 Halstead's Software Metrics
Halstead's Software metrics are a set of measures to evaluate the **complexity of a software program**. These metrics are based on the number of *distinct operators and operands in the program* and are used to **estimate the effort required to develop and maintain the program.**
#### Token Count
In Halstead’s Software metrics, a computer program is defined as a collection of tokens that can be described as operators or operands. These tokens are used to analyze the complexity and volume of a program. **Operators** are symbols that represent actions, while **operands** are the entities on which the operators act. These symbols are referred to as tokens. By counting and analyzing these tokens, Halstead's metrics provide insights into the complexity, effort, and quality of software code.
- $n1$ = No. of distinct operators.
- $n2$ = No. of distinct operands.
- $N1$ = Total no. of occurances of operators.
- $N2$ = Total no. of occurances of operands.

**program Vocabulary (n)** = total no. of distinct operators.
$$n = n_1 + n_2$$
**Program Length (N)** = total no. of operators & operands occurances in program.
$$
N = n_1 log_2 n_1 + n_2 log_2 n_2
$$
**Program Volume (V)** = product of length and logarithm of vocabulary size.
$$V = N * log_2n$$
**Program Level (L)** = Ratio of no. of operator occurances and operand occurances
$$L = n_1/n_2$$
---
## 3.11 Monitoring & Control
### Function point
A function point is a unit of measurement to express the amount of business functionality, an information system provides to a user. FPs measure software size. They are widely accepted as an industry standard for functinal sizing.
#### Function Point Analysis (FPA)
Standardized method used to estimate the size, complexity & functionality of software projects.
#### Unadjusted Function Points (UFP)
Calculate UFP by multiplying the number of each type of component by its corresponding weight & summing them up.
#### Value Adjustment Factor (VAF)
A factor that adjusts the UFP based on general system characteristics (GSCs), which include considerations like performance, usability & complexity.
$$FP = UFP \times (0.65 + 0.01 \times \text{Sum of GSCs})$$
#### Types of FP Attributes
1. No. of external inputs *(Input screen & tables, EI)*.
2. No. of external outputs *(Output screens and reports, EO)*.
3. No. of external inquiries *(prompts and interrupts, EQ)*.
4. No. of internal files *(Databases & directories, ILF)*.
5. No. of external interfaces *(Shared databases and shared routines, ELF)*.
#### Computation of FP value for a project

---

## Related files
- [[SE-CA3-QNA]]
- [[SE-Cheatsheet]]
- [[SE-QB]]
- [[SE-chapter-1]]
- [[SE-chapter-2]]
- [[SE-chapter-4]]
- [[SE-chapter-5]]
- [[SE-syllabus]]
- [[UML-Diagrams-Examples]]
