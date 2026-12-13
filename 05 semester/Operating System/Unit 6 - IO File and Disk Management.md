# Unit 6 – I/O, File and Disk Management
## 6.1 I/O Hardware
Input/output (I/O) allows the processor and memory to exchange information with peripheral devices. The OS manages access to devices, coordinates concurrent requests, handles errors and provides uniform interfaces to applications.

Block devices (e.g. disks) transfer addressable blocks of data and generally support random access. Character devices (e.g. serial terminals) transfer streams of characters or bytes. Network interfaces exchange packets and do not necessarily fit either conventional category.

A device controller is hardware that operates a device and communicates with the CPU and memory. Its registers commonly include a data register, status register and command/control register. A device driver is software that understands the controller's interface and translates OS requests into hardware commands. Controllers connect through buses or interconnects.

Memory-mapped I/O assigns device registers addresses in the CPU's memory address space, accessible using appropriate load/store instructions. Port-mapped I/O uses a separate I/O address space and special instructions. Register accesses require correct ordering and device-specific semantics.

### 6.1.1 Programmed I/O, Interrupts and DMA
In programmed I/O with polling, the CPU issues a command, repeatedly reads the controller's status and transfers data itself when ready. The approach is simple but wastes CPU time when waiting for slow devices.

Interrupt-driven I/O allows the CPU to execute other work after issuing a command. The controller generates an interrupt when service is required. The CPU saves relevant execution state, invokes an interrupt handler, services or acknowledges the device and resumes execution. In ordinary interrupt-driven programmed I/O, CPU instructions still perform the data transfers.

Direct Memory Access (DMA) allows a controller or DMA engine to transfer data directly between a device and main memory without requiring CPU instructions for each transferred word. The CPU/driver configures the source, destination, length and direction, initiates DMA, and handles completion (often via an interrupt). DMA engines may support scatter-gather lists to transfer multiple noncontiguous buffers. Cache coherence, buffer lifetime and access permissions must be managed correctly.

```mermaid
%%{init: {"flowchart": {"curve": "step"}}}%%
flowchart LR
    A[CPU and driver] -->|Configure transfer| B[DMA engine]
    B <-->|Data transfer| C[Device controller]
    B <-->|Data transfer| D[Main memory]
    B -->|Completion interrupt| A
```

DMA modes include burst mode (transfer a burst before releasing the bus) and cycle stealing (interleave DMA bus accesses with CPU accesses). DMA improves CPU utilisation and throughput for large transfers but introduces setup overhead, memory bandwidth contention and hardware complexity. For very small transfers polling may be cheaper.

| Property | Polling | Interrupt-driven I/O | DMA |
|---|---|---|---|
| Waiting | CPU checks status | CPU notified by interrupt | CPU notified after transfer |
| Data transfer | CPU | CPU in ordinary programmed I/O | DMA engine |
| CPU overhead | High for long waits | Interrupt per service event | Low per large transfer |
| Typical use | Simple devices, short waits | Sporadic events | Disk, network and bulk transfers |

---
## 6.2 I/O Software
I/O software aims to achieve device independence, uniform naming, error handling, resource allocation and efficient transfer. Its layered organisation isolates hardware details from applications.

```mermaid
%%{init: {"flowchart": {"curve": "step"}}}%%
flowchart TD
    A[User-level I/O software] <--> B[Device-independent OS I/O]
    B <--> C[Device drivers]
    C <--> D[Interrupt handlers]
    D <--> E[Device hardware]
```

| Layer | Functions |
|---|---|
| User-level I/O | Library routines, formatted I/O and spooling services |
| Device-independent OS I/O | Uniform interfaces, naming, protection, buffering, allocation and common error handling |
| Device drivers | Translate generic requests into controller-specific commands, initialise hardware and manage requests |
| Interrupt handlers | Acknowledge interrupts, record completion, wake waiting tasks and defer expensive processing |
| Hardware | Perform actual device operations |

The layers are a conceptual model: actual drivers may directly access controller registers or configure DMA, and interrupts originate from hardware.

