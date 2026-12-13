---
subject: Database Management System
Studied: false
revised: 0
Weightage:
Comments:
Links:
---

# Advanced Topics
## 6.1 Object-Oriented Databases
An object-oriented database management system (OODBMS) persists objects according to an object-oriented data model. Instead of representing every object as a collection of scalar relational tuples, it can preserve complex structures, identity, associations and class definitions. It is useful conceptually for domains with deeply connected objects, such as engineering models, scientific data and complex design artifacts.

### 6.1.1 Object-oriented database concepts
Object identity (OID) is an identifier that distinguishes an object independently of its attribute values. Two objects can have identical state but different identities. References associate objects directly through identity rather than relying exclusively on application-defined key values. Persistence means an object survives the termination of the program that created it.

Encapsulation groups state and behavior and exposes an interface. A class defines the structure and behavior of a family of objects; inheritance allows a subclass to reuse or extend a parent class; polymorphism allows an operation to dispatch to behavior appropriate to an object's actual type. Complex objects can contain collections, nested objects and references to other objects. Persistence mechanisms may preserve these relationships across program executions.

```mermaid
classDiagram
    class Person {
        +String name
        +String email
    }
    class Student {
        +int rollNo
        +getCourses()
    }
    class Course {
        +String title
        +int credits
    }
    Person <|-- Student
    Student "0..*" -- "0..*" Course : enrolls
```

An OODBMS must still provide database services: persistent storage, query execution, integrity, concurrency control, recovery and authorization. Merely serializing application objects into files does not provide the full capabilities of an OODBMS.

### 6.1.2 Object definition and querying
The historical ODMG object database standards describe object models, Object Definition Language (ODL), Object Query Language (OQL) and programming-language bindings. ODL describes types, attributes and relationships; OQL provides declarative querying of objects and collections. OQL-like illustration:

```text
SELECT s.name
FROM Students s
WHERE s.department.name = "CSE"
```

The path expression navigates a relationship from a student to their department. Exact query syntax and persistence behavior depend on the actual system. Navigation can reduce the need to explicitly express relational joins, but it does not eliminate the cost of retrieving related data.

### 6.1.3 Advantages and limitations
OODBMSs can reduce object-relational impedance mismatch, preserve complex object graphs and support inheritance and identity naturally. They can also avoid repeated conversion between object structures and relational rows. Limitations include less widespread tooling and expertise, weaker interoperability across systems, potentially difficult schema evolution and fewer universal query conventions compared with SQL ecosystems.

Object-relational impedance mismatch refers to differences between object-oriented programs and relational models: objects use references, inheritance, collections and identity, while relational data uses relations, keys and joins. An object-relational mapper (ORM) translates between application objects and relational storage. It does not turn the underlying relational DBMS into an OODBMS.

---
## 6.2 Object-Relational Databases
An object-relational DBMS (ORDBMS) extends a relational DBMS with object-like data types and related capabilities while preserving SQL, relations, constraints and relational querying. SQL:1999 (SQL3) introduced a number of object-relational features. Implementations vary; examples of extensions include structured types, arrays, user-defined functions, references and inheritance.

### 6.2.1 User-defined types and complex values
A user-defined type allows a database to represent domain-specific values more directly. PostgreSQL-style example:

```sql
CREATE TYPE postal_address AS (
    street VARCHAR(100),
    city VARCHAR(50),
    postal_code VARCHAR(12)
);
CREATE TABLE Customer (
    CustomerID INTEGER PRIMARY KEY,
    Name VARCHAR(100),
    Address postal_address
);
SELECT Name, (Address).city FROM Customer;
```

Other extensions may include arrays, spatial types, JSON, custom operators and functions. A structured value is convenient when its components form a coherent domain concept. However, independently referenced or frequently joined entities may still be better represented as separate relations with foreign keys. Nested values can complicate constraints, updates and indexing. A system supporting JSON is not necessarily a full OODBMS or a complete implementation of the SQL object model.

### 6.2.2 Compare relational, object-oriented and object-relational databases
| Feature | RDBMS (classical) | OODBMS | ORDBMS |
|---|---|---|---|
| Fundamental representation | Relations and tuples | Persistent objects | Relations with extended types |
| Identity | Candidate/primary keys | Object identifiers | Keys plus optional object-like references |
| Associations | Foreign keys and joins | Object references | Foreign keys, joins and supported references |
| Querying | SQL / relational operations | Object query or navigation | Extended SQL |
| Inheritance | Modeled using relations | Native concept | Supported in some forms |
| Typical trade-off | Strong relational tooling | Natural complex object modeling | Extensibility while retaining relational ecosystem |

