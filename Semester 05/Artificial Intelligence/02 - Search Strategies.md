---

subject: Artificial Intelligence
Studied: true
revised: 0
weightage: HIGH
Comments: Focus on search strategies and how to perform them in numericals
Links:
---

> Check [[#Related files]]

# Search Strategies
## 2.1 Uninformed Search Strategies
Uninformed Search Algorithms, also called **Blind Search Algorithms**, are search methods that find a solution using only the problem’s initial state, available actions and goal state, without any additional guidance or heuristic information.
- Use only the initial state, available actions and goal state to find a solution.
- Do not rely on heuristic information or prior knowledge.
- Explore the search space in a systematic manner.
- Commonly applied in pathfinding, puzzle-solving and state-space search problems.
- Can be less efficient because many unnecessary states may be explored before reaching the goal.

### 2.1.1 Types of Uninformed Search Strategies
#### 1. Breadth First Search
Breadth-First Search is an uninformed search algorithm that explores nodes level by level. It visits all nodes at the current depth before moving to the next depth level and uses a Queue (FIFO) to manage the search process.
- It explores neighboring cells level by level using a *queue (FIFO)* and avoids revisiting cells with a visited set.
- When the goal is reached, the function returns the complete path from the start to the goal.
#### 2. Depth First Search
Depth-First Search (DFS) is an uninformed search algorithm that explores one path as deeply as possible before backtracking. It uses a Stack (LIFO) to keep track of nodes during the search.
- It explores one path as deeply as possible using a *stack (LIFO)* and avoids revisiting cells with a visited set.
- When the goal is reached, the function returns the path from the start to the goal.
#### 3. Depth Limited Search
Depth Limited Search (DLS) is a variation of Depth-First Search (DFS) that restricts the search to a predefined depth limit. This helps prevent infinite exploration in large or infinite search spaces.
- It explores nodes in a depth-first manner and stops when the depth limit is reached.
- A visited set prevents revisiting cells during the search.
- If the goal is found, the function returns the path; otherwise, it returns None.
#### 4. Bi-directional Search
Bidirectional Search is a search technique that explores a problem from both the initial state and the goal state simultaneously.
- **Dual Direction:** Runs two searches that expand toward each other instead of searching entirely from
one direction.
- **Path Combination:** Combines the paths from both sides to form a solution as soon as the two searches
meet.
- **Efficiency & Optimality:** Finds a shortest path on an unweighted graph using Bidirectional Breadth First Search (BFS) while potentially exploring far fewer nodes than standard BFS.


> [!NOTE] **Bidirectional Search maintains two search frontiers:**
> - **Forward Search:** Starts from the initial state and moves toward the goal.
> -  **Backward Search:** Starts from the goal and moves toward the initial state.
> -  **Frontier Expansion:** Both searches expand their nodes level by level.
> - **Intersection Check:** After each expansion, the algorithm checks whether the two searches have reached a common node.
> - **Path Construction:** When they meet, the paths from the start and goal are combined to form the final path.

#### Uniform Cost Search
**Uniform Cost Search (UCS)** is an uninformed search algorithm that expands the node with the **lowest cumulative path cost** from the starting node.

- Uses a priority queue.
- Selects nodes based on \(g(n)\), the actual path cost.
- Does not use heuristics.
- **Complete:** Yes, if step costs have a positive lower bound and branching is finite.
- **Optimal:** Yes, under standard cost conditions.

**BFS vs UCS:** BFS prioritises the shallowest node, whereas UCS prioritises the cheapest path.

### 2.1.2 Comparison of Uniform Search Strategies

| **Strategy**             | **Basic Idea**                                                                                           | **Characteristics**                                                                                                      | **Advantages**                                                                           | **Disadvantages**                                                                                                         |
| ------------------------ | -------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------ | ---------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------- |
| **BFS**                  | Expands the shallowest unexpanded node first and searches the state space level by level.                | Uses a FIFO queue. It is complete and optimal when all step costs are equal.                                             | Guaranteed to find a solution if one exists. It finds the shallowest solution.           | Requires large memory and can be inefficient when the solution is very deep.                                              |
| **DFS**                  | Expands the deepest unexpanded node first and follows one path as far as possible before backtracking.   | Uses a LIFO stack. It is not complete in infinite-depth spaces and is not optimal.                                       | Requires relatively little memory and may find a deep solution quickly.                  | Can get stuck in an infinite path and may find a longer solution before a shorter one.                                    |
| **DLS**                  | Performs depth-first search up to a predefined depth limit and does not explore nodes beyond that limit. | Uses a depth limit along with DFS. It is complete only when the solution lies within the specified limit.                | Avoids infinite paths and requires less memory than BFS.                                 | May fail to find a solution beyond the depth limit. Selecting an appropriate limit can be difficult.                      |
| **Bidirectional Search** | Searches simultaneously from the initial state and the goal state until the two searches meet.           | Usually uses BFS from both directions. It requires the goal state to be explicitly known and the paths to be reversible. | Can significantly reduce the number of nodes explored compared with one-directional BFS. | Requires additional memory and can be difficult to implement when the goal or reverse operations are not clearly defined. |
### 2.1.3 Completeness of a Search
*A search strategy is said to be complete if it is guaranteed to find a solution when there is one.*

DFS progresses by expanding the first child node of the search tree that appears and thus going deeper and deeper until a goal node is found, or until it hits a node that has no children. Then the search backtracks, returning to the most recent node it hasn't finished exploring. No matter how deep the current node is, **DFS will always go deeper if it has a child.** The major weakness of DFS is that it will fail to terminate if there is an infinite path to the left of the path to the first solution. In other words, for many problems DFS is not complete: a solution exists but DFS cannot find it. Both Depth First Search and Breadth First Search are complete for finite state spaces. Both are systematic. They will explore the entire search space before reporting failure.

This is because the termination criterion for both the goal node and report success, or they report failure when OPEN (we assume a data structure called OPEN to store the candidates that we have generated.) becomes empty. The only difference is where the new nodes are placed in the OPEN list. Since for every node examined, all unseen successors are put in OPEN, both searches will end up looking at all reachable nodes before reporting failure. If the state space is infinite, but with finite branching then depth first search may go down an infinite path and not terminate. Breadth First Search, however, will find a solution, if there is exists one. If there is no solution, both algorithms will not terminate for infinite state spaces.
## 2.2 Heuristic Search Strategies
Informed search algorithms in AI are search methods that use extra knowledge, called heuristics, to prioritize which paths to explore. By estimating how close each possible step is to the goal, these algorithms can find solutions more quickly and efficiently than uninformed or “blind,” search. They are widely used in AI for tasks like pathfinding and puzzle solving because they help navigate large, complex search spaces.
>[!PINK] Admissible Heuristic Search
> **Admissible heuristic search** is an informed search strategy that uses a heuristic function $h(n)$ which **never > overestimates** the actual minimum cost $h*(n)$ from node $n$ to a goal node.
> $$h(n)≤h∗(n)$$
> Such a heuristic guarantees that **A*** search can find an optimal solution when the required conditions are > satisfied.
### 2.2.1 Greedy Best First Search
Greedy Best-First Search always picks the next step that looks closest to the goal, using a guess (heuristic) about which choice is best. It tries to reach the goal as quickly as possible but isn’t guaranteed to find the shortest path.
- **Advantage:** Efficient at quickly finding a solution by following the most promising paths.
- **Limitation:** Can get stuck in local optima; does not guarantee finding the shortest (optimal) path.
### 2.2.2 A* Search
A* Search finds the shortest path by combining two things: how far we have already gone and a guess of how far is left to go. It checks both actual progress and potential, so it’s very reliable if our guess (heuristic) is good. It uses a combined cost function $f(n)=g(n)+h(n)$ actual path cost so far $g(n)$ plus heuristic estimate $h(n)$ to the goal. Finds both shortest and most cost-effective path with an admissible heuristic.
- **Advantage:** Complete and optimal (when using an admissible heuristic); widely applicable.
- **Limitation:** Can consume high memory for large graphs or spaces.
> [!example]- **Example:** A* Search
> ```mermaid
> graph LR
>     S["S"] -->|2| A["A (h=4)"]
>     S -->|4| B["B (h=3)"]
>     A -->|3| C["C (h=2)"]
>     B -->|5| G["G (h=0)"]
>     C -->|2| G
> ```
> **Formula:** $f(n)=g(n)+h(n)$
>
> - $g(n)$ = Actual cost from start.
> - $h(n)$ = Estimated cost to goal.
> - $f(n)$ = Estimated total cost.
>
> | Node | g(n) | h(n) | f(n) |
> |---|---:|---:|---:|
> | A | 2 | 4 | 6 |
> | B | 4 | 3 | 7 |
> | C | 5 | 2 | 7 |
> | G (via C) | 7 | 0 | 7 |
>
> A* always selects the available node with the lowest f(n).
>
> **Optimal path:** S → A → C → G
>
> **Total cost:** 2 + 3 + 2 = 7
### 2.2.3  Difference Between Greedy BFS and A* Search Algorithm

| **Feature / Metric**                | **Greedy Best-First Search (Greedy BFS)**                                                                    | **A* Algorithm**                                                                                                            |
| ----------------------------------- | ------------------------------------------------------------------------------------------------------------ | --------------------------------------------------------------------------------------------------------------------------- |
| **Evaluation Function**             | $f(n) = h(n)$<br>(Evaluates nodes based solely on estimated distance to goal)                                | $f(n) = g(n) + h(n)$<br>(Combines actual cost from start node $g(n)$ and estimated cost to goal $h(n)$)                     |
| **Use of Past Knowledge ($g(n)$)**  | No, ignores past path cost $g(n)$                                                                            | Yes, incorporates past path cost $g(n)$                                                                                     |
| **Completeness**                    | **Not complete** in general<br>(Risk of getting trapped in infinite loops/paths)                             | **Complete**<br>(Guaranteed to find a solution if one exists, unless search space if infinite)                              |
| **Optimality**                      | **Not optimal**<br>(The path found may not be the shortest/lowest-cost path)                                 | **Optimal**<br>(Guaranteed to find the optimal path when using an admissible heuristic)                                     |
| **Time Complexity**                 | $O(b^m)$<br>(where $b$ is max branching factor, $m$ is max search depth)                                     | $O(b^m)$<br>(where $b$ is max branching factor, $m$ is max search depth)                                                    |
| **Space Complexity / Memory Usage** | **Lower memory footprint**<br>Keeps nodes on the fringe/frontier in memory; expanded nodes can be discarded. | **Higher memory footprint**<br>Must keep all nodes in memory while searching, making it impractical for huge search spaces. |
| **Search Behavior**                 | Purely heuristic-driven, greedy search toward the goal.                                                      | Informed exhaustive search balancing path cost and heuristic estimate.                                                      |
### 2.2.4 Difference Between Greedy BFS and BFS
|BFS (Breadth-First Search)|Greedy Best-First Search|
|---|---|
|Uninformed search|Informed search|
|Explores level by level|Explores the node closest to the estimated goal|
|Uses FIFO queue|Uses priority queue|
|No heuristic function|Uses heuristic \(h(n)\)|
|Complete with finite branching|Not generally complete|
|Optimal for equal step costs|Not necessarily optimal|
> [!example]- **Example:** BFS vs Greedy BFS
> ```mermaid
> graph TD
>     S["S"] --> A["A (h=8)"]
>     S --> B["B (h=2)"]
>     A --> C["C (h=6)"]
>     A --> D["D (h=5)"]
>     B --> E["E (h=1)"]
>     B --> F["F (h=4)"]
>     E --> G["G (h=0)"]
> ```
> **BFS:** S → A → B → C → D → E → F → G
>
> **Greedy BFS:** S → B → E → G
>
> BFS prioritizes depth, while Greedy BFS prioritizes the lowest heuristic value h(n).
### 2.2.5 Local Search Algorithms & Optimisation
#### 1. Hill Climbing Search
Hill-Climbing search algorithm is a simple local search algorithm that continuously moves toward a better neighboring solution until no improvement is possible.
> [!yellow] **Process**:
> - **Start**: Begin with an initial solution.
> - **Evaluate**: Assess the neighboring solutions.
> - **Move**: Transition to the neighbor with the highest objective function value if it improves the current solution.
> - **Repeat**: Continue this process until no better neighboring solution exists.

**Pros**:
- Easy to implement.
- Works well in small or smooth search spaces.
**Cons**:
- May get stuck in local optima.
- Limited exploration of the search space.
![[state-space-hill-climb.excalidraw|608]]

> [!example]- **Example:** Hill Climbing
> Assume higher values are better.
> ```mermaid
> graph LR
>     A["A (3)"] --> B["B (5)"]
>     B --> C["C (8)"]
>     C --> D["D (6)"]
>     D --> E["E (10)"]
> ```
> 1. Start at A (3).
> 2. Move to B (5), then C (8).
> 3. Reject D (6) because it is worse.
> 4. Stop at C (8).
>
> **Result:** Gets stuck at a local maximum, missing the global maximum E (10).

| Variant                         | Explanation                                                                                                                          |
| ------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------ |
| *Simple Hill Climbing*          | Checks neighbours one by one and moves to the **first** one that is better than the current state.                                   |
| *Steepest-Ascent Hill Climbing* | Checks **all** neighbours and moves to the **best** one. It is slower per step but takes the biggest improvement.                    |
| *First-Choice Hill Climbing*    | Picks a **random** neighbour among the uphill ones, so it doesn't always take the best move.                                         |
| *Stochastic Hill Climbing*      | Generates neighbours randomly and moves to the first better one it finds. It is useful when a state has a huge number of neighbours. |
| *Random-Restart Hill Climbing*  | Runs hill climbing many times from **random starting points** and keeps the best result. It helps escape local maxima.               |
| *Simulated Annealing*           | A hill-climbing relative that sometimes accepts **worse** moves, with the probability shrinking over time, to escape local maxima.   |
| *Local Beam Search*             | Keeps **k** states at once instead of one, and each step keeps the best k neighbours from all of them.                               |

#### 2. Simulated Annealing Search
Simulated Annealing is a local search algorithm inspired by the heating and cooling process in metallurgy. It occasionally accepts worse solutions to escape local optima, with the acceptance probability decreasing over time.
> [!yellow] **Process**:
>- **Start**: Begin with an initial solution and an initial temperature.
> - **Move**: Transition to a neighboring solution with a certain probability.
> - **Cooling Schedule**: Gradually reduce the temperature over time.
> - **Probability Function**: Accept worse solutions with decreasing probability as temperature lowers.

**Pros**:
- Helps escape local optima due to probabilistic acceptance of worse solutions.
- Explores the search space more effectively.
**Cons**:
- Requires careful parameter tuning.
- Computationally expensive due to repeated evaluations.

> [!example]- Simulated Annealing
> Assume higher values are better.
> ```mermaid
> graph LR
>     A["A (3)"] --> B["B (5)"]
>     B --> C["C (8)"]
>     C --> D["D (6)"]
>     D --> E["E (10)"]
> ```
> 1. Start at A (3).
> 2. Move to B (5), then C (8).
> 3. Accept the worse state D (6) with probability $P=e^{-2/T}$.
> 4. Move to E (10).
>
> **Result:** Can escape the local maximum and reach the global maximum.
>
> Higher temperature (T) increases the probability of accepting worse states. Temperature gradually decreases during the search.
#### 3. Genetic Algorithm
Genetic Algorithms (GAs) are inspired by the process of natural selection and evolution. They work with a population of solutions and evolve them over time using genetic operators like selection, crossover and mutation.
> [!yellow] **Process**:
> - **Initialize**: Start with a population of random solutions.
> - **Evaluate**: Assess the fitness of each solution.
> - **Select**: Choose the best solutions for reproduction based on their fitness.
> - **Crossover**: Combine pairs of solutions to produce new offspring.
> - **Mutate**: Apply random changes to offspring to maintain diversity.
> - **Replace**: Form a new population by selecting which solutions to keep.

**Pros**:
- Can explore a broad solution space and find high-quality solutions.
- Suitable for complex problems with large search spaces.
**Cons**:
- Can be computationally expensive
- Requires tuning of various parameters like population size and mutation rate.

> Further discussed [[05 - NLP, Learning and Expert Systems#5.2.2 Genetic Algorithm|here]]

#### 4. Local Beam Search
**Local Beam Search** is a local search algorithm that maintains \(k\) states simultaneously and selects the best \(k\) successors at each iteration based on an evaluation function.

**Steps:**
1. Start with \(k\) randomly selected states.
2. Generate all successors of these states.
3. Check whether any successor is a goal state.
4. Select the best \(k\) successors collectively and discard the rest.
5. Repeat until the goal is reached or a stopping condition is met.

**Limitation:** All \(k\) states may converge towards the same local optimum, reducing search diversity.

> [!example]- **Example:** Local Beam Search (k = 2)
> Assume higher heuristic values are better.
> ```mermaid
> graph TD
>     A["A (3)"] --> C["C (5)"]
>     A --> D["D (2)"]
>     B["B (4)"] --> E["E (7)"]
>     B --> F["F (6)"]
>     E --> G["G (8)"]
>     E --> H["H (4)"]
>     F --> I["I (9)"]
>     F --> J["J (5)"]
> ```
> 1. Start with two states: A and B.
> 2. Generate all successors: C, D, E, F.
> 3. Select the best two: E and F.
> 4. Generate their successors: G, H, I, J.
> 5. Select the best two: I and G.
> 6. Repeat until the goal is reached.
>
> Unlike hill climbing, local beam search maintains multiple states simultaneously and selects the best k successors collectively.
## 2.3 Adversial Search
Adversarial search is a search technique in Artificial Intelligence used in competitive environments where multiple agents have conflicting goals.

Unlike traditional search algorithms, an agent must consider not only its own actions but also the possible actions of its opponent.

**Examples:** Chess, Tic-Tac-Toe, Checkers.
### 2.3.1 Games
A game is a competitive environment in which two or more players perform actions according to predefined rules to achieve their respective objectives.

In classical adversarial search, games are generally assumed to be two-player, deterministic, zero-sum games with perfect information.

A game is formally defined by components:

| Component        | Description                                       |
| ---------------- | ------------------------------------------------- |
| Initial State    | Starting configuration of the game                |
| Player(s)        | Determines whose turn it is in state s            |
| Actions(s)       | All legal moves in state s                        |
| Result(s, a)     | State resulting from performing action a          |
| Terminal Test(s) | Determines whether the game has ended             |
| Utility(s, p)    | Numerical payoff of a terminal state for player p |
#### Game Tree
A game tree is a tree representation of all possible moves and resulting states of a game.

There are generally two players:
- **MAX:** Tries to maximize the utility value.
- **MIN:** Tries to minimize MAX's utility value.
### 2.3.2 Optimal Decisions & Strategies in Games
An optimal decision is the action that provides the best guaranteed outcome for a player, assuming that the opponent also plays optimally.

```mermaid
graph TD
 A["MAX (3)"] --> B["MIN (3)"]
 A --> C["MIN (2)"]
 B --> D["3"]
 B --> E["5"]
 C --> F["2"]
 C --> G["9"]
 class A,B,D green

```
### 2.3.3 Minimax Search Procedure
MAX attempts to maximize the utility value, while MIN attempts to minimize it.

**Procedure**
1. Construct the game tree from the initial state.
2. Expand the tree by generating all possible legal moves until terminal states are reached.
3. Assign utility values to the terminal states.
4. Traverse the tree upwards using backtracking.
5. At each MIN node, select the minimum value among its children.
6. At each MAX node, select the maximum value among its children.
7. Return the action corresponding to the maximum utility at the root node.
### 2.3.4 Alpha-Beta Pruning
Alpha-beta pruning is an **optimization technique** for a minimax algorithm that reduces the number of nodes evaluated in a game tree. It **eliminates branches that cannot influence the final decision**, allowing the algorithm to search deeper into the tree in less time while producing the same result as standard Minimax.

**Working**
The algorithm maintains two values, Alpha (α) and Beta (β), while traversing the game tree:

- **Alpha:** denotes the best value that the maximizer currently can guarantee at that level or above. 
- **Beta:** denotes the best value that the minimizer currently can guarantee at that level or below.

> [!example]- **Example:** Minimax Search Algorithm
> Consider a two-player game with MAX as the root node.
>
> ```mermaid
> graph TD
> A["MAX = 5"] --> B["MIN = 3"]
> A --> C["MIN = 5"]
> A --> D["MIN = 2"]
> B --> E["3"]
> B --> F["8"]
> C --> G["5"]
> C --> H["9"]
> D --> I["2"]
> D --> J["7"]
> ```
>
> **Step 1: Evaluate the terminal nodes.**
> The utility values are 3, 8, 5, 9, 2 and 7.
>
> **Step 2: Evaluate the MIN nodes.**
> - Left: min(3, 8) = 3
> - Middle: min(5, 9) = 5
> - Right: min(2, 7) = 2
>
> **Step 3: Evaluate the MAX node.**
> - MAX = max(3, 5, 2) = 5
>
> **Result:** MAX selects the middle branch with an optimal utility value of 5, assuming that MIN also plays optimally.
### 2.3.5 Additional Refinements
Additional refinements are techniques used to improve the efficiency and decision-making ability of adversarial search algorithms.

Minimax and Alpha-Beta Pruning can still be computationally expensive for complex games like chess. Additional refinements help overcome these limitations.

Common refinements include:
- **Move ordering:** Examining promising moves first to increase alpha-beta pruning.
- **Depth-limited search:** Searching the game tree only up to a predefined depth.
- **Evaluation function:** Estimating the utility of non-terminal states without searching further.
- **Iterative deepening:** Repeatedly searching with increasing depth limits.
- **Transposition table:** Storing previously evaluated game states to avoid redundant calculations.
### 2.3.6 Iterative Deepening
**Iterative deepening** is a search technique in which a depth-limited search is repeatedly performed by gradually increasing the depth limit until a goal is found or a resource limit is reached.

In adversarial search, Minimax or Alpha-Beta Pruning is performed repeatedly with increasing depth limits.

**Working procedure**
1. Set the initial depth limit to 1.
2. Search the game tree up to that depth.
3. Store the best move found.
4. Increase the depth limit by 1.
5. Repeat until the time limit is reached.
6. Return the best move from the last completed iteration.

```mermaid
graph TD
 A((A)) --> B((B))
 A --> C((C))
 B --> D((D))
 B --> E((E))
 C --> F((F))
 C --> G((G))
 D --> H((H))
 D --> I((I))
 class A gray
 class B,C blue
 class D,E,F,G orange
 class H,I green

```

|Iteration|Depth limit|Nodes explored|
|---|---|---|
|1|1|A, B, C|
|2|2|A, B, C, D, E, F, G|
|3|3|All nodes|

Each iteration searches deeper and potentially produces a better decision.

**Advantages**
- Requires relatively low memory.
- Provides a usable decision even if interrupted after a completed iteration.
- Improves move ordering in alpha-beta pruning.
- Useful in games with strict time limits.

**Disadvantage**
Previously explored nodes are visited again in subsequent iterations, introducing computational overhead.

## 2.4 Comparison of Searching Algorithms on Their Completeness
| Search Algorithm         | Complete?   | Condition                                    |
| ------------------------ | ----------- | -------------------------------------------- |
| BFS                      | Yes         | Finite branching factor                      |
| DFS                      | No          | May follow an infinite path                  |
| DLS                      | Conditional | Depth limit ≥ goal depth                     |
| Bidirectional Search     | Yes         | BFS in both directions, valid reverse search |
| Uniform Cost Search      | Yes         | Step costs bounded above zero                |
| Iterative Deepening      | Yes         | Finite branching factor                      |
| Greedy Best-First Search | No          | May follow misleading heuristics             |
| A* Search                | Yes         | Standard heuristic and cost conditions       |
| Hill Climbing            | No          | May get stuck at local optima                |
| Simulated Annealing      | Conditional | Suitable cooling schedule and unlimited time |
| Local Beam Search        | No          | May discard promising states                 |
| Genetic Algorithm        | No          | No guaranteed solution                       |

---
## Related files
- [[03 - Knowledge and Reasoning]] 
- [[04 - Predicate Logic and Probabilistic Reasoning]]
- [[05 - NLP, Learning and Expert Systems]]

[[02 - Search Strategies#Search Strategies|Go to top]]
