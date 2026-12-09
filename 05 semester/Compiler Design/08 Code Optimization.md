---
subject: Compiler Design
Weightage:
Comments:
Links:
---

# Code Optimization
## 8.1 Introduction
## 8.2 Basic Blocks
Informally, a basic block is a maximal instruction sequence with linear control flow. Only the last instruction of a basic block is allowed to be a jump instruction branching to some other part of the code. The control flow of a program is represented by a graph structure where each mode represents a basic block. Directed edges are inserted between basic blocks $B_i$ and $B_j$ whenever the termination of $B_i$ can directly lead to the execution of $B_j$.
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
> **(a) Find the basic blocks and flow graph of the above sequence.**
> **(b) Optimize the code sequence by applying function-preserving transformations and loop optimization techniques.**
>
> ## (a) Basic Blocks and Flow Graph
>
> ### Identification of Leaders
>
> Therefore, the leaders are **statements 1 and 3**.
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
while (a < 50) {        b = x + y;
   b = x + y;           while (a < 50) {
   print(a);               print(a);
}                       }
```
### 8.6.4 Reduction in Strength
An induction variable is used in loop for the following kind of assignment `i = i + constant`. Srength reduction means replacing the higher strength operator by the low strength.
```
%% Before %%
i = 1;
while ( i < 10) {
   y =  i * 4;*
}
%% After %%
i = 1;
t = 4;
while (t < 40) {
   y = t;
   t =  t + 4;
}
```
## 8.7 Loops in Flow Graphs
Loop unrolling is a loop transformation technique that helps to optimize the execution time of a program. We basically remove or reduce iterations. Loop unrolling increases the program's speed by eliminating the loop control instruction and loop test instructions.
Loop jamming is combining two or more loops in a single loop. It reduces the time taken to compile the many looops.
## 8.8 Peephole Optimization
a) Algorithmic code-generations strategy as in syntax-directed translation, often produce target code that contains redundant instructions and constructs that are not optimal. A simple but effective technique for improving the target code is peephole optimization—a method for trying to improving the performance of the target program by examining a short sequence of target instructions (called the peephole) and replacing these instructions, by a shorter or faster sequence, whenever possible.

The peephole is a small, moving window on the target program. The code in the peephole need not be contiguous, although some implementations do require this. Program transformations that are characteristic of peephole optimization are:
- Redundant instructions elimination
- Flow-of-control optimizations
- Algebraic simplifications
- Use of machine idioms

## Related files
- [[02 Lexical Analysis]]
- [[03 Syntax Analysis]]
- [[04 Syntax Directed Translation]]
- [[05 Type Checking]]
- [[06 runtime Environments]]
- [[07 Intermediate Code Generation]]
- [[09 Code Generation]]
- [[CD syllabus]]
- [[CD-CA3-QNA]]
- [[CD-QB]]
- [[Practice Set]]
