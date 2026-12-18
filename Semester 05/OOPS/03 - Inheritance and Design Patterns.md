---

subject: OOPS
Studied: true
revised: 0
Weightage: HIGH
Comments: Easy and very important
Links:
---

> Check [[#Related files]]

# Unit 3 – Inheritance & Design Patterns

## Inheritance in OO Design

Inheritance allows a subclass to acquire and specialise accessible members of a superclass. It represents an **IS-A relationship**. In Java, `extends` is used for class inheritance and `implements` for interface implementation.

| Type | Structure | Java support |
| --- | --- | --- |
| Single | A → B | Classes |
| Multilevel | A → B → C | Classes |
| Hierarchical | A → B, A → C | Classes |
| Multiple | A and B → C | Interfaces, not multiple superclass inheritance |
| Hybrid | Combination of types | Possible using interfaces |

Java avoids multiple class inheritance to prevent conflicts such as the diamond problem, where two parent classes supply conflicting implementations of the same method. A class can implement multiple interfaces; conflicting default methods must be explicitly resolved.

Inheritance should model substitutability: a subtype must honour the contract of its parent. Use composition for HAS-A relationships instead of inheriting purely for reuse.

### Overriding rules

An overriding method must have a compatible signature, cannot reduce visibility, and must return the same type or a covariant reference type (a subtype of the original return type). It cannot introduce broader or new checked exceptions. Unchecked exceptions are allowed even if the parent declares none.

```java
class Animal {
    protected Animal copy() { return new Animal(); }
    void show() { System.out.println("Animal"); }
}

class Dog extends Animal {
    @Override
    public Dog copy() { return new Dog(); }

    @Override
    void show() {
        super.show();
        System.out.println("Dog");
    }
}
```

Calling `new Dog().show()` prints `Animal` followed by `Dog`. The `copy()` method demonstrates a covariant return type.

## Abstract Classes and Interfaces

An **abstract class** cannot be directly instantiated. It can have abstract and concrete methods, constructors, instance fields and static members. An abstract method has no body. A subclass that does not implement every inherited abstract method must itself be abstract.

An **interface** defines a contract that implementing classes must satisfy. Interfaces cannot be instantiated and have no constructors. Interface fields are implicitly public, static and final. Ordinary bodyless methods are implicitly public and abstract. Interfaces can also contain default and static methods, and modern Java supports private helper methods with bodies.

| Abstract class | Interface |
| --- | --- |
| Extended using extends | Implemented using implements |
| Class can extend only one | Class can implement multiple |
| Can have instance fields | Fields are constants |
| Can define constructors | No constructors |
| Supports shared state and implementation | Defines contracts across unrelated classes |

An interface can extend multiple interfaces. An abstract class may contain no abstract methods or even no methods at all. Abstract constructors are not valid.

### Perimeter program

```java
interface Perimeter {
    double calculate();
}

class Circle implements Perimeter {
    double r;
    Circle(double r) { this.r = r; }
    public double calculate() { return 2 * Math.PI * r; }
}

class Rectangle implements Perimeter {
    double l, b;
    Rectangle(double l, double b) {
        this.l = l;
        this.b = b;
    }
    public double calculate() { return 2 * (l + b); }
}

class Demo {
    public static void main(String[] args) {
        Perimeter[] shapes = {new Circle(5), new Rectangle(4, 6)};
        for (Perimeter p : shapes)
            System.out.println(p.calculate());
    }
}
```

Interfaces reduce coupling: clients depend on a contract rather than the implementing class. They support interchangeable implementations and testing.

### Employee program

```java
interface Payable {
    double salary();
}

abstract class Employee implements Payable {
    String name;
    Employee(String name) { this.name = name; }
}

class Manager extends Employee {
    Manager(String name) { super(name); }
    public double salary() { return 50000; }
}

class Labour extends Employee {
    int hours;
    Labour(String name, int hours) {
        super(name);
        this.hours = hours;
    }
    public double salary() { return hours * 200; }
}
```

### final vs abstract

`final` prevents variable reassignment, method overriding or class inheritance. `abstract` requires implementation by a concrete subclass. A class or method cannot be both abstract and final. An interface cannot be final.

```java
class Parent {
    final int LIMIT = 100;
    final void show() { System.out.println(LIMIT); }
}

final class Child extends Parent {}
```

## Virtual Method Table (VMT)

A virtual method table is a common implementation technique for runtime polymorphism. It maps virtual method slots to implementations. A subclass inherits slots and replaces the entries for overridden methods.

| Method slot | Parent VMT | Child VMT |
| --- | --- | --- |
| show() | Parent.show | Child.show |
| print() | Parent.print | Parent.print |

For `Parent p = new Child(); p.show();`, dynamic dispatch selects the Child implementation through runtime type information. Actual JVM implementations may optimise or use different internal mechanisms; a VMT is a conceptual implementation model, not a Java language requirement.

### Fragile base class problem

Changes in a superclass can unintentionally break subclasses that depend on its internal behaviour. For example, a subclass counting calls to `add()` may double-count if an updated superclass method `addAll()` begins calling `add()` internally. Favour stable contracts, private implementation details, composition and regression testing.

## Design Patterns

A **design pattern** is a reusable, named solution to a recurring software design problem. It describes roles, relationships and trade-offs rather than a fixed code template.

| Category | Purpose | Examples |
| --- | --- | --- |
| Creational | Object creation | Factory Method, Builder, Singleton |
| Structural | Object and class composition | Adapter, Decorator, Composite |
| Behavioural | Communication and responsibilities | Iterator, Observer, Strategy, Command |

Advantages: shared vocabulary, reusable design knowledge, modularity, maintainability and extensibility. Limitations: unnecessary abstraction, extra classes and complexity when used without a real design problem.

### Iterator pattern

The Iterator pattern allows sequential access to an aggregate without exposing its internal representation. The aggregate provides an iterator, which maintains the current traversal position.

Java's `Iterator<T>` requires `hasNext()` (whether another element exists) and `next()` (returns the next element or throws `NoSuchElementException`). `remove()` is optional; `forEachRemaining()` has a default implementation.

```java
import java.util.*;

class Demo {
    public static void main(String[] args) {
        List<String> names = Arrays.asList("A", "B", "C");
        Iterator<String> it = names.iterator();
        while (it.hasNext())
            System.out.println(it.next());
    }
}
```

### Observer pattern

The Observer pattern establishes a one-to-many dependency. The **subject** maintains registered observers and notifies them when its state changes. Observers implement an update operation and react independently. It reduces coupling but requires careful management of subscriptions and notification order.

### Decorator pattern

The Decorator pattern adds responsibilities to an object dynamically by wrapping it in another object implementing the same interface. Unlike subclassing for each combination of features, decorators can be composed at runtime.

### Combined design: notification system

The following system demonstrates inheritance, Iterator, Observer and Decorator together. A subject stores observers; a notification decorator adds logging without modifying the underlying notifier. `Email` inherits the abstract `Notifier` contract.

```java
import java.util.*;

interface Listener {
    void update(String message);
}

abstract class Notifier implements Listener {}

class Email extends Notifier {
    public void update(String message) {
        System.out.println("Email: " + message);
    }
}

class Logged extends Notifier {
    private final Listener inner;
    Logged(Listener inner) { this.inner = inner; }
    public void update(String message) {
        System.out.println("Log: " + message);
        inner.update(message);
    }
}

class Publisher {
    private final List<Listener> listeners = new ArrayList<>();
    void subscribe(Listener l) { listeners.add(l); }
    void unsubscribe(Listener l) { listeners.remove(l); }
    void publish(String message) {
        Iterator<Listener> it = listeners.iterator();
        while (it.hasNext()) it.next().update(message);
    }
}

class Demo {
    public static void main(String[] args) {
        Publisher p = new Publisher();
        p.subscribe(new Logged(new Email()));
        p.publish("New event");
    }
}
```

```mermaid
classDiagram
    Listener <|.. Notifier
    Notifier <|-- Email
    Notifier <|-- Logged
    Logged --> Listener : wraps
    Publisher --> Listener : notifies
    Publisher ..> Iterator : traverses
```

Publisher depends only on Listener, making new observers easy to introduce. Iterator separates traversal from storage, and Decorator permits optional features without modifying existing classes.

## UML Class Relationships

**Association** is a structural relationship between classes, such as Student enrolling in Course. A **link** is an instance of an association, such as a particular student enrolled in a particular course.

**Aggregation** is a weak whole-part relationship: a Department has Teachers, who can exist independently. **Composition** is strong ownership: a House has Rooms whose conceptual lifetime depends on the house.

**Qualified association** uses a qualifier (key) to identify related objects, e.g. a Bank finds a specific Account by account number. The qualifier reduces the multiplicity at the target end.

A **meta-class** describes classes themselves. In Java, `java.lang.Class` objects represent loaded types and provide metadata for reflection, e.g. `String.class.getName()`.

**Message passing** is communication between objects by invoking operations, passing arguments and receiving results.

A UML class diagram shows classes, attributes, operations, visibility (`+` public, `-` private, `#` protected, `~` package-private), relationships and multiplicities (`1`, `0..1`, `0..*`, `1..*`). Generalisation uses a hollow triangle pointing to the parent; interface realisation uses a dashed line with a hollow triangle; association uses a solid line; aggregation uses a hollow diamond and composition a filled diamond at the whole end.

## One-Mark Traps

- A subclass with several superclasses uses multiple inheritance; the term category may appear in older OO modelling questions.
- An inherited protected method returning `int` can be overridden by a public method returning `int`, not a private method or one returning `short`.
- Valid traditional interface declarations include `public float getVol(float x);`, `public void main(String[] args);` and `boolean setFlag(Boolean[] test);`. A static interface method needs a body.
- `public static short stop = 23;` is a valid interface field; it is implicitly final.
- `import java.awt.*;` does not import `java.awt.event.*`.

## Related files
- [[01 - Abstract Data Types]]
- [[02 - Object Oriented Programming Features]]
- [[04 - MVC and OO Language Features]]
- [[05 - Advanced OO Concepts]]

[[03 - Inheritance and Design Patterns#Unit 3 – Inheritance & Design Patterns|Go to top]]
