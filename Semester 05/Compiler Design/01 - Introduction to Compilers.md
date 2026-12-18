---
subject: Compiler Design
Studied: false
revised: 0
Weightage: VERY LOW
Comments:
Links:
---

> Check [[#Related files]]

# Introduction to Compilers

> [!note] For better understanding of the subject refer to this diagram - [[compiler-design-flowchart.excalidraw| Excalidraw Compiler Design Flowchart]]
## 1. Compilers

A **compiler** is a system program that translates a source program written in one programming language into an equivalent target program, such as machine code, assembly code or bytecode. It also reports errors detected during translation.

```mermaid
flowchart LR
    A[Source Program] --> B[Compiler] --> C[Target Program]
    B --> D[Error Messages]
```

An ideal compiler produces compact and efficient target code while keeping compilation time reasonable.

### Compiler vs Interpreter

| Compiler | Interpreter |
| --- | --- |
| Translates a program before its compiled code is executed. | Executes a program through interpretation. |
| Can produce a separate target program. | Generally does not require a separate native executable. |
| Compiled native code generally executes faster. | Interpretation generally introduces execution overhead. |
| Reports errors encountered during compilation. | May encounter errors as execution progresses. |

## 2. Analysis of the Source Program

Compilation is divided into two major stages: **analysis** and **synthesis**.

```mermaid
flowchart TD
    A[Source Program] --> B[Analysis / Front End]
    B --> C[Intermediate Representation]
    C --> D[Synthesis / Back End]
    D --> E[Target Program]
    B <--> F[Symbol Table]
    D <--> F
```

### Analysis Phase (Front End)

The analysis phase breaks the source program into meaningful components, determines its grammatical structure, checks its validity and constructs an intermediate representation. It also collects information about identifiers in the symbol table.

The four stages described in the Organizer are:

- **Lexical analysis:** Groups characters into tokens.
- **Syntax analysis:** Determines grammatical structure using a grammar.
- **Semantic analysis:** Checks meaning, declarations and type compatibility.
- **Intermediate code generation:** Produces a machine-independent intermediate representation.

### Synthesis Phase (Back End)

The synthesis phase constructs the target program from the intermediate representation and symbol table information.

- **Machine-independent optimization:** Improves intermediate code.
- **Code generation:** Selects target instructions, registers and memory locations.
- **Machine-dependent optimization:** Optionally improves target code using hardware-specific features.

| Analysis | Synthesis |
| --- | --- |
| Breaks down source code. | Constructs target code. |
| Produces intermediate representation. | Produces target program. |
| Primarily source-language dependent. | Code generation is target-machine dependent. |

## 3. Phases of a Compiler

```mermaid
flowchart TD
    S[Source Program] --> A[Lexical Analyzer]
    A -->|Tokens| B[Syntax Analyzer]
    B -->|Syntax Tree| C[Semantic Analyzer]
    C -->|Annotated Tree| D[Intermediate Code Generator]
    D -->|Intermediate Code| E[Code Optimizer]
    E -->|Optimized IR| F[Code Generator]
    F --> T[Target Program]
    ST[Symbol Table] -.- A & B & C & D & E & F
    EH[Error Handler] -.- A & B & C & D & E & F
```

### 3.1 Lexical Analysis (Scanner)

Reads the source program as a stream of characters and groups them into meaningful units called **tokens**.

- Identifies keywords, identifiers, operators and constants.
- Associates identifiers with symbol table entries.
- Detects invalid lexical elements.

**Input:** Character stream.  
**Output:** Token stream.

Related: [[02 - Lexical Analysis]]

### 3.2 Syntax Analysis (Parser)

Checks whether the sequence of tokens follows the grammatical rules of the programming language, generally expressed using a context-free grammar.

- Constructs a parse tree or syntax tree.
- Determines the hierarchical structure of expressions.
- Detects syntax errors.

**Input:** Token stream.  
**Output:** Parse tree or syntax tree.

Related: [[03 - Syntax Analysis]]

### 3.3 Semantic Analysis

Checks whether a syntactically valid program satisfies the semantic rules of the language.

- Checks variable declarations and scope.
- Checks operand types and function arguments.
- Performs permitted implicit type conversions.
- Detects incompatible operands and access violations.

**Input:** Syntax tree.  
**Output:** Semantically checked or annotated syntax tree.

Related: [[05 - Type Checking]]

### 3.4 Intermediate Code Generation

Converts the checked source representation into an intermediate representation (IR), commonly **three-address code (TAC)**.

**Input:** Semantically checked tree.  
**Output:** Intermediate code.

Related: [[07 - Intermediate Code Generation]]

### 3.5 Code Optimization

Transforms code to improve execution speed or reduce resource consumption without changing its intended behavior.

- Machine-independent optimization works on IR.
- Machine-dependent optimization may operate on generated target code.
- Optimization is an optional phase.

**Input:** Intermediate code (or target code for target-specific optimization).  
**Output:** Improved code.

Related: [[08 - Code Optimization]]

### 3.6 Code Generation

Translates intermediate code into target-machine instructions.

- Selects appropriate machine instructions.
- Allocates registers and memory locations.
- Generates assembly or machine code.

**Input:** Intermediate code.  
**Output:** Target code.

### Symbol Table and Error Handler

These are supporting components used throughout compilation, rather than separate sequential phases.

- **Symbol table:** Stores information about identifiers, including names, types and other attributes needed during translation.
- **Error handler:** Detects and reports errors and, where possible, allows compilation to continue to identify further errors.

| Error | Example (illustrative) | Phase |
| --- | --- | --- |
| Lexical | Invalid character in source code | Lexical analysis |
| Syntactic | Missing closing parenthesis | Syntax analysis |
| Semantic | Assigning `2` to a Boolean variable in a language that disallows it | Semantic analysis |
| Logical | Using addition instead of subtraction in a valid expression | Generally not detected by compiler |

### Worked Example — All Phases of Compilation

> [!example]- PYQ: `position = initial + rate * 60` (WBUT 2009, 2011)
> Assume all three variables are floating-point variables, as in the Organizer example.
> **1. Lexical analysis**
> | Symbol table index | Identifier |
> | --- | --- |
> | 1 | position |
> | 2 | initial |
> | 3 | rate |
> Token stream:
> ```text
> <id,1> = <id,2> + <id,3> * <num,60>
> ```
> **2. Syntax analysis**
> ```mermaid
> flowchart TD
>     A["="] --> B[position]
>     A --> C["+"]
>     C --> D[initial]
>     C --> E["*"]
>     E --> F[rate]
>     E --> G[60]
> ```
> Multiplication has higher precedence than addition.
> **3. Semantic analysis**
> The integer constant `60` is converted to floating-point type.
> ```mermaid
> flowchart TD
>     A["="] --> B[position]
>     A --> C["+"]
>     C --> D[initial]
>     C --> E["*"]
>     E --> F[rate]
>     E --> G[inttofloat]
>     G --> H[60]
> ```
> **4. Intermediate code generation**
> ```text
> t1 = inttofloat(60)
> t2 = rate * t1
> t3 = initial + t2
> position = t3
> ```
> **5. Code optimization**
> ```text
> t1 = rate * 60.0
> position = initial + t1
> ```
> Constant conversion is performed at compile time and unnecessary temporaries are removed.
> **6. Code generation**
> ```asm
> LDF R2, rate
> MULF R2, R2, #60.0
> LDF R1, initial
> ADDF R1, R1, R2
> STF position, R1
> ```
> This is illustrative target assembly, not a specific real instruction set.

## 4. Cousins of the Compiler

The compiler works with other language-processing tools to transform a high-level source program into a program that can execute on a machine.

### Language Processing System

```mermaid
flowchart TD
    A[High-Level Source Program] --> B[Preprocessor]
    B -->|Modified Source| C[Compiler]
    C -->|Assembly Code| D[Assembler]
    D -->|Relocatable Object Code| E[Linker]
    F[Other Object Files and Libraries] --> E
    E -->|Executable Program| G[Loader]
    G --> H[Program in Main Memory]
```

| Component | Function |
| --- | --- |
| Preprocessor | Processes macros and includes header files, producing modified source code. |
| Compiler | Translates modified source code into target code. |
| Assembler | Converts assembly code into relocatable object code. |
| Linker | Combines object modules and libraries into an executable program. |
| Loader | Loads the executable program into main memory for execution. |

This diagram represents the traditional assembly-based compilation pipeline discussed in the Organizer.

## 5. Additional PYQ Topics

### Cross-Compiler

A **cross-compiler** runs on one machine or platform (host) but generates target code for a different machine or platform (target).

```mermaid
flowchart LR
    A[C Source Code] --> B[Cross-Compiler on x86 Windows]
    B --> C[ARM Linux Target Code]
```

**Applications:** Embedded systems, resource-constrained devices, building software for multiple platforms and generating native code for emulators.

### Passes of a Compiler

A **pass** is a traversal of the source program or an intermediate representation during compilation. A pass may implement several compiler phases.

| One-pass compiler | Multi-pass compiler |
| --- | --- |
| Processes the compilation unit in one pass. | Processes representations in multiple passes. |
| Usually has lower compilation overhead. | May require more compilation time. |
| Limited opportunities for global optimization. | Can perform more extensive optimization. |
| Difficult to support some language features. | Can accommodate more complex dependencies. |

A two-pass compiler is a multi-pass compiler with exactly two passes. The Organizer notes that multiple passes can also be useful on memory-constrained machines.

### Chomsky Classification of Grammar

Grammars are classified into four types according to restrictions on their productions.

| Type | Grammar | Production form (simplified) |
| --- | --- | --- |
| 0 | Unrestricted | $\alpha \to \beta$, with a nonterminal in $\alpha$ |
| 1 | Context-sensitive | $\alpha A\beta \to \alpha\gamma\beta$, where $\gamma \ne \epsilon$ |
| 2 | Context-free | $A \to \gamma$ |
| 3 | Regular | $A \to aB$ or $A \to a$ (right-linear form) |

Here, $A,B$ are nonterminals and $a$ is a terminal. The usual restricted start-symbol epsilon exception may apply to Types 1 and 3. Type 3 may also be expressed using consistently left-linear productions.

```mermaid
flowchart TD
    A[Type 0: Unrestricted] --> B[Type 1: Context-Sensitive]
    B --> C[Type 2: Context-Free]
    C --> D[Type 3: Regular]
```

The arrows indicate progressively more restrictive grammar classes.

A **language** over an alphabet $\Sigma$ is a set of strings drawn from $\Sigma^*$, the set of all finite strings over that alphabet, including the empty string.

> [!note] Extra short-answer facts
> - Control stack keeps track of currently active activations.
> - Garbage is allocated storage that is no longer reachable.
> - Code optimization is optional.
> - Logical errors are generally not detected by a compiler.

## 6. PYQ Revision Checklist

| Topic | Years appearing in the Organizer |
| --- | --- |
| Compiler phases, diagram and errors | 2007, 2009, 2010, 2013, 2014, 2018, 2019, 2022 |
| Analysis phase with assignment example | 2011 |
| Outputs of compilation phases for expressions or loops | 2009, 2010, 2012, 2015, 2019 |
| Compiler vs interpreter | 2009, 2012, 2022 |
| Cross-compiler | 2008, 2010, 2012, 2013, 2016 |
| One-pass vs multi-pass compiler | 2012 |
| Chomsky classification | 2012 |
| Language processing system | 2023 |

> [!important] Exam priority
> First master the six phases with their inputs, outputs and a complete worked example. Then study the language processing system, analysis vs synthesis, compiler vs interpreter, cross-compilers and compiler passes. Chomsky classification is an additional PYQ topic outside the explicitly listed Unit 1 syllabus.

## References

- Compiler Design Syllabus.md — Unit 1.
- CMD Organizer — CMD-2 to CMD-14; chapter contents on page 1. Page 15 begins Lexical Analysis.
- The phase diagram on CMD-4 repeats the label Syntax Analyzer; the semantic-analysis label used here follows the worked diagram on CMD-5 and explanation on CMD-6–7. The worked example uses consistent identifier notation and illustrative assembly. Error examples and formal grammar notation are explanatory additions; the compiler/interpreter comparison is qualified to avoid treating implementation-dependent differences as universal.

---
## Related Files
- [[02 - Lexical Analysis]]
- [[03 - Syntax Analysis]]
- [[04 - Syntax Directed Translation]]

[[#Introduction to Compilers| Go to top]]