Buffering temporarily holds data to accommodate speed or transfer-size differences. Single buffering uses one intermediate buffer; double buffering permits one buffer to be processed while the other is filled. Caching keeps copies of frequently accessed data to avoid repeated slow operations. Spooling queues requests or data for a serially shared device (e.g. print jobs). These mechanisms can coexist but serve different purposes.

Blocking I/O waits until the requested operation can return; non-blocking I/O returns promptly even if data is unavailable. Asynchronous I/O allows a request to be submitted and completion delivered separately, while synchronous I/O returns according to its specified completion semantics. These distinctions are related but not identical.

---
## 6.3 Secondary Storage and Disk Structure
A traditional magnetic hard disk contains rotating platters with recording surfaces. Each surface has concentric tracks divided into sectors; a cylinder is the set of tracks at the same radial position across surfaces. Read/write heads move together to access the required cylinder. Modern drives expose logical block addresses (LBAs), hiding physical geometry and remapping details.

Disk access time consists of seek time (head movement), rotational latency (waiting for the desired sector), transfer time and controller/queue overhead. For rotation speed R RPM, average rotational latency is $30000/R$ milliseconds, assuming random arrival relative to angular position. Transfer time is data size divided by effective transfer rate. Scheduling seeks to reduce head movement and waiting time; SSDs have no mechanical seek or rotational latency, so their optimisation differs.

> [!example]- A 7200 RPM disk has average seek time 8 ms and transfers 64 KiB at 100 MiB/s. Estimate service time without queue/controller overhead.
> Average rotational latency = $30000/7200=4.167$ ms.
> Transfer time = $(64/102400)\times1000=0.625$ ms.
> Total = $8+4.167+0.625=12.792$ ms.

---
## 6.4 Disk Scheduling Algorithms
The OS schedules pending disk requests to improve throughput, average response time and fairness. For a sequence of head positions $h_0,h_1,\ldots,h_n$, total head movement is $\sum_{i=1}^{n}|h_i-h_{i-1}|$. Average movement per serviced request is total movement divided by the number of requests (not the number of path segments). Actual seek time need not be strictly linear in distance.

| Algorithm | Operation | Main drawback |
|---|---|---|
| FCFS | Serve in arrival order | Potentially large head movement |
| SSTF | Serve nearest pending cylinder | Distant requests may starve |
| SCAN | Move in one direction, serving requests; go to disk boundary, then reverse | Waiting depends on position and direction |
| C-SCAN | Serve in one direction; at boundary return to opposite boundary without servicing on return | Extra return movement |
| LOOK | Like SCAN, but reverse at last pending request in current direction | Direction-dependent waiting |
| C-LOOK | Like C-SCAN, but wrap between extreme pending requests instead of physical boundaries | Circular return movement |

SCAN is also called the elevator algorithm. C-SCAN provides more uniform waiting than SSTF under common workloads because it systematically visits cylinders in one direction; SSTF is locally greedy and can repeatedly favour nearby requests. Neither is universally superior. LOOK and C-LOOK avoid unnecessary travel to physical disk boundaries.

### 6.4.1 Solved Scheduling Numericals
> [!example]- B46: Queue 23, 89, 132, 42, 187; initial head 100; cylinders 0–199. Find head movement for SSTF, C-SCAN, LOOK, C-LOOK and FCFS.
> Assume initial direction toward higher cylinder numbers for directional algorithms, count circular return travel, and stop after the final request is served.
>
> | Algorithm | Head path | Total movement |
> |---|---|---:|
> | FCFS | 100→23→89→132→42→187 | 421 |
> | SSTF | 100→89→132→187→42→23 | 273 |
> | C-SCAN | 100→132→187→199→0→23→42→89 | 387 |
> | LOOK | 100→132→187→89→42→23 | 251 |
> | C-LOOK | 100→132→187→23→42→89 | 317 |
> | SCAN (extra) | 100→132→187→199→89→42→23 | 275 |
>
> FCFS = 77+66+43+90+145 = 421.
> SSTF = 11+43+55+145+19 = 273.
> C-SCAN = 99+199+89 = 387.
> LOOK = 87+164 = 251.
> C-LOOK = 87+164+66 = 317.
> SCAN = 99+176 = 275.
> LOOK has least movement for this particular direction and queue. If moving toward lower cylinders initially, SCAN = 287, C-SCAN = 366, LOOK = 241, C-LOOK = 296. Always state the direction and wrap convention.

