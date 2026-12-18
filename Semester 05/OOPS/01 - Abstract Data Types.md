---

subject: OOPS
Studied: true
revised: 0
Weightage: MEDIUM
Comments: Easy and theoritical
Links:
---

> Check [[#Related files]]

# Unit 1 – Abstract Data Types

## Abstract Data Type (ADT)

An **abstract data type** is a mathematical model of data and the operations permitted on it, defined independently of its implementation. It specifies *what* an operation does rather than *how* it is performed.

For example, a Stack ADT provides `push`, `pop`, `peek` and `isEmpty`. It follows the LIFO principle whether implemented using an array or a linked list.

**Data abstraction** exposes essential behaviour while ignoring internal implementation details. **Information hiding** conceals design decisions and representations that clients need not know. Encapsulation provides a mechanism for achieving both.

Benefits include modularity, reduced coupling, easier maintenance, representation independence and improved reliability. A client can continue using the same operations even if the underlying representation changes.

## ADT Specification

An ADT specification describes the abstract values and the behaviour of every operation without choosing a concrete representation.

- **Abstract state space:** The set of all possible abstract values.
- **Abstract invariant:** A property that every valid abstract state satisfies.
- **Precondition:** A requirement that must hold before an operation is called.
- **Postcondition:** A guarantee about the result and state after an operation, assuming its precondition holds.

Operations may be classified as creators (construct new values), observers (inspect values), mutators (modify values) and producers (return new values from existing ones).

### Text example: editor buffer

Represent an editable text as `(s, p)`, where `s` is a sequence of characters and `p` is the cursor position. If `|s|` denotes the length of the sequence, the abstract invariant is $0 \le p \le |s|$.

| Operation | Precondition | Postcondition |
| --- | --- | --- |
| create() | None | Empty text, cursor at 0 |
| length() | None | Returns length of text |
| insert(c) | Valid character | Inserts c at cursor; advances cursor by 1 |
| delete() | Cursor before end | Removes character immediately after cursor; cursor unchanged |
| move(i) | $0 \le i \le n$ (n = length of s) | Cursor becomes i; text unchanged |
| getText() | None | Returns entire text; state unchanged |

For example, starting with `HELO` and cursor 3 (`HEL|O`), inserting `L` gives `HELL|O`. The specification describes this behaviour without deciding how characters are stored.

## Implementing an ADT

Implementation involves selecting a representation, identifying valid concrete states, defining an abstraction function and implementing operations that preserve the specification.

### Concrete state space

The **concrete state space** consists of all possible configurations of the implementation's fields. For a gap buffer, it consists of a character array and two indices `lo` and `hi` identifying the gap.

### Concrete invariant

A concrete invariant (representation invariant or RI) identifies valid concrete states. It must hold after construction and at the end of each public operation.

For a gap buffer with capacity `n`:

$$0 \le lo \le hi \le n$$

The array must be non-null. Characters before `lo` and from `hi` onward form the text. Contents inside the gap have no logical meaning.

### Abstraction function

The **abstraction function (AF)** maps a valid concrete state to its corresponding abstract value.

$$AF(a,lo,hi)=(a[0:lo]+a[hi:n],lo)$$

Here, slices use an exclusive end index and `+` means concatenation. The first component is the logical text and the second is the cursor.

Example: `['H','E','L',_,_,'L','O']`, `lo = 3`, `hi = 5` represents the text `HELLO` with cursor at 3.

An AF is usually many-to-one because different concrete representations can describe the same logical value. Two gap buffers with different capacities or different unused gap contents can represent the same text and cursor position.

## Correctness of ADT Operations

For a valid concrete state `c` and an operation satisfying its precondition, the implementation must:

1. Produce a valid concrete state `c'` (preserve the RI).
2. Ensure `AF(c')` equals the abstract state produced by the specified operation on `AF(c)`.
3. Return the result promised by the abstract specification.

$$AF(op_C(c))=op_A(AF(c))$$

This equation describes state-transforming operations. For observers, the returned concrete result must equal the abstractly specified result.

For insertion into a gap buffer, writing the character at `lo` and incrementing `lo` inserts it at the logical cursor. If the gap is empty, the array must first be expanded. Both the abstract behaviour and concrete invariant are preserved.

### Gap buffer implementation in Java

```java
class Text {
    private char[] data = new char[8];
    private int lo = 0, hi = data.length;

    public int length() {
        return data.length - (hi - lo);
    }

    public void insert(char c) {
        if (lo == hi) grow();
        data[lo++] = c;
    }

    public void delete() {
        if (hi == data.length)
            throw new IllegalStateException();
        hi++;
    }

    public void move(int p) {
        if (p < 0 || p > length())
            throw new IndexOutOfBoundsException();
        while (lo > p) data[--hi] = data[--lo];
        while (lo < p) data[lo++] = data[hi++];
    }

    private void grow() {
        char[] next = new char[data.length * 2];
        int tail = data.length - hi;
        System.arraycopy(data, 0, next, 0, lo);
        System.arraycopy(data, hi, next, next.length - tail, tail);
        hi = next.length - tail;
        data = next;
    }

    public String getText() {
        return new String(data, 0, lo)
            + new String(data, hi, data.length - hi);
    }
}
```

## Complexity and Optimisation

Let `n` be text length and `d` the distance moved by the cursor.

| Operation | Plain contiguous array | Gap buffer |
| --- | --- | --- |
| Length | O(1) | O(1) |
| Insert at cursor | O(n) worst case | O(1) with free gap; O(n) on expansion |
| Delete at cursor | O(n) worst case | O(1) |
| Move cursor | O(1) | O(d) |
| Read complete text | O(n) | O(n) |
| Space | O(capacity) | O(capacity) |

A gap buffer is efficient when edits occur near the same cursor position. Large cursor jumps require moving characters. Geometric expansion gives amortised O(1) insertion for consecutive insertions at the gap. For very large documents with scattered edits, a rope or piece table may be preferable.

Other common ADTs:

| ADT | Implementation | Typical complexity |
| --- | --- | --- |
| Stack | Dynamic array | Push amortised O(1), pop O(1) |
| Queue | Circular array | Enqueue/dequeue O(1) when space available |
| Set | Hash table | Lookup expected O(1) |

Optimisation should preserve the same ADT specification. Trade-offs include speed, memory overhead, implementation complexity and usage patterns.

## Related files
- [[02 - Object Oriented Programming Features]]
- [[03 - Inheritance and Design Patterns]]
- [[04 - MVC and OO Language Features]]
- [[05 - Advanced OO Concepts]]

[[01 - Abstract Data Types#Unit 1 – Abstract Data Types|Go to top]]
