## 03 Syntax Analysis

1. Check ambiguity:

| Grammer                                         | String | Answer      |
| ----------------------------------------------- | ------ | ----------- |
| $S \to SS \mid a \mid b$                        | aba    | ambiguous   |
| $S \to aSb \mid A,\quad A \to aA \mid \epsilon$ | aaabb  | unambiguous |
| $S \to aS \mid aSb \mid \epsilon$               | aab    | ambiguous   |

2. Eliminate left recursion

| Question                                                | Answer                                                                                                  |
| ------------------------------------------------------- | ------------------------------------------------------------------------------------------------------- |
| $S\to Sa\mid b$                                         | $S\to bS'$<br>$S'\to aS'\mid\epsilon$                                                                   |
| $A\to Aa\mid Ab\mid c\mid d$                            | $A\to cA'\mid dA'$ <br>$A'\to aA'\mid bA'\mid\epsilon$                                                  |
| $E\to E+T\mid T$ ; $T\to T*F\mid F$ ; $F\to (E)\mid id$ | $E\to TE'$ <br>$E'\to +TE'\mid\epsilon$<br>$T\to FT'$<br>$T'\to *FT'\mid\epsilon$ <br>$F\to (E)\mid id$ |
| $S\to Aa\mid b$ ; $A\to Sc\mid d$                       | $S\to Aa\mid b$<br>$A\to bcA'\mid dA'$ <br>$A'\to acA'\mid\epsilon$                                     |
| $S\to Aa\mid b$ ; $A\to Bc\mid d$ ; $B\to Se\mid f$     | $S\to Aa\mid b$<br>$A\to Bc\mid d$ <br>$B\to daeB'\mid beB'\mid fB'$ <br>$B'\to caeB'\mid\epsilon$      |
3. Find out first(X), follow(X), FIRSTVT, LASTVT of the following equations

| Question | FIRST(X) | FOLLOW(X) | FIRSTVT(X) | LASTVT(X) |
|---|---|---|---|---|
| **1.**<br>$S\to aA\mid b$<br>$A\to cA\mid d$ | $FIRST(S)=\{a,b\}$<br>$FIRST(A)=\{c,d\}$ | $FOLLOW(S)=\{\$\}$<br>$FOLLOW(A)=\{\$\}$ | $FIRSTVT(S)=\{a,b\}$<br>$FIRSTVT(A)=\{c,d\}$ | $LASTVT(S)=\{a,b,c,d\}$<br>$LASTVT(A)=\{c,d\}$ |
| **2.**<br>$S\to Aa\mid b$<br>$A\to Ac\mid d$ | $FIRST(S)=\{b,d\}$<br>$FIRST(A)=\{d\}$ | $FOLLOW(S)=\{\$\}$<br>$FOLLOW(A)=\{a,c\}$ | $FIRSTVT(S)=\{a,b,c,d\}$<br>$FIRSTVT(A)=\{c,d\}$ | $LASTVT(S)=\{a,b\}$<br>$LASTVT(A)=\{c,d\}$ |
| **3.**<br>$S\to aAb\mid c$<br>$A\to dB\mid e$<br>$B\to fB\mid g$ | $FIRST(S)=\{a,c\}$<br>$FIRST(A)=\{d,e\}$<br>$FIRST(B)=\{f,g\}$ | $FOLLOW(S)=\{\$\}$<br>$FOLLOW(A)=\{b\}$<br>$FOLLOW(B)=\{b\}$ | $FIRSTVT(S)=\{a,c\}$<br>$FIRSTVT(A)=\{d,e\}$<br>$FIRSTVT(B)=\{f,g\}$ | $LASTVT(S)=\{b,c\}$<br>$LASTVT(A)=\{d,e,f,g\}$<br>$LASTVT(B)=\{f,g\}$ |
| **4.**<br>$E\to E+T\mid T$<br>$T\to T*F\mid F$<br>$F\to (E)\mid i$ | $FIRST(E)=\{(,i\}$<br>$FIRST(T)=\{(,i\}$<br>$FIRST(F)=\{(,i\}$ | $FOLLOW(E)=\{\$,+,)\}$<br>$FOLLOW(T)=\{\$,+,*,)\}$<br>$FOLLOW(F)=\{\$,+,*,)\}$ | $FIRSTVT(E)=\{+,*,(,i\}$<br>$FIRSTVT(T)=\{*,(,i\}$<br>$FIRSTVT(F)=\{(,i\}$ | $LASTVT(E)=\{+,*,),i\}$<br>$LASTVT(T)=\{*,),i\}$<br>$LASTVT(F)=\{),i\}$ |
| **5.**<br>$S\to Aa\mid bB$<br>$A\to Sc\mid d$<br>$B\to Be\mid f$ | $FIRST(S)=\{b,d\}$<br>$FIRST(A)=\{b,d\}$<br>$FIRST(B)=\{f\}$ | $FOLLOW(S)=\{\$,c\}$<br>$FOLLOW(A)=\{a\}$<br>$FOLLOW(B)=\{\$,c,e\}$ | $FIRSTVT(S)=\{a,b,c,d\}$<br>$FIRSTVT(A)=\{a,b,c,d\}$<br>$FIRSTVT(B)=\{e,f\}$ | $LASTVT(S)=\{a,b,e,f\}$<br>$LASTVT(A)=\{c,d\}$<br>$LASTVT(B)=\{e,f\}$ |