> [!example]- B47: Disk cylinders 0–299; head starts at 60; queue 87,170,40,150,36,72,66,15. Find SSTF and SCAN total and average movement.
> SSTF: 60→66→72→87→40→36→15→150→170.
> Total = 6+6+15+47+4+21+135+20 = 254 cylinders.
> Average = 254/8 = 31.75 cylinders/request.
>
> SCAN toward higher cylinders: 60→66→72→87→150→170→299→40→36→15.
> Total = (299−60)+(299−15) = 523 cylinders.
> Average = 523/8 = 65.375 cylinders/request.
>
> SCAN toward lower cylinders: 60→40→36→15→0→66→72→87→150→170.
> Total = 60+170 = 230 cylinders.
> Average = 230/8 = 28.75 cylinders/request.
> The question lacks initial direction, so either explicitly stated direction is defensible. SSTF is better than upward SCAN but worse than downward SCAN for this queue.

---
## 6.5 File Concepts
A file is a named collection of persistent information stored on secondary storage. The OS provides a logical abstraction over the underlying physical blocks. Common attributes are name, identifier, type, location, size, timestamps, owner and protection permissions. In inode-based systems, filenames are stored in directory entries rather than in the inode itself.

Common file types include regular files, directories, symbolic links, character devices, block devices and named pipes. A regular file may contain text, executable code or binary data; the interpretation depends on its format and application.

File operations include create, open, read, write, append, seek, close, truncate, rename and delete. Opening a file typically returns a handle or descriptor referring to kernel-maintained open-file state; closing releases the corresponding reference. Deleting a filename need not immediately reclaim the data if other hard links or open references remain.

### 6.5.1 File Access Methods
| Method | Principle | Typical application |
|---|---|---|
| Sequential | Read/write records in order | Logs, streams, text processing |
| Direct (random) | Access a specified block or offset | Databases, disk-based files |
| Indexed | Search an index to locate records or blocks | Indexed record collections |

File access methods describe how a program accesses data, whereas allocation methods describe how file blocks are stored physically. They are related but not interchangeable.

---
## 6.6 Directory Structures and Implementation
A directory is a file-system object that associates names with file identifiers or metadata references. It supports search, creation, deletion, listing, renaming and traversal. An absolute path starts at a root; a relative path starts at the current working directory or another specified directory.

| Structure | Features | Limitation |
|---|---|---|
| Single-level | All files in one directory | Naming conflicts and poor organisation |
| Two-level | Master directory contains per-user directories | Limited nesting and sharing |
| Tree-structured | Hierarchical directories and subdirectories | Sharing requires links or other mechanisms |
| Acyclic graph | Shared files/subdirectories without cycles | Reference tracking and deletion complexity |
| General graph | Links may create cycles | Cycle-safe traversal and reclamation needed |

```mermaid
%%{init: {"flowchart": {"curve": "step"}}}%%
flowchart TD
    R[Root] --> U[User A]
    R --> V[User B]
    U --> X[Documents]
    U --> Y[Images]
    X --> F[notes.txt]
    V --> Z[work.txt]
```

Two-level directories permit different users to use identical filenames and provide simple separation, but lack flexible subdirectory organisation and easy cross-user sharing. Tree directories allow arbitrary nesting, meaningful grouping and scalable organisation at the cost of path traversal and more complex management. Hard links associate multiple names with the same underlying file identifier; symbolic links store a path that can become dangling. Directory hard links are often restricted to avoid cycles.

### 6.6.1 Directory Implementation
A linear list stores directory entries in a sequence. It is simple and supports easy insertion, but lookup may require O(n) comparisons. Deletion can mark an entry free or reorganise entries. A hash table maps names to buckets, allowing expected near-constant lookup under suitable hashing and load factor, but collisions and resizing must be handled. Large modern directories may use tree or indexed structures to support efficient lookup and traversal.

---
## 6.7 File-System Structure
A file system organises persistent storage into files, directories, metadata and free-space information. A layered model consists of the logical file system (names, metadata, protection), file-organisation module (logical-to-physical block mapping and free-space management), basic file system (generic block requests), I/O control (drivers and interrupt handlers) and storage devices.

