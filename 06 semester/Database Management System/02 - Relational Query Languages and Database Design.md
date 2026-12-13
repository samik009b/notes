---
subject: Database Management System
Studied: false
revised: 0
Weightage:
Comments:
Links:
---

# Relational Query Languages and Database Design
## 2.1 Relational Algebra
Relational algebra (RA) is a formal procedural query language. Its operators take relations as input and return relations, a property called closure. Expressions can therefore be composed into query trees. Classical RA uses set semantics, whereas SQL generally uses bag (multiset) semantics until `DISTINCT` or a set operator removes duplicates.

Use these relation schemas for examples: `Student(SID, Name, Dept)`, `Course(CID, Title, Credits)` and `Enroll(SID, CID, Marks)`. Assume SID and CID are the respective primary keys, and `(SID,CID)` is the key of Enroll.

### 2.1.1 Fundamental operations
| Operation | Notation | Meaning |
|---|---|---|
| Selection | $\sigma_p(R)$ | Filter tuples satisfying predicate $p$ |
| Projection | $\pi_A(R)$ | Keep attributes $A$ and remove duplicate tuples |
| Union | $R\cup S$ | Tuples in either relation |
| Difference | $R-S$ | Tuples in R but not S |
| Cartesian product | $R\times S$ | All pairs of tuples |
| Rename | $\rho_{S}(R)$ | Rename relation or attributes |

Union and difference require union compatibility: same arity and compatible corresponding domains; align attribute names as needed. If R has m tuples and S has n, their Cartesian product has mn tuples, with arity equal to the sum of their arities. Qualify or rename conflicting attribute names.

> [!example]- Find the names of CSE students who scored at least 80 in a course.
> $$\pi_{Name}(\sigma_{Dept='CSE'\land Marks\ge80}(Student\bowtie Enroll))$$
> The natural join matches SID, the selection checks both predicates, and projection retains only Name. Duplicate names are removed in classical RA. Use SID too if distinct students with identical names must remain distinguishable.

### 2.1.2 Derived operations and joins
Intersection is $R\cap S=R-(R-S)$. A theta join is $R\bowtie_\theta S=\sigma_\theta(R\times S)$. An equijoin is a theta join with equality predicates. A natural join matches every common-named attribute and retains a single copy of each common attribute. Natural join is convenient in formal expressions but risky in production SQL: adding a common column can silently change the result.

Outer joins are extended RA operators. Left outer join preserves unmatched left tuples, filling absent right attributes with NULL; right outer join does the converse; full outer join preserves both. A semijoin returns only the attributes and qualifying tuples of one operand. An antijoin returns tuples with no matching tuple on the other side. SQL `EXISTS` and `NOT EXISTS` naturally express semi- and antijoins.

> [!example]- Calculate a join and its left outer join.
> R(A,B) = {(1,x), (2,y), (3,z)}; S(B,C) = {(x,10), (x,20), (y,30)}.
>
> Natural join:
>
> | A | B | C |
> |---|---|---|
> | 1 | x | 10 |
> | 1 | x | 20 |
> | 2 | y | 30 |
>
> Left outer join adds `(3,z,NULL)`. The inner join contains three tuples, not one per R tuple: a matching row can produce multiple result rows.

### 2.1.3 Division
Division implements universal quantification ("for all"). For R(X,Y) and S(Y), $R\div S$ returns the X values associated with every Y tuple in S. Formally:

$$R\div S=\pi_X(R)-\pi_X((\pi_X(R)\times S)-R)$$

> [!example]- Find students enrolled in every required course.
> `Enroll(SID,CID)` = {(1,A),(1,B),(1,C),(2,A),(2,B),(3,B)}; `Required(CID)` = {A,B}.
>
> The candidates are {1,2,3}. Missing required pairs are {(3,A)}. Therefore `Enroll ÷ Required` = {1,2}. Student 1's additional course C does not disqualify them.
>
> Equivalent SQL (using all students as the candidate domain):
> ```sql
> SELECT s.SID FROM Student s
> WHERE NOT EXISTS (
>     SELECT 1 FROM Required r
>     WHERE NOT EXISTS (
>         SELECT 1 FROM Enroll e
>         WHERE e.SID = s.SID AND e.CID = r.CID
>     )
> );
> ```
> The double NOT EXISTS means there is no required course for which the student lacks an enrollment. If Required is empty, this SQL returns all students; classical division uses only the X values present in its dividend.

### 2.1.4 Extended relational algebra
Grouping and aggregation use $\gamma$: $\gamma_{Dept;COUNT(SID)\rightarrow N}(Student)$ returns the number of students per department. Sorting is often denoted $\tau$ in extended algebra, but ordinary relations themselves are unordered. Assignment names intermediate results, e.g. $T\leftarrow\sigma_{Dept='CSE'}(Student)$.

---
## 2.2 Relational Calculus
Relational calculus is declarative and based on predicate logic. It describes which tuples satisfy a formula, rather than the operator sequence that obtains them. Logical connectives include $\land$, $\lor$, $\neg$, implication $\rightarrow$, existential quantification $\exists$ and universal quantification $\forall$. Variables bound by a quantifier are local to that quantified expression; free variables determine the result.

### 2.2.1 Tuple relational calculus (TRC)
TRC variables range over tuples. General form: $\{t\mid P(t)\}$. Relation membership can be written $Student(t)$ or $t\in Student$; attributes are referenced as $t.Dept$.

Find all CSE students:

$$\{t\mid Student(t)\land t.Dept='CSE'\}$$

Find students with an enrollment in course C1:

$$\{s\mid Student(s)\land\exists e(Enroll(e)\land e.SID=s.SID\land e.CID='C1')\}$$

To return selected fields rather than full tuples, define output tuple attributes using equality with a quantified source tuple. Example: $\{t\mid\exists s(Student(s)\land s.Dept='CSE'\land t.Name=s.Name)\}$, with t having only Name.

### 2.2.2 Domain relational calculus (DRC)
DRC variables range over individual domain values rather than entire tuples. General form: $\{\langle x_1,\dots,x_n\rangle\mid P(x_1,\dots,x_n)\}$. Membership is written as a predicate such as $Student(s,n,d)$.

Find names of CSE students:

$$\{\langle n\rangle\mid\exists s\exists d(Student(s,n,d)\land d='CSE')\}$$

Find students scoring at least 80:

$$\{\langle s,n\rangle\mid\exists d\exists c\exists m(Student(s,n,d)\land Enroll(s,c,m)\land m\ge80)\}$$

Universal predicates can be rewritten using $\forall x\ P(x)\equiv\neg\exists x\ \neg P(x)$. This is why SQL often implements "all" using nested `NOT EXISTS`.

### 2.2.3 Safe expressions and relational completeness
An unsafe expression can produce an infinite result or depend on values outside the active domain. For example, $\{\langle x\rangle\mid\neg StudentID(x)\}$ may describe all values not in StudentID, including infinitely many values. Restrict the candidate domain: $\{\langle x\rangle\mid Candidate(x)\land\neg StudentID(x)\}$.

Codd's theorem establishes equivalent expressive power between classical relational algebra and domain-independent relational calculus. SQL extends this basic expressive power through aggregation, bag semantics, NULL, recursion and other features. Classical nonrecursive RA cannot in general compute arbitrary transitive closure.

| Feature | Relational algebra | TRC | DRC |
|---|---|---|---|
| Style | Operator-based | Predicate-based | Predicate-based |
| Variable unit | Relations and operators | Tuples | Domain values |
| Query output | Relation | Relation | Relation |
| Expressive power | Equivalent to safe/domain-independent calculus | Same | Same |

---
## 2.3 SQL, SQL3 and Database Systems
SQL is a standardized declarative language used for schema definition, querying, modification and access control. Products implement different subsets and extensions of the standard. SQL3 refers to the development of the SQL:1999 standard, which introduced object-relational and programming-oriented features beyond SQL-92, including structured user-defined types, references, recursive queries, triggers and additional integrity and procedural capabilities. Not all features are implemented uniformly.

### 2.3.1 DDL and DML constructs
```sql
CREATE TABLE Student (
    SID INTEGER PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Dept VARCHAR(20) NOT NULL
);
CREATE TABLE Course (
    CID INTEGER PRIMARY KEY,
    Title VARCHAR(100) NOT NULL,
    Credits INTEGER CHECK (Credits > 0)
);
CREATE TABLE Enroll (
    SID INTEGER REFERENCES Student(SID),
    CID INTEGER REFERENCES Course(CID),
    Marks INTEGER CHECK (Marks BETWEEN 0 AND 100),
    PRIMARY KEY (SID, CID)
);
INSERT INTO Student VALUES (1, 'Asha', 'CSE');
UPDATE Student SET Dept = 'ECE' WHERE SID = 1;
DELETE FROM Enroll WHERE SID = 1 AND CID = 10;
```

`ALTER TABLE` modifies schema; `DROP` removes objects. Transactions group operations into a logical unit; use `COMMIT` or `ROLLBACK` as appropriate. For application input, bind query parameters rather than concatenating strings.

### 2.3.2 Query structure and logical processing order
```sql
SELECT s.Dept, COUNT(*) AS student_count, AVG(e.Marks) AS avg_marks
FROM Student s
JOIN Enroll e ON s.SID = e.SID
WHERE e.Marks >= 40
GROUP BY s.Dept
HAVING COUNT(*) >= 5
ORDER BY avg_marks DESC;
```

Conceptual logical order: FROM/JOIN and ON → WHERE → GROUP BY → HAVING → SELECT → DISTINCT → ORDER BY → row limiting. The physical optimizer may reorder equivalent operations. The sample counts passing enrollment rows, not distinct students; use `COUNT(DISTINCT s.SID)` if counting people.