> [!example]- Should an online store store every Order as a single complex object?
> Not automatically. Orders and products have independent identities and relationships, and reporting commonly aggregates line items across orders. Relational `Order`, `OrderLine` and `Product` tables with foreign keys are a sensible default. A structured shipping address or immutable metadata could be represented as a complex type if the DBMS supports appropriate validation and indexing. Choose representation based on access patterns and integrity requirements, not on a claim that objects are always faster.

### 6.2.3 ORM and N+1 query problem
An ORM maps classes to tables, properties to columns and associations to keys. It may provide identity maps, change tracking and lazy or eager loading. Lazy loading can cause the N+1 query problem: one query retrieves N orders, then one additional query per order retrieves its items. For N=100, that means 101 queries rather than a small number of batched queries. A suitable join, eager-loading strategy or batched fetch can reduce round trips. A join can also duplicate parent values across many child rows, so measure memory and result size. An ORM does not eliminate the need to understand transactions, indexes, SQL and query plans.

---
## 6.3 Logical Databases and Deductive Databases
The term logical database is broad. Here it is interpreted in the database-theory sense of logic-based/deductive databases, which use facts, inference rules and declarative logical queries. In some product contexts, a logical database instead refers to a logical data organization or application abstraction; that product-specific meaning is distinct.

### 6.3.1 Facts, rules and queries
A deductive database extends explicitly stored facts with rules that derive additional facts. Datalog is a foundational rule-based query language related to logic programming. A rule has a head and a body; the head is true for variable bindings that make every body condition true. Predicates represent relations.

```prolog
parent(alice, bob).
parent(bob, carol).
parent(carol, dan).

ancestor(X, Y) :- parent(X, Y).
ancestor(X, Y) :- parent(X, Z), ancestor(Z, Y).
```

The first three statements are facts. The first rule derives direct ancestry; the second recursively derives transitive ancestry. Constants such as `alice` are lowercase and variables such as `X` uppercase in this illustrative syntax. The extensional database (EDB) contains stored/base facts; the intensional database (IDB) contains predicates defined through rules.

### 6.3.2 Rule evaluation
Bottom-up evaluation repeatedly applies rules to known facts until no new facts are generated, reaching a least fixed point for positive finite Datalog. Naive evaluation may recompute existing results; semi-naive evaluation uses newly derived facts to reduce redundant derivations. Top-down evaluation starts from a query and attempts to prove it using relevant facts and rules. Recursive top-down implementations may require tabling/memoization to avoid repeated work or nontermination.

> [!example]- Derive the ancestor relation from the three parent facts above.
> First iteration (direct): (alice,bob), (bob,carol), (carol,dan).
>
> Next iteration: (alice,carol), (bob,dan).
>
> Next iteration: (alice,dan).
>
> No additional pairs can be derived, so the least fixed point contains six distinct ancestor tuples. Querying descendants of alice returns bob, carol and dan.

Negation requires care because recursive negative dependencies can make semantics ambiguous. Stratified negation separates predicates into layers such that negative dependencies refer to lower strata and do not occur within a recursive cycle. Under the closed-world assumption, facts not derivable from the database are treated as false for the intended query semantics; this differs from an open-world assumption where absence may mean unknown.

### 6.3.3 Logic-based querying vs SQL
Classical nonrecursive relational algebra cannot express general transitive closure. Recursive Datalog and recursive SQL CTEs can express reachability. Example (standard-like recursive SQL):

```sql
WITH RECURSIVE Ancestor(X, Y) AS (
    SELECT ParentID, ChildID FROM Parent
    UNION
    SELECT p.ParentID, a.Y
    FROM Parent p JOIN Ancestor a ON p.ChildID = a.X
)
SELECT X, Y FROM Ancestor;
```

`UNION` removes duplicate derived pairs in systems supporting this recursive form; a finite graph then yields finitely many pairs. Some engines require different recursive syntax or impose recursion restrictions. If a graph contains cycles, using `UNION ALL` without explicit cycle control may generate unbounded paths. Recursive SQL and Datalog are useful for dependency analysis, organizational hierarchies, knowledge representation and graph reachability.

---
## 6.4 Web Databases
A web database system exposes database-backed functionality through web applications or services. The database is normally behind an application/API tier rather than directly accessible to web browsers. The term describes a deployment and access architecture, not a distinct mandatory storage model.