4. For each grammar, find FIRST and FOLLOW sets, construct the predictive parsing table, and determine whether it is LL(1).

| Question     | 1                                                     | 2                                                          | 3                                                                |
| ------------ | ----------------------------------------------------- | ---------------------------------------------------------- | ---------------------------------------------------------------- |
| Grammar      | $S\to AB$<br>$A\to aA\mid\epsilon$<br>$B\to bB\mid c$ | $S\to (L)\mid a$<br>$L\to SL'$<br>$L'\to ,SL'\mid\epsilon$ | $S\to AB$<br>$A\to a\mid\epsilon$<br>$B\to aB\mid b\mid\epsilon$ |
| Input string | `aabbc`                                               | `(a,(a,a))`                                                | `aab`                                                            |
### Question 1

| Symbol | $+$ | $*$ | $i$ | $\$$ |
|---|---|---|---|---|
| $f$ | 2 | 4 | 4 | 0 |
| $g$ | 1 | 3 | 5 | 0 |

### Question 2

| Symbol | $-$ | $/$ | $($ | $)$ | $i$ | $\$$ |
|---|---|---|---|---|---|---|
| $f$ | 2 | 4 | 0 | 4 | 4 | 0 |
| $g$ | 1 | 3 | 5 | 0 | 5 | 0 |

### Question 3

| Symbol | $+$ | $*$ | $i$ | $\$$ |
|---|---|---|---|---|
| $f$ | 1 | 3 | 5 | 0 |
| $g$ | 2 | 4 | 5 | 0 |

5. Check if the given equatins are LL1 or not


| Question | $S\to aA\mid bB$<br>$A\to cA\mid\epsilon$<br>$B\to dB\mid\epsilon$ | $S\to aAb\mid aBc$<br>$A\to d\mid\epsilon$<br>$B\to e$ | $S\to AB$<br>$A\to aA\mid\epsilon$<br>$B\to aB\mid b$ |
| -------- | ------------------------------------------------------------------ | ------------------------------------------------------ | ----------------------------------------------------- |
| LL(1)    | Yes                                                                | No                                                     | No                                                    |

---
## Syntac Directed Translation
1. Convert the expression into a syntax tree - **a * -(c +b / d)**
```mermaid
%%{init: {"flowchart": {"curve": "arrow"}}}%%
flowchart TD
    A["*"] --> B["a"]
    A --> C["-u"]
    C --> D["+"]
    D --> E["c"]
    D --> F["/"]
    F --> G["b"]
    F --> H["d"]
```
2. Create DAG for the expression - **if x > 0 then x = 3* (y+1) else y = y +1**
```mermaid
%%{init: {"flowchart": {"curve": "linear"}}}%%
flowchart TD
    A["if statement"] --> B[">0"]
    A -->|then| C["assignment"]
    A -->|else| D["assignment"]

    B --> X["x"]
    B --> Z["0"]

    C --> X
    C --> M["*"]

    M --> T["3"]
    M --> P["+"]

    D --> Y["y"]
    D --> P

    P --> Y
    P --> O["1"]
```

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
- [[Compiler Design Question Bank]]
