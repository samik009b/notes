---
subject: Compiler Design
Studied: false
revised: 0
Weightage:
Comments:
Links:
---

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
## 2.3 Lexemes

A lexeme is a sequence of source code that matches one of the predefined patterns and thereby forms a valid token.
## 2.4 Patterns

A pattern is a rule or syntax that designates how tokens are identified in a programming language. In fact, it is supposed to specify the sequences of characters or symbols that make up valid tokens, and provide guidelines as to how to identify them correctly to the scanner.
## 2.5 Input Buffering

Input buffering is a technique where the compiler reads input in blocks (chunks) into a buffer instead of character by character from secondary storage. The lexical analyzer then processes characters from this buffer, which significantly reduces the number of system calls and improves performance.
To achieve this, it uses two pointers:
**Begin pointer (bp):** Marks the beginning of the current lexeme.
**Forward pointer (fp):** Moves ahead to detect the end of the lexeme.

The forward ptr moves ahead to search for end of lexeme. As soon as the blank space is encountered, it indicates end of lexeme. In above example as soon as ptr (fp) encounters a blank space the lexeme ”int” is identified.
	`int i , j ; i = j + 1; j = j + 1;`
#### 2.5.1 Advantages
One of the main advantages of input buffering is that it can reduce the number of system calls required to read input from the source code. Since each system call carries some overhead, reducing the number of calls can improve performance. Additionally, input buffering can simplify the design of the compiler by reducing the amount of code required to manage input.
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

#### 2.6.1 Deterministic Finite Automata (DFA)
A Deterministic Finite Automaton (DFA) is a finite-state machine in which, for each state and each input symbol, there is exactly one possible transition. A DFA is represented by the 5-tuple Q, Σ, q0 , F, δ, where Q is the finite set of states, Σ is the input alphabet, q0 is the initial state, F is the set of final or accepting states, and δ is the transition function.

In a DFA, the transition function is defined as δ : Q × Σ → Q. Therefore, for every state and every input symbol, exactly one next state must be specified. A DFA does not allow ϵ (null) transitions, and no input symbol can lead to multiple possible states from the same state.
- **Q:** Set of all states.
- **Σ:** Set of input symbols. (Symbols which the machine takes as input.)
- **q0:** Initial state. (Starting state of the machine.)
- **F:** Set of final states.
- **δ:** Transition function, defined as δ : Q × Σ → Q.

#### 2.6.2 Non-Deterministic Finite Automata (NFA)
An NFA is represented as the 5-tuple {Q, Σ, q0 , F, δ}. In an NFA, for a given state and input symbol, the machine may transition to zero, one, or multiple states. An NFA may also allow ϵ (null) transitions.
- **Q:** Set of all states.
- **Σ:** Set of input symbols. (Symbols which the machine takes as input.)
- **q0:** Initial state. (Starting state of the machine.)
- **F:** Set of final states.
- **δ:** Transition function, defined as δ : Q × Σ → 2Q .

---
# 📄 Cheatsheet

## Related files
- [[03 Syntax Analysis]]
- [[04 Syntax Directed Translation]]
- [[05 Type Checking]]
- [[06 runtime Environments]]
- [[07 Intermediate Code Generation]]
- [[08 Code Optimization]]
- [[09 Code Generation]]
- [[CD syllabus]]
- [[CD-CA3-QNA]]
- [[CD-QB]]
- [[Practice Set]]
