---

subject: Artificial Intelligence
Studied: true
revised: 0
weightage: LOW
Comments: Highly theoritical but low weightage
Links:
---

> Check [[#Related files]]
# NLP, Learning & Expert Systems
## 5.1 Natural Language Processing
Natural Language Processing (NLP) helps computers understand, interpret and produce human language. It studies language as data and develops a model that can analyse linguistic structure, meaning and context in both written and spoken communication.
##### Working of NLP (Natural Language Processing)
1. **Input Acquisition:** The system collects text from documents, messages, or websites. If the input is speech, Speech Recognition converts it into text for further processing.
2. **Pre-processing:** The text is cleaned and prepared by removing unwanted symbols, converting text into a uniform case, and splitting it into smaller units called tokens. Stop-word removal and stemming or lemmatization may also be performed.
3. **Language Analysis:** The system analyzes sentence structure and meaning by identifying parts of speech, relationships between words, named entities, and sentiment.
4. **Text Representation:** The processed text is converted into numerical vectors using techniques such as word counts, TF-IDF, word embeddings, and contextual embeddings.
5. **Model Training:** Machine learning and deep learning models learn language patterns from data to perform tasks such as classification, translation, and prediction.
6. **Output Generation:** Finally, the system produces the required result, such as a text response, translation, summary, classification, or voice response.
### 5.1.1 Syntactic Learning
Syntactic processing is a technique in Artificial Intelligence (AI) and Natural Language Processing (NLP) that analyzes the grammatical structure of a sentence. It determines how words are arranged and how they relate to one another according to the rules of a language.
Main steps of syntactic processing:
1. **Tokenization:** The sentence is divided into smaller units called tokens, such as words and punctuation marks.
2. **Part-of-Speech Tagging:** Each word is identified as a noun, verb, adjective, adverb, or another grammatical category.
3. **Parsing:** The system analyzes the grammatical structure of a sentence and identifies relationships between words using a parse tree or dependency structure.
4. **Grammar Checking:** The system checks whether the sentence follows grammatical rules and identifies possible errors.

> [!example] **Example:** Syntactic Learning
> Consider the sentence “**The boy eats an apple.**” Syntactic processing identifies “boy” as the **noun** and **subject**, “eats” as the **verb**, and “apple” as the **object**.

**Applications:** Syntactic processing is used in machine translation, grammar correction, voice assistants, question-answering systems, and text analysis.
### 5.1.2 Semantic Analysis
Semantic analysis is a technique in Artificial Intelligence (AI) and Natural Language Processing (NLP) that identifies the meaning of words, phrases, and sentences. It helps a system understand what a sentence expresses rather than simply analyzing its grammatical structure.
Main steps of semantic analysis:
1. **Word Sense Disambiguation:** Identifies the correct meaning of a word based on its context.
2. **Meaning Representation:** Converts the meaning of a sentence into a form that a computer can process.
3. **Semantic Role Labeling:** Identifies the roles of words, such as who performs an action and what is affected.
4. **Relationship Identification:** Determines relationships between words, concepts, and entities.

> [!example] **Example:** Semantic Analysis
>  In the sentence “**The bank is near the river**,” semantic analysis identifies “bank” as the **land beside a river** rather than a financial institution.

**Applications:** Semantic analysis is used in search engines, machine translation, chatbots, sentiment analysis, and question-answering systems.
### 5.1.3 Pragmatic Processing
Pragmatic processing is a technique in AI and NLP that interprets the intended meaning of a sentence by considering its context, situation, speaker's intention, and background knowledge. It helps systems understand meanings that may not be directly expressed by the words.
Main steps of pragmatic processing:
1. **Context Analysis:** Uses the surrounding conversation and situation to interpret meaning.
2. **Intent Recognition:** Identifies the speaker's purpose, such as requesting, suggesting, or commanding.
3. I**mplicit Meaning:** Understands indirect statements, implied meanings, and hints.
4. **Reference Resolution:** Identifies what words such as he, she, it, or that refer to in a conversation.

> [!example] **Example:** Pragmatic Processing
> If someone says, “**Can you open the window?**” pragmatic processing recognizes it as a **request to open the window rather than a question** about physical ability.

**Applications:** Pragmatic processing is used in virtual assistants, chatbots, dialogue systems, and conversational AI.

---
## 5.2 Learning
AI learning refers to the methods through which machines improve their performance on tasks by learning from data. This learning is typically categorized into several approaches, each suited to different types of problems and data. Understanding these approaches is crucial for leveraging AI effectively in various applications.
### 5.2.1 Inductive Learning
Inductive reasoning in AI is the process of drawing general conclusions from specific observations or past experiences. Instead of starting with fixed rules, AI systems analyze patterns in data to make predictions and improve decision-making in different situations.
- Follows a bottom-up approach by moving from specific observations to general conclusions.
- Conclusions are probabilistic and may change when new observations are introduced.
### 5.2.2 Genetic Algorithm
A Genetic Algorithm (GA) is a search and optimization technique in Artificial Intelligence inspired by the process of natural selection and genetics. It is used to find the best possible solution to complex problems by simulating the evolution of a population over multiple generations.
#### Working of Genetic Algorithm
1. **Initialization:** A population of potential solutions is randomly generated. Each solution is represented as a chromosome.
2. **Fitness Evaluation:** Each chromosome is evaluated using a fitness function, which measures how good the solution is.
3. **Selection:** The best-performing chromosomes are selected as parents for producing the next generation.
4. **Crossover:** Two selected parents exchange parts of their chromosomes to produce new offspring. This helps create potentially better solutions.
5. **Mutation:** Small random changes are introduced into the offspring to maintain diversity and prevent the algorithm from getting stuck in local optima.
6. **Termination:** The process repeats for multiple generations until a satisfactory solution is found or a maximum number of generations is reached.
#### Crossover Techniques in Genetic Algorithm
Crossover is a genetic operator used in Genetic Algorithms (GA) to combine the genetic information of two parent chromosomes to produce new offspring. It helps generate potentially better solutions by exchanging genes between parents.

**1. Single-Point Crossover**
- A random crossover point is selected in both parent chromosomes.
- All genes after that point are exchanged between the two parents.
- It is simple and commonly used in genetic algorithms.
**Example:**
```
Parent 1:  110 | 010
Parent 2:  001 | 101
	   --------
Child 1:   110 | 101
Child 2:   001 | 010
```

**2. Two-Point Crossover**
- Two random crossover points are selected in the parent chromosomes.
- The genetic material between these two points is exchanged.
- It allows the exchange of a specific segment of genes.
**Example:**
```
Parent 1:  11 | 001 | 10
Parent 2:  00 | 110 | 01
	   ------------
Child 1:   11 | 110 | 10
Child 2:   00 | 001 | 01
```

**3. Uniform Crossover**
- Each gene is selected randomly from either of the two parent chromosomes.
- A crossover mask determines which parent contributes each gene.
- A coin toss can be used to decide the selection of each gene.
- It provides greater flexibility in combining genetic information.
**Example:**
```
Parent 1:  1 1 0 0 1 0
Parent 2:  0 0 1 1 0 1

Mask:      1 0 1 0 1 0

Child 1:   1 0 0 1 1 1
```
### **Importance of Crossover**

1. Combines useful characteristics of two parent solutions.
    
2. Produces new offspring for the next generation.
    
3. Helps explore different possible solutions.
    
4. Improves the possibility of finding an optimal solution.
#### Applications
- Solving optimization problems.
- Machine learning and feature selection.
- Scheduling and resource allocation.
- Robotics and pathfinding.
- Engineering design.
#### Advantages
- Can solve complex optimization problems.
- Does not require gradient information.
- Can solve combinatorial problems of many orders of magnitude faster than brute force technique.
- Can explore multiple possible solutions simultaneously.
#### Disadvantages
- Some problems require many days or weeks to run making this expensive however still faster than brute force.
- Search is blind and undetected so it's difficult to move the GA to the optimal solution if known.
- Parameters such as mutation can significantly influence the search.
### 5.2.3 Neural Network in Artificial Intelligence
A Neural Network is a machine learning model inspired by the structure and functioning of the human brain. It consists of interconnected units called neurons that process information and learn patterns from data. Neural networks are used to solve complex problems such as image recognition, speech processing, and prediction.
#### Working of Neural Network
1. **Input Layer:** Receives input data such as images, text, or numerical values and passes it to the next layer.
2. **Hidden Layers:** Process the input using interconnected neurons. Each neuron applies weights, biases, and an activation function to extract meaningful patterns.
3. **Output Layer:** Produces the final result, such as a classification, prediction, or decision.
4. **Training:** The network compares its predicted output with the actual output and calculates the error using a loss function.
5. **Backpropagation:** The error is propagated backward through the network to adjust weights and biases, reducing prediction errors.
6. **Iteration:** The training process repeats over multiple iterations until the network achieves satisfactory accuracy.
#### Applications
- Image and facial recognition.
- Speech recognition and voice assistants.
- Natural Language Processing (NLP).
- Medical diagnosis and prediction.
- Fraud detection and recommendation systems.
#### Advantages
- Learns complex patterns from large datasets.
- Can handle nonlinear problems.
- Improves performance through training.
### 5.2.4 Explanation Based Learning
Explanation-Based Learning is a machine learning technique where an AI system learns by analyzing and understanding the underlying structure or reasoning behind a specific example. Unlike traditional learning methods that require numerous examples to generalize, EBL leverages domain knowledge to form a general rule or concept from just one or a few examples. This makes EBL particularly useful in domains where data is scarce or where understanding the rationale behind examples is more critical than just recognizing patterns.
#### How Explanation-Based Learning Works
Explanation-Based Learning follows a systematic process that involves the following steps:
1. **Input Example:** The learning process begins with a single example that the system needs to learn from. This example is typically a positive instance of a concept that the system needs to understand.
2. **Domain Knowledge:** The system uses domain knowledge, which includes rules, concepts, and relationships relevant to the problem domain. This knowledge is crucial for explaining why the example is valid.
3. **Explanation Generation:** The system generates an explanation for why the example satisfies the concept. This involves identifying the relevant features and their relationships that make the example a valid instance.
4. **Generalization:** Once the explanation is generated, the system generalizes it to form a broader concept that can apply to other similar examples. This generalization is typically in the form of a rule or a set of rules that describe the concept.
5. **Learning Outcome:** The outcome of EBL is a generalized rule or concept that can be applied to new situations. The system can now use this rule to identify or solve similar problems in the future.
####  Applications of Explanation-Based Learning
1. **Medical Diagnosis:** Helps identify diseases by analysing specific cases and applying learned medical knowledge to similar cases.
2. **Legal Reasoning:** Uses existing legal principles and precedents to analyse new cases.
3. **Automated Planning:** Learns from successful plans and applies the learned strategies to similar problems.
4. **Natural Language Processing (NLP):** Helps understand language structures, grammar and meaning. It is useful in natural language parsing and speech recognition.
#### 2. Advantages of Explanation-Based Learning
1. **Efficient Learning:** Can learn from a single example instead of requiring large datasets.
2. **Better Generalization:** Identifies the important features of an example and applies the learned rules to similar situations.
3. **Interpretable Models:** Produces understandable rules, making the system's decisions easier to explain.
#### 3. Challenges / Disadvantages of Explanation-Based Learning
1. **Dependency on Domain Knowledge:** Requires accurate and sufficient prior knowledge. Incorrect knowledge can produce incorrect results.
2. **Limited Problem Domain:** Works best in well-defined problems with clear rules and relationships.
3. **Complex Explanation Generation:** Generating explanations can require significant computational effort, especially when dealing with complex relationships.

---
## 5.3 Expert Systems
### 5.3.1 Expert System
An expert system is a software program that stores and manipulates data to generate guidance, advice, and instructions in response to user input.
#### Application and Need
They are utilized in professional sectors like medical diagnostics, construction, and simulation. They are valuable because they separate the system's stored knowledge from its problem-solving strategy, which helps keep maintenance costs low.
#### System Components
To be classified as a true expert system, it must combine four core elements:
1. A knowledge base built by domain experts.
2. Communication components.
3. A context-dependent or situation-related help system.
4. Problem-solving components, such as a line interpreter.
### 5.3.2 expert system shell
An expert system shell is a framework that contains pre-built methods for knowledge representation, inference-making, and explanation generation, but lacks any specific domain knowledge.
#### Advantages and Functionality
- It includes a built-in inference engine, allowing experts to input their own domain knowledge to construct customized applications for unique tasks (such as real-time process control or financial planning).
- Commercial shells vary in complexity, ranging from simple forward-chained rule-based systems to advanced tools that require specialized training for knowledge engineers. While they streamline development, they do not automate the knowledge acquisition process itself.
### 5.3.3 Knowledge Acquisition
Knowledge acquisition refers to the task of endowing expert systems with knowledge, a task currently performed by knowledge engineers. Knowledge acquisition includes the elicitation, collection, analysis, modeling, and validation of knowledge for knowledge engineering and knowledge management projects.

*Some of the most important issues in knowledge acquisition are as follows*:
- Most knowledge is in the heads of experts.
- Experts have vast amounts of knowledge.
- Experts have a lot of tacit knowledge that they don't know about or to use.
- Experts are very busy and valuable people.
- Each expert doesn't know everything.
- Knowledge has a "shelf life".

Many techniques have been developed to help elicit knowledge from an expert. These are referred to as knowledge elicitation or knowledge acquisition (KA) techniques. The term "KA techniques" is commonly used.
### Types of Techniques Used for Acquiring, Analyzing, and Modeling Knowledge:
- **Protocol-generation techniques** include various types of interviews (unstructured, semi-structured, and structured), reporting techniques (such as self-report and shadowing), and observational techniques.
- **Protocol analysis techniques** are used with transcripts of interviews or other text-based information to identify various types of knowledge, such as goals, decisions, relationships, and attributes. This acts as a bridge between the use of protocol-based techniques and knowledge modeling techniques.
- **Hierarchy-generation techniques**, such as laddering, are used to build taxonomies or other hierarchical structures such as goal trees and decision networks.
- **Matrix-based techniques** involve the construction of grids indicating such things as problems encountered against possible solutions. Important types include the use of frames for representing the properties of concepts and the repertory grid technique used to elicit, rate, analyze, and categorize the properties of concepts.
- **Sorting techniques** are used for capturing the way people compare and order concepts, and can lead to the revelation of knowledge about classes, properties, and priorities.
- **Limited-information and constrained-processing tasks** are techniques that either limits the time and/or information available to the expert when performing tasks. For instance, the twenty-question technique provides an efficient way of accessing the key information in a domain in a prioritized order.
- **Diagram-based techniques** include the generation and use of concept maps, state transition networks, event diagrams, and process maps. The use of these is particularly important in capturing the "what, how, when, who, and why" of tasks and events.

## Related files
- [[02 - Search Strategies]]
- [[03 - Knowledge and Reasoning]]
- [[04 - Predicate Logic and Probabilistic Reasoning]]

[[05 - NLP, Learning and Expert Systems#NLP, Learning & Expert Systems|Go to top]]
