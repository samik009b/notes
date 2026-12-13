---
subject: Database Management System
Studied: false
revised: 0
Weightage:
Comments:
Links:
---

# Storage Strategies
## 3.1 Physical Storage and File Organization
A DBMS must locate records efficiently without reading every record for every query. The storage manager organizes data into files, pages and records; the buffer manager transfers pages between persistent storage and main memory. In textbook I/O models, a page or block is the unit of transfer. A record is the logical representation of a tuple within a page.

Storage access is much slower than CPU and memory access, particularly for random I/O on magnetic disks. SSDs reduce random-access latency but do not eliminate page reads, writes, caching and amplification costs. Consequently, database index structures are designed to minimize expensive page accesses, not merely the number of comparisons.

### 3.1.1 Records and pages
Fixed-length records have predictable offsets and simplify allocation. Variable-length records require offsets and lengths, and may store large values outside the main record. A slotted page commonly contains a page header, a slot directory and variable-length records. A record identifier (RID) may consist of a page number and slot number; records can move within a page without changing their slot identifier. Deletion creates free space that may be reclaimed through compaction or background maintenance.

For fixed-length unspanned records of size R bytes in blocks of size B bytes (ignoring headers), blocking factor $bfr=\lfloor B/R\rfloor$. For n records, number of blocks $b=\lceil n/bfr\rceil$. In a spanned organization a record can cross block boundaries, reducing unused space but potentially requiring multiple I/Os to retrieve one record.

> [!example]- Calculate the blocking factor and number of blocks for 10,000 records of 120 bytes in 4,096-byte blocks.
> Blocking factor = floor(4096/120)=34 records per block. Number of blocks = ceil(10000/34)=295. Each full block wastes 4096−34×120=16 bytes, excluding metadata. The final block is partially filled.

### 3.1.2 File organizations
| Organization | Strength | Limitation |
|---|---|---|
| Heap (unordered) | Cheap insertion, efficient full scan | Unindexed search may scan all pages |
| Sorted/sequential | Range queries and ordered scans | Insertion and reorganization overhead |
| Hash-organized | Fast equality lookup under good distribution | Poor support for ordered ranges |
| Clustered organization | Locality for rows with similar keys | Maintenance overhead and limited clustering choices |

A heap file is not a heap priority queue. It simply has no required logical order of records. A sorted file supports binary search over blocks if block-level organization permits random access. Insertions into sorted files may require overflow pages or reorganization. Indexes provide additional access paths independent of a heap's physical row order.

### 3.1.3 Buffer management
The buffer pool keeps frequently accessed pages in RAM. A buffer hit avoids a storage read; on a miss, the DBMS reads the requested page and may evict an unpinned page. A dirty page has been modified since it was read or last flushed. Pinned pages cannot be evicted while in use. Replacement approaches include LRU-like policies and clock algorithms, often adapted to avoid large scans evicting useful pages.

A latch protects in-memory structures during short operations; a transaction lock protects logical data and isolation over longer durations. A latch and transaction lock solve different problems. Dirty-page flushing must respect write-ahead logging to preserve recovery guarantees (see [[04 - Transaction Processing]]).

---
## 3.2 Indexing
An index is an auxiliary access structure that maps search-key values to records, record identifiers or data pages. A search key need not be unique and is not necessarily a candidate key. An index accelerates certain lookups, joins, ordering and grouping, but occupies storage and adds maintenance work for INSERT, UPDATE and DELETE.

### 3.2.1 Primary, clustering and secondary indexes
Classical textbook terminology differs from product terminology.

A primary index is built on the ordering key of a sorted data file, where that ordering field is unique. It can be sparse because records are physically ordered by the key. A clustering index is built on an ordering non-key field, grouping records with the same value; it may point to the first block or group of records for a value. A secondary index uses a field that does not determine the file's physical order, and may reference multiple records for duplicate values.

In commercial DBMS terminology, a clustered index commonly determines the table's storage organization by its index key (often with rows stored at B+ tree leaves). A nonclustered index is a separate access structure. A table can have only one primary physical clustering order at a time, but many secondary indexes. A primary-key constraint and a clustered index are not equivalent concepts; implementation choices vary across engines.

### 3.2.2 Dense and sparse indexes
A dense index contains an entry for every search-key value (or one per record, depending on representation). For duplicates, an entry may contain a list of record pointers. A sparse index contains entries for only some search keys, often the first key in each data block. To retrieve a key, find the largest indexed value not greater than the target, then search the corresponding sorted data block(s). A sparse index generally requires data ordered by the search key.

