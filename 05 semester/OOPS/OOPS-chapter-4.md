# Unit 4 – MVC & OO Language Features

## Model-View-Controller (MVC)

MVC separates an application into three responsibilities. **Model** manages data, state and business logic. **View** presents information. **Controller** handles user input and invokes model operations or selects a view.

```mermaid
flowchart LR
    User --> Controller
    Controller --> Model
    Model --> View
    View --> User
```

Example: in a drawing editor, the model stores shapes, the view renders them and the controller processes mouse clicks. Advantages include separation of concerns, independent testing, multiple views of the same data and maintainability. Extra layers can be unnecessary for very small applications.

## Commands as Methods and Objects

A command as a method directly invokes an action, e.g. `canvas.add(shape)`. It is simple but provides no independent object representing the request.

A **Command object** encapsulates a request and its receiver or parameters. It supports queuing, logging, undo/redo and deferred execution.

### Drawing application with undo/redo

The model owns shapes; a command adds/removes a shape; the controller maintains undo and redo stacks. The view can render the model's current shapes.

```java
import java.util.*;

interface Shape { void draw(); }

class Circle implements Shape {
    public void draw() { System.out.println("Circle"); }
}

class Canvas {
    final List<Shape> shapes = new ArrayList<>();
    void render() { shapes.forEach(Shape::draw); }
}

interface Command {
    void execute();
    void undo();
}

class AddShape implements Command {
    final Canvas canvas;
    final Shape shape;
    AddShape(Canvas c, Shape s) { canvas = c; shape = s; }
    public void execute() { canvas.shapes.add(shape); }
    public void undo() { canvas.shapes.remove(canvas.shapes.size()-1); }
}

class Editor {
    private final Deque<Command> undo = new ArrayDeque<>();
    private final Deque<Command> redo = new ArrayDeque<>();
    void run(Command c) {
        c.execute(); undo.push(c); redo.clear();
    }
    void undo() {
        if (!undo.isEmpty()) {
            Command c = undo.pop(); c.undo(); redo.push(c);
        }
    }
    void redo() {
        if (!redo.isEmpty()) {
            Command c = redo.pop(); c.execute(); undo.push(c);
        }
    }
}
```

This simplified console model assumes all changes go through the editor and are undone in reverse order. Polymorphism handles different shapes and commands. MVC separates input, model and rendering; Command maintains history.

## JVM, JRE and JDK

**JVM** is the abstract machine specification and its implementation that executes Java bytecode. JVM implementations are platform-specific, while bytecode is portable across compatible JVMs. **JRE** denotes the runtime environment (JVM and libraries). **JDK** includes the runtime and development tools such as `javac` and `java`.

```mermaid
flowchart TD
    A[Java source .java] --> B[javac compiler]
    B --> C[Bytecode .class]
    C --> D[Class loader and verifier]
    D --> E[Interpreter / JIT compiler]
    E --> F[Native execution]
```

Java is compiled to bytecode, then interpreted and/or JIT-compiled into machine code. C++ is typically compiled directly into native code. The standard javac compiler is written primarily in Java. Java is robust through type checking, exception handling, automatic memory management and runtime checks.

Class loaders load class definitions on demand: bootstrap (core classes), platform (platform libraries) and application (application classpath). A class's identity includes its defining class loader. Object layout, field offsets and dispatch tables are common implementation mechanisms for OO features (see Unit 3).

## Java Fundamentals

`public static void main(String[] args)` is the conventional entry point: public permits access, static avoids creating an instance, void returns no value, and args contains command-line arguments as strings. Overloaded main methods are permitted. A normal source file may contain at most one public top-level class with matching filename.

```java
import java.util.Arrays;

class Main {
    public static void main(String[] args) {
        int[] a = new int[args.length];
        for (int i = 0; i < a.length; i++)
            a[i] = Integer.parseInt(args[i]);
        Arrays.sort(a);
        System.out.println(Arrays.toString(a));
    }
}
```

`java Main 5 1 3` prints `[1, 3, 5]`. Arrays are objects, fixed-size and zero-indexed. Valid declarations: `int[] a`, `int a[]`, `float[] f = new float[3]`, `int[][] m = {{2,7,6},{9,3,45}}`. Invalid: `int a[3]`, `new float(3)`, `new float[]` without an initializer.

| Type | Bits / values |
| --- | --- |
| byte, short, int, long | 8, 16, 32, 64 |
| float, double | 32, 64 |
| char | 16, unsigned 0–65535 |
| boolean | true or false |

