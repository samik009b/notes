# Compiler Design Suggestion
## 1 Marks Questions
### 1. Optimize the following code,
```c
count = 0;
result = 0;
while (count++ < 20) {
	increment = 2 * count;
	result += increment;
}
```
*Answer*
```c
count = 0;
result = 0;
while (count++ < 20) {
	result += 2 * count;
}
```
---
### 2. Construct a DAG for the following code:
```
a = a + b;
e = a + d + e;
```
```mermaid
graph TD
    n3["+ <br/> e"]
    n2["+"]
    n1["+ <br/> a"]
    a0["a₀"]
    b0["b₀"]
    d0["d₀"]
    e0["e₀"]

    n3 --> n2
    n3 --> e0
    n2 --> n1
    n2 --> d0
    n1 --> a0
    n1 --> b0
```
### 3. WHat do you mean by S-Attribute SDT ?
- If an SDT uses only synthesized attributes, it is called as S-attributed SDT.
- S-attributed SDTs are evaluated in bottom-up parsing, as the values of the parent nodes depend upon the values of the child nodes.
- Semantic actions are placed in rightmost place of RHS.
### 4. Explain L-attributed SDT with an example.
If an SDT uses both synthesized attributes and inherited attributes with a restriction that inherited attribute can inherit values from left siblings only, it is called as L-attributed SDT.
- Attributes in L-attributed SDTs are evaluated by depth-first and left-to-right parsing manner.
- Semantic actions are placed anywhere in RHS.
- Example: $S \to ABC$. Here attribute $B$ can only obtain its value either from the parent $- S$ or its left sibling $A$ but it can't inherit from its right sibling $C$. Same goes for $A$ & $C$ - $A$ can only get its value from its parent & $C$ can get its value from $S$, $A$, & $B$ as well because $C$ is the rightmost attribute in the given production.
### 5. What is code optimization ?
**Code optimization** is the process of transforming a program (usually the intermediate code) so that it runs faster or uses less memory, without changing its meaning or output.
### 6. Define peephole optimization.
**Peephole optimization** is a local compiler optimization technique that examines a small window of consecutive instructions in the generated code and replaces inefficient sequences with shorter or faster equivalent ones (e.g., replacing `MUL R1, 2` with `SHL R1, 1`).

---
## 5 Marks Question
### 7. Find the output, given grammar G1 and associated semantic rules and input:  aadbc [5 marks]
- S -> AS  {print(1)}
- S -> AB  {print(2)}
- A -> a   {print(3)}
- B -> bC  {print(4)}
- B -> dB  {print(5)}
- C -> c   {print(6)}
#### Given Grammar and Semantic Rules

| Production | Semantic Action |
|---|---|
| S → AS | print(1) |
| S → AB | print(2) |
| A → a | print(3) |
| B → bC | print(4) |
| B → dB | print(5) |
| C → c | print(6) |
#### Step 1: Leftmost Derivation
S ⇒ AS ⇒ aS ⇒ aAB ⇒ aaB ⇒ aadB ⇒ aadbC ⇒ aadbc

#### Step 2: Parse Tree
```mermaid
graph TD
    S1((S)) --> A1((A))
    S1 --> S2((S))
    A1 --> a1[a]
    S2 --> A2((A))
    S2 --> B1((B))
    A2 --> a2[a]
    B1 --> d[d]
    B1 --> B2((B))
    B2 --> b[b]
    B2 --> C((C))
    C --> c[c]
```

#### Step 3: Evaluation of Semantic Actions
Since the semantic actions are placed at the end of the productions, they are executed using postorder traversal of the parse tree.

| Step | Production | Output |
|---|---|---|
| 1 | A → a | 3 |
| 2 | A → a | 3 |
| 3 | C → c | 6 |
| 4 | B → bC | 4 |
| 5 | B → dB | 5 |
| 6 | S → AB | 2 |
| 7 | S → AS | 1 |
#### Final Output - 336451

---
### 8. Find the output, given grammar G1 and associated semantic rules and input:  00011 [5 marks]
- S -> 0X      {print(1)}
- X -> 00Y     {print(2)} 
- Y -> 1Y | 1  {print(3)}
#### Given Grammar and Semantic Rules

| Production | Semantic Action |
|---|---|
| S → 0X | print(1) |
| X → 00Y | print(2) |
| Y → 1Y | No action |
| Y → 1 | print(3) |

#### Step 1: Leftmost Derivation
S ⇒ 0X ⇒ 000Y ⇒ 0001Y ⇒ 00011
#### Step 2: Parse Tree
```mermaid
graph TD
    S((S)) --> z1[0]
    S --> X((X))
    X --> z2[0]
    X --> z3[0]
    X --> Y1((Y))
    Y1 --> o1[1]
    Y1 --> Y2((Y))
    Y2 --> o2[1]
```
#### Step 3: Evaluation of Semantic Actions
Since the semantic actions are placed at the end of the productions, they are executed using postorder traversal of the parse tree.

| Step | Production | Output    |
| ---- | ---------- | --------- |
| 1    | Y → 1      | 3         |
| 2    | Y → 1Y     | No action |
| 3    | X → 00Y    | 2         |
| 4    | S → 0X     | 1         |
#### Final Output - 321

---

## 15 Marks Question
### 9. Consider the following three address code segment: 
2. prod:=0
3. i=1
4. t1=4*i
5. t2=addr(A)-4 
6. t3=t2[t1]
7. t4= addr(B)-4
8. t5:=t4[t1]
9. t6:=t3 * t5
10. prod:=prod + t6
11. i=i+1
12. if i<=20  goto(3)
	1. Find the  basic blocks and flow graph of the above sequence
	2. Optimize the code sequence by applying function preserving transformation and loop optimization techniques