```mermaid
%%{init: {'flowchart': {'curve': 'step'}}}%%
flowchart LR
    I1["10 → page 1"] --> P1["10, 12, 17"]
    I2["20 → page 2"] --> P2["20, 23, 25"]
    I3["30 → page 3"] --> P3["30, 35, 39"]
```

To find 23, select index key 20 and search page 2. A dense index could instead contain a direct entry for 23. Sparse indexes take less space but may require additional scanning and cannot arbitrarily replace secondary indexes on unordered data.

> [!example]- A sorted file contains 100,000 fixed records, 100 records per page. An index page holds 200 entries. Compare sparse and dense single-level indexes.
> Data pages=1000. A sparse index with one entry per data page has 1000 entries and ceil(1000/200)=5 pages. A dense index with one entry per record has 100,000 entries and 500 pages. The sparse index is much smaller but relies on physical ordering. Pointer sizes, headers and duplicates are ignored.

### 3.2.3 Multilevel indexes
If an index is too large for memory, create an index over its ordered entries, then continue until the top level fits in one page. Multilevel indexes reduce search from scanning many index pages to following a few page pointers. A static multilevel index requires maintenance when keys are inserted or removed; balanced dynamic trees such as B-trees and B+ trees support efficient updates.

> [!example]- Estimate multilevel sparse-index size for a sorted file of 1,000,000 records, 100 records per data page and 100 index entries per page.
> Data pages=10,000. Level 1 indexes 10,000 data pages and requires 100 pages. Level 2 indexes those 100 pages and requires one root page. The point search uses up to two index-page reads and one data-page read, assuming no caching and one candidate page. Total index pages=101.

### 3.2.4 Composite, covering and unique indexes
A composite index is built over multiple attributes. A B-tree index on `(DeptID, CGPA)` orders first by department, then by CGPA inside each department. It is usually useful for predicates on DeptID alone, or on DeptID plus a CGPA equality/range. A predicate on CGPA alone often cannot use a conventional direct contiguous seek on this index; some engines can use skip scans or other techniques. This is the leftmost-prefix principle, not an absolute rule forbidding every use of a non-leading column.

A covering index contains all data needed by a query (search, join and returned columns), potentially avoiding extra table-page lookups. Whether a true index-only scan is possible can depend on visibility checks and engine implementation. Some products support included non-key columns. A unique index enforces uniqueness according to product-specific NULL rules; many DBMSs implement primary and unique constraints with indexes. Indexing a foreign-key column can improve joins and checks on referenced-row changes but is not automatically done by every engine.

```sql
CREATE INDEX ix_student_dept_cgpa ON Student(DeptID, CGPA);
SELECT CGPA FROM Student
WHERE DeptID = 10 AND CGPA >= 8.0
ORDER BY CGPA;
```

The query can seek the department group, scan qualifying CGPA values in order, and potentially return results entirely from the index. The optimizer still compares alternatives.

### 3.2.5 Index selection and trade-offs
Selectivity for a predicate is the fraction of rows that match. A rare value has low matching selectivity and often benefits from an index. A column with many distinct values can be a good candidate, but distribution matters. A boolean column may be poor for a common value yet useful for a rare state or a partial index.

Consider frequently filtered and joined columns, sort requirements, query frequency and write rate. Do not index every column: maintaining overlapping indexes consumes storage, cache and write throughput. Composite order should reflect equality/range predicates and ordering requirements. A low-cardinality bitmap index can be useful in read-heavy analytical systems, but bitmap update concurrency and product support differ. Expression indexes store computed expressions, and partial/filtered indexes contain only qualifying rows where supported.

A sequential scan may beat an index for a query selecting most rows, especially when scattered data-page lookups are expensive. Check execution plans instead of treating an index as a promise of faster queries.

---
## 3.3 B-Trees
A B-tree is a height-balanced multiway search tree. Each node stores sorted search keys and child pointers, and all leaves occur at the same depth. Traditional B-trees may store record references in internal and leaf nodes. Because a database node can occupy a page and contain many keys, its fan-out is high and height is small even for large datasets.

### 3.3.1 Properties and order conventions
For this section, order m means maximum child pointers per node. A node with k keys has k+1 children if internal. Non-root internal nodes have at least $\lceil m/2\rceil$ children and at most m children; non-root nodes have at least $\lceil m/2\rceil-1$ keys and at most m−1. A nonleaf root has at least two children; a leaf root may hold fewer keys or be empty. Keys partition child ranges. Different textbooks use "order" for maximum keys or minimum degree t; check the exam definition before applying formulas.

