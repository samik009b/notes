---

subject: Compiler Design
Studied: false
revised: 0
Weightage: MEDIUM
Comments: L and S attributed SDT short notes. Syntax tree & DAG (dependency graph) is simple, focus on annotated parse tree.
Links:
---

> Check [[#Related files]]

# Syntax Directed Translation
## 4.1 Introduction
Syntax-Directed Translation (SDT) is a method used in compiler design to convert source code into another form while analyzing its structure. It integrates syntax analysis (parsing) with semantic rules to produce intermediate code, machine code, or optimized instructions. Each grammar rule is linked with semantic actions that define how translation should occur. These actions help in tasks like evaluating expressions, checking types, generating code, and handling errors.

**Key Elements:**
1. **Lexical values of nodes** (such as variable names or numbers).
2. **Constants** used in computations.
3. **Attributes** associated with non-terminals that store intermediate results.

**General Process**
- First, a parse tree or syntax tree is constructed.
- Then, attribute values are computed by visiting the tree nodes in a specific order.
- In many cases, translation is performed directly during parsing without explicitly building the tree.
### 4.1.1 Attributes
An attribute is any quantity associated with a programming construct in a parse tree. Help in carrying semantic information during the compilation process.
#### Attribute Grammar
An attribute grammar is a syntax-directed definition in which the functions in the semantic rules can not have side effects.
#### **Examples of Attributes:**
- Data types of variables
- Line numbers for error handling
- Instruction details for code generation

 #### Types of Attributes:
**1. Synthesized Attributes**
- Defined by a semantic rule associated with the production at node N in the parse tree.
- Computed only using the attribute values of the children and the node itself.
- Mostly used in bottom-up evaluation.

**2. Inherited Attributes**
Inherited attributes are attributes passed to a rule rather than returned from one, computed from the values of attributes belonging to both siblings and child nodes of annotated parse trees. They are useful for expressing a programming language construct's dependence on its surrounding context—such as determining whether an identifier appears on the left or right side of an assignment to find its address or value. While syntax-directed definitions can always be rewritten to use only synthesized attributes, using inherited attributes is often more natural, as seen in variable declarations where an identifier's type is inherited from type declarations encoded in a non-terminal like $T$ in the production rule $D \to TL$.

- Defined by a semantic rule associated with the parent production of node N.
- Computed using the attribute values of the parent, siblings, and the node itself.
- Used in top-down evaluation.
### 4.1.2 Annotated Parse Tree
- A parse tree showing the values if attributes at each node is called an anotated oarse tree.
- The process of computing the attributes values at he nodes is called annotating of the parse tree.
- Of course, the order of these computations depends on the deoendency on the dependency graph induced by the semantic rules.
### 4.1.2 Grammer
A grammer that produces more than one parse tree for some sentences then it is said to be ambiguous.
An ambiguous grammer is one that produces more than one leftmost or more than one rightmost derivation for the same sentence.
- **Example -** *G = ({S}, {a+b, +, \*}, P, S) where P consists of S + S | S \* S | a | b*.
```
	S -> S + S                         S -> S * S
	  -> a + S                           -> S + S * S
	  -> a + S * S                       -> a + S * S
	  -> a + a * S                       -> a + a * S
	  -> a + a * b                       -> a + a * b
```
## 4.2 Syntax Directed Definition (SDD)
*SDD = CFG + Semantic Rules*
**Syntax Directed Definitions (SDD)** are formal methods of attaching semantic information to the syntactic structure of a programming language. SDDs improve the means of context-free **high-level** by instances, adding a semantic rule set for every production of the grammar. The rules described in these definitions state how to derive values such as types, memory locations, or fragments of code from the structure of an input object.
- Semantic rules set up dependencies between attributes which can be represented by a dependency graph.
- Dependency graph determines the evaluation order of those semantic rules.
- Evaluation of a semantic rule defines the value of an attribute.
- A DFS traversal algorithm traversese the parse tree thereby executing semantic rules to assign attribute values.
- After the traversal is complete the attributes contain the translated form of the input.
#### 1. S-attributed SDT:
- If an SDT uses only synthesized attributes, it is called as S-attributed SDT.
- S-attributed SDTs are evaluated in bottom-up parsing, as the values of the parent nodes depend upon the values of the child nodes.
- Semantic actions are placed in rightmost place of RHS.
#### 2. L-attributed SDT:
- If an SDT uses both synthesized attributes and inherited attributes with a restriction that inherited attribute can inherit values from left siblings only, it is called as L-attributed SDT.
- Attributes in L-attributed SDTs are evaluated by depth-first and left-to-right parsing manner.
- Semantic actions are placed anywhere in RHS.
- Example: $S \to ABC$. Here attribute $B$ can only obtain its value either from the parent $- S$ or its left sibling $A$ but it can't inherit from its right sibling $C$. Same goes for $A$ & $C$ - $A$ can only get its value from its parent & $C$ can get its value from $S$, $A$, & $B$ as well because $C$ is the rightmost attribute in the given production.
## 4.3 Construction of Syntax Trees
### 4.3.1 Dependency Graph
The next logical stage in the translation process is to create a data structure called the Dependency Graph. The Dependency Graph is a superimposition on the annotated parse tree and sets up the dependencies between the attributes of the nodes. A Dependency Graph is:
- Directed Graph.
- Shows interdependencies between attributes of the nodes of the annotated parse tree.
The following steps are carried out to construct a Dependency Graph:
```
for each node n in the parse tree {
  for each attribute a of the grammar symbol at n {
    construct a node in the dependency graph for a
  }
}
for each node n in the parse tree {
  for each semantic rule b = f(c1, c2, ..., cn)
  for rule used at n {
    for i= 1 to n {
      construct an edge from the node for ci to the
      node for b
    }
   }
}
```
The Dependency graph for a valid and translatable expression should be a Directed Acyclic Graph (or DAG). Otherwise, some attribute of a node would have circular dependence on itself which is ridiculous.To evaluate the attributes, first a topological sort is carried out on the DAG and that can now be used as a guide for the order of attribute evaluation. The examples given below should make the ideas clear.

![[dependency-graph.excalidraw]]
## 4.4 S-Attributed Definitions
An S-attributed SDT ****(Synthesized Attributed SDT)**** is one of the Syntax-Directed Translation schemes in which all attributes are synthesized. Typically, these values are generated at the leaf nodes and then propagated upward to the root of the parse tree during evaluation.
##### Key Features:
- **Bottom-Up Evaluation:** Synthesized attributes are evaluated using a bottom-up approach in the parse tree.
- **Suitable for Bottom-Up Parsing:** S-attributed SDTs work well with bottom-up parsing methods such as shift-reduce parsers.
- **Simple and Efficient:** Since all attributes are synthesized and no inherited attributes are used, the implementation becomes simpler and more efficient.

> [!example]- **Example:** S-attributed SDT
> Consider the expression `3 + 5`.
>
> **Grammar with semantic actions:**
> ```text
> E → E₁ + T { E.val = E₁.val + T.val }
> E → T      { E.val = T.val }
> T → digit  { T.val = digit.lexval }
> ```
>
> **Annotated parse tree:**
> ```mermaid
> graph TD
> A["E.val = 8"] --> B["E.val = 3"]
> A --> C["+"]
> A --> D["T.val = 5"]
> B --> E["T.val = 3"]
> E --> F["digit = 3"]
> D --> G["digit = 5"]
> ```
>
> **Result:** E.val = 8
>
> All attributes are synthesized. Information flows from children to parents (bottom-up).
## 4.5 L-Attributed Definitions
### 4.5.1 Introduction
L-Attributed Definitions contain both synthesized and inherited attributes but do not need to build a dependency graph to evaluate them. 

**Definition:** A syntax directed definition is L-Attributed if each inherited attribute of $X_j$ in a production $A \to X_1 X_2 \dots X_j \dots X_n$, depends only on:
1. The attributes of the symbols to the left of $X_j$, i.e., $X_1, X_2, \dots, X_{j-1}$, and
2. The inherited attributes of $A$.
Clearly, every S-attributed definition is an L-attributed definition. Also, an L-attributed definition is more conducive to LL (top-down) parsing. Theorem: Inherited attributes in L-Attributed Definitions can be computed by a Pre-order traversal of the parse-tree.
##### Key Features:
- **Top-Down Evaluation:** Inherited attributes are evaluated top-down, while synthesized attributes are evaluated bottom-up.
- **Suitable for Top-Down Parsing:** Commonly used with top-down parsing methods such as recursive descent parsing.
- **Supports Complex Dependencies:** Since it allows both inherited and synthesized attributes, it can represent more complex semantic rules.

> [!example]- **Example:** L-attributed SDT
> Consider the variable declaration `int a, b`.
>
> **Grammar with semantic actions:**
> ```text
> D → T { L.inh = T.type } L
> T → int { T.type = int }
> L → id { addType(id, L.inh) }
>     , { L₁.inh = L.inh } L₁
> L → id { addType(id, L.inh) }
> ```
>
> **Annotated parse tree:**
> ```mermaid
> graph TD
> A["D"] --> B["T.type = int"]
> A --> C["L.inh = int"]
> B --> D["int"]
> C --> E["id = a"]
> C --> F[","]
> C --> G["L₁.inh = int"]
> G --> H["id = b"]
> ```
>
> **Result:**
> - a.type = int
> - b.type = int
>
> T.type is synthesized, while L.inh is inherited.
> The data type is passed from the left sibling T to L and then to L₁.
### 4.5.2 Bottom-up Evaluation of L-attributed Grammars
Bottom-up Evaluation of L-attributed Grammars For grammars with L-attributed definitions, special evaluation algorithms must be designed in case of bottom-up parsers. Such algorithms can handle most LR(1) grammars. The basic idea is to take all translation actions to the right end of the production. The key observation here is that when a bottom-up parser reduces by the rule $A \to XY$, it removes $X$ and $Y$ from the top of the stack and replaces them by $A$. Since the synthesized attributes of $X$ is on the top of the stack, they thus can be used to compute attributes of $Y$. In real implementations, information contained deeper in the stack can be floated up by using special markers to mark the production we are currently in. Markers can also be used to perform error checking and other intermediate semantic actions.
## 4.6 Bottom-Up Evaluation of Inherited Attributes
#### Bottom-up evaluation of inherited attributes
* **Removing Embedding Semantic Actions**, In bottom-up evaluation scheme, the **semantic actions** are evaluated during **reductions**.
* During the bottom-up evaluation of S-attributed definitions, we have a parallel stack to hold synthesized attributes.
* **Problem:** where are we going to hold inherited attributes?

**A Solution:** We will convert our grammar to an equivalent grammar to guarantee to the followings -
1. All embedding semantic actions in our translation scheme will be moved into the end of the production rules.
2. All inherited attributes will be copied into the synthesized attributes (most of the time synthesized attributes of new non-terminals).
3. Thus we will be evaluate all semantic actions during reductions, and we find a place to store an inherited attribute.
#### Inheriting attributes on parser stack
- A bottom up parser reduces the **RHS** of a production A→XY by removing X and Y from the top of the stack and replacing them by A.
- Suppose X has a synthesized attribute X.s which is already in the stack.
- If the inherited attribute Y. i is defined by the **copy rule** X. s=Y. i, then the value of X. s can where Y. i is called for.
- Copy rule plays an important role in the evaluation of inherited attributes during bottom up parsing.

> [!example]- **PYQ Example:** B19. Draw the parse tree with embedded semantic actions for the expression 9+4-3 using the given postfix SDT.
>
> **Syntax Directed Translation (SDT):**
>
> ```text
> E → E₁ + T {print('+')}
> E → E₁ - T {print('-')}
> E → T
> T → digit {print(digit.lexval)}
> ```
>
> Here, E represents expr and T represents term.
>
> **Parse tree with embedded actions:**
>
> ```mermaid
> graph TD
> A["E"] --> B["E"]
> A --> C["−"]
> A --> D["T"]
> A --> E["print('−')"]
> B --> F["E"]
> B --> G["+"]
> B --> H["T"]
> B --> I["print('+')"]
> F --> J["T"]
> J --> K["9"]
> J --> L["print('9')"]
> H --> M["4"]
> H --> N["print('4')"]
> D --> O["3"]
> D --> P["print('3')"]
> class E,I,L,N,P green
> ```
>
> **Execution order:**
>
> ```text
> print('9')
> print('4')
> print('+')
> print('3')
> print('-')
> ```
>
> The semantic actions are executed during a left-to-right depth-first traversal of the parse tree.
>
> **Result:** The postfix expression is `94+3-`.

## Related files
- [[02 - Lexical Analysis]]
- [[03 - Syntax Analysis]]
- [[05 - Type Checking]]
- [[06 - Runtime Environments]]
- [[07 - Intermediate Code Generation]]
- [[08 - Code Optimization]]
- [[09 - Code Generation]]

[[04 - Syntax Directed Translation#Syntax Directed Translation|Go to top]]