`WHERE` filters rows before aggregation; `HAVING` filters groups after aggregation. Nonaggregated selected columns normally must be grouped or be functionally dependent on grouped columns under supported SQL rules. `ORDER BY` alone guarantees result presentation order; `GROUP BY` does not.

### 2.3.3 Joins and NULL semantics
```sql
SELECT s.SID, s.Name, e.CID
FROM Student s LEFT JOIN Enroll e ON e.SID = s.SID;
```

To retain students with no high-scoring enrollment, put the score restriction in ON:

```sql
SELECT s.SID, e.Marks FROM Student s
LEFT JOIN Enroll e ON e.SID = s.SID AND e.Marks >= 80;
```

Putting `e.Marks >= 80` in WHERE instead removes unmatched rows because the predicate evaluates UNKNOWN on NULL. SQL uses TRUE, FALSE and UNKNOWN. `NULL = NULL` is UNKNOWN, not TRUE; use `IS NULL`. `COUNT(*)` counts rows, `COUNT(col)` counts non-null values, and `SUM`/`AVG` ignore NULL inputs. Most aggregates except COUNT return NULL on an empty input. `COALESCE(a,b)` returns the first non-null argument.

### 2.3.4 Subqueries and set operators
A scalar subquery returns at most one row and one column (zero rows produces NULL). An uncorrelated subquery is independent of the outer row. A correlated subquery refers to an outer query variable and is conceptually evaluated per row, though the optimizer may transform it.

```sql
SELECT s.SID, s.Name FROM Student s
WHERE EXISTS (SELECT 1 FROM Enroll e WHERE e.SID = s.SID);
```

`IN` tests membership; `EXISTS` checks whether a subquery returns at least one row. `ANY` is true if a comparison is true for at least one returned value; `ALL` requires every comparison to be true, subject to three-valued logic. `NOT IN` can return UNKNOWN when its subquery contains NULL, even if a value is absent; use `NOT EXISTS` for a NULL-safe absence test with the intended equality condition.

`UNION`, `INTERSECT`, `EXCEPT` generally remove duplicates; `UNION ALL` preserves multiplicities. Support for `INTERSECT ALL` and `EXCEPT ALL` differs. Oracle traditionally uses `MINUS` for set difference. Operands require compatible column counts/types.

> [!example]- Find students with no enrollment.
> ```sql
> SELECT s.SID, s.Name FROM Student s
> WHERE NOT EXISTS (SELECT 1 FROM Enroll e WHERE e.SID = s.SID);
> ```
> Another correct formulation uses `LEFT JOIN` followed by `WHERE e.SID IS NULL`, assuming e.SID cannot be NULL on a matching row. Do not use a nullable unrelated field as the absence test.

### 2.3.5 Views, materialized views and CTEs
An ordinary view is a named query, often used to simplify queries or restrict exposed data. Updatability depends on the view definition and DBMS. A materialized view stores query results, trading storage and refresh cost for faster reads; it may be stale between refreshes. Some engines offer equivalent functionality with indexed views.

```sql
CREATE VIEW PassingEnrollment AS
SELECT SID, CID, Marks FROM Enroll WHERE Marks >= 40;
```

A common table expression (CTE) names a temporary query expression within a statement. It improves readability; it is not guaranteed to materialize or improve performance.

```sql
WITH CourseAverage AS (
    SELECT CID, AVG(Marks) AS MeanMarks FROM Enroll GROUP BY CID
)
SELECT e.SID, e.CID, e.Marks FROM Enroll e
JOIN CourseAverage a ON a.CID = e.CID
WHERE e.Marks > a.MeanMarks;
```

Recursive CTEs use an anchor member and recursive member until termination; useful for tree traversal or graph reachability with appropriate cycle handling. Syntax varies (SQL Server, for example, omits `RECURSIVE`).

### 2.3.6 Window functions (interview essential)
Window functions compute over a set of related rows without collapsing them into one row per group. `PARTITION BY` defines groups; `ORDER BY` defines sequence; frames determine which rows are included in frame-sensitive calculations. `ROW_NUMBER` assigns unique sequential numbers; `RANK` ties share a rank and leave gaps; `DENSE_RANK` ties share a rank without gaps.

> [!example]- Return students with the second-highest distinct mark in each course.
> ```sql
> WITH Ranked AS (
>     SELECT SID, CID, Marks,
>            DENSE_RANK() OVER (PARTITION BY CID ORDER BY Marks DESC) AS rnk
>     FROM Enroll WHERE Marks IS NOT NULL
> )
> SELECT SID, CID, Marks FROM Ranked WHERE rnk = 2;
> ```
> If marks are 95,95,90,85, DENSE_RANK gives 1,1,2,3; RANK gives 1,1,3,4. If exactly two rows per course are wanted, use ROW_NUMBER with a deterministic tie-breaker such as SID.

