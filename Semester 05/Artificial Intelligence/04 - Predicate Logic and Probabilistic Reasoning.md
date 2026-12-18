---

subject: Artificial Intelligence
Studied: false
revised: 0
weightage: MEDIUM
Comments: Numeric chapter, tough
Links: 
---

> Check [[#Related files]]
# Predicate Logic & Probabilistic Reasoning
> Found more examples [[Propositional Logic|here]]
## 4.1 Representing Simple Facts in Logic
### Propositional Logic
**Propositional logic** is a formal system that represents statements (propositions) that are either true or false. Complex propositions are formed using logical connectives.

| Connective | Symbol | Meaning |
|---|---|---|
| Negation | $\neg$ | NOT |
| Conjunction | $\land$ | AND |
| Disjunction | $\lor$ | OR |
| Implication | $\rightarrow$ | IF–THEN |
| Biconditional | $\leftrightarrow$ | IF AND ONLY IF |

Propositional logic cannot directly express properties of individual objects, relationships between objects or quantification. First-order logic extends it to overcome these limitations.

### 4.1.1 Predicate Logic
**Predicate logic**, also known as **first-order logic (FOL)**, is an extension of propositional logic that allows us to express **relationships between objects** and their **properties**. In AI, predicate logic is widely used to represent **knowledge** and perform **reasoning** in more complex scenarios where relationships matter.
Unlike propositional logic, which deals with simple true/false statements, predicate logic introduces **predicates, variables, constants, and quantifiers**. These elements help in modeling real-world problems that involve **multiple objects** and their **interactions**.
#### Role of Predicate Logic in AI
- **Knowledge Representation:** It provides a structure for representing complex facts about objects and their relationships in a system.
- **Reasoning:** AI systems use predicate logic to **infer new information** from existing facts, making it suitable for **decision-making tasks**.

**Example:** “John is the father of Mary” can be represented as: Father(John,Mary)
### 4.1.2 Syntactic Elements of FOL
- **Constants:** Represent specific objects, such as Ram.
- **Variables:** Represent unspecified objects, such as $x$ and $y$.
- **Functions:** Map objects to objects, such as $FatherOf(x)$.
- **Predicates:** Represent properties or relationships, such as $Human(x)$.
- **Logical connectives:** Combine or negate logical statements.
- **Quantifiers:** Specify whether a statement applies to all or some objects.
- **Equality:** Expresses whether two terms denote the same object.

A *term* is a constant, variable or function applied to terms. An *atomic formula* is a predicate applied to terms or an equality between terms. Complex formulas are constructed using connectives and quantifiers.

### 4.1.3 Truth Evaluation
In propositional logic, a **truth table** determines the truth of a compound proposition for all possible truth assignments. In first-order logic, truth is evaluated relative to an interpretation that specifies the domain, meanings of constants, functions and predicates, and assignments to free variables. Quantified statements are evaluated over the domain.

## 4.2 Instance & ISA Relationship
Pecific attributes instance and ISA play important role particularly in a useful form of reasoning called property inheritance.
The predicates instance and ISA explicitly captured the relationships they are used to express, namely class membership and class inclusion.
### 4.2.1 Instance-of Relationship
It represents the relationship between a specific object (instance) and its class or category.
**Example:**
- Rahul is a Student.
- Delhi is a City.
- Tommy is a Dog.
### 4.2.2 Is-A Relationship
It represents the relationship between one class and another class, where one class is a subclass of another.
**Example:**
- Student is a Person.
- Dog is an Animal.
- Car is a Vehicle.
## 4.3  Computable Functions & Predicates
### 4.3.1 Computable Functions
**A computable function is a mathematical function or transformation that can be computed by an algorithm or a mechanical procedure.** It means there exist a Turing machine that given an input, will produce the correct output for that function.
For example basic arithmetic operations are **addition**, **multiplication** are computable functions. Given two numbers as inputs, a specific algorithm or program can compute their sum or product.
### 4.3.2 Predicate
**A predicate is a statement that contains variables and becomes a proposition when specific values are substituted for those variables**. Predicates express properties or relations among objects.

> **Example:** P(x) = "x is an even number"
> 	- When x = 2, P(2) is True.
> 	- When x = 3, P(3) is False.
### 4.3.3 Quantifiers
Quantifiers are used in logic to show how much a statement is true for a set of things. They show whether something is true for all members of the group, or only for some of them.
The two main types are:

**1. Universal Quantifier**
The universal quantifier (∀) indicates that a predicate is true for all elements in a given domain.
> **Example:** Let P(x) be the predicate "x is even", where x∈N.
> ∀ x ∈N, P(x)
> Translation: "For all natural numbers x, x is even."

**2. Existential Quantifier**
The existential quantifier (∃) indicates that there exists at least one element in a given domain for which the predicate is true.
> **Example:** ∃x∈N, P(x)
> Translation: "There exists a natural number x such that x is even."
### 4.3.4 Data Type Predicates
Data type predicates test whether a given term belongs to a particular data type or category. Common Prolog examples include `integer(X)`, `float(X)`, `atom(X)`, `number(X)`, `var(X)` and `nonvar(X)`.

There is no universal fixed number of data type predicates in first-order logic; the classification depends on the language or textbook used.

### 4.3.5 Unification
**Unification** is the process of finding a substitution for variables that makes two logical expressions syntactically identical. It is used in first-order inference and resolution.

A *most general unifier (MGU)* is a unifier that imposes no unnecessary restrictions on the variables. Unification fails when expressions cannot be made identical.

### 4.3.6 Normal Forms and Clausal Form
A *literal* is an atomic proposition or predicate, or its negation. A *clause* in resolution is a disjunction of literals.

- **Conjunctive Normal Form (CNF):** A conjunction (AND) of disjunctions (OR) of literals.
- **Disjunctive Normal Form (DNF):** A disjunction (OR) of conjunctions (AND) of literals.
- **Clausal form:** A representation of a formula as a set of clauses, with remaining variables implicitly universally quantified in first-order clause form. Existential quantifiers are eliminated using Skolemization when preparing formulas for resolution.

## 4.4  Resolution
Resolution is an inference rule used in Artificial Intelligence to prove whether a given statement is true or false. It is commonly used in automated theorem proving and logic-based reasoning.
It works by combining two clauses containing complementary literals to produce a new clause.
Resolution follows the principle of proof by contradiction.
- The steps are:
	1. Convert the given statements into Clause Form (CNF).
	2. Negate the statement that needs to be proved.
	3. Apply the resolution rule to eliminate complementary literals.
	4. If an empty clause (□) is obtained, the statement is proved.
## 4.5 Natural Deduction
Natural Deduction is a method of logical reasoning used in AI to prove conclusions from given facts or premises by applying logical inference rules.
It follows the way humans naturally reason and derive conclusions from known information.
#### Example of Natural Deduction
Given:
1. **All humans are mortal.**
2. **Ram is a human.**
**Prove:** Ram is mortal.

**Step 1: Represent in Predicate Logic**

$$
\forall x(Human(x)\rightarrow Mortal(x))
$$
$$
Human(Ram)
$$

**Step 2: Apply Universal Instantiation (UI)**

$$
Human(Ram)\rightarrow Mortal(Ram)
$$

**Step 3: Apply Modus Ponens (MP)**

$$
Human(Ram)
$$
$$
\therefore Mortal(Ram)
$$

**Conclusion:** Therefore, Ram is mortal.
### 4.5.1 Rules of Inference
**Inference rules** are valid patterns used to derive conclusions from existing premises.

| Rule | Premises | Conclusion |
|---|---|---|
| Modus Ponens | $P, P \rightarrow Q$ | $Q$ |
| Modus Tollens | $P \rightarrow Q, \neg Q$ | $\neg P$ |
| Hypothetical Syllogism | $P \rightarrow Q, Q \rightarrow R$ | $P \rightarrow R$ |
| Disjunctive Syllogism | $P \lor Q, \neg P$ | $Q$ |
| Conjunction | $P, Q$ | $P \land Q$ |
| Simplification | $P \land Q$ | $P$ |
| Addition | $P$ | $P \lor Q$ |
| Resolution | $P \lor Q, \neg P \lor R$ | $Q \lor R$ |

First-order logic also uses the following quantifier rules:
- **Universal Instantiation:** A universally quantified statement applies to any object in the domain.
- **Universal Generalisation:** A statement proved for an arbitrary object can be generalised to all objects, subject to the usual restrictions on assumptions.
- **Existential Instantiation:** An existential statement can be used with a fresh witness symbol, subject to scope restrictions.
- **Existential Generalisation:** If a property holds for a particular object, at least one object has that property.

### 4.5.2 Inductive and Deductive Reasoning
| Deductive Reasoning | Inductive Reasoning |
|---|---|
| Derives conclusions that logically follow from premises. | Infers generalisations or predictions from observations. |
| A valid argument with true premises guarantees a true conclusion. | Conclusions are probable rather than guaranteed. |
| Commonly used in theorem proving and rule-based systems. | Commonly used in machine learning and pattern recognition. |

## 4.6 Knowledge Representation in Uncertain Domains
**Uncertain knowledge representation** deals with information that is incomplete, unreliable, ambiguous or affected by unpredictable events. Classical logic alone cannot express degrees of confidence in uncertain facts.

AI uses the following approaches:
- **Probability theory:** Represents uncertainty through probabilities.
- **Bayesian networks:** Represent probabilistic dependencies between variables.
- **Dempster-Shafer theory:** Represents belief and combines evidence while allowing for incomplete knowledge.
- **Fuzzy logic:** Represents vagueness through degrees of membership or truth, rather than probabilities of events.

### 4.6.1 Probabilistic Reasoning
**Probabilistic reasoning** is the process of drawing conclusions under uncertainty using probabilities and available evidence.

- **Prior probability:** Initial probability of an event before observing new evidence.
- **Conditional probability:** Probability of an event given that another event has occurred.
- **Joint probability:** Probability that two or more events occur together.
- **Posterior probability:** Updated probability after observing evidence.

### 4.6.2 Bayes' Theorem
Bayes' theorem provides a method for updating the probability of a hypothesis when new evidence becomes available.

$$
P(H|E)=\frac{P(E|H)P(H)}{P(E)}
$$

Here, $P(H)$ is the prior, $P(E|H)$ is the likelihood, $P(E)$ is the probability of evidence and $P(H|E)$ is the posterior probability. The theorem applies when $P(E)>0$.
## 4.7 Semantics of Bayesian Networks
Bayesian networks (BNs), also known as belief networks (or Bayes nets for short), belong to the family of probabilistic graphical models (GMs). These graphical structures are used to represent knowledge about an uncertain domain. In particular, each node in the graph represents a random variable, while the edges between the nodes represent probabilistic dependencies among the corresponding random variables. These conditional dependencies in the graph are often estimated by using known statistical and computational methods. Hence, BNs combine principles from graph theory, probability theory, computer science, and statistics. BNs correspond to the GM structure known as a _directed acyclic graph_ (DAG). BNs are both mathematically rigorous and intuitively understandable. They enable an effective representation and computation of the joint probability distribution (JPD) over a set of random variables. A BN reflects a simple conditional independence statement. Namely that each variable is independent of its nondescendants in the graph given the state of its parents. This property is used to reduce, sometimes significantly, the number of parameters that are required to characterize the JPD of the variables.
## 4.8 Dempster-Shafer Theory
The Dempster-Shafer theory, also known as the theory of belief functions, is a generalization of the Bayesian theory of subjective probability. Whereas the Bayesian theory requires probabilities for each question of interest, belief functions allow us to base degrees of belief for one question on probabilities for a related question. These degrees of belief may or may not have the mathematical properties of probabilities; how much they differ from probabilities will depend on how closely the two questions are related. The Dempster-Shafer theory is based on two ideas: the idea of obtaining degrees of belief for one question from subjective probabilities for a related question, and Dempster's rule for combining such degrees of belief when they are based on independent items of evidence.
## 4.9  Fuzzy Sets
Fuzzy sets are sets whose elements have degrees of membership, in mathematical notation, a fuzzy set is a pair $(U, m)$ where $U$ is a set and $m: U → [0,1]$
### 4.9.1 Difference Between Crisp Set & Fuzzy Set
Crisp sets are the sets that we have used most of our life. In a crisp set, an element is either a member of the set or not. For example, a jelly bean belongs in the class of food known as candy. Mashed potatoes do not. Fuzzy sets allow elements to be partially in a set. Each element is given a degree of membership in a set. This membership value can range from 0 (not an element of the set) to 1 (a member of the set). It is clear that if one only allowed the extreme membership values of 0 and 1, that this would actually be equivalent to crisp sets. A membership function is the relationship between the values of an element and its degree of membership in a set.
### 4.9.2 Different Operations of Fuzzy Set
- Union The membership function of the Union of two fuzzy sets A and B with membership functions $\mu_A$ and $\mu_B$ respectively is defined as the maximum of the two individual membership functions. This is called the _maximum criterion_. $\mu_{A \cup B} = \max(\mu_A, \mu_B)$. The Union operation in Fuzzy set theory is the equivalent of the **OR** operation in Boolean algebra.
- Intersection The membership function of the Intersection of two fuzzy sets A and B with membership functions $\mu_A$ and $\mu_B$ respectively is defined as the minimum of the two individual membership functions. This is called the _minimum criterion_. $\mu_{A \cap B} = \min(\mu_A, \mu_B)$
## 4.10 Fuzzy Logic
Fuzzy Logic is a type of logic used in AI that deals with uncertainty and approximate reasoning. Unlike traditional Boolean logic, which gives only two possible values (True = 1 or False = 0), fuzzy logic allows values between 0 and 1.
It represents the degree of truth of a statement rather than classifying it as completely true or false.
**Example**
Suppose we want to determine whether the temperature is hot.
- *In traditional Boolean logic:*
	- Temperature = 20°C → Not Hot (0)
	- Temperature = 35°C → Hot (1)
- *In fuzzy logic:*
	- Temperature = 20°C → Hotness = 0.1
	- Temperature = 25°C → Hotness = 0.4
	- Temperature = 30°C → Hotness = 0.7
	- Temperature = 35°C → Hotness = 1.0

## Related files
- [[02 - Search Strategies]]
- [[03 - Knowledge and Reasoning]]
- [[05 - NLP, Learning and Expert Systems]]

[[04 - Predicate Logic and Probabilistic Reasoning#Predicate Logic & Probabilistic Reasoning|Go to top]]
