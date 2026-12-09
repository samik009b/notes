---
subject: Compiler Design
Weightage:
Comments:
Links:
---

# Intermediate Code Generation
## 7.1 Intermediate Languages
In the analysis-synthesis model of a compiler, the front end of a compiler translates a source program into an independent intermediate code, then the back end of the compiler uses this intermediate code to generate the target code (which can be understood by the machine). The benefits of using machine-independent intermediate code are:
- Because of the machine-independent intermediate code, portability will be enhanced. For example, suppose, if a compiler translates the source language to its target machine language without having the option for generating intermediate code, then for each new machine, a full native compiler is required. Because, obviously, there were some modifications in the compiler itself according to the machine specifications.
- Retargeting is facilitated.
- It is easier to apply source code modification to improve the performance of source code by optimizing the intermediate code
### 7.1.1 Process
Intermediate Code Generation is a stage in the process of compiling a program, where the compiler translates the source code into an intermediate representation. This representation is not machine code but is simpler than the original high-level code. Here’s how it works:
- **Translation:** The compiler takes the high-level code (like C or [Java](https://www.geeksforgeeks.org/java/java/)) and converts it into an intermediate form, which can be easier to analyze and manipulate.
- **Portability**: This intermediate code can often run on different types of machines without needing major changes, making it more versatile.
- **ptimization:** Before turning it into machine code, the compiler can optimize this intermediate code to make e final program run faster or use less memory.
## 7.2 Graphical Representation
## 7.3 Three-Address Code (TAC)
An intermediate representation used in compiler design to simplify complex expressions by breaking them into a sequence of simple instructions. Each instruction contains at most three addresses: two operands and one result.
- The result of each operation is typically stored in a temporary variable.
- TAC makes the order of operations explicit, which helps in code optimization and simplifies the generation of machine code.
### 7.3.1 Applications of TAC
- **Code Optimization:** Three-address code is commonly used during the optimization phase of compilation. It allows the compiler to analyze the program structure and apply optimization techniques to improve performance
- **Code generation:** TAC serves as an intermediate representation during the code generation phase, allowing the compiler to produce efficient machine code for the target platform.
- **Debugging:** Because TAC is simpler and closer to the original source code than machine code, it can help developers trace program execution and identify errors.
- **Language translation:** TAC can be used as a common intermediate representation for translating programs from one programming language to another.
## 7.4 Quadruples
- A quadruple is an intermediate code representation consisting of four fields:  op, arg1, arg2, result.
- op represents the operator.
- arg1 and arg2 represent the operands.
- result stores the outcome of the operation.
- This representation makes it easy to rearrange code, which helps during global optimization.
- Temporary variable values can be quickly accessed using the symbol table, improving manageability.
- However, it often introduces a large number of temporary variables.
- Creating many temporaries can increase both time and space complexity of the compiler.
## 7.5 Triples
- This representation does not use extra temporary variables to store intermediate results.
- Instead of temporaries, it uses pointers to refer to the result of another triple whenever needed.
- It consists of three fields:  op, arg1, arg2.
- Temporaries are implicit, which makes code rearrangement difficult.
- Code optimization becomes harder because moving one triple requires updating all other triples that refer to it.
- Using pointers allows direct access to symbol table entries, which helps in locating operands efficiently.
## 7.6 Indirect Triples
- This representation uses a pointer to a separate list that stores all references to computations.
- The actual triples remain unchanged, while the pointer list is updated when code is rearranged.
- It provides similar utility to quadruple representation but requires less storage space.
- Temporary values are implicit, like in triple representation.
- Code rearrangement becomes easier because only the pointer list needs to be modified, not the triples themselves.

> [!Example]- **PYQ B21** Express the expression y=(a+b) \* c in **1. postfix notation, 2. Abstract syntax tree, 3. Three address code (quadruples, triples, indirect triples)**.
> #### **1. Postfix Notation**`y a b + c * =`
> 
> #### **2. Abstract Syntax Tree (AST)**
> ```mermaid
> graph LR
>     E["="] --> Y["y"]
>     E --> M["*"]
>     M --> P["+"]
>     M --> C["c"]
>     P --> A["a"]
>     P --> B["b"]
> ```
> #### **3. Three-Address Code (TAC)**
> ```
> t1 := a + b
> t2 := t1 * c
> y  := t2
> ```
> Here, `t1` and `t2` are temporary variables.
> 
> #### **4. Quadruples**
> A quadruple consists of four fields:
> `(Operator, Argument 1, Argument 2, Result)`
> 
> |Index|Operator|Arg1|Arg2|Result|
> |---|---|---|---|---|
> |0|+|a|b|t1|
> |1|*|t1|c|t2|
> |2|:=|t2|—|y|
> #### **5. Triples**
> A triple consists of three fields:
> `(Operator, Argument 1, Argument 2)`
> Instead of temporary variables, statement indices are used to reference intermediate results.
> 
> |Index|Operator|Arg1|Arg2|
> |---|---|---|---|
> |0|+|a|b|
> |1|*|(0)|c|
> |2|:=|(1)|y|
> 
> Here, `(0)` refers to the result of statement 0, and `(1)` refers to the result of statement 1.
> #### **6. Indirect Triples**
> Indirect triples use a separate pointer table to specify the execution order of triples.
> **Triple Table:**
> 
> |Index|Operator|Arg1|Arg2|
> |---|---|---|---|
> |0|+|a|b|
> |1|*|(0)|c|
> |2|:=|(1)|y|
> **Pointer Table:**
> 
> | Pointer | Reference |
> | ------- | --------- |
> | 0       | (0)       |
> | 1       | (1)       |
> | 2       | (2)       |
>

## Related files
- [[02 Lexical Analysis]]
- [[03 Syntax Analysis]]
- [[04 Syntax Directed Translation]]
- [[05 Type Checking]]
- [[06 runtime Environments]]
- [[08 Code Optimization]]
- [[09 Code Generation]]
- [[CD syllabus]]
- [[CD-CA3-QNA]]
- [[CD-QB]]
- [[Practice Set]]