Other useful functions: `LAG`/`LEAD` access neighboring rows, `SUM(...) OVER (...)` computes running totals and `NTILE(n)` divides ordered rows into buckets. For a running total with ties, specify an appropriate ROWS frame and deterministic ordering.

### 2.3.7 Stored routines and triggers
A stored procedure executes database-side operations and may return results; a function returns a value or relation, with side effects restricted by product rules. A trigger runs automatically in response to an event such as INSERT, UPDATE or DELETE, typically BEFORE, AFTER or INSTEAD OF, depending on engine. Triggers can audit changes and enforce specialized invariants but introduce hidden side effects and debugging complexity. Prefer declarative constraints for simple integrity rules. Prepared statements separate query structure from parameter values and can permit plan reuse; plan behavior is engine-specific.

### 2.3.8 Open-source and commercial DBMS comparison
| DBMS | General characteristics |
|---|---|
| MySQL | Open-source Community edition and commercial offerings; common in web systems; InnoDB supports ACID transactions and MVCC |
| Oracle Database | Commercial enterprise RDBMS with editions and deployment options; PL/SQL, advanced administration and enterprise features |
| IBM Db2 | Enterprise relational platform; SQL and enterprise workload support, including mainframe deployments |
| Microsoft SQL Server | Commercial relational platform with several editions; T-SQL, integrated Microsoft ecosystem |
| PostgreSQL (additional) | Open-source object-relational DBMS; extensible types, MVCC and advanced SQL capabilities |

These are conceptual comparisons, not a version-specific feature or licensing matrix. SQL portability is limited by data types, identity syntax, pagination, stored language, indexing and transaction behavior. Use standard SQL where possible and verify engine-specific syntax when implementing.

---
## 2.4 Functional Dependencies and Relational Design
Poor design creates redundancy and anomalies. Suppose `StudentDept(SID, Name, DeptID, DeptName)` stores DeptName for every student. Updating one of several copies can create inconsistency (update anomaly); inserting a department with no students may be impossible (insertion anomaly); deleting the last student might lose the department description (deletion anomaly).

### 2.4.1 Domains and functional dependencies
A domain defines allowed values for an attribute. A domain constraint restricts each value, while a functional dependency (FD) constrains relationships between attributes across tuples. An FD $X\rightarrow Y$ means that for any two valid tuples, equality on X implies equality on Y. It expresses a semantic rule, not mere correlation in sample data.

An FD is trivial if $Y\subseteq X$, e.g. AB→A. It is nontrivial if some Y attribute is not in X; completely nontrivial when $X\cap Y=\varnothing$. A full FD X→Y holds without any proper subset of X determining Y. A partial dependency on a composite candidate key exists when a proper subset determines a non-prime attribute. A transitive dependency may occur when a key determines a non-key determinant that determines another non-prime attribute.

Prime attributes belong to at least one candidate key. Non-prime attributes belong to none. Determinants are left-hand sides of FDs and need not be keys.

### 2.4.2 Armstrong's axioms
Armstrong's axioms are sound (derive only valid consequences) and complete (derive every logically implied FD).

| Axiom | Rule |
|---|---|
| Reflexivity | If $Y\subseteq X$, then $X\rightarrow Y$ |
| Augmentation | If $X\rightarrow Y$, then $XZ\rightarrow YZ$ |
| Transitivity | If $X\rightarrow Y$ and $Y\rightarrow Z$, then $X\rightarrow Z$ |

Derived rules: union ($X→Y$ and $X→Z$ imply $X→YZ$), decomposition ($X→YZ$ implies $X→Y$ and $X→Z$), pseudotransitivity ($X→Y$ and $WY→Z$ imply $WX→Z$). The closure $F^+$ is the set of all dependencies implied by F.

### 2.4.3 Attribute closure and candidate keys
The closure $X^+$ under F is the set of attributes functionally determined by X. Begin with X, repeatedly add Y whenever a dependency $A→Y$ has $A\subseteq X^+$, and stop when no attributes can be added. X is a superkey if $X^+=R$. It is a candidate key if removing any attribute prevents it from being a superkey.

```mermaid
%%{init: {'flowchart': {'curve': 'step'}}}%%
flowchart TD
    A["Initialize closure to X"] --> B["Scan functional dependencies"]
    B --> C{LHS contained in closure?}
    C -->|Yes| D["Add RHS attributes"]
    C -->|No| E["Continue scanning"]
    D --> E
    E --> F{Closure changed after pass?}
    F -->|Yes| B
    F -->|No| G["Return closure"]
```

> [!example]- Find all candidate keys of R(A,B,C,D,E) with F = {A→B, B→C, CD→E, E→D}.
> A never occurs on any RHS, so every key contains A. A⁺={A,B,C}; D and E are missing.
>
> (AD)⁺={A,B,C,D,E}, by CD→E after deriving C. (AE)⁺={A,B,C,E,D}, by E→D. Each is minimal. Any key must contain A and at least one of D or E because neither can be derived without the other under these FDs. Candidate keys: AD and AE. Prime attributes: A,D,E; non-prime: B,C.

