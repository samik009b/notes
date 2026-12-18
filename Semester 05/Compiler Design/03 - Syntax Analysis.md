---

subject: Compiler Design
Studied: false
revised: 0
Weightage: HIGH
Comments: Bottom up parsing is very important. Try to solve more questions about LR0, SLR1, LALR1, CLR1. String parsing hasn't yet appeared in previous year but chances are not zero.
Links:
---

> Check [[#Related files]]

# Syntax Analysis

## 3.1 Role of a Parser

A parser (syntax analyser) receives tokens from the lexical analyser, checks whether their sequence conforms to the language grammar, and constructs a parse tree or abstract syntax tree (AST). It reports syntax errors and attempts recovery so compilation can continue. It does not generally check types or declaration rules; these belong to semantic analysis.


```mermaid
flowchart LR
%%{init: {"flowchart": {"curve": "step"}}}%%
 A[Source program] --> B[Lexical analyser] -->|Tokens| C[Parser] -->|Parse tree or AST| D[Semantic analyser]
 C --> E[Syntax diagnostics]
```

A parse tree includes all grammar symbols; an AST removes unnecessary punctuation and intermediate grammar nodes. For `a+b*c`, the AST has `+` at its root and `*` as the right child.

```mermaid
graph TD
%%{init: {"flowchart": {"curve": "step"}}}%%

    A[Parsing] --> B[Top-down parsing]
    A --> C[Bottom-up parsing]
    B --> D[Recursive descent]
    B --> E[Predictive parsing]
    E --> F["LL(0)"]
    E --> G["LL(1)"]
    C --> H[LR parsing]
    C --> I[Operator precedence parsing]
    H --> J["LR(0)"]
    H --> K["SLR(1)"]
    H --> L["CLR(1)"]
    H --> M["LALR(1)"]
```

---

## 3.2 Context-Free Grammars (CFG)

A CFG is a four-tuple $G=(V,T,P,S)$, where $V$ is the set of nonterminals, $T$ is the set of terminals, $P$ is the set of productions $A\to\alpha$, and $S\in V$ is the start symbol. Here $A\in V$ and $\alpha\in(V\cup T)^*$; $\epsilon$ represents the empty string, and `$` denotes end of input.

### 3.2.1 Derivations and parse trees

A derivation replaces nonterminals using productions. A leftmost derivation always replaces the leftmost nonterminal; a rightmost derivation replaces the rightmost one. For `E → E + T | T`, `T → id`, the leftmost derivation of `id+id` is $E\Rightarrow E+T\Rightarrow T+T\Rightarrow id+T\Rightarrow id+id$; the rightmost derivation is $E\Rightarrow E+T\Rightarrow E+id\Rightarrow T+id\Rightarrow id+id$.

### 3.2.2 Ambiguity

A grammar is ambiguous if at least one string has two distinct parse trees (equivalently, two distinct leftmost derivations or two distinct rightmost derivations).  
**PYQ B9:** Show `S → aS | Sa | a` is ambiguous. For `aa`, two derivations are $S\Rightarrow aS\Rightarrow aa$ and $S\Rightarrow Sa\Rightarrow aa$.


```mermaid
flowchart TD
%%{init: {"flowchart": {"curve": "step"}}}%%
 S1[S] --> a1[a]
 S1 --> S2[S] --> a2[a]
 S3[S] --> S4[S] --> a3[a]
 S3 --> a4[a]
```

An equivalent unambiguous grammar is `S → aS | a`.

---

## 3.3 Writing a Grammar

Grammar design must encode precedence, associativity and valid nesting. For arithmetic expressions, multiplication binds more tightly than addition, and both are left associative in this grammar:

```
E → E + T | T
T → T * F | F
F → ( E ) | id
```

For right-associative exponentiation use `P → F ^ P | F`. Grammar transformations preserve the generated language, but may change parse-tree structure; semantic actions may be needed to preserve associativity.

### 3.3.1 Eliminating direct left recursion

A grammar is called **left recursive** if a nonterminal can derive a string that begins with itself.

Direct left recursion occurs when a production begins with its own left-hand side nonterminal. It causes infinite recursion in predictive parsers because the parser keeps calling itself without consuming any input.

#### **Steps to remove direct left recursion**

Consider the general production: `A → Aα | β`

1. Identify the recursive part `Aα` and the nonrecursive part `β`.
2. Introduce a new nonterminal `A′`.
3. Append `A′` to the nonrecursive part.
4. Remove the leading `A` from the recursive part and append `A′`.
5. Add an ε production to `A′`.

The resulting grammar is:

```
A  → βA′
A′ → αA′ | ε
```

For multiple recursive and nonrecursive alternatives:

```
A → Aα₁ | Aα₂ | β₁ | β₂
```

The resulting grammar is:

```
A  → β₁A′ | β₂A′
A′ → α₁A′ | α₂A′ | ε
```

> [!example]- **EXAMPLE:** PYQ B11: Remove left recursion from the grammer - `E → E+T | T, T → TF | F, F → F* | a | b`
>
> **Step 1:** Remove left recursion from E.
>
> α = +T, β = T
> ```
> E  → TE′
> E′ → +TE′ | ε
> ```
>
> **Step 2:** Remove left recursion from T.
>
> α = F, β = F
> ```
> T  → FT′
> T′ → FT′ | ε
> ```
>
> **Step 3:** Remove left recursion from F.
>
> α = \*, β₁ = a, β₂ = b
> ```
> F  → aF′ | bF′
> F′ → *F′ | ε
> ```
>
> **Final grammar:**
> ```
> E  → TE′
> E′ → +TE′ | ε
> T  → FT′
> T′ → FT′ | ε
> F  → aF′ | bF′
> F′ → *F′ | ε
> ```

### 3.3.2 Eliminating indirect left recursion

Indirect left recursion occurs when a nonterminal derives a string beginning with itself through one or more other nonterminals.

#### **Steps to remove indirect left recursion**

1. Arrange the nonterminals in a particular order.
    
2. Identify productions beginning with an earlier nonterminal.
    
3. Replace that nonterminal with its production alternatives.
    
4. Remove the direct left recursion formed after substitution.
    
5. Repeat the process for the remaining nonterminals.
    

> [!example]- **EXAMPLE:** PYQ B10: Remove left recursion from the grammar:`S → Aa | b, A → Ac | Sd | ε`
> 
> **Step 1:** Identify indirect left recursion.
> ```
> A → Sd → Aad
> ```
> 
> **Step 2:** Substitute the productions of S into A.
> ```
> A → Ac | Aad | bd | ε
> ```
> 
> **Step 3:** Identify recursive and nonrecursive parts.
> 
> - Recursive parts: `Ac`, `Aad`
> - Nonrecursive parts: `bd`, `ε`
> - α₁ = c, α₂ = ad
> - β₁ = bd, β₂ = ε
> 
> **Step 4:** Remove direct left recursion.
> ```
> A  → bdA′ | εA′
> A′ → cA′ | adA′ | ε
> ```
> 
> **Final grammar:** Since εA′ = A′,
> ```
> S  → Aa | b
> A  → bdA′ | A′
> A′ → cA′ | adA′ | ε
> ```

### 3.3.3 Left factoring

Left factoring is a grammar transformation technique used when two or more production alternatives begin with the same symbols.

It helps the predictive parser choose the correct production by separating the common prefix.

#### **Steps to perform left factoring**

Consider the general production:
```
A → αβ₁ | αβ₂ | γ
```
1. Identify the longest common prefix `α`.
2. Introduce a new nonterminal `A′`.
3. Replace the alternatives having a common prefix with `αA′`.
4. Move the remaining parts to `A′`.
5. Add ε if any alternative has no remaining symbols.
6. Repeat until no common prefixes remain.

The resulting grammar is:
```
A  → αA′ | γ
A′ → β₁ | β₂
```
_Note:_ Left factoring and left recursion elimination do not necessarily make a grammar LL(1). To verify that, calculate its FIRST and FOLLOW sets and construct the predictive parsing table.

---

## 3.4 Top-Down Parsing

Top-down parsing starts with the start symbol and attempts to construct a leftmost derivation matching the input. Recursive descent uses a procedure for each nonterminal; backtracking may be needed for general recursive descent. Predictive parsing selects a production using lookahead without backtracking.

### 3.4.1 FIRST and FOLLOW

FIRST(X) is the set of terminals that can begin strings derived from X; it includes ε if X is nullable. FOLLOW(A) is the set of terminals that can immediately follow A in a sentential form; it includes `$` for the start symbol and never contains ε.  
FIRST rules: FIRST(a) = {a} for terminal a; FIRST(ε) = {ε}. For `A → X₁…Xₙ`, add FIRST(X₁) except ε, continue to subsequent symbols while preceding symbols are nullable, and add ε if all are nullable. Repeat until no set changes.  
FOLLOW rules: add `$` to FOLLOW(S). For `A → αBβ`, add FIRST(β) except ε to FOLLOW(B). If β is nullable or absent, add FOLLOW(A) to FOLLOW(B). Repeat until stable.

> [!example]- **PYQ:** FIRST and FOLLOW for union/not (2025–26):`T → F T′, T′ → union F T′ | ε, F → not T | id`
>
> | Symbol | FIRST    | FOLLOW   |
> | ------ | -------- | -------- |
> | T      | not, id  | union, $ |
> | T′     | union, ε | union, $ |
> | F      | not, id  | union, $ |
> FOLLOW(T) contains `union` because `F → not T` transfers FOLLOW(F) to FOLLOW(T), and `T → F T′` places `union` in FOLLOW(F). This grammar is not LL(1): the `union` entry for T′ receives both alternatives.

---

## 3.5 Non-Recursive Predictive Parsing (LL)

LL(k) reads input Left-to-right, constructs a Leftmost derivation and uses k lookahead tokens. LL(1) uses one token. A table-driven predictive parser uses an input buffer, stack, parsing table and driver.

```mermaid
flowchart TD
%%{init: {"flowchart": {"curve": "step"}}}%%
 I[Input buffer: tokens and end marker] --> D[Predictive parser driver]
 S[Stack: start symbol and end marker] <--> D
 M[LL parsing table] --> D
 D --> O[Productions or syntax error]
```

Initially stack = `$ S` (top on right). If the stack top is a terminal matching lookahead, pop and advance. If it is nonterminal A, consult M[A,a], pop A and push RHS in reverse order (nothing for ε). Empty table entry or terminal mismatch means error. Accept when stack and input both reach `$`.

### 3.5.1 Constructing the LL(1) table

For every `A → α`, place the production in M[A,a] for each terminal a in FIRST(α). If ε is in FIRST(α), also place it in M[A,b] for every b in FOLLOW(A). Empty entries are errors. Multiple distinct productions in an entry mean the grammar is not LL(1).

### 3.5.2 Complete PYQ B4: Boolean expression grammar

Original: `E → E or T | T`, `T → T and F | F`, `F → not F | (E) | 0 | 1`.  
After elimination:

```
E → T E′
E′ → or T E′ | ε
T → F T′
T′ → and F T′ | ε
F → not F | ( E ) | 0 | 1
```

| Symbol                                                                                                                                         | FIRST        | FOLLOW        |
| ---------------------------------------------------------------------------------------------------------------------------------------------- | ------------ | ------------- |
| E                                                                                                                                              | not, (, 0, 1 | ), $          |
| E′                                                                                                                                             | or, ε        | ), $          |
| T                                                                                                                                              | not, (, 0, 1 | or, ), $      |
| T′                                                                                                                                             | and, ε       | or, ), $      |
| F                                                                                                                                              | not, (, 0, 1 | and, or, ), $ |
| Predictive parsing table (cells contain RHS <br>only; — denotes error):                                                                        |              |               |
| NT                                                                                                                                             | not          | (             |
| E                                                                                                                                              | T E′         | T E′          |
| E′                                                                                                                                             | —            | —             |
| T                                                                                                                                              | F T′         | F T′          |
| T′                                                                                                                                             | —            | —             |
| F                                                                                                                                              | not F        | ( E )         |
| The transformed grammar is LL(1) because <br>every cell contains at most one production. <br>The original left-recursive grammar is not LL(1). |              |               |
| Trace for `1 or 0` (stack top on right):                                                                                                       |              |               |
| Stack                                                                                                                                          | Input        | Action        |
| $ E                                                                                                                                            | 1 or 0 $     | E → T E′      |
| $ E′ T                                                                                                                                         | 1 or 0 $     | T → F T′      |
| $ E′ T′ F                                                                                                                                      | 1 or 0 $     | F → 1         |
| $ E′ T′ 1                                                                                                                                      | 1 or 0 $     | Match 1       |
| $ E′ T′                                                                                                                                        | or 0 $       | T′ → ε        |
| $ E′                                                                                                                                           | or 0 $       | E′ → or T E′  |
| $ E′ T or                                                                                                                                      | or 0 $       | Match or      |
| $ E′ T                                                                                                                                         | 0 $          | T → F T′      |
| $ E′ T′ F                                                                                                                                      | 0 $          | F → 0         |
| $ E′ T′ 0                                                                                                                                      | 0 $          | Match 0       |
| $ E′ T′                                                                                                                                        | $            | T′ → ε        |
| $ E′                                                                                                                                           | $            | E′ → ε        |
| $                                                                                                                                              | $            | Accept        |

---

## 3.6 Bottom-Up Parsing

Bottom-up parsing constructs a parse tree from leaves to root by reversing a rightmost derivation. A shift-reduce parser shifts tokens onto a stack and reduces handles to their LHS. Other actions are accept and error. Unlike LL, LR parsing can handle left-recursive grammars directly.  
For `S → aS | b`, input `aab`:

| Stack                                                                                                                                                                   | Remaining input | Action        |
| ----------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------- | ------------- |
| $                                                                                                                                                                       | aab$            | Shift a       |
| $a                                                                                                                                                                      | ab$             | Shift a       |
| $aa                                                                                                                                                                     | b$              | Shift b       |
| $aab                                                                                                                                                                    | $               | Reduce S → b  |
| $aaS                                                                                                                                                                    | $               | Reduce S → aS |
| $aS                                                                                                                                                                     | $               | Reduce S → aS |
| $S                                                                                                                                                                      | $               | Accept        |
| A shift/reduce conflict means both <br>shifting and reducing are possible <br>in a table cell. A reduce/reduce <br>conflict means two distinct reductions are possible. |                 |               |

---

## 3.7 Handles

Handle is a string which matches the right hand side of the production with its position in right sentential form and whose reduction to left hand side of the production is one step along the reverse of the right most derivation.

> [!example]- Given Grammer: E -> E+E | E\*E | id. Find the handles from string *id + id \* id*
> 
> 
> | Right Sentential Form                            | Handle         | Reducing Production |
> | ------------------------------------------------ | -------------- | ------------------- |
> | id<sub>1</sub> + id<sub>2</sub> * id<sub>3</sub> | id<sub>1</sub> | E -> id             |
> | E + id<sub>2</sub> * id<sub>3</sub>              | id<sub>2</sub> | E -> id             |
> | E + E * id<sub>3</sub>                           | id<sub>3</sub> | E -> id             |
> | E * E                                            | E + E          | E -> E + E          |
> | E                                                | E * E          | E -> E * E          |
> 

---

## 3.8 Viable Prefixes

A viable prefix is a prefix of a right-sentential form that does not extend beyond the right end of its handle. It represents a possible stack content of a shift-reduce parser (ignoring state numbers and end marker). Viable prefixes form a regular language recognized by the LR item automaton.  
For `S → aS | b`, viable prefixes include ε, a, aa, aab, aaS, aS and S. `aaba` is not a viable prefix because it extends beyond the handle b and is not a prefix of any valid right-sentential form for this grammar.

---
## 3.9 Operator Precedence Parsing

Operator precedence parsing is a restricted bottom-up technique using precedence relations between terminals. An operator grammar has no ε productions and no adjacent nonterminals on a RHS. An operator precedence grammar additionally has no conflicting precedence relations.

### 3.9.1 FIRSTVT and LASTVT

FIRSTVT(A) contains terminals that may appear first or immediately after an initial nonterminal in a sentential form derived from A. LASTVT is its symmetric counterpart. Unlike FIRST, FIRSTVT may include operators even when they cannot begin a complete input.  
For each `A → aα` or `A → Baα`, insert a in FIRSTVT(A); for `A → Bα`, propagate FIRSTVT(B). For `A → αa` or `A → αaB`, insert a in LASTVT(A); for `A → αB`, propagate LASTVT(B). Repeat until stable.

### 3.9.2 Constructing precedence relations

- `a =· b` if a and b occur adjacent or separated by exactly one nonterminal in a RHS.
- `a <· b` if a precedes B in a RHS and b belongs to FIRSTVT(B).
- `a ·> b` if B precedes b in a RHS and a belongs to LASTVT(B).
- `$ <· a` for a in FIRSTVT(S); `a ·> $` for a in LASTVT(S).

### 3.9.3 Worked numerical

```
E → E + T | T
T → T * F | F
F → ( E ) | id
```

| NT                     | FIRSTVT     | LASTVT      |
| ---------------------- | ----------- | ----------- |
| E                      | +, *, (, id | +, *, ), id |
| T                      | *, (, id    | *, ), id    |
| F                      | (, id       | ), id       |
| Stack terminal / input | +           | *           |
| +                      | >           | <           |
| *                      | >           | >           |
| (                      | <           | <           |
| )                      | >           | >           |
| id                     | >           | >           |
| $                      | <           | <           |

Compare the topmost terminal of stack with lookahead: `<` or `=` means shift; `>` means find the left boundary of the handle using the nearest `<` relation, then reduce. Blank entries are errors. *Accept only when input is exhausted and stack contains a valid start-symbol result. Unit-production chains may be handled implicitly by tracking admissible nonterminal categories.

For `id+id*id`, the parser shifts and reduces the first id, shifts +, reduces the second id, shifts *, reduces the third id, reduces the multiplication, then reduces addition. Thus multiplication has higher precedence; `+ > +` enforces left associativity.

---

## 3.10 LR Parsers

LR(k) reads input Left-to-right and constructs a Rightmost derivation in reverse using k lookahead tokens. The parser stores states and grammar symbols on its stack and uses ACTION and GOTO tables.

### 3.10.1 Augmented grammar and LR items

**PYQ B15:** Add a new start symbol `S₀ → S` to obtain a unique accepting production and distinguish completion of the entire input from an ordinary reduction involving S. LR acceptance occurs on the completed augmented item with end marker lookahead.  
An LR(0) item is a production with a dot marking progress, e.g. `A → α · β`. An LR(1) item adds one lookahead terminal, e.g. `[A → α · β, a]`.  
CLOSURE(I): for each item `A → α · Bβ`, add `B → · γ` for every production of B; repeat until stable. GOTO(I,X) moves the dot past X in every applicable item and takes closure. Start with CLOSURE({`S₀ → · S`}), then repeatedly compute nonempty GOTO sets to build the canonical collection.

### 3.10.2 LR parsing algorithm

For top state s and lookahead a, ACTION[s,a] gives shift t (push a and t, advance), reduce `A → β` (pop |β| symbol-state pairs, push A and GOTO[new top,A]), accept, or error. An ε reduction pops zero pairs. GOTO entries are transitions on nonterminals; terminal transitions become shifts.

### 3.10.3 LR(0) and SLR(1): complete worked example

```
(0) S₀ → S
(1) S → C C
(2) C → c C
(3) C → d
```

Canonical LR(0) items:

```
I0: S₀ → · S     S → · C C     C → · c C     C → · d
I1: S₀ → S ·
I2: S → C · C    C → · c C     C → · d
I3: C → c · C    C → · c C     C → · d
I4: C → d ·
I5: S → C C ·
I6: C → c C ·
```

```mermaid
stateDiagram-v2
%%{init: {"flowchart": {"curve": "stepBefore"}}}%%
 [*] --> I0
 I0 --> I1: S
 I0 --> I2: C
 I0 --> I3: c
 I0 --> I4: d
 I2 --> I5: C
 I2 --> I3: c
 I2 --> I4: d
 I3 --> I6: C
 I3 --> I3: c
 I3 --> I4: d
```

LR(0) puts reductions on all terminal columns, including `$`, for each completed non-augmented item. SLR uses the same automaton but reduces `A → α` only on FOLLOW(A). Here FOLLOW(S) = {\$}, FOLLOW(C) = {c,d,$}.  
SLR ACTION/GOTO table:

| State                                                                                                               | c     | d      | $   | S   | C   |
| ------------------------------------------------------------------------------------------------------------------- | ----- | ------ | --- | --- | --- |
| 0                                                                                                                   | s3    | s4     | —   | 1   | 2   |
| 1                                                                                                                   | —     | —      | acc | —   | —   |
| 2                                                                                                                   | s3    | s4     | —   | —   | 5   |
| 3                                                                                                                   | s3    | s4     | —   | —   | 6   |
| 4                                                                                                                   | r3    | r3     | r3  | —   | —   |
| 5                                                                                                                   | —     | —      | r1  | —   | —   |
| 6                                                                                                                   | r2    | r2     | r2  | —   | —   |
| No conflicts: grammar is SLR(1), and also LR(0) <br>(LR(0) would additionally place r1 cvunder c and d in state 5). |       |        |     |     |     |
| Trace for `cdd`:                                                                                                    |       |        |     |     |     |
| Stack                                                                                                               | Input | Action |     |     |     |
| ---                                                                                                                 | ---   | ---    |     |     |     |
| 0                                                                                                                   | cdd$  | s3     |     |     |     |
| 0 c 3                                                                                                               | dd$   | s4     |     |     |     |
| 0 c 3 d 4                                                                                                           | d$    | r3     |     |     |     |
| 0 c 3 C 6                                                                                                           | d$    | r2     |     |     |     |
| 0 C 2                                                                                                               | d$    | s4     |     |     |     |
| 0 C 2 d 4                                                                                                           | $     | r3     |     |     |     |
| 0 C 2 C 5                                                                                                           | $     | r1     |     |     |     |
| 0 S 1                                                                                                               | $     | Accept |     |     |     |

### 3.10.4 CLR / Canonical LR(1)

CLR uses LR(1) items instead of global FOLLOW sets. For `[A → α · Bβ, a]`, add `[B → · γ, b]` for each production of B and each b in FIRST(βa). GOTO moves the dot while preserving lookahead. Reduce completed `[A → α ·, a]` only in column a. This gives more precise context than SLR.  
For the preceding grammar, abbreviate identical dotted productions with lookahead sets:

```
J0: S₀ → · S, $; S → · C C, $;
    C → · c C, {c,d}; C → · d, {c,d}
J1: S₀ → S ·, $
J2: S → C · C, $; C → · c C, $; C → · d, $
J3: C → c · C, {c,d}; C → · c C, {c,d}; C → · d, {c,d}
J4: C → d ·, {c,d}
J5: S → C C ·, $
J6: C → c · C, $; C → · c C, $; C → · d, $
J7: C → d ·, $
J8: C → c C ·, {c,d}
J9: C → c C ·, $
```

|State|c|d|$|S|C|
|---|---|---|---|---|---|
|0|s3|s4|—|1|2|
|1|—|—|acc|—|—|
|2|s6|s7|—|—|5|
|3|s3|s4|—|—|8|
|4|r3|r3|—|—|—|
|5|—|—|r1|—|—|
|6|s6|s7|—|—|9|
|7|—|—|r3|—|—|
|8|r2|r2|—|—|—|
|9|—|—|r2|—|—|

### 3.10.5 LALR(1)

Look-Ahead LR merges CLR states having identical LR(0) cores, unioning the lookahead sets of corresponding items and redirecting transitions. In this example merge J3/J6, J4/J7 and J8/J9. The result has seven states and its table is identical to the SLR table after renumbering. This equality is specific to this grammar, not a general rule.  
Merging conflict-free CLR states can introduce reduce/reduce conflicts, but not new shift/reduce conflicts: a shift is determined by the shared core and would already have existed in the constituent state with the conflicting reduction.

### 3.10.6 Comparison and relationships

|Parser|Items / reduction criterion|Relative power|
|---|---|---|
|LR(0)|LR(0), all terminals|Lowest among these LR variants|
|SLR(1)|LR(0), FOLLOW(LHS)|Higher|
|LALR(1)|Merged LR(1), item lookahead|Higher|
|CLR(1)|Full LR(1), item lookahead|Highest|
|For grammar classes, $LR(0)\subsetneq SLR(1)\subsetneq LALR(1)\subsetneq LR(1)$. LL(1) grammars are LR(1), but not every LL(1) grammar is SLR(1) or LALR(1); LL and LR use different construction strategies. SLR and LALR use the same number of states as the LR(0) automaton, whereas CLR may have many more.|||
|A standard LR(1) but not SLR example is `S → L=R|R`, `L → *R|id`, `R → L`: FOLLOW(R) includes `=`, causing a spurious SLR reduction in the state containing `S → L · =R` and `R → L ·`; CLR restricts that reduction to `$` in that state.|
|A standard CLR but not LALR example is `S → aAd|bAe|aBe|

---

## 3.11 Parser Generator (YACC)

YACC (Yet Another Compiler-Compiler) generates a parser from a grammar specification and associated semantic actions. Traditional YACC generates LALR(1) parsers. GNU Bison is a compatible modern implementation. Lex/Flex typically supplies tokens through `yylex()`; `yyparse()` drives parsing; `yyerror()` reports errors.  
A YACC file contains declarations, grammar rules and auxiliary C code, separated by `%%`.

```
%{
#include <stdio.h>
int yylex(void);
void yyerror(const char *s);
%}
%token NUM
%left '+' '-'
%left '*' '/'
%%
input: expr { printf("%d\n", $1); } ;
expr: NUM { $$ = $1; }
    | expr '+' expr { $$ = $1 + $3; }
    | expr '-' expr { $$ = $1 - $3; }
    | expr '*' expr { $$ = $1 * $3; }
    | expr '/' expr { if ($3 == 0) { yyerror("division by zero"); YYERROR; } $$ = $1 / $3; }
    | '(' expr ')' { $$ = $2; }
    ;
%%
int yylex(void) {
    int c;
    do { c = getchar(); } while (c == ' ' || c == '\t' || c == '\n');
    if (c == EOF) return 0;
    if (c >= '0' && c <= '9') {
        ungetc(c, stdin);
        if (scanf("%d", &yylval) != 1) return 0;
        return NUM;
    }
    return c;
}
void yyerror(const char *s) { fprintf(stderr, "%s\n", s); }
int main(void) { return yyparse(); }
```

Save as `calc.y`, compile with `bison -d calc.y && gcc calc.tab.c -o calc`, and test using `echo '2+3*4' | ./calc` (expected 14). This simple integer example reads one expression to EOF. `$1`, `$3` refer to RHS semantic values and `$$` to the LHS value. Later precedence declarations bind more tightly. `%left`, `%right`, `%nonassoc` specify associativity; `%prec` overrides a production's precedence. Without explicit resolution, traditional YACC defaults to shift for shift/reduce conflicts and the earlier rule for reduce/reduce conflicts; investigate warnings rather than relying on defaults.

---

## 3.12 Error Recovery Strategies

A parser should report errors clearly, avoid infinite loops, and resume without producing excessive cascading diagnostics.

| Strategy          | Mechanism                                    | Example                                          |
| ----------------- | -------------------------------------------- | ------------------------------------------------ |
| Panic mode        | Discard input until synchronizing token      | Skip to `;` or `}`                               |
| Phrase-level      | Apply local correction                       | Insert missing `)`                               |
| Error productions | Add rules for common mistakes                | Recognize malformed statement and report it      |
| Global correction | Find minimum-cost edits yielding valid input | Search for token insertions/deletions; expensive |

In LL panic-mode recovery, FOLLOW(A) is a common synchronizing set for A. Mark otherwise empty cells M[A,b] as `synch` when b belongs to FOLLOW(A). On `synch`, pop A; on an ordinary empty cell, skip input unless EOF requires termination or another recovery action. A mismatched terminal may be popped as a presumed missing token. In LR panic-mode recovery, pop states until a recovery transition is available, then discard input as necessary. YACC supports the special `error` token, e.g. `stmt: error ';' { yyerrok; } ;`.

---

## Related files
- [[02 - Lexical Analysis]]
- [[04 - Syntax Directed Translation]]
- [[05 - Type Checking]]
- [[06 - Runtime Environments]]
- [[07 - Intermediate Code Generation]]
- [[08 - Code Optimization]]
- [[09 - Code Generation]]

[[03 - Syntax Analysis#Syntax Analysis|Go to top]]
