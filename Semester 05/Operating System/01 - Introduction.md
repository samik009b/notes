# 1. Operating System

An **Operating System (OS)** is system software that acts as an interface between the user and computer hardware. It manages resources and provides services to programs.

## 1.1 Functions of an OS

- **Process management:** Creates, schedules and terminates processes.
- **Memory management:** Allocates and deallocates memory.
- **File management:** Manages files and directories.
- **Device management:** Controls input/output devices.
- **Resource allocation:** Distributes hardware resources among programs.
- **Protection and security:** Prevents unauthorized access.
- **Error handling:** Detects and handles system errors.

## 1.2 Generations of Operating Systems

| Generation | Characteristics |
| --- | --- |
| First | Vacuum tubes; manual operation; no OS. |
| Second | Transistors; batch processing. |
| Third | Integrated circuits; multiprogramming and time-sharing. |
| Fourth | Microprocessors; personal computers, multitasking and networked systems. |

# 2. Types of Operating Systems

## 2.1 Batch OS

Jobs are collected into batches and executed without direct user interaction.

- Reduces setup time between similar jobs.
- High turnaround time and no immediate response.

## 2.2 Multiprogramming OS

Multiple programs are kept in memory. When one waits for I/O, the CPU executes another.

- Increases CPU utilization and throughput.
- Requires memory management and scheduling.

## 2.3 Multitasking OS

The CPU switches rapidly between tasks, allowing multiple applications to appear to run simultaneously.

## 2.4 Time-Sharing OS

CPU time is divided into small time slices and shared among multiple users or processes.

- Provides quick response and interactive access.
- Multi-user systems are commonly based on time-sharing.

## 2.5 Interactive OS

Allows users to interact with running programs and receive responses directly.

## 2.6 Multiprocessing OS

Uses two or more processors or CPU cores to execute processes in parallel.

- Increases throughput and processing speed.
- Shared resources require synchronization.

## 2.7 Real-Time OS (RTOS)

Processes tasks within specified time limits (deadlines).

- **Hard real-time:** Missing a deadline is unacceptable.
- **Soft real-time:** Missing a deadline reduces performance but is tolerable.

## 2.8 Distributed OS

Manages multiple network-connected computers and presents their resources as a unified system.

**Advantages:**

- Resource sharing.
- Load balancing.
- Parallel processing.
- Improved scalability and fault tolerance.

## 2.9 Multiprogramming vs Multitasking

| Multiprogramming | Multitasking |
| --- | --- |
| Main goal is CPU utilization. | Main goal is responsiveness. |
| CPU switches especially when a job waits for I/O. | CPU switches using time slices or other scheduling events. |
| Multiple jobs reside in memory. | Multiple tasks appear to run simultaneously. |

## 2.10 Spooling

**Simultaneous Peripheral Operations On-Line (SPOOL)** stores jobs temporarily on disk so that a slow peripheral can process them one by one.

- Allows the CPU to continue other work.
- Commonly used for print queues.

# 3. OS Services

| Service | Purpose |
| --- | --- |
| User interface | Allows interaction through CLI or GUI. |
| Program execution | Loads, executes and terminates programs. |
| I/O operations | Provides controlled access to devices. |
| File manipulation | Creates, reads, writes and deletes files. |
| Communication | Allows processes to exchange data. |
| Error detection | Detects hardware and software errors. |
| Resource allocation | Allocates CPU, memory and devices. |
| Accounting | Records resource usage. |
| Protection and security | Controls access to resources. |

# 4. System Calls

A **system call** is a request made by a user program to the kernel for an OS service.

## 4.1 Types of System Calls

| Type | Purpose | UNIX examples |
| --- | --- | --- |
| Process control | Create or terminate processes. | `fork()`, `exec()`, `exit()` |
| File management | Access and modify files. | `open()`, `read()`, `write()` |
| Device management | Access and control devices. | `ioctl()` |
| Information maintenance | Obtain or modify system information. | `getpid()`, `time()` |
| Communication | Exchange data between processes. | `pipe()`, `socket()` |
| Protection | Control access permissions. | `chmod()` |

## 4.2 Execution of a System Call

1. A user program requests an OS service.
2. A system-call instruction transfers control to the kernel.
3. CPU switches from user mode to kernel mode.
4. Kernel performs the requested operation.
5. Control and result return to the user program.

> [!example]- Example
> When a program calls `read()`, the kernel checks the file descriptor, reads the requested data and returns the result.