### 2.4.4 Minimal or canonical cover
A minimal cover is an equivalent FD set with singleton right-hand sides, no extraneous LHS attributes and no redundant dependencies. Different valid minimal covers may exist. Some definitions of canonical cover combine dependencies with the same LHS after minimization.

Algorithm: split RHS attributes; for each FD $X→A$ and attribute B in X, check whether A belongs to $(X-\{B\})^+$ under current F (if yes, B is extraneous); for each FD, temporarily remove it and test if its RHS is still in its LHS closure (if yes, redundant). Repeat until stable, optionally combine equal LHSs.

> [!example]- Find a minimal cover for F = {A→BC, B→C, AB→D, A→D}.
> Split A→BC into A→B and A→C. A→C is redundant because A→B→C. AB→D is redundant because A→D already implies it by augmentation and decomposition. A valid minimal cover is {A→B, B→C, A→D}. Every original FD follows from these three and none can be removed.

---
## 2.5 Normal Forms
Normalization decomposes relation schemas using dependencies to reduce redundancy and prevent anomalies. A useful decomposition should be lossless and preferably dependency-preserving. Normal forms concern the intended constraints of a schema, not the particular data currently stored.

### 2.5.1 First normal form (1NF)
A relation is in 1NF when each attribute value is atomic with respect to the relational model, with no repeating groups or nested relations. A column storing a comma-separated list of course IDs prevents normal foreign-key enforcement and individual course operations. Replace it with one row per student-course pair in Enrollment. Atomicity depends on the data model and intended operations; a string need not be split into characters.

### 2.5.2 Second normal form (2NF)
A relation is in 2NF if it is in 1NF and every non-prime attribute is fully functionally dependent on every candidate key. Partial dependencies on a proper subset of any candidate key violate 2NF. A relation whose candidate keys are all single-attribute is automatically in 2NF if it is in 1NF.

> [!example]- Normalize R(SID,CID,StudentName,CourseTitle,Marks) to 2NF.
> FDs: SID→StudentName, CID→CourseTitle, SID CID→Marks. Candidate key: (SID,CID). StudentName and CourseTitle depend on proper subsets of the key.
>
> Decompose into Student(SID,StudentName), Course(CID,CourseTitle), Enroll(SID,CID,Marks). Each non-prime attribute now depends on its full key. The shared key attributes permit a lossless join and the listed FDs remain enforceable locally.

### 2.5.3 Third normal form (3NF)
For every nontrivial FD $X→A$ in $F^+$ with single RHS attribute A, either X is a superkey or A is prime. The common classroom description "2NF plus no transitive dependency of non-prime attributes on a key" is useful but the formal test handles multiple candidate keys correctly.

> [!example]- Normalize Employee(EID,DeptID,DeptName) to 3NF.
> F = {EID→DeptID, DeptID→DeptName}. EID is the sole candidate key, so the relation is in 2NF. DeptID→DeptName violates 3NF because DeptID is not a superkey and DeptName is non-prime. Decompose into Employee(EID,DeptID) and Department(DeptID,DeptName). The common attribute DeptID is a key of Department, so the decomposition is lossless. Both FDs are preserved.

### 2.5.4 Boyce-Codd normal form (BCNF)
For every nontrivial FD X→Y in $F^+$, X must be a superkey. BCNF is stricter than 3NF because 3NF permits a non-superkey determinant if the RHS is prime.

> [!example]- Demonstrate a 3NF relation that violates BCNF.
> R(Student,Course,Instructor), F = {Student Course→Instructor, Instructor→Course}. Assume an instructor teaches exactly one course and a student has one instructor per course.
>
> Candidate keys are (Student,Course) and (Student,Instructor). All attributes are prime, so the relation satisfies 3NF. Instructor→Course violates BCNF because Instructor is not a superkey. Decompose into IC(Instructor,Course) and SI(Student,Instructor). This is lossless because Instructor determines IC, but Student Course→Instructor is not preserved locally. Enforcing it may require checking across the join.

### 2.5.5 Fourth and fifth normal forms
A multivalued dependency (MVD) $X\twoheadrightarrow Y$ says that for each X, the set of Y values is independent of the remaining attributes Z. Formally, tuples agreeing on X allow Y and Z values to be recombined. An MVD is trivial if Y is a subset of X or X∪Y=R. Every FD implies a corresponding MVD. 4NF requires every nontrivial MVD to have a superkey determinant.

