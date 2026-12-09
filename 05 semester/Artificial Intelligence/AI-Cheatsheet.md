# 1 Introduction

---
# 2 Search Techniques
[[AI-chapter-2|Link]]
3 types:
1. **uninformed** - search using only initial state of problem in systematic manner.
2. **heuristic** - extra knowledge (heuristic) to prioritize which path to explore.
3. **adversial** - 
#### uninformed types:
BFS, DFS, DLS, BDS
*So DFS, DLS takes less memory than BFS. BFS guarantees shallow solution, DLS helps in finite search space, BDS reduce no. of nodes explored but can take high memory* 
**completeness of search -** imagine you're finding the portal room in the stronghold in minecraft. you choose the longest corridor and never reach the actual room but corridor B has it. This is described by completeness.
#### heuristic types:
A*, Greedy, Local (hill climb, simulated annealing, local beam, genetic)
**hill climb -** finding a mountain to build base, always go place better than mine but might get stuck on a smaller hill.
**local beam -** use elytra to find multiple places while keeping one location $K$. But other location might converge with $K$.
**simulated annealing -** sometimes up, sometimes down. chances of choosing worse option reduces gradually.
**greedy BFS -** always choosing location near to spawn point. But it might led to a longer actual journey to the village.
**A**** - consider both distance travelled and distance remaining.

---
# 3 Knowledge & Reasoning
#### challanges
**complex representation** - there are a lot of avengers,
**ambiguity** - thor is powerful doesn't tell much,
**scalability** - 6 fow now but many comes later,
**acquisition** - arc reactor explanation from tony is not easy to comeby.
#### applications
decision making, specialized medical diagnosis, NLP system, helps robots understand the environment, organize & understand web information, analyze large datasets in research.
#### kind of knowledge
**declarative** I can describe different blocks in minecraft
**procedural** knowing how to craft things.
**meta** knowing about different knowledge
**heuristic** expert knowledge in some field.
#### conceptual graph
visual graph to teach JARVIS how avengers are connected. square vertices dor concepts and ovals for relations, edges for linking.
#### alpha beta pruning
Dr. strange finding the possibility to denend thanos, if he finds one then why bother finding the rest of the brances of multiverse ? so the other branches get pruned.

---
# 4 Predicate Logic & Probabilistic Reasoning

---
# 5 NLP, Learning, Expert Systems
**what is NLP ?**  
understand, interpret, produce human language. Studies language, develops model.

**working**  [[AI-chapter-5#5.1 Natural Language Processing|NLP]]
_input -> pre-process -> analysis -> representation in vector (01) -> training -> output._

**syntactic learning (or dependency parsing)**  [[AI-chapter-5#5.1.1 Syntactic Learning|syntactic learning]]
technique that analyses grammer of sentence.  
_tokenize -> parts-of-speech tag -> parse (parse trees) -> grammer check_

**semantic analysis**  [[AI-chapter-5#5.1.2 Semantic Analysis|semantic analysis]]
identifies meaning of words, sentences. helps understand meaning, not structure. 
_meaning clearance -> representation -> role labelling -> relationship identify_

**pragmatic processing**  
identifies intended meaning of sentences based on context.  
_context analysis -> intent recognition -> implicit meaning -> reference resolution_

**forms of learning**
1. _rote_ memorises facts and informations.
2. _inductive_ conclusion from observations and past experiences.
3. _deductive_ applies general and available rules to draw conclusions.
4. _genetic_ search & optimization technique inspired by natural seection and genetics.
5. _discovery_ identifying patterns and relations from available informations.
6. _reinforcement_ learning from rewarding and penalty system.
7. _analogy_ learning by comparing different previously solved problem of same pattern.

**neural network**  
inspired from structure and function of human brains. consists of interconnected neurones to pass info and learn patterns from data.  
_input layer -> hidden layer (process the data) -> output layer -> training -> backpropagate (correct weights and bias)_

**genetic learning**

1. _initialization_ (population of potential solution is generated as chromosome)
2. _fitness_ chromosomes are evaluated using fitness function.
3. _selection_ best performing chromosome selected.
4. _crossover_ two selected parents exchange parts of chromosome.
5. _mutation_ small random changes are intorduced in offspring.
6. _termination_ process repeats for multiple generation until satisfactory answer is reached.  
    **_crossover_** - single, two point, uniform.

**explanation based learning**  
it is efficient, better generalization by identifying important features, produce understandable rules.  
depend on domain knowledge, works good only in well defined problems, struggles in complex ones.  
_input example -> knowledge -> explanation generate -> generalize -> outcome_

**expert system**  
stores, manipulates data to generate guidance, advice, instruction.  
_components -_ knowledge base, communication components, context/situation dependent help system, problem solver.

**expert system shell**  
contains pre-built methods for knowledge representation, inference-making, explanation generate but lacks knowledge base.  
vary in complexity _simple forward-chained rule base -> advaned tools requiring specialized training_

**knowledge acquisition**  
endowing expert systems with knwolkedges of the task currently performed by knowledge engineers. includes _elicitation, collection, analysis, modeling, validation_ of knowledge.

_issues -_ knowledge is in heads, vast knowledge, can't use knowledge, busy & valuable people, each expert doesn't know everything, knowledge has shelf-life.

---

## Related files
- [[AI-CA3-QNA]]
- [[AI-QB]]
- [[AI-chapter-2]]
- [[AI-chapter-3]]
- [[AI-chapter-4]]
- [[AI-chapter-5]]
- [[AI-syllabus]]