Search compares a target against the node's sorted keys, returns the record reference if found, or follows the appropriate child pointer. Search, insertion and deletion have logarithmic height complexity, roughly $O(\log_m n)$ for high fan-out.

### 3.3.2 Insertion
Insert a new key into the appropriate leaf in sorted order. If the node exceeds maximum capacity, split it around a median key and promote that key to the parent. If the parent overflows, repeat upward. A root split creates a new root and increases the tree height by one. Some implementations split full nodes proactively during descent; the exact algorithm and order convention must be consistent.

> [!example]- Construct an order-3 B-tree by inserting 10,20,5,6,12,30,7,17.
> Maximum keys=2, minimum non-root keys=1. Insert 10 and 20 → `[10,20]`. Insert 5 → `[5,10,20]` overflows; promote 10, children `[5]`, `[20]`.
>
> Insert 6 → left `[5,6]`. Insert 12 → right `[12,20]`. Insert 30 → right overflows, promote 20; root `[10,20]`, children `[5,6]`, `[12]`, `[30]`.
>
> Insert 7 → left overflows, promote 6; root `[6,10,20]` overflows. Promote 10 to a new root, with internal children `[6]` and `[20]`. Insert 17 into leaf `[12]`.
>
> ```mermaid
> %%{init: {'flowchart': {'curve': 'step'}}}%%
> flowchart TD
>     R["10"] --> A["6"]
>     R --> B["20"]
>     A --> C["5"]
>     A --> D["7"]
>     B --> E["12, 17"]
>     B --> F["30"]
> ```
> All leaves have equal depth, and every non-root node has one or two keys.

### 3.3.3 Deletion
If deleting a leaf key leaves sufficient occupancy, remove it directly. For an internal key, replace it with an appropriate predecessor/successor key and delete that key from its original subtree, or use an equivalent algorithm. If underflow occurs, borrow a key through the parent from an adjacent sibling that has spare capacity. If borrowing is impossible, merge with a sibling and a separating parent key. Parent underflow may propagate upward. An empty internal root with one child is replaced by that child, decreasing height.

> [!example]- Delete 7 from the order-3 B-tree with root `[10,20]` and children `[5,7]`, `[12]`, `[30]`, then delete 5.
> Delete 7: left leaf becomes `[5]`, valid. Delete 5: left leaf becomes empty, and its adjacent sibling `[12]` has only the minimum number of keys. Merge the empty leaf, separator 10 and sibling `[12]` into `[10,12]`. Root becomes `[20]`, with children `[10,12]` and `[30]`. The resulting tree remains balanced.

---
## 3.4 B+ Trees
A B+ tree is a balanced multiway index in which internal nodes contain routing keys and child pointers, while record references or actual data records are stored at leaves. Leaves are usually linked in search-key order. Internal separator keys may duplicate leaf keys. A lookup descends to a leaf even if it encounters a matching separator in an internal node.

```mermaid
%%{init: {'flowchart': {'curve': 'step'}}}%%
flowchart TD
    R["20 | 40"] --> A["5, 10, 15"]
    R --> B["20, 25, 30"]
    R --> C["40, 45, 50"]
    A -. next leaf .-> B
    B -. next leaf .-> C
```

Using the convention that a separator is the minimum key of its right child, values smaller than 20 go left, values at least 20 but smaller than 40 go middle, and values at least 40 go right. Once the first matching leaf is found, linked leaves support efficient range scanning. For duplicates, engines may store multiple entries, posting lists or append a record identifier to make the index order unique.

### 3.4.1 B+ tree node capacities
Use separate capacities for internal nodes and leaves. With page size B, key size K and child pointer size P, a node with p child pointers and p−1 separator keys fits if $pP+(p-1)K\le B$. Thus maximum internal fan-out $p=\lfloor(B+K)/(P+K)\rfloor$ if headers are ignored. For leaf entries with record-pointer size Pr and one next-leaf pointer Pl, capacity is $\lfloor(B-P_l)/(K+P_r)\rfloor$. Real pages have headers, slots, variable key sizes and compression, reducing or changing capacity.

> [!example]- Compute internal fan-out and leaf capacity for 4,096-byte pages, 16-byte keys, 8-byte child and record pointers, and an 8-byte leaf link.
> Internal p=floor((4096+16)/(8+16))=171. Verify 171×8+170×16=4088 bytes. Leaf capacity=floor((4096−8)/(16+8))=170 entries. Assume no page metadata.
>
> For 1,000,000 entries at full capacity: leaves=ceil(1000000/170)=5883; first internal level=ceil(5883/171)=35; root=ceil(35/171)=1. A point lookup traverses three index levels (root, intermediate node, leaf), plus any separate data-page read. Actual occupancy may be lower than 100%.

