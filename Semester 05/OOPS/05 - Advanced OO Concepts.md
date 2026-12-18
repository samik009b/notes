---

subject: OOPS
Studied: false
revised: 0
Weightage: VERY LOW
Comments: Only focusing on AWT, Applet and Collection framework and generic types
Links:
---

> Check [[#Related files]]

# Unit 5 – Advanced OO Concepts

## Generic Types

Generics allow classes, interfaces and methods to operate on parameterised types. They provide compile-time type safety, reusable code and eliminate many explicit casts. Java implements generics mainly using type erasure.

```java
class Box<T> {
    private T value;
    void set(T value) { this.value = value; }
    T get() { return value; }
}
```

`Box<String> b = new Box<>();` accepts String values. Generic type arguments must be reference types, so use `Integer` instead of `int`.

### Bounded type parameters and wildcards

A bounded type parameter restricts permitted types. `<T extends Number>` accepts Number and its subclasses. Multiple bounds may use `&`, with a class bound first.

```java
class MathBox<T extends Number> {
    double twice(T n) { return 2 * n.doubleValue(); }
}
```

`List<?>` accepts lists of unknown element type. `List<? extends Number>` permits reading elements as Number; `List<? super Integer>` permits inserting Integer values. Generic types are invariant: `List<Integer>` is not a subtype of `List<Number>`.

## Java Collections Framework

The Collections Framework provides interfaces, implementations and algorithms for managing groups of objects. Most core types are in `java.util`. `Collection` is the root of List, Set and Queue; Map is a separate interface. `Collections` is a utility class offering algorithms such as sorting.

| Type | Characteristics | Implementations |
| --- | --- | --- |
| List | Ordered, indexed, duplicates allowed | ArrayList, LinkedList |
| Set | Unique elements | HashSet, LinkedHashSet, TreeSet |
| Queue | Elements scheduled for processing | ArrayDeque, PriorityQueue |
| Map | Unique keys mapped to values | HashMap, LinkedHashMap, TreeMap |

ArrayList uses a resizable array; indexed access is O(1), append amortised O(1), middle insertion/deletion O(n). HashSet stores unique values using hashing. HashMap stores key-value pairs, permits one null key and multiple null values and does not guarantee iteration order. HashMap lookup and insertion are expected O(1) with good hash distribution. TreeMap and TreeSet keep elements sorted and typically use O(log n) operations.

```java
import java.util.*;

class Demo {
    public static void main(String[] args) {
        List<String> list = new ArrayList<>();
        list.add("Java"); list.add("Java");
        Set<String> set = new HashSet<>(list);
        Map<String, Integer> map = new HashMap<>();
        map.put("Java", 2);
        System.out.println(list);
        System.out.println(set);
        System.out.println(map.get("Java"));
    }
}
```

Output: `[Java, Java]`, `[Java]`, `2`. Use Iterator or enhanced for loops to traverse collections. Correct `equals()` and `hashCode()` implementations are essential for hash-based collections.

## Graphical User Interfaces (GUI)

A GUI enables users to interact with an application using windows, labels, buttons, menus and text fields. A component is an interactive or visual element; a container groups components. Layout managers arrange and resize them.

**AWT (Abstract Window Toolkit)** supplies native-window components and graphics facilities in `java.awt`. **Swing** builds on AWT, providing richer components in `javax.swing`.

| AWT | Swing |
| --- | --- |
| Mostly heavyweight native-peer components | Mostly lightweight Java-rendered components |
| Platform-dependent appearance | Pluggable look and feel |
| Fewer controls | Rich controls (JTable, JTree, etc.) |
| Frame, Panel, Button | JFrame, JPanel, JButton |

Top-level Swing windows such as JFrame still use native windowing resources. Panel/JPanel is a container without its own title bar or menu bar. Frame/JFrame is a standalone window.

### Layout managers

- FlowLayout: Arranges components in a row, wrapping when needed.
- BorderLayout: NORTH, SOUTH, EAST, WEST and CENTER regions.
- GridLayout: Equal-sized cells arranged in rows and columns.
- BoxLayout: Arranges components along one axis.

### Event delegation model

An event source (e.g. JButton) creates an event object when an action occurs. A registered listener receives the event through a callback method. This separates event generation from handling.

| Event | Listener | Example |
| --- | --- | --- |
| ActionEvent | ActionListener | Button click |
| MouseEvent | MouseListener | Mouse press or click |
| KeyEvent | KeyListener | Key press |
| WindowEvent | WindowListener | Window closing |

Registration: `button.addActionListener(listener)`. The listener's `actionPerformed()` is invoked on button activation.

The Swing **Event Dispatch Thread (EDT)** handles GUI events and painting. Most Swing component creation and updates should occur on the EDT via `SwingUtilities.invokeLater()`. Long-running work should run off the EDT to avoid freezing the interface.

### Swing: date and time display

```java
import javax.swing.*;
import java.awt.*;
import java.time.LocalDateTime;

class ClockGUI {
    public static void main(String[] args) {
        SwingUtilities.invokeLater(() -> {
            JFrame f = new JFrame("Clock");
            JLabel label = new JLabel("Press the button");
            JButton button = new JButton("Show time");
            button.addActionListener(e ->
                label.setText(LocalDateTime.now().toString()));
            f.setLayout(new FlowLayout());
            f.add(button); f.add(label);
            f.setSize(400, 120);
            f.setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
            f.setVisible(true);
        });
    }
}
```

### Swing: addition of two numbers

```java
import javax.swing.*;
import java.awt.*;

class AddGUI {
    public static void main(String[] args) {
        SwingUtilities.invokeLater(() -> {
            JFrame f = new JFrame("Addition");
            JTextField a = new JTextField(5);
            JTextField b = new JTextField(5);
            JLabel result = new JLabel("Result");
            JButton add = new JButton("Add");
            add.addActionListener(e -> {
                try {
                    int sum = Integer.parseInt(a.getText())
                        + Integer.parseInt(b.getText());
                    result.setText(String.valueOf(sum));
                } catch (NumberFormatException ex) {
                    result.setText("Invalid input");
                }
            });
            f.setLayout(new FlowLayout());
            f.add(a); f.add(b); f.add(add); f.add(result);
            f.setSize(350, 120);
            f.setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
            f.setVisible(true);
        });
    }
}
```

### Graphics

`Graphics.setColor(Color.RED)` sets the current drawing colour. `drawString(text,x,y)` draws text at the given baseline coordinates; `drawLine`, `drawRect`, `drawOval` and `drawPolygon` draw shapes. For a Swing custom component, override `paintComponent(Graphics g)` and call `super.paintComponent(g)` first.

```java
class TrianglePanel extends javax.swing.JPanel {
    protected void paintComponent(java.awt.Graphics g) {
        super.paintComponent(g);
        g.setColor(java.awt.Color.RED);
        g.drawPolygon(new int[]{20, 80, 140},
                      new int[]{100, 20, 100}, 3);
    }
}
```

## Graphical Programming with Scala and Swing

Scala is a statically typed language combining object-oriented and functional programming. Scala on the JVM interoperates with Java classes, libraries and interfaces, so it can directly use Swing. The separate `scala-swing` library also provides Scala-style wrappers.

```scala
import javax.swing._

object HelloGUI {
  def main(args: Array[String]): Unit = {
    SwingUtilities.invokeLater(new Runnable {
      def run(): Unit = {
        val frame = new JFrame("Scala Swing")
        frame.add(new JLabel("Hello from Scala"))
        frame.setSize(300, 150)
        frame.setDefaultCloseOperation(WindowConstants.EXIT_ON_CLOSE)
        frame.setVisible(true)
      }
    })
  }
}
```

This uses standard Java Swing directly, without the separate scala-swing dependency. Scala syntax includes `val` (non-reassignable binding), `var` (reassignable variable), `def` (method) and `object` (singleton).

## Applets (Legacy Java Examination Topic)

An applet was a Java program embedded in an HTML page and executed by an applet viewer or Java-enabled browser. It generated dynamic, interactive content and did not require a main method. Applets and appletviewer are obsolete; examples below are for older examination questions, using a historical Java environment, not contemporary browsers.

### Applet life cycle

```mermaid
flowchart TD
    A[Load applet] --> B[init]
    B --> C[start]
    C --> D[paint as needed]
    D --> E[stop]
    E -->|Revisit| C
    E -->|Unload| F[destroy]
```

`init()` initialises once per instance; `start()` starts/resumes activity; `paint(Graphics g)` renders output as required (a painting callback, not strictly a life-cycle transition); `stop()` suspends activity; `destroy()` releases resources before unloading.

| Applet | Application |
| --- | --- |
| Hosted by applet environment | Runs independently |
| Life-cycle callbacks | Conventional main entry point |
| Historical sandbox restrictions | Permissions of the executing process |

A local applet is loaded from local files; a remote applet is downloaded from a server. An applet is a special Panel with life-cycle methods; a Frame has its own window, title bar and optional menu bar; a Panel is embedded within another container. A no-args constructor takes no arguments.

### Applet programs: addition and largest of three numbers

```java
import java.applet.Applet;
import java.awt.*;
import java.awt.event.*;

public class AddApplet extends Applet implements ActionListener {
    TextField a = new TextField(5);
    TextField b = new TextField(5);
    TextField c = new TextField(5);
    TextField result = new TextField(10);
    Button add = new Button("Add");
    Button max = new Button("Largest");
    public void init() {
        add(a); add(b); add(c); add(add); add(max); add(result);
        result.setEditable(false);
        add.addActionListener(this);
        max.addActionListener(this);
    }
    public void actionPerformed(ActionEvent e) {
        try {
            int x = Integer.parseInt(a.getText());
            int y = Integer.parseInt(b.getText());
            int n = e.getSource() == add ? x + y :
                Math.max(Math.max(x, y), Integer.parseInt(c.getText()));
            result.setText(String.valueOf(n));
        } catch (NumberFormatException ex) {
            result.setText("Invalid");
        }
    }
}
```

Historical HTML (`AddApplet.html`):

```html
<html>
<body>
<applet code="AddApplet.class" width="500" height="150">
    <param name="title" value="Calculator">
</applet>
</body>
</html>
```

In an old compatible JDK, compile with `javac AddApplet.java` and launch with `appletviewer AddApplet.html`. The `code`, `width`, `height`, `codebase`, `archive`, `name` and `alt` attributes specify the class, dimensions, location, archives, identity and alternative text. `<param>` passes named string values read by `getParameter("title")`. `getCodeBase()` returns the code base URL; `getDocumentBase()` returns the document URL. Drawing at coordinates (20,20) does not determine the applet's dimensions; its container/HTML specifies them.

### Applet: background colour on button click

```java
import java.applet.Applet;
import java.awt.*;

public class ColorApplet extends Applet {
    public void init() {
        String[] names = {"Red", "Green", "Blue"};
        Color[] colors = {Color.RED, Color.GREEN, Color.BLUE};
        for (int i = 0; i < names.length; i++) {
            final Color color = colors[i];
            Button b = new Button(names[i]);
            b.addActionListener(e -> setBackground(color));
            add(b);
        }
    }
    public void paint(Graphics g) {
        g.setColor(Color.BLACK);
        g.drawPolygon(new int[]{20, 50, 80},
                      new int[]{100, 60, 100}, 3);
    }
}
```

## Software Development Process

A software development process defines activities for planning, analysing, designing, implementing, testing, deploying and maintaining software.

### Waterfall model

Requirements → Design → Implementation → Testing → Deployment → Maintenance. Waterfall is a largely sequential process suited to stable, well-understood requirements. It provides clear milestones and documentation but makes late changes and early user feedback more difficult.

### Unified Process (UP)

UP is iterative, incremental, use-case-driven, architecture-centric and risk-focused. Each iteration produces an increment and includes relevant development disciplines.

| Phase | Main objective |
| --- | --- |
| Inception | Define scope, business case, feasibility and initial use cases |
| Elaboration | Establish architecture, refine requirements and address major risks |
| Construction | Implement, integrate and test the system in increments |
| Transition | Deliver to users, perform acceptance testing, deploy and train |

Core disciplines include business modelling, requirements, analysis and design, implementation, testing and deployment. Supporting disciplines include project management, configuration/change management and environment.

Best practices: develop iteratively, manage requirements, use component-based architectures, model visually, verify quality continuously and control changes.

Example: for a library system, Inception identifies borrowing and return requirements; Elaboration designs the architecture and database; Construction implements catalogues and loans; Transition deploys the system and trains librarians.

## Software Documentation

Documentation communicates requirements, design, operation and maintenance information. It supports collaboration, onboarding, testing, traceability, change management and long-term maintenance.

| Type | Contents |
| --- | --- |
| Requirements | SRS, use cases, acceptance criteria |
| Design | UML diagrams, architecture, database schemas |
| Technical | API contracts, source documentation, build instructions |
| Testing | Test plans, cases, defect reports |
| User | Manuals, tutorials, troubleshooting |
| Process | Plans, decisions, release notes, change history |

Maintain documentation throughout the life cycle: capture requirements early, update diagrams as design changes, keep API docs and tests aligned with implementation, and revise manuals and release notes at deployment. Version control, reviews and traceability reduce obsolete or inconsistent documentation.

## Related files
- [[01 - Abstract Data Types]]
- [[02 - Object Oriented Programming Features]]
- [[03 - Inheritance and Design Patterns]]
- [[04 - MVC and OO Language Features]]

[[05 - Advanced OO Concepts#Unit 5 – Advanced OO Concepts|Go to top]]
