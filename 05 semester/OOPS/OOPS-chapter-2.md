# Unit 2 – Object-Oriented Programming Features

## Features of OOP

**Object-oriented programming** organises programs around objects that contain state and behaviour. A class is a blueprint that defines fields and methods. An object is an instance of a class with its own identity, state and behaviour.

- **Abstraction:** Exposes essential features and hides unnecessary details.
- **Encapsulation:** Bundles data and operations together and controls access to the internal state.
- **Inheritance:** Creates a specialised class from an existing class, enabling reuse and an IS-A relationship.
- **Polymorphism:** Allows a common operation or interface to have different implementations.
- **Object identity:** Distinguishes separate objects even when their state is identical.
- **Message passing:** Objects communicate by invoking methods on one another.

Java is object-oriented because its programs use classes, objects, encapsulation, inheritance and polymorphism. It is not purely object-oriented because it also supports primitive values and static members.

## Procedural vs Object-Oriented Programming

| Procedural programming | Object-oriented programming |
| --- | --- |
| Focuses on functions and procedures | Focuses on objects and responsibilities |
| Data and functions often separate | Data and behaviour grouped in classes |
| Commonly top-down decomposition | Often decomposed into interacting objects |
| Data hiding must be arranged separately | Access control and encapsulation supported directly |
| Reuse through functions | Reuse through composition, inheritance and interfaces |
| Examples: C, Pascal | Examples: Java, C++ |

## Encapsulation and Data Hiding

A class hides its representation by declaring fields private and exposing controlled public methods. This prevents direct invalid modification and allows invariants to be enforced.

```java
class Account {
    private double balance;

    public void deposit(double amount) {
        if (amount > 0) balance += amount;
    }

    public double getBalance() {
        return balance;
    }
}
```

Encapsulation is not merely making fields private and adding setters: methods must protect the validity of the state. Data abstraction describes the behaviour visible to clients; encapsulation controls how clients access that behaviour.

### Access modifiers

| Modifier | Same class | Same package | Subclass outside package | Unrelated outside package |
| --- | --- | --- | --- | --- |
| private | Yes | No | No | No |
| default (package-private) | Yes | Yes | No | No |
| protected | Yes | Yes | Yes, subject to subclass access rules | No |
| public | Yes | Yes | Yes | Yes |

Outside its package, a subclass accesses protected instance members through itself or an appropriate subclass-typed reference. Default access is the most restrictive access allowing other classes in the same package to access the member.

## Object Identity and Equality

Object identity means two references denote the same object. Object equality means two objects are considered logically equivalent.

`==` compares primitive values or reference identity. `equals( )` compares logical equality when a class overrides it; the default `Object.equals()` compares identity.

```java
String a = new String("Java");
String b = new String("Java");
System.out.println(a == b);
System.out.println(a.equals(b));
```

Output: `false`, then `true`. Classes overriding `equals()` should also override `hashCode()` consistently.

## Polymorphism

### Compile-time polymorphism (overloading)

Methods have the same name but different parameter lists. The compiler chooses the method using the declared argument types. Return type alone cannot distinguish overloaded methods.

```java
class Paint {
    void color(int x) { System.out.println(x); }
    void color(int x, int y) { System.out.println(x + y); }
    void color(int x, int y, int z) {
        System.out.println(x + y + z);
    }
}
```

Advantages: readability, flexibility and compile-time selection. Disadvantages: ambiguous overload resolution and possible confusion caused by implicit conversions.

### Runtime polymorphism (overriding)

A subclass supplies a new implementation of an inherited instance method with a compatible signature and return type. The actual object's type determines the implementation at runtime.

```java
class Animal {
    public void sound() { System.out.println("Animal"); }
}

class Dog extends Animal {
    @Override
    public void sound() { System.out.println("Bark"); }
}

class Demo {
    public static void main(String[] args) {
        Animal a = new Dog();
        a.sound();
    }
}
```

Output: `Bark`.

**Dynamic method dispatch** is the runtime mechanism that selects the overridden instance method based on the actual object. The reference type determines which members are accessible at compile time. Private methods are not overridden, static methods are hidden, and final methods cannot be overridden. An overriding method cannot reduce the visibility of the parent method.

Advantages: extensibility, loose coupling and substitutability. Disadvantages: behaviour may be harder to trace and dispatch can introduce overhead, although JVM optimisation often reduces it.