### 6.4.1 Architecture and request lifecycle
```mermaid
%%{init: {'flowchart': {'curve': 'step'}}}%%
flowchart LR
    C["Browser / mobile app"] -->|HTTPS| A["Web server and API"]
    A --> V["Authentication and validation"]
    V --> P["Connection pool / data access"]
    P --> D[(Database)]
    V --> K[(Optional cache)]
```

An HTTP request reaches the API. The application authenticates the caller, checks authorization, validates data and uses a connection from a pool. The DBMS executes parameterized SQL within appropriate transaction boundaries. The application converts results into a response such as JSON or HTML and returns the connection to the pool. The HTTP request and database transaction are different concepts: do not leave a transaction open while waiting for a user to interact with a page.

A connection pool reuses established connections and limits database concurrency. Unbounded connections consume server resources and can reduce throughput. A pooled connection must not leak uncommitted transactions or session-specific authorization state to another request. Timeouts, cancellation and transaction cleanup matter.

### 6.4.2 Web data representation and caching
Relational systems may serve structured data through APIs; document databases commonly store JSON-like nested documents; search engines maintain structures optimized for text retrieval. XML and JSON are common interchange formats, not automatically database models. JSON storage can be appropriate for flexible metadata but should not replace relational constraints for well-defined relationships without a reason.

Caching reduces repeated expensive reads. In cache-aside, the application checks the cache, queries the database on a miss, then populates the cache. On writes, affected cache entries must be invalidated or updated appropriately. Time-to-live (TTL) bounds normal staleness but does not guarantee strong consistency. Cache stampedes occur when many requests simultaneously miss a popular key; coordination, jittered TTLs or request coalescing can help. Never treat a cache as authoritative unless its durability and consistency semantics are intentionally designed for that purpose.

### 6.4.3 Pagination and indexing
Offset pagination is simple, but large offsets can require scanning and discarding many rows. Concurrent inserts/deletes can shift pages. Keyset pagination uses the last returned ordering key as a cursor.

```sql
SELECT OrderID, CreatedAt FROM Orders
WHERE OrderID > 1000
ORDER BY OrderID
FETCH FIRST 20 ROWS ONLY;
```

This is keyset pagination for a unique increasing order key; some DBMSs use `LIMIT 20` or other syntax. For nonunique timestamps, use a deterministic tie-breaker, e.g. `(CreatedAt, OrderID)`, with a matching ordering predicate and index. Keyset pagination is efficient for sequential traversal but does not naturally support jumping to an arbitrary page number.

### 6.4.4 Web database security and reliability
Use parameterized queries, least-privilege database identities and authenticated tenant-scoped authorization (see [[05 - Database Security]]). Avoid exposing connection strings, raw SQL errors or sensitive result fields. Rate limits, request size limits and bounded query timeouts help protect resources. Transactions should be short, and retry logic should handle transient conflicts without duplicating externally visible effects. Idempotency keys and uniqueness constraints can help prevent duplicate operations when clients retry after uncertain network failures. Database changes and external messaging cannot generally be made atomic simply by placing an HTTP request inside a SQL transaction.

---
## 6.5 Distributed Databases
A distributed database is a logically related database whose data is stored across multiple network-connected sites, managed by a distributed DBMS (DDBMS). The system may present a unified logical database even though records, processing and copies are spread across machines. Distribution can improve locality, availability and horizontal capacity, but introduces network latency, partial failures and coordination problems.

### 6.5.1 Architecture, types and transparency
A homogeneous DDBMS uses compatible DBMS software/data models across sites. A heterogeneous DDBMS integrates sites with different DBMSs, schemas or models, often requiring gateways and mappings. A federated database integrates autonomous systems through a common access layer; local sites may retain control over their own data. Shared-nothing architecture gives each node its own CPU, memory and storage, communicating through a network. Shared-disk systems coordinate access to common storage; shared-memory systems share memory within a tightly coupled platform. These resource architectures are separate from logical fragmentation and replication choices.

Distribution transparency hides selected distribution details from users: location transparency hides where data resides, fragmentation transparency hides how a relation is partitioned, replication transparency hides how many copies exist, and transaction transparency aims to preserve transaction semantics across sites. Complete transparency is an ideal; real systems often expose distribution trade-offs in schema or query design.

### 6.5.2 Fragmentation and allocation
Horizontal fragmentation divides a relation by rows using selection predicates. Vertical fragmentation divides it by columns, retaining a key or tuple identifier for reconstruction. Mixed/hybrid fragmentation combines both. Correct fragmentation should satisfy completeness (every original data item represented), reconstruction (recover original relation) and suitable disjointness (horizontal fragments normally disjoint unless intended replication; vertical fragments share key attributes).

