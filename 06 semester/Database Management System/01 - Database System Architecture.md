---
subject: Database Management System
Studied: false
revised: 0
Weightage:
Comments:
Links:
---

# Database System Architecture
## 1.1 Database Fundamentals
A database is an organized collection of related data that can be stored, retrieved and modified systematically. A database management system (DBMS) is software that provides an interface for defining, accessing, protecting and managing that data. A database system comprises the database, DBMS, applications, users, hardware and associated procedures.

A relational DBMS (RDBMS) represents data primarily as relations and enforces relational constraints. PostgreSQL, MySQL, Oracle Database, IBM Db2 and Microsoft SQL Server are examples. A DBMS need not be relational: it may use a hierarchical, network, document, graph or other data model.

### 1.1.1 File system vs DBMS
| Aspect | Traditional file system | DBMS |
|---|---|---|
| Data redundancy | Often independently duplicated | Controlled through schema and design |
| Consistency | Application responsibility | Constraints and transactions assist |
| Concurrent access | Custom synchronization | Concurrency control mechanisms |
| Querying | Application-specific code | Query languages and optimizers |
| Recovery | Custom backup and recovery | Logging, recovery and backup facilities |
| Security | File or application level | Fine-grained privileges and access policies |
| Overhead | Often low for simple tasks | Additional processing and administrative cost |

A DBMS does not eliminate every duplicate or guarantee correctness of every business rule automatically. The schema, transaction boundaries and application must be designed correctly. Simple configuration files, logs or small immutable datasets may not require a full DBMS.

### 1.1.2 Database users
A database administrator (DBA) manages security, backup, recovery, configuration, capacity and operational performance. Database designers define entities, relationships and constraints. Application developers implement business logic and queries. End users access the system through applications or direct queries. Analysts may use SQL or reporting tools without modifying the underlying schema.

### 1.1.3 Schema, instance and metadata
A schema is the relatively stable description of database structure: tables, columns, domains, relationships and constraints. A database instance (in relational theory) is the actual data at a specific point in time. Metadata is data about data, such as column types, index definitions and permissions, maintained in the system catalog or data dictionary.

> [!example]- Distinguish schema from instance using a student database.
> `STUDENT(StudentID, Name, Department)` is a schema. The rows `(101, 'Asha', 'CSE')` and `(102, 'Ravi', 'ECE')` form one possible instance. Inserting a third student changes the instance but not the schema. Adding an `Email` column changes the schema.

In product terminology, an instance may also mean a running DBMS server or a set of database processes and memory structures. Do not confuse that usage with the relational-theory definition.

---
## 1.2 Database System Architecture
### 1.2.1 Data abstraction and ANSI/SPARC architecture
Data abstraction hides unnecessary implementation details and exposes the information required at each level. The three-schema architecture separates external, conceptual and internal representations of the same database.

```mermaid
%%{init: {'flowchart': {'curve': 'step'}}}%%
flowchart TD
    U1["Student portal view"] --> E["External level"]
    U2["Faculty portal view"] --> E
    U3["Accounts view"] --> E
    E -->|External conceptual mapping| C["Conceptual schema"]
    C -->|Conceptual internal mapping| I["Internal schema"]
    I --> P[(Physical storage)]
```

| Level | Description | Example |
|---|---|---|
| External / view | User-specific logical representation | A student sees grades but not payroll |
| Conceptual / logical | Global logical database structure | Student, Course and Enrollment relations |
| Internal / physical | Storage organization and access paths | Pages, record layouts, B+ trees, file placement |

The external level supports multiple perspectives and helps restrict unnecessary data exposure. The conceptual schema defines relationships and integrity rules independently of storage details. The internal schema describes how the DBMS stores and retrieves records. Mappings translate requests between levels.

### 1.2.2 Data independence
Data independence is the ability to change a schema at one level without requiring corresponding changes at the next higher level.

Physical data independence allows changes to the internal schema without changing the conceptual or external schema. For example, adding an index, changing page organization or moving data to a different storage device should not require rewriting the logical query.

Logical data independence allows changes to the conceptual schema without changing external views or applications that depend on those views. For example, splitting `Employee` into `Employee` and `EmployeeContact` can preserve an existing application-facing view through a join. Logical independence is generally harder because applications often rely on the structure and semantics of the logical schema.