On-disk structures may include a boot area, volume control block/superblock, inode or file control block (FCB) table, directories, data blocks and allocation bitmap. A superblock stores volume-wide parameters such as block size and allocation information. An FCB stores metadata needed to manage an individual file; an inode is one common implementation. In-memory structures include mount tables, directory/name caches, system-wide open-file objects, per-process descriptor tables and buffer/page caches.

```mermaid
%%{init: {"flowchart": {"curve": "step"}}}%%
flowchart TD
    A[Process file descriptor] --> B[Open-file object and current offset]
    B --> C[In-memory inode or FCB]
    C --> D[File block mapping]
    D --> E[Cached or on-disk data blocks]
```

Mounting attaches a filesystem to a location in the directory hierarchy after identifying and validating its metadata. Protection uses permissions or access-control lists to restrict operations. Journaling records metadata or data changes in a recoverable transaction log to improve consistency after crashes; it does not replace backups.

---
## 6.8 File Allocation Methods
### 6.8.1 Contiguous Allocation
A file occupies consecutive disk blocks; its directory entry records a start block and length. Logical block i maps to physical block `start + i`. It supports efficient sequential and random access with low metadata overhead but suffers external fragmentation and difficulty growing files. Extent-based allocation relaxes the restriction by representing a file as several contiguous ranges.

### 6.8.2 Linked Allocation
File blocks can be anywhere on disk; each contains a pointer to the next block, and the directory records the first block (often also the last).

```mermaid
%%{init: {"flowchart": {"curve": "step"}}}%%
flowchart LR
    A[Directory: start = 9] --> B[Block 9]
    B --> C[Block 16]
    C --> D[Block 1]
    D --> E[Block 25]
    E --> F[EOF]
```

Linked allocation avoids external fragmentation and allows easy file growth. Sequential access is natural, but random access requires following links, pointers consume storage, and a damaged pointer can lose access to the remaining chain. A File Allocation Table (FAT) stores the links in a separate table rather than inside each data block; caching the FAT makes traversal more efficient but does not make arbitrary indexing inherently constant-time.

### 6.8.3 Indexed Allocation and Inodes
Indexed allocation stores block addresses in an index block rather than requiring a chain. Each index entry refers to a data block. Direct access is supported because a logical block number selects the corresponding index entry. Large files may require multiple or multilevel index blocks, while small files may waste index capacity.

```mermaid
%%{init: {"flowchart": {"curve": "step"}}}%%
flowchart TD
    A[Directory entry] --> B[Index block]
    B --> C[Data block 9]
    B --> D[Data block 16]
    B --> E[Data block 1]
    B --> F[Data block 25]
```

An inode is a Unix-style file metadata structure containing file type, permissions, owner, size, timestamps, hard-link count and data-location information. A directory maps a filename to an inode number. Traditional Unix inodes contain direct block pointers and single-, double- and triple-indirect pointers. Modern inode-based filesystems may use extents instead.

```mermaid
%%{init: {"flowchart": {"curve": "step"}}}%%
flowchart TD
    A[Directory: filename to inode number] --> B[Inode: metadata and pointers]
    B --> C[Direct data blocks]
    B --> D[Single indirect block]
    D --> E[Data blocks]
    B --> F[Double indirect block]
    F --> G[Indirect blocks]
    G --> H[Data blocks]
    B --> I[Triple indirect block]
    I --> J[Double indirect blocks]
    J --> K[Indirect blocks]
    K --> L[Data blocks]
```

If block size is B and pointer size is p bytes, each indirect block holds $n=B/p$ pointers. An inode with d direct pointers and one of each indirect level can address $d+n+n^2+n^3$ data blocks, subject to actual filesystem size limits.

> [!example]- Inode has 12 direct pointers, one single-indirect pointer and one double-indirect pointer. Block size 4 KiB, pointer size 4 bytes. Find maximum file size under this addressing scheme.
> $n=4096/4=1024$.
> Addressable data blocks = $12+1024+1024^2=1,049,612$.
> Maximum data size = $1,049,612\times4096=4,299,210,752$ bytes, approximately 4.004 GiB. Indirect metadata blocks are excluded from the file's data size.

