# PCC-CS501 Compiler Design Question Bank (Questions Only)

MAKAUT B.Tech CSE, Semester V. Source papers: 2022-23, 2023-24, 2024-25, 2025-26. Blanks are shown as ____.

## Table of Contents

- [[#Group A - One-Mark Questions]]
  - [[#A - Unit 1]]
  - [[#A - Unit 2]]
  - [[#A - Unit 3]]
  - [[#A - Unit 4]]
  - [[#A - Unit 5]]
  - [[#A - Unit 6]]
- [[#Group B - Five-Mark Questions]]
  - [[#B - Unit 1]]
  - [[#B - Unit 2]]
  - [[#B - Unit 3]]
  - [[#B - Unit 5]]
  - [[#B - Unit 6]]

# Group A - One-Mark Questions

47 questions

## A - Unit 1

### Introduction to compiling and lexical analysis

- A1. Write the name of translator that translates assembly code to relocatable machine code. [_MAKAUT 2024-25, Q1(VII)_]
- A2. What is Source-To-Source Translator? [_MAKAUT 2025-26, Q1(II)_]
- A3. JVM is an Interpreter. (True/False) [_MAKAUT 2025-26, Q1(IV)_]
- A4. Name two compiler-construction tools, other than LEX/YACC, and state what each automates. [_NIET (AKTU-affiliated), ACSBS0502_]
- A5. A compiler running on computers with a small memory would normally be ____. [_MAKAUT 2022-23, Q1(III)_]
- A6. ____ phase of compilation process is an optional phase. [_MAKAUT 2023-24, Q1(V)_]
- A7. Input to LEX is ____. [_MAKAUT 2022-23, Q1(IV)_]
- A8. LEX is a ____. [_MAKAUT 2023-24, Q1(VI); 2024-25, Q1(VI)_]
    - Flex is a lexical analyzer generator tool. (True/False) [_2024-25_]
- A9. LEX tool is used for parsing. (True/False) [_MAKAUT 2025-26, Q1(VII)_]
- A10. 12 Name is a lexeme of pattern identifier in C language. (True/False) [_MAKAUT 2024-25, Q1(VIII)_]
- A11. What is the number of tokens in the C statement printf(%d,%d,a,b);? [_MAKAUT 2025-26, Q1(V)_]
- A12. Given two DFA’s M1 and M2. They are equivalent if ____. [_MAKAUT 2023-24, Q1(II)_]

## A - Unit 2

### Syntax analysis: top-down and bottom-up parsing

- A13. If all the operators are binary, then a string of operands and operators is a postfix expression if and only if ____. [_MAKAUT 2022-23, Q1(I)_]
- A14. If w is a string and |w| = n then the number of prefixes of w are ____. [_MAKAUT 2023-24, Q1(I)_]
- A15. The number of subsequences of a string w of length n are ____. [_MAKAUT 2023-24, Q1(IV)_]
- A16. YACC is a ____. [_MAKAUT 2023-24, Q1(III)_]
- A17. Given a grammar G=(V, T, P, S) and every production in P is of the form A→ α where A is in V and α is in (V ∪ T)*, then G is ____. [_MAKAUT 2022-23, Q1(II)_]
- A18. A left recursive grammar cannot be LL(1). (True/False) [_MAKAUT 2023-24, Q1(XI)_]
- A19. If G=(V, T, P, S) is a context free grammar. Then L(G) will be infinite iff ____. [_MAKAUT 2023-24, Q1(XII)_]
- A20. The intersection of a regular language and a context free language is ____. [_MAKAUT 2023-24, Q1(X)_]
- A21. What types of grammar is used in parsing? [_MAKAUT 2025-26, Q1(VI)_]
- A22. Which type of derivation is used in bottom up parsing? [_MAKAUT 2025-26, Q1(X)_]
- A23. Number of states in SLR(1) > Number of states in CLR(1). (True/False) [_MAKAUT 2025-26, Q1(XII)_]

## A - Unit 3

### Syntax-directed translation

- A24. What is postfix SDT? [_MAKAUT 2024-25, Q1(I)_]
- A25. What is Annotated-parse tree? [_MAKAUT 2024-25, Q1(X)_]

## A - Unit 4

### Type checking

- A26. What is equivalence of type expression? [_MAKAUT 2024-25, Q1(II)_]
- A27. The actual parameters are not used by the calling procedure. (True/False) [_MAKAUT 2024-25, Q1(III)_]
- A28. In C language type conversion can be done statically. (True/False) [_MAKAUT 2025-26, Q1(VIII)_]

## A - Unit 5

### Run-time environment and intermediate code generation

- A29. Stack is used for storing local data objects. (True/False) [_MAKAUT 2025-26, Q1(IX)_]

## A - Unit 6

### Code generation and code optimization

- A30. A basic block is ____. [_MAKAUT 2022-23, Q1(V); 2024-25, Q1(V)_]
    - A basic block is a sequence of consecutive statements with single entry/single exit. (True/False) [_2024-25_]
- A31. Given a finite automaton M=(Q,Σ,δ,q0,F). If δ maps Q ×Σ to 2^Q, then ____. [_MAKAUT 2022-23, Q1(VI)_]
- A32. Given a string abc, the string acc is a ____. [_MAKAUT 2022-23, Q1(VII)_]
- A33. A garbage is ____. [_MAKAUT 2022-23, Q1(VIII)_]
- A34. How many descriptors are used for track both the registers (for availability) and addresses (location of values) while generating the code? [_MAKAUT 2022-23, Q1(IX)_]
- A35. A synthesized attribute is an attribute whose value at a parse tree node is defined in terms of ____. [_MAKAUT 2022-23, Q1(X)_]
- A36. Elimination of loop invariant computation is a peephole optimization. (True/False) [_MAKAUT 2022-23, Q1(XI)_]
- A37. ____ is a loop optimization. [_MAKAUT 2022-23, Q1(XII)_]
- A38. Constant folding means ____. [_MAKAUT 2023-24, Q1(VII)_]
- A39. A block kills an expression x op y iff ____. [_MAKAUT 2023-24, Q1(VIII)_]
- A40. Code generator uses ____ function to determine the status of available registers and the location of name values while generating the code. [_MAKAUT 2023-24, Q1(IX)_]
- A41. Three address code is a linearized representation of DAG. (True/False) [_MAKAUT 2025-26, Q1(I)_]
- A42. General register allocation problem is NP-Complete. (True/False) [_MAKAUT 2025-26, Q1(III)_]
- A43. In peephole optimization the code in peephole must be contiguous. (True/False) [_MAKAUT 2025-26, Q1(XI)_]
- A44. “goto L” is an unconditional jump(to L) three address instruction. (True/False) [_MAKAUT 2024-25, Q1(IV)_]
- A45. Write the rule for converting left recursive grammar to right recursive grammar. [_MAKAUT 2024-25, Q1(IX)_]
- A46. Reduce/Reduce conflict happens during bottom up parsing. (True/False) [_MAKAUT 2024-25, Q1(XI)_]
- A47. How lexical analyzer recognize a token? [_MAKAUT 2024-25, Q1(XII)_]

# Group B - Five-Mark Questions

34 questions

## B - Unit 1

### Introduction to compiling and lexical analysis

- B1. Describe the language processing system with a diagram. [_MAKAUT 2023-24, Q2_]
- B2. What is a compiler? Explain the different phases of compiler with an example. Compare and contrast between a compiler and an interpreter. Describe all phases of a two-pass compiler, and the purpose of the symbol table. [_MAKAUT 2022-23, Q8(a); Q8(b); Q8(c); 2024-25, Q11(a); Q11(b)_]
- B3. Describe in brief about the cousins of a compiler. [_AKTU KCS502, theory exam_]

## B - Unit 2

### Syntax analysis: top-down and bottom-up parsing

- B4. For the grammar E→E or T|T, T→T and F|F, F→not F|(E)|0|1: (a) Eliminate left recursion. (b) Find FIRST(X), FOLLOW(X) for each variable. (c) Construct a predictive parser table. (d) Is the grammar LL(1)? Justify. [_MAKAUT 2022-23, Q7(a); Q7(b); Q7(c); Q7(d); 2025-26, Q6_]
    - Consider the grammar: T→F T’; T’→union F T’|ε; F→not T|id. Define FIRST and FOLLOW sets (union, not are operators). [_2025-26_]
- B5. Describe input buffering in lexical analyser. [_MAKAUT 2022-23, Q2_]
- B6. Describe the purpose of two pointers of Buffer Pairs in Lexical Analyzer. [_MAKAUT 2024-25, Q3_]
- B7. Explain the model of a non recursive predictive parser with a diagram. [_MAKAUT 2022-23, Q3_]
- B8. Find the output, given grammar G1 and associated semantic rules and input: aadbd. Rules: S→AS {print(1)}; S→AB {print(2)}; A→a {print(3)}; B→bC {print(4)}; B→dB {print(5)}; C→c {print(6)}. [_MAKAUT 2022-23, Q4_]
- B9. What is ambiguity? Show that G2:{S→aS|Sa|a} is ambiguous. [_MAKAUT 2022-23, Q5_]
- B10. What is a left recursive grammar? Remove left recursion from the grammar G: {S→Aa|b, A→Ac|Sd|ε}. [_MAKAUT 2023-24, Q4_]
- B11. Why left recursive grammar is not suitable for predictive parsers? Remove left recursion from the grammar G: {E→E+T|T, T→TF|F, F→F*|a|b}. [_MAKAUT 2023-24, Q6_]
- B12. What is code optimization? Optimize the following C-code: count=0; result=0; while(count++<20) { increment=2*count; result+=increment; } [_MAKAUT 2022-23, Q6_]
- B13. Represent the following sets by regular expression: (a) {0,1,2} (b) The set of all strings over {a,b} which consists of all words with exactly two a’s (c) The set of all strings over {a,b} which consists of all words that contain aaa or bbb as substring. [_MAKAUT 2023-24, Q3_]
- B14. What do you mean by Syntax directed translation? Compare and contrast between S-Attributed SDT and L-attributed SDT. What is S-attributed and L-attributed SDD? [_MAKAUT 2023-24, Q5; 2025-26, Q5_]
- B15. Why the grammar must be augmented during bottom up parsing? [_MAKAUT 2025-26, Q4_]
- B16. (a) What is LEX? (b) Explain the working of LEX (c) Show the step by step construction of a lexical analyzer with the following three tokens: a, abb, a*b+. [_MAKAUT 2022-23, Q11(a); Q11(b); Q11(c)_]

## B - Unit 3

### Syntax-directed translation

- B17. Write the difference between synthesized and inherited attributes with examples. [_MAKAUT 2024-25, Q2_]
- B18. Convert the following DAG into Three address code: a DAG with leaves a,b,c; an internal + node over a,b; another + node over the first +-node’s result and c; and a root * node over the first +-node’s result and the second +-node’s result. [_MAKAUT 2024-25, Q4_]
- B19. Consider the postfix SDT: expr→expr1+term {print(‘+’)}; expr→expr1-term {print(‘-’)}; expr→term; term→0{print(‘0’)}; ... term→9{print(‘9’)}. Draw the parse tree with action embedded for the expression 9+4-3. [_MAKAUT 2024-25, Q5_]
- B20. Consider the L-attributed SDD for E→T E’, E’→+T E’1, E’→-T E’1, E’→ ε, T→(E), T→id, T→num. Draw the parse tree for input a-4+c. Build the dependency DAG for evaluation order of attributes of input a-4+c and then draw the syntax tree over this DAG. [_MAKAUT 2025-26, Q11(a); Q11(b)_]

## B - Unit 5

### Run-time environment and intermediate code generation

- B21. i) Express the expression y=(a+b)*c in a) postfix notation b) Abstract syntax tree c) Three address code. ii) Implement the TAC using a) quadruples b) triples c) Indirect triples. [_MAKAUT 2022-23, Q9_]
- B22. Discuss the following parameter passing techniques with suitable example: (i) Call by value (ii) Call by reference (iii) Call by name. Discuss the following storage allocation strategies: (i) Stack allocation (ii) Heap allocation. Show the activation records and display just after the procedure call for a nested-procedure example. [_MAKAUT 2022-23, Q11(a); Q11(b); Q11(c)_]

## B - Unit 6

### Code generation and code optimization

- B23. Consider the regular expression (a+b)*a(a+b)(a+b). (I) Augment the expression and construct the syntax tree. (II) Find Firstpos() and Lastpos() for every internal node. (III) Find Followpos() for every position. (IV) Construct the corresponding DFA using Followpos(). [_MAKAUT 2022-23, Q10; 2024-25, Q6_]
    - Convert the C code into three address instruction: while(A[i]>=v){i=i+1;} where array elements are integers of 4 bytes in size. [_2024-25_]
- B24. (a) Suppose ε-closure(q) is the set of states reachable from q by zero or more ε-moves. Given R=(b|a)*baa and input symbols {a,b}∪{ε}, convert R to NFA N. (b) Convert NFA N to DFA D using ε-closure(q). (c) Convert DFA D to Minimal DFA. [_MAKAUT 2024-25, Q7(a); Q7(b); Q7(c)_]
- B25. (a) Build the predicting parsing table for the grammar A→BA’; A’→+BA’|ε; B→CB’; B’→_CB’|ε; C→(A)|id (with given FIRST/FOLLOW sets). (b) Build an error-correcting non-recursive predictive parsing table using synchronizing sets = FOLLOW(non-terminal). (c) Show the behavior of your parser on input )id_+id#. [_MAKAUT 2024-25, Q8(a); Q8(b); Q8(c)_]
- B26. Prove that the grammar S→Aa|bAc|dc|bda; A→d is CLR(1) but not SLR(1), by building the parsing table. [_MAKAUT 2024-25, Q9_]
- B27. Given the three address code of Quick Sort (30 instructions, I:=m-1 through I15:=4*n, x:=a[t15] etc.): (i) Find the leader codes and basic blocks. (ii) Build the flow graph. [_MAKAUT 2024-25, Q10(a); Q10(b)_]
- B28. Consider the augmented grammar S’→S, S→CC, C→cC|d. (a) Construct the Set of LR(1) Items. (b) Construct an LALR parsing table. (c) Show which states could be combined and why. (d) Construct the corresponding CLR parsing table. [_MAKAUT 2023-24, Q7(a); Q7(b); Q7(c); Q7(d)_]
- B29. (a) What do you mean by Peephole Optimization? (b) Explain with example (i) Constant Folding (ii) Common sub-expression elimination (iii) Loop unrolling (iv) Loop jamming. (c) What do you mean by redundant Load Store Statement? [_MAKAUT 2023-24, Q8(a); Q8(b); Q8(c)_]
- B30. Generate three address codes for I. indexed assignments II. pointer assignments III. conditional statements. [_MAKAUT 2023-24, Q9_]
- B31. Why Intermediate Code Generation is important in compiler design? Explain different types of Intermediate Code Generation techniques with their advantages and disadvantages. [_MAKAUT 2025-26, Q7(a); Q7(b)_]
- B32. Lemma: Every SLR(1) is unambiguous, but there are unambiguous grammars that are not SLR(1). Consider the grammar with productions A→B=C|C; B→*C|id; C→B. Find the Kernel and Non-kernel LR(0) items of each state of the handle-recognizing DFA for SLR(1) parsing. Build the SLR(1) parsing table and check whether the grammar is SLR(1) or not. Check whether the grammar is ambiguous or not. [_MAKAUT 2025-26, Q8(a); Q8(b); Q8(c)_]
- B33. Write the structure of Lex program. [_MAKAUT 2025-26, Q3_]
- B34. Write the differentiate between Compiler and Interpreter. [_MAKAUT 2025-26, Q2_]

## Related files
- [[02 - Lexical Analysis]]
- [[03 - Syntax Analysis]]
- [[04 - Syntax Directed Translation]]
- [[05 - Type Checking]]
- [[06 - Runtime Environments]]
- [[07 - Intermediate Code Generation]]
- [[08 - Code Optimization]]
- [[09 - Code Generation]]
- [[Compiler Design Syllabus]]
- [[Compiler Design CA3 Questions and Answers]]
- [[Practice Set]]
