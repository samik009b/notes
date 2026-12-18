---

subject: Compiler Design
Studied: true
revised: 0
Weightage: VERY LOW
Comments: No direct questions or PYQs from old / new
Links:
---

> Check [[#Related files]]

# Code Generation
**A code generator is part of a compiler that translates the intermediate representation of the source program into the target program.** In other words, a code generator translates an abstract syntax tree into machine-dependent executable code. 
The process of generating machine-dependent output from an abstract syntax tree involves two steps: 
1. One for constructing the abstract syntax tree
2. Another for generating its corresponding machine code.
## 9.1 Issues in Code Generator Design
Code generation is the final phase of a compiler in which the intermediate representation (IR, *e.g. TAC*) of a source program is converted into equivalent target code, such as assembly language or machine code.

The following are the major issues involved in code generation:
#### Input to the Code Generator
- The code generator must receive a correct intermediate representation (IR).
- It should also have information about symbol tables, data types and memory locations.
- Incorrect input may result in incorrect target code.
#### Target Program
- The generated code must be compatible with the target machine.
- The code may be generated in assembly language, machine code or another programming language.
- It should execute correctly on the target architecture.
#### Memory Management
- The code generator must decide how much memory is required for variables and temporary values.
- It must manage memory locations efficiently.
- Proper handling of stack and heap memory is necessary.
#### Instruction Selection
- The code generator must select appropriate machine instructions for each operation.
- It should choose instructions that produce correct and efficient results.
- Poor instruction selection can increase execution time and code size.
#### Register Allocation
- The code generator must decide which variables and temporary values should be stored in CPU registers.
- Since the number of registers is limited, some values may need to be stored in memory.
- Efficient register allocation improves execution speed.
#### Order of Evaluation
- The code generator must determine the order in which expressions are evaluated.
- It should minimize unnecessary data movement and register usage.
- The order must preserve the original meaning of the program.
#### Choice of Evaluation Strategy
- The code generator must choose an appropriate method for evaluating expressions.
- It should consider the available registers and machine instructions.
- The objective is to generate efficient target code.
#### Code Efficiency
- The generated code should minimize execution time and memory usage.
- Unnecessary instructions and redundant operations should be avoided.
- The code should make effective use of available machine resources.
## 9.2 Simple Code Generator
Definition: A simple code generator is a component of a compiler that converts intermediate code (such as three-address code) into target machine or assembly code.
#### Working:
A simple code generator takes three-address instructions as input and generates equivalent machine instructions. It uses registers to store intermediate results and maintains information about which values are currently available in registers.
#### Main Functions:
1. **Register Allocation:** Assigns registers to variables and temporary values.
2. **Instruction Selection:** Selects suitable machine instructions for each operation.
3. **Register Management:** Keeps track of the values stored in different registers
4. **Code Generation:** Converts intermediate instructions into target instructions.
5. **Memory Management:** Stores values in memory when registers are unavailable.
#### Data Structures Used:
1. **Register Descriptor:** Keeps track of which variables are currently stored in each CPU register.
2. **Address Descriptor:** Keeps track of the memory locations or registers where the current value of a variable is available.
#### Example:
Consider the three-address statement:
```
a := b + c
```
Possible target instructions:
```
MOV b, R1
ADD c, R1
MOV R1, a
```
A simple code generator uses register and address descriptors to generate target instructions while minimizing unnecessary memory operations and register usage.
## 9.3 Register Allocation
 Register allocation is the process of deciding which variables and temporary values should be stored in CPU registers during program execution.
#### Key Points:
1. It assigns variables to available CPU registers.
2. It tries to minimize memory access by keeping frequently used values in registers.
3. If registers are insufficient, some values are stored in memory. This is called **spilling**.
4. It improves program execution speed and reduces memory operations.
## 9.4 Register Assignment
Register assignment is the process of selecting a specific CPU register for each variable or temporary value after register allocation.
#### Key Points:
1. It determines the exact register in which a variable will be stored.
2. It considers the availability of registers.
3. It ensures that conflicting variables are not assigned the same register at the same time.
4. It aims to reduce unnecessary data movement between registers and memory.

> [!note]  Difference between Register Allocation and Register Assignment
> | Register Allocation                              | Register Assignment                        |
> | ------------------------------------------------ | ------------------------------------------ |
> | Decides which values should reside in registers. | Decides the exact register for each value. |
> | Focuses on register utilization.                 | Focuses on selecting specific registers.   |
> | Determines register requirements.                | Maps values to physical registers.         |
>

## Related files
- [[02 - Lexical Analysis]] 
- [[03 - Syntax Analysis]]
- [[04 - Syntax Directed Translation]] 
- [[05 - Type Checking]] 
- [[06 - Runtime Environments]]
- [[07 - Intermediate Code Generation]]
- [[08 - Code Optimization]]

[[09 - Code Generation#Code Generation|Go to top]]