#### (a) Basic Blocks and Flow Graph

The leaders are *statements 1 and 3*.

**Basic Block B1 (Statements 1–2)**
```
prod := 0
i := 1
```
**Basic Block B2 (Statements 3–11)**
```
t1 := 4 * i
t2 := addr(A) - 4
t3 := t2[t1]
t4 := addr(B) - 4
t5 := t4[t1]
t6 := t3 * t5
prod := prod + t6
i := i + 1
if i <= 20 goto(3)
```

#### Flow Graph
```mermaid
graph TD
    E([Entry]) --> B1["B1: Statements 1–4"]
    B1 --> B2["B2: Statements 5–10"]
    B2 -->|t1 ≤ 80| B2
    B2 -->|t1 > 80| X([Exit])
```

#### (b) Code Optimization

**1. Loop-Invariant Code Motion**
Expressions whose values remain unchanged throughout the loop are moved outside the loop.
```
t2 := addr(A) - 4
t4 := addr(B) - 4
```

**2. Strength Reduction**
Strength reduction replaces computationally expensive operations with equivalent, less expensive operations.
- **Original expression:** `t1 := 4 * i` Since `i` increases by 1 in each iteration, `t1` increases by 4.
- **nitialization outside the loop:**`t1 := 4`
- **Update inside the loop:** `t1 := t1 + 4`

Thus, repeated multiplication is replaced by addition.

**3. Induction Variable Elimination**
The induction variables `i` and `t1` are related by: $t_1 = 4i$
Therefore, the original termination condition: $i \leq 20$
Can be replaced by: $t_1 \leq 80$
The variable `i` can be eliminated if it is not required after the loop.
**Final Optimized Code**
```
1.  prod := 0
2.  t1 := 4
3.  t2 := addr(A) - 4
4.  t4 := addr(B) - 4
5.  t3 := t2[t1]
6.  t5 := t4[t1]
7.  t6 := t3 * t5
8.  prod := prod + t6
9.  t1 := t1 + 4
10. if t1 <= 80 goto(5)
```
**Optimized Flow Graph**
```mermaid
graph TD
    E([Entry]) --> B1["B1<br/>prod := 0<br/>t1 := 4<br/>t2 := addr(A) - 4<br/>t4 := addr(B) - 4"]
    B1 --> B2["B2<br/>t3 := t2[t1]<br/>t5 := t4[t1]<br/>t6 := t3 * t5<br/>prod := prod + t6<br/>t1 := t1 + 4"]
    B2 -->|t1 ≤ 80| B2
    B2 -->|t1 > 80| X([Exit])
```

 **Advantages of Optimization**

| Optimization Technique         | Advantage                                |
| ------------------------------ | ---------------------------------------- |
| Loop-Invariant Code Motion     | Eliminates repeated address calculations |
| Strength Reduction             | Replaces multiplication with addition    |
| Induction Variable Elimination | Eliminates unnecessary variable updates  |
### 10 Express the expression y=(a+b) * c in
2. postfix notation
3. Abstract syntax tree
4. Three address code
             ii) Implement the TAC using 
             5. quadruples 
             6. triples 
             7. indirect triples
#### (i) Postfix Notation, Abstract Syntax Tree and Three-Address Code

#### **1. Postfix Notation**`y a b + c * =`

#### **2. Abstract Syntax Tree (AST)**
```mermaid
graph TD
    E["="] --> Y["y"]
    E --> M["*"]
    M --> P["+"]
    M --> C["c"]
    P --> A["a"]
    P --> B["b"]
```
#### **3. Three-Address Code (TAC)**
```
t1 := a + b
t2 := t1 * c
y  := t2
```
Here, `t1` and `t2` are temporary variables.
#### (ii) Implement the TAC using Quadruples, Triples and Indirect Triples

#### **4. Quadruples**
A quadruple consists of four fields:
`(Operator, Argument 1, Argument 2, Result)`

|Index|Operator|Arg1|Arg2|Result|
|---|---|---|---|---|
|0|+|a|b|t1|
|1|*|t1|c|t2|
|2|:=|t2|—|y|
#### **5. Triples**
A triple consists of three fields:
`(Operator, Argument 1, Argument 2)`
Instead of temporary variables, statement indices are used to reference intermediate results.

|Index|Operator|Arg1|Arg2|
|---|---|---|---|
|0|+|a|b|
|1|*|(0)|c|
|2|:=|(1)|y|

Here, `(0)` refers to the result of statement 0, and `(1)` refers to the result of statement 1.
#### **6. Indirect Triples**
Indirect triples use a separate pointer table to specify the execution order of triples.
**Triple Table:**

|Index|Operator|Arg1|Arg2|
|---|---|---|---|
|0|+|a|b|
|1|*|(0)|c|
|2|:=|(1)|y|
**Pointer Table:**

|Pointer|Reference|
|---|---|
|0|(0)|
|1|(1)|
|2|(2)|

## Related files
- [[02 Lexical Analysis]]
- [[03 Syntax Analysis]]
- [[04 Syntax Directed Translation]]
- [[05 Type Checking]]
- [[06 runtime Environments]]
- [[07 Intermediate Code Generation]]
- [[08 Code Optimization]]
- [[09 Code Generation]]
- [[CD syllabus]]
- [[CD-QB]]
- [[Practice Set]]