> [!example]- Fragment Student(SID,Name,Dept,CGPA) horizontally and vertically.
> Horizontal: S1=σ(Dept='CSE')(Student), S2=σ(Dept≠'CSE')(Student), assuming Dept is non-null. Reconstruct with S1∪S2. If Dept can be NULL, include an additional fragment or explicit predicate so no row is omitted.
>
> Vertical: S3=π(SID,Name,Dept)(Student), S4=π(SID,CGPA)(Student). Reconstruct via natural join on SID, assuming SID is unique. SID appears in both fragments deliberately.

Allocation chooses the sites that store fragments. Replication maintains multiple copies. Full replication stores all data at every relevant site; partial replication stores selected fragments at multiple sites; nonreplicated fragmentation keeps one copy per fragment. Sharding generally means horizontal partitioning across independently managed nodes. A table can be both sharded and replicated, with multiple replicas per shard.

### 6.5.3 Partitioning strategies
| Strategy | Method | Trade-off |
|---|---|---|
| Range | Assign ordered key intervals to shards | Efficient range queries; sequential keys can cause hotspots |
| Hash | Hash key to select shard | Often balances load; range queries may fan out |
| List/directory | Map explicit categories or tenants to shards | Flexible placement; directory and rebalancing overhead |
| Consistent hashing | Place keys and nodes on a logical hash ring | Limits remapping on membership changes; virtual nodes help balance |

A good shard key distributes both storage and request load while keeping frequently related operations local. A single very active tenant can overload a shard even if data sizes are balanced. Resharding moves data and updates routing, requiring careful consistency and operational coordination. Secondary indexes may be local to a shard or global across shards; a query without the shard key may require scatter-gather across many nodes.

```mermaid
%%{init: {'flowchart': {'curve': 'step'}}}%%
flowchart TD
    A["Client query"] --> B["Routing / coordinator"]
    B --> S1["Shard 1 leader"]
    B --> S2["Shard 2 leader"]
    S1 --> R1["Shard 1 replica"]
    S2 --> R2["Shard 2 replica"]
```

### 6.5.4 Replication and consistency
Leader-follower replication sends writes to a leader and propagates them to followers. Synchronous replication waits for specified acknowledgments before commit; asynchronous replication acknowledges before every follower catches up, reducing write latency but allowing lag and possible recent-write loss on certain failovers. Multi-leader replication accepts writes at multiple leaders and needs conflict handling. Leaderless designs may use quorum reads/writes and reconciliation.

Strong consistency can mean several things; in distributed-system interviews it often refers to linearizability, where each operation appears atomic at a point between invocation and response and respects real-time order. Eventual consistency means replicas converge if new updates cease and communication/reconciliation succeeds. Read-your-writes ensures a client sees its own completed writes; monotonic reads ensure its later reads do not move backward to an older observed state. Serializability concerns equivalence of transactions to a serial order, whereas linearizability is a real-time guarantee for operations. Strict serializability combines serializable transactions with real-time ordering.

> [!example]- Explain a stale read after an asynchronous write.
> A user updates their profile through the leader and receives a success response. Their next request reads from a follower that has not received the update. The old profile is returned. Possible mitigations include reading from the leader, session-aware routing, waiting for a replication position or using a stronger read consistency mode. Replication improves read scaling only when the application can tolerate or manage the chosen consistency guarantees.

### 6.5.5 CAP theorem and quorums
CAP states that when a network partition occurs, a distributed system cannot guarantee both linearizable consistency (C) and availability (A) for every request under the theorem's model. Partition tolerance (P) concerns operation despite communication failures. Availability here means every request to a nonfailing node eventually receives a non-error response satisfying the formal model, not merely a high uptime percentage. A CP-style choice may reject or wait on some operations to preserve consistency; an AP-style choice may serve requests with weaker consistency and later reconcile divergent state. CAP does not mean a system permanently chooses any two of three properties regardless of network conditions. Different operations can choose different trade-offs.

With N replicas, write quorum W and read quorum R, $R+W>N$ ensures read/write quorum intersection for fixed replica membership. $2W>N$ ensures two write quorums intersect. Intersection alone is not a complete linearizability guarantee: version ordering, concurrent writes, failure handling, membership and read/write protocols matter.