## 4.3 Interrupt and Trap

- **Interrupt:** An asynchronous signal, usually from hardware, that requests CPU attention.
- **Trap:** A synchronous transfer to the kernel caused by an instruction, exception or software request.

# 5. Dual-Mode Operation

The CPU supports different execution modes to protect the system.

| User mode | Kernel mode |
| --- | --- |
| Runs application programs. | Runs privileged OS code. |
| Restricted hardware access. | Full hardware access. |
| Cannot execute privileged instructions. | Can execute privileged instructions. |

A **mode bit** or processor privilege level indicates the current mode.

**Need for dual-mode operation:**

- Prevents programs from directly modifying critical system resources.
- Protects the kernel and other processes.
- Allows controlled hardware access through system calls.

**Multi-mode operation:** Provides additional privilege levels for finer control and virtualization.

## 5.1 Mode Switching vs Context Switching

| Mode switching | Context switching |
| --- | --- |
| Changes CPU privilege mode. | Changes the running process or thread. |
| May occur without changing the process. | Saves and restores execution context. |
| Occurs during system calls and interrupts. | Occurs during scheduling. |

# 6. OS Structure

## 6.1 Monolithic OS

Most OS services run within a single kernel address space.

- Fast communication between components.
- A faulty kernel component can affect the entire system.
- Difficult to maintain compared to smaller isolated components.

```text
Applications
     ↓
Monolithic Kernel
(Process, Memory, File, Drivers)
     ↓
Hardware
```

## 6.2 Layered OS

The OS is divided into layers. Each layer uses services provided by lower layers.

- Easier to design, test and maintain.
- Communication through multiple layers can reduce performance.

```text
User Interface
      ↓
System Services
      ↓
Resource Management
      ↓
Device Management
      ↓
Hardware
```

## 6.3 Microkernel OS

Only essential services such as scheduling, basic memory management and IPC run in the kernel. Other services run in user space.

- Improved reliability, portability, flexibility and extensibility.
- Message passing between services adds overhead.

```text
Applications | User-space Services
             ↓ IPC
         Microkernel
             ↓
          Hardware
```

## 6.4 Comparison

| Monolithic | Layered | Microkernel |
| --- | --- | --- |
| Most services inside kernel. | Services arranged in layers. | Minimal services inside kernel. |
| Direct internal calls. | Layer-based communication. | IPC between services. |
| Fast internal communication. | Easy debugging. | Better fault isolation. |

## 6.5 Virtual Machine (VM)

A **virtual machine** is a software-based computer that runs its own operating system using virtualized hardware.

A **hypervisor** creates and manages virtual machines.

```text
VM 1           VM 2
Guest OS       Guest OS
       Hypervisor
        Hardware
```

**Advantages:**

- Multiple OSs can run on the same hardware.
- Isolation between virtual machines.
- Efficient resource sharing and testing.

**Disadvantage:** Virtualization consumes additional resources and may introduce overhead.

# 7. Kernel, Shell and Booting

- **Kernel:** Core part of the OS that manages CPU, memory, devices and system calls.
- **Shell:** Interface that interprets user commands and starts programs.

## 7.1 Booting

Booting is the process of loading an operating system into memory and starting it.

1. BIOS/UEFI initializes hardware and performs basic checks.
2. Firmware starts the bootloader.
3. Bootloader loads the OS kernel into memory.
4. Kernel initializes drivers and resources.
5. System services and the user interface start.

In a multi-boot system, the **bootloader** allows selection of the operating system.

# 8. Case Study

## 8.1 UNIX

- Multi-user and multitasking operating system.
- Traditional UNIX uses a monolithic kernel.
- Supports hierarchical files, permissions and command-line shells.
- Processes are created using `fork()`.

Linux uses a modular monolithic kernel.

### Forking

`fork()` creates a child process from a parent process. Both continue execution from the call.

- Returns 0 to the child.
- Returns the child's PID to the parent.
- Returns -1 if creation fails.

### Orphan Process

A running child process whose parent has terminated. It is adopted by an appropriate system process.

### Zombie Process

A terminated process whose parent has not yet collected its exit status. Its process-table entry remains until collected.

### Daemon Process

A background process that provides a system service without direct user interaction.

## 8.2 Windows

- Supports multitasking, multiprocessing and multithreading.
- Uses a hybrid Windows NT kernel.
- Provides graphical and command-line interfaces.
- Uses access controls for resource protection.