Literals represent fixed values, e.g. `12`, `2.5`, `'A'`, `true`, `"abc"`, `null`. Identifiers cannot start with digits or be keywords (`2name`, `class` invalid). `>>>` is unsigned right shift; `10 % 3` is 1. All classes except Object itself ultimately inherit Object.

Widening conversion is implicit (e.g. `double d = 5;`); narrowing requires explicit casting (`int i = (int) 5.9;`, gives 5). Numeric promotion can convert operands to wider types.

### Strings and wrappers

`String` is immutable; `StringBuffer` is mutable and synchronised; `StringBuilder` is mutable and generally preferable for single-threaded construction. Immutability enables safe sharing, pooling and stable hash values. `new String("WBUT")` creates a String object on the heap; its length is 4. The literal may be pooled.

```java
String s = "Java";
s.concat(" OOP");
StringBuffer b = new StringBuffer("Java");
b.append(" OOP");
System.out.println(s);
System.out.println(b);
```

Prints `Java`, `Java OOP`. `StringTokenizer` (java.util) splits a string using delimiters; e.g. `new StringTokenizer("a,b", ",")` returns a and b through `nextToken()`.

Wrapper classes (Byte, Short, Integer, Long, Float, Double, Character, Boolean) represent primitives as objects for collections, utility methods and nullable references. Autoboxing: `Integer n = 5;`; unboxing: `int x = n;`.

### Parameter passing

Java is always **pass-by-value**. Primitive values are copied; object reference values are copied. Mutating an object through the copy affects the original object, but reassigning the parameter does not change the caller's reference. True call-by-reference would allow reassignment of the caller's variable.

```java
class Demo {
    static void change(int x) { x = 9; }
    static void change(int[] a) { a[0] = 9; }
    public static void main(String[] args) {
        int x = 1;
        int[] a = {1};
        change(x); change(a);
        System.out.println(x);
        System.out.println(a[0]);
    }
}
```

Output: 1, 9.

### Standard libraries and tools

`java.lang`: Object, String, Exception, System; automatically imported. `java.util`: Scanner, collections, StringTokenizer. `java.io`: FileReader (characters), InputStream (bytes), DataInputStream (binary primitives). `java.net`: networking; `java.sql`: JDBC; `java.awt` and `javax.swing`: GUI. Declaration order: package, imports, class. `System.out` is a PrintStream object.

JDBC connects Java applications to databases. Two-tier: client → database. Three-tier: client → application server → database. Steps: obtain Connection, prepare statement, execute, process ResultSet, close resources. NetBeans is an IDE for editing, building and debugging applications. Meta-class: Class objects describe types. Historical applet methods `getCodeBase()` and `getDocumentBase()` return the base URL for applet code and the containing document respectively.

## Memory Management and Garbage Collection

| Stack | Heap |
| --- | --- |
| Per-thread call frames | Shared object storage |
| Local values, references, execution state | Objects and arrays |
| Frames removed on return | Unreachable objects eligible for GC |

GC automatically reclaims unreachable objects. Conceptually, the collector starts from GC roots (active stack references, static references, etc.), traces reachable objects and reclaims unreachable memory; some collectors compact or copy objects. Cyclic references can be collected if unreachable from roots. Many collectors organise objects by age; exact algorithms vary.

Setting a reference to null may make an object eligible if no other reachable reference exists. `System.gc()` only requests collection. Historical `finalize()` was intended to run before reclamation but is unreliable and deprecated; use try-with-resources for deterministic resource cleanup. StackOverflowError occurs when call stack capacity is exhausted.

## Exception Handling

An exception disrupts normal program flow. Error usually represents serious runtime failures; Exception represents conditions an application may handle.

```text
Object
  Throwable
    Error
      StackOverflowError
      OutOfMemoryError
    Exception
      IOException
      RuntimeException
        ArithmeticException
        NullPointerException
        ArrayIndexOutOfBoundsException
```

Checked exceptions must be caught or declared; unchecked exceptions (RuntimeException and Error subclasses) need not be. Built-in exceptions are predefined; custom exceptions extend Exception or RuntimeException.

`try` encloses risky code; `catch` handles matching exceptions; `finally` normally executes regardless of outcome, except abrupt JVM termination. An ordinary try requires catch or finally; try-with-resources may stand alone. Catch specific exceptions before general ones. Catching all exceptions is not essential.

