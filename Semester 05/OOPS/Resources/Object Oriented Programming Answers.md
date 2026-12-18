### Q: Procedural vs Object Oriented Language
| Procedural Oriented Programming                                                            | Object-Oriented Programming                                                               |
| ------------------------------------------------------------------------------------------ | ----------------------------------------------------------------------------------------- |
| In procedural programming, the program is divided into small parts called _functions_.     | In object-oriented programming, the program is divided into small parts called *objects*. |
| Procedural programming follows a _top-down approach_.                                      | Object-oriented programming follows a _bottom-up approach_.                               |
| There is no access specifier in procedural programming.                                    | Object-oriented programming has access specifiers like private, public, protected, etc.   |
| Adding new data and functions is not easy.                                                 | Adding new data and function is easy.                                                     |
| Procedural programming does not have any proper way of hiding data so it is _less secure_. | Object-oriented programming provides data hiding so it is _more secure_.                  |
| In procedural programming, overloading is not possible.                                    | Overloading is possible in object-oriented programming.                                   |
| In procedural programming, there is no concept of data hiding and inheritance.             | In object-oriented programming, the concept of data hiding and inheritance is used.       |
| In procedural programming, the function is more important than the data.                   | In object-oriented programming, data is more important than function.                     |
| Procedural programming is based on the _unreal world_.                                     | Object-oriented programming is based on the _real world_.                                 |
| Procedural programming is used for designing medium-sized programs.                        | Object-oriented programming is used for designing large and complex programs.             |
| Procedural programming uses the concept of procedure abstraction.                          | Object-oriented programming uses the concept of data abstraction.                         |
| Code reusability absent in procedural programming,                                         | Code reusability present in object-oriented programming.                                  |
| *Examples:* C, FORTRAN, Pascal, Basic, etc.                                                | *Examples:* C++, Java, Python, C#, etc.                                                   |
#### Procedural Programming
[Procedural Programming] can be defined as a programming model which is derived from structured programming, based upon the concept of calling procedure. Procedures, also known as routines, subroutines or functions, simply consist of a series of computational steps to be carried out. During a program's execution, any given procedure might be called at any point, including by other procedures or itself.
#### Object-Oriented Programming
[Object-oriented programming] can be defined as a programming model which is based upon the concept of objects. Objects contain data in the form of attributes and code in the form of methods. In object-oriented programming, computer programs are designed using the concept of objects that interact with the real world. Object-oriented programming languages are various but the most popular ones are class-based, meaning that objects are instances of classes, which also determine their types.

---
### Q: What are class, objects ?
#### Class
A class is a blueprint or template used to create objects. It defines the structure that specifies the data members (attributes) and functions (methods) an object will contain.
```java
public class Car {
    String color;
    String model;
    
    public void startEngine() {
        System.out.println("Engine started");
    }
}
```
#### Object
An object is an instance of a class. It represents a real-world entity created using the class blueprint
- Stores actual values for class attributes.
- Allows you to call methods defined in the class.
- Multiple objects can exist from the same class, each holding different data.
```java
class Car {
    void startEngine() {
        System.out.println("engine started");
    }

    void stopEngine() {
        System.out.println("engine stopped");
    }
}

public class Main {
    public static void main(String[] args) {
        Car myCar = new Car();

        myCar.startEngine();
        myCar.stopEngine();
    }
}
```
#### Interface
An interface in Java is a reference type that defines a contract specifying methods that implementing classes must provide. It is used to achieve abstraction and supports multiple inheritance of type.
```java
interface Payment {
	void pay (double amount);
}

class UpiPayment implements Payment {
	void pay (double amount) {
		System.out.println("UPI payment successful");
	}
}

class CardPayment implements Payment {
	void pay (double amount) {
		System.out.println("Card payment successful");
	}
}
```
#### abstract class
An abstract class in Java is a class declared with the abstract keyword that cannot be instantiated directly. It is used to provide a common base for related classes and supports partial abstraction by allowing both abstract methods and methods with implementations. An abstract class can contain:
- Abstract methods, which do not have a method body.
- Concrete methods, which contain an implementation.
- Constructors, instance variables, static methods and final methods.

