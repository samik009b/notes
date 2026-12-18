---

subject: Compiler Design
Studied: false
revised: 0
Weightage: VERY LOW
Comments: Theory based chaoter, no need to revise thoroughy. Only Type Checking definition and types found in old PYQ
Links:
---

> Check [[#Related files]]

# Type Checking
## 5.1 Type Checking
Type checking is the process of verifying that the types of all variables, expressions, and functions are according to the rules of the programming language. It means operations operate on compatible data types, which helps in preventing errors and hence ensures correctness of the program. 

Both techniques have different advantages concerning error detection and flexibility of programs. Type checking is targeted towards:
- Compiler can detect meaningless or invalid code.
- Provide useful compile-time information like memory alignment that can result in more efficient machine instructions.
- Types can serve as a form of documentation.
- Types allow programmers to think about programs at a higher level than the bit or byte.
### 5.1.1 Dynamic Type Checking
A programming language is said to use static typing when type checking is performed during compile-time as opposed to run-time. Examples of languages that use static typing include C, C++, C#, Java, Fortran, Pascal, and Haskell.
### 5.1.2 Static Type Checking
A programming language is said to use dynamic typing when type checking is performed at run-time (also known as "late-binding") as opposed to at compile-time. Examples of languages that use dynamic typing include Javascript, Lisp, Perl, PHP, Python, Ruby, and Smalltalk.
## 5.2 Conversion
Conversion from one type to another type is known as **implicit** if it is to be done automatically by the compiler. Implicit type conversions are also called ****Coercion**** and coercion is limited in many languages.
**Example**: An integer may be converted to a real but real is not converted to an integer.
Conversion is said to be ****Explicit**** if the programmer writes something to do the Conversion.

## 5.3 Type Checker Specifications
A type checker is a component of the semantic analyzer of a compiler that verifies whether the constructs of a program follow the type rules of the programming language. It assigns types to expressions and detects type-related errors before code generation.

A simple type checker is specified using **Syntax-Directed Definitions (SDD)**, where a type attribute is associated with each grammatical construct.

### 1. Type expressions
Type expressions represent the data types of different program elements. They include,
- Basic types: `integer`, `float`, `char`, `boolean`.
- Constructed types: arrays, pointers, records and functions.
- `void`: represents the absence of a value.
### 2. Type checking of expressions
The type checker determines the resulting type of an expression based on the types of its operands and the operator used.

|Expression|Resulting type|
|---|---|
|integer + integer|integer|
|integer + float|float|
|float + float|float|
|boolean AND boolean|boolean|
|integer AND boolean|type_error|

### 3. Type checking of statements
The type checker ensures that statements follow the language's type rules.

- **Assignment:** The right-hand expression must be type-compatible with the left-hand variable.
- **Conditional statement:** The condition must have an acceptable condition type, typically boolean.
- **Loop statement:** The loop condition must satisfy the required type rules.
    

### 4. Type checking of arrays
The type checker verifies that the indexed variable is an array and that the index is of an appropriate integer type. The resulting expression has the type of the array element.

### 5. Type checking of functions
The type checker verifies that the number and types of actual arguments match the formal parameters and that the returned value is compatible with the declared return type.

### 6. Type conversion
When operands have different types, the type checker performs permitted conversions.
- **Implicit conversion (coercion):** Automatically converts one type into another.
- **Explicit conversion (casting):** Conversion explicitly requested by the programmer.

### 8. Error detection and reporting
If any construct violates the specified type rules, the type checker generates a `type_error` and reports an appropriate diagnostic message.
Thus, a simple type checker ensures the **semantic correctness of types** in a source program before intermediate code generation.

## Related files
- [[02 - Lexical Analysis]]
- [[03 - Syntax Analysis]]
- [[04 - Syntax Directed Translation]]
- [[06 - Runtime Environments]]
- [[07 - Intermediate Code Generation]]
- [[08 - Code Optimization]]
- [[09 - Code Generation]]

[[05 - Type Checking#Type Checking|Go to top]]