| Physical independence | Logical independence |
|---|---|
| Internal schema changes | Conceptual schema changes |
| Protects logical schema from storage details | Protects external schemas from logical changes |
| Example: add a B+ tree index | Example: reorganize tables while retaining a compatible view |

A change is independent only if the higher-level contract remains valid. Removing a field that an application needs is not automatically hidden by the architecture.

### 1.2.3 Functional components of a DBMS
```mermaid
%%{init: {'flowchart': {'curve': 'step'}}}%%
flowchart TD
    A["Application or SQL client"] --> B["Parser and semantic analyzer"]
    B --> C["Query optimizer"]
    C --> D["Execution engine"]
    D --> E["Storage manager"]
    D --> F["Transaction manager"]
    F --> G["Concurrency and recovery"]
    E --> H["Buffer and file managers"]
    H --> I[(Data and index pages)]
    G --> J[(Transaction log)]
    K[(Catalog and statistics)] --> B
    K --> C
```

The query processor validates statements, resolves table and column names, checks types and privileges, and converts a query into an executable plan. The optimizer selects a plan from alternatives using logical equivalences, cost estimates and statistics. The execution engine implements operators such as scans, joins, sorting and aggregation.

The storage manager mediates between logical records and storage pages. Its buffer manager caches pages in memory, while the file or disk-space manager handles allocation and access. The transaction manager coordinates atomicity and isolation; concurrency control regulates overlapping operations, and the recovery manager uses logs and other mechanisms to restore a consistent state after failures. The authorization and integrity mechanisms enforce privileges and constraints. Exact component boundaries differ across engines.

### 1.2.4 Deployment architectures
The three-schema architecture describes abstraction, not the number of machines or application tiers.

| Architecture | Organization | Typical use |
|---|---|---|
| One-tier | User/application and DBMS on one system | Local development, embedded databases |
| Two-tier | Client communicates directly with database server | Desktop client-server application |
| Three-tier | Client communicates with application server, which accesses DBMS | Web applications and APIs |

```mermaid
%%{init: {'flowchart': {'curve': 'step'}}}%%
flowchart LR
    C["Browser or mobile client"] --> A["Application server / API"]
    A --> D[(Database server)]
```

The application tier centralizes validation, business logic, connection pooling and authorization. The database should generally not be exposed directly to arbitrary internet clients. Multi-tier architecture can improve maintainability and scalability but introduces network overhead and additional failure points.

Centralized databases are managed at one primary site. Distributed databases coordinate data across multiple sites or nodes. Client-server architecture is not automatically a distributed database: a remote client accessing one database server is still accessing a centralized database.

---
## 1.3 Database Languages
### 1.3.1 Data Definition Language (DDL)
DDL defines or modifies database objects and their structure. It includes `CREATE`, `ALTER`, `DROP` and commonly `TRUNCATE`. Some DBMSs execute certain DDL statements with implicit commits; others support transactional DDL. Do not claim that DDL can never be rolled back across all engines.

```sql
CREATE TABLE Department (
    DeptID INTEGER PRIMARY KEY,
    DeptName VARCHAR(80) NOT NULL UNIQUE
);
CREATE TABLE Student (
    StudentID INTEGER PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    DeptID INTEGER REFERENCES Department(DeptID),
    CGPA DECIMAL(4,2) CHECK (CGPA BETWEEN 0 AND 10)
);
ALTER TABLE Student ADD Email VARCHAR(200);
```

### 1.3.2 Data Manipulation Language (DML)
DML reads or modifies data. `INSERT`, `UPDATE`, `DELETE` and `SELECT` are often grouped under DML in DBMS theory; some teaching conventions call `SELECT` Data Query Language (DQL) separately.

```sql
INSERT INTO Department VALUES (10, 'CSE');
INSERT INTO Student (StudentID, Name, DeptID, CGPA)
VALUES (101, 'Asha', 10, 8.50);
SELECT Name, CGPA FROM Student WHERE CGPA >= 8;
UPDATE Student SET CGPA = 8.75 WHERE StudentID = 101;
DELETE FROM Student WHERE StudentID = 101;
```