```java
abstract class Payment {
    protected String transactionId;

    public void logTransaction() {
        System.out.println("Logging transaction...");
    }

    public abstract void pay(double amount);
}

class UpiPayment extends Payment {
    @Override
    public void pay(double amount) {
        logTransaction();
        System.out.println("UPI payment: " + amount);
    }
}
```
> Abstract class is used for classes which shares state and implementation. Interface is used to declare a contract for implementation of classes.
> 
---
### Advantages and Disadvantages of Different Types of Polymorphism
| Type                                   | Advantages                                                                                               | Disadvantages                                                                                      |
| -------------------------------------- | -------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------- |
| Compile-time polymorphism (Overloading | Faster execution, improves code readability, allows methods with the same name but different parameters. | Limited flexibility, requires different parameter lists, cannot achieve runtime dynamic behaviour. |
| Runtime polymorphism (Overriding       | Provides flexibility, supports dynamic method dispatch, improves extensibility and code reusability.     | Slight runtime overhead, harder to debug, requires inheritance and method overriding.              |
### Dynamic Method Dispatch
**Dynamic Method Dispatch** is the mechanism in Java by which a call to an overridden method is resolved at runtime based on the actual object type, rather than the reference variable type. It enables *runtime polymorphism*.
```java
class Animal {
    void sound() {
        System.out.println("Animal sound");
    }
}
        System.out.println("Bark");
class Dog extends Animal {
    @Override
    void sound() {

    }
}

Animal a = new Dog();
a.sound();  // Bark
```
### Finalize
In Java, `finalize()` was historically used to perform cleanup operations before an object was garbage-collected. When an object becomes eligible for garbage collection, the JVM may call `finalize()` before reclaiming its memory.
- It was intended for cleanup before garbage collection.
- Its execution is NOT guaranteed.
```java
class Demo {
    @Override
    protected void finalize() throws Throwable {
        System.out.println("Object is being destroyed");
    }
}
```
### Super Keyword
The `super` keyword in Java is a reference variable used to refer to the immediate parent class object. It is used to access parent *class variables*, *methods* and *constructors* from a child class.
```java
class Animal {
    String name = "Animal";

    Animal() {
        System.out.println("Parent constructor");
    }

    void sound() {
        System.out.println("Animal makes a sound");
    }
}

class Dog extends Animal {
    String name = "Dog";

    Dog() {
        super(); // 3. Calls parent constructor
        System.out.println("Child constructor");
    }

    void display() {
        System.out.println(super.name); // 1. Accesses parent variable
        super.sound(); // 2. Calls parent method

        System.out.println(name);
    }
}
```
### Problem with Multiple Inheritance Using Class
Java does not support multiple inheritance through classes primarily to avoid **ambiguity and the Diamond Problem**.
```java
class A {
    void show() {
        System.out.println("A");
    }
}

class B {
    void show() {
        System.out.println("B");
    }
}

class C extends A, B { ... } /* Invalid in Java */
```
Now if we create object with C,
```java
C obj = new C();
obj.show();
```
But in interfaces, it becomes:
```java
interface A {
    void show();
}

interface B {
    void show();
}

class C implements A, B {
    public void show() {
        System.out.println("Hello");
    }
}
```

### Can a method that does not declare an exception be overridden to throw one?
**No.** A method that does not declare a checked exception cannot be overridden to throw a new or broader checked exception.
However:
- It can throw unchecked exceptions (`RuntimeException` and its subclasses).
- It can throw narrower checked exceptions only if permitted by the parent method's declaration.
Example:
```java
class Parent {
    void display() { }
}

class Child extends Parent {
    @Override
    void display() throws IOException { } // Compilation error
}
```
### Virtual Method Table (VMT)
A Virtual Method Table (VMT) is a table maintained by the runtime system that stores references to the virtual methods of a class. It is used to implement runtime polymorphism and dynamic method dispatch.

Implementation of OOP features:
1. *Inheritance:* A child class inherits the properties and methods of its parent class. Its method table contains inherited methods along with references to overridden methods.
2. *Dynamic Dispatch:* When an overridden method is called, the runtime system uses the actual object's class and its VMT to identify and execute the correct method.
```java
class Animal {
    void sound() {
        System.out.println("Animal sound");
    }
}

class Dog extends Animal {
    @Override
    void sound() {
        System.out.println("Bark");
    }
}

Animal a = new Dog();
a.sound(); // Bark
```
Advantages of VMT:
- Supports runtime polymorphism.
- Enables dynamic method dispatch.
- Facilitates method overriding.
- Promotes code reusability through inheritance.
### Fragile Base Class Problem
**Fragile Base Class Problem:** It is a problem in object-oriented programming where changes made to a parent (base) class unexpectedly break the functionality of its child (derived) classes, even when the child classes are not modified.

**Causes:**
- Changes in the parent class implementation.
- Changes in inherited methods or variables.
- Unexpected interactions between parent and child classes.

**Example:** If a parent class changes the behaviour of a method, a child class that depends on the previous behaviour may start producing incorrect results.

**Disadvantages:**
- Makes code difficult to maintain.
- Creates unexpected bugs in child classes.
- Increases dependency between parent and child classes.
### Iterator Design Pattern
The Iterator Design Pattern is a behavioural design pattern that provides a way to access elements of a collection sequentially without exposing its internal structure.

**Working**
1. The collection stores a group of objects.
2. An iterator is created to traverse the collection.
3. `hasNext()` checks whether more elements are available.
4. `next()` retrieves the next element.
5. Traversal continues until all elements are accessed.
**Java Program**
```java
class StudentCollection {
    private String[] students = {"Sam", "John", "Alex"};

    public Iterator<String> getIterator() {
        return Arrays.asList(students).iterator();
    }
}

public class Main {
    public static void main(String[] args) {
        StudentCollection collection = new StudentCollection();

        Iterator<String> iterator = collection.getIterator();

        while (iterator.hasNext()) {
            System.out.println(iterator.next());
        }
    }
}

// OUTPUT: Sam John Alex
```
**Explanation**
- `StudentCollection` stores the student names.
- `getIterator()` returns an iterator for traversing the collection.
- `hasNext()` checks if another element exists.
- `next()` retrieves the next element.
- The `while` loop traverses the entire collection.

**Advantages**
1. *Encapsulation:* Hides the internal structure of the collection.
2. *Sequential Access:* Allows elements to be accessed one by one.
3. *Code Reusability:* Provides a common traversal mechanism.
4. *Flexibility:* Allows different collections to be traversed using a common interface.

## Related files
- [[01 - Abstract Data Types]]
- [[02 - Object Oriented Programming Features]]
- [[03 - Inheritance and Design Patterns]]
- [[04 - MVC and OO Language Features]]
- [[05 - Advanced OO Concepts]]
- [[Object Oriented Programming Syllabus]]
- [[Behavioral Patterns]]
- [[Creational Patterns]]
- [[Structural Patterns]]
- [[Object Oriented Programming Question Bank]]
- [[Object Oriented Programming Questions]]