| Feature | Contiguous | Linked | Indexed |
|---|---|---|---|
| Random access | Efficient | Inefficient | Efficient with indexing |
| Sequential access | Excellent | Supported; locality varies | Supported |
| External fragmentation | Possible | None at block level | None at block level |
| File growth | Difficult without extents | Easy | Easy until index capacity limit |
| Metadata | Start and length | Next pointers | Index blocks/pointers |

---
## 6.9 Free-Space Management
The filesystem tracks unused blocks to allocate storage and reclaim blocks when files are removed.

| Method | Operation | Advantages / limitations |
|---|---|---|
| Bit vector (bitmap) | One bit per block indicates free or allocated | Compact and good for finding contiguous runs; scanning may cost time |
| Linked list | Free blocks form a chain | Simple; finding contiguous space is difficult |
| Grouping | A free block stores addresses of several free blocks and a link to another group | Retrieves multiple free blocks without traversing each individually |
| Counting | Store start address and length of a contiguous free run | Efficient when free space occurs in large runs |

> [!example]- A 1 GiB volume uses 4 KiB blocks. How large is its allocation bitmap?
> Number of blocks = $2^{30}/2^{12}=2^{18}$.
> One bit per block requires $2^{18}/8=2^{15}$ bytes = 32 KiB (ignoring metadata and alignment overhead).

### 6.9.1 Efficiency and Performance
Allocation efficiency depends on block size, locality, metadata overhead and fragmentation. Large blocks reduce the number of pointers and I/O operations for sequential workloads but may increase internal fragmentation. Small blocks reduce slack space but increase mapping overhead. Extents, allocation near related data and preallocation improve locality on HDDs. Caching, read-ahead, write buffering and batched metadata updates improve throughput. Write-back caching can lose recent changes during power loss unless appropriate durability mechanisms are used. Directory indexing accelerates name lookup; journals and consistency checks improve recovery.

---
## 6.10 Disk Reliability and RAID
Disk reliability refers to preserving data and maintaining service despite device failures and errors. Mechanisms include error-correcting codes, bad-block remapping, monitoring, replication and redundancy. RAID (Redundant Array of Independent Disks) combines disks into a logical storage unit to improve throughput, availability or both.

Striping distributes successive data chunks across disks for parallelism. Mirroring stores redundant copies. Parity stores redundant information computed from data (e.g. XOR) so missing data can be reconstructed within the scheme's failure tolerance.

### 6.10.1 RAID Levels
Assume N equal-capacity disks of usable size S each, no hot spares or implementation overhead. RAID 1 capacity below assumes one complete N-way mirror; RAID 10 assumes mirrored pairs.

| Level | Organisation | Usable capacity | Failure tolerance |
|---|---|---|---|
| RAID 0 | Block striping, no redundancy | NS | None |
| RAID 1 | Mirroring | S | Up to N−1 disks in a full mirror |
| RAID 2 | Bit-level striping with Hamming-code ECC | Depends on ECC disks | Depends on ECC design |
| RAID 3 | Byte-level striping with dedicated parity | (N−1)S | One disk |
| RAID 4 | Block-level striping with dedicated parity | (N−1)S | One disk |
| RAID 5 | Block-level striping with distributed parity | (N−1)S | One disk |
| RAID 6 | Block-level striping with two independent distributed parity values | (N−2)S | Any two disks |
| RAID 10 | Stripe across mirrored pairs | NS/2 | At least one; more if no pair loses both members |

RAID 2 and 3 are mainly historical. RAID 4's dedicated parity disk can bottleneck small writes. RAID 5 distributes parity but small writes may still require read-modify-write. RAID 6 provides greater fault tolerance at additional write and capacity cost. RAID 10 offers good random I/O performance at roughly 50% raw capacity.

The following schematic illustrates data placement. A, B, C denote stripe groups; P and Q are independent parity values, not duplicate copies. A dash represents an unused slot in the illustrative layout.