> [!example]- Choose quorum sizes with N=5 replicas.
> W=3, R=3 gives R+W=6>5 and 2W=6>5, so every read quorum intersects every write quorum and every pair of write quorums intersects. A quorum can be formed with two replicas unavailable, assuming the remaining three communicate. W=2, R=2 gives no guaranteed read/write intersection; the read could contact replicas that missed the write. This arithmetic does not by itself specify a correct consistency protocol.

PACELC extends the discussion: if a partition occurs (P), trade availability (A) against consistency (C); else (E), trade latency (L) against consistency (C). Even healthy networks have coordination costs.

### 6.5.6 Distributed transactions and two-phase commit (2PC)
A distributed transaction modifies data at multiple participants. Two-phase commit coordinates an atomic commit/abort decision across them.

```mermaid
%%{init: {'flowchart': {'curve': 'step'}}}%%
flowchart TD
    A["Coordinator sends PREPARE"] --> B["Participants log prepare and vote"]
    B --> C{All vote YES?}
    C -->|Yes| D["Coordinator durably records COMMIT"]
    C -->|No or timeout before decision| E["Coordinator records ABORT"]
    D --> F["Send COMMIT to participants"]
    E --> G["Send ABORT to participants"]
    F --> H["Participants finish and acknowledge"]
    G --> H
```

Phase 1 (prepare/vote): each participant determines whether it can commit, durably records prepared state before voting YES and retains necessary resources. If any participant votes NO, the coordinator may abort. Phase 2 (decision): the coordinator durably records the global decision and informs participants. Each participant commits or rolls back and acknowledges as appropriate.

A prepared participant that voted YES cannot safely decide to abort independently merely because the coordinator is unreachable: it may have already committed elsewhere. This is the blocking limitation of classic 2PC. Durable logs and coordinator recovery help resolve in-doubt transactions. Three-phase commit adds an intermediate phase under stronger timing/failure assumptions; it does not solve arbitrary asynchronous partition failures. Consensus protocols such as Raft/Paxos agree on replicated decisions/log entries; 2PC solves atomic commitment among transaction participants. They are related but not interchangeable. Consensus replication of coordinators can improve availability of the decision process.

2PC is different from 2PL: 2PC coordinates commit across sites; 2PL controls concurrent access and provides conflict serializability under its assumptions. Atomic distributed commit alone does not guarantee distributed serializability. Distributed locks, timestamps or other transaction protocols must address cross-site conflicts, and deadlock detection may need a global view of dependencies.

### 6.5.7 Distributed query processing
Distributed query optimization considers local processing plus network transfer cost. A query can push filters and projections to remote sites to reduce transferred data. Partition-wise joins execute locally when both relations are partitioned compatibly on the join key. Broadcast joins copy a small input to nodes holding a large input; repartition/shuffle joins redistribute rows by join key. A semijoin sends only needed join keys first to filter remote rows before transferring them, at the cost of extra communication steps.

> [!example]- Compare a full data transfer with a semijoin.
> Site A has 100 required customer IDs (8 bytes each). Site B has 1,000,000 orders of 100 bytes each, of which 500 match these customers. Sending all orders transfers about 100 MB (decimal). Sending the customer IDs to B costs 800 bytes, then returning 500 matching orders costs 50,000 bytes, totaling about 50.8 KB excluding protocol overhead. This can save network traffic, but assumes the relevant customer list is available and B can filter efficiently.

### 6.5.8 NoSQL and distributed application design
NoSQL is an umbrella term for database systems that do not primarily rely on the traditional relational model. It does not imply absence of transactions, SQL-like queries or schemas, nor does it guarantee better scalability than relational systems.

| Model | Data representation | Typical access pattern |
|---|---|---|
| Key-value | Key mapped to value | Direct lookup, sessions, caching |
| Document | Nested JSON-like documents | Retrieve/update aggregate objects |
| Wide-column | Partitioned rows with column families or flexible columns | Large sparse datasets and key-based access |
| Graph | Nodes and relationships | Relationship traversal and path queries |

Denormalization may place frequently read related values together, reducing cross-shard joins while introducing duplicate-data update obligations. Distributed systems may use sagas for long-running business workflows: each step is a local transaction and failures trigger compensating actions when feasible. A compensation is a business reversal, not necessarily an exact rollback; other users may already have observed earlier effects. A transactional outbox writes business data and an event record in one local transaction, then a relay publishes events. Delivery may be repeated, so consumers should be idempotent. These patterns supplement rather than universally replace atomic distributed transactions.