> [!example]- Decompose StudentSkillLanguage(Student,Skill,Language) into 4NF.
> If skills and languages are independent for each student, a student with 3 skills and 2 languages requires 6 rows. Student↠Skill and Student↠Language are nontrivial MVDs; Student is not a superkey. Decompose into StudentSkill(Student,Skill) and StudentLanguage(Student,Language). The join reconstructs the six combinations without storing them redundantly. If skills actually depend on languages, the independence assumption fails and this decomposition would be incorrect.

A join dependency (JD) asserts that a relation equals the natural join of specified projections. Fifth normal form (5NF, project-join normal form) requires every nontrivial JD to be implied by candidate keys. Example: Supplier-Part-Project may be decomposed into three pairwise relations only if business rules guarantee that all valid pairwise associations imply a valid triple. Otherwise the join introduces spurious triples.

```mermaid
%%{init: {'flowchart': {'curve': 'step'}}}%%
flowchart TD
    A["1NF: atomic values"] --> B["2NF: no partial dependency of non-prime attributes"]
    B --> C["3NF: superkey determinant or prime RHS"]
    C --> D["BCNF: all nontrivial FD determinants are superkeys"]
    D --> E["4NF: nontrivial MVD determinants are superkeys"]
    E --> F["5NF: join dependencies implied by keys"]
```

The implication runs in the reverse direction of the progression shown: 5NF implies 4NF, which implies BCNF, etc. Normalization is not a requirement to decompose every relation mechanically; verify actual dependencies first.

---
## 2.6 Lossless Join and Dependency Preservation
### 2.6.1 Lossless decomposition
A decomposition of R into R1,...,Rn is lossless if for every legal instance r satisfying F, joining its projections gives exactly r. A lossy decomposition can introduce spurious tuples, not merely lose rows. For binary decomposition, the necessary and sufficient FD-based condition is:

$$(R_1\cap R_2)\rightarrow R_1\quad\text{or}\quad(R_1\cap R_2)\rightarrow R_2\ \in F^+$$

In words, the intersection must determine at least one entire component. For decompositions with more than two components, use the chase/tableau test or prove losslessness by successive lossless binary steps.

> [!example]- Test R(A,B,C) with F={A→B}, decomposed into AB and BC.
> Intersection is B. B⁺={B}, which determines neither AB nor BC. Hence the decomposition is lossy under F. Take r={(1,x,10),(2,x,20)}. Its projections AB={(1,x),(2,x)}, BC={(x,10),(x,20)}. Their join has four tuples, introducing (1,x,20) and (2,x,10). Decomposition into AB and AC instead shares A, which determines AB, and is lossless.

### 2.6.2 Chase test for multiple relations
Create a tableau with one row per component and one column per original attribute. Put distinguished symbol $a_j$ in column j when that component contains the attribute, otherwise a unique nondistinguished symbol $b_{ij}$. For each FD X→Y, unify Y symbols in rows agreeing on X; prefer distinguished symbols when present. Repeat until stable. If any row becomes entirely distinguished, the decomposition is lossless with respect to F. Otherwise it is lossy under the FD assumptions.

> [!example]- Use the chase for R(A,B,C), F={A→B,B→C}, decomposition AB and BC.
> Initial rows: `(aA,aB,b13)` and `(b21,aB,aC)`. Both agree on B, so B→C forces the first row's C symbol to become aC. First row becomes `(aA,aB,aC)`. Therefore lossless.

### 2.6.3 Dependency preservation
Let $F_i=\pi_{R_i}(F)$ be the projection of $F^+$ onto attributes of Ri. The decomposition preserves dependencies when $(\bigcup_i F_i)^+=F^+$. This permits checking every original FD through constraints on individual components, without joining them.

To test preservation, compute projected FDs (including implied ones, not just original dependencies whose attributes fit), then use closure under their union to check each original FD. For large cases, use the iterative closure propagation test: start result X; repeatedly for each Ri add $((result\cap R_i)^+_F\cap R_i)$; if Y is included at the end, X→Y is preserved.

Losslessness and preservation are different properties. A BCNF decomposition can be lossless but not preserve all FDs, as shown in the Instructor example. Losslessness is normally essential; preservation is desirable for efficient constraint enforcement.

### 2.6.4 Decomposition algorithms
BCNF decomposition: choose a violating FD X→Y (Y outside X as necessary); replace R by X∪Y and R−(Y−X). Project dependencies onto each new schema and repeat. Each binary step is lossless because the intersection X determines X∪Y. Dependency preservation is not guaranteed.

3NF synthesis: compute a minimal cover; create a relation X∪{A} for each FD X→A, grouping equal determinants if desired; remove relations contained in others; if no relation contains a candidate key of the original schema, add a relation consisting of a candidate key. This standard algorithm produces a lossless, dependency-preserving 3NF decomposition.

> [!example]- Apply 3NF synthesis to R(A,B,C,D) with F={A→B,B→C,C→D}.
> A⁺=ABCD, so A is a candidate key. F is already minimal. Relations AB, BC and CD are created. AB contains key A, so no additional key relation is required. Each original FD is local. The join is lossless: AB joins BC on B, which determines BC, then joins CD on C, which determines CD. Each relation also happens to be BCNF.

