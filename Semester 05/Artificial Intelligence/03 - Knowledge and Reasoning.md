---

subject: Artificial Intelligence
Studied: false
revised: 0
weightage: MEDIUM
Comments:
Links: https://youtu.be/CWzpomtLqqs
---

> Check [[#Related files]]
# Knowledge & Reasoning
## 3.1 Knowledge Representation Issues
### 3.1.1 Challenges in Knowledge Representations
- Complexity makes it difficult to represent complete domain knowledge accurately.
- Ambiguity occurs when words have multiple meanings that confuse AI systems.
- Scalability becomes challenging when handling very large amounts of data.
- Knowledge Acquisition involves difficulty in collecting and storing expert knowledge.
### 3.1.2 Applications of Knowledge Representation
- Used in expert systems to provide advice and support decision-making in specialized fields such as medical diagnosis.
- Helps NLP systems understand and generate human language in applications like chatbots and translation tools.
- Enables robots to understand their environment and perform tasks such as navigation and obstacle avoidance.
- Supports the semantic web by helping machines organize and understand relationships between web information.
- Assists cognitive computing systems in analyzing large datasets to generate insights in areas like healthcare research.
## 3.2 Representation & Mapping
### 3.2.1 Kind of Knowledge That is Represented in AI System
- **Declarative Knowledge:** Declarative Knowledge is responsible for describing things, processes or events and the relations between their attributes.
- **Procedural Knowledge:** Procedural Knowledge is responsible for knowing how to do something. Moreover, this also includes how to specific task or skill is performed.
- **Meta Knowledge:** Meta Knowledge includes knowledge about other types of knowledge. It is used to describe things such as models or tags.
- **Heuristic Knowledge:** Heuristic Knowledge is responsible for representing the knowledge of some experts in a field or subject. *These are good to work but not guarantee rules based on past experiences with an awareness of approaches*.
### 3.2.2 Conceptual graph
A conceptual graph is a knowledge representation technique that represents concepts and the relationships between them using a graphical structure. It helps represent knowledge in a simple, understandable and logical form. Square vertices are used to represent concepts and oval vertices represent relations. Edges are used to link concepts with relations.
### Difference between Associative Network and Conceptual Graph

|Associative Network|Conceptual Graph|
|---|---|
|Represents knowledge through interconnected nodes and links.|Represents knowledge using concepts and their relationships.|
|Focuses on associations between ideas.|Focuses on the meaning and structure of relationships.|
|Links generally represent associations.|Links represent specific relationships between concepts.|
|Relationships may be loosely defined.|Relationships are explicitly defined.|
|Less structured representation of knowledge.|More structured and formal representation of knowledge.|
|Supports spreading activation and association-based retrieval.|Supports logical reasoning and knowledge representation.|
|Example: Dog → Animal → Pet.|Example: [Dog] → (is a) → [Animal].|

**In short:** Associative networks represent how ideas are connected, whereas conceptual graphs represent concepts and their meaningful relationships.
### 3.2.3 Alpha-Beta pruning in min-max search
Alpha-beta pruning is a search algorithm that seeks to decrease the number of nodes that are evaluated by the mini-max algorithm in its search tree. It is an adversarial search algorithm used commonly for machine playing of two player games such as Tic-tac-toe, Chess etc. It stops evaluating a move when at-least one possibility has been found that proves the moves to be worst.
$\alpha$ is the MAX possible guarantee so far.
$\beta$ is the MIN that the opponent can bring it down.
### 3.2.4 Decision Graph

A **decision graph** in Artificial Intelligence is a graphical structure used to represent **decisions**, **conditions**, **possible actions** and their **outcomes**. It consists of **nodes** representing **decisions** or **states** **and** **edges** representing **relationships** or **transitions** between them. Unlike a decision tree, a decision graph allows multiple paths to converge at the same node, reducing redundancy and improving the efficiency of the decision-making process.

**Problem**

Draw a decision tree corresponding to the following expression: If (Weather = Hot ∧ Humidity = High) ∨ (Weather = Cool ∧ Humidity = Moderate) ∨ (Weather = Rainy ∧ Wind = Strong), then start reading a story book.

*Answer*

```mermaid
flowchart TD
    A[Weather] -->|Hot| B[Humidity]
    A -->|Cool| C[Humidity]
    A -->|Rainy| D[Wind]
    B -->|High| E[Read a story book]
    B -->|Other| F[Do not read]
    C -->|Moderate| E
    C -->|Other| F
    D -->|Strong| E
    D -->|Other| F
    A -->|Other| F
```
## 3.3 Approaches to Knowledge Representation
AI uses a variety of Approaches to knowledge representation, each with unique advantages and disadvantages. Several of the frequently used Approaches to knowledge representation include:
- **Logic-Based Methods:** Knowledge is represented using formal logic in logic-based techniques, such as propositional logic, first-order logic, or fuzzy logic. These methods enable exact and rigorous representation, allowing AI systems to carry out logical inference and reasoning.
	**Example:**
	- All humans are mortal.
	- Socrates is a human.
	- Therefore, Socrates is mortal.

	Predicate logic:
	$$
	 \forall x\ (Human(x)\rightarrow Mortal(x)) \newline
	Human(Socrates)\Rightarrow Mortal(Socrates) 
	$$
	
- **Semantic Networks:** Semantic networks are ways to describe knowledge by connecting labeled edges (relationships) to nodes (concepts). With this method, knowledge graphs may be navigated and explored by AI systems and emphasize the connections between concepts.
```mermaid
graph TD
    A[Sparrow] -->|is-a| B[Bird]
    B -->|is-a| C[Animal]
    B -->|has| D[Wings]
    B -->|can| E[Fly]

```
- **Frames or scripts:** Frames and scripts capture the characteristics, traits, and behaviors of things or circumstances and convey knowledge as organized frames or templates. This method promotes reasoning based on common scenarios and makes it easier to convey complex knowledge.
**Example:** Frame for a car.

| Slot   | Value  |
| ------ | ------ |
| Object | Car    |
| Colour | Red    |
| Wheels | 4      |
| Fuel   | Petrol |
| Brand  | Toyota |
- **Ontologies:** Ontologies define concepts, relationships, and limitations within a certain domain to offer a formal representation of knowledge. They give AI systems the ability to reason and infer using domain-specific information, improving accuracy and understanding of the context.
 
	**Example: University Ontology**
- *Classes:* Person, Student, Professor, Course
- *Instances:* Rahul, Professor Sharma, Artificial Intelligence.
- *Relationships:* Student enrols in Course, Professor teaches Course.
- *Properties:* Student ID, Name, Course ID.
- *Constraints:* Every student must have a unique Student ID.
```mermaid
%%{init: {"flowchart": {"curve": "step"}}}%%
graph TD
    S[Student] -->|subclass of| P[Person]
    T[Professor] -->|subclass of| P
    S -->|enrols in| C[Course]
    T -->|teaches| C
    R[Rahul] -->|instance of| S
    A[Artificial Intelligence] -->|instance of| C

```
## 3.4 Knowledge Acquisition
It is the process of collecting knowledge from various sources, such as experts, books and databases, and storing it in a knowledge base for problem-solving.
### 3.4.1 Procedure Followed for Knowledge Acquisition

Knowledge acquisition is the process of collecting, organizing and representing knowledge from various sources to build a knowledge-based system.

1. **Identify the problem:** Define the problem and determine what knowledge is required.

2. **Identify knowledge sources:** Find sources such as human experts, books, documents, databases and research papers.

3. **Knowledge collection:** Gather relevant information using interviews, observations, questionnaires and other techniques.

4. **Knowledge analysis:** Examine the collected knowledge, remove irrelevant information and resolve inconsistencies.

5. **Knowledge representation:** Organize knowledge using rules, semantic networks, frames, conceptual graphs, etc.

6. **Knowledge verification:** Check whether the represented knowledge is accurate and complete.

7. **Knowledge validation:** Test the knowledge against real-world problems to ensure it produces correct results.

8. **Knowledge updating:** Regularly update the knowledge base with new information.

### 3.4.2 Compare Between Semantic Network & Frames
### **Comparison between Semantic Networks and Frames**

| Basis          | Semantic Networks                                                                      | Frames                                                                                          |
| -------------- | -------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------- |
| Definition     | Knowledge is represented using nodes and links to show relationships between concepts. | Knowledge is represented using structured data units called frames containing slots and values. |
| Structure      | Consists of nodes and labelled links.                                                  | Consists of frames, slots and slot values.                                                      |
| Representation | Represents knowledge in the form of a graph.                                           | Represents knowledge in the form of structured records.                                         |
| Main focus     | Emphasises relationships between concepts.                                             | Emphasises properties and characteristics of objects or situations.                             |
| Inheritance    | Supports inheritance through IS-A relationships.                                       | Supports inheritance through parent and child frames.                                           |
| Attributes     | Attributes are represented through links between nodes.                                | Attributes are represented using slots.                                                         |
| Example        | A Dog IS-A Animal.                                                                     | Dog frame: Legs = 4, Sound = Bark, Colour = Brown.                                              |
| Application    | Used for representing conceptual relationships and associations.                       | Used for representing stereotypical objects, situations and events.                             |

**Example:**

**1. Semantic Network**

```mermaid
graph TD
    A[Animal] -->|IS-A| B[Dog]
    B -->|HAS| C[Four Legs]
    B -->|MAKES| D[Bark Sound]
```

**2. Frame Representation**

```
Frame: Dog

Slots:
    Category: Animal
    Legs: 4
    Sound: Bark
    Colour: Brown
```

## Related files
- [[02 - Search Strategies]]
- [[04 - Predicate Logic and Probabilistic Reasoning]]
- [[05 - NLP, Learning and Expert Systems]]

[[03 - Knowledge and Reasoning#Knowledge & Reasoning|Go to top]]
