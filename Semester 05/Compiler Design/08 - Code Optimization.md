---
subject: Compiler Design
Studied: true
revised: 0
Weightage: MEDIUM
Comments: Code optimization, flow graphs drawing and peeephole optimization concept is important
Links:
---

> Check [[#Related files]]

# Code Optimization
## 8.2 Basic Blocks
A **basic block** is the longest possible sequence of instructions executed sequentially without any jumps, except possibly at the last instruction.

A **control flow graph (CFG)** represents the flow of execution between basic blocks. Each node represents a basic block, and a directed edge from ($B_i$) to ($B_j$) indicates that execution can directly move from ($B_i$) to ($B_j$).
## 8.3 Flow Graphs
> [!danger] **How to create basic block and flow graph**
> 1. Step 1: Find leaders.
> 	- The first statement is a leader.
> 	- The target of a jump statement is a leader.
> 	- The statement immediately following a jump is a leader, if it exists.
> 2. Step 2: Construct basic block using leaders
> 3. Step 3: Draw the flow graph.

> [!example]- **Example:** Q. Consider the following three-address code segment.
> ```text
> 1.  prod := 0
> 2.  i := 1
> 3.  t1 := 4 * i
> 4.  t2 := addr(A) - 4
> 5.  t3 := t2[t1]
> 6.  t4 := addr(B) - 4
> 7.  t5 := t4[t1]
> 8.  t6 := t3 * t5
> 9.  prod := prod + t6
> 10. i := i + 1
> 11. if i <= 20 goto(3)
> ```
> **a. Find the basic blocks and flow graph of the above sequence.**
> **b. Optimize the code sequence by applying function-preserving transformations and       loop optimization techniques.**
>
> ## (a) Basic Blocks and Flow Graph
>
> ### Identification of Leaders
>
> Statement 11 jumps to statement 3. Therefore, the leaders are **statements 1 and 3**.
>
> ### Basic Block B1 (Statements 1–2)
> ```text
> prod := 0
> i := 1
> ```
>
> ### Basic Block B2 (Statements 3–11)
> ```text
> t1 := 4 * i
> t2 := addr(A) - 4
> t3 := t2[t1]
> t4 := addr(B) - 4
> t5 := t4[t1]
> t6 := t3 * t5
> prod := prod + t6
> i := i + 1
> if i <= 20 goto(3)
> ```
>
> ### Flow Graph
> ```mermaid
> graph TD
>     E([Entry]) --> B1["B1: Statements 1–2"]
>     B1 --> B2["B2: Statements 3–11"]
>     B2 -->|i ≤ 20| B2
>     B2 -->|i > 20| X([Exit])
> ```

## 8.4 Transformation of Basic Blocks
Discussed as optimization.
## 8.5 DAG Representation of Basic Blocks
## 8.6 Sources of Optimization
The code optimization in the synthesis phase is a program transformation technique which tries to improve the intermediate code by making it consume fewer resources (i.e. CPU, Memory) so that faster-running machine code will result. Compiler optimizing process should meet the following objectives:
- THe optimization must be correct, it must not in any way, change the meaning of the program.
- Optimization should increase the speed and performance of the program.
- The compilation time must be kept reasonable.
- The optimization process should not delay the overall compiling process.
### 8.6.1 Dead Code Elimination
Variable propagation often leads to making assignment statement into dead code.
```
void func() {
   int i;
   int b;       %% dead store %%
   return i;
   int c;       %% unreachable %%
}
```
### 8.6.2 Variable Elimination
Induction variable elimination can reduce the number of additions (or subtractions) in a loop and improve both run-time performance and code space. Some architectures have auto-increment and auto-decrement instructions that can sometimes be used instead of induction variable elimination.
### 8.6.3 Code motion
reduce the evaluation frequency of expression. Bring loop invariant statements out of the loop.
```
while (a < 50) {    |    b = x + y;
   b = x + y;       |    while (a < 50) {
   print(a);        |       print(a);
}                   |    }
```
### 8.6.4 Reduction in Strength
An induction variable is used in loop for the following kind of assignment `i = i + constant`. Srength reduction means replacing the higher strength operator by the low strength.

> [!Example]- **Example:** Strength Reduction
> Multiplications are generally computationally heavy
> ```
> %% Before %%
> -----------------------
> i = 1;
> while ( i < 10) {
>    y =  i * 4;
>    i = i + 1;
> }
> 
> %% After %%
> -----------------------
> i = 1;
> t = 4;
> while (t < 40) {
>    y = t;
>    t =  t + 4;
>    i = i + 1;
> }
> ```

### 8.6.5 Loop Jamming

**Loop jamming (loop fusion)** is a code optimization technique that combines two or more loops having the same iteration range into a single loop, provided it preserves program behaviour.

> [!example]- **Example:** Loop Jamming
> **Before optimization:**
> ```c
> for (i = 0; i < 10; i++)
>     a[i] = i;
> 
> for (i = 0; i < 10; i++)
>     b[i] = i * 2;
> ```
> 
> **After optimization:**
> ```c
> for (i = 0; i < 10; i++) {
>     a[i] = i;
>     b[i] = i * 2;
> }
> ```
> 

**Advantages:** Reduces loop overhead, condition checks and counter updates.

**Difference:** Loop unrolling reduces iterations within a loop, whereas loop jamming combines multiple loops into one.

### 8.6.6 Constant Folding

Constant folding is a code optimisation technique in which the compiler evaluates constant expressions at compile time instead of runtime.

> [!example]- **Example:** Constant Folding
> **Before optimisation:**
> 
> ```
> x = 5 * 4 + 2;
> ```
> 
> **After optimisation:**
> 
> ```
> x = 22;
> ```

### 8.6.7 Common Subexpression Elimination (CSE)

Common subexpression elimination is a code optimisation technique in which a repeated expression is calculated only once, and its result is reused, provided its operands have not changed.

> [!example]- **Example:** Common Subexpression Elimination
> 
> **Before optimisation:**
> 
> ```
> x = a * b + 5;
> y = a * b + 10;
> ```
> 
> **After optimisation:**
> 
> ```
> t = a * b;
> x = t + 5;
> y = t + 10;
> ```

## 8.7 Loops in Flow Graphs
### 8.7.1 Loop Unrolling
Loop unrolling is a loop transformation technique that helps to optimize the execution time of a program. We basically remove or reduce iterations. It increases the program's speed by eliminating the loop control instruction and loop test instructions.

> [!example]- **Example:** Loop Unrolling
> Loop unrolling reduces loop overhead by executing multiple iterations within a single iteration.
>
> **Before optimization:**
> ```c
> for (i = 0; i < 8; i++) {
>     a[i] = a[i] + 1;
> }
> ```
>
> **After optimization:**
> ```c
> for (i = 0; i < 8; i += 2) {
>     a[i] = a[i] + 1;
>     a[i+1] = a[i+1] + 1;
> }
> ```
>
> The number of loop iterations decreases from 8 to 4, reducing condition checks, jumps and counter updates while producing the same output.
>
> **Disadvantage:** Increases code size.
## 8.8 Peephole Optimization
> [!success] In simple words
> Compiler checks small group of consecutive instructions and replaces them with shorter or efficient instructions without changing output. The window that examines the small set of the instruction is called a **peephole**.

Algorithmic code-generations strategy as in syntax-directed translation, often produce target code that contains redundant instructions and constructs that are not optimal. A simple but effective technique for improving the target code is peephole optimization.

**Definition:** A method for trying to improving the performance of the target program by examining a short sequence of target instructions (called the peephole) and replacing these instructions, by a shorter or faster sequence, whenever possible.

Program transformations that are characteristic of peephole optimization are:
- Redundant instructions elimination
- Flow-of-control optimizations
- Algebraic simplifications
- Use of machine idioms

> [!example]- Three Address Code Generation for I. Indexed Assignment, II. Pointer Assignment, III. Conditional statements and IV. Loop statements
> ### I. Indexed Assignments
> Assignments involving array elements.
>
> **Given:**
> ```c
> a[i] = b[j] + c[k];
> ```
>
> **TAC (assuming 4-byte integers):**
> ```
> t1 = j * 4
> t2 = b[t1]
> t3 = k * 4
> t4 = c[t3]
> t5 = t2 + t4
> t6 = i * 4
> a[t6] = t5
> ```
>
> ### II. Pointer Assignments
> Assignments involving memory addresses and dereferencing.
>
> **Given:**
> ```c
> *p = *q + 5;
> ```
>
> **TAC:**
> ```
> t1 = *q
> t2 = t1 + 5
> *p = t2
> ```
>
> ### III. Conditional Statements
> Statements involving conditions, converted using labels and jump instructions.
>
> **Given:**
> ```c
> if (a > b)
>     x = a + b;
> else
>     x = a - b;
> ```
>
> **TAC:**
> ```
> if a > b goto L1
> goto L2
>
> L1:
> t1 = a + b
> x = t1
> goto L3
>
> L2:
> t2 = a - b
> x = t2
>
> L3:
> ```
>
> ### IV. Loop Statements
> Loop statements are converted using conditional jumps, unconditional jumps and labels.
>
> **Given:**
> ```c
> while (i < 10) {
>     i = i + 1;
> }
> ```
>
> **TAC:**
> ```
> L1:
> if i >= 10 goto L2
> t1 = i + 1
> i = t1
> goto L1
>
> L2:
> ```
>
> L1 marks the beginning of the loop and L2 marks the exit. The loop repeats until the condition becomes false.

## Related files
- [[02 - Lexical Analysis]]
- [[03 - Syntax Analysis]]
- [[04 - Syntax Directed Translation]]
- [[05 - Type Checking]]
- [[06 - Runtime Environments]]
- [[07 - Intermediate Code Generation]]
- [[09 - Code Generation]]

[[08 - Code Optimization#Code Optimization|Go to top]]