---
## 6.6 Data Warehousing
A data warehouse is a subject-oriented, integrated, time-variant and nonvolatile collection of data supporting analytical decision-making. Subject-oriented means organized around business subjects such as sales; integrated means data from multiple sources is reconciled into consistent formats; time-variant means historical context is retained; nonvolatile means primarily loaded and read rather than continuously overwritten by ordinary operational transactions (corrections and maintenance can still occur).

### 6.6.1 OLTP vs OLAP
Online transaction processing (OLTP) handles operational workloads such as orders, payments and registrations. Online analytical processing (OLAP) supports aggregations, trends and multidimensional analysis over large historical datasets.

| Feature | OLTP | OLAP |
|---|---|---|
| Workload | Many small concurrent reads/writes | Large scans, joins and aggregations |
| Data | Current operational state | Integrated historical data |
| Schema | Often normalized | Often dimensional/denormalized |
| Query example | Update one order | Revenue by region and quarter |
| Optimization | Low latency, transaction throughput | Analytical scan and aggregation performance |

Row-oriented storage groups attributes of a row together, which is often suitable for point lookups and writes. Columnar storage groups values of a column together, enabling analytical queries to read only required columns and exploit compression. Neither storage format is exclusive to OLTP or OLAP; hybrid systems exist.

### 6.6.2 Warehouse architecture and ETL/ELT
```mermaid
%%{init: {'flowchart': {'curve': 'step'}}}%%
flowchart LR
    A[(Operational databases)] --> E["Extract"]
    B["Files and external sources"] --> E
    E --> S["Staging"]
    S --> T["Clean, transform and integrate"]
    T --> W[(Data warehouse)]
    W --> M[(Data marts)]
    M --> O["OLAP / dashboards"]
    W --> D["Data mining"]
```

ETL extracts source data, transforms it (cleaning, standardization, deduplication, integration), then loads it into the warehouse. ELT extracts and loads raw data first, then transforms it using the target platform's compute capabilities. Change data capture (CDC) captures source changes incrementally, often from database logs. Pipelines require validation, lineage (where data came from and how it changed), monitoring and replay/retry strategies. A data mart serves a narrower subject or department. A data lake stores raw and processed data in varied formats, often on object storage; it needs governance and metadata. A lakehouse combines lake-style storage with warehouse-like management/query features; implementations vary.

### 6.6.3 Dimensional modeling
A fact table records measurable events at a specified grain (the meaning of one fact row). Dimension tables describe context such as product, date, customer or store. Define grain before selecting dimensions and measures to avoid double-counting. A fact can be additive across all relevant dimensions (sales amount), semi-additive across some but not others (account balance across customers but not time), or nonadditive (ratios and percentages).

```mermaid
erDiagram
    DATE_DIM ||--o{ SALES_FACT : date
    PRODUCT_DIM ||--o{ SALES_FACT : product
    STORE_DIM ||--o{ SALES_FACT : store
    DATE_DIM {
        int DateKey PK
        string Month
        int Year
    }
    PRODUCT_DIM {
        int ProductKey PK
        string Category
    }
    STORE_DIM {
        int StoreKey PK
        string Region
    }
    SALES_FACT {
        int SaleLineID PK
        int DateKey FK
        int ProductKey FK
        int StoreKey FK
        int Quantity
        decimal SalesAmount
    }
```

A star schema has a central fact table connected directly to relatively denormalized dimensions. A snowflake schema normalizes dimensions into subdimensions, e.g. Product→Category→Department, reducing some duplication but requiring additional joins. A fact constellation (galaxy schema) contains multiple fact tables sharing conformed dimensions. Shared dimension definitions enable consistent comparisons across business processes, provided measures are aggregated at compatible grains.

Slowly changing dimensions (SCDs) manage dimension attribute changes. Type 1 overwrites the old value (no history); Type 2 inserts a new dimension version with a surrogate key and effective dates/current flag (preserves history); Type 3 stores limited previous values in additional columns. For historical reports, fact rows should reference the correct dimension version according to the event's time and intended policy.

> [!example]- A customer moves from Kolkata to Bengaluru. How should the warehouse model the change?
> Type 1 overwrites the city; all historical facts joined to the dimension now report Bengaluru. Type 2 creates a new customer dimension version with a new surrogate key and effective date, so old sales can remain associated with Kolkata and new sales with Bengaluru. Type 3 can retain a current and previous city but does not maintain unlimited history. Choose according to reporting requirements.

