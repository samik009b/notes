---
subject: Artificial Intelligence
Studied: false
revised: 0
weightage: MEDIUM
Comments:
Links:
---
# Predicate Logic & Probabilistic Reasoning
## 4.1 Representing Simple Facts in Logic
### 4.1.1 Predicate Logic
**Predicate logic**, also known as **first-order logic (FOL)**, is an extension of propositional logic that allows us to express **relationships between objects** and their **properties**. In AI, predicate logic is widely used to represent **knowledge** and perform **reasoning** in more complex scenarios where relationships matter.
Unlike propositional logic, which deals with simple true/false statements, predicate logic introduces **predicates, variables, constants, and quantifiers**. These elements help in modeling real-world problems that involve **multiple objects** and their **interactions**.
#### Role of Predicate Logic in AI
- **Knowledge Representation:** It provides a structure for representing complex facts about objects and their relationships in a system.
- **Reasoning:** AI systems use predicate logic to **infer new information** from existing facts, making it suitable for **decision-making tasks**.

**Example:** “John is the father of Mary” can be represented as: Father(John,Mary)Father(John, Mary)Father(John,Mary)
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
A computable function is a mathematical function or transformation that can be computed by an algorithm or a mechanical procedure. It means there exist a Turing machine that given an input, will produce the correct output for that function.
For example basic arithmetic operations are addition, multiplication are computable functions. Given two numbers as inputs, a specific algorithm or program can compute their sum or product.
### 4.3.2 Predicate
A predicate is a statement that contains variables and becomes a proposition when specific values are substituted for those variables. Predicates express properties or relations among objects.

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
## 4.6 Knowledge Representation in Uncertain Domains
???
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
- [[AI-CA3-QNA]]
- [[AI-Cheatsheet]]
- [[AI-QB]]
- [[AI-chapter-2]]
- [[AI-chapter-3]]
- [[AI-chapter-5]]
- [[AI-syllabus]]