Procedural query languages specify the operations used to obtain a result (relational algebra is the classical example). Nonprocedural or declarative languages describe the desired result rather than a physical procedure (relational calculus and SQL are examples).

### 1.3.3 Other SQL command categories
DCL (Data Control Language) includes `GRANT` and `REVOKE`. TCL (Transaction Control Language) includes `COMMIT`, `ROLLBACK`, `SAVEPOINT` and transaction-start statements. These classifications are pedagogical categories rather than universally identical product taxonomies.

| Command | Effect |
|---|---|
| `DELETE FROM Student WHERE ...` | Removes matching rows; table remains |
| `TRUNCATE TABLE Student` | Removes all rows, typically by an optimized mechanism; restrictions vary |
| `DROP TABLE Student` | Removes table definition and its data |

Rollback support, triggers, identity resets, foreign-key restrictions and locking behavior for these commands vary by engine.

---
## 1.4 Data Models
A data model specifies structures for representing data, operations on those structures and rules that constrain valid states. A conceptual model describes domain concepts; a logical model describes how they are represented by the DBMS; a physical model describes implementation details.

### 1.4.1 Entity-relationship (ER) model
The ER model is a conceptual modeling technique. An entity is a distinguishable object, such as a student. An entity type describes a collection of similar entities, and an entity set is its collection of instances. An attribute describes a property. A relationship expresses an association among entities.

Attributes may be simple (Age), composite (Name consisting of FirstName and LastName), single-valued (DateOfBirth), multivalued (PhoneNumbers), stored (DateOfBirth) or derived (Age). A key attribute uniquely identifies an entity within its set. Derived values can be computed rather than stored if their computation is appropriate and efficient.

Common Chen notation: a rectangle represents an entity, a diamond a relationship, an oval an attribute, a double oval a multivalued attribute, a dashed oval a derived attribute, an underlined attribute a key, a double rectangle a weak entity and a double diamond an identifying relationship. A double connecting line represents total participation.

### 1.4.2 Cardinality and participation
Mapping cardinality gives the maximum number of related entities. Participation expresses whether association is mandatory (total) or optional (partial). In min-max notation `(0,N)` means optional many, `(1,1)` means exactly one and `(1,N)` means at least one.

| Cardinality | Example | Relational mapping |
|---|---|---|
| One-to-one (1:1) | Person and passport in a simplified model | Unique foreign key; nullable if optional |
| One-to-many (1:N) | Department and students | Foreign key on many side |
| Many-to-many (M:N) | Students and courses | Separate junction relation |

```mermaid
erDiagram
    DEPARTMENT ||--o{ STUDENT : contains
    STUDENT ||--o{ ENROLLMENT : makes
    COURSE ||--o{ ENROLLMENT : receives
    DEPARTMENT {
        int DeptID PK
        string DeptName
    }
    STUDENT {
        int StudentID PK
        string Name
        int DeptID FK
    }
    COURSE {
        int CourseID PK
        string Title
    }
    ENROLLMENT {
        int StudentID PK, FK
        int CourseID PK, FK
        string Grade
    }
```

The diagram assumes that each student belongs to exactly one department, each enrollment references one student and one course, and a student takes a particular course at most once. If retakes are allowed, an attempt number or term must be included in the enrollment identifier.

The degree of a relationship is the number of participating entity types or roles: unary (employee supervises employee), binary (student enrolls in course) and ternary (supplier supplies a part to a project). A ternary relationship cannot always be replaced by three binary relationships without losing information about which combination occurred.

### 1.4.3 Strong and weak entities
A strong entity has its own sufficient key. A weak entity does not have a complete identifying key of its own and is identified by the owner's key plus a partial key (discriminator). For example, a dependent identified by `(EmployeeID, DependentName)` is modeled as weak if the name only distinguishes dependents within an employee. Weak entities participate totally in the identifying relationship.

Existence dependency alone does not necessarily make an entity weak; an entity with its own independent identifier may still have a mandatory foreign key.

### 1.4.4 Enhanced ER (EER) model
Specialization is a top-down division of a general entity into subtypes (Employee into Engineer and Manager). Generalization combines related entity types into a common supertype. Subtypes inherit attributes and relationships from their supertype. A specialization is disjoint if an entity can belong to at most one subtype, overlapping otherwise; total if every supertype instance belongs to a subtype, partial otherwise. Aggregation treats a relationship and its entities as a higher-level conceptual unit so it can participate in another relationship.