```text
RAID 0 (striping)
Disk 0  Disk 1  Disk 2
 A0      A1      A2
 B0      B1      B2

RAID 1 (mirroring)
Disk 0  Disk 1
 A       A
 B       B

RAID 2 (bit-level data + Hamming ECC; schematic)
Data disks: d0 d1 d2 d3 | ECC disks: e0 e1 e2

RAID 3 / RAID 4 (dedicated parity)
Disk 0  Disk 1  Disk 2  Parity disk
 A0      A1      A2      PA
 B0      B1      B2      PB
(RAID 3: byte-level; RAID 4: block-level)

RAID 5 (distributed parity)
Disk 0  Disk 1  Disk 2  Disk 3
 A0      A1      A2      PA
 B0      B1      PB      B2
 C0      PC      C1      C2

RAID 6 (dual distributed parity)
Disk 0  Disk 1  Disk 2  Disk 3
 A0      A1      PA      QA
 B0      PB      QB      B1
 PC      QC      C0      C1

RAID 10 (striped mirrored pairs)
Disk 0  Disk 1  Disk 2  Disk 3
 A0      A0      A1      A1
 B0      B0      B1      B1
```

For simple XOR parity $P=A\oplus B\oplus C$. If B is lost, reconstruct $B=P\oplus A\oplus C$. A rebuild reconstructs missing blocks onto a replacement drive. Rebuilds place additional load on surviving disks and may fail if redundancy is exhausted. RAID improves availability but is not a backup: accidental deletion, corruption, ransomware and site failures can affect the whole array.

> [!example]- Six 2 TB disks are used in RAID 0, 5, 6 and 10. Find usable capacity.
> RAID 0 = 12 TB; RAID 5 = 10 TB; RAID 6 = 8 TB; RAID 10 = 6 TB. RAID 0 has no fault tolerance, RAID 5 tolerates one disk failure, RAID 6 any two, and RAID 10 tolerates failures provided at least one member of every mirrored pair survives.

---
## 6.11 Disk Formatting, Boot Blocks and Bad Blocks
Physical formatting (low-level formatting) establishes the sector layout, headers/synchronisation information, data fields and error-correcting information. Modern HDDs are generally low-level formatted by the manufacturer rather than the operating system.

Partitioning divides the disk's logical address range into regions, typically described by a partition table such as MBR or GPT. Logical formatting (high-level formatting) creates a filesystem in a volume, initialising structures such as its superblock, free-space metadata, inode/file metadata area and root directory. Formatting is distinct from simply creating partitions.

The boot block contains bootstrapping information or initial bootloader code in traditional boot schemes. Firmware starts the boot process; a loader locates and loads the OS kernel into memory and transfers control. Legacy BIOS systems commonly start through disk boot code, whereas UEFI systems commonly load an EFI executable from an EFI System Partition. Avoid assuming every modern machine uses one fixed boot block layout.

Bad blocks are sectors or blocks that cannot reliably store data. Disk controllers may detect errors using ECC and remap failing sectors to spare sectors (sector sparing). Sector slipping shifts logical sector assignment to skip a defective physical sector, historically useful during formatting. Filesystems can mark defective blocks unavailable to prevent allocation. Remapping does not restore lost data if the original contents are unreadable; redundancy or backups may be necessary.

### 6.11.1 Swap-Space Management
Swap space is a backing-store region used to hold certain pages or, in classical systems, swapped-out process images. It may be a dedicated partition or a swap file. The OS allocates swap slots, records their locations and retrieves pages when needed. A dedicated partition has a simple dedicated layout; swap files provide flexible sizing and management. Heavy swapping is slow compared with RAM and may indicate memory pressure or thrashing.

---
## 6.12 Exam Revision
| Questions | Key preparation |
|---|---|
| B44 | Directory types, two-level vs tree, file attributes and operations |
| B45 | Linked allocation diagram, inode pointers, allocation comparison, free-space methods |
| B46–B47 | All six scheduling algorithms, path and total/average movement |
| B48 | Polling vs interrupts vs DMA, I/O layers |
| B49 | RAID levels, diagrams, parity and capacity |
| B50 | Physical/logical formatting, boot blocks, bad-block handling, swap space |

For disk scheduling, always specify initial direction for directional algorithms and count wraparound movement unless the question explicitly excludes it. For RAID, state the layout and disk-capacity assumptions. Draw allocation diagrams with pointers rather than only naming the blocks.