### 6.6.4 OLAP operations and data cubes
A data cube represents measures across dimensions (e.g. product × region × time). A cuboid is a particular grouping/aggregation level. Roll-up aggregates to a higher hierarchy level (month→year); drill-down moves to finer detail (year→quarter→month); slice fixes one dimension value; dice selects a subcube with ranges or sets of dimension values; pivot changes the presentation orientation of dimensions.

ROLAP performs multidimensional analysis using relational storage and SQL. MOLAP stores multidimensional structures, often with precomputed aggregates. HOLAP combines approaches. Precomputation can accelerate repeated aggregate queries but consumes storage and refresh resources. For d dimensions, there are $2^d$ subsets of dimensions in the simplest grouping-cuboid lattice, including the grand total; hierarchies create additional possible levels. A cube need not physically materialize every grouping.

> [!example]- Write SQL to compute sales totals by region and year, plus subtotals.
> ```sql
> SELECT s.Region, d.Year, SUM(f.SalesAmount) AS Revenue
> FROM SalesFact f
> JOIN StoreDim s ON f.StoreKey = s.StoreKey
> JOIN DateDim d ON f.DateKey = d.DateKey
> GROUP BY ROLLUP (s.Region, d.Year);
> ```
> This standard-like syntax returns region-year groups, region totals and a grand total in supporting engines. `CUBE(Region,Year)` additionally yields year totals. `GROUPING()` can distinguish aggregate-generated NULLs from actual NULL dimension values. Syntax and support vary by DBMS.

---
## 6.7 Data Mining
Data mining discovers useful patterns, associations and predictive structures in data. It differs from a database query: a query retrieves information defined by known predicates, while mining seeks patterns or models not explicitly specified beforehand. A warehouse provides prepared historical data; mining uses data to infer patterns. Data mining is a component of knowledge discovery in databases (KDD), which also includes data selection, preprocessing, transformation and interpretation.

### 6.7.1 KDD process
```mermaid
%%{init: {'flowchart': {'curve': 'step'}}}%%
flowchart TD
    A["Select relevant data"] --> B["Clean and preprocess"]
    B --> C["Transform / feature preparation"]
    C --> D["Apply mining algorithm"]
    D --> E["Evaluate and interpret patterns"]
    E --> F["Deploy or report useful knowledge"]
    E -->|Refine| B
```

Data cleaning handles missing values, duplicates and errors. Integration combines sources. Transformation scales, encodes or aggregates attributes as required. The algorithm identifies patterns or models. Evaluation checks whether results generalize, are meaningful and support the intended decision. Use held-out data for predictive evaluation and avoid data leakage (using information unavailable at prediction time).

### 6.7.2 Major data mining tasks
| Task | Purpose | Example |
|---|---|---|
| Classification | Predict discrete labels | Spam/non-spam |
| Regression | Predict continuous values | Sales amount forecast |
| Clustering | Group similar observations without labels | Customer segments |
| Association rules | Find items/events that co-occur | Market basket analysis |
| Anomaly detection | Identify unusual patterns | Suspicious transaction detection |
| Sequential pattern mining | Find common ordered event sequences | Common navigation paths |

Classification and regression are commonly supervised tasks because training uses known target labels/values. Clustering and association mining are commonly unsupervised. Anomaly detection can use either paradigm depending on labels and methods. Algorithms include decision trees, k-nearest neighbors, logistic regression, k-means clustering and Apriori association mining. Model selection depends on data, task, validation and interpretability requirements.

### 6.7.3 Association rules and Apriori
An association rule $X\rightarrow Y$ relates disjoint itemsets X and Y. Support measures how frequently both appear; confidence estimates the conditional occurrence of Y given X; lift compares observed co-occurrence with what would be expected if X and Y were independent.

$$support(X\rightarrow Y)=\frac{count(X\cup Y)}{N}$$
$$confidence(X\rightarrow Y)=\frac{support(X\cup Y)}{support(X)}$$
$$lift(X\rightarrow Y)=\frac{confidence(X\rightarrow Y)}{support(Y)}$$

Lift above 1 indicates positive association relative to the baseline; lift equal to 1 indicates empirical independence for those itemsets; lift below 1 indicates negative association. High confidence alone can be misleading when Y is common. Association is not causation.

Apriori uses the downward-closure property: every subset of a frequent itemset must be frequent. Generate frequent 1-itemsets, join frequent k-itemsets to form candidate (k+1)-itemsets, prune candidates with infrequent subsets, count support, repeat until none remain, then generate rules satisfying minimum confidence. FP-growth is an alternative that compresses transactions into an FP-tree and mines patterns without the same explicit candidate-generation strategy.

