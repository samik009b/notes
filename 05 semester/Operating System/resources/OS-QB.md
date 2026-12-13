# PCC-CS502 Operating Systems Question Bank (Questions Only)

MAKAUT B.Tech CSE, Semester V. Source papers: 2011-12, 2012-13, 2022-23, 2023-24, 2025-26. Blanks are shown as ____.

## Table of Contents

- [[#Group A - One-Mark Questions]]
  - [[#A - Unit 1]]
  - [[#A - Unit 2]]
  - [[#A - Unit 3]]
  - [[#A - Unit 4]]
  - [[#A - Unit 5]]
  - [[#A - Unit 6]]
- [[#Group B - Five-Mark Questions]]
  - [[#B - Unit 1]]
  - [[#B - Unit 2]]
  - [[#B - Unit 3]]
  - [[#B - Unit 4]]
  - [[#B - Unit 5]]
  - [[#B - Unit 6]]

# Group A - One-Mark Questions

80 questions

## A - Unit 1
Introduction (OS concept, types, services, system calls, structure, VM)

- A1. ____ systems have more than one CPU in close communication with the others. [_MAKAUT 2022-23, 1(III)_]
- A2. An operating system acts as an ____ between the user and the hardware. [_MAKAUT 2023-24, 1(V)_]
- A3. A multi-user operating system is based on the concept of ____. [_MAKAUT 2025-26, 1(III); 2011-12, 1(i)_]
  - A time-sharing operating system has: (a) high throughput (b) low execution time (c) faster I/O (d) none of these [_2011-12_]
- A4. A multi-user, multiprocessing operating system cannot be implemented on hardware that does not support: (a) address translation (b) DMA for disk transfer (c) at least two modes of CPU execution (privileged and non-privileged) (d) demand paging [_MAKAUT 2012-13, 1(i)_]
- A5. A trap is a ____. [_MAKAUT 2022-23, 1(X)_]
- A6. A benefit of the microkernel organisation is: (a) extensibility (b) portability (c) flexibility (d) all of these [_MAKAUT 2012-13, 1(ii)_]
- A7. On systems with multiple operating systems, the decision to load a particular one is made by the ____. [_MAKAUT 2022-23, 1(IX)_]
- A8. A ____ operating system reads and reacts in terms of actual time. [_MAKAUT 2023-24, 1(X)_]
- A9. The hardware mechanism that allows a device to notify the CPU is called ____. [_MAKAUT 2023-24, 1(IV)_]
- A10. Define system call. What is the purpose of system calls? [_Loyola Coll. (Auto.) Chennai, CA5504, Apr 2016, Q2_]
- A11. Define virtual machine. [_Loyola Coll. (Auto.) Chennai, CS5510, Nov 2019, Q2_]
- A12. Distinguish between a monolithic kernel and a microkernel in one line each, and classify UNIX/Linux and Windows. [_AKTU KCS401, 2021-22, Q6(b)_]

## A - Unit 2
Processes, threads and CPU scheduling

- A13. The CPU fetches the instruction from memory according to the value of the ____. [_MAKAUT 2025-26, 1(VI)_]
- A14. Context switching is part of ____. [_MAKAUT 2025-26, 1(IV); 2025-26, 1(IX)_]
  - The switching of the CPU from one process or thread to another is called ____. [_2025-26_]
- A15. FIFO (FCFS) scheduling is ____. [_MAKAUT 2022-23, 1(IV)_]
- A16. Under multiprogramming, turnaround time for short jobs is usually ____ and that for long jobs is slightly ____. [_MAKAUT 2022-23, 1(XII)_]
- A17. The strategy of temporarily suspending processes that are logically runnable is called ____. [_MAKAUT 2023-24, 1(I)_]
- A18. The ____ swaps processes in and out of memory. [_MAKAUT 2023-24, 1(III); 2012-13, 1(iv)_]
  - Which reduces the degree of multiprogramming? (a) long-term scheduler (b) mid-term scheduler (c) short-term scheduler (d) all of these [_2012-13_]
- A19. The ____ algorithm tends to minimise process flow time. [_MAKAUT 2023-24, 1(VI)_]
- A20. A process to be executed is selected from the ____ queue by the ____ scheduler. [_MAKAUT 2023-24, 1(XI)_]
- A21. The technique of gradually increasing the priority of a process that waits in the system for a long time is: (a) blocking (b) ageing (c) starvation (d) convoy effect [_MAKAUT 2012-13, 1(iii)_]
- A22. The state of a process after it encounters an I/O instruction is: (a) ready (b) blocked/waiting (c) idle (d) running [_MAKAUT 2011-12, 1(x)_]
- A23. Under which situations does a CPU-scheduling decision take place? (a) running → waiting (b) running → ready (c) waiting → ready (d) all of these [_MAKAUT 2011-12, 1(xi)_]
- A24. Differentiate between a process and a thread. [_Loyola Coll. (Auto.) Chennai, CA5504, Apr 2016, Q3_]
- A25. Take an example and explain the convoy effect. [_NIET Gr. Noida (AKTU), ACSE0403B, 2024-25, Q2(b)_]
- A26. Describe the rate monotonic (RM) scheduling algorithm for real-time systems. [_Univ. of Cambridge CST, 2000, P3 Q7(b)_]
- A27. Describe the earliest deadline first (EDF) scheduling algorithm for real-time systems. [_Univ. of Cambridge CST, 2000, P3 Q7(b)_]
- A28. What are the performance criteria in CPU scheduling? [_AKTU KCS401, 2021-22, Q1(f)_]
- A29. The principle of ageing is recommended as a solution for ____. [Univ. of Calicut, BCA6 B15 (CC15U), Part A Q3]
- A30. Explain the terms dispatcher and dispatch latency. [_Manipal (MAHE), CSE 3102, Nov 2018, Q2C_]

## A - Unit 3
Inter-process communication and synchronisation

- A31. The segment of code in which a process may change common variables, update tables or write into files is known as the ____. [_MAKAUT 2025-26, 1(V); 2011-12, 1(iv); 2012-13, 1(v)_]
  - The part of a program where shared memory is accessed and which should be executed indivisibly is called: (a) semaphore (b) directory (c) critical section (d) mutual exclusion [_2011-12_]
  - A critical section is a program segment: (a) which avoids deadlock (b) which should run in a specified time (c) where shared resources are accessed (d) which must be enclosed by P and V [_2012-13_]
- A32. A situation where several processes access and manipulate the same data concurrently, and the outcome depends on the particular order of access, is called ____. [_MAKAUT 2022-23, 1(V)_]
- A33. An uninterruptible unit is known as ____. [_MAKAUT 2023-24, 1(II)_]
- A34. A binary semaphore is a semaphore with integer values ____. [_MAKAUT 2025-26, 1(X)_]
- A35. To ensure difficulties do not arise in the readers–writers problem, ____ are given exclusive access to the shared object. [_MAKAUT 2025-26, 1(XI)_]
- A36. The bounded-buffer problem is also known as the ____. [_MAKAUT 2023-24, 1(VII)_]
- A37. ____ are the operations that can be invoked on a condition variable. [_MAKAUT 2022-23, 1(XI)_]
- A38. ____ will happen if a non-recursive mutex is locked more than once. [_MAKAUT 2022-23, 1(VII); 2023-24, 1(XII)_]
- A39. Does the busy-waiting solution using the turn variable (strict alternation) work when the two processes run on a shared-memory multiprocessor, i.e. two CPUs sharing a common memory? [Tanenbaum, MOS 4e, Ch. 2 exercise]
- A40. The hardware implementation which provides mutual exclusion is: (a) semaphores (b) test-and-set instructions (c) both (d) none. [_ISRO Scientist/Engineer CS, 2020, Q57_]
- A41. What is an event counter? [Syllabus: Unit 3: “Event Counters”]
- A42. A message-passing system allows processes to ____. [_NIET Gr. Noida (AKTU), ACSE0403B, 2024-25, Q1(f)_]

## A - Unit 4
Deadlocks

- A43. A computer system has 6 tape drives, with n processes competing for them. Each process may need 2 tape drives. What is the maximum n for which the system is guaranteed to be deadlock free? (a) 6 (b) 5 (c) 4 (d) 3 [_MAKAUT 2012-13, 1(vi)_]
- A44. Banker’s algorithm solves the problem of: (a) deadlock avoidance (b) context switching (c) deadlock recovery (d) mutual exclusion [_MAKAUT 2012-13, 1(vii)_]
- A45. What is the purpose of a resource-allocation graph? (a) to represent deadlock (b) to detect deadlock (c) to avoid deadlock (d) to prevent deadlock [_MAKAUT 2011-12, 1(ix)_]
- A46. What is deadlock? State the conditions that lead to deadlock. [_GTU 3140702, Winter 2025, Q4(b)_]
- A47. What do you mean by a safe state and an unsafe state? [_AKTU KCS401, 2021-22, Q1(i)_]
- A48. How does resource ordering prevent deadlock? [_New, syllabus-based_]
- A49. Discuss the usage of the wait-for graph method. [_AKTU RCS401, 2017-18, Q1(f)_]
- A50. Define the ostrich effect (ostrich algorithm). Which operating systems use it? [_UPES, CSBC1009, May 2023, Q4_]

## A - Unit 5
Memory management and virtual memory

- A51. Every address generated by the CPU is divided into two parts. They are ____ and ____. [_MAKAUT 2025-26, 1(I); 2023-24, 1(VIII)_]
- A52. Logical memory is broken into blocks of the same size called ____. [_MAKAUT 2025-26, 1(II)_]
- A53. Each entry in a segment table has a ____. [_MAKAUT 2025-26, 1(VIII)_]
- A54. The ____ must design and program the overlay structure. [_MAKAUT 2022-23, 1(I); 2011-12, 1(vii)_]
  - To enable a process to be larger than the memory allocated to it, one can use: (a) overlays (b) paging (c) compaction (d) swapping [_2011-12_]
- A55. A solution to the problem of external fragmentation is ____. [_MAKAUT 2022-23, 1(VI); 2011-12, 1(ii)_]
  - Which scheme suffers from external fragmentation? (a) segmentation (b) paging (c) paged segmentation (d) all [_2011-12_]
- A56. Each entry in a translation look-aside buffer (TLB) consists of ____. [_MAKAUT 2022-23, 1(VIII)_]
- A57. An address generated by the CPU is commonly referred to as: (a) logical address (b) physical address (c) relational address (d) virtual address [_MAKAUT 2012-13, 1(viii); 2011-12, 1(viii)_]
- A58. Which page-replacement algorithm suffers from Belady’s anomaly? (a) optimal (b) FIFO (c) LRU (d) both (a) and (c) [_MAKAUT 2012-13, 1(ix)_]
- A59. The main function of a linker is: (a) relocation (b) linking (c) both (a) and (b) (d) loading [_MAKAUT 2011-12, 1(iii)_]
- A60. Moving a process from main memory to disk is called: (a) caching (b) termination (c) swapping (d) interruption [_MAKAUT 2011-12, 1(v)_]
- A61. The page-fault frequency in virtual memory is reduced when: (a) the page size is reduced (b) processes are unbound (c) locality of reference applies to the process (d) none [_MAKAUT 2011-12, 1(vi)_]
- A62. A process has a 24 KB logical address space and the page size is 4096 bytes. The number of frames needed by the process is: (a) 12 (b) 6 (c) 8 (d) 16 [_MAKAUT 2011-12, 1(xii)_]
- A63. What is thrashing? How does the system detect it? [BIT Mesra, CS4107, End Sem SP2019, Q4(b)]
- A64. Dirty bit is used to show ____. [Univ. of Calicut, BCA6 B15 (CC15U), Part A Q8]
- A65. Four page frames hold pages with these (time loaded, time last referenced, R, M) values: page 0 (114, 137, 1, 1); page 1 (102, 120, 0, 1); page 2 (113, 130, 0, 0); page 3 (128, 138, 1, 0). Which page will FIFO with second chance replace, and why? [_St. Olaf College, CS 273 Exam 2, Nov 2020, Q1(c)_]
- A66. For the same four pages (page 0: R=1, M=1; page 1: R=0, M=1; page 2: R=0, M=0; page 3: R=1, M=0), which page will NRU replace, and why? [_St. Olaf College, CS 273 Exam 2, Nov 2020, Q1(a)_]
- A67. Discuss page fault and page hit. [_NIET Gr. Noida (AKTU), ACSE0403B, 2024-25, Q2(d)_]
- A68. What is an inverted page table? [_Manipal (MAHE), ICS 243, Jun 2019, Q6_]

## A - Unit 6
I/O management, file management and disk management

- A69. When device A has a cable that plugs into device B, device B has a cable that plugs into device C, and device C plugs into a port on the computer, this arrangement is called a ____. [_MAKAUT 2025-26, 1(XII); 2022-23, 1(II)_]
  - If one or more devices use a common set of wires to communicate with the computer system, the connection is called ____. [_2022-23_]
- A70. In the ____ method, each file occupies a set of contiguous blocks on the disk. [_MAKAUT 2025-26, 1(VII)_]
- A71. In a bit-vector free-space list, if a block is free then its bit will be ____. [_MAKAUT 2023-24, 1(IX)_]
- A72. Which RAID levels implement some form of parity calculation to introduce redundancy? (a) RAID 2 (b) RAID 4 (c) RAID 6 (d) all of these [_MAKAUT 2012-13, 1(x)_]
- A73. The time to move the disk arm to the desired cylinder is known as: (a) rotational latency (b) positioning time (c) indexed (d) hashed [_MAKAUT 2012-13, 1(xi)_]
- A74. What is direct memory access (DMA)? [_Loyola Coll. (Auto.) Chennai, CA5504, Apr 2016, Q18(b)_]
- A75. What is a device driver? [_Uttarakhand Open Univ., MCA-11, Jun 2019, Sec. B Q4(a)_]
- A76. List the functions of device-independent I/O software. [_Loyola Coll. (Auto.) Chennai, CA5504, Apr 2016, Q8_]
- A77. Compare SCAN and C-SCAN. [_NIET Gr. Noida (AKTU), ACSE0403B, 2024-25, Q2(e)_]
- A78. The file-allocation method that uses a one-level index (an index block) for each file is ____ allocation. [_NIET Gr. Noida (AKTU), ACSE0403B, 2024-25, Q1(j)_]
- A79. What is the boot block, and what is its role in system boot? [_NIET Gr. Noida (AKTU), ACSE0403B, 2024-25, Q3(a)_]
- A80. What is the advantage of implementing a directory as a hash table? [Syllabus: Unit 6: “directory implementation (hash table)”]

# Group B - Five-Mark Questions

50 questions

## B - Unit 1
Introduction (OS concept, types, services, system calls, structure, VM)

- B1. Briefly explain the following types of operating systems: (i) batch, (ii) interactive, (iii) time-sharing, (iv) real-time. [_MAKAUT 2025-26, Q7(b); 2012-13, Q6(d); 2012-13, Q7(a)_]
  - Mention one characteristic each of a time-sharing system, a batch-processing system and a distributed system. [_2012-13 Q6(d)_]
  - Differentiate between multiprogramming and multitasking OS. [_2012-13 Q7(a)_]
- B2. Discuss the monolithic and layered approaches to operating-system structure. (Also compare them with the microkernel approach and the concept of a virtual machine.) [_MAKAUT 2025-26, Q7(a); Syllabus: Unit 1: structure of an OS_]
- B3. List the different services of an operating system and explain each. What are system calls? Explain system calls with an example. [_MAKAUT 2025-26, Q8(a); 2025-26, Q8(c)_]
- B4. What is a distributed operating system? What are its advantages? [_MAKAUT 2025-26, Q8(b)_]
- B5. Why does an operating system require dual-mode (and multi-mode) operation? [_MAKAUT 2023-24, Q6; 2011-12, Q9(c)_]
  - What is the difference between context switching and mode switching? [_2011-12 Q9(c)_]
- B6. Discuss the shell and the kernel. Explain the process of booting. [_MAKAUT 2022-23, Q11_]
- B7. Explain forking. Discuss orphan, zombie and daemon processes. [_MAKAUT 2022-23, Q11; Syllabus: Unit 1: Case study on UNIX_]

## B - Unit 2
Processes, threads and CPU scheduling

- B8. What is a process? With the help of a diagram, explain the different process states. [_MAKAUT 2025-26, Q2; 2022-23, Q2; 2011-12, Q11(c)_]
  - Short note: Content of a process. [_2011-12 Q11(c)_]
- B9. Explain the need for the PCB and its contents. What is context switching, and why is it considered an overhead? [_MAKAUT 2023-24, Q7; 2011-12, Q9(a,b); 2012-13, Q6(a)_]
  - In a paged memory system, what information is stored in the PCB to support memory management? [_2011-12 Q9(b)_]
- B10. Differentiate between a thread and a process. What are co-operating processes? Discuss their advantages. [_MAKAUT 2023-24, Q7; 2012-13, Q4_]
- B11. Explain the different types of schedulers. [_MAKAUT 2023-24, Q3; 2011-12, Q2; 2012-13, Q9(d)_]
  - Describe the tasks of the long-term, short-term and medium-term schedulers. [_2011-12_]
  - Short note: middle-term scheduler. [_2012-13_]
- B12. Explain pre-emptive and non-pre-emptive scheduling algorithms with examples. List the different criteria for scheduling algorithms, and make a comparative analysis of the various scheduling algorithms. [_MAKAUT 2022-23, Q3; 2022-23, Q7; 2022-23, Q9_]
- B13. What is spooling? Compare SJF and SRTF. [_MAKAUT 2022-23, Q4; 2012-13, Q5_]
  - What is priority scheduling? Can SJF scheduling be considered priority scheduling? Justify. [_2012-13 Q5_]
- B14. State the basic principle of Round Robin (RR) scheduling, and specify the impact of the time quantum on its performance. What happens if the time quantum is too small or too large? [_MAKAUT 2011-12, Q4; 2023-24, Q7; 2012-13, Q9(a)_]
- B15. For the processes listed below, calculate the average turnaround time and average waiting time for RR (quantum = 2) and SRTF. [_MAKAUT 2022-23, Q7_]

  | Process | Arrival time | Burst time |
  |---|---|---|
  | P1 | 0 | 3 |
  | P2 | 1 | 6 |
  | P3 | 4 | 4 |
  | P4 | 6 | 2 |

- B16. Consider the following set of processes, with the length of the CPU burst in milliseconds. (i) Draw two Gantt charts illustrating their execution under non-preemptive priority (a smaller number means a higher priority) and RR (quantum = 1). (ii) Find the turnaround time of each process and the average turnaround time for each algorithm. (iii) Find the average waiting time for both algorithms. [_MAKAUT 2012-13, Q6(c)_]

  | Process | Burst | Arrival | Priority |
  |---|---|---|---|
  | P1 | 10 | 0 | 3 |
  | P2 | 1 | 1 | 1 |
  | P3 | 2 | 2 | 3 |
  | P4 | 1 | 2 | 4 |
  | P5 | 5 | 3 | 2 |

- B17. On a system using Round Robin scheduling, let s be the time required to perform a process switch, q the RR time quantum, and r the average time a process runs before blocking on I/O. Give a formula for CPU efficiency for: (i) q = ∞ (ii) q > r (iii) s < q < r (iv) s = q < r (v) q nearly 0. [_MAKAUT 2023-24, Q11 [15] Tanenbaum, MOS, Ch. 2 exercise_]
- B18. Explain multilevel feedback queue (MLFQ) scheduling. How do synchronisation and scheduling go hand in hand? [_MAKAUT 2022-23, Q7; 2022-23, Q9_]
- B19. (a) Why are the scheduling algorithms used in general-purpose operating systems such as UNIX and Windows not suitable for real-time systems? (b) Describe rate monotonic (RM) and earliest deadline first (EDF) scheduling, showing how each would schedule this task set (context switches instantaneous): task A needs 2 ms every 10 ms; B needs 1 ms every 4 ms; C needs 1 ms every 5 ms. (c) Give a task set that is schedulable under EDF but not under RM, and show why. [_Univ. of Cambridge CST, 2000, P3 Q7_]

## B - Unit 3
### Inter-process communication and synchronisation

- B20. What is a race condition? Define the critical section. Mention the conditions for achieving mutual exclusion, and the mechanisms used to control access to a critical section. [_MAKAUT 2012-13, Q2(a); 2023-24, Q4; 2022-23, Q10_]
- B21. Prove that the Dekker–Peterson solution ensures mutual exclusion. [_MAKAUT 2025-26, Q6; 2022-23, Q5; 2012-13, Q2(b)_]
  - Explain Peterson’s solution for avoiding race conditions. [_2012-13 Q2(b)_]
- B22. Explain semaphores with an example. What are the different types of semaphore? Explain how semaphores achieve mutual exclusion. [_MAKAUT 2023-24, Q2; 2025-26, Q10(a); 2012-13, Q7(b); 2011-12, Q3_]
  - Describe the two basic operations on a semaphore. Explain whether any integer variable with similar operations can act as a semaphore. [_2011-12 Q3_]
- B23. What are the problems with a busy-wait implementation of a semaphore? Explain how they are solved. [_MAKAUT 2011-12, Q7(a)_]
- B24. Explain how the use of monitors guarantees mutual exclusion. [_MAKAUT 2022-23, Q10_]
- B25. Write down the dining philosophers problem. Provide its solution through monitors. [_MAKAUT 2025-26, Q10(b); 2012-13, Q7(c)_]
  - What is the dining philosophers problem? Devise an algorithm to solve it using semaphores. [_2012-13 Q7(c)_]
- B26. What is a message? Write down a message-based solution for the producer/consumer problem with a bounded buffer. (Also give the semaphore solution.) [_MAKAUT 2011-12, Q7(b); Syllabus: Unit 3: Producer–Consumer, Message Passing_]
- B27. What is the important feature of a critical section? State the readers–writers problem and give its semaphore solution (first readers–writers problem). [_NIET Gr. Noida (AKTU), ACSBS0403, 2022-23, Q6(b)_]

## B - Unit 4
### Deadlocks

- B28. What is deadlock? Describe the necessary and sufficient conditions for the occurrence of deadlock. Illustrate with a resource-allocation graph. [_MAKAUT 2011-12, Q10(a)_]
- B29. Describe the deadlock prevention strategies. [_MAKAUT 2011-12, Q10(b)_]
- B30. What are safe and unsafe states? “All unsafe states may not lead to deadlock.” Why or why not? Differentiate between starvation and deadlock. [_MAKAUT 2011-12, Q10(c); 2012-13, Q6(b); 2012-13, Q7(d)_]
- B31. A single-processor system has three resource types X, Y and Z, shared by three processes. There are 5 units of each resource type. In the scenario below, Allocation gives the units allocated to each process and Request gives the units each process still requests in order to complete. Is the system in a safe state? If yes, find the safe sequence. [_MAKAUT 2025-26, Q4_]

  | Process | Allocation X | Allocation Y | Allocation Z | Request X | Request Y | Request Z |
  |---|---|---|---|---|---|---|
  | P1 | 1 | 2 | 1 | 1 | 0 | 3 |
  | P2 | 2 | 0 | 1 | 0 | 1 | 2 |
  | P3 | 2 | 2 | 1 | 1 | 2 | 0 |

- B32. List the methods of deadlock detection and deadlock avoidance. Explain how deadlock can be recovered. What is livelock? (Include an example of the detection algorithm.) [_MAKAUT 2022-23, Q8_]

## B - Unit 5
### Memory management and virtual memory

- B33. Explain logical and physical address space. Give a mathematical example to show the mapping. [_MAKAUT 2023-24, Q5; 2011-12, Q5_]
  - What is program relocatability? Specify the difference between static and dynamic relocation. [_2011-12 Q5; the printed word “probability” is read as “relocatability”_]
- B34. What are external and internal fragmentation? Compare them. What is “burping” (compaction)? [_MAKAUT 2025-26, Q3; 2023-24, Q9_]
- B35. Given memory partitions of 100K, 600K, 200K, 300K and 400K (in order), how would the first-fit, best-fit and worst-fit algorithms place processes of 312K, 217K, 95K and 426K (in order)? Which algorithm makes the most efficient use of memory? [_MAKAUT 2025-26, Q5; 2012-13, Q8(c); 2011-12, Q9(d)_]
  - 2012-13: partitions 100, 500, 200, 600 KB; processes 212, 417, 112, 426 KB. (Same question, other data.)
  - Compare the best-fit and first-fit algorithms for memory allocation. [_2011-12 Q9(d)_]
- B36. (a) Why are page sizes always a power of 2? (b) Consider a logical address space of eight pages of 1024 words each, mapped onto a physical memory of 32 frames. (i) How many bits are there in the logical address? (ii) How many bits are there in the physical address? (Explain the basic paging scheme.) [_MAKAUT 2012-13, Q3_]
- B37. What is a TLB? Draw the diagram of paging hardware with a TLB. (i) Consider a paging system with the page table stored in memory. If a memory reference takes 200 ns, how long does a paged memory reference take? (ii) If we add TLBs, and 75% of all page-table references are found in the TLBs, what is the effective memory reference time? (Assume finding a page-table entry in the TLB takes zero time if the entry is there.) [_MAKAUT 2012-13, Q8(a,b); 2025-26, Q9(b)_]
  - A system has a 32-bit logical address space, a two-level paging scheme, 4-byte page-table entries, 1 KB pages and a 4-entry TLB. The page-table base register access time is 0 ns, TLB access time 5 ns, and memory access time 200 ns. What is the average memory access time? [_2025-26 Q9(b)_]
- B38. Explain segmentation with its hardware. Is segmentation possible without paging? Justify your answer. [_MAKAUT 2022-23, Q6; Syllabus: Unit 5: segmentation_]
- B39. Consider a virtual memory system with a combined implementation of segmentation and paging. Describe the address translation scheme along with the necessary data structures. [_MAKAUT 2011-12, Q8(b)_]
- B40. What is dynamic loading? What is dynamic linking? (Also explain overlays and swapping.) [_MAKAUT 2012-13, Q8(d); Syllabus: Unit 5: overlays, swapping_]
- B41. Write down the merits and demerits of a virtual memory system. Explain demand paging and the steps in handling a page fault. [_MAKAUT 2011-12, Q8(a); Syllabus: Unit 5: demand paging, page fault_]
- B42. Given references to the following pages by a program: 1, 2, 3, 4, 2, 1, 5, 6, 2, 1, 2, 3, 7, 6, 3, 2, 1, 2, 3, 6. How many page faults occur if the program has three page frames available and uses (i) FIFO and (ii) LRU replacement? Which strategy performs better, and why? (Also compute Optimal for comparison.) [_MAKAUT 2025-26, Q9(a)_]
- B43. Write short notes on: (a) Belady’s anomaly, (b) working-set theory (and thrashing). (Also explain second-chance (clock) and NRU replacement.) [_MAKAUT 2011-12, Q11(b,d); Syllabus: Unit 5: thrashing; second-chance/NRU replacement_]

## B - Unit 6
I/O management, file management and disk management

- B44. What are files and directories? Explain directory structures. What are the advantages and disadvantages of two-level versus tree-structured directories? [_MAKAUT 2023-24, Q8; 2025-26, Q11(b)_]
- B45. With a suitable diagram, explain linked file allocation and inodes. (Also compare contiguous, linked and indexed allocation, and explain free-space management.) [_MAKAUT 2023-24, Q8; 2012-13, Q9(e); 2011-12, Q11(a)_]
- B46. Consider the track requests in the disk queue: 23, 89, 132, 42, 187. The head starts at position 100 (cylinders 0–199). Explain and compute the total head movement using the following disk-scheduling algorithms: (i) SSTF (ii) C-SCAN (iii) LOOK (iv) C-LOOK (v) FCFS. [_MAKAUT 2023-24, Q10; 2011-12, Q9(e)_]
  - Compare the SSTF and C-SCAN algorithms in the context of disk scheduling. [_2011-12 Q9(e)_]
- B47. A disk drive has 300 cylinders (0 to 299). The current position of the drive head is 60. The track requests in the disk queue are 87, 170, 40, 150, 36, 72, 66, 15. Calculate the total and average head movement for (i) SSTF and (ii) SCAN scheduling. [_MAKAUT 2025-26, Q11(a)_]
- B48. Write a short note on DMA and its utility. Explain polling, interrupt-driven I/O and DMA, and the layers of device-independent I/O software. [_MAKAUT 2012-13, Q9(b); Syllabus: Unit 6: I/O hardware and I/O software_]
- B49. Write a short note on RAID. Explain the RAID levels with diagrams. [_MAKAUT 2012-13, Q9(c); Syllabus: Unit 6: disk reliability_]
- B50. Describe the physical and logical formatting of a disk. Write a short note on the boot block and bad blocks. [_MAKAUT 2011-12, Q6; 2012-13, Q9(f); Syllabus: Unit 6: disk management, swap space_]

## Related files
- [[OS-CA3-QNA]]
- [[OS-Cheatsheet]]
- [[OS-syllabus]]
- [[Operating Systems Questions]]