### 1.4.5 Mapping ER diagrams to relations
A strong entity becomes a table with a primary key. Flatten composite attributes into component columns. Map a multivalued attribute to a separate table containing the owner key and value. For a weak entity, combine owner key and partial key in its primary key. For a 1:N relationship place a foreign key on the N side; for M:N create a junction table with participating keys and relationship attributes. For 1:1 use a unique foreign key, preferably on a total-participation side where appropriate. For ternary relationships use a separate relation and choose the key based on actual cardinality constraints.

> [!example]- Map Student–Course enrollment with Grade and a multivalued student phone attribute.
> Relations:
> - `Student(StudentID PK, Name)`
> - `Course(CourseID PK, Title)`
> - `Enrollment(StudentID PK/FK, CourseID PK/FK, Grade)` with composite primary key `(StudentID, CourseID)`
> - `StudentPhone(StudentID PK/FK, Phone PK)` with composite primary key `(StudentID, Phone)`
>
> Grade belongs to Enrollment because it describes the student-course association, not the student or course independently.

### 1.4.6 Hierarchical and network models
The hierarchical model organizes records in a rooted tree; a child generally has one parent. It naturally supports one-to-many structures but many-to-many associations are awkward. The CODASYL-style network model uses record types connected by owner-member set relationships. A record can participate in several sets, allowing more complex relationships through explicit links. Applications navigate paths between records, often making access code dependent on the chosen structure.

The historical network database model is not synonymous with a modern graph DBMS. Both represent linked data but have different query models, constraints and implementation traditions.

### 1.4.7 Relational model
Introduced by E. F. Codd, the relational model represents data mathematically as relations. A relation schema names attributes and their domains. A relation instance is a set of tuples, each tuple associating attributes with values from their respective domains. In the classical model tuples are unique, ordering is irrelevant and attributes have single values from their domains.

| Term | Meaning |
|---|---|
| Relation | Table-like mathematical set of tuples |
| Tuple | Row |
| Attribute | Named column |
| Domain | Permissible values of an attribute |
| Degree / arity | Number of attributes |
| Cardinality | Number of tuples in an instance |

SQL tables and results differ from the pure model: SQL allows duplicate rows in many contexts, uses NULL and three-valued logic, and requires `ORDER BY` for a guaranteed presentation order. A primary key is good design but is not required for every SQL table.

### 1.4.8 Object-oriented data model
An object-oriented database represents persistent objects with object identity, state, methods, classes, inheritance, encapsulation and references. Complex nested objects can be represented without reducing every object to scalar relational rows. Object identity is distinct from equality of attribute values. An object-oriented DBMS manages persistence and querying of objects; an ORM merely maps application objects to relational storage and is not an object DBMS.

Object-relational databases retain the relational foundation while adding capabilities such as user-defined types, collections and structured values. See [[06 - Advanced Topics]] for a detailed comparison.

---
## 1.5 Keys and Integrity Constraints
### 1.5.1 Types of keys
A superkey is any attribute set that uniquely identifies tuples in every valid instance. A candidate key is a minimal superkey: no proper subset remains a superkey. A primary key is a selected candidate key; alternate keys are the remaining candidates. A composite key contains multiple attributes. A foreign key references a candidate/unique key or primary key of another (or the same) relation, according to the DBMS's constraint rules.

A natural key has domain meaning (e.g. a stable registration number); a surrogate key is generated solely for identification. Surrogates simplify references but do not replace business uniqueness rules. If emails must be unique, add a uniqueness constraint even when the table has a generated ID.

> [!example]- Identify keys for STUDENT(Roll, Email, Name, Dept) when Roll and Email are independently unique and non-null.
> Candidate keys: `{Roll}`, `{Email}`. Superkeys include `{Roll}`, `{Email}`, `{Roll, Name}`, `{Roll, Email}` and their supersets. If Roll is chosen as primary key, Email is an alternate key. `{Roll, Name}` is a superkey but not a candidate key because Name is unnecessary.