> [!example]- Calculate support, confidence and lift for Bread→Milk.
> Transactions: T1={Bread,Milk}, T2={Bread,Butter}, T3={Bread,Milk,Butter}, T4={Milk}, T5={Bread,Milk}.
>
> Bread occurs 4/5; Milk occurs 4/5; both occur 3/5. Support=60%. Confidence=(3/5)/(4/5)=75%. Lift=0.75/0.8=0.9375. Although confidence is 75%, Milk is purchased in 80% of all transactions; this rule has lift below 1, not a positive association. With minimum support 60%, Bread and Milk are frequent, while Butter (2/5) is infrequent, so every candidate containing Butter can be pruned.

### 6.7.4 Classification and clustering basics
A decision tree recursively partitions examples using features to improve class purity; entropy $H(S)=-\sum_i p_i\log_2 p_i$ measures class uncertainty. Information gain is parent entropy minus weighted child entropy. A confusion matrix counts TP, FP, TN and FN; accuracy, precision, recall and F1 describe different aspects of prediction quality (see [[05 - Database Security]]). Accuracy alone is misleading for highly imbalanced targets.

K-means partitions points into k clusters by minimizing within-cluster squared distances to centroids. Initialize k centroids, assign each point to its nearest centroid, recompute each centroid as the mean of assigned points, repeat until convergence or a stopping criterion. It is sensitive to feature scales, initialization, outliers and the choice of k; it can converge to a local optimum. It favors roughly compact Euclidean clusters. Use multiple initializations and appropriate feature scaling; evaluate clusters against the actual task.

> [!example]- Perform one k-means iteration on points 1,2,8,9 with initial centroids 1 and 8.
> Assign 1 and 2 to the first centroid; 8 and 9 to the second. Recompute means: c1=(1+2)/2=1.5, c2=(8+9)/2=8.5. The next assignment is unchanged, so these clusters are stable. Within-cluster sum of squares = (1−1.5)²+(2−1.5)²+(8−8.5)²+(9−8.5)²=1.

Mining results can encode bias, reveal private patterns or overfit historical conditions. Validate on appropriate future/held-out data, use data minimization and authorized access, and monitor performance after deployment. A statistically strong association does not necessarily represent an actionable or fair decision rule.

---
## 6.8 Exam and Interview Revision
| Question | Answer cue |
|---|---|
| OODBMS vs ORDBMS? | Persistent objects vs relational foundation with complex types |
| Is ORM an object database? | No; mapping between objects and relational storage |
| What is a deductive database? | Facts plus rules deriving additional relations; Datalog |
| What is the N+1 query problem? | One initial query plus one per retrieved parent |
| Fragmentation vs replication? | Split logical data vs maintain multiple copies |
| Sharding vs replication? | Distribute partitions vs duplicate partitions |
| CAP theorem? | Under a partition, cannot guarantee linearizable consistency and availability together |
| 2PC vs 2PL? | Distributed atomic commit vs concurrency control |
| Why can 2PC block? | Prepared participant cannot independently choose an outcome |
| OLTP vs OLAP? | Operational transactions vs historical analytical processing |
| Star vs snowflake? | Denormalized dimensions vs normalized dimension hierarchies |
| What is fact-table grain? | Meaning of one fact row; determines valid measures and joins |
| ETL vs ELT? | Transform before loading vs after loading |
| Slice vs dice? | Fix one dimension vs select a subcube |
| Support, confidence, lift? | Co-occurrence frequency, conditional frequency, relative to baseline |
| Apriori principle? | Every subset of a frequent itemset must be frequent |

For exams, prioritize precise definitions, architecture diagrams, comparisons, fragmentation/reconstruction examples, 2PC, OLAP operations and association-rule numericals. For interviews, prioritize replication lag, sharding, consistency guarantees, transaction coordination, web database performance and dimensional grain. Do not conflate distributed availability with durability or NoSQL with lack of ACID support.

## Related files
- [[01 - Data Communication]]
- [[02 - Data Link Layer and Medium Access]]
- [[03 - Network Layer]]
- [[04 - Transport Layer]]
- [[05 - Application Layer]]
- [[CN Syllabus]]
- [[01 - Database System Architecture]]
- [[02 - Relational Query Languages and Database Design]]
- [[03 - Storage Strategies]]
- [[04 - Transaction Processing]]
- [[05 - Database Security]]
- [[DBMS Syllabus]]
- [[Semester 6]]
- [[RM Syllabus]]
