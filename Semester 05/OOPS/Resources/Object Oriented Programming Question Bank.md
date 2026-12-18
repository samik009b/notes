# PCC-CS503 Object Oriented Programming Question Bank (Questions Only)

MAKAUT B.Tech CSE (AI & ML) / CSE, Semester V. Source papers: 2012-13 to 2025-26 (12 papers). Blanks are shown as ____.

## Table of Contents

- [[#Group A - One-Mark Questions]]
  - [[#A - Unit 1]]
  - [[#A - Unit 2]]
  - [[#A - Unit 3]]
  - [[#A - Unit 4]]
  - [[#A - Unit 5]]
- [[#Group B - Five-Mark Questions]]
  - [[#B - Unit 1]]
  - [[#B - Unit 2]]
  - [[#B - Unit 3]]
  - [[#B - Unit 4]]
  - [[#B - Unit 5]]

# Group A - One-Mark Questions

80 questions

## A - Unit 1

### Abstract data types (ADT)

- **A1.** What is an Abstract Data Type (ADT)?
    
- **A2.** What is the significance of the Text example in understanding ADTs?
    
- **A3.** Explain how the abstraction function can be used to ensure the correctness of an ADT implementation.
    
- **A4.** What is a concrete invariant? Give an example.
    
- **A5.** What are the pre-condition and post-condition of an ADT operation?
    
- **A6.** Why is the abstraction function usually many-to-one?
    

## A - Unit 2

### Features of OOP (encapsulation, object identity, polymorphism)

- **A7.** “main() method can be overloaded in Java.” True or false?
    
- **A8.** What type of polymorphism is used in a class Paint having overloaded methods Color(int x), Color(int x,int y) and Color(int x,int y,int z)?
    
    - What is an example of polymorphism? (a) inner class (b) anonymous classes (c) method overloading (d) method overriding
        
    - Method overloading occurs only when: (a) names and type signatures are not identical (b) names and type signatures are identical (c) names and return types are identical (d) only the names are identical
        
- **A9.** Explain the concept of dynamic method dispatch in the context of polymorphism.
    
    - Dynamic method dispatcher is used for / useful for: (a) resolving method overriding (b) multilevel inheritance (c) multiple inheritance anomaly (d) none
        
    - Runtime binding occurs: (A) when method overloaded (B) method overridden (C) object is created (D) none
        
    - Which statement is wrong? (a) A base-class reference can refer to a derived object (b) Dynamic method dispatch is not carried out at run time (c) super() refers to the base-class constructor (d) super.method() can be used only within a derived class
        
- **A10.** What is the narrowest valid return type for methodA in line 3?
    
    ```
    public class ReturnIt {
        returnType methodA(byte x, double y) /* Line 3 */ {
            return (long)x / y * 2;
        }
    }
    ```
    
    (a) int (b) byte (c) long (d) double
    
- **A11.** Explain the concept of encapsulation in object-oriented programming.
    
    - How does encapsulation help in achieving data abstraction?
        
- **A12.** Which keyword is used to control access to a class member? (a) new (b) abstract (c) public (d) interface
    
    - What is the most restrictive access that allows members of a class to be accessed by other classes in the same package? (a) public (b) abstract / private (c) protected (d) synchronized / default access
        
    - If a data item is declared protected, it can be accessed: (a) anywhere (b) by the base and derived classes (c) only by base classes (d) only by derived classes
        
- **A13.** What is the purpose of the this keyword?
    
    - Which keyword is used by a method to refer to the object that invoked it? (a) import (b) catch (c) abstract (d) this
        
- **A14.** What is the output of the following code?
    
    ```
    class Test {
        private int a = 4, b = 1;
        void getSum(int a, int b) {
            a = a; b = b;
            System.out.println(this.a + this.b);
        }
    }   // called as new Test().getSum(10, 20);
    ```
    
- **A15.** What would be the result if a constructor is declared with a return type? (a) compilation error (b) runtime error (c) compiles and runs successfully (d) only String return type allowed
    
    - What is the prototype of the default constructor of class Test{}? (a) Test() (b) Test(void) (c) public Test() (d) public Test(void)
        
- **A16.** A constructor can be overloaded: (A) never (B) always (C) partially (D) either (B) or (C)
    
- **A17.** Which keyword is used to access the features of a package?
    
    - What is a package in Java?
        
    - “A package is a collection of classes, interfaces and sub-packages.” True or false?
        
    - A package may contain: (A) class only (B) interface only (C) class and interface (D) only sub-package
        
- **A18.** Which statement about static methods is correct? (a) difficult to maintain (b) can be called using an object reference (c) always public (d) have no direct access to non-static methods of the same class
    

## A - Unit 3

### Inheritance, interfaces and design patterns

- **A19.** “Inheritance is used when there is an IS-A relationship between classes.” True or false?
    
    - The relation between classes can be represented by: (a) polymorphism (b) method (c) message (d) inheritance
        
- **A20.** A class member declared protected becomes a member of a subclass of which type?
    
    - A subclass is in a different package from its superclass. To let the subclass access a superclass method, which access specifier(s) may the method have? (a) protected (b) public (c) private (d) default
        
- **A21.** Given class A { protected int method1(int a, int b) { return 0; } }, which method is valid in a class that extends A? (a) public int method1(int a, int b) (b) private int method1(int a, int b) (c) public short method1(int a, int b) (d) static protected int method1(int a, int b)
    
- **A22.** A subclass having more than one superclass is called: (a) category (b) classification (c) combination (d) partial participation
    
- **A23.** An abstract class is used for: (A) inheritance only (B) instantiation only (C) both (D) useless
    
    - An abstract class cannot be instantiated. True or false?
        
    - Which is true for an abstract class? (a) abstract constructors cannot be created (b) abstract classes cannot be inherited (c) contains only abstract methods (d) all
        
    - An abstract class cannot have a constructor. True or false?
        
    - An abstract class can contain no method at all. True/False/. . .
        
- **A24.** A class that inherits an abstract class but does not implement all of its abstract methods is called a ____ class.
    
    - Given public class C { public abstract double calc_sal(); }, which is true? (a) public and abstract cannot be used together (b) calc_sal() must have a body (c) a return statement must be added (d) class C must be defined abstract
        
- **A25.** Which statements are true for interfaces in Java? (i) Objects of an interface cannot be created. (ii) All methods of an interface are abstract, default or static. (iii) An interface does not contain constructors.
    
    - What is the difference between abstract classes and interfaces?
        
- **A26.** Which three are valid method signatures in an interface? 1. private int getArea(); 2. public float getVol(float x); 3. public void main(String[] args); 4. public static void main(String[] args); 5. boolean setFlag(Boolean[] test); (a) 1, 2 (b) 2, 3, 5 (c) 3, 4, 5 (d) 2, 4
    
    - Which is a valid declaration within an interface? (a) public static short stop = 23; (b) protected short stop = 23; (c) transient short stop = 23; (d) final void madness(short stop);
        
    - Which is not correct? (a) an interface can inherit another interface (b) package name and sub-directory name need not be identical (c) only public classes of a package are accessible outside it (d) import java.awt.*; does not import java.awt.event classes
        
- **A27.** final is useful: (a) to protect a method from overloading (b) to protect a class from being inherited (c) to protect an interface from being implemented (d) none
    
- **A28.** What is the purpose of design patterns in software engineering?
    
- **A29.** Which two methods does Java’s Iterator interface require, and what does each do?
    
- **A30.** What is the fragile base class problem?
    
- **A31.** In the Observer pattern, what are the roles of the subject and the observer?
    

## A - Unit 4

### MVC, commands, OO language features (JVM, Java basics, exceptions, threads), memory management

- **A32.** In the Model–View–Controller (MVC) architecture, the model defines the ____ layer.
    
- **A33.** Give an example of how commands can be implemented as objects in an object-oriented language.
    
- **A34.** In MVC, what is the role of the controller?
    
- **A35.** ____ is an abstract machine: a specification that provides a run-time environment in which Java bytecode can be executed.
    
    - Java Virtual Machine is: (a) platform dependent totally (b) independent (c) depends on machine architecture only (d) depends on OS only
        
    - Is JVM platform independent or not?
        
    - Byte code of Java is: (A) platform dependent (B) platform independent (C) no specific rule (D) depends upon OS
        
- **A36.** What is bytecode in the context of Java? (a) code generated by a Java compiler (b) code generated by the JVM (c) another name for the source file (d) code written within instance methods
    
- **A37.** (S1) C++ uses a compiler only. (S2) Java uses both a compiler and an interpreter. Are these statements true or false?
    
    - Does Java need a compiler or an interpreter? (a) compiler (b) interpreter (c) both (d) none
        
- **A38.** In which language is the Java compiler written? (a) C (b) C++ (c) Owk (d) none
    
- **A39.** In which memory is a String stored when it is created using the new operator?
    
    - String univ = new String("WBUT"); System.out.println(univ.length()); prints: (a) 6 (b) 4 (c) 8 (d) WBUT
        
- **A40.** Which pair is not correctly matched? (a) JAVA – Object Oriented (b) FORTRAN – Object Oriented (c) C++ – Object Oriented (d) BASIC – Procedural
    
- **A41.** Java is robust because: (a) it is object oriented (b) garbage collection is present (c) inheritance/platform independence (d) exception handling
    
    - Why is Java called a robust programming language?
        
- **A42.** Give an example of an illegal identifier.
    
    - What cannot be used for a variable name in Java? (a) identifier (b) keyword (c) identifier & keyword (d) none
        
- **A43.** Which is a valid array declaration? (a) int number () (b) float average [ ] (c) int marks (d) count int[ ]
    
    - Arrays in Java are objects or classes?
        
    - Which three form part of correct array declarations? 1. public int a[] 2. static int[] a 3. public[] int a 4. private int a[3] 5. private int[3] a[] 6. public final int[] a (a) 1,3,4 (b) 2,4,5 (c) 1,2,6 (d) 2,5,6
        
- **A44.** Which causes a compiler error? (a) int[] scores = {3,5,7}; (b) int[][] scores = {2,7,6},{9,3,45}; (c) String cats[] = {"Fluffy","Spot","Zeus"}; (d) boolean results[] = new boolean[]{true,false,true}; (e) Integer results[] = {new Integer(3), new Integer(5), new Integer(8)};
    
    - Which two cause a compiler error? 1. float[] f = new float(3); 2. float f2[] = new float[]; 3. float[] f1 = new float[3]; 4. float f3[] = new float[3]; 5. float f5[] = {1.0f,2.0f,2.0f}; (a) 2,4 (b) 3,5 (c) 4,5 (d) 1,2
        
- **A45.** When is the finalize() method called?
    
- **A46.** What is the output?
    
    ```
    class box { int width; int height; int length; int volume;
      void volume(){ volume = width*height*length; } }
    class Output { public static void main(String args[]) {
      box obj = new box(); obj.height=1; obj.length=5; obj.width=5;
      obj.volume(); System.out.println(obj.volume); } }
    ```
    
    (a) 0 (b) 1 (c) 25 (d) 26
    
- **A47.** What is the result?
    
    ```
    public class Outer { private static int data = 10;
      private static int LocalClass() {
        class Inner { public int data = 20; private int getData(){ return data; } };
        Inner inner = new Inner(); return inner.getData(); }
      public static void main(String[] args){ System.out.println(data * LocalClass()); } }
    ```
    
    (a) no output (b) compilation error (c) 200 (d) none
    
- **A48.** Which operator implements an unsigned right shift of an integer? (a) << (b) >> (c) <<< (d) >>>
    
    - Output of int x = 3; int y = 10; System.out.println(y % x);? (A) 0 (B) 1 (C) 2 (D) 3
        
- **A49.** Which class is used to read characters from a file? (a) StreamReader (b) CharacterReader (c) InputReader (d) FileReader
    
    - DataInputStream class contains methods to read: (a) non-primitive data types (b) primitive data types (c) formatted data (d) all
        
    - What type of stream is used to read binary data? (a) InputStream (b) InputStreamReader (c) DataInput-Stream (d) none
        
- **A50.** All classes in Java are subclasses of: (a) Final class (b) Object class (c) Static class (d) Super class
    
- **A51.** Can a Java program contain more than one main method? (a) yes (b) no (c) sometimes (d) in different packages
    
    - How many public classes are allowed in a Java source file? (a) one (b) two (c) many (d) none
        
- **A52.** What is the range of the char type? (a) 0 to 2^16 (b) 0 to 2^15 (c) 0 to 2^16 − 1 (d) 0 to 2^15 − 1
    
    - Which is not correctly matched? (A) int – 24 bits (B) short – 16 bits (C) double – 64 bits (D) byte – 8 bits
        
    - Which values can a boolean variable contain? (a) true & false (b) 0 & 1 (c) any integer (d) true
        
- **A53.** What is the output of double r=9.8, pi=3.14, a=pi_r_r; System.out.println(a);? (a) 301.5656 (b) 301 (c) 301.56 (d) 301.56560000
    
- **A54.** The import statement is always: (a) the first non-comment statement (b) the default non-comment statement (c) a statement that can be placed anywhere (d) none
    
    - The correct ordering of package, import and class declarations in one file: (A) package, import, class (B) class, import, package (C) import, package, class (D) package, class, import
        
- **A55.** In System.out.println, out is: (A) a class (B) an output stream object (C) a method (D) none
    
    - The Scanner class resides in: java.applet / java.io / java.util / java.net
        
- **A56.** What results from this fragment?
    
    ```
    int x = 1; String[] names = {"Fred","Jim","Sheila"};
    names[--x] += ".";
    for (int i = 0; i < names.length; i++) System.out.println(names[i]);
    ```
    
    (a) output includes “Fred.” (b) “Jim.” (c) “Sheila.” (d) no trailing period (e) ArrayIndexOutOfBoundsException
    
- **A57.** Exception is defined in which package? (a) java.util (b) java.lang (c) java.awt (d) java.io
    
    - The parent class of all exceptions in Java is: (a) Throwable (b) Throw (c) Exception (d) Throws
        
- **A58.** A stack overrun is a(n): (A) error (B) exception (C) virus (D) worm
    
- **A59.** An exception thrown in a try block is caught in which block?
    
    - Which is not a keyword of exception handling? (a) try (b) finally (c) thrown (d) catch
        
    - Which statement is correct / not correct? (A) try must be followed by catch (B) try must be followed by finally (C) try must be followed by either catch or finally (D) try must be followed by at least two catch blocks
        
- **A60.** In which class is the wait() method defined? (a) Applet (b) Runnable (c) Thread (d) Object
    
    - The wait() and notify() methods are used to perform: (A) inter-thread communication (B) synchronisation (C) deadlock (D) all
        
- **A61.** Which is wrong? (A) Runnable is a predefined interface (B) sleep() instructs a thread to terminate its execution (C) isAlive() tells whether a thread has not yet died (D) MAX_PRIORITY represents level 10
    
    - How can a dead thread be accessed / restarted? (a) start() (b) notify() (c) reCreate() (d) none
        
    - Runnable is a: (a) class (b) method (c) variable (d) interface
        
- **A62.** When does an object become eligible for garbage collection in Java?
    
- **A63.** Distinguish stack and heap memory in Java.
    

## A - Unit 5

### Generics, collections, GUIs (Swing/AWT/Applet), software development process

- **A64.** Which container class has no title bar or menu bar but can hold components such as buttons and text fields?
    
- **A65.** What is the purpose of the Swing library in Java?
    
- **A66.** What does AWT stand for? (a) All Window Tools (b) Abstract Window Toolkit (c) All Writing Tools (d) none
    
    - The AWT package is used for: (a) components and graphics (b) components (c) graphics (d) none
        
- **A67.** Which method of the Graphics class sets the current colour to a specified colour?
    
- **A68.** import java.awt._; import java.applet._; public class myapplet extends Applet { public void paint(Graphics g){ g.drawString("A Simple Applet", 20, 20); } }. What is the length of the applet box made by this program? (a) 20 (b) 50 (c) 100 (d) system dependent
    
- **A69.** An applet can be used for generating a static or a dynamic web page?
    
- **A70.** Which tool is used to execute an applet? (a) java (b) javac (c) appletviewer (d) appletrunner
    
    - An applet has a main() method: (a) false (b) true (c) required for a local applet (d) none
        
    - Valid applet declaration: (a) public class MyApplet extends java.applet.Applet { (b) public Applet MyApplet { (c) public class MyApplet extends applet implements Runnable { (d) abstract class MyApplet extends java.applet.Applet { (e) class MyApplet implements Applet {
        
- **A71.** All collection classes are available in the ____ package.
    
- **A72.** What is the purpose of the Waterfall model in software development?
    
- **A73.** What are generics in Java? State one benefit.
    
- **A74.** What is a bounded type parameter? Give an example.
    
- **A75.** Distinguish List and Set in the Java Collections Framework.
    
- **A76.** What is a HashMap?
    
- **A77.** How is Scala related to Java, and how can Swing be used from Scala?
    
- **A78.** What is the Event Dispatch Thread (EDT) in Swing?
    
- **A79.** What is a layout manager? Name two.
    
- **A80.** Name the four phases of the Unified Process (UP).

# Group B - Five-Mark Questions

## B - Unit 1

### Abstract data types (ADT)

- **B1.** Explain the concept of information hiding in the context of ADTs, and discuss its importance in software engineering.
    
    - Explain the concept of data abstraction and its relationship with ADTs. Give examples illustrating the benefits of data abstraction in software design.
        
- **B2.** How is an ADT specified? Explain the abstract state space, operations with pre- and post-conditions, and invariants, using the Text example (the text buffer of an editor).
    
- **B3.** How is an ADT implemented? Explain the concrete state space, concrete invariant and abstraction function, and show how operations are implemented correctly, using the Text example (gap buffer).
    
- **B4.** Analyse the time and space complexity of the operations in the ADTs you have implemented. Identify potential areas for optimisation and propose improvements to enhance efficiency.
    

## B - Unit 2

### Features of OOP (encapsulation, object identity, polymorphism)

- **B5.** Explain the different features of object-oriented programming.
    
    - What are the main characteristics of an OOP language? Explain each.
        
    - Short notes: Properties of OOP; Encapsulation; Abstraction.
        
- **B6.** What are the differences between procedural and object-oriented programming languages?
    
    - What is an object? Why is Java called an object-oriented language? Write the differences between procedural and object-oriented programming.
        
    - How does a class accomplish data hiding? List the differences between POP and OOP.
        
- **B7.** What is a class? How does it accomplish data hiding?
    
- **B8.** Explain the different types of polymorphism with examples, and discuss the advantages and disadvantages of each.
    
    - Describe method overriding and method overloading with examples illustrating their differences.
        
    - Explain method/function overloading with an example.
        
- **B9.** What is dynamic method dispatch in Java? Explain with an example.
    
    - Explain how run-time polymorphism is achieved through method overriding.
        
    - Short notes / differentiate: dynamic binding; early vs late binding.
        
    - Explain how dynamic method dispatch works and the role of public/protected/private access specifiers in this context.
        
- **B10.** Create a class Shape with dimension1, dimension2 and area, and an abstract method calculate_area. Override it in child classes Circle and Triangle.
    
- **B11.** What is a constructor? What does the finalize() method do?
    
    - What are parametric and non-parametric constructors? Explain with a suitable program.
        
    - What is constructor overloading?
        
    - Short note: Constructor.
        
- **B12.** Illustrate the use of the this keyword. Briefly explain the use of the this and super keywords.
    
- **B13.** What is the use of the static keyword in Java? Write a program explaining the use of static variables and static methods.
    
    - Differentiate: static and final.
        
- **B14.** What is the difference between comparison with the equals() method and with the == operator?
    
    - Differentiate: charAt() and setCharAt(); autoboxing and unboxing.
        
- **B15.** What are the benefits of organising classes into packages? How can you create your own package and add classes to it? Explain with an example.
    
    - Create a package with four methods for the basic arithmetic operations; import and use them from another program.
        
    - Create a package school with sub-packages student and staff; implement a simple school system using classes from both.
        

## B - Unit 3

### Inheritance, interfaces and design patterns

- **B16.** How is inheritance incorporated in Java? How many types of inheritance does Java support? Why can multiple inheritance be implemented using interfaces but not classes? Explain with an example.
    
    - Can a method that does not declare an exception be overridden to throw one?
        
    - What is the output of the given code (class B extends A, calling super.show())? Explain. Does Java support multiple inheritance?
        
    - Short note: co-variant return type.
        
- **B17.** Explain, with an example, how Java benefits from using interfaces.
    
    - Define an interface Perimeter with a method to calculate perimeter; implement it in classes Circle and Rectangle; write main() to test.
        
- **B18.** Discuss the differences between abstract classes and interfaces. Write a Java program showing the use of an abstract class and an interface.
    
    - Write a superclass/interface Employee; derive Manager and Labour classes from it.
        
- **B19.** Write the different characteristics of the final keyword and of the abstract keyword. Explain an abstract class through a program.
    
    - What is the final keyword in Java? Give an example.
        
    - What is a final method? Explain with an example.
        
- **B20.** Write a short note on the virtual method table and explain how OO language features (inheritance and dynamic dispatch) are implemented. What is the fragile base class problem?
    
    - Short notes (any three) including Interface, Inheritance and Virtual method table.
        
- **B21.** What are the advantages of using design patterns in an organisation? Explain the different types of design patterns and their uses.
    
- **B22.** Explain the concept of the Iterator design pattern, and its working with a suitable program.
    
- **B23.** Design and implement a software system demonstrating inheritance and design patterns such as Iterator, Observer and Decorator. Explain your design choices, class diagrams and rationale.
    
- **B24.** What is a qualified association? Describe with an example. Write short notes on link and association.
    
    - What is message passing? Differentiate between aggregation and association.
        
    - Discuss: association, aggregation, meta-class.
        
    - Short note: UML class diagram.
        

## B - Unit 4

### MVC, commands, OO language features (JVM, Java basics, exceptions, threads), memory management

- **B25.** Explain the concept of the Model–View–Controller (MVC) pattern. What are the advantages of using it?
    
- **B26.** Implement a drawing application using OOP principles and design patterns (shapes, undo/redo). Explain the design principles and patterns used. (Include: commands as methods and as objects.)
    
- **B27.** What do you mean by garbage collection in Java? Discuss the garbage-collection procedure and memory management in Java.
    
- **B28.** What is bytecode? What does the JVM do? Why is Java called a compiled–interpreted (and platform-independent) language?
    
    - What is JVM? Explain the process of compilation and interpretation in Java.
        
- **B29.** Explain JDK, JVM and JRE. Write down the compilation and interpretation process of Java using a flow chart.
    
- **B30.** Explain public static void main(String args[]). What is the use of the args array? Write a program to implement command-line arguments.
    
    - How is a command-line argument written? How is an array declared in Java? Write a program to sort an array in ascending order and display it.
        
- **B31.** How does the String class differ from the StringBuffer class? Explain with an example.
    
    - What are mutable strings?
        
    - Why is String immutable in Java?
        
    - Explain StringBuffer with a program.
        
    - Short note: StringTokenizer.
        
- **B32.** What are wrapper classes? Why do we need them?
    
    - What are literals in Java? Differences between Java and C++ in respect of language functions.
        
    - What are implicit and explicit casting? Explain with an example.
        
- **B33.** What do you mean by parameter passing? What are call by value and call by reference? Write two programs illustrating them.
    
- **B34.** Write short notes, with suitable examples, on: standard Java packages, Java class loaders, JDBC models, NetBeans. (Also: meta-class, getCodeBase()/getDocumentBase().)
    
- **B35.** What are exceptions? What is the difference between an exception and an error? Explain user-defined and system-defined exceptions with suitable examples.
    
    - What is the base class of Error and Exception? Discuss the Exception class hierarchy starting from Throwable.
        
    - What is a run-time exception?
        
- **B36.** Discuss the differences between the throw and throws clauses, and between final and finally.
    
    - What is the difference between final, finally and finalize in Java?
        
- **B37.** How do we define try and catch blocks? Is it essential to catch all types of exceptions? Write a program to handle different types of exception using multiple catch statements. When do we use the finally block?
    
    - Write a Java program to handle multiple exceptions at the same time using a nested try block.
        
- **B38.** Design a user-defined exception handling program that throws an exception if a negative number is entered.
    
    - Write a program that uses a user-defined exception NotEqualException.
        
    - Explain how user-defined exception objects can be created and thrown.
        
- **B39.** What is a thread? What are the two methods to create threads? Compare them and explain each with an example Java program.
    
    - What is multithreading? Creating a user thread by extending Thread vs implementing Runnable: which is better and why?
        
    - What is the Runnable interface?
        
- **B40.** Explain the thread life cycle (thread states).
    
- **B41.** What is multithreading? Write a program running a main thread and a child thread simultaneously. What does the synchronized keyword do, and why is synchronisation needed?
    
    - Write a multithreading program to generate the square roots of the first 30 natural numbers using Runnable.
        
    - Write a multithreading program to run parallel child threads from the parent thread.
        
- **B42.** How are threads made to communicate with each other? Explain with an example.
    
    - Discuss the role of join() (with getDocumentBase(), getCodeBase(), String.length(), equals(String)).
        

## B - Unit 5

### Generics, collections, GUIs (Swing/AWT/Applet), software development process

- **B43.** Write a Java program to create a simple GUI application with a button and a label; when the button is clicked, the label displays the current date and time.
    
    - Write a program using Swing to add two numbers and display the result.
        
- **B44.** Explain the working mechanism of the event delegation model. Write some differences between Swing and AWT.
    
    - What is AWT? What is an event listener?
        
    - Explain any three events with a suitable example.
        
- **B45.** Discuss the applet life cycle, indicating the functions.
    
    - What are the five essential methods of an applet’s structure?
        
- **B46.** How is an applet different from a frame and a panel? Explain.
    
    - What is a local and a remote applet? What is a no-args constructor?
        
    - What are the differences between applet and application programs? Differentiate protected and friendly access specifiers.
        
- **B47.** Create an applet to add two integers and display the result in a text field.
    
    - Develop an applet that reads 3 numeric inputs and displays the largest; write and test the HTML file.
        
    - Create three buttons (red, green, blue); write an applet that changes the background colour according to the button clicked.
        
    - Explain the parameter-passing mechanism using an applet program; list the attributes of the applet tag; use drawPolygon() to draw a triangle.
        
- **B48.** What are generic types? Explain the Java Collections Framework with an example using ArrayList, HashSet and HashMap.
    
- **B49.** Explain the Unified Process (UP) in software development: its phases, disciplines and best practices, and give examples of applying UP to a project.
    
- **B50.** Discuss the importance of software documentation. Explain the different types of documentation, and give examples of maintaining documentation throughout the project life cycle.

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
- [[Object Oriented Programming Answers]]
- [[Object Oriented Programming Questions]]