---
## 2.7 Query Processing
Query processing transforms declarative SQL into an executable plan. Parsing builds a syntax tree, binding resolves names and types, rewriting converts expressions to equivalent logical forms, optimization chooses physical operators and execution runs the plan.

```mermaid
%%{init: {'flowchart': {'curve': 'step'}}}%%
flowchart TD
    A["SQL query"] --> B["Parse and bind"]
    B --> C["Logical algebra tree"]
    C --> D["Rewrite and estimate cardinality"]
    D --> E["Cost-based plan selection"]
    F[(Statistics and indexes)] --> D
    F --> E
    E --> G["Physical execution plan"]
    G --> H["Result"]
```

### 2.7.1 Evaluation of algebra expressions
Materialization computes an intermediate result and stores it before the next operator uses it. Pipelining passes tuples or batches directly between operators, reducing intermediate storage. Blocking operators such as a conventional full sort must consume substantial or all input before producing output. Iterator execution uses an open/next/close protocol; vectorized execution processes batches. A plan tree's leaves access base relations, internal nodes implement operations, and the root returns results.

For cost estimates, let $B_R$ be pages in R, $T_R$ be tuple count and M available buffer pages. A sequential scan reads approximately $B_R$ pages. An index lookup includes tree traversal and matching data-page reads. Selectivity is the fraction of rows satisfying a predicate; cardinality estimate is selectivity times input cardinality. Under uniform distribution, equality on attribute A with V distinct values estimates $T_R/V$ rows. Independence-based estimates can be wrong for correlated predicates or skewed data.

### 2.7.2 Query equivalence rules
These rules assume classical RA or SQL semantics where the transformation is valid. Selection cascade: $\sigma_{p\land q}(R)=\sigma_p(\sigma_q(R))$. Selection commutes: $\sigma_p(\sigma_q(R))=\sigma_q(\sigma_p(R))$. Projection cascade: $\pi_A(\pi_B(R))=\pi_A(R)$ when $A\subseteq B$. Inner joins commute and can be reassociated with predicates preserved. Cartesian product followed by selection can become a theta join. Push selections to a relation if its attributes suffice; push projections while retaining attributes needed for joins, filters and output.

Outer joins, aggregation, NULL, volatile expressions and duplicate-sensitive operations restrict transformations. For example, pushing a right-side WHERE predicate below a left join can alter unmatched-row behavior. Do not assume every inner-join rule extends to outer joins.

> [!example]- Rewrite a query to reduce intermediate results.
> Original: $\pi_{Name}(\sigma_{Dept='CSE'\land Marks\ge80}(Student\bowtie Enroll))$.
>
> Rewritten: $\pi_{Name}(\pi_{SID,Name}(\sigma_{Dept='CSE'}(Student))\bowtie\pi_{SID}(\sigma_{Marks\ge80}(Enroll)))$.
>
> Filter each input before joining and keep only the attributes required by the join and output. This is equivalent under classical set RA; the projection of Enroll to SID removes duplicates and would not generally preserve SQL bag multiplicities without DISTINCT.

### 2.7.3 Join strategies and I/O costs
Costs below count page reads/writes under simplified textbook assumptions, exclude final output writes, and assume M sufficiently large. Actual engines use different memory, caching and parallelism models.

| Algorithm | Approximate cost | Best fit |
|---|---|---|
| Tuple nested loop | $B_R+T_R B_S$ | Tiny outer relation or general predicate |
| Page nested loop | $B_R+B_R B_S$ | No index, limited memory |
| Block nested loop | $B_R+\lceil B_R/(M-2)\rceil B_S$ | Block buffering, any predicate |
| Index nested loop | $B_R+T_R c$ | Small outer input and usable inner index; c is lookup cost |
| Sort-merge | Sort R + sort S + merge reads | Equijoins, ordered inputs; can support some range joins |
| Grace hash join | $3(B_R+B_S)$ | Equijoin, partitioned inputs that fit build memory |

Hash join builds a hash table on one input (usually smaller) and probes with the other. It does not handle arbitrary inequalities as a normal hash join. If both sides already sorted on join key, merge can scan approximately $B_R+B_S$ pages, subject to repeated-key handling. In-memory hash join can also approach one scan of each input. Grace hash partitions both inputs to disk, then reads matching partitions; skew or insufficient memory can require further partitioning. Block nested loops choose an outer relation that minimizes cost, often the smaller one.

> [!example]- Compare join costs for R=100 pages, S=500 pages, M=22 buffer pages.
> Page nested-loop with R outer: 100+100×500=50,100 I/Os.
>
> Block nested-loop: outer capacity M−2=20 pages. 100+ceil(100/20)×500=2,600 I/Os. With S outer: 500+ceil(500/20)×100=3,000 I/Os.
>
> Grace hash under valid partition-fit assumptions: 3×(100+500)=1,800 I/Os. Choose a feasible hash join for equality, but not for an arbitrary inequality predicate. Costs omit output materialization.