`throw` explicitly throws an exception object. `throws` declares potentially propagated exceptions in a method signature. `final` is a modifier; `finally` is a cleanup block; `finalize` is a historical method.

```java
try {
    int n = Integer.parseInt(args[0]);
    try {
        System.out.println(10 / n);
    } catch (ArithmeticException e) {
        System.out.println("Division by zero");
    }
} catch (NumberFormatException | ArrayIndexOutOfBoundsException e) {
    System.out.println("Invalid input");
} finally {
    System.out.println("Done");
}
```

### User-defined exceptions

```java
class NegativeException extends Exception {
    NegativeException(String msg) { super(msg); }
}

class NotEqualException extends Exception {}

class Demo {
    static void validate(int n) throws NegativeException {
        if (n < 0) throw new NegativeException("Negative number");
    }
    static void compare(int a, int b) throws NotEqualException {
        if (a != b) throw new NotEqualException();
    }
    public static void main(String[] args) {
        try {
            validate(new java.util.Scanner(System.in).nextInt());
            compare(2, 3);
        } catch (NegativeException e) {
            System.out.println(e.getMessage());
        } catch (NotEqualException e) {
            System.out.println("Not equal");
        }
    }
}
```

## Threads and Multithreading

A thread is a unit of execution within a process. Threads share heap memory but have independent call stacks. Multithreading enables concurrent tasks; parallel execution is possible on multiple cores.

Create threads by extending Thread or implementing Runnable. Runnable is generally preferable because it separates tasks from threads and leaves class inheritance available. `start()` schedules a new thread; direct `run()` invocation does not.

```java
class Worker extends Thread {
    public void run() { System.out.println("Worker"); }
}

class Roots implements Runnable {
    public void run() {
        for (int i = 1; i <= 30; i++)
            System.out.println(Math.sqrt(i));
    }
}

class Demo {
    public static void main(String[] args) throws InterruptedException {
        Thread a = new Worker();
        Thread b = new Thread(new Roots());
        a.start(); b.start();
        System.out.println("Main thread");
        a.join(); b.join();
    }
}
```

### Thread life cycle

NEW → RUNNABLE (ready or running) → TERMINATED. A RUNNABLE thread may enter BLOCKED (waiting for monitor), WAITING (wait/join without timeout) or TIMED_WAITING (sleep/timed wait), then return to RUNNABLE after the condition is satisfied. A terminated thread cannot restart. `isAlive()` tests whether started and not terminated; MAX_PRIORITY is 10. `sleep()` pauses without releasing held monitors; `join()` waits for another thread to finish.

### Synchronisation and communication

`synchronized` acquires an object's monitor (class monitor for static synchronized methods), protecting shared critical sections and visibility. It prevents races when all accesses use the same lock.

`wait()`, `notify()` and `notifyAll()` belong to Object. They require ownership of the monitor. wait releases that monitor and reacquires it before returning. notify wakes one waiter; notifyAll wakes all. Test conditions in a loop.

```java
class Buffer {
    private int value;
    private boolean full;
    synchronized void put(int n) throws InterruptedException {
        while (full) wait();
        value = n; full = true; notifyAll();
    }
    synchronized int take() throws InterruptedException {
        while (!full) wait();
        full = false; notifyAll(); return value;
    }
}
```

Producer calls put and consumer calls take. This one-slot buffer prevents overwriting unread data or reading an empty buffer.

## Remaining One-Mark Outputs

- Box dimensions 5 × 1 × 5: volume 25.
- Outer static data 10 × local Inner data 20: 200.
- `names[--x] += "."` with x = 1: modifies Fred to Fred.
- The question's `pi_r_r` is an undeclared identifier as written. If intended as `pi*r*r`, the mathematical result is 301.5656 (floating-point rounding may affect printed digits).
- `thrown` is not a Java keyword; Throwable is the root of the exception/error hierarchy.
- FORTRAN in the older language-classification MCQ is conventionally classified as procedural, although later versions support OO features.

## Related files
- [[OOPS-chapter-1]]
- [[OOPS-chapter-2]]
- [[OOPS-chapter-3]]
- [[OOPS-chapter-5]]
- [[OOPS-syllabys]]
- [[behavioural]]
- [[creational]]
- [[structural]]
- [[OOP-Answers]]
- [[OOPS-QB]]
- [[OOPS-Questions]]