### 3.4.2 Insertion and deletion
For insertion, descend to a leaf and insert the key. If the leaf overflows, split it into two valid leaves and copy the right leaf's minimum key into the parent. Unlike a traditional B-tree promotion, the copied separator remains in the leaf. Update leaf links. If an internal node overflows, split and promote an appropriate separator; propagate toward the root as necessary.

Deletion removes the leaf entry. If occupancy falls below the required minimum, redistribute entries with a sibling or merge compatible siblings. Update parent separator keys whenever routing boundaries change, including changes to a child's smallest key under a minimum-right convention. Internal underflow is handled by redistribution or merging; a redundant root may collapse. Some practical engines defer aggressive merging or use different occupancy policies.

> [!example]- Insert 5,10,15,20,25,30,35 into a B+ tree with at most 3 keys per leaf and 4 children per internal node.
> Insert 5,10,15 into the initial root leaf. Insert 20 → split `[5,10]` and `[15,20]`, copy 15 into new root. Insert 25 into right leaf `[15,20,25]`. Insert 30 → split it into `[15,20]` and `[25,30]`, copy 25 into root. Insert 35 → last leaf `[25,30,35]`.
>
> ```mermaid
> %%{init: {'flowchart': {'curve': 'step'}}}%%
> flowchart TD
>     R["15 | 25"] --> A["5, 10"]
>     R --> B["15, 20"]
>     R --> C["25, 30, 35"]
>     A -. next .-> B
>     B -. next .-> C
> ```
> For range 10–30, find the leaf containing 10 and follow next-leaf pointers until a value exceeds 30. Returned keys: 10,15,20,25,30.

### 3.4.3 B-tree vs B+ tree
| Feature | Traditional B-tree | B+ tree |
|---|---|---|
| Record references | Internal and leaf nodes | Leaves only |
| Point search | May end at internal node | Descends to leaf |
| Internal fan-out | Often lower because records/references occupy space | Usually higher |
| Range traversal | Tree traversal needed | Linked leaf scan |
| Separator key duplication | Generally absent | Common between internal nodes and leaves |

Database products often call their B+ tree-like index a "B-tree index". For college exams distinguish the two abstract structures; for interviews do not assume a product's name exactly matches the textbook representation.

---
## 3.5 Hashing
Hashing maps a search key k to a bucket using a hash function h(k). A bucket holds entries or references; a collision occurs when distinct keys map to the same bucket. A useful hash function distributes common keys approximately uniformly and can be evaluated efficiently. Equality lookup is fast on average under good distribution and controlled occupancy, but hashing does not preserve key order.

### 3.5.1 Static hashing
The number of primary buckets is fixed. For example $h(k)=k\bmod 7$ maps integer keys to seven buckets. If a bucket fills, overflow pages or another collision resolution mechanism is required. Separate chaining links overflow entries/pages; open addressing probes alternative locations in a hash table, e.g. linear probing, quadratic probing or double hashing. Disk-based DBMS hashing commonly uses bucket pages and overflow chains rather than an in-memory probing layout.

The load factor is $\alpha=n/(b\cdot c)$ for n entries, b buckets and capacity c per bucket. High occupancy or skew increases collision and overflow cost. Static hashing may require expensive reorganization as the data grows or shrinks.

> [!example]- Hash keys 10,17,24,5,12 using h(k)=k mod 7, capacity 2 per bucket.
> Bucket 3 receives 10,17,24: two primary entries and one overflow entry. Bucket 5 receives 5,12. Other buckets are empty. A lookup for 24 computes bucket 3 and must follow its overflow if it is not in the primary page. Average load is 5/(7×2)=0.357, yet one bucket overflows because distribution is uneven.

### 3.5.2 Extendible hashing
Extendible hashing uses a directory with $2^d$ entries, where d is the global depth. A directory entry points to a bucket, and each bucket has local depth l≤d. This example uses the least significant bits of the hash value; some textbooks use most significant bits instead. Multiple directory entries can reference the same bucket when its local depth is less than global depth.

On insertion, use d hash bits to locate a bucket. If full and local depth is smaller than global depth, split that bucket, increase its local depth by one, update affected directory pointers and redistribute entries. If local depth equals global depth, first double the directory and increase global depth by one, then split. Repeat if still overflowing. On deletion, compatible buddy buckets may merge if combined entries fit and local depths agree. A directory can shrink when no bucket requires the current global depth.