### 2.7.4 External sorting
External merge sort handles data larger than memory. Initially sort chunks of M pages into runs: $r=\lceil B/M\rceil$. Merge up to M−1 runs per pass (one buffer reserved for output). Number of merge passes is $\lceil\log_{M-1} r\rceil$ for r≥1. Total read/write cost is $2B(1+\lceil\log_{M-1}r\rceil)$ if every pass, including final output, writes to disk. Pipelining the final output can save writes.

> [!example]- Sort 1,000 pages with 11 buffer pages.
> Initial runs = ceil(1000/11)=91. Fan-in=10. Merge passes=2 (91→10→1). Cost=2×1000×(1+2)=6,000 I/Os including writing final result. If the final output is pipelined instead, subtract 1,000 writes.

### 2.7.5 Query optimization algorithms
Heuristic optimization applies equivalence rules such as early selective filters, replacing cross products with joins and discarding unused attributes. Cost-based optimization estimates resource use for multiple physical plans. Estimates use table cardinalities, histograms, distinct counts, null fractions, indexes and estimated CPU/I/O costs.

For join ordering, a dynamic programming optimizer considers base-table access plans, then best plans for subsets of increasing size. A left-deep join tree joins an intermediate result with one base relation at each step; a bushy tree may join two intermediate results. A Selinger-style optimizer retains useful physical properties (e.g. sort order) because a slightly more expensive subplan can avoid later sorting. Exhaustive enumeration grows rapidly with relation count; large queries may use greedy heuristics, pruning, randomized search or other strategies.

A rule-based optimizer chooses plans using predefined rules without comprehensive cost comparisons. A cost-based optimizer is not guaranteed to find the true fastest plan: statistics can be stale or inaccurate, estimates may assume independent predicates, search is bounded and runtime conditions differ.

### 2.7.6 Practical execution plans and performance
Use the database's `EXPLAIN` or equivalent to inspect access paths, estimated rows and joins. Some engines provide actual execution metrics (`EXPLAIN ANALYZE` in PostgreSQL, for example); these forms execute the query, so be careful with write statements. Compare estimated and actual row counts, identify large intermediate results, unnecessary sorts, spills or repeated lookups. Avoid applying functions to indexed columns when a range predicate can express the same condition; e.g. a timestamp range often works better than `YEAR(created_at)=2025` unless a suitable expression index exists. This property is often called sargability.

Indexes are not always beneficial: reading a large fraction of a table through a noncovering index may be slower than a sequential scan. Maintain statistics, avoid unnecessary columns, and measure performance rather than relying on blanket rules such as "joins are always slow". See [[03 - Storage Strategies]] for index design.

---
## 2.8 Exam and Interview Revision
| High-value question | Answer cue |
|---|---|
| RA vs calculus? | Procedural operators vs declarative predicates; equivalent core expressive power |
| Natural join vs equijoin? | All shared names and merged columns vs specified equality condition |
| How to express universal quantification? | Division or double NOT EXISTS |
| WHERE vs HAVING? | Row filtering before grouping vs group filtering |
| Why can NOT IN fail? | NULL introduces UNKNOWN; use appropriately correlated NOT EXISTS |
| RANK vs DENSE_RANK vs ROW_NUMBER? | Gapped ranks, gapless ranks, unique sequence |
| How to find candidate keys? | Attribute closure and minimality; consider all candidate keys |
| 3NF vs BCNF? | 3NF allows prime RHS exception; BCNF requires superkey determinants |
| Lossless vs preservation? | Exact reconstruction vs local FD enforcement |
| What is a minimal cover? | Equivalent singleton RHS FDs without redundancy or extraneous LHS attributes |
| How does query optimizer choose joins? | Cost, cardinality estimates, indexes, memory, join predicate |
| Why might a query ignore an index? | Low selectivity, lookup cost, stale stats, non-sargable predicate or cheaper scan |

For normalization problems, always identify candidate keys and prime attributes before checking normal forms; then show decompositions and prove losslessness/preservation. For SQL interviews, practice joins with duplicates and NULL, group-wise ranking, anti-joins, conditional aggregation and reading execution plans. For exam numericals, state buffer assumptions and whether result writes are counted.

## Related files
- [[01 - Data Communication]]
- [[02 - Data Link Layer and Medium Access]]
- [[03 - Network Layer]]
- [[04 - Transport Layer]]
- [[05 - Application Layer]]
- [[CN Syllabus]]
- [[01 - Database System Architecture]]
- [[03 - Storage Strategies]]
- [[04 - Transaction Processing]]
- [[05 - Database Security]]
- [[06 - Advanced Topics]]
- [[DBMS Syllabus]]
- [[Semester 6]]
- [[RM Syllabus]]
