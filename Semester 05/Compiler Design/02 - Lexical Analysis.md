---
subject: Compiler Design
Studied: false
revised: 0
Weightage: MEDIUM
Comments: Good chapter, focus on the definitions and NFA, DFA
link:
  - "[NFA to DFA](https://youtu.be/LEigAZN6RdY)"
  - "[Regex to DFA](https://youtu.be/p5MbSZ4nBho)"
---

> Check [[#Related files]]

# Lexical Analysis

Lexical analysis, also known as scanning, is the first phase of a compiler. In this phase, the compiler reads the source code character by character from left to right and groups them into meaningful units called tokens. These tokens are then passed to the next phase of compilation, known as syntax analysis.

**Workflow:** The pure HLL code is analysed by the Lexical Analyzer then it creates entries for the identifiers in symbol table. Along with that it produces tokens which are parsed again by the Syntax Analyzer. After the Synatx analyzer has parsed one token it requests another token to the lexical analyzer. So the communication is bi-directional.

> [!EXAMPLE] Symbol Table
> A symbol table is a data structure created and maintained by the compiler to store occurances and information about entities such as Variable & Function names, Objects, Classes, Interfaces.
The information is gathered during the analysis phase and used dueing the synthesis phase in order to generate the target code.
***Implementations: Linear lists(O(n)), hash tables(O(1)), binary search trees(O(log n)).***

Usage by phases:
1. **Lexical analysis -** creates entries for identifiers.
2. **Semantic analysis -** adds informations regarding attributes.
3. **Syntax analysis -** using available info checks semantics & updates the symbol table.
4. **Intermediate code generation -** available info helps in adding temporary variables’
	information.
5. **Code optimization -** available info is used in machine dependent optimization.
6. **Source code generation -** generates the target code using address info of identifiers.
## 2.1 Role of Lexical Analyzer

- Scans the pure HLL code line by line.
- Takes lexemes as input and produces tokens.
- Removes comments and whitespaces from pure HLL code. However,

> [!EXAMPLE] Example
> `int CONS /* a generic comment */ TANT`
> Will create int CONS TANT, leaving a blank space which will be marked invalid by
the analyzer.

- Helps in macro expansion in the pure HLL code.
## 2.2 Tokens
Sequence of characters that represents a basic unit of meaning in a programming language. Tokens are defined by the grammar of the language and are used by the parser to understand program structure.
#### Categories of Tokens
- **Keywords** Reserved words that have predefined meanings in a programming language.
	*Example in C language - while, for, int, void.*
- **Identifiers** Identifiers are names given to variables, functions, arrays, or other user-defined elements. can start with letters or underscores, case-sensitive, can not be a keyword.
- **Constants** Fixed values whose value does not change during program execution.
- **Operators** Perform operations on operands.
- **Literals** String literals.
- **Special symbols** Used to structure programs. Example - ; (statement terminator).

### 2.2.1 Specification of Token
**Specification of tokens** is the process of defining the patterns that valid lexemes must follow to belong to a particular token category.

These patterns are generally specified using **regular expressions**.

| Token                 | Specification (Regex)    | Valid Lexemes      |
| --------------------- | ------------------------ | ------------------ |
| Identifier            | `[a-zA-Z_][a-zA-Z0-9_]*` | `count`, `x1`      |
| Integer               | `[0-9]+`                 | `25`, `100`        |
| Keyword               | `int\|float\|char`       | `int`, `float`     |
| Assignment Operator   | `=`                      | `=`                |
| Arithmetic Operator   | `[+\-*/]`                | `+`, `-`, `*`, `/` |
| Floating-point Number | `[0-9]+\.[0-9]+`         | `3.14`, `2.5`      |
| Semicolon             | `;`                      | `;`                |

**Specification vs Recognition:**
- **Specification:** Defines what a valid token looks like using regular expressions.
- **Recognition:** Identifies tokens in the source program using finite automata.

### 2.2.2 Recognition of Token
**Recognition of tokens** is the process of identifying lexemes in the source program and classifying them into corresponding tokens by matching them against predefined patterns.

It is performed by the lexical analyzer using **finite automata (DFA/NFA)**.

For example, when the lexer encounters `count`, it matches the identifier pattern `[a-zA-Z_][a-zA-Z0-9_]*` and recognizes it as an **Identifier** token.

**Specification defines the rules; recognition applies those rules.**
## 2.3 Lexemes

A lexeme is a sequence of source code that matches one of the predefined patterns and thereby forms a valid token.
## 2.4 Patterns

A pattern is a rule or syntax that designates how tokens are identified in a programming language. In fact, it is supposed to specify the sequences of characters or symbols that make up valid tokens, and provide guidelines as to how to identify them correctly to the scanner.

> [!example]- Example of Token, Lexeme and Pattern
> Consider the code:
> 
> ```c
> int count = 25;
> ```
> 
> |Token|Lexeme|Pattern|
> |---|---|---|
> |Keyword|`int`|`int`|
> |Identifier|`count`|`[a-zA-Z_][a-zA-Z0-9_]*`|
> |Assignment operator|`=`|`=`|
> |Integer literal|`25`|`[0-9]+`|
> |Semicolon|`;`|`;`|

## 2.5 Input Buffering

Input buffering is a technique where the compiler reads input in blocks (chunks) into a buffer instead of character by character from secondary storage. The lexical analyzer then processes characters from this buffer, which significantly reduces the number of system calls and improves performance.
To achieve this, it uses two pointers:
**Begin pointer (bp):** Marks the beginning of the current lexeme.
**Forward pointer (fp):** Moves ahead to detect the end of the lexeme.

The forward ptr moves ahead to search for end of lexeme. As soon as the blank space is encountered, it indicates end of lexeme. In above example as soon as ptr (fp) encounters a blank space the lexeme ”int” is identified.
	`int i , j ; i = j + 1; j = j + 1;`
#### 2.5.1 Advantages
One of the main advantages of input buffering is that it can reduce the number of system calls required to read input from the source code. Since each system call carries some overhead, reducing the number of calls can improve performance.
1. **Reduced system calls:** Reading in large blocks lowers I/O overhead.
2. **Improved performance:** Faster scanning compared to character-by-character reading.
3. **Simpler compiler design:** Reduces the complexity of input handling logic.
#### 2.5.2 Disadvantages
1. **Memory overhead:** Larger buffers consume more memory.
2. **Management complexity:** Incorrect handling of buffer refills may lead to errors.
3. **Lexeme boundary issue:** If a lexeme exceeds the buffer size, scanning may fail.
## 2.6 Finite Automata

Finite automata are abstract machines used to recognize patterns in input sequences, forming the basis for understanding regular languages in computer science.
- Consist of states, transitions, and input symbols, processing each symbol step-by-step. 
- If ends in an accepting state after processing the input, then the input is accepted; otherwise, rejected.
- Finite automata come in deterministic (DFA) and non-deterministic (NFA), both of which
- can recognise the same set of regular languages.

### 2.6.1 Deterministic Finite Automata (DFA)
A Deterministic Finite Automaton (DFA) is a finite-state machine in which, for each state and each input symbol, there is exactly one possible transition. A DFA is represented by the 5-tuple Q, Σ, q0 , F, δ, where Q is the finite set of states, Σ is the input alphabet, q0 is the initial state, F is the set of final or accepting states, and δ is the transition function.

In a DFA, the transition function is defined as δ : Q × Σ → Q. Therefore, for every state and every input symbol, exactly one next state must be specified. A DFA does not allow ϵ (null) transitions, and no input symbol can lead to multiple possible states from the same state.
- **Q:** Set of all states.
- **Σ:** Set of input symbols. (Symbols which the machine takes as input.)
- **q0:** Initial state. (Starting state of the machine.)
- **F:** Set of final states.
- **δ:** Transition function, defined as δ : Q × Σ → Q.

> [!example]- DFA and its 5-Tuple
> Consider a DFA that accepts binary strings ending with `1`.
>
> | Element | Meaning | Example |
> |---|---|---|
> | $Q$ | Set of states | $\{q_0,q_1\}$ |
> | $\Sigma$ | Input alphabet | $\{0,1\}$ |
> | $\delta$ | Transition function | $\delta(q_0,1)=q_1$ |
> | $q_0$ | Initial state | $q_0$ |
> | $F$ | Set of final states | $\{q_1\}$ |
>
> **Complete transition function:**
>  $\delta(q_0,0)=q_0$  $\delta(q_0,1)=q_1$  $\delta(q_1,0)=q_0$  $\delta(q_1,1)=q_1$
>
> ```mermaid
> flowchart LR
>     S(( )) --> q0((q0))
>     q0 -->|0| q0
>     q0 -->|1| q1(((q1)))
>     q1 -->|0| q0
>     q1 -->|1| q1
> ```
>
> **Input:** `101` $q_0\xrightarrow{1}q_1\xrightarrow{0}q_0\xrightarrow{1}q_1$
### 2.6.2 Non-Deterministic Finite Automata (NFA)
An NFA is represented as the 5-tuple {Q, Σ, q0 , F, δ}. In an NFA, for a given state and input symbol, the machine may transition to zero, one, or multiple states. An NFA may also allow ϵ (null) transitions.
- **Q:** Set of all states.
- **Σ:** Set of input symbols. (Symbols which the machine takes as input.)
- **q0:** Initial state. (Starting state of the machine.)
- **F:** Set of final states.
- **δ:** Transition function, defined as δ : Q × Σ → 2Q .

> [!example]- NFA to DFA Conversion
> Convert the following NFA into an equivalent DFA using the **subset construction method**.
>
> The NFA accepts binary strings ending with `01`.
>
> ### Step 1 — Given NFA
> - $Q=\{q_0,q_1,q_2\}$
> - $\Sigma=\{0,1\}$
> - Initial state = $q_0$
> - Final states = $\{q_2\}$
>
> ```mermaid
> flowchart LR
>     S(( )) --> q0((q0))
>     q0 -->|0,1| q0
>     q0 -->|0| q1((q1))
>     q1 -->|1| q2(((q2)))
> ```
>
> **NFA Transition Table**
>
> | State | 0 | 1 |
> |---|---|---|
> | → q0 | {q0,q1} | {q0} |
> | q1 | ∅ | {q2} |
> | *q2 | ∅ | ∅ |
>
> ### Step 2 — Construct DFA States
> Start with the initial state $\{q_0\}$.
>
> **State A = {q0}**
> - Input 0 → {q0,q1} → New state B
> - Input 1 → {q0} → A
>
> **State B = {q0,q1}**
> - Input 0 → {q0,q1} ∪ ∅ = {q0,q1} → B
> - Input 1 → {q0} ∪ {q2} = {q0,q2} → New state C
>
> **State C = {q0,q2}**
> - Input 0 → {q0,q1} ∪ ∅ = {q0,q1} → B
> - Input 1 → {q0} ∪ ∅ = {q0} → A
>
> No new states are generated. Stop.
>
> ### Step 3 — DFA Transition Table
>
> | DFA State | NFA States | 0 | 1 |
> |---|---|---|---|
> | → A | {q0} | B | A |
> | B | {q0,q1} | B | C |
> | *C | {q0,q2} | B | A |
>
> C becomes a final state because it contains the original NFA final state q2.
>
> ### Step 4 — Draw the DFA
>
> ```mermaid
> flowchart LR
>     S(( )) --> A((A))
>     A -->|0| B((B))
>     A -->|1| A
>     B -->|0| B
>     B -->|1| C(((C)))
>     C -->|0| B
>     C -->|1| A
> ```
>
> ### Step 5 — Final DFA Tuple
> $$M=(Q,\Sigma,\delta,A,F)$$
> - $Q=\{A,B,C\}$
> - $\Sigma=\{0,1\}$
> - $\delta$ = DFA transition table
> - Initial state = $A$
> - $F=\{C\}$
>
> ### Step 6 — Verify
> Input: `1101`
>
> $$A\xrightarrow{1}A\xrightarrow{1}A\xrightarrow{0}B\xrightarrow{1}C$$
>
> **Accepted**, since C is a final state.
>
> **Key concept:** A single DFA state represents a set of possible NFA states. Combine their transitions using set union until no new states are generated.

### 2.6.3 Regular Expression to DFA

> [!example]- Regular Expression to DFA (Direct Method)
> Convert the regular expression $(a|b)^*abb$ into a DFA.
>
> This expression accepts all strings over $\{a,b\}$ ending with `abb`.
>
> ### Step 1 — Augment the Regular Expression
> Append the end marker `#`.
>
> $$(a|b)^*abb\#$$
>
> Assign a unique position to every symbol:
>
> $$(a_1|b_2)^*a_3b_4b_5\#_6$$
>
> ### Step 2 — Construct the Syntax Tree
> ```mermaid
> flowchart TD
>     A["·"] --> B["·"]
>     A --> H["#₆"]
>     B --> C["·"]
>     B --> G["b₅"]
>     C --> D["·"]
>     C --> F["b₄"]
>     D --> E["*"]
>     D --> I["a₃"]
>     E --> J["|"]
>     J --> K["a₁"]
>     J --> L["b₂"]
> ```
>
> ### Step 3 — Calculate Nullable, Firstpos and Lastpos
>
> - **Nullable:** Whether the expression can generate ε.
> - **Firstpos:** Positions that can appear first.
> - **Lastpos:** Positions that can appear last.
>
> | Expression | Nullable | Firstpos | Lastpos |
> |---|---|---|---|
> | a₁ \| b₂ | No | {1,2} | {1,2} |
> | (a₁ \| b₂)* | Yes | {1,2} | {1,2} |
> | (a \| b)*a | No | {1,2,3} | {3} |
> | (a \| b)*ab | No | {1,2,3} | {4} |
> | (a \| b)*abb | No | {1,2,3} | {5} |
> | (a \| b)*abb# | No | {1,2,3} | {6} |
>
> ### Step 4 — Calculate Followpos
>
> **Rules:**
> - For concatenation X·Y, add firstpos(Y) to followpos of every position in lastpos(X).
> - For closure X*, add firstpos(X) to followpos of every position in lastpos(X).
>
> | Position | Symbol | Followpos |
> |---|---|---|
> | 1 | a | {1,2,3} |
> | 2 | b | {1,2,3} |
> | 3 | a | {4} |
> | 4 | b | {5} |
> | 5 | b | {6} |
> | 6 | # | ∅ |
>
> ### Step 5 — Construct DFA States
> The initial state is the firstpos of the root.
>
> **A = {1,2,3}**
> - On a → followpos(1) ∪ followpos(3) = {1,2,3,4} = B
> - On b → followpos(2) = {1,2,3} = A
>
> **B = {1,2,3,4}**
> - On a → {1,2,3,4} = B
> - On b → {1,2,3,5} = C
>
> **C = {1,2,3,5}**
> - On a → {1,2,3,4} = B
> - On b → {1,2,3,6} = D
>
> **D = {1,2,3,6}**
> - On a → {1,2,3,4} = B
> - On b → {1,2,3} = A
>
> D is the final state because it contains position 6, the end marker.
>
> ### Step 6 — DFA Transition Table
>
> | State | Positions | a | b |
> |---|---|---|---|
> | → A | {1,2,3} | B | A |
> | B | {1,2,3,4} | B | C |
> | C | {1,2,3,5} | B | D |
> | *D | {1,2,3,6} | B | A |
>
> ### Step 7 — Draw the DFA
> ```mermaid
> flowchart LR
>     S(( )) --> A((A))
>     A -->|a| B((B))
>     A -->|b| A
>     B -->|a| B
>     B -->|b| C((C))
>     C -->|a| B
>     C -->|b| D(((D)))
>     D -->|a| B
>     D -->|b| A
> ```
>
> ### Step 8 — Verify
> Input: `aabb`
>
> $$A\xrightarrow{a}B\xrightarrow{a}B\xrightarrow{b}C\xrightarrow{b}D$$
>
> **Result:** Accepted.
>
> **Remember:** Augment RE → Syntax Tree → Nullable → Firstpos and Lastpos → Followpos → Transition Table → DFA.

---

## Related files
- [[03 - Syntax Analysis]]
- [[04 - Syntax Directed Translation]]
- [[05 - Type Checking]]
- [[06 - Runtime Environments]]
- [[07 - Intermediate Code Generation]]
- [[08 - Code Optimization]]
- [[09 - Code Generation]]

[[02 - Lexical Analysis#Lexical Analysis|Go to top]]

```dataviewjs
dv.list(dv.current().link);
```