| Overloading | Overriding |
| --- | --- |
| Different parameter lists | Same parameter list |
| Compile-time binding (early) | Runtime binding (late) |
| Inheritance not required | Requires inheritance or interface implementation |
| Return type alone insufficient | Same or covariant return type |
| Static methods may be overloaded | Static methods cannot be overridden |

### Shape area program

```java
abstract class Shape {
    double dimension1, dimension2, area;

    Shape(double d1, double d2) {
        dimension1 = d1;
        dimension2 = d2;
    }

    abstract void calculate_area();
}

class Circle extends Shape {
    Circle(double r) { super(r, 0); }

    void calculate_area() {
        area = Math.PI * dimension1 * dimension1;
    }
}

class Triangle extends Shape {
    Triangle(double b, double h) { super(b, h); }

    void calculate_area() {
        area = 0.5 * dimension1 * dimension2;
    }
}

class Demo {
    public static void main(String[] args) {
        Shape[] shapes = {new Circle(5), new Triangle(4, 6)};
        for (Shape s : shapes) {
            s.calculate_area();
            System.out.println(s.area);
        }
    }
}
```

## Constructors

A constructor initialises a newly created object. It has the same name as the class and no return type. Constructors may be overloaded but are not inherited or overridden.

A no-argument constructor accepts no parameters. A parameterised constructor accepts values to initialise fields. A default constructor is generated by the compiler only if no constructor is explicitly declared.

```java
class Student {
    int id;
    String name;

    Student() {
        this(0, "Unknown");
    }

    Student(int id, String name) {
        this.id = id;
        this.name = name;
    }
}
```

A declaration such as `void Student()` is an ordinary method, not a constructor. The historical `finalize()` mechanism was intended for cleanup before reclamation, but execution is not guaranteed; it should not be used for resource management.

## this and super

`this` refers to the current object. It distinguishes fields from shadowing parameters, passes the current object and invokes another constructor using `this(...)`.

`super` accesses superclass members and invokes superclass constructors through `super(...)`. Neither can be used as an instance reference in a static context.

```java
class Parent {
    int x = 10;
    void show() { System.out.println(x); }
}

class Child extends Parent {
    int x = 20;
    void show() {
        super.show();
        System.out.println(this.x);
    }
}
```

Calling `new Child().show()` prints `10` and `20`.

## static and final

`static` associates members with the class rather than individual objects. Static methods cannot directly access instance members without an object reference.

```java
class Counter {
    static int count;
    Counter() { count++; }
    static int getCount() { return count; }
}
```

After creating two Counter objects, `Counter.getCount()` returns 2.

`final` prevents reassignment of a variable, overriding of a method or inheritance of a class. A final reference can still refer to a mutable object. `static final` is often used for class constants.

## Packages

A package groups related classes and interfaces into a namespace. Packages prevent naming conflicts, improve organisation and provide package-level access control.

`mathops/Calculator.java`:

```java
package mathops;

public class Calculator {
    public static int add(int a, int b) { return a + b; }
    public static int sub(int a, int b) { return a - b; }
    public static int mul(int a, int b) { return a * b; }
    public static double div(int a, int b) { return (double) a / b; }
}
```

`Main.java`:

```java
import mathops.Calculator;

class Main {
    public static void main(String[] args) {
        System.out.println(Calculator.add(2, 3));
    }
}
```

Compile from the parent directory with `javac mathops/Calculator.java Main.java`, then `java Main`. Similarly, create `school.student.Student` and `school.staff.Teacher` in matching directory structures and import each in the application. Wildcard imports do not import subpackages.

## Additional One-Mark Concepts

- `charAt(i)` returns the character at index i; `setCharAt(i,c)` changes a character in `StringBuffer` or `StringBuilder`, not `String`.
- Autoboxing converts a primitive to its wrapper (`Integer n = 5`); unboxing converts the wrapper back (`int x = n`).
- The expression `(long)x / y * 2`, with `y` of type double, has type double due to numeric promotion.
- If fields `a = 4` and `b = 1` are shadowed by parameters and the method assigns `a = a; b = b;`, `this.a + this.b` remains 5.
- `main()` can be overloaded; the conventional Java launcher entry point is `public static void main(String[] args)`.
- An ordinary class `class Test {}` receives a package-private `Test()` default constructor.

## Related files
- [[OOPS-chapter-1]]
- [[OOPS-chapter-3]]
- [[OOPS-chapter-4]]
- [[OOPS-chapter-5]]
- [[OOPS-syllabys]]
- [[behavioural]]
- [[creational]]
- [[structural]]
- [[OOP-Answers]]
- [[OOPS-QB]]
- [[OOPS-Questions]]