Uniqueness observed in sample data does not establish a candidate key; the uniqueness must hold for all valid states under the intended business rules.

### 1.5.2 Integrity constraints
Domain integrity limits attributes to appropriate values and types. Key constraints prohibit duplicate key values. Entity integrity requires primary-key attributes to be non-null. Referential integrity requires each non-null foreign-key reference to match an existing referenced key (subject to composite-key matching semantics). Semantic constraints capture business rules, e.g. an account balance must not fall below an allowed threshold.

```sql
CREATE TABLE Enrollment (
    StudentID INTEGER NOT NULL REFERENCES Student(StudentID),
    CourseID INTEGER NOT NULL REFERENCES Course(CourseID),
    Marks INTEGER CHECK (Marks BETWEEN 0 AND 100),
    PRIMARY KEY (StudentID, CourseID)
);
```

`NOT NULL` disallows missing values; `UNIQUE` constrains duplication, with NULL treatment varying by engine; `CHECK` enforces a row-level predicate and generally accepts UNKNOWN in SQL, so add `NOT NULL` when missing values are forbidden. Cross-row rules may require additional constraints, triggers or carefully designed transactions.

Foreign-key actions include `CASCADE`, `SET NULL`, `SET DEFAULT`, `RESTRICT` and `NO ACTION`, depending on product support. Cascading deletion can remove large sets of dependent rows, so use it only when ownership semantics justify it.

---
## 1.6 Data Manipulation Operations
Relational operations transform relations into relations. Selection filters tuples, projection selects attributes, union combines compatible relations, difference subtracts matching tuples, Cartesian product forms all pairs, and join combines related tuples. These operations underpin SQL and query optimization. Insertion adds a tuple, deletion removes it, and update replaces selected attribute values while maintaining constraints.

Consider `Student(StudentID, Name, DeptID)` and `Department(DeptID, DeptName)`. To retrieve CSE students, join on DeptID, select `DeptName = 'CSE'`, then project StudentID and Name. SQL expresses the same request declaratively:

```sql
SELECT s.StudentID, s.Name
FROM Student AS s
JOIN Department AS d ON d.DeptID = s.DeptID
WHERE d.DeptName = 'CSE';
```

Modifying operations can violate constraints: inserting an enrollment for a nonexistent student violates referential integrity, deleting a referenced department may be rejected or trigger a configured referential action, and updating a primary key to an existing value violates key uniqueness.

---
## 1.7 Exam and Interview Revision
| Question | Key answer points |
|---|---|
| Explain the three-schema architecture. | External, conceptual, internal levels, mappings and data independence |
| Physical vs logical independence? | Storage changes vs logical schema changes; higher-level contracts remain unchanged |
| Design an ER diagram. | Identify entities, keys, attributes, cardinality, participation and relationship attributes |
| Candidate key vs superkey? | Candidate key is a minimal superkey |
| Can a foreign key be NULL? | Yes unless prohibited by NOT NULL or key/other constraints |
| Primary key vs UNIQUE? | Primary key identifies rows and is non-null; multiple UNIQUE constraints possible; NULL behavior varies |
| How is a many-to-many relationship implemented? | Junction table with two foreign keys and a suitable uniqueness constraint |
| Does SQL guarantee row order? | No, without ORDER BY |
| DBMS vs RDBMS? | RDBMS is a DBMS based on relational structures and operations |
| Is a view always stored data? | Ordinary views store a query definition; materialized views store results |

For long-answer questions, draw the architecture or ER diagram, define every component and illustrate with one consistent database example. For interviews, focus on key minimality, correct relationship mapping, NULL semantics and why database-enforced constraints matter even when application validation exists.

## Related files
- [[01 - Data Communication]]
- [[02 - Data Link Layer and Medium Access]]
- [[03 - Network Layer]]
- [[04 - Transport Layer]]
- [[05 - Application Layer]]
- [[CN Syllabus]]
- [[02 - Relational Query Languages and Database Design]]
- [[03 - Storage Strategies]]
- [[04 - Transaction Processing]]
- [[05 - Database Security]]
- [[06 - Advanced Topics]]
- [[DBMS Syllabus]]
- [[Semester 6]]
- [[RM Syllabus]]
