---
subject: Compiler Design
Weightage: VERY LOW
Comments:
Links:
---

# Runtime Environments
## 6.1 Source Language Issues
### 6.1.1 Activation Tree
An activation tree represents the sequence of procedure (function) calls during program execution. Each execution of a procedure is called an activation. Activations may be non-overlapping, nested, or recursive, depending on how functions call each other.
#### Properties
- Each node represents an activation of a procedure.
- The root represents the activation of the main function.
- A node for procedure x is the parent of node for procedure y if control flows from x to y.
## 6.2 Control Stack & Activation Records
### 6.2.1 Control Stack
Control stack or runtime stack is used to keep track of the active procedure activations i.e the procedures whose execution have not been completed. When a procedure is called, an activation record (stack frame) is pushed onto the stack. When the procedure finishes, the activation record is removed from the stack. 
## 6.3 Storage Organization
### 6.3.1 Runtime Environment Organization
Runtime memory is divided into different regions to store program data during execution.
- **Target code:** compiled program instructions (fixed at compile time)
- **Static data:** global and static variables
- **Stack:** automatic variables and activation records
- **Heap:** dynamically allocated memory
### 6.3.2 Activation Records
An activation record stores information required for a single procedure execution, including:
- Local variables
- Temporary values used during expression evaluation
- Machine status information before the procedure call
- Access link for accessing non-local variables
- Control link pointing to the caller’s activation record
- Return value
- Actual parameters passed to the procedure
## 6.4 Storage Allocation
### 6.4.1 Static Storage Allocation
Memory locations for variables are determined at compile time. Each variable is bound to the same memory location during all procedure activations.
- Memory is allocated once before execution begins
- Values of local variables can remain across procedure calls
- Does not support recursion
- Size of data must be known at compile time
Ex: FORTRAN was designed to permit static storage allocation.
### 6.4.2 Stack Storage Allocation
Memory is managed using a stack structure where activation records are pushed and popped as procedures are called and completed.
- Each procedure activation receives fresh storage and Support recursion
- Efficient management of local variables and parameters
### 6.4.3 Heap Storage Allocation
Memory can be allocated and deallocated at any time during program execution.
- Used for dynamic data structures such as linked lists and trees
- Supports recursion and dynamic memory usage
## 6.5 Parameter Passing
Parameter passing is the mechanism used to transfer data between the calling procedure and the called procedure.
- ****Formal Parameter:**** Variables that take the information passed by the caller procedure are called formal parameters. These variables are declared in the definition of the called function.
- ****Actual Parameter:**** Variables whose values and functions are passed to the called function are called actual parameters. These variables are specified in the function call as arguments.
### 6.5.1 Call By Reference
The address of the actual parameter is passed to the function. Any modification inside the function affects the original variable.
### 6.5.2 Call By Value
The value of the actual parameter is copied into the formal parameter. Changes inside the function do not affect the original variable.
### 6.5.3 Call By Copy-Restore
Values are copied to the formal parameters during the call and copied back to the actual parameters when the function returns.
### 6.5.4 Call By Name
Actual parameters are substituted for formal parameters in the function body and evaluated only when needed. This mechanism is mainly theoretical and not supported in most modern languages. This concept is mainly theoretical and is not directly supported in modern programming languages like C++. Therefore, no direct implementation is provided.
We can simulate Call by Name behavior using macros (approximation).
- Macro directly substitutes x and y
- No parameter passing -> behaves like call by name
### 6.5.5 Advantages
- Improves portability by providing an abstraction layer between the compiled program and the operating system.
- Manages system resources such as memory and CPU efficiently.
- Supports dynamic memory allocation during program execution.
- Can automatically free unused memory through garbage collection.
- Provides mechanisms for handling exceptions and runtime errors.
### 6.5.6 Disadvantages
- Introduces performance overhead due to additional runtime processing.
- Some runtime environments may depend on specific platforms.
- Debugging can become more complex because of the abstraction layer.
- Compatibility issues may arise with certain operating systems or hardware.
- Different versions of runtime environments can create versioning problems.

## Related files
- [[02 Lexical Analysis]]
- [[03 Syntax Analysis]]
- [[04 Syntax Directed Translation]]
- [[05 Type Checking]]
- [[07 Intermediate Code Generation]]
- [[08 Code Optimization]]
- [[09 Code Generation]]
- [[CD syllabus]]
- [[CD-CA3-QNA]]
- [[CD-QB]]
- [[Practice Set]]