> [!example]- Insert keys 0,2,4,1,3 into extendible hashing with identity hash, global depth 1 and bucket capacity 2.
> Initially directory 0→B0, 1→B1; both local depth 1. Insert 0 and 2 into B0. Insert 4 overflows B0. Since local depth=global depth=1, double the directory to depth 2 and split B0: keys ending 00 go to bucket `[0,4]`, keys ending 10 go to `[2]`. Both have local depth 2. Entries 01 and 11 still share B1 of local depth 1. Insert 1 and 3 into B1.
>
> ```mermaid
> %%{init: {'flowchart': {'curve': 'step'}}}%%
> flowchart LR
>     D0["00"] --> A["0,4; local depth 2"]
>     D1["01"] --> B["1,3; local depth 1"]
>     D2["10"] --> C["2; local depth 2"]
>     D3["11"] --> B
> ```
> Global depth=2. There are four directory entries but only three physical buckets. Lookup 3 uses binary suffix 11 and reaches B1.

Extendible hashing avoids reorganizing every bucket on ordinary growth, but the directory can become large and many identical hash values can still overflow a bucket. Good distribution remains necessary.

### 3.5.3 Linear hashing
Linear hashing grows a file gradually without a full directory. Maintain a level i and split pointer s. For initial bucket count N, use $h_i(k)=k\bmod(N2^i)$ and $h_{i+1}(k)=k\bmod(N2^{i+1})$. Compute b=h_i(k); if b<s, recompute with h_{i+1}. When a split is triggered (e.g. by load factor or overflow policy), split bucket s, create bucket $s+N2^i$, redistribute using h_{i+1}, then increment s. When s reaches $N2^i$, reset s to zero and increase i.

> [!example]- Linear hashing starts with N=2, i=0, s=0, capacity 2. Insert 0,2,4 and trigger one split on overflow.
> h0(k)=k mod 2. All three keys initially reach bucket 0. Split bucket s=0, create bucket 2 and redistribute using h1(k)=k mod 4. Bucket 0 gets `[0,4]`; bucket 2 gets `[2]`; bucket 1 is empty. Increment s to 1. Now search for 6 computes h0(6)=0<s, so use h1(6)=2. A subsequent split targets bucket 1, even if the overflow triggering it occurs elsewhere.

### 3.5.4 Hash index vs B+ tree index
| Property | Hash | B+ tree |
|---|---|---|
| Equality | Expected constant bucket access plus overflow | Logarithmic tree descent |
| Range queries | Usually full bucket scan | Efficient ordered leaf scan |
| Ordered results | No inherent order | Can provide index ordering |
| Prefix lookup | Generally unsupported for composite hash keys | Often possible with suitable leading columns |
| Growth | Static overflow or dynamic splitting | Node splits and merges |
| Skew effects | Long chains or uneven buckets | Duplicate-key handling, hotspots and page occupancy |

A hash index and hash join are distinct: an index is maintained as a persistent access path; a hash join may build a temporary hash table for one query. Do not assume an index is necessary for the optimizer to use a hash join.

---
## 3.6 Exam and Interview Revision
| Question | Answer cue |
|---|---|
| Why B+ trees in DBMS? | High fan-out, low I/O height, balanced updates and ordered leaves |
| Dense vs sparse index? | Every key/record vs selected entries; sparse relies on ordering |
| Clustered vs nonclustered? | Storage organization vs separate lookup structure; product terminology varies |
| How many clustered orders? | One physical ordering at a time |
| Does an index speed every query? | No; selectivity, lookup cost, write overhead and query shape matter |
| What is a covering index? | All necessary query values in index; may avoid table lookups |
| What is the leftmost prefix rule? | Leading columns govern contiguous seeks in composite ordered indexes |
| Extendible vs linear hashing? | Directory and local/global depth vs incremental splitting with level/pointer |
| Why not hash indexes for ranges? | Hash values do not preserve search-key order |
| B+ tree deletion steps? | Remove, redistribute/merge, update separators, collapse root if needed |

For tree construction problems, state the order and occupancy convention, show every split or merge and maintain equal leaf depth. For storage numericals, include pointer sizes and whether headers are ignored. For interviews, distinguish theoretical complexity from page I/O and real access patterns.

## Related files
- [[01 - Data Communication]]
- [[02 - Data Link Layer and Medium Access]]
- [[03 - Network Layer]]
- [[04 - Transport Layer]]
- [[05 - Application Layer]]
- [[CN Syllabus]]
- [[01 - Database System Architecture]]
- [[02 - Relational Query Languages and Database Design]]
- [[04 - Transaction Processing]]
- [[05 - Database Security]]
- [[06 - Advanced Topics]]
- [[DBMS Syllabus]]
- [[Semester 6]]
- [[RM Syllabus]]
