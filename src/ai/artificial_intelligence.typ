#import "/templates/frontpage.typ" : frontpage
#import "/templates/style.typ": style
#import "/templates/index.typ": index

#set text(font: "Google Sans", size: 12pt)

#set page(margin: 0cm)

#frontpage(
  title: "Artificial Intelligence",
  professors: "Prof. Sperduti Alessandro",
  year: "2026/2027",
  background1: rgb(152, 251, 203),
  background2: rgb(253, 253, 150),
)

#show: style

#pagebreak()

#index()

#pagebreak()

#set page(numbering: "1")
#counter(page).update(1)

= Agents
\
- *Agent*: An agent is a #underline()[perceiving] and #underline()[acting] entity, in our case we study *rational agents* which is an agent that:

  - Achieves its goals as much as possible given the available information.

  - Searches to maximize the satisfaction of its needs by exploiting available or acquirable information.
  If we abstract its definition an agent is a _function_ of all the possible sequences of perceptions $P^*$ to (eligible) actions $A$.
  $ f: P^* --> A $
  For obvious reasons, among all the classes of environments and tasks, we look for the single agent (or class of agents) that has the best performances.

  - #underline()[*Note*]: For computational limitations _perfect rationality_ is unachievable, so our job here is to design the best program given the resources we have at hand.

  #figure(
    image("asset/artificial-intelligence-1.png", width: 50%),
    caption: [
      Structure of an agent
    ],
  )
  The *agent function* maps from all the possible sequences of perceptions $P^*$ to actions $A$.

  - #underline()[*EXAMPLE*]: Vacuum Cleaner Agent.
    - _Perceptions_: ${"A", "B"}$

    - _Actions_: ${"Left", "Right", "Suck", "NoOp"}$

    - _Status_: ${"Clean", "Dirty"}$
    #figure(
      image("asset/artificial-intelligence-2.png", width: 50%),
      caption: [
        Vacuum cleaner agent example
      ],
    )
  #figure(
    table(
      columns: (1fr, 0.5fr),
      inset: 10pt,
      align: horizon,
      fill: (col, row) => if row == 0 { rgb("f0f0f0") } else { none },
      table.header([*Percept Sequence*], [*Action*]),
      $
        ["A, Clean"]\
        ["A, Dirty"]\
        ["B, Dirty"]\
        ...\
      $,
      $
        "Right"\
        "Suck"\
        "Left"\
        ...
      $,
    ),
    caption: [
      Vacuum cleaner agent example
    ],
  )

```py
  def reflex_vacuum_agent(location, status):
    if status == "Dirty":
      return "Suck"
    elif location == "A":
      return "Right"
    elif location == "B":
      return "Left"
```

- *Rationality*: It's a measure of performances set for an agent that evaluates the sequence of perceptions, it can be different based on the agent goals and its context.\ A *rational agent* chooses any action that maximizes the expected value of the performance measure #underline()[based on the sequence of perceptions obtained up to the current instant.]

  - Rationality $==>$ Exploration, Learning, Autonomy.

- *Performance Environment Actuators Sensors (PEAS)*: It's a framework that we use to describe and evaluate rational agents because it defines how an agent interacts with its environment. \ We can use it to design agents that can reach their goals effectively.
  - *Performance Measure*: It defines how the success of an agent is evaluated, determines whether the agent's actions are achieving the desired goal and guides the agent into making better decisions.

  - *Environment*: Everything surrounding an agent that can be observed or interacted with by the agent while performing its task. It can change over time.

  - *Actuators*: They are the components that the agent uses to perform actions and interact with the environment. They convert decisions into actions.

  - *Sensors*: They are the components that collect information from the environment and provide them to the agent in order for it to make appropriate decisions.

After all this we can say that agents can be summarized with this simple formula:

$ "Agent = Architecture + Program" $

Where:
- *Architecture*: It's the physical infrastructure supporting the execution of the program.

- *Program*: Is the entity that takes the current percept as input from the sensors and returns an action to the actuators.

```py
percepts = []                      # A sequence, initially empty.
table = [...]                         # Table of actions, indexed by percept sequences.
def table_driven_agent(percept):

  global percepts, table

  percepts.append(percept)
  action = lookup(percepts, table)
  return action
```

== Types of Agents & Environments
\
- *Simple Reflex Agents*: They are simple agent designs that are built on the concept of making choices based on immediate environmental stimuli.

  - They are based on a set of predefined rules or conditional action pairs that dictate how the agents responds to unique sensory inputs.

  - They have a minimalist approach to decision making in order to prioritize simplicity and efficiency.

  - They don't have internal memory meaning they have only access to the present sensory input and base the action entirely on that.

  - #underline()[*PROBLEM*]: If the environment is _partially observable_ it can fail, to avoid that it needs to track past perceptions (internal state).

  #figure(
    image("asset/artificial-intelligence-3.png", width: 50%),
    caption: [
      Simple Reflex Agent Schema
    ],
  )

- *Model-Based Reflex Agents*: They are a more "complex" version of Simple Reflex Agents which, as we said before, are agents that only have the context of the current perception, Model-based Reflex Agents also maintain an internal representation (called *model*) of the environment which allows them to anticipate the consequences of their actions.

#figure(
  image("asset/artificial-intelligence-4.png", width: 50%),
  caption: [
    Model-based Reflex Agent Schema
  ],
)
- *Goal-based Agents*: They are agents designed to plan, execute, and adjust their actions dynamically to meet predefined goals. It's a useful approach in environments where adaptability is fundamental.
  - *Goal*: It's a specific objective for the agent to achieve, the goal itself also provides clear directions for the agent's decisions and actions.
  This type of agent has three different phases:

  - *Planning*: It's the phase of determining the sequence of actions required to achieve the goal.

  - *Execution*: It's the phase where the agent actually executes the planned actions.

  - *Adaptation*: During execution the agent might encounter obstacles or changes, this phase is required in order for the agent to modify its plans and actions dynamically in order to still achieve its goal.

#figure(
  image("asset/artificial-intelligence-5.png", width: 50%),
  caption: [
    Goal-based Agent Schema
  ],
)

- *Utility-based Agents*: They are agents that have the ability to make rational decisions based on a utility function and are designed to optimize their performance by maximizing utility measures.

  - *Utility Function*: A utility function $U(s)$ maps each state $s$ to real numbers that indicate the utility of the state. Its purpose is to quantify the agent's preferences so that it can evaluate different states and since this agent's objective is to maximize utility it will choose actions that lead to the most desirable outcomes.

#figure(
  image("asset/artificial-intelligence-6.png", width: 50%),
  caption: [
    Utility-based agent schema
  ],
)

- *Learning Agents*: It's an entity designed to autonomously interact with its environment, it acquires information from it and adapts its behaviour to improve performances over time. They can dynamically change their decision-making processes depending on experience instead of previously determined instructions.

#figure(
  image("asset/artificial-intelligence-7.png", width: 50%),
  caption: [
    Learning agent schema
  ],
)

We can represent the environment in many ways:

- *Atomic Representation*: Each state of the environment is indivisible.

- *Factored Representation*: Splits up each state into a fixed set of variables that can have a value.

- *Structured Representation*: Objects and their relationships with each other can be described explicitly.

#figure(
  image("asset/artificial-intelligence-8.png", width: 70%),
  caption: [
    Environment representations
  ],
)

#pagebreak()

= Problem Solving with Agents
\
_How do we solve problems by #underline[searching]?_

```py
seq = []                              # An action sequence, initially empty.
state = State()                       # Description of the current "world" state.
goal = None                           # The goal, being a goal-based agent, initially empty.
problem = Problem()                   # A Problem formulation.

def simple_problem_solving_agent(percept):

  global seq, state, goal, problem

  state = UpdateState(state, percept)
  if seq.isEmpty() == True:
    goal = FormulateGoal(state)
    problem = FormulateProblem(state, goal)
    seq = Search(problem)
    if seq == "Failure":
      return None
  action = First(seq)
  seq = Rest(seq)
  return action
```
\
- #underline()[*EXAMPLE*]: We are on holiday in Romania, we are currently in Arad, tomorrow we have to catch a flight in Bucharest.
  - *Goal Formulation*: Be in Bucharest.
  - *Problem Formulation*:
    - _States_: The various Romanian cities.
    - _Actions_: The drive between cities.
  - *Solution Structure*: Sequence of cities crossed from Arad to Bucharest.

#figure(
  image("asset/artificial-intelligence-9.png", width: 80%),
  caption: [
    Simple graph of states and actions for the Romania driving example
  ],
)

_How do we formulate this problem formally?_

- *Problem Formulation*: A problem is defined by four items:
  - *Initial State*: The starting point from which the agent starts to work towards its goal. In this case it will be "Arad".
  - *Successor Function*: it's a function that, given a state $x$, returns the set of pairs (action, resulting state) $ E(x) = {(a, y) : a "is applicable in" x "and leads to" y} $ In our case it would look like something like this $ E("Arad") = { ("Arad" --> "Zerind", "Zerind"),...} $ #underline()[Alternatively] we can define separately:

    - Actions that can be performed in a given state.
    - The effect obtained by applying each action.
  - *Goal Test*
    - *Explicit*: $x = "at Bucharest"$

    - *Implicit*: $"NoDirt"(x)$

  - *Path Cost*: Something that gets added up along the computation. In our case it could be _sum of distances_, _number of actions executed_, ... .
    - *Step Cost*: Is defined as $ c(x,a,y) >= 0 $ where:

      - $x$ is the _current state_.
      - $a$ is the _chosen action_.
      - $y$ is the _resulting state_.
  - *Solution*: It's a sequence of actions that leads from the _initial state_ to the _goal state_.

As we know, the real world is very complex to formulate into a problem with states, actions etc. which is why we are going to abstract the _State Space_ (e.g. Arad instead of specific locations in Arad), the _Action Space_ (e.g. simple _city-to-city_ routes instead of _street-to-street_ specifically) and _Solution_ (where a set of state must be a solution applicable to the real world).

- #underline()[*EXAMPLE*]:
#figure(
  image("asset/artificial-intelligence-10.png", width: 65%),
  caption: [
    Driving in Romania Iterations example
  ],
)

#pagebreak()

== Uninformed Search Strategies

=== Tree Search and Graph Search

- *Tree Search*: It's a _strategy_ that explores a problem's *state space* by organizing potential paths into a tree structure where the root is the initial state and the branches represent sequences of actions leading to new states. It uses a collection called *frontier* which acts as the to-do list of nodes to visit.
  - *Amnesia*: This algorithm has no memory of the states it has already visited which means that, if two different action sequences lead to the same state, they will be treated as two separated branches.

```py
def tree_search(problem):
    # 1. Create a starting node using the initial state and place it into the frontier
    frontier = create_frontier()
    frontier.add(make_node(problem.initial_state()))

    while True:
        # 2. Check if there's anywhere left to explore
        if frontier.is_empty():
            return None # Failure

        # 3. Remove a node from the frontier for consideration
        node = frontier.pop()

        # 4. Check if we've reached the goal
        if problem.is_goal(node.state):
            return node # Success (returns node to extract path)

        # 5. Expand the node and add all resulting children to the frontier
        for child in node.expand(problem):
            frontier.add(child)
```
\
- *Graph Search*: It's an upgraded version of the tree search designed for state spaces that fit comfortably into the form of general graphs, it works similarly to its ancestor with the difference that it also has a memory structure called *explored set* to prevent the amnesia problem.
- *Parsimony*: Thanks to the implementation of the explored set and a duplicate checking mechanism it refuses to re-expand states it has already handled.
- *Separation*: It's the way the graph search algorithm divides the overall state space into two regions, explored and unexplored.
  $ "StateSpace" = "ExploredRegion" union "UnexploredRegion" $
  \
```py
def graph_search(problem):
    # 1. Initialize the frontier with a node containing the initial state
    initial_node = Node(problem.initial_state())
    frontier = [initial_node]

    # 2. Initialize the explored set to be empty
    explored = set()

    while True:
        # 3. Check if there's anywhere left to explore
        if len(frontier) == 0:
            return None # Failure

        # 4. Remove a node from the frontier for consideration
        node = frontier.pop()

        # 5. Check if we've reached the goal
        if problem.is_goal(node.state):
            return node # Success (returns node to extract path)

        # 6. Add the node to the explored set
        explored.add(node.state)

        # 7. Expand the node and add children only if not in frontier or explored
        for child in node.expand(problem):
            state_in_frontier = any(n.state == child.state for n in frontier)
            if child.state not in explored and not state_in_frontier:
                frontier.append(child)
```
\
\
- *Nodes vs State*: A *state* is the representation of a physical configuration and a *node* is a data structure constituting part of a search tree and it includes *parent*, *children*, *depth* and *path cost* $g(x)$.

#figure(
  image("asset/artificial-intelligence-11.png", width: 45%),
  caption: [
    Node vs State example
  ],
)

=== Breadth First Search (BFS)

It's a search strategy in which we explore the state space *level by level*, it widens its net outward from the root.
- *Frontier*: It's a *FIFO Queue* where the oldest nodes are the ones explored first.
- *How it works*:
  - _Start from root_.
  - _Explore all immediate children (Depth 1)._
  - _Move to Depth 2._
  - _Repeat._

#figure(
  image("asset/artificial-intelligence-12.png", width: 65%),
  caption: [
    BFS schema
  ],
)

=== Uniform-Cost Search (UCS)

It's mostly known as the *Dijkstra's Algorithm* and it's a search strategy designed to find the cheapest path to a goal, unlike BFS that expands the shallowest node UCS expands the cheapest node.
- *Frontier*: It's a *Priority Queue* where the nodes are ordered based on the cost spent to arrive there from the start (the function $g(n)$) which is memorized by every node.
- *How it works*:
  - _Pop the node from the frontier with lowest $g(n)$._
  - _If it's the goal, stop and return the solution._
  - _If not, expand it, calculate the path cost for each child and add them to the frontier._
  - _Repeat._
#figure(
  image("asset/artificial-intelligence-13.png", width: 45%),
  caption: [
    Dijkstra's algorithm schema
  ],
)

=== Depth First Search (DFS)

It's the exact opposite approach of BFS, DFS goes as deep as possible in a branch before backtracking.
- *Frontier*: It's a *LIFO Stack*, which means that the most recently generated child is the one being explored first.
- *How it works*:
  - Start from root and dive down from first child.
  - It dives to that child's first child until a dead end.
  - When all children have been explored or a dead end has been reached we backtrack to the most recent junction.
#figure(
  image("asset/artificial-intelligence-14.png", width: 65%),
  caption: [
    DFS schema
  ],
)

=== Iterative Deepening Search (IDS)

It's a search strategy designed to get the memory usage of DFS and the completeness of BFS.
- *How it works*: Instead of running a single massive search it runs a series of *Depth-Limited Searches (DLS)* increasing the depth limit along the way.
  - _*$"DL" = 0$*: Only check the root._
  - _*$"DL" = 1$*: Go down to only the root's children level checking if the goal is there, if it fails increment depth._
  - _*Repeat* until the goal is found._
#figure(
  image("asset/artificial-intelligence-15.png", width: 75%),
  caption: [
    IDS schema
  ],
)

=== Bidirectional Search

It's a search strategy that divides the search into two separate searches:
- *Forward Search*: Start from the initial state and move forward to the goal.
- *Backward Search*: Start from the goal state and move backward to the initial state.
The search will stop when the two meet in the middle.
- *How it works*:
  - _Initialize two frontiers for the two searches._
  - _Alternate expansion for both searches._
  - _If a collision is detected form a solution from start to goal._
  - _Repeat._
#figure(
  image("asset/artificial-intelligence-16.png", width: 75%),
  caption: [
    Bidirectional Search schema
  ],
)


=== Evaluation Table

#figure(
  table(
    columns: (1fr, 0.9fr, 0.9fr, 0.9fr, 0.9fr, 0.9fr, 1fr),
    inset: 5pt,
    align: horizon,
    fill: (col, row) => if row == 0 or col == 0 { rgb("f0f0f0") } else { none },
    table.header([*Criterion*], [*BFS*], [*UCS*], [*DFS*], [*DLS*], [*IDS*], [*Bidirectional*]),
    [*Completeness*], [YES], [YES], [NO], [NO], [YES], [YES],
    [*Time*],
    [$O(b^d)$ ],
    [$ O(b^(1 + floor(C^* / epsilon))) $],
    [$ O(b^m) $],
    [$ O(b^l) $],
    [$ O(b^d) $],
    [$ O(b^(d/2)) $],

    [*Space*],
    [$ O(b^d) $],
    [$ O(b^(1 + floor(C^* / epsilon))) $],
    [$ O(b m) $],
    [$ O(b l) $],
    [$ O(b d) $],
    [$ O(b^(d/2)) $],

    [*Optimality*], [YES], [YES], [NO], [NO], [YES], [YES],
  ),
  caption: [
    Search Strategies Evaluation
  ],
)

- Knowing that:

  - $b$ is the *branching factor*.
  - $d$ is the depth of the *shallowest solution*.
  - $m$ is the *maximum depth* of the search tree.
  - $l$ is the *depth limit*.
  - $C^*$ is the *cost of the optimal solution* and $epsilon$ is the *minimum step cost*.

- #underline()[*NOTE*]: Some of the *YES* in the table hold under conditions. Completeness requires a finite $b$, and for UCS also step costs $>= epsilon > 0$. BFS, IDS and Bidirectional Search are optimal only if all the step costs are equal. DFS is complete only in finite state spaces, if it avoids repeated states.

#pagebreak()

== Informed Search Strategies

It's a type of searching strategies where we exploit information on the problem, called *heuristics*, beforehand.

=== Best-first Search

It's the first informed search strategy we see and it relies on a *heuristic function* $h(n)$ which estimates the cost from the current node $n$ to the closest goal.
- *Greedy Choice*: At every step the algorithm decides to expand the node that has the lowest heuristic function value.

- *Difference from Dijkstra*: The heuristic function looks forward into the graph to estimate the cost while Dijkstra looks backward to calculate the "price" already spent.

#figure(
  image("asset/artificial-intelligence-17.png", width: 70%),
  caption: [
    Best-first search example schema
  ],
)

=== A\* Search

It's the gold standard for pathfinding and graph traversal algorithms combining the exact cost tracking of Dijkstra's Algorithm and the heuristics of Best-first Search. It works following its *core formula*: $ f(n) = g(n) + h(n) $ where:

- *Past Cost $g(n)$*: The exact accumulated cost inherited from the Dijkstra's Algorithm.

- *Future Cost Estimation $h(n)$*: It's the estimated cost heuristic inherited from Best-first Search.

- *Total Estimation $f(n)$*: It represents the #underline()[estimated] cheapest cost through node $n$ to the goal.
\
- *How it works*:
  - _Put the starting node into the frontier (a Priority Queue) ordered by the $f(n)$ value._
  - _Pop the node with lowest $f(n)$ off the frontier._
  - _If it's the goal state, return the solution._
  - _If not, generate child nodes and expand like this:_

    - _$g("child") = g("parent") + "step cost"$_
    - _$f("child") = g("child") + h("child")$_
    _And then add them to the frontier._
  - _Repeat._

- *Admissible Heuristics*: The heuristic #underline()[never] overestimates the actual cost to reach the goal. $ h(n) <= h^* (n) $ where $h^*(n)$ is the absolute cheapest cost.
#figure(
  image("asset/artificial-intelligence-18.jpg", width: 70%),
  caption: [
    $A^*$ search example
  ],
)
\
- *Theorem*: $A^*$ is optimal.

  - *Proof*: Let's suppose that some suboptimal goal $G_2$ has been generated and is in the queue, also let $n$ be an unexpanded node on a shortest path to an optimal goal $G$.

#figure(
  image("asset/artificial-intelligence-19.png", width: 40%),
  caption: [
    Optimality of $A^*$ tree search
  ],
)
\
$ f(G_2) & = g(G_2) && "since" h(G_2) = 0 \
       & > g(G)   && "since" G_2 "is suboptimal" \
       & >= f(n)  && "since" h "is admissible" $ Since $f(G_2) > f(n)$, $A^*$ will never select $G_2$ for expansion.
#align(right)[$square.filled$]

- _Does this proof work also for Graph Search?_ \ \ *NO*, because the previous proof relies on the basis that every node path is explored #underline()[independently] which is ok for tree search but for graph search is not because it introduces the *explored set* to avoid duplicate work, which creates a major problem for $A^*$:

  - *The Reopening Problem*: _What if a suboptimal path reaches a state first and expands it pushing that state into the explored set?_ Well, if the actual optimal path to that state is discovered later it will be thrown away and the algorithm will possibly miss the true optimal solution.

    - *Solution*: Use *consistent* heuristics.

    - *Consistent heuristics*: A heuristic function is consistent if $ h(n) <= c(n,a,n') + h(n') $ and if a heuristic is consistent then we have
    $ f(n') & = g(n') + h(n') \
          & = g(n) + c(n,a,n') + h(n') \
          & >= g(n) + h(n) \
          & = f(n) $ which, if we look at it geometrically, is basically saying that the heuristic function in a graph has to always be compliant to the *triangle inequality principle*.

    #figure(
      image("asset/artificial-intelligence-20.png", width: 20%),
      caption: [
        Geometrical visualization of consistent heuristics
      ],
    )

  - *Lemma*: $A^*$ expands nodes in order of increasing $f$ value, it gradually adds "*$f$ contours*" of nodes where the contour $i$ has all nodes with *$f = f_i$* where *$f_i < f_(i+1)$*.

#figure(
  image("asset/artificial-intelligence-21.png", width: 60%),
)

- *Properties*:

#figure(
  table(
    columns: (1.1fr, 1.1fr, 1.1fr, 0.7fr),
    inset: 5pt,
    align: horizon,
    fill: (col, row) => if row == 0 { rgb("f0f0f0") } else { none },
    table.header([*Completeness*], [*Time*], [*Space*], [*Optimality*]),
    [YES, unless there are infinitely many nodes with $f <= f(G)$],
    [Exponential in [relative error in $h times$ length of solution]],
    [Keeps all nodes in memory],
    [YES],
  ),
  caption: [
    $A^*$ properties table
  ],
)
\
- #underline()[*NOTE*]: _$A^*$ is not only optimal but also no other algorithm is guaranteed to expand fewer nodes than $A^*$, in fact any algorithm that doesn't expand all nodes with $f(n)<C^*$ ($C^*$ being the total cost of the optimal solution path) runs the risk of missing the optimal solution._

As we can understand though $A^*$ has a major memory issue being exponential in space and it could happen that the memory is filled up before finding a solution.

=== Iterative Deepening A\* (IDA\*)

To solve the memory issue we have a twist to the classic $A^*$ algorithm. This  alternative behaves just like $A^*$ but it adds a *cutoff* value initialized at 0 and updated during the execution of the algorithm.
- *How it works*:
  - _We initialize the cutoff value at 0 for $f$_.
  - _During an iteration a node $n$ is not inserted in the queue if its $f$ value  is larger than the cutoff value._
  - _When the queue is emptied and no goal was found we start a new iteration and we update the cutoff value._
$ "cutoff"_(i+1) = min{f(n) | f(n) > "cutoff"_i} $

=== Recursive Best-first Search (RBFS)

It's an algorithm designed to mimic the behaviour of standard best-first search while using linear space like depth first search. The way it does that is by keeping track of the *best alternative path* available from any ancestor and, if the current path starts looking worse than the alternative it aborts said path and tries the alternative.

- *How it works*:
  - _Every recursive call keeps a ``` f-limit``` argument that represents the maximum ``` f-value``` it's allowed to explore before aborting._
  - *Expanding and Updating*:
    - _Generates the children of the current node and calculates their ``` f-value``` and sorts them by it._
    - _If the best child has a ``` f-value``` greater than the current ``` f-limit``` then we abort and go back to the parent which now knows that that is a "bad" path._
    - _If a child is explored then its ``` f-value``` is updated to reflect the best ``` f-value``` of its descendants._


```py
def recursive_best_first_search(problem):
  result, _ = rbfs(problem, make_node(problem.initialState()), inf)
  return result

def rbfs(problem, node, f_limit):
  if problem.goalTest(node.State()):
    return (Solution(node), node.f)
  successors = []
  for action in problem.Actions(node.State()):
    successors.append(Node(problem, node, action))
  if len(successors) == 0:
    return ("Failure", inf)
  for s in successors:
    s.f = max(s.g + s.h, node.f)
  while True:
    best = min_fvalue(successors)
    if best.f > f_limit:
      return ("Failure", best.f)
    alternative = second_min_fvalue(successors).f  # inf if only one
    result, best.f = rbfs(problem, best, min(f_limit, alternative))
    if result != "Failure":
      return result
```

#figure(
  image("asset/artificial-intelligence-22.png", width: 90%),
  caption: [
    RBFS example
  ],
)

- #underline()[*NOTE*]: RBFS is like A\*, it's optimal if the heuristic function $h(n)$ is admissible.

#figure(
  table(
    columns: (1.1fr, 1.1fr, 1.1fr, 0.7fr),
    inset: 5pt,
    align: horizon,
    fill: (col, row) => if row == 0 { rgb("f0f0f0") } else { none },
    table.header([*Completeness*], [*Time*], [*Space*], [*Optimality*]),
    [YES \ *(if step costs $> epsilon > 0$)*],
    [Exponential \ $O(b^d)$ in worst case],
    [Linear \ $O(b dot d)$],
    [YES \ *(if heuristic is admissible)*],
  ),
  caption: [
    RBFS (Recursive Best-First Search) properties table
  ],
)

=== Simplified MA\*

It behaves just like A\* but to proceed it needs to remove from the queue an old node to make space for the new node.
- It removes the node with the worst ``` f-value```.
- The ``` f-value``` of the removed node is backed up to its parent node.
- The parent node will eventually be expanded when all the other paths are worse.

#figure(
  image("asset/artificial-intelligence-23.png", width: 80%),
  caption: [
    Simplified MA\* example 1
  ],
)

#figure(
  image("asset/artificial-intelligence-24.png", width: 80%),
  caption: [
    Simplified MA\* example 2
  ],
)
- *Special Case*: _What happens if all the nodes in the queue have the same ``` f-value```?_ Well, SMA\* should not select the same node for deletion *and* expansion.
  - *Policy*:
    - _Delete the oldest worst node and expand the newest best node and if these coincide then the current search tree must be a single path from root to the node that fills all of memory, so unless the node is a goal then we can discard it because even if it is on an optimal solution path we get that that solution isn't reachable with the available information._

- *Properties*:
  - *Complete*: Only if the solution can be kept in memory.
  - *Optimal*: If any optimal solution is reachable, otherwise it returns the best reachable solution.

=== Heuristics Construction

An admissible heuristic never overestimates the true cost of the goal. A way to construct admissible heuristics is by #underline()[relaxing the rules] of the original problem.

- *Core Principle*:
  - *Relaxation*: Removing constraints from a problem makes it easier to solve.
  - *Rule*: The optimal solution cost of a relaxed problem is never greater than the optimal cost of the real.

$ "Cost"_"Relaxed" <= "Cost"_"Real" $

- *Example: Travelling Salesman Problem*: We need to find the shortest tour visiting all cities exactly once.

#figure(
  image("asset/artificial-intelligence-25.png", width: 70%),
  caption: [
    Traveling Salesman Problem example
  ],
)

We compute the *minimum spanning tree* of the graph in $O(n^2)$ to find a lower bound on the shortest tour.

- *Dominance*: If $h_1$ and $h_2$ are admissible and $h_2 (n) >= h_1 (n)$ for every $n$, then $h_2$ *dominates* $h_1$. It's closer to the real cost, so $A^*$ expands fewer nodes (except possibly for ties).

  - #underline()[*EXAMPLE (8-puzzle)*]: $h_1$ is the number of misplaced tiles, from the relaxed problem in which a tile can move anywhere. $h_2$ is the sum of the Manhattan distances, from the relaxed problem in which a tile can move to any adjacent square, even if occupied. Every misplaced tile is at distance at least 1, so $h_2$ dominates $h_1$.

- *Combining Heuristics*: If we have several admissible heuristics and none of them dominates the others, we take the maximum: $ h(n) = max{h_1 (n), ..., h_m (n)} $ It's still admissible, and it dominates all of them.

#pagebreak()

== Local Search and Iterative Improvement

Unlike path based algorithms, local search is used when the path taken to reach the solution doesn't matter but only the final goal configuration.

- *State Space*: Set of complete configurations.
- *Objective*: Find an optimal configuration.
- *Operation*: It starts with a single current state and iteratively moves to neighbouring states to improve its quality.

- *Advantages*:
  - *Space*: constant, $O(1)$.
  - *Online & Offline Execution*: It is suitable for continuous real-time execution in dynamic environments.

=== Hill-Climbing

The *Hill-Climbing* algorithm is a foundational local search algorithm whose idea is not to care about the path to the solution but rather the final state itself.

- *How it works*:
  - _Start at a #underline()[random] state._
  - _Evaluate all the other states reachable with a single action (called neighbouring states)._
  - _If a neighbour improves the objective function more than the current state, move to it._
  - _If not a single neighbour improves the objective function then we stop and return the current state as the solution._

```py
def hill_climbing(problem):
  current = make_node(problem.InitialState())
  while True:
    neighbour = max_neighbour(current.Neighbours())
    if neighbour.value <= current.value:
      return current.State()
    current = neighbour
```

- *Traps*: This algorithm is prone to traps being purely of the greedy type.
  - *Local Maxima*: If the algorithm reaches a peak that is higher than all its immediate neighbours but lower than the global maximum it gets stuck missing the true best solution.
  - *Ridges*: They are a sequence of local maxima that slope up and curve. If the layout of the objective function forms a narrow ridge we have that then every immediate neighbour might lead downward or sideways trapping the algorithm even though the path tends to go upward.
  - *Plateau*: It's a flat area where the evaluation value is uniform so the algorithm gets stuck because there are no steps that improve the objective function, it is basically a "flat local maximum".

#figure(
  image("asset/artificial-intelligence-26.jpg", width: 70%),
  caption: [
    Hill-Climbing graph
  ]
)

- *Alternatives to fix the Traps*:

  - *Plateaux Fix*: We can fix that by allowing *side moves* that don't improve the objective function but can lead to having neighbouring states that do, to avoid loops we can put a limit to the maximum quantity of side moves allowed but knowing that with a long enough plateaux the trap might still exist.

  - *Local Maxima Fixes*:

    - *Stochastic Hill-Climbing*: It chooses at random among uphill moves that improve the objective function value, we can also weigh the probability of selection depending on the steepness of the uphill move.

    - *Random-Restart Hill Climbing*: It conducts multiple hill-climbing searches from randomly generated states. If we call $p$ the probability to find an optimal solution for a single search then we have that the expected number of searches needed to find an optimal solution is $frac(1, p)$.
      - *How do we know?*: Let's consider random binary variables $x_i$ such that $ x_i = cases(0 "if i-th search does not find an optimal solution", 1 "if i-th search does find an optimal solution") $
      We also know that $ forall i " " P(x_i = 1) = p and P(x_i = 0) = 1-p $ Moreover we know that $x_i$ are *mutually independent*.\
      Then we have the *Bernoulli Process* for which the expected number of searches before finding the optimal solution follows a *Geometric Distribution*.\
      In fact, the probability that the k-th search is the first to find an optimal solution is: $ P((sum^(k-1)_(j=1) x_j = 0) and (x_k = 1)) = (1 - p)^(k-1)p $ Then we can obtain the value of the quantity we are interested in: $ sum^infinity_(k=1) k(1-p)^(k-1)p & = p sum^infinity_(k=1) k(1-p)^(k-1) \
                                       & =-p sum^infinity_(k=1) frac(d(1-p)^k, d p) \
                                       & = -p frac(d, d p)(sum^infinity_(k=0) (1-p)^k - 1) = -p frac(d, d p)(1/p - 1) \
                                       & = p 1/p^2 = 1/p $

- *Empirical Performance Example* (State Space $approx 17$ million states):

  #figure(
    table(
      columns: (1.6fr, 0.9fr, 1.1fr, 1.1fr, 1.2fr, 1.2fr),
      inset: 6pt,
      align: horizon,
      fill: (col, row) => if row == 0 or col == 0 { rgb("f0f0f0") } else { none },
      table.header(
        [*Algorithm Variant*],
        [*Optimal Rate ($p$)*],
        [*Success Steps*],
        [*Suboptimal Steps*],
        [*Searches Needed*],
        [*Total Expected Steps*],
      ),
      [*Standard \ Hill-Climbing*], [14%], [4 steps], [3 steps], [--], [--],
      [*Hill-Climbing with \ Sideways Moves * \ ($approx 100$ moves)], [94%], [21 steps], [64 steps], [--], [--],
      [*Random-Restart \ Hill-Climbing*], [14%], [4 steps], [3 steps], [$approx 7$ \ ($6.14$ failures)], [22.43],
      [*Random-Restart \ Hill-Climbing with \ Sideways Moves*],
      [94%],
      [21 steps],
      [64 steps],
      [$approx 1.06$ \ ($0.06$ failures)],
      [25.08],
    ),
    caption: [Hill-climbing and Random-Restart performance statistics],
  )

=== Simulated Annealing

It's an important local search algorithm that was created to avoid the traps of hill-climbing, the core difference is that Hill-Climbing accepts only moves that improve the objective function while Simulated Annealing introduces some randomness through the concept of *temperature*.

- *How it works*:
  - _Start from a random state and high temperature._
  - _Chooses a random neighbour._
  - _We evaluate the improvement $Delta E$ with the random neighbour, if it's better the action is accepted always, if it's worse then it *could* still be accepted with a certain probability._ Here $E$ is an *energy* to minimize, so $Delta E = E("current") - E("next")$ is positive when the neighbour is better.
    - *Probability*: $ P = e^(frac(Delta E, T)) $

```py
def simulated_annealing(problem, schedule):
  current = problem.InitialState()
  for t in range(1,inf):
    T = schedule(t)
    if T == 0:
      return current
    next = current.random_successor()
    diff_E = current.value - next.value
    if diff_E > 0:
      current = next
    elif random.random() < math.exp(diff_E / T):
      current = next
```

- *Properties*:
  - At fixed temperature $T$, state occupation probability reaches the Boltzmann distribution $ p(x) = alpha e^(-E(x) / (k T)) $
  - $T$ decreased slowly enough means that we will always reach best state $x^*$ because $ frac(e^(frac(-E(x^*), k T)), e^(frac(-E(x), k T))) = e^(frac(E(x) - E(x^*), k T)) >> 1 "for small T." $

=== Local Beam Search

The idea is to keep track of a population of $k$ states #underline()[simultaneously] rather than tracking a single state.

- *How it works*:
  - _Generates k states uniformly at random within the state space._
  - _At each iteration t < T (max iterations number) we generate the complete set of valid successors for all k current states and compute:_
    - _Evaluate the objective function for every generated successor._
    - _If any successor satisfies the goal condition return the state and terminate._
    - _If not, select the top k states with the highest objective function values from the combined pool of all generated successors. Discard the remaining._
  - _Repeat until a termination condition is met._

- *Problem*: Often, all $k$ states end up on the same local hill.

  - *Stochastic Local Beam Search*: Instead of choosing the $k$ best successors, we choose $k$ random successors with the random being biased towards "good successors".
=== Genetic Algorithm

It's a category of algorithms inspired by natural selection and evolutionary biology. In practice, it's a variant of stochastic local beam search in which successor states are generated by combining two "parent states" rather than modifying a single state through local perturbations.

- *How it works*:
- _Evaluate fitness for every individual._
  - _If an acceptable solution is reached return the best individual._
- _Select randomly with bias toward higher fitness pairs of parents from the population to reproduce._
- _For each selected parent couple we choose a set of crossover points (1 or more) along its representing data structure (called genome) and then we combine them to produce two children._

  - *NOTE*: The more crossover points are chosen, the more mixed up the genomes of the children will be.
- _With low and independent probability $p_m$ (called mutation rate) some parts of a child genome might be changed._
- _Repeat._

```py
def genetic_algorithm(population, fitness_fn, mutation_rate=0.05, max_iterations=1000):
    for _ in range(max_iterations):
        best_individual = max(population, key=fitness_fn)
        if fitness_fn(best_individual) >= 100:
            return best_individual
        fitness_values = [fitness_fn(ind) for ind in population]
        total_fitness = sum(fitness_values)
        if total_fitness == 0:
            weights = [1 / len(population)] * len(population)
        else:
            weights = [f / total_fitness for f in fitness_values]
        population2 = []
        for _ in range(len(population)):
            parent1, parent2 = random.choices(population, weights=weights, k=2)
            child = reproduce(parent1, parent2)
            if random.random() < mutation_rate:
                child = mutate(child)
            population2.append(child)
        population = population2
    return max(population, key=fitness_fn)

def reproduce(parent1, parent2):
    n = len(parent1)
    c = random.randint(1, n - 1)
    return parent1[:c] + parent2[c:]
```
#figure(
  image("asset/artificial-intelligence-26.png", width: 85%),
  caption: [
    Genetic Algorithm example
  ],
)

=== Gradient Descent

It's the continuous domain counterpart to hill-climbing, meaning that while hill-climbing evaluates a set of neighbouring states, gradient descent uses gradients to navigate continuous state spaces.

- *Calculus Reminder*:
  - *Gradient*: A gradient $nabla f$ is a vector of the first-order partial derivatives of a multivariable function $f(x_1,...,x_n)$. $ nabla f = (frac(partial f, partial x_1), frac(partial f, partial x_2), ..., frac(partial f, partial x_n)) $ This vector is useful in this context because it points to the direction of the *steepest ascent*.

- *How it works*:
  - _List all the independent variables upon which $f$ depends._
  - _Compute partial derivatives._
  - _Construct gradient vector $nabla f$._
    - _If instead of the steepest ascent you need the steepest descent you compute $- nabla f$ _
  - _Compute the step:_ $ "Step Vector" = alpha nabla f(x^(\(t\))) $
  - _Update for each iteration $t < T$:_ $ x^(\(t+1\)) = x^(\(t\)) plus.minus alpha nabla f(x^(\(t\))) $
  - _Check Convergence:_ $ norm(nabla f(x^(\(t\)))) < epsilon $ Where $epsilon$ is a tolerance we use to determine when the gradient vector is very close to 0, meaning we reached a local minimum, maximum or a saddle point.
```py
def objective_function(x):
    return x[0] ** 2 + 10 * (x[1] ** 2)


def compute_gradient(x):
    return np.array([2 * x[0], 20 * x[1]], dtype=float)


def gradient_descent(initial_state, learning_rate=0.05, max_iterations=100, tolerance=1e-6):
    x = np.array(initial_state, dtype=float)

    for t in range(max_iterations):
        grad = compute_gradient(x)
        grad_norm = np.linalg.norm(grad)

        if grad_norm < tolerance:
          break

        x = x - learning_rate * grad

    return x, objective_function(x)
```

#figure(
  image("asset/artificial-intelligence-27.png", width: 70%),
  caption: [
    Gradient descent example graph
  ],
)

== Online Search

This category of algorithms is used when the environment is *not completely observable* or changes by the course of time, which means that the agent needs to interact with the environment to extract essential information otherwise:

- It's not possible to compute a complete solution before acting.
- The agent is forced to alternate between computation and action.

In fact, online search is particularly good for #underline()[exploration problems].

- #underline()[*Theoretical Example*]:

  As we can see in @online-search-ex we need to go from position $S = (1,1)$ to $G = (3,3)$. But how?

  #figure(
    image("asset/artificial-intelligence-28.png", width: 35%),
    caption: [
      Online Search theoretical example
    ],
  ) <online-search-ex>

  Well, we assume that we have a deterministic and fully observable environment but the agent knows only:

  - $"Actions"(s)$: Returns a list of allowed actions in the state $s$.
  - $c(s, a, s')$: Which is the step cost function, that can be used only after reaching $s'$.
  - $"GoalTest"(s)$: Which verifies whether the state $s$ is goal.

- #underline()[*NOTE*]: If some actions are irreversible then online search might reach a dead-end state, no algorithm can avoid it in every state space. For this reason we usually assume that the state space is *safely explorable*, meaning that the goal can be reached from every reachable state.

The performance of Online Search algorithms is measured through *Competitive Ratio*:$ "Competitive Ratio" = frac("total path cost with online search", "total path cost knowing the state space in advance") $

=== Depth-first Online Search

Considering that Depth-first search is local then it applies naturally to online search.

- *How it works*:

  - _Check for the goal._
  - _If not, discover new states and for each of them if it's a state never seen before we look up all possible actions and add them to the untried list._
  - _If we are in a state because we moved from another we save that connection to the result map and add the previous state to the unbacktracked list._
  - _If we still have untried actions we pick one and go for it otherwise we backtrack choosing an unbacktracked state._
  - _Repeat._

```py
class OnlineDFSAgent:
    def __init__(self):
        self.s = None                  # Previous state
        self.a = None                  # Previous action
        self.result = {}               # Maps (s, a) -> s'
        self.untried = {}              # Maps s -> list of untried actions
        self.unbacktracked = {}        # Maps s -> stack of states never backtracked to

    def __call__(self, problem, s_):
        if problem.isGoal(s_):
            return "Stop"
        if s_ not in self.untried:
            self.untried[s_] = list(problem.actions(s_))
            self.unbacktracked[s_] = []
        if self.s is not None:
            self.result[(self.s, self.a)] = s_
            self.unbacktracked[s_].insert(0, self.s)
        if not self.untried[s_]:
            if not self.unbacktracked[s_]:
                return "Stop"
            else:
                target_state = self.unbacktracked[s_].pop(0)
                b = None
                for action in problem.actions(s_):
                    if self.result.get((s_, action)) == target_state:
                        b = action
                        break
                self.a = b
        else:
            self.a = self.untried[s_].pop()
        self.s = s_
        return self.a
```

=== Random Walk

It is used when standard hill-climbing is trapped locally and random restarts cannot be used.

- *How it works*
  - _Check for the goal._
  - _If not a goal, select a neighbouring state with preference towards those never tried before._
  - _Repeat._

- *Properties*:
  - Preference can be given to actions that have not yet been tried.
  - Guarantees eventual goal discovery in finite state spaces.
  - Can be extremely slow due to unfavorable backward/forward transition probabilities.
    - The probability to go towards the goal is half than the probability to go back.

#figure(
  image("asset/artificial-intelligence-29.png", width: 80%),
  caption: [
    Random Walk schema
  ],
)

=== LRTA\* Search

It's an online heuristic search algorithm that enables agents to navigate unknown environments and escape local maxima by updating heuristic estimates using local experience.

- *How it works*:
  - _Start at current state $s$ with initial heuristic estimates $h(s)$_
  - _Select action $a$ minimizing the immediate cost plus the heuristic of the successor: $ c(s, a, s') + h(s') $_
  - _Update the heuristic of the current state before moving: $ h(s) = min_a (c(s, a, s') + h(s')) $_
  - _Execute the action, transition to $s'$, and repeat until the goal is reached._

- *Properties*:
  - Complete in finite state spaces that contain a path to the goal, and updates heuristic values to be more accurate with each trial.

```py
class LRTASearchAgent:

    def __init__(self, heuristic_func):
        self.s = None             # Previous state (initially None)
        self.a = None             # Previous action (initially None)
        self.result = {}          # Table mapping (s, a) -> s'
        self.H = {}               # Table of the estimated costs H[s]
        self.h = heuristic_func   # Initial heuristic

    def _lrta_cost(self, problem, s, b, s_prime):
        if s_prime is None:
            return self.h(s)
        return problem.action_cost(s, b, s_prime) + self.H.get(
            s_prime, self.h(s_prime)
        )

    def __call__(self, problem, s_prime):
        if problem.is_goal(s_prime):
            return "Stop"

        if s_prime not in self.H:
            self.H[s_prime] = self.h(s_prime)

        if self.s is not None:
            self.result[(self.s, self.a)] = s_prime

            min_cost = float("inf")
            for b in problem.actions(self.s):
                next_state = self.result.get((self.s, b))
                cost = self._lrta_cost(problem, self.s, b, next_state)
                if cost < min_cost:
                    min_cost = cost
            self.H[self.s] = min_cost

        best_action = None
        min_cost = float("inf")
        for b in problem.actions(s_prime):
            next_state = self.result.get((s_prime, b))
            cost = self._lrta_cost(problem, s_prime, b, next_state)
            if cost < min_cost:
                min_cost = cost
                best_action = b

        self.s = s_prime
        self.a = best_action
        return self.a
```
#pagebreak()

== Adversarial Search

This type of search algorithms that involves competitive scenarios like, notably zero sum games like chess, checkers and more, the agent will always assume that its opponent will play optimally to maximize its advantage

#figure(
  image("asset/artificial-intelligence-30.png", width: 85%),
  caption: [
    Game Tree example
  ]
)

=== Minimax

It's the first of this kind we see and it works on the idea of a game tree where:
- *MAX Player*: A player that chooses moves that lead to the highest utility score.
- *MIN Player*: A player that chooses moves that lead to the lowest possible score for the MAX Player.
- *How it works*:

  - _The algorithm explores the game tree from the current state down to the  terminal states or to a fixed depth limit._
  - _A function then evaluates the board state from the perspective of a MAX Player._
    - _${+1, -1, 0}$ for respectively WIN, LOSS, DRAW._
  - _The algorithm then evaluates from the bottom up:_
    - _At MIN levels the node takes the minimum value of its children._
    - _At MAX levels the node takes the maximum value of its children._
  - _Then it makes an optimal decision selecting the action that leads to the child node with the highest propagated value._


```py
def minimax_decision(game, state):
    best_action = None
    best_value = float("-inf")
    for action in game.actions(state):
        value = min_value(game, game.result(state, action))
        if value > best_value:
            best_value = value
            best_action = action
    return best_action

def max_value(game, state):
    if game.is_terminal(state):
        return game.utility(state)
    v = float("-inf")
    for action in game.actions(state):
        v = max(v, min_value(game, game.result(state, action)))
    return v

def min_value(game, state):
    if game.is_terminal(state):
        return game.utility(state)
    v = float("inf")
    for action in game.actions(state):
        v = min(v, max_value(game, game.result(state, action)))
    return v
```

#figure(
  image("asset/artificial-intelligence-31.png", width: 100%),
  caption: [
    Minimax game tree example with three players
  ]
)
- *Properties*:

#figure(
  table(
    columns: (1fr, 1.2fr, 1fr, 1fr),
    inset: 5pt,
    align: horizon,
    fill: (col, row) => if row == 0 { rgb("f0f0f0") } else { none },
    table.header([*Completeness*], [*Optimality*], [*Time*], [*Space*]),
    [YES \ (if the game tree is finite)],
    [YES \ (against an optimal opponent)],
    [$ O(b^m) $],
    [$ O(b m) $],
  ),
  caption: [
    Minimax properties table
  ],
)

- *$alpha$ - $beta$ Pruning*: It's an optimization we can apply to Minimax so that we don't have to search through every single branch of the game tree because it discards branches that can't possibly influence the final decision.\ It does it by tracking two thresholds ($alpha$ and $beta$) while traversing the game tree recursively:

  - *$alpha$*: It's the minimum score that the maximizing player is currently assured of, starting from $- infinity$ and can only increase. 

  - *$beta$*: It's the maximum score that the minimizing player is currently assured of, starting from $infinity$ and can only decrease.

    - *Pruning Condition*: If $alpha >= beta$ then the algorithm stops evaluating the remaining children of that node, meaning that the opponent already found a move that will force into an outcome worse or equal to an alternative we already control which means it will never allow us to reach this subtree anyway.
  - *How it works*:

    + _Depth-first Search._

    + _Update $alpha$ and $beta$._

    + _Pruning Check._

    + _Minimax._

  - *Best Case Scenario*: We assume "perfect order"

  #figure(
    image("asset/artificial-intelligence-32.png", width: 80%),
    caption: [
      Game tree with perfect order example
    ]
  ) 
  - We call:

    - $E(k)$ the minimum number of states to be considered $k"-ply"$ (single turns made by a player) from a given state to know the exact value of the state. $ E(k) = E(k-1)+(b-1)B(k-1) $

    - $B(k)$ the minimum number of states to be considered $k"-ply"$ from a given state to know a bound on the state's value. $ B(k)=E(k-1) $

      - *Base Case*: $E(0) = B(0) = 1$.\
      If we expand the recursive equations and we bound it we get: $ E(k) <= (sqrt(2b))^k $ This is only a loose bound. The exact minimum number of leaves is $b^(ceil(m\/2)) + b^(floor(m\/2)) - 1$, so with $k = m$ we have a time complexity of $O(b^(frac(m, 2)))$.

  - *Problem*: In real applications we don't have enough time or memory capacity to get to the bottom of the search tree.

      - _Use a cutoff test instead of terminal test._

      - _Use evaluation function that estimates the desirability of position._
        
        - _For chess, is typical:_ $ "Eval"(s) = w_1f_1(s) + w_2f_2(s) + ... + w_n f_n (s) $
          
          - _Where $w_k$ is the weight of the $k"-th"$ piece and $f_k (s) = ("# white pieces" - "# black pieces")$._
        
        - *Quiescence Search*: We use evaluation functions when we are on *Quiescent States*, it's unlikely to get huge swings in value, and we can expand *Nonquiescent States* until we reach quiescent states.

  - *Horizon Effect*: It's a common problem in AI agents where an agent makes a fundamentally bad decision because an inevitable and catastrophic event is hidden just beyond its fixed search depth limit. The way we can fix this is with *singular extension* which means that for some branches we explore past the depth limit.

_What happens in non-deterministic games?_ The algorithm structure stays the same but we introduce a chance layer in the game tree.

#figure(
  image("asset/artificial-intelligence-33.png", width: 75%),
  caption: [
    Backgammon game tree example
  ]
)

=== Expectiminimax

It's the same as minimax but it also handles the chance nodes like such:

$
"Expectiminimax"(s) = cases(
  "Utility"(s) & "if TerminalTest"(s),
  max_(a) "Expectiminimax"("Result"(s, a)) & "if Player"(s) = "max",
  min_(a) "Expectiminimax"("Result"(s, a)) & "if Player"(s) = "min",
  sum_(r) P(r) "Expectiminimax"("Result"(s, r)) & "if Player"(s) = "chance"
)
$

#underline()[_What do we do with partially observable games?_] 

They are games with hidden information (like card games), typically we would calculate $P(s)$ being the probability for each possible deal, like having a huge dice. Otherwise we can compute the minimax value of each action in each deal and then choose the one with the highest expected value out of all the other deals.

$ arg max_a sum_s P(s) "Minimax"("Result"(s,a)) $

- *Notes*: 

  - If an action is optimal for all deals then it's optimal overall.

  - When we have partial observability the value of an action depends on the *belief state* the agent is in, this leads to "rational behaviours" like:

    - Acting to obtain information.

    - Signalling to one's partner.

    - Acting randomly to minimize information disclosure.

- *Evaluation Function with Chance Nodes*: With limited resources we stop the search earlier and we replace the utility with $"Eval"$. _When does the decision stay the same?_

  - *Without Chance (Minimax)*: Only the #underline()[order] of the values matters. Any strictly increasing transformation of the utility gives the same decision, because $max$ and $min$ only compare values.

  - *With Chance (Expectiminimax)*: Also the #underline()[magnitude] matters, because the values are averaged. $"Eval"$ must be a *positive linear transformation* of the expected utility of the state: $ "Eval"(s) = a dot "Utility"(s) + b quad quad a > 0 $

    - _Why does it work?_ The expected value is linear, so all the alternatives change in the same way: $ sum_r P(r) (a dot u_r + b) = a sum_r P(r) u_r + b $

  - #underline()[*EXAMPLE*]: The action $A$ gives 0 or 10 with probability $1\/2$, the action $B$ always gives 6. The expected values are 5 and 6, so we choose $B$. If we square the values the order is the same, but the expected values become 50 and 36, and we would choose $A$.

#pagebreak()

== Logical Agents

A logical agent is an AI agent that makes decisions by maintaining a *Knowledge Base (KB)* of facts about the environment in which they operate and they use _rules of formal logic_ to understand what to do next.

#figure(
  image("asset/artificial-intelligence-5.png", width: 70%),
  caption: [
    Logical Agent schema
  ]
)

- *Inference Engine (IE)*: It's the "brain" that operates on the KB to deduce new facts using mathematical logic rules so that if the facts in KB are true then the conclusions it reaches are guaranteed to be true.
  
  - *Inference*: It's the process of deriving new information from information you already have. When we interact with our agent using an *ASK* function the whole process it does is: $ "KB" tack alpha $ Where $alpha$ is the best next action or a new information found in the KB and it's found through an *inference procedure* $i$ that can present the following properties:

    - *Soundness*: $i$ is sound whenever $"KB" tack _i alpha ==> "KB" models alpha$. 
  
    - *Completeness*: $i$ is complete whenever $"KB" models alpha ==> "KB" tack_i alpha$

    #figure(
  image("asset/artificial-intelligence-36.png", width: 70%),
  caption: [
    Inference explanation schema
  ]
)
    - *How can we do inference?*: A "simple" idea is *depth first enumeration* of all models, which is both sound and complete meaning that $"KB" models alpha <==> "KB" tack_i alpha$. The way we can do it is:

    ```py
def tt_entails(kb, alpha, symbols):
  return tt_check_all(kb, alpha, symbols, {})


def tt_check_all(kb, alpha, symbols, model):
  if not symbols:
    if kb(model):
      return alpha(model)
    else:
      return True
  else:
    p = symbols[0]
    rest = symbols[1:]

    model_true = model.copy()
    model_true[p] = True

    model_false = model.copy()
    model_false[p] = False

    return tt_check_all(kb, alpha, rest, model_true) and tt_check_all(
        kb, alpha, rest, model_false
    )    
    ```

    Which basically checks if $"KB" models alpha$ by brute-forcing every single possible "world" to see if $alpha$ always holds true whenever the KB is true. It's fine but has a major flaw, its time complexity is $O(2^n)$ but it's hard to do better because the whole inference problem is co-NP-complete, meaning that there is no polynomial solution that can solve it unless P = NP which is, at the time of writing this document, not solved.

- *Knowledge Base (KB)*: It's a set of sentences in a formal language that represent facts, rules and constraints about the environment.

#figure(
  image("asset/artificial-intelligence-34.png", width: 70%),
  caption: [
    KB and IE schema
  ]
)

This agent can be viewed at the *knowledge level* (by what they know, not by how they are implemented), or at the *implementation level* (the other way around, with data structures of the KB and the algorithms that manipulate it).

The way we can interact with the logical agent structure is through its interface, which presents the following actions:

- *TELL*: Update the KB based on current sensory status and actions performed. 

- *ASK*: Queries the KB to deduce the best next action.

- *ACT*: Executes the action. 

```py
def kb_agent(percept):
  global kb, t       # A knowledge base and a counter, initially set at 0

  tell(kb, make_percept_sentence(percept, t))
  action = ask(kb, make_action_query(t))
  tell(kb, make_action_sentence(action, t))
  t = t + 1

  return action
```

- *Propositional Logic*:

$
"Sentence" --> & "AtomicSentence" | "ComplexSentence" \
"AtomicSentence" --> & "True" | "False" | P | Q | R | ... \
"ComplexSentence" --> & ("Sentence") \
|& not "Sentence" \
|& "Sentence" and "Sentence"\
|& "Sentence" or "Sentence"\
|& "Sentence" => "Sentence"\
|& "Sentence" <=> "Sentence"
$

- *Operator Precedence*: $not, and, or,=>, <=>$.

#figure(
    table(
      columns: (1fr, 1fr,1fr, 1fr,1fr, 1fr,1fr),
      inset: 10pt,
      align: horizon,
      fill: (col, row) => if row == 0 { rgb("f0f0f0") } else { none },
      table.header([*$P$*], [*$Q$*], [*$not P$*], [*$P and Q$*], [*$P or Q$*], [*$P => Q$*], [*$P <=> Q$*]),
      "F","F","T","F","F","T","T",
      "F","T","T","F","T","T","F",
      "T","F","F","F","T","F","F",
      "T","T","F","T","T","T","T",
    ),
    caption: [
      Truth table
    ],
  )

- *Models*: It's a way logicians usually think in terms of, meaning that they are structured worlds with respect to which truth can be evaluated. In fact we say: $ m "is a model of a sentence" alpha "if" alpha "is true in" m $ And $M(alpha)$ is the set of all models of $alpha$. \ Also we have that: $ "KB" models alpha <==> M("KB")subset.eq M(alpha) $

#figure(
  image("asset/artificial-intelligence-35.png", width: 90%),
  caption: [
    Models example
  ]
)

Another way to do inference is:

- *Application of Inference Rules*: We transform sentences physically to find the solution. What we do is starting with our KB and then apply rules gradually until we build a bridge towards the conclusion $"KB" tack alpha$.

  - #underline()[*BTW*]: Normal forms are required in order to make it easy for a computer to apply rules uniformly, in fact we need to convert all sentences of the KB into a standard format, we usually use *Conjunctive Normal Form (CNF)*.

  $ (P or Q) and R and (not R or P) and ... $  

=== The Wumpus World

It's a classic environment used to test logical agents: a cave made of a $4 times 4$ grid of rooms, where the agent has to find the gold without falling into a pit or being eaten by the wumpus.

- *PEAS Description*:
  - *Performance Measure*: $+1000$ for the gold, $-1000$ for dying, $-1$ for each movement, and $-10$ for shooting the arrow.

  - *Environment*: The agent starts in $[1,1]$. The positions of the gold and of the wumpus are chosen at random among the other squares, and each square other than the start contains a pit with probability $0.2$.

  - *Actuators*: _Forward_, _TurnLeft_ or _TurnRight_ by 90°, _Grab_ to pick up the gold in the same square, and _Shoot_ to kill the wumpus (there is only one arrow). The agent dies if it enters a square with a pit or with a live wumpus.

  - *Sensors*:
    - _Stench_: In the square of the wumpus and in the adjacent ones (not diagonally).

    - _Breeze_: In the squares adjacent to a pit.

    - _Glitter_: In the square of the gold.

#figure(
  image("asset/artificial-intelligence-37.png", width: 55%),
  caption: [
    Wumpus world example
  ],
)

- _Why is it interesting?_ The environment is *partially observable*: the agent only perceives its current square, so it has to #underline()[deduce] where the dangers are by combining perceptions obtained in different moments.

- #underline()[*EXAMPLE*]:
  + _In $[1,1]$ there is no stench and no breeze_, so $[1,2]$ and $[2,1]$ are safe.

  + _In $[2,1]$ there is a breeze_, so there is a pit in $[2,2]$ or in $[3,1]$ (or both). The agent goes back and tries $[1,2]$.

  + _In $[1,2]$ there is a stench but no breeze_:
    - The absence of breeze means that there is no pit in $[2,2]$, so *the pit is in $[3,1]$*.

    - The wumpus is in $[1,3]$ or $[2,2]$. If it was in $[2,2]$ the agent would have perceived a stench in $[2,1]$, so *the wumpus is in $[1,3]$*.

    - $[2,2]$ is therefore safe.

  + _The agent moves to $[2,2]$ and then to $[2,3]$_, where it perceives the glitter and grabs the gold.

#figure(
  image("asset/artificial-intelligence-38.png", width: 80%),
  caption: [
    Initial situation (left), and after moving to $[2,1]$ and perceiving a breeze (right)
  ],
)

#figure(
  image("asset/artificial-intelligence-39.png", width: 80%),
  caption: [
    After perceiving a stench in $[1,2]$ (left), and after reaching the gold in $[2,3]$ (right)
  ],
)

- *Entailment with Models*: Let's consider only the pits in $[1,2]$, $[2,2]$ and $[3,1]$. There are $2^3 = 8$ possible models, and the KB (nothing in $[1,1]$, breeze in $[2,1]$) is true in 3 of them.
  - $alpha_1$ = "no pit in $[1,2]$" is true in all the 3 models of the KB, so $"KB" models alpha_1$.

  - $alpha_2$ = "no pit in $[2,2]$" is false in some models of the KB, so $"KB" tack.r.double.not alpha_2$. The agent can't conclude that there is no pit, #underline()[nor that there is one].

#figure(
  image("asset/artificial-intelligence-40.png", width: 100%),
  caption: [
    Models of the KB (solid line) compared with the models of $alpha_1$ and $alpha_2$ (dotted line)
  ],
)

- *Wumpus World in Propositional Logic*: Let $P_(x,y)$ be true if there is a pit in $[x,y]$, and $B_(x,y)$ if there is a breeze. The KB is made of these sentences:
  - $R_1: not P_(1,1)$ (_no pit in the start_)

  - $R_2: B_(1,1) <=> (P_(1,2) or P_(2,1))$ (_rule of the environment_)

  - $R_3: B_(2,1) <=> (P_(1,1) or P_(2,2) or P_(3,1))$ (_rule of the environment_)

  - $R_4: not B_(1,1)$ (_perception_)

  - $R_5: B_(2,1)$ (_perception_)

With 7 symbols the truth table has $2^7 = 128$ rows, and the KB is true in only 3 of them. In all 3 $P_(1,2)$ is false, so the KB entails $not P_(1,2)$. On the other hand $P_(2,2)$ is false in one row and true in the other two, so we don't know.

#figure(
  table(
    columns: 13,
    inset: 5pt,
    align: horizon + center,
    fill: (col, row) => if row == 0 { rgb("f0f0f0") } else { none },
    table.header(
      [$B_(1,1)$], [$B_(2,1)$], [$P_(1,1)$], [$P_(1,2)$], [$P_(2,1)$], [$P_(2,2)$], [$P_(3,1)$], [$R_1$], [$R_2$], [$R_3$], [$R_4$], [$R_5$], [*KB*],
    ),
    [F], [F], [F], [F], [F], [F], [F], [T], [T], [T], [T], [F], [F],
    [...], [...], [...], [...], [...], [...], [...], [...], [...], [...], [...], [...], [...],
    [F], [T], [F], [F], [F], [F], [F], [T], [T], [F], [T], [T], [F],
    [F], [T], [F], [F], [F], [F], [T], [T], [T], [T], [T], [T], [*T*],
    [F], [T], [F], [F], [F], [T], [F], [T], [T], [T], [T], [T], [*T*],
    [F], [T], [F], [F], [F], [T], [T], [T], [T], [T], [T], [T], [*T*],
    [F], [T], [F], [F], [T], [F], [F], [T], [F], [F], [T], [T], [F],
    [...], [...], [...], [...], [...], [...], [...], [...], [...], [...], [...], [...], [...],
  ),
  caption: [
    Some rows of the truth table for the wumpus world KB
  ],
)

=== Proof Methods

Before going on we need three definitions:

- *Valid Sentence*: It's true in #underline()[all] models (e.g. $P or not P$).

- *Satisfiable Sentence*: It's true in #underline()[at least one] model (e.g. $P and Q$).

- *Unsatisfiable Sentence*: It's true in #underline()[no] model (e.g. $P and not P$).

They give us two other ways to check the entailment: $ "KB" models alpha quad <==> quad ("KB" => alpha) "is valid" quad <==> quad ("KB" and not alpha) "is unsatisfiable" $ The last one is a *proof by contradiction*, and it's the idea behind resolution.

There are two families of proof methods:

- *Model Checking*:
  - _Truth table enumeration_, that we have already seen. It's always exponential in $n$.

  - _Improved backtracking_, like *DPLL (Davis-Putnam-Logemann-Loveland)*. It also explores the models with a depth first search, but it stops as soon as the result is known from a partial model, and it assigns immediately the values that are forced (e.g. a clause with a single literal). It's still exponential in the worst case.

  - _Heuristic search in the model space_, like hill-climbing that minimizes the number of false clauses. It's sound but *incomplete*: if it doesn't find a model we can't say that there isn't one.

- *Application of Inference Rules*: We generate new sentences from the old ones with sound rules, until we build a bridge towards the conclusion $"KB" tack alpha$.
  - *Proof*: It's a sequence of applications of inference rules. We can find it with a standard search algorithm, where the actions are the inference rules.

  - The main advantage is that a proof can ignore the irrelevant sentences, while a truth table always considers all the symbols.

  - Usually the sentences have to be converted into a *normal form*, so that a computer can apply the rules uniformly.

=== Horn Clauses and Modus Ponens

Forward and backward chaining don't work with every KB, they need a restricted form.

- *Literal*: A symbol $P$ (positive literal) or its negation $not P$ (negative literal).

- *Clause*: A disjunction of literals.

- *Definite Clause*: A clause with #underline()[exactly one] positive literal. It can be written as an implication, in which the conjunction of symbols is called *premise* and the positive literal *conclusion*. $ (not A or not B or C) quad equiv quad (A and B => C) $
  - A single symbol, like $A$, is a definite clause without premise and it's called *fact*.

- *Goal Clause*: A clause with #underline()[no] positive literals. $ (not A or not B) quad equiv quad (A and B => "False") $

- *Horn Clause*: A clause with #underline()[at most one] positive literal, meaning that it's either a definite clause or a goal clause.

- *KB in Horn Form*: A conjunction of Horn clauses. For example: $ C and (B => A) and (C and D => B) $

- *Modus Ponens*: If all the premises are true then the conclusion is true. $ frac(alpha_1\, ...\, alpha_n\, quad quad alpha_1 and ... and alpha_n => beta, beta) $ It's sound, and it's *complete for Horn KBs* when we ask for a single symbol. It isn't complete for a general KB.

It can be used with forward chaining or backward chaining, which are both very natural and run in *linear time* in the size of the KB.

- #underline()[*NOTE*]: The price is the expressiveness. We can't write "there is a pit in $[2,2]$ *or* in $[3,1]$" as a Horn clause because it has two positive literals.

=== Forward Chaining

*Idea*: Apply every rule whose premises are satisfied in the KB and add its conclusion to the KB, until the query is found or nothing new can be derived.

- *How it works*:
  - _For each clause keep a counter with the number of premises that are not proved yet._

  - _Put the known facts into a queue._

  - _Pop a symbol $p$. If it's the query then return true._

  - _If $p$ was never processed before, decrement the counter of every clause that has $p$ in its premise. When a counter reaches 0, add the conclusion of the clause to the queue._

  - _Repeat until the queue is empty. In that case the query is not entailed._

```py
def pl_fc_entails(kb, q):
  count = {c: len(c.premise) for c in kb.rules}     # Premises still to be proved
  inferred = set()                                  # Symbols already processed
  queue = deque(kb.facts)                           # Symbols known to be true

  while queue:
    p = queue.popleft()
    if p == q:
      return True
    if p not in inferred:
      inferred.add(p)
      for c in kb.rules:
        if p in c.premise:
          count[c] -= 1
          if count[c] == 0:
            queue.append(c.conclusion)
  return False
```

- #underline()[*EXAMPLE*]: We want to prove $Q$ from the following KB. $ P => Q quad quad L and M => P quad quad B and L => M quad quad A and P => L quad quad A and B => L quad quad A quad quad B $

The KB can be represented as an *AND-OR graph*: the edges joined by an arc are the premises of a single rule and they must be #underline()[all] true (AND), while separate groups of edges that enter the same symbol are alternatives (OR).

#figure(
  image("asset/artificial-intelligence-41.png", width: 50%),
  caption: [
    AND-OR graph of the KB
  ],
)

#figure(
  table(
    columns: (0.6fr, 2.6fr, 1.2fr, 1fr),
    inset: 6pt,
    align: horizon,
    fill: (col, row) => if row == 0 { rgb("f0f0f0") } else { none },
    table.header([*Pop*], [*Counters updated*], [*New Symbols*], [*Queue*]),
    [--], [--], [$A, B$ (facts)], [$A, B$],
    [$A$], [$A and P => L$: $1$ #h(1.5em) $A and B => L$: $1$], [--], [$B$],
    [$B$], [$B and L => M$: $1$ #h(1.5em) $A and B => L$: $0$], [$L$], [$L$],
    [$L$], [$L and M => P$: $1$ #h(1.5em) $B and L => M$: $0$], [$M$], [$M$],
    [$M$], [$L and M => P$: $0$], [$P$], [$P$],
    [$P$], [$P => Q$: $0$ #h(1.5em) $A and P => L$: $0$], [$Q, L$], [$Q, L$],
    [$Q$], [It's the query, return true], [--], [$L$],
  ),
  caption: [
    Forward chaining execution
  ],
)

$L$ is added a second time by the rule $A and P => L$, but it would be ignored because it's already in the ``` inferred``` set. This is what prevents infinite loops.

#figure(
  image("asset/artificial-intelligence-42.png", width: 90%),
  caption: [
    Forward chaining on the AND-OR graph, where the numbers are the counters
  ],
)

- *Complexity*: Each symbol is processed only once and each premise is decremented at most once, so with an index that directly gives the clauses containing $p$ the time is linear in the size of the KB.

- *Theorem*: Forward chaining is *complete*, meaning that it derives every atomic sentence entailed by the KB.

  - *Proof*:
    + The algorithm reaches a *fixed point* where no new symbols can be derived.

    + Let $m$ be the model in which the derived symbols are true and all the others are false.

    + Every clause of the original KB is true in $m$. Let's suppose that a clause $a_1 and ... and a_k => b$ is false in $m$. Then $a_1 and ... and a_k$ is true and $b$ is false in $m$. But in this case the rule could still be applied to derive $b$, so the algorithm has not reached a fixed point, which is a contradiction.

    + Hence $m$ is a model of the KB.

    + If $"KB" models q$ then $q$ is true in #underline()[every] model of the KB, including $m$, so $q$ has been derived.
#align(right)[$square.filled$]

=== Backward Chaining

*Idea*: Work backwards from the query $q$, looking for the rules that could prove it.

- *How it works*:
  - _If $q$ is already known then it's proved._

  - _Otherwise take a rule that has $q$ as its conclusion and prove all its premises with backward chaining. If one of them fails, try another rule._

  - _If there are no more rules, $q$ fails._

- *Optimizations*:
  - *Avoid Loops*: Check if the new subgoal is already on the stack of the goals we are trying to prove.

  - *Avoid Repeated Work*: Check if the new subgoal has already been proved true or has already failed.

```py
def pl_bc_entails(kb, q, proved, stack=()):
  if q in kb.facts or q in proved:                  # Already known or proved
    return True
  if q in stack:                                    # Loop
    return False
  for c in kb.rules_with_conclusion(q):
    if all(pl_bc_entails(kb, p, proved, stack + (q,)) for p in c.premise):
      proved.add(q)
      return True
  return False
```

- #underline()[*EXAMPLE*]: We prove $Q$ with the same KB as before.
  + To prove $Q$ we need $P$, and to prove $P$ we need $L$ and $M$.

  + To prove $L$ we try $A and P => L$. $A$ is a fact, but $P$ is already on the stack so this rule fails.

  + We try the other rule $A and B => L$. $A$ and $B$ are both facts, so $L$ is proved.

  + To prove $M$ we need $B$, which is a fact, and $L$, which has already been proved. So $M$ is proved.

  + $L$ and $M$ prove $P$, and $P$ proves $Q$.

#figure(
  image("asset/artificial-intelligence-43.png", width: 100%),
  caption: [
    Backward chaining on the AND-OR graph, where the goals are green and the proved symbols are red
  ],
)

#figure(
  table(
    columns: (0.8fr, 1.3fr, 1.3fr),
    inset: 6pt,
    align: horizon,
    fill: (col, row) => if row == 0 or col == 0 { rgb("f0f0f0") } else { none },
    table.header([*Aspect*], [*Forward Chaining*], [*Backward Chaining*]),
    [*Guided by*], [The data, from the facts to the conclusions], [The goal, from the query to the facts],
    [*Similar to*], [Automatic and unconscious processing, like recognizing an object or routine decisions], [Problem solving, like "Where are my keys?" or "How do I get into a PhD program?"],
    [*Work done*], [Can derive a lot of facts that are irrelevant to the goal], [Only considers the rules relevant to the goal],
    [*Time*], [Linear in the size of the KB], [Can be #underline()[much less] than linear],
  ),
  caption: [
    Forward Chaining vs Backward Chaining
  ],
)

=== Conjunctive Normal Form (CNF)

To work with #underline()[any] KB, and not only with Horn clauses, we use a normal form that is *universal*: every sentence of propositional logic can be converted into an equivalent one in CNF.

- *CNF*: A conjunction of clauses, meaning a conjunction of disjunctions of literals. For example: $ (A or not B) and (B or not C or not D) $

To convert a sentence we use the following *logical equivalences*, where $alpha equiv beta$ means that the two sentences are true in the same models.

#figure(
  table(
    columns: (1.7fr, 1.3fr),
    inset: 5pt,
    align: horizon,
    fill: (col, row) => if row == 0 { rgb("f0f0f0") } else { none },
    table.header([*Equivalence*], [*Name*]),
    [$(alpha and beta) equiv (beta and alpha)$], [Commutativity of $and$],
    [$(alpha or beta) equiv (beta or alpha)$], [Commutativity of $or$],
    [$((alpha and beta) and gamma) equiv (alpha and (beta and gamma))$], [Associativity of $and$],
    [$((alpha or beta) or gamma) equiv (alpha or (beta or gamma))$], [Associativity of $or$],
    [$not (not alpha) equiv alpha$], [Double-negation elimination],
    [$(alpha => beta) equiv (not beta => not alpha)$], [Contraposition],
    [$(alpha => beta) equiv (not alpha or beta)$], [Implication elimination],
    [$(alpha <=> beta) equiv ((alpha => beta) and (beta => alpha))$], [Biconditional elimination],
    [$not (alpha and beta) equiv (not alpha or not beta)$], [De Morgan],
    [$not (alpha or beta) equiv (not alpha and not beta)$], [De Morgan],
    [$(alpha and (beta or gamma)) equiv ((alpha and beta) or (alpha and gamma))$], [Distributivity of $and$ over $or$],
    [$(alpha or (beta and gamma)) equiv ((alpha or beta) and (alpha or gamma))$], [Distributivity of $or$ over $and$],
  ),
  caption: [
    Standard logical equivalences
  ],
)

- *Conversion to CNF*: Let's convert $B_(1,1) <=> (P_(1,2) or P_(2,1))$.
  + _Eliminate $<=>$ with the biconditional elimination:_ $ (B_(1,1) => (P_(1,2) or P_(2,1))) and ((P_(1,2) or P_(2,1)) => B_(1,1)) $

  + _Eliminate $=>$, replacing $alpha => beta$ with $not alpha or beta$:_ $ (not B_(1,1) or P_(1,2) or P_(2,1)) and (not (P_(1,2) or P_(2,1)) or B_(1,1)) $

  + _Move $not$ inwards with De Morgan and the double-negation elimination:_ $ (not B_(1,1) or P_(1,2) or P_(2,1)) and ((not P_(1,2) and not P_(2,1)) or B_(1,1)) $

  + _Distribute $or$ over $and$:_ $ (not B_(1,1) or P_(1,2) or P_(2,1)) and (not P_(1,2) or B_(1,1)) and (not P_(2,1) or B_(1,1)) $

=== Resolution

It's a single inference rule that works on clauses, and with a complete search algorithm it's enough to decide the entailment for any propositional KB.

- *Resolution Rule*: Given two clauses that contain *complementary literals* ($l_i$ and $m_j$, one the negation of the other), we obtain a new clause, called *resolvent*, with all the other literals. $ frac(l_1 or ... or l_k\, quad quad m_1 or ... or m_n, l_1 or ... or l_(i-1) or l_(i+1) or ... or l_k or m_1 or ... or m_(j-1) or m_(j+1) or ... or m_n) $

  - #underline()[*EXAMPLE*]: If there is a pit in $[1,3]$ or in $[2,2]$, and there isn't one in $[2,2]$, then it's in $[1,3]$. $ frac(P_(1,3) or P_(2,2)\, quad quad not P_(2,2), P_(1,3)) $

  - _Why is it sound?_ If $l_i$ is true then $m_j$ is false, so one of the other $m$ must be true. If $l_i$ is false then one of the other $l$ must be true. In both cases the resolvent is true.

  - *Factoring*: Duplicate literals are kept only once, for example $A or A$ becomes $A$.

  - Only #underline()[one] pair of literals can be eliminated at a time. From $A or B$ and $not A or not B$ we obtain $B or not B$ or $A or not A$, which are always true, and #underline()[not] the empty clause.

  - *Empty Clause* ($square$): It's the resolvent of two clauses like $P$ and $not P$. It's always false, because a disjunction needs at least a true literal, so it represents a contradiction.

- *Resolution Algorithm*: It's a proof by contradiction, to show that $"KB" models alpha$ we show that $"KB" and not alpha$ is unsatisfiable.
  - _Convert $"KB" and not alpha$ into CNF._

  - _Apply the resolution rule to every pair of clauses with complementary literals and add the resolvents to the set._

  - _If we obtain the empty clause then $"KB" models alpha$._

  - _If there are no new clauses to add then $"KB" tack.r.double.not alpha$._

```py
def pl_resolution(kb, alpha):
  clauses = to_cnf(And(kb, Not(alpha)))             # Set of clauses
  new = set()
  while True:
    for ci, cj in combinations(clauses, 2):
      resolvents = pl_resolve(ci, cj)               # All the possible resolvents
      if EMPTY_CLAUSE in resolvents:
        return True
      new = new | resolvents
    if new <= clauses:                              # Nothing new
      return False
    clauses = clauses | new
```

- #underline()[*EXAMPLE*]: There is no breeze in $[1,1]$, and we want to prove that there is no pit in $[1,2]$. $ "KB" = (B_(1,1) <=> (P_(1,2) or P_(2,1))) and not B_(1,1), quad quad alpha = not P_(1,2) $
  - The clauses of the KB are the three obtained before and $not B_(1,1)$, to which we add $not alpha = P_(1,2)$.

  - Two steps are enough: $ frac(not P_(1,2) or B_(1,1)\, quad quad not B_(1,1), not P_(1,2)) quad quad quad quad frac(not P_(1,2)\, quad quad P_(1,2), square) $

  - The algorithm also generates other clauses, many of which are useless because they are always true, such as $not B_(1,1) or P_(1,2) or B_(1,1)$.

#figure(
  image("asset/artificial-intelligence-44.png", width: 85%),
  caption: [
    Resolution example
  ],
)

- *Properties*:
  - It's *sound and complete* for propositional logic. In particular it's *refutation-complete*: it can't generate directly every entailed sentence (from $A$ it never obtains $A or B$), but it can always prove it by contradiction.

  - It always terminates, because with a finite number of symbols the possible clauses are finite.

  - In the worst case it's exponential, unlike the chaining algorithms.

==== Completeness of Resolution

- *Resolution Closure* $"RC"(S)$: The set of all the clauses that can be derived by applying repeatedly the resolution rule to the clauses in $S$ or to their derivatives. It's the final value of the variable ``` clauses``` in the algorithm.

- *Ground Resolution Theorem*: If a set of clauses $S$ is unsatisfiable, then $"RC"(S)$ contains the empty clause.

  - *Proof*: We prove the contrapositive, if $"RC"(S)$ does #underline()[not] contain the empty clause then $S$ is satisfiable. We can build a model of $S$ by assigning a value to the symbols $P_1, ..., P_k$ one at a time. For $i$ from 1 to $k$:
    - If a clause in $"RC"(S)$ contains $not P_i$ and all its other literals are false under the assignment chosen for $P_1, ..., P_(i-1)$, then assign *false* to $P_i$.

    - Otherwise, assign *true* to $P_i$.

    Let's show by induction on $i$ that after each step no clause of $"RC"(S)$ with symbols only in ${P_1, ..., P_i}$ is false.

    - *Base Case* ($i = 1$): $P_1$ and $not P_1$ can't be both in $"RC"(S)$, otherwise their resolvent would be the empty clause. So we can assign false to $P_1$ if $not P_1$ is in $"RC"(S)$, and true otherwise.

    - *Inductive Step*: Let $m_(i-1)$ be the partial model for $P_1, ..., P_(i-1)$. No value is possible for $P_i$ only if $"RC"(S)$ contains two clauses $ C equiv B or P_i quad quad "and" quad quad C' equiv B' or not P_i $ where $B$ and $B'$ contain only symbols in ${P_1, ..., P_(i-1)}$ and are both false under $m_(i-1)$. The first clause would require $P_i$ true and the second one $P_i$ false.

      But the resolvent of $C$ and $C'$ is $B or B'$, which is also in $"RC"(S)$ and contains only symbols in ${P_1, ..., P_(i-1)}$. By the inductive hypothesis it's not false, so at least one between $B$ and $B'$ is true:
      - If $B$ is true then we can assign false to $P_i$.

      - If $B'$ is true then we can assign true to $P_i$.

      So the model can always be extended: $m_i = m_(i-1) union {P_i <- "false"}$ or $m_i = m_(i-1) union {P_i <- "true"}$.

    At the end $m_k$ satisfies all the clauses in $"RC"(S)$ and, since $S subset.eq "RC"(S)$, it's a model of $S$.
#align(right)[$square.filled$]

#figure(
  table(
    columns: (1.1fr, 1.1fr, 1.3fr, 1fr),
    inset: 6pt,
    align: horizon,
    fill: (col, row) => if row == 0 or col == 0 { rgb("f0f0f0") } else { none },
    table.header([*Method*], [*KB*], [*Completeness*], [*Time*]),
    [*Truth Table*], [Any], [YES], [Always $O(2^n)$],
    [*Forward / Backward Chaining*], [Only definite clauses], [YES \ (for single symbols)], [Linear],
    [*Resolution*], [Any, converted into CNF], [YES \ (by refutation)], [Exponential in the worst case],
  ),
  caption: [
    Inference methods for propositional logic
  ],
)

#pagebreak()

== First-Order Logic

Propositional logic assumes that the world contains only *facts*, which are either true or false. This makes it verbose: in the wumpus world we need a different rule for the breeze of each single square, because we can't say "squares adjacent to pits are breezy" once for all of them.

*First-Order Logic (FOL)*, like natural language, assumes that the world contains:

- *Objects*: People, houses, numbers, theories, colors, games, wars, ...

- *Relations*: They can be properties of a single object (_red_, _round_, _prime_) or connect more objects (_brother of_, _bigger than_, _part of_, _owns_).

- *Functions*: Relations in which there is exactly one value for each input (_father of_, _best friend_, _one more than_, _beginning of_).

=== Syntax

#figure(
  table(
    columns: (1fr, 1.4fr, 1.8fr),
    inset: 6pt,
    align: horizon,
    fill: (col, row) => if row == 0 { rgb("f0f0f0") } else { none },
    table.header([*Element*], [*Examples*], [*Meaning*]),
    [*Constants*], [$"KingJohn", 2, "UCB"$], [Specific objects],
    [*Predicates*], [$"Brother", >$], [Relations, they are true or false],
    [*Functions*], [$"Sqrt", "LeftLegOf"$], [They return an object],
    [*Variables*], [$x, y, a, b$], [Generic objects],
    [*Connectives*], [$and, or, not, =>, <=>$], [Same as propositional logic],
    [*Equality*], [$=$], [Two terms refer to the same object],
    [*Quantifiers*], [$forall, exists$], [Properties of collections of objects],
  ),
  caption: [
    Basic elements of FOL
  ],
)

- *Term*: An expression that refers to an *object*. $ "Term" = "function"("term"_1, ..., "term"_n) | "constant" | "variable" $
  - *Ground Term*: A term without variables, like $"LeftLegOf"("Richard")$.

- *Atomic Sentence*: It states a fact, so it's *true or false*. $ "AtomicSentence" = "predicate"("term"_1, ..., "term"_n) | "term"_1 = "term"_2 $ For example:
  - $"Brother"("KingJohn", "RichardTheLionheart")$

  - $> ("Length"("LeftLegOf"("Richard")), "Length"("LeftLegOf"("KingJohn")))$

- *Complex Sentence*: Made from atomic sentences using connectives. For example:
  - $"Sibling"("KingJohn", "Richard") => "Sibling"("Richard", "KingJohn")$

  - $>(1,2) or <=(1,2)$

  - $>(1,2) and not >(1,2)$

- *Operator Precedence*: $not, =, and, or, =>, <=>$. A quantifier holds over everything to the right of it.

- #underline()[*NOTE*]: Predicates and functions look the same but they are different: $"Brother"("John", "Richard")$ is a sentence with a truth value, while $"FatherOf"("John")$ is an object, and it makes no sense to ask if it's true.

=== Semantics

A sentence is true with respect to a *model* and an *interpretation*:

- *Model*: Contains at least one object (*domain elements*) and the relations among them.

- *Interpretation*: Specifies what the symbols refer to.
  - _Constant symbols_ $-->$ objects

  - _Predicate symbols_ $-->$ relations

  - _Function symbols_ $-->$ functional relations

- *Truth*: An atomic sentence $"predicate"("term"_1, ..., "term"_n)$ is true #underline()[if and only if] the objects referred to by $"term"_1, ..., "term"_n$ are in the relation referred to by $"predicate"$.

- #underline()[*EXAMPLE*]: The model in the figure has:
  - *5 objects*: Richard, John, their two left legs and the crown.

  - *2 binary relations*: _brother_ and _on head_.

  - *3 unary relations*: _person_, _king_ and _crown_.

  - *1 function*: _left leg_.

  If $"Richard"$ refers to $R$, $"John"$ to $J$ and $"Brother"$ to the relation _brother_, then $"Brother"("Richard", "John")$ is true, because the pair $(R, J)$ is in the relation. With a different interpretation the same sentence could be false.

#figure(
  image("asset/artificial-intelligence-45.png", width: 70%),
  caption: [
    Model for FOL example
  ],
)

- _Can we check the entailment by enumerating the models, as in propositional logic?_ In theory we can list them: for each number of objects $n$ from 1 to $infinity$, for each predicate, for each possible relation on $n$ objects, for each constant, for each object it can refer to... \ In practice it's impossible, because the domain can have #underline()[any] number of objects and the models are *infinite*. Even with a fixed $n$ they grow very quickly: a predicate with $k$ arguments has $2^(n^k)$ possible relations. With 2 constants, 1 binary predicate and only 2 objects there are already $2^4 dot 2^2 = 64$ models.

#figure(
  image("asset/artificial-intelligence-46.png", width: 85%),
  caption: [
    Some of the models for a language with two constants and one binary relation
  ],
)

=== Quantifiers

- *Universal Quantification* ($forall$): $forall x " " P$ is true in a model $m$ if and only if $P$ is true with $x$ being #underline()[each] possible object in the model.

  - #underline()[*EXAMPLE*]: "Everyone at Padua is smart". $ forall x " At"(x, "Padua") => "Smart"(x) $

  - It's roughly equivalent to the *conjunction* of all the instantiations of $P$: $ & ("At"("KingJohn", "Padua") => "Smart"("KingJohn")) \ and & ("At"("Richard", "Padua") => "Smart"("Richard")) \ and & ("At"("Padua", "Padua") => "Smart"("Padua")) and ... $ For the objects that are not at Padua the premise is false, so the implication is true and they don't matter.

  - *Common Mistake*: Using $and$ as the main connective with $forall$. $ forall x " At"(x, "Padua") and "Smart"(x) $ It means "Everyone is at Padua #underline()[and] everyone is smart", which is much stronger.

- *Existential Quantification* ($exists$): $exists x " " P$ is true in a model $m$ if and only if $P$ is true with $x$ being #underline()[some] possible object in the model.

  - #underline()[*EXAMPLE*]: "Someone at Bologna is smart". $ exists x " At"(x, "Bologna") and "Smart"(x) $

  - It's roughly equivalent to the *disjunction* of all the instantiations of $P$: $ & ("At"("KingJohn", "Bologna") and "Smart"("KingJohn")) \ or & ("At"("Richard", "Bologna") and "Smart"("Richard")) \ or & ("At"("Bologna", "Bologna") and "Smart"("Bologna")) or ... $

  - *Common Mistake*: Using $=>$ as the main connective with $exists$. $ exists x " At"(x, "Bologna") => "Smart"(x) $ It's true as soon as there is someone who is #underline()[not] at Bologna, because the premise is false. It's too weak and it says almost nothing.

In short: $forall$ usually goes with $=>$, and $exists$ with $and$.

- *Order of the Quantifiers*:
  - $forall x forall y$ is the same as $forall y forall x$, because in both cases we consider all the pairs.

  - $exists x exists y$ is the same as $exists y exists x$, because in both cases we need at least one pair.

  - $exists x forall y$ is #underline()[not] the same as $forall y exists x$:
    - $exists x forall y " Loves"(x,y)$: "There is a person who loves everyone in the world". The person is always the *same*.

    - $forall y exists x " Loves"(x,y)$: "Everyone in the world is loved by at least one person". The person can be *different* for each $y$.

    The first implies the second, but not the other way around.

- *Quantifier Duality*: Each quantifier can be expressed with the other one, it's the same principle as De Morgan. $ forall x " Likes"(x, "IceCream") quad & equiv quad not exists x " " not "Likes"(x, "IceCream") \ exists x " Likes"(x, "Broccoli") quad & equiv quad not forall x " " not "Likes"(x, "Broccoli") $

- #underline()[*EXAMPLE*]: In the wumpus world a single sentence now replaces the breeze rules of all the squares. $ forall s " Breezy"(s) <=> exists r " Adjacent"(r,s) and "Pit"(r) $

=== Inference: Instantiation of the Quantifiers

A way to do inference in FOL is to remove the quantifiers, so that we can reuse the methods of propositional logic. $"Subst"(theta, alpha)$ is the sentence obtained by applying the *substitution* $theta$ to $alpha$.

- *Universal Instantiation (UI)*: From a universal sentence we can derive #underline()[every] sentence obtained by replacing the variable with a ground term. $ frac(forall v " " alpha, "Subst"({v \/ g}, alpha)) quad quad "for any variable" v "and ground term" g $

  - #underline()[*EXAMPLE*]: $forall x " King"(x) and "Greedy"(x) => "Evil"(x)$ yields: $ & "King"("John") and "Greedy"("John") => "Evil"("John") \ & "King"("Richard") and "Greedy"("Richard") => "Evil"("Richard") \ & "King"("Father"("John")) and "Greedy"("Father"("John")) => "Evil"("Father"("John")) \ & ... $

- *Existential Instantiation (EI)*: We give a name to the object that satisfies the sentence, using a constant that #underline()[doesn't appear elsewhere in the KB]. $ frac(exists v " " alpha, "Subst"({v \/ k}, alpha)) quad quad "for any variable" v "and new constant" k $

  - #underline()[*EXAMPLE*]: $exists x " Crown"(x) and "OnHead"(x, "John")$ yields $ "Crown"(C_1) and "OnHead"(C_1, "John") $ where $C_1$ is a new constant, called *Skolem constant*.

  - #underline()[*EXAMPLE*]: From $exists x " " d(x^y) \/ d y = x^y$ we obtain $d(e^y) \/ d y = e^y$, where $e$ is a new constant.

  - _Why does it have to be new?_ We only know that an object with that property exists, not which one. If we used $"Richard"$ in the first example we would be saying that Richard is a crown, which doesn't follow from the KB.

  - #underline()[*NOTE*]: It can be applied only if $exists$ is the outermost quantifier. In $forall y exists x " Loves"(x,y)$ the person $x$ depends on $y$, so a single constant would not be correct.

#figure(
  table(
    columns: (0.9fr, 1.3fr, 1.5fr),
    inset: 6pt,
    align: horizon,
    fill: (col, row) => if row == 0 or col == 0 { rgb("f0f0f0") } else { none },
    table.header([*Aspect*], [*Universal Instantiation*], [*Existential Instantiation*]),
    [*Applied*], [Several times, with different terms], [Only once],
    [*Effect*], [#underline()[Adds] new sentences], [#underline()[Replaces] the existential sentence],
    [*New KB*], [Logically equivalent to the old one], [Not equivalent, but satisfiable if and only if the old one was],
  ),
  caption: [
    Universal Instantiation vs Existential Instantiation
  ],
)

=== Reduction to Propositional Inference

- *Propositionalization*: We replace each universal sentence with #underline()[all] its possible instantiations, and we consider each ground atomic sentence as a propositional symbol.

- #underline()[*EXAMPLE*]: Let's suppose that the KB contains just the following sentences: $ & forall x " King"(x) and "Greedy"(x) => "Evil"(x) \ & "King"("John") quad quad "Greedy"("John") quad quad "Brother"("Richard", "John") $ The only constants are $"John"$ and $"Richard"$, so the new KB is: $ & "King"("John") and "Greedy"("John") => "Evil"("John") \ & "King"("Richard") and "Greedy"("Richard") => "Evil"("Richard") \ & "King"("John") quad quad "Greedy"("John") quad quad "Brother"("Richard", "John") $ The symbols are $"King"("John")$, $"Greedy"("John")$, $"Evil"("John")$, $"King"("Richard")$ etc. Now we can derive $"Evil"("John")$ with a simple Modus Ponens.

- *Properties*:
  - Every FOL KB can be propositionalized so as to preserve the entailment.

  - A ground sentence is entailed by the new KB if and only if it's entailed by the original one.

- *Idea*: Propositionalize the KB and the query, apply resolution, and return the result.

- *Problem*: With function symbols the ground terms are *infinite*, for example $"Father"("Father"("Father"("John")))$, so the propositional KB is infinite too.

  - *Herbrand's Theorem*: If a sentence $alpha$ is entailed by a FOL KB, then it's entailed by a #underline()[finite] subset of the propositional KB.

  - So we can increase the depth of the terms gradually, like in Iterative Deepening. Depth 0 contains only the constants, depth 1 also $"Father"("John")$, depth 2 also $"Father"("Father"("John"))$ and so on.

```py
def fol_entails(kb, alpha):
  n = 0
  while True:
    prop_kb = instantiate(kb, depth=n)              # Ground terms up to depth n
    if pl_resolution(prop_kb, alpha):
      return True
    n += 1
```

- *Semidecidability*: If $alpha$ is entailed the algorithm finds the proof sooner or later, but if it's #underline()[not] entailed it can loop forever. This is not a flaw of this specific algorithm: the entailment in FOL is *semidecidable*, meaning that there are algorithms that say yes to every entailed sentence, but none that also always says no to every sentence that isn't.
  - While the algorithm is running we can't know if it's about to find a proof or if it will never stop.

- *Inefficiency*: Propositionalization also generates a lot of irrelevant sentences, like the one about $"Richard"$ in the example. With $n$ constants, a predicate with $k$ arguments has $n^k$ instantiations.

#pagebreak()

=== Unification

As we saw, propositionalization generates a lot of irrelevant sentences: with $p$ predicates of $k$ arguments and $n$ constants there are $p dot n^k$ instantiations. Let's consider this KB: $ & forall x " King"(x) and "Greedy"(x) => "Evil"(x) \ & "King"("John") quad quad forall y " Greedy"(y) quad quad "Brother"("Richard", "John") $ It's obvious that $"Evil"("John")$ is true, but propositionalization also generates useless facts such as $"Greedy"("Richard")$. We can get the inference immediately if we find a substitution $theta$ that makes the premises $"King"(x)$ and $"Greedy"(x)$ identical to the known facts $"King"("John")$ and $"Greedy"(y)$. In this case $theta = {x \/"John", y \/"John"}$ works.

- *Unification*: It's the process of finding a substitution, called *unifier*, that makes two expressions identical, where $alpha theta$ is a short form for $"Subst"(theta, alpha)$. $ "Unify"(alpha, beta) = theta quad "if" quad alpha theta = beta theta $

#figure(
  table(
    columns: (1fr, 1.2fr, 1.4fr),
    inset: 6pt,
    align: horizon,
    fill: (col, row) => if row == 0 { rgb("f0f0f0") } else { none },
    table.header([*$p$*], [*$q$*], [*$theta$*]),
    [$"Knows"("John", x)$], [$"Knows"("John", "Jane")$], [${x \/"Jane"}$],
    [$"Knows"("John", x)$], [$"Knows"(y, "OJ")$], [${x \/"OJ", y \/"John"}$],
    [$"Knows"("John", x)$], [$"Knows"(y, "Mother"(y))$], [${y \/"John", x \/"Mother"("John")}$],
    [$"Knows"("John", x)$], [$"Knows"(x, "OJ")$], [_fail_],
  ),
  caption: [
    Unification examples
  ],
)

- *Standardizing Apart*: The last example fails because $x$ would have to be both $"John"$ and $"OJ"$. But the two sentences use the same variable only by chance: $"Knows"(x, "OJ")$ means that #underline()[everyone] knows OJ, so John does too. The solution is to rename the variables so that two sentences never share any of them. $ "Unify"("Knows"("John", x), "Knows"(z_17, "OJ")) = {z_17 \/"John", x \/"OJ"} $

- *Most General Unifier (MGU)*: There can be more than one unifier. For example $"Unify"("Knows"("John", x), "Knows"(y, z))$ could return:
  - ${y \/"John", x \/ z}$, which gives $"Knows"("John", z)$.

  - ${y \/"John", x \/"John", z \/"John"}$, which gives $"Knows"("John", "John")$.

  The second result can be obtained from the first one with the substitution ${z \/"John"}$. We say that the first unifier is #underline()[more general], because it places fewer restrictions on the values of the variables.

  For every pair of expressions that can be unified there is a *single* most general unifier, unique up to renaming and substitution of variables.

- *How it works*: The algorithm explores the two expressions in parallel, building the substitution along the way.
  - _If the two expressions are identical, there is nothing to do._

  - _If one of them is a variable, bind it to the other one._
    - _If the variable already has a value in $theta$, unify that value with the other expression._

    - _If the variable appears inside the other expression, fail (occur check)._

  - _If they are both compound, unify the names (predicate or function) and then the arguments one by one._

  - _Otherwise fail._

```py
def unify(x, y, theta):
  if theta is None:                                 # Failure
    return None
  if x == y:
    return theta
  if is_variable(x):
    return unify_var(x, y, theta)
  if is_variable(y):
    return unify_var(y, x, theta)
  if is_compound(x) and is_compound(y):
    return unify(x.args, y.args, unify(x.op, y.op, theta))
  if is_list(x) and is_list(y) and len(x) == len(y):
    return unify(x[1:], y[1:], unify(x[0], y[0], theta))
  return None

def unify_var(var, x, theta):
  if var in theta:
    return unify(theta[var], x, theta)
  if is_variable(x) and x in theta:
    return unify(var, theta[x], theta)
  if occur_check(var, x, theta):
    return None
  return {**theta, var: x}                          # Add var/x to theta
```

- *Occur Check*: A variable can't be unified with an expression that contains it. With $x$ and $F(x)$ we would need $x = F(x) = F(F(x)) = ...$, which never ends.

=== Generalized Modus Ponens (GMP)

It combines the instantiation of the variables and Modus Ponens in a single step, using unification to instantiate #underline()[only what is needed]. $ frac(p'_1\, p'_2\, ...\, p'_n\, quad quad (p_1 and p_2 and ... and p_n => q), q theta) quad quad "where" p'_i theta = p_i theta "for all" i $

- #underline()[*EXAMPLE*]:

#figure(
  table(
    columns: (1fr, 1fr),
    inset: 6pt,
    align: horizon,
    fill: (col, row) => if row == 0 { rgb("f0f0f0") } else { none },
    table.header([*Known Facts*], [*Rule*]),
    [$p'_1 = "King"("John")$], [$p_1 = "King"(x)$],
    [$p'_2 = "Greedy"(y)$], [$p_2 = "Greedy"(x)$],
    [$theta = {x \/"John", y \/"John"}$], [$q = "Evil"(x)$],
    table.cell(colspan: 2)[$q theta = "Evil"("John")$],
  ),
  caption: [
    Generalized Modus Ponens example
  ],
)

- It's used with a KB of *definite clauses* (exactly one positive literal), in which all the variables are assumed to be universally quantified.

- *Theorem*: GMP is sound, meaning that $p'_1, ..., p'_n, (p_1 and ... and p_n => q) models q theta$ when $p'_i theta = p_i theta$ for all $i$.
  - *Lemma*: For any definite clause $p$ we have $p models p theta$, by Universal Instantiation.

  - *Proof*:
    + Applying the lemma to the rule: $ (p_1 and ... and p_n => q) models (p_1 and ... and p_n => q) theta = (p_1 theta and ... and p_n theta => q theta) $

    + Applying it to the facts: $ p'_1, ..., p'_n models p'_1 and ... and p'_n models p'_1 theta and ... and p'_n theta $

    + Since $p'_i theta = p_i theta$, the facts of step 2 are exactly the premises of the rule in step 1, so $q theta$ follows by ordinary Modus Ponens.
#align(right)[$square.filled$]

=== Example Knowledge Base

We will use the same example for all the algorithms:

_"The law says that it is a crime for an American to sell weapons to hostile nations. The country Nono, an enemy of America, has some missiles, and all of its missiles were sold to it by Colonel West, who is American."_

We want to prove that #underline()[Colonel West is a criminal].

#figure(
  table(
    columns: (1.1fr, 1.7fr),
    inset: 6pt,
    align: horizon,
    fill: (col, row) => if row == 0 { rgb("f0f0f0") } else { none },
    table.header([*Sentence*], [*FOL*]),
    [It is a crime for an American to sell weapons to hostile nations],
    [$"American"(x) and "Weapon"(y) and "Sells"(x,y,z)$ \ $and "Hostile"(z) => "Criminal"(x)$],
    [Nono has some missiles], [$"Owns"("Nono", M_1), quad "Missile"(M_1)$],
    [All of its missiles were sold to it by Colonel West],
    [$"Missile"(x) and "Owns"("Nono", x)$ \ $=> "Sells"("West", x, "Nono")$],
    [Missiles are weapons], [$"Missile"(x) => "Weapon"(x)$],
    [An enemy of America counts as "hostile"], [$"Enemy"(x, "America") => "Hostile"(x)$],
    [West is American], [$"American"("West")$],
    [Nono is an enemy of America], [$"Enemy"("Nono", "America")$],
  ),
  caption: [
    Crime knowledge base
  ],
)

- The second sentence is originally $exists x " Owns"("Nono", x) and "Missile"(x)$. With Existential Instantiation it becomes two facts about a new constant $M_1$.

- The rules "Missiles are weapons" and "An enemy of America counts as hostile" have to be added even if the text doesn't say them explicitly. They are obvious for us but not for the agent.

- The KB has only definite clauses and no function symbols, so it's a *Datalog* KB.

=== Forward Chaining in FOL

It works like the propositional version: starting from the known facts, we apply GMP to every rule whose premises are satisfied and we add the conclusions to the KB, until the query is proved or nothing new can be added.

```py
def fol_fc_ask(kb, alpha):
  while True:
    new = set()                                     # Inferred in this iteration
    for rule in kb.rules:
      premises, q = standardize_variables(rule)
      for theta in matches(premises, kb):           # Unify with known facts
        q1 = subst(theta, q)
        if not is_renaming(q1, kb | new):           # Really new
          new.add(q1)
          phi = unify(q1, alpha, {})
          if phi is not None:
            return phi
    if len(new) == 0:                               # Fixed point
      return False
    kb = kb | new
```

A sentence is not new if it's only a *renaming* of a known one: $"Likes"(x, "IceCream")$ and $"Likes"(y, "IceCream")$ mean the same thing.

- #underline()[*EXAMPLE*]:
  + _Initial facts_: $"American"("West")$, $"Missile"(M_1)$, $"Owns"("Nono", M_1)$, $"Enemy"("Nono", "America")$.

  + _First iteration_:
    - $"Weapon"(M_1)$ with ${x \/ M_1}$.

    - $"Sells"("West", M_1, "Nono")$ with ${x \/ M_1}$.

    - $"Hostile"("Nono")$ with ${x \/"Nono"}$.

  + _Second iteration_: The crime rule is now satisfied with ${x \/"West", y \/ M_1, z \/"Nono"}$, so we get $"Criminal"("West")$.

#figure(
  image("asset/artificial-intelligence-47.png", width: 95%),
  caption: [
    Forward chaining proof
  ],
)

- *Properties*:
  - It's *sound* (it only applies GMP) and *complete* for first-order definite clauses. The proof is similar to the propositional one.

  - *Datalog*: First-order definite clauses with #underline()[no functions]. In this case there are at most $p dot n^k$ facts, so the algorithm always terminates in a polynomial number of iterations.

  - With functions it may not terminate if $alpha$ is not entailed. For example, from $"Nat"(0)$ and $"Nat"(x) => "Nat"(S(x))$ it generates $"Nat"(S(0))$, $"Nat"(S(S(0)))$ and so on forever. This is unavoidable, because the entailment with definite clauses is also *semidecidable*.

- *Efficiency*:
  - *Incremental Forward Chaining*: A rule can derive something new at iteration $k$ only if at least one of its premises unifies with a fact added at iteration $k-1$. So we only try the rules whose premise contains a newly added literal.

  - *Database Indexing*: It allows to retrieve the known facts in $O(1)$. For example the query $"Missile"(x)$ immediately retrieves $"Missile"(M_1)$.

  - *Matching*: Finding all the ways to satisfy a conjunction of premises with the known facts is *NP-hard*. The order of the premises matters: it's better to start from the one satisfied by fewer facts.

  - It's widely used in *deductive databases*.

=== Backward Chaining in FOL

It starts from the goal and looks for the rules whose conclusion #underline()[unifies] with it, then it tries to prove their premises. It's an AND-OR search:
- *OR*: The goal can be proved by #underline()[any] rule with a suitable conclusion.

- *AND*: #underline()[All] the premises of the chosen rule must be proved, and with substitutions compatible with each other.

```py
def fol_bc_ask(kb, query):
  return fol_bc_or(kb, query, {})

def fol_bc_or(kb, goal, theta):
  for rule in kb.fetch_rules_for_goal(goal):        # Also facts
    premises, conclusion = standardize_variables(rule)
    yield from fol_bc_and(kb, premises, unify(conclusion, goal, theta))

def fol_bc_and(kb, goals, theta):
  if theta is None:                                 # Failure
    return
  if len(goals) == 0:                               # Everything is proved
    yield theta
    return
  first, rest = goals[0], goals[1:]
  for theta1 in fol_bc_or(kb, subst(theta, first), theta):
    yield from fol_bc_and(kb, rest, theta1)
```

The functions are *generators*: a query can have more than one answer (e.g. $"Missile"(x)$ when there are several missiles), and they return one substitution at a time.

- #underline()[*EXAMPLE*]: The goal is $"Criminal"("West")$, and the substitution grows during the proof.

#figure(
  table(
    columns: (0.4fr, 1.5fr, 2fr, 1.6fr),
    inset: 6pt,
    align: horizon,
    fill: (col, row) => if row == 0 { rgb("f0f0f0") } else { none },
    table.header([*Step*], [*Goal*], [*Proved by*], [*$theta$*]),
    [1], [$"Criminal"("West")$], [Crime rule, we need its 4 premises], [${x \/"West"}$],
    [2], [$"American"("West")$], [Known fact], [${x \/"West"}$],
    [3], [$"Weapon"(y)$], [$"Missile"(y) => "Weapon"(y)$ and the fact $"Missile"(M_1)$], [${x \/"West", y \/ M_1}$],
    [4], [$"Sells"("West", M_1, z)$], [Rule on Nono's missiles, with the facts $"Missile"(M_1)$ and $"Owns"("Nono", M_1)$], [${x \/"West", y \/ M_1,$ \ $z \/"Nono"}$],
    [5], [$"Hostile"("Nono")$], [Rule on the enemies, with the fact $"Enemy"("Nono", "America")$], [Same as before],
  ),
  caption: [
    Backward chaining execution
  ],
)

When a variable gets a value, that value is also applied to the following premises: after proving $"Weapon"(M_1)$, the next goal is $"Sells"("West", M_1, z)$ and not $"Sells"("West", y, z)$.

#figure(
  image("asset/artificial-intelligence-48.png", width: 95%),
  caption: [
    Backward chaining proof tree, read depth-first from left to right
  ],
)

- *Properties*:
  - It's a *depth-first* recursive search, so the space is linear in the size of the proof.

  - It's *incomplete* because of the infinite loops. We can check the current goal against every goal on the stack, but this only avoids the repeated goals and not the infinite chains of goals that are always different.

  - It's *inefficient* because the same subgoals can be proved (or fail) many times. We can fix it by caching the previous results, using extra space.

  - It's widely used, #underline()[without] these improvements, for *logic programming*.

=== Logic Programming: Prolog

In *logic programming* we describe the problem with logical sentences, and the program is executed by doing inference on them. *Prolog* is the most famous language of this type and it's based on backward chaining with Horn clauses.

- *Syntax*: A program is a set of clauses ``` head :- literal1, ..., literaln.```
  - ``` :-``` is the implication written from right to left (_"head is true if the literals are true"_), and the commas are conjunctions.

  - The variables start with an *uppercase* letter, the constants and the predicates with a *lowercase* one (the opposite of our notation).

```prolog
criminal(X) :- american(X), weapon(Y), sells(X,Y,Z), hostile(Z).
```

- *Execution*: Depth-first backward chaining. The literals are proved from left to right, and the clauses are tried in the order in which they are written. For this reason the order can decide #underline()[whether we get an answer]: ```prolog
path(X,Z) :- link(X,Z).
path(X,Z) :- path(X,Y), link(Y,Z).
``` If we swap the two clauses, Prolog keeps looking for ``` path``` to prove ``` path``` and loops without giving any answer, even if the logical meaning is the same.

- *Efficiency*: The programs are compiled. The unification is translated into specific instructions for each clause (*open coding*), and the clauses that can match a goal are directly linked to it. The occur check is usually omitted to be faster, which in rare cases can produce wrong results.

- *Built-in Predicates*: They are executed directly, without inference, for example for the arithmetic: ``` X is Y*Z+3```.

- *Closed-World Assumption*: What can't be proved is considered *false*. In FOL instead it would be simply unknown.
  - *Negation as Failure*: ``` not P``` succeeds if the proof of ``` P``` fails. For example with ``` alive(X) :- not dead(X).``` we have that ``` alive(joe)``` succeeds if ``` dead(joe)``` fails.

- #underline()[*EXAMPLE*]: Appending two lists to produce a third one, where ``` [X|L]``` is the list with first element ``` X``` and rest ``` L```.

```prolog
append([],Y,Y).
append([X|L],Y,[X|Z]) :- append(L,Y,Z).
```

  - _First clause_: Appending ``` Y``` to the empty list gives ``` Y```.

  - _Second clause_: If appending ``` Y``` to ``` L``` gives ``` Z```, then appending ``` Y``` to ``` [X|L]``` gives ``` [X|Z]```.

  We didn't say which arguments are the input and which the output, so the program can also be used *backwards*. The query ``` append(A,B,[1,2])``` asks which pairs of lists produce ``` [1,2]```:

```prolog
A=[]     B=[1,2]
A=[1]    B=[2]
A=[1,2]  B=[]
```

=== Resolution in FOL

Forward and backward chaining only work with definite clauses. Resolution works with #underline()[any] KB in FOL, after converting it into CNF.

- *Resolution Rule*: It's the same as the propositional one, but the two literals only have to be complementary #underline()[after unification]. The unifier is then applied to the whole resolvent. $ frac(l_1 or ... or l_k\, quad quad m_1 or ... or m_n, (l_1 or ... or l_(i-1) or l_(i+1) or ... or l_k or m_1 or ... or m_(j-1) or m_(j+1) or ... or m_n) theta) $ where $"Unify"(l_i, not m_j) = theta$. The two clauses must be standardized apart, so that they don't share any variable.

  - #underline()[*EXAMPLE*]: $ frac(not"Rich"(x) or "Unhappy"(x)\, quad quad "Rich"("Ken"), "Unhappy"("Ken")) quad quad "with" theta = {x \/"Ken"} $

- *Factoring*: In FOL two literals of the same clause can be merged if they *unify*, even if they aren't identical, and the unifier is applied to the whole clause. For example $P(x) or P("A")$ becomes $P("A")$. It's necessary for the completeness.

- As before, to prove $"KB" models alpha$ we apply the resolution to $"CNF"("KB" and not alpha)$ until we obtain the empty clause.

==== Conversion to CNF

The procedure is similar to the propositional one, with the addition of the quantifiers. Let's convert "Everyone who loves all animals is loved by someone": $ forall x " " [forall y " Animal"(y) => "Loves"(x,y)] => [exists y " Loves"(y,x)] $

+ _Eliminate biconditionals and implications:_ $ forall x " " not [forall y " " not"Animal"(y) or "Loves"(x,y)] or [exists y " Loves"(y,x)] $

+ _Move $not$ inwards_, using also the duality of the quantifiers ($not forall x " " p equiv exists x " " not p$ and $not exists x " " p equiv forall x " " not p$): $ & forall x " " [exists y " " not (not"Animal"(y) or "Loves"(x,y))] or [exists y " Loves"(y,x)] \ & forall x " " [exists y " Animal"(y) and not"Loves"(x,y)] or [exists y " Loves"(y,x)] $

+ _Standardize the variables_, so that each quantifier uses a different one: $ forall x " " [exists y " Animal"(y) and not"Loves"(x,y)] or [exists z " Loves"(z,x)] $

+ _Skolemize_: Each existential variable is replaced by a *Skolem function* of the universal variables that enclose it. $ forall x " " ["Animal"(F(x)) and not"Loves"(x, F(x))] or "Loves"(G(x), x) $

+ _Drop the universal quantifiers_, since all the remaining variables are universally quantified: $ ["Animal"(F(x)) and not"Loves"(x, F(x))] or "Loves"(G(x), x) $

+ _Distribute $or$ over $and$:_ $ ["Animal"(F(x)) or "Loves"(G(x), x)] and [not"Loves"(x, F(x)) or "Loves"(G(x), x)] $

- _Why do we need Skolem functions and not just constants?_ $F(x)$ is an animal that $x$ doesn't love and $G(x)$ is someone who loves $x$, so they #underline()[depend] on the person $x$. With two constants $A$ and $B$ we would be saying that everyone either doesn't love the #underline()[same] animal $A$ or is loved by the #underline()[same] person $B$, which is a different sentence. If an existential variable isn't inside any universal quantifier, the function has no arguments and it's a Skolem constant, as in Existential Instantiation.

- #underline()[*NOTE*]: The CNF is not logically equivalent to the original sentence, but it's satisfiable if and only if the original one is. This is enough for a proof by contradiction.

==== Resolution Proofs

- #underline()[*EXAMPLE (Definite Clauses)*]: We prove that West is a criminal, starting from the negated query $not"Criminal"("West")$.

#figure(
  image("asset/artificial-intelligence-49.png", width: 90%),
  caption: [
    Resolution proof that West is a criminal
  ],
)

  The proof is a single chain of clauses: at each step the current clause is resolved with a clause of the KB, eliminating its first literal. The remaining literals are exactly the *goals still to be proved* by backward chaining, which is a special case of resolution with a specific strategy to choose the next step.

- #underline()[*EXAMPLE (General Clauses)*]: _"Everyone who loves all animals is loved by someone. Anyone who kills an animal is loved by no one. Jack loves all animals. Either Jack or Curiosity killed the cat, who is named Tuna. Did Curiosity kill the cat?"_

#figure(
  table(
    columns: (0.35fr, 2.1fr, 1.8fr),
    inset: 6pt,
    align: horizon,
    fill: (col, row) => if row == 0 { rgb("f0f0f0") } else { none },
    table.header([], [*FOL*], [*CNF*]),
    [*A*],
    [$forall x " " [forall y " Animal"(y) => "Loves"(x,y)]$ \ $=> [exists y " Loves"(y,x)]$],
    [A1. $"Animal"(F(x)) or "Loves"(G(x),x)$ \ A2. $not"Loves"(x,F(x)) or "Loves"(G(x),x)$],
    [*B*],
    [$forall x " " [exists z " Animal"(z) and "Kills"(x,z)]$ \ $=> [forall y " " not"Loves"(y,x)]$],
    [$not"Loves"(y,x) or not"Animal"(z)$ \ $or not"Kills"(x,z)$],
    [*C*], [$forall x " Animal"(x) => "Loves"("Jack", x)$], [$not"Animal"(x) or "Loves"("Jack", x)$],
    [*D*], [$"Kills"("Jack", "Tuna")$ \ $or "Kills"("Curiosity", "Tuna")$], [$"Kills"("Jack", "Tuna")$ \ $or "Kills"("Curiosity", "Tuna")$],
    [*E*], [$"Cat"("Tuna")$], [$"Cat"("Tuna")$],
    [*F*], [$forall x " Cat"(x) => "Animal"(x)$], [$not"Cat"(x) or "Animal"(x)$],
    [*$not$G*], [$not"Kills"("Curiosity", "Tuna")$], [$not"Kills"("Curiosity", "Tuna")$],
  ),
  caption: [
    KB and negated query of the example
  ],
)

$D$ has two positive literals, so it's not a Horn clause and we couldn't use the chaining algorithms.

#figure(
  table(
    columns: (0.35fr, 0.8fr, 2.2fr, 1.5fr),
    inset: 6pt,
    align: horizon,
    fill: (col, row) => if row == 0 { rgb("f0f0f0") } else { none },
    table.header([], [*Clauses*], [*Resolvent*], [*$theta$*]),
    [1], [E, F], [$"Animal"("Tuna")$], [${x \/"Tuna"}$],
    [2], [D, $not$G], [$"Kills"("Jack", "Tuna")$], [${}$],
    [3], [1, B], [$not"Loves"(y,x) or not"Kills"(x, "Tuna")$], [${z \/"Tuna"}$],
    [4], [2, 3], [$not"Loves"(y, "Jack")$], [${x \/"Jack"}$],
    [5], [A2, C], [$not"Animal"(F("Jack")) or "Loves"(G("Jack"), "Jack")$], [${x \/"Jack", x' \/ F("Jack")}$],
    [6], [5, A1], [$"Loves"(G("Jack"), "Jack")$ \ (with factoring)], [${x \/"Jack"}$],
    [7], [4, 6], [$square$], [${y \/ G("Jack")}$],
  ),
  caption: [
    Resolution proof that Curiosity killed the cat, where $x'$ is the variable of C after standardizing apart
  ],
)

  - In step 6 the resolvent would be $"Loves"(G("Jack"), "Jack") or "Loves"(G("Jack"), "Jack")$, and the factoring keeps only one of the two literals.

  - _In words_: Let's suppose that Curiosity didn't kill Tuna. Then Jack did. Tuna is a cat and therefore an animal, so Jack killed an animal and no one loves him. But Jack loves all animals, so someone loves him. This is a contradiction, so #underline()[Curiosity killed the cat].

#figure(
  image("asset/artificial-intelligence-50.png", width: 100%),
  caption: [
    Resolution proof that Curiosity killed the cat
  ],
)

- _What happens if we ask "Who killed the cat?"_ The query is $exists w " Kills"(w, "Tuna")$, and its negation is $not"Kills"(w, "Tuna")$. There are two possible proofs:
  - *Constructive Proof*: It's the same as before, with ${w \/"Curiosity"}$ in one of the steps. The substitution tells us who did it.

  - *Nonconstructive Proof*: $not"Kills"(w, "Tuna")$ is resolved with $D$ to give $"Kills"("Jack", "Tuna")$, and then #underline()[again] with this clause to give the empty clause. It proves that someone killed the cat, but $w$ has been bound to two different values (Curiosity and Jack), so we don't know who.

==== Completeness of Resolution in FOL

Resolution is *refutation-complete*: if a set of sentences is unsatisfiable, it can always derive a contradiction. The structure of the proof is:

+ Any set of sentences $S$ can be represented in clausal form. We assume that $S$ is unsatisfiable.

+ By *Herbrand's Theorem*, there is a finite set $S'$ of ground instances of the clauses in $S$ that is also unsatisfiable.

+ $S'$ is propositional, so by the *Ground Resolution Theorem* the resolution can find a contradiction in $S'$.

+ By the *Lifting Lemma*, for each resolution step between ground instances there is a corresponding step between the original clauses, with a result that is at least as general. So there is also a resolution proof that uses the clauses of $S$.

#figure(
  image("asset/artificial-intelligence-51.png", width: 60%),
  caption: [
    Structure of the completeness proof for resolution
  ],
)

- #underline()[*NOTE*]: The entailment in FOL is still semidecidable. If $alpha$ is not entailed, the resolution may never stop.

==== Resolution Strategies

The possible resolution steps are many, and most of them are useless. The following strategies help to find a proof more efficiently, but some of them give up the completeness.

- *Unit Preference*: Prefers the steps in which one of the clauses is a single literal (*unit clause*). The resolvent is always shorter than the other clause, so we get closer to the empty clause.

- *Unit Resolution*: Every step #underline()[must] involve a unit clause. It's incomplete in general, but complete for Horn clauses.
  - #underline()[*EXAMPLE*]: The set ${A or B, " " A or not B, " " not A or B, " " not A or not B}$ is unsatisfiable, but there are no unit clauses so we can't even start.

- *Set of Support*: Every step involves at least one clause from a special set, and the resolvent is added to this set. It's incomplete if we choose the wrong set. A good choice is the *negated query*: the KB alone is assumed to be satisfiable, so the contradiction must involve the query. It also makes the search goal-directed.

- *Input Resolution*: Every step involves at least one of the input clauses (from the KB or the query). The proof has the shape of a chain, like the one of Colonel West. It's complete for Horn clauses, but incomplete in general.
  - *Linear Resolution*: It's an extension of input resolution. $P$ and $Q$ can be resolved together if $P$ is in the original KB #underline()[or] if $P$ is an ancestor of $Q$ in the proof tree. It's complete.

- *Subsumption*: Eliminates all the sentences that are more specific than one already in the KB. For example if $P(x)$ is in the KB, there is no sense in adding $P("A")$ or $P("A") or Q("B")$. It keeps the KB small.

#figure(
  table(
    columns: (1fr, 1.8fr, 1.4fr),
    inset: 6pt,
    align: horizon,
    fill: (col, row) => if row == 0 or col == 0 { rgb("f0f0f0") } else { none },
    table.header([*Strategy*], [*Restriction*], [*Completeness*]),
    [*Unit Preference*], [None, it only changes the order], [YES],
    [*Unit Resolution*], [One clause is a single literal], [Only for Horn clauses],
    [*Set of Support*], [One clause is in the set of support], [YES, with a good set],
    [*Input Resolution*], [One clause is an input clause], [Only for Horn clauses],
    [*Linear Resolution*], [One clause is in the KB or an ancestor of the other], [YES],
    [*Subsumption*], [Removes the more specific sentences], [YES],
  ),
  caption: [
    Resolution strategies
  ],
)

#figure(
  table(
    columns: (1.4fr, 1.1fr, 1.3fr, 1.4fr),
    inset: 6pt,
    align: horizon,
    fill: (col, row) => if row == 0 or col == 0 { rgb("f0f0f0") } else { none },
    table.header([*Method*], [*KB*], [*Completeness*], [*Typical Use*]),
    [*Propositionalization*], [Any], [YES], [Small KBs without functions],
    [*Forward Chaining*], [Definite clauses], [YES], [Deductive databases],
    [*Backward Chaining*], [Definite clauses], [NO \ (infinite loops)], [Logic programming],
    [*Resolution*], [Any, converted into CNF], [YES \ (by refutation, with factoring)], [Theorem provers],
  ),
  caption: [
    Inference methods for FOL
  ],
)

#pagebreak()

== Uncertainty

Until now our agents reasoned with facts that are either true or false. In the real world this is often not enough. Let the action $A_t$ be "leave for the airport $t$ minutes before the flight". _Will $A_t$ get me there on time?_

- *Problems*:
  - *Partial Observability*: We don't know the state of the roads, the plans of the other drivers etc.

  - *Noisy Sensors*: The traffic reports can be wrong.

  - *Uncertain Outcomes*: We could have a flat tire.

  - *Complexity*: Modelling and predicting the traffic is extremely difficult.

- _Why is logic not enough?_ A purely logical approach has two alternatives, and both of them are bad:
  - It risks saying something *false*: "$A_25$ will get me there on time".

  - It reaches conclusions that are *too weak* to make a decision: "$A_25$ will get me there on time if there's no accident on the bridge and it doesn't rain and my tires remain intact etc."

  We could choose $A_1440$, which almost certainly gets us there on time, but we would have to spend the night at the airport.

- *Probability*: It *summarizes* the uncertainty that comes from:
  - *Laziness*: Listing all the exceptions and conditions would be too much work.

  - *Ignorance*: We don't know all the relevant facts or the initial conditions.

- *Subjective (Bayesian) Probability*: The probability describes the #underline()[state of knowledge of the agent], and not a property of the world. For this reason it changes with new evidence: $ P(A_25 | "no reported accidents") = 0.06 quad quad P(A_25 | "no reported accidents, 5 a.m.") = 0.15 $
  - #underline()[*NOTE*]: A probability of $0.06$ doesn't mean that the sentence is "6% true". The sentence is either true or false, but the agent doesn't know which one.

=== Decisions under Uncertainty

Let's suppose that the agent believes the following:

#figure(
  table(
    columns: (1.4fr, 1fr, 1fr, 1fr, 1fr),
    inset: 6pt,
    align: horizon,
    fill: (col, row) => if row == 0 or col == 0 { rgb("f0f0f0") } else { none },
    table.header([*Action*], [*$A_25$*], [*$A_90$*], [*$A_120$*], [*$A_1440$*]),
    [*$P("on time" | ...)$*], [$0.04$], [$0.70$], [$0.95$], [$0.9999$],
  ),
  caption: [
    Probability of arriving on time
  ],
)

_Which action should it choose?_ Not necessarily the one with the highest probability, it depends on its *preferences*: how bad is it to miss the flight, compared to a long wait at the airport?

- *Utility Theory*: It's used to represent the preferences with numbers.

- *Decision Theory*: It's the combination of the two theories. $ "Decision Theory" = "Probability Theory" + "Utility Theory" $

- *Maximum Expected Utility (MEU)*: A rational agent chooses the action with the highest expected utility, meaning the average of the utilities of the outcomes weighted by their probability. $ a^* = arg max_a sum_s P(s | a) U(s) $
  - #underline()[*EXAMPLE*]: Let the utility be $+100$ if we arrive on time, $-500$ if we miss the flight, and $-t \/ 10$ for the time spent. Then: $ "EU"(A_90) & = 0.70 dot 100 - 0.30 dot 500 - 9 = -89 \ "EU"(A_120) & = 0.95 dot 100 - 0.05 dot 500 - 12 = 58 \ "EU"(A_1440) & = 0.9999 dot 100 - 0.0001 dot 500 - 144 approx -44 $ The best action is $A_120$, even if $A_1440$ has a higher probability of success.

=== Basic Probability

- *Random Variable*: A variable that describes an aspect of the world and has a set of possible values (*domain*), like $"Weather" in {"sunny", "rain", "cloudy", "snow"}$. If it's boolean, like $"Cavity"$, we write $"cavity"$ for $"Cavity" = "true"$ and $not"cavity"$ for $"Cavity" = "false"$.

- *Atomic Event (Sample Point)*: An assignment of a value to #underline()[all] the variables. The atomic events are mutually exclusive and exactly one of them is true, like the models in propositional logic.

- *Axioms of Probability*: For any propositions $a$ and $b$: $ 0 <= P(a) <= 1 quad quad P("true") = 1 quad quad P("false") = 0 quad quad P(a or b) = P(a) + P(b) - P(a and b) $

- *Prior (Unconditional) Probability*: The degree of belief #underline()[before] any new evidence. For example $P("Weather" = "sunny") = 0.72$.

- *Probability Distribution*: It gives the probability of all the possible values of a variable. We write it with a bold $bold(P)$ and its values must sum to 1 (*normalized*). $ bold(P)("Weather") = (0.72, 0.1, 0.08, 0.1) $

- *Joint Probability Distribution*: It gives the probability of every atomic event on a set of variables. For example $bold(P)("Weather", "Cavity")$ is a $4 times 2$ matrix:

#figure(
  table(
    columns: (1.4fr, 1fr, 1fr, 1fr, 1fr, 1fr),
    inset: 6pt,
    align: horizon,
    fill: (col, row) => if row == 0 or col == 0 { rgb("f0f0f0") } else { none },
    table.header([], [*sunny*], [*rain*], [*cloudy*], [*snow*], [*Total*]),
    [*cavity*], [$0.144$], [$0.02$], [$0.016$], [$0.02$], [$0.2$],
    [*$not$cavity*], [$0.576$], [$0.08$], [$0.064$], [$0.08$], [$0.8$],
    [*Total*], [$0.72$], [$0.1$], [$0.08$], [$0.1$], [$1$],
  ),
  caption: [
    Joint distribution of Weather and Cavity
  ],
)

- #underline()[*NOTE*]: #underline()[Every] question about the domain can be answered with the joint distribution, because every event is a sum of atomic events.

=== Conditional Probability

- *Conditional (Posterior) Probability*: $P(a | b)$ is the probability of $a$ given that $b$ is #underline()[all we know]. $ P(a | b) = frac(P(a and b), P(b)) quad "if" P(b) != 0 $
  - If we learn something more, the probability can change: $P("cavity" | "toothache", "cavity") = 1$. The previous belief $P("cavity" | "toothache")$ is still valid, but it's no longer useful.

  - The new evidence can also be *irrelevant*: $ P("cavity" | "toothache", "InterWin") = P("cavity" | "toothache") $ This kind of simplification comes from the knowledge of the domain, and as we will see it's crucial.

- *Product Rule*: It's an alternative formulation of the definition. $ P(a and b) = P(a | b) P(b) = P(b | a) P(a) $ It also holds for whole distributions: $ bold(P)("Weather", "Cavity") = bold(P)("Weather" | "Cavity") bold(P)("Cavity") $ which is a compact way to write $4 times 2$ equations, one for each combination of values, and #underline()[not] a matrix multiplication.

- *Chain Rule*: It's obtained by applying the product rule several times. $ bold(P)(X_1, ..., X_n) & = bold(P)(X_1, ..., X_(n-1)) bold(P)(X_n | X_1, ..., X_(n-1)) \ & = bold(P)(X_1, ..., X_(n-2)) bold(P)(X_(n-1) | X_1, ..., X_(n-2)) bold(P)(X_n | X_1, ..., X_(n-1)) \ & = ... = product^n _(i=1) bold(P)(X_i | X_1, ..., X_(i-1)) $

=== Inference by Enumeration

Let's consider three boolean variables: $"Toothache"$, $"Cavity"$, and $"Catch"$ (the probe of the dentist catches in the tooth). This is their joint distribution:

#figure(
  table(
    columns: (1.2fr, 1fr, 1fr, 1fr, 1fr),
    inset: 6pt,
    align: horizon,
    fill: (col, row) => if row <= 1 or col == 0 { rgb("f0f0f0") } else { none },
    [], table.cell(colspan: 2)[*toothache*], table.cell(colspan: 2)[*$not$toothache*],
    [], [*catch*], [*$not$catch*], [*catch*], [*$not$catch*],
    [*cavity*], [$0.108$], [$0.012$], [$0.072$], [$0.008$],
    [*$not$cavity*], [$0.016$], [$0.064$], [$0.144$], [$0.576$],
  ),
  caption: [
    Joint distribution of the dentist example
  ],
)

- *Probability of a Proposition*: To compute the probability of any proposition $phi$, we sum the atomic events in which it's true. $ P(phi) = sum_(omega : omega models phi) P(omega) $
  - #underline()[*EXAMPLE*]: $ P("toothache") & = 0.108 + 0.012 + 0.016 + 0.064 = 0.2 \ P("cavity" or "toothache") & = 0.108 + 0.012 + 0.072 + 0.008 + 0.016 + 0.064 = 0.28 $

  - When we obtain the distribution of some variables by summing over all the values of the others, as in the first case, we talk about *marginalization* (or *summing out*).

- *Conditional Probabilities*: We apply the definition. $ P(not"cavity" | "toothache") = frac(P(not"cavity" and "toothache"), P("toothache")) = frac(0.016 + 0.064, 0.2) = 0.4 $

- *Normalization*: The denominator is the same for all the values of the query variable, so we can see it as a constant $alpha$ that makes the distribution sum to 1, without computing it separately. $ bold(P)("Cavity" | "toothache") & = alpha bold(P)("Cavity", "toothache") \ & = alpha [bold(P)("Cavity", "toothache", "catch") + bold(P)("Cavity", "toothache", not"catch")] \ & = alpha [(0.108, 0.016) + (0.012, 0.064)] \ & = alpha (0.12, 0.08) = (0.6, 0.4) $

- *General Procedure*: We divide the variables $X$ into:
  - *Query Variables* $Y$: Those we are interested in.

  - *Evidence Variables* $E$: Those whose values $e$ are known.

  - *Hidden Variables* $H = X - Y - E$: All the others.

  We fix the evidence and we sum out the hidden variables: $ bold(P)(Y | E = e) = alpha bold(P)(Y, E = e) = alpha sum_h bold(P)(Y, E = e, H = h) $

- *Problems*: With $n$ variables with at most $d$ values each:
  - The worst-case time complexity is $O(d^n)$.

  - The space complexity is also $O(d^n)$, to store the joint distribution.

  - _Where do we find $O(d^n)$ numbers?_ We would need an enormous amount of data to estimate them.

=== Independence

- *(Absolute) Independence*: $A$ and $B$ are independent if knowing one doesn't change the probability of the other. The following conditions are equivalent: $ bold(P)(A | B) = bold(P)(A) quad quad bold(P)(B | A) = bold(P)(B) quad quad bold(P)(A, B) = bold(P)(A) bold(P)(B) $
  - #underline()[*EXAMPLE*]: The weather doesn't depend on our teeth, so: $ bold(P)("Toothache", "Catch", "Cavity", "Weather") = bold(P)("Toothache", "Catch", "Cavity") bold(P)("Weather") $ The entries go from $2^3 dot 4 = 32$ to $2^3 + 4 = 12$. For $n$ independent coins they go from $2^n$ to $n$.

  - It's very powerful but also *rare*. Dentistry has hundreds of variables, and none of them are independent.

#figure(
  image("asset/artificial-intelligence-52.png", width: 60%),
  caption: [
    Decomposition of the joint distribution thanks to independence
  ],
)

- *Conditional Independence*: $A$ and $B$ are conditionally independent given $C$ if, once we know $C$, knowing $B$ tells us nothing more about $A$. The following conditions are equivalent: $ bold(P)(A | B, C) = bold(P)(A | C) quad quad bold(P)(B | A, C) = bold(P)(B | C) \ bold(P)(A, B | C) = bold(P)(A | C) bold(P)(B | C) $
  - #underline()[*EXAMPLE*]: If I have a cavity, the probability that the probe catches in it doesn't depend on whether I have a toothache. The same holds if I don't have a cavity. $ P("catch" | "toothache", "cavity") & = P("catch" | "cavity") = 0.9 \ P("catch" | "toothache", not"cavity") & = P("catch" | not"cavity") = 0.2 $ So $"Catch"$ is conditionally independent of $"Toothache"$ given $"Cavity"$.

  - #underline()[*NOTE*]: Without knowing $"Cavity"$ they are #underline()[not] independent: $P("catch") = 0.34$, but $P("catch" | "toothache") = 0.62$. The toothache makes the cavity more probable, and therefore also the catch. They have a *common cause*.

- *Reduction of the Parameters*: Using the chain rule and then conditional independence: $ bold(P)("Toothache", "Catch", "Cavity") & = bold(P)("Toothache" | "Catch", "Cavity") bold(P)("Catch" | "Cavity") bold(P)("Cavity") \ & = bold(P)("Toothache" | "Cavity") bold(P)("Catch" | "Cavity") bold(P)("Cavity") $ The independent numbers go from $2^3 - 1 = 7$ to $2 + 2 + 1 = 5$. In most cases conditional independence reduces the size of the representation from *exponential to linear* in $n$, and it's the most basic and robust form of knowledge about uncertain environments.

=== Bayes' Rule

It's obtained from the two forms of the product rule. $ P(a | b) = frac(P(b | a) P(a), P(b)) quad quad quad bold(P)(Y | X) = alpha bold(P)(X | Y) bold(P)(Y) $

- _Why is it useful?_ It allows us to compute a *diagnostic* probability (from the effect to the cause) from a *causal* one (from the cause to the effect), which is usually easier to know. $ P("Cause" | "Effect") = frac(P("Effect" | "Cause") P("Cause"), P("Effect")) $

  - #underline()[*EXAMPLE*]: Let $M$ be meningitis and $S$ a stiff neck, with $P(s | m) = 0.8$, $P(m) = 0.0001$, and $P(s) = 0.1$. $ P(m | s) = frac(P(s | m) P(m), P(s)) = frac(0.8 dot 0.0001, 0.1) = 0.0008 $ Meningitis almost always causes a stiff neck, but the posterior probability is still very small because the disease is very rare.

  - The causal knowledge is also more *robust*. If there is an epidemic, $P(m)$ increases and we only have to update it, while $P(s | m)$ stays the same because it describes how the disease works. $P(m | s)$ instead would have to be estimated again.

- *Combining Evidence*: With more effects we use conditional independence. $ bold(P)("Cavity" | "toothache" and "catch") & = alpha bold(P)("toothache" and "catch" | "Cavity") bold(P)("Cavity") \ & = alpha bold(P)("toothache" | "Cavity") bold(P)("catch" | "Cavity") bold(P)("Cavity") \ & = alpha (0.6 dot 0.9 dot 0.2, quad 0.1 dot 0.2 dot 0.8) approx (0.87, 0.13) $

- *Naive Bayes Model*: It generalizes the example to a single cause with $n$ effects, conditionally independent given the cause. The number of parameters is *linear* in $n$. $ bold(P)("Cause", "Effect"_1, ..., "Effect"_n) = bold(P)("Cause") product_i bold(P)("Effect"_i | "Cause") $ It's called "naive" because it's often used even when the effects aren't really independent given the cause.

#figure(
  image("asset/artificial-intelligence-53.png", width: 60%),
  caption: [
    Naive Bayes model
  ],
)

=== Wumpus World with Probabilities

Let's go back to the wumpus world. The agent has visited $[1,1]$, $[1,2]$ and $[2,1]$, and it perceived a breeze in the last two. The next squares it can reach are $[1,3]$, $[2,2]$ and $[3,1]$, and #underline()[each of them could contain a pit]. Logic can't say anything more, so the agent would have to choose at random. With probability instead we can find out which square is the least dangerous.

#figure(
  image("asset/artificial-intelligence-54.png", width: 35%),
  caption: [
    Situation of the agent, where the yellow squares are the reachable ones
  ],
)

- *Variables*: $P_(i,j)$ is true if there is a pit in $[i,j]$, and $B_(i,j)$ if there is a breeze. We only include $B_(1,1)$, $B_(1,2)$ and $B_(2,1)$, the observed ones.

- *Probability Model*: We apply the product rule, to have the effects given the causes: $ bold(P)(P_(1,1), ..., P_(4,4), B_(1,1), B_(1,2), B_(2,1)) = bold(P)(B_(1,1), B_(1,2), B_(2,1) | P_(1,1), ..., P_(4,4)) bold(P)(P_(1,1), ..., P_(4,4)) $
  - _First term_: It's 1 if the breezes are exactly in the squares adjacent to the pits, and 0 otherwise.

  - _Second term_: Each square contains a pit with probability $0.2$, independently of the others. For a configuration with $n$ pits: $ P(P_(1,1), ..., P_(4,4)) = product_(i,j) P(P_(i,j)) = 0.2^n dot 0.8^(16-n) $

- *Observations*: $ b = not b_(1,1) and b_(1,2) and b_(2,1) quad quad quad "known" = not p_(1,1) and not p_(1,2) and not p_(2,1) $

- *Query*: $bold(P)(P_(1,3) | "known", b)$. By enumeration we would have to sum over all the $2^12 = 4096$ configurations of the 12 unknown squares, and it grows exponentially with the number of squares. $ bold(P)(P_(1,3) | "known", b) = alpha sum_"unknown" bold(P)(P_(1,3), "unknown", "known", b) $

- *Using Conditional Independence*: The breezes depend only on the squares #underline()[adjacent] to the visited ones. We divide the unknown squares into *fringe* (${P_(2,2), P_(3,1)}$) and *other* (the remaining 10). Given the fringe, the known squares and $P_(1,3)$, the observations are conditionally independent of the other squares: $ bold(P)(b | P_(1,3), "known", "fringe", "other") = bold(P)(b | P_(1,3), "known", "fringe") $

#figure(
  image("asset/artificial-intelligence-55.png", width: 45%),
  caption: [
    Division of the squares
  ],
)

  Now we can move the sum over the other squares inwards: $ & bold(P)(P_(1,3) | "known", b) \ & = alpha sum_"fringe" sum_"other" bold(P)(b | "known", P_(1,3), "fringe") bold(P)(P_(1,3), "known", "fringe", "other") \ & = alpha sum_"fringe" bold(P)(b | "known", P_(1,3), "fringe") sum_"other" bold(P)(P_(1,3)) P("known") P("fringe") P("other") \ & = alpha P("known") bold(P)(P_(1,3)) sum_"fringe" bold(P)(b | "known", P_(1,3), "fringe") P("fringe") sum_"other" P("other") \ & = alpha' bold(P)(P_(1,3)) sum_"fringe" bold(P)(b | "known", P_(1,3), "fringe") P("fringe") $ In the second step we use the independence of the pits. In the last one $sum_"other" P("other") = 1$, and the constant $P("known")$ is included in $alpha'$. #underline()[The other squares have disappeared], and we only have to consider the 4 configurations of the fringe.

- *Result*: The first factor is 1 only for the configurations that explain both breezes.

#figure(
  table(
    columns: (1fr, 1fr, 1.4fr, 1.2fr, 1.2fr),
    inset: 6pt,
    align: horizon,
    fill: (col, row) => if row == 0 { rgb("f0f0f0") } else { none },
    table.header([*$P_(2,2)$*], [*$P_(3,1)$*], [*$P("fringe")$*], [*OK if $p_(1,3)$*], [*OK if $not p_(1,3)$*]),
    [T], [T], [$0.2 dot 0.2 = 0.04$], [YES], [YES],
    [T], [F], [$0.2 dot 0.8 = 0.16$], [YES], [YES],
    [F], [T], [$0.8 dot 0.2 = 0.16$], [YES], [NO],
    [F], [F], [$0.8 dot 0.8 = 0.64$], [NO], [NO],
  ),
  caption: [
    Configurations of the fringe consistent with the observations
  ],
)

$ bold(P)(P_(1,3) | "known", b) & = alpha' (0.2 dot (0.04 + 0.16 + 0.16), quad 0.8 dot (0.04 + 0.16)) \ & = alpha' (0.072, 0.16) approx (0.31, 0.69) $

  With the same procedure $bold(P)(P_(2,2) | "known", b) approx (0.86, 0.14)$, and by symmetry $[3,1]$ has the same probability as $[1,3]$. The agent should therefore #underline()[avoid $[2,2]$]: a single pit there explains both breezes, so it's by far the most dangerous square.

#figure(
  image("asset/artificial-intelligence-56.png", width: 100%),
  caption: [
    Consistent configurations with a pit in $[1,3]$ (left), and without it (right)
  ],
)

#pagebreak()

== Bayesian Networks

A *Bayesian network* is a graphical notation to represent the conditional independences between the variables, and therefore to describe a joint distribution in a *compact* way.

- *Syntax*:
  - A set of *nodes*, one for each variable.

  - A set of directed edges that form an *acyclic* graph. An edge from $X$ to $Y$ intuitively means that $X$ _directly influences_ $Y$.

  - A *conditional distribution* for each node given its parents: $bold(P)(X_i | "Parents"(X_i))$.

- *Conditional Probability Table (CPT)*: In the simplest case the conditional distribution is a table, with the distribution of $X_i$ for each combination of values of the parents.

- #underline()[*EXAMPLE*]: I have a burglar alarm at home, which sometimes is also set off by small earthquakes. My neighbours John and Mary call me at work when they hear it, but John sometimes confuses it with the phone, and Mary often listens to loud music and doesn't hear it. The variables are $"Burglary"$, $"Earthquake"$, $"Alarm"$, $"JohnCalls"$ and $"MaryCalls"$.

#figure(
  image("asset/artificial-intelligence-57.png", width: 65%),
  caption: [
    Bayesian network of the burglary example
  ],
)

  - The network says that John and Mary #underline()[don't perceive] the burglary or the earthquake directly, and that they don't agree with each other before calling. They only depend on the alarm.

  - The reasons why the alarm might not work, or why John might not call, are not in the network. They are *summarized* by the probabilities (laziness and ignorance).

- *Compactness*:
  - The CPT of a boolean variable with $k$ boolean parents has $2^k$ rows, one for each combination of the values of the parents.

  - Each row requires a single number $p$ for $X_i = "true"$, because the one for $X_i = "false"$ is $1 - p$.

  - If each variable has at most $k$ parents, the whole network requires $O(n dot 2^k)$ numbers. It grows *linearly* with $n$, while the joint distribution requires $O(2^n)$.

  - #underline()[*EXAMPLE*]: The burglary network requires $1 + 1 + 4 + 2 + 2 = 10$ numbers instead of $2^5 - 1 = 31$. With $n = 30$ variables and $k = 5$ parents they would be 960 instead of more than a billion.

=== Semantics

- *Global Semantics*: The joint distribution is the product of the local conditional distributions. $ bold(P)(X_1, ..., X_n) = product^n _(i=1) bold(P)(X_i | "Parents"(X_i)) $
  - #underline()[*EXAMPLE*]: The probability that both John and Mary call and the alarm rings, but there is neither a burglary nor an earthquake, is: $ P(j and m and a and not b and not e) & = P(j | a) P(m | a) P(a | not b, not e) P(not b) P(not e) \ & = 0.90 dot 0.70 dot 0.001 dot 0.999 dot 0.998 approx 0.00063 $

  - _Where does it come from?_ If we compare it with the chain rule, with the variables in an order where the parents come before their children, we see that the network assumes: $ bold(P)(X_i | X_1, ..., X_(i-1)) = bold(P)(X_i | "Parents"(X_i)) $ So each variable is conditionally independent of its other predecessors given its parents.

- *Local Semantics*: Each node is conditionally independent of its *non-descendants* given its parents. It's equivalent to the global semantics.

- *Markov Blanket*: The parents, the children, and the other parents of the children of a node. Given its Markov blanket, a node is conditionally independent of #underline()[all] the other nodes in the network.

- *Building a Network*:
  + _Choose the variables and an order $X_1, ..., X_n$._

  + _For each $X_i$ choose as parents the smallest set of previous variables that makes it conditionally independent of the others._

  + _Write the CPT of each variable._

  - The best order goes *from the causes to the effects*. Any order gives a correct network, but with a wrong one (e.g. $"MaryCalls"$ and $"JohnCalls"$ first) there are more edges, and the probabilities are harder to estimate.

=== Exact Inference

- *Inference by Enumeration*: We can use the procedure we already know, but writing the joint distribution as a product of CPTs.
  - #underline()[*EXAMPLE*]: John and Mary both called. What is the probability of a burglary? The hidden variables are $"Earthquake"$ and $"Alarm"$. $ bold(P)(B | j, m) & = alpha sum_e sum_a bold(P)(B) P(e) bold(P)(a | B, e) P(j | a) P(m | a) \ & = alpha bold(P)(B) sum_e P(e) sum_a bold(P)(a | B, e) P(j | a) P(m | a) \ & = alpha (0.00059, 0.00149) approx (0.284, 0.716) $ Even if both of them called, a burglary is still quite unlikely, because it's very rare.

```py
def enumeration_ask(X, e, bn):                      # P(X | e)
  q = {}
  for x in bn.values(X):
    q[x] = enumerate_all(bn.variables, {**e, X: x}, bn)
  return normalize(q)

def enumerate_all(variables, e, bn):                # Parents before children
  if len(variables) == 0:
    return 1.0
  Y, rest = variables[0], variables[1:]
  if Y in e:                                        # Query or evidence variable
    return bn.p(Y, e[Y], e) * enumerate_all(rest, e, bn)
  return sum(bn.p(Y, y, e) * enumerate_all(rest, {**e, Y: y}, bn)
             for y in bn.values(Y))                 # Hidden variable: sum it out
```

- *Variable Elimination*: The enumeration computes the same products many times, for example $P(j | a) P(m | a)$ is computed again for each value of $e$. Variable elimination performs the sums from right to left and #underline()[saves the intermediate results] (called *factors*) to use them again, with the same idea as dynamic programming.

- *Complexity*: It depends on the structure of the network.
  - *Singly Connected Networks (Polytrees)*: Any two nodes are connected by at most one (undirected) path. The time and space cost of variable elimination is $O(d^k n)$, so it's #underline()[linear] in the size of the network. The burglary network is of this type.

  - *Multiply Connected Networks*: There can be more paths between two nodes. In this case exact inference is *NP-hard*, because it can be used to solve *3SAT*. It's actually equivalent to #underline()[counting] the models of a 3SAT formula, which is a *\#P-complete* problem.

    - #underline()[*EXAMPLE*]: Let's consider the formula $ (A or B or C) and (C or D or not A) and (B or C or not D) $ We build a network where the symbols are nodes without parents with probability $0.5$, each clause is a node whose parents are its symbols, and a final node is the AND of the clauses. Each of the $2^4 = 16$ assignments has probability $1 \/ 16$, so: $ P("AND" = "true") = frac("number of models", 16) = frac(11, 16) $ The formula is satisfiable if and only if this probability is greater than 0.

#figure(
  image("asset/artificial-intelligence-58.png", width: 70%),
  caption: [
    Reduction of a 3SAT formula to a Bayesian network
  ],
)

=== Approximate Inference by Stochastic Simulation

When exact inference is too expensive, we can *estimate* the probabilities with random samples.

- *Basic Idea*:
  + _Draw $N$ samples from a sampling distribution $S$._

  + _Compute an approximate posterior probability $hat(P)$, usually as a frequency._

  + _Show that it converges to the true probability $P$ when $N$ grows._

- *Sampling from an Empty Network*: It's the case without evidence. We visit the nodes from the parents to the children and we sample each variable from its CPT, given the values already chosen for its parents. $ hat(P)(x_1, ..., x_n) = frac("number of samples equal to" x_1\, ...\, x_n, N) --> P(x_1, ..., x_n) $

```py
def prior_sample(bn):
  event = {}
  for X in bn.variables:                            # Parents before children
    event[X] = random_choice(bn.distribution(X, event))
  return event
```

- *Rejection Sampling*: To estimate $bold(P)(X | e)$ we generate samples as before, we #underline()[reject] those that disagree with the evidence, and we count the values of $X$ in the remaining ones.
  - *Problem*: If the evidence is unlikely almost all the samples are rejected. In the burglary network $P(j, m) approx 0.002$, so we would use only 2 samples out of 1000. The fraction of accepted samples decreases exponentially with the number of evidence variables.

- *Likelihood Weighting*: We don't reject any sample. The evidence variables are #underline()[fixed] to their observed values, and only the others are sampled. Each sample has a *weight* that says how well it explains the evidence. $ w = product_(E_i in E) P(e_i | "Parents"(E_i)) $ Then $hat(bold(P))(X | e)$ is computed by summing the weights instead of counting the samples.

```py
def likelihood_weighting(X, e, bn, N):
  W = {x: 0 for x in bn.values(X)}
  for _ in range(N):
    event, w = dict(e), 1.0
    for Y in bn.variables:                          # Parents before children
      if Y in e:
        w *= bn.p(Y, e[Y], event)                   # Evidence: update the weight
      else:
        event[Y] = random_choice(bn.distribution(Y, event))
    W[event[X]] += w
  return normalize(W)
```

  - *Problem*: The variables are sampled without looking at the evidence of their descendants. With a lot of evidence, most of the samples have a very small weight and only a few of them really count.

- *Markov Chain Monte Carlo (MCMC)*: Instead of generating each sample from scratch, we #underline()[modify the previous one] at random. The sequence of samples is a stochastic process (Markov chain) whose *stationary distribution* is the true posterior $bold(P)(X | e)$: in the long run, the fraction of time spent in each state is equal to its posterior probability.
  - *Gibbs Sampling*: It's the simplest version.
    + _Start from a random state, with the evidence variables fixed._

    + _Choose a non-evidence variable and sample it again given the current values of its Markov blanket._ $ P(x | "MarkovBlanket"(X)) = alpha P(x | "Parents"(X)) product_(Y in "Children"(X)) P(y | "Parents"(Y)) $

    + _Count the new state as a sample and repeat._

  - *Problem*: The first samples depend on the initial state so they are usually discarded, and it's hard to know if the chain has converged.

#figure(
  table(
    columns: (1fr, 1.5fr, 1.5fr),
    inset: 6pt,
    align: horizon,
    fill: (col, row) => if row == 0 or col == 0 { rgb("f0f0f0") } else { none },
    table.header([*Method*], [*How it uses the evidence*], [*Limit*]),
    [*Empty Network*], [It doesn't], [Only for the prior probabilities],
    [*Rejection Sampling*], [Discards the samples that disagree with it], [Useless if the evidence is unlikely],
    [*Likelihood Weighting*], [Fixes it and weights the samples], [Few samples count if there is a lot of evidence],
    [*MCMC*], [Fixes it and moves between the states consistent with it], [Convergence can be slow and hard to verify],
  ),
  caption: [
    Approximate inference methods
  ],
)

#pagebreak()

== Neural Networks

Until now the knowledge of the agent was given by the designer. A *learning agent* instead improves its performance with #underline()[experience]. We can distinguish three types of learning, depending on the feedback that the agent receives:

- *Supervised Learning*: Each example comes with the correct answer (*target*).

- *Unsupervised Learning*: There are no answers, the agent looks for a structure in the data.

- *Reinforcement Learning*: The agent acts in the environment and receives only *rewards* and punishments.

We start with neural networks, which are mainly trained with supervised learning.

=== Artificial Neural Networks (ANN)

They are inspired by the human brain:

- It has more than $10^10$ neurons, and each one has between $10^4$ and $10^5$ connections.

- The response time of a neuron is about $0.001$ seconds, which is very slow compared to a computer. However, a human recognizes the content of a scene in about $0.1$ seconds.

- In this time no more than $0.1 \/ 0.001 = 100$ calculations can be done in series, so the brain must rely on *massive parallel computing*.

An *Artificial Neural Network* is a system of interconnected units that compute #underline()[non-linear] numerical functions:

- *Input Units*: They represent the input variables.

- *Output Units*: They represent the output variables.

- *Hidden Units* (if present): Internal variables that, after learning, encode the correlations between the input and the desired output.

- *Weights*: Each connection has an adjustable weight. #underline()[Learning means finding good values for the weights].

Each unit computes a weighted sum of its inputs and then applies an *activation function*. The bias $w_0$ is treated as the weight of a fixed input $x_0 = 1$. $ "net" = sum^n _(i=0) w_i x_i quad quad quad o = sigma("net") $

- *Hard-Threshold Unit (Perceptron)*: $o = "sign"("net")$. It's not differentiable, so we can't use gradient descent.

- *Sigmoidal Unit*: It's a "smooth" version of the threshold, and it's differentiable. $ sigma("net") = frac(1, 1 + e^(-"net")) in (0,1) quad quad quad sigma'("net") = sigma("net")(1 - sigma("net")) $

#figure(
  image("asset/artificial-intelligence-59.png", width: 100%),
  caption: [
    Hard-threshold unit (left) and sigmoidal unit (right)
  ],
)

- *Feed-Forward Network*: The units are organized in layers, and the signal goes only from the input to the output, without cycles.

#figure(
  image("asset/artificial-intelligence-60.png", width: 65%),
  caption: [
    Feed-forward network with one hidden layer
  ],
)

=== Decision Surfaces

- *Without Hidden Units*: A single unit divides the space with a *hyperplane* ($w dot x = 0$), so it can only learn *linearly separable* functions.
  - #underline()[*EXAMPLE*]: The *XOR* function is $+1$ if exactly one of the two inputs is 1. There is no line that separates the positive points $(0,1)$ and $(1,0)$ from the negative ones $(0,0)$ and $(1,1)$.

- *With a Hidden Layer*: The network can represent non-linear boundaries, even with separate regions or holes.
  - #underline()[*EXAMPLE*]: XOR can be computed with two hidden units, one for OR and one for AND: XOR is true when OR is true and AND is false. In the new space $(y_1, y_2)$ the points are linearly separable.

#figure(
  table(
    columns: (1fr, 1fr, 1.3fr, 1.3fr, 1.5fr),
    inset: 6pt,
    align: horizon,
    fill: (col, row) => if row == 0 { rgb("f0f0f0") } else { none },
    table.header([*$x_1$*], [*$x_2$*], [*$y_1$ (OR)*], [*$y_2$ (AND)*], [*$y_1 and not y_2$ (XOR)*]),
    [0], [0], [0], [0], [0],
    [0], [1], [1], [0], [1],
    [1], [0], [1], [0], [1],
    [1], [1], [1], [1], [0],
  ),
  caption: [
    XOR with two hidden units
  ],
)

#figure(
  image("asset/artificial-intelligence-61.png", width: 75%),
  caption: [
    XOR function (left), and decision surfaces without and with a hidden layer (right)
  ],
)

=== Backpropagation

- *Notation*: We consider a network with one hidden layer and sigmoidal units.
  - $x = (x_1, ..., x_d)$ is the input ($d + 1$ values if we include the bias).

  - $y = (y_1, ..., y_(N_H))$ is the output of the $N_H$ hidden units.

  - $z = (z_1, ..., z_c)$ is the output of the network, and $t = (t_1, ..., t_c)$ the target.

  - $w_(j i)$ is the weight from the input $i$ to the hidden unit $j$, and $w_(k j)$ from the hidden unit $j$ to the output $k$. The first index is always the #underline()[destination].

- *Error Function*: The squared error, averaged over the outputs and the $N_"Tr"$ training examples. $ E[w] = frac(1, 2 c N_"Tr") sum_((x^((p)), t^((p))) in "Tr") sum^c _(k=1) (t_k^((p)) - z_k (x^((p))))^2 $

As we have already seen, *gradient descent* minimizes a function by moving in the direction opposite to the gradient. The problem is computing the gradient for the hidden units, because we don't know what their correct output should be. *Backpropagation* solves it in two phases:

- *Forward Phase*: The input is propagated from the input layer to the output one, computing the output of all the units.

- *Backward Phase*: The error is propagated from the output layer back to the input one. The error of a hidden unit is obtained from the errors of the units it's connected to, #underline()[weighted by the connections].

#figure(
  grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    align: horizon,
    image("asset/artificial-intelligence-62.png", width: 100%),
    image("asset/artificial-intelligence-63.png", width: 80%),
  ),
  caption: [
    Forward phase (left) and backward phase (right)
  ],
)

- *Algorithm (Stochastic Version)*:
  + _Initialize all the weights to small random values._

  + _Until the stop condition is satisfied, for each example $(x, t)$:_
    + _Feed $x$ to the network and compute $y$ and $z$._

    + _For each output unit $k$:_ $ delta_k = z_k (1 - z_k) (t_k - z_k) $

    + _For each hidden unit $j$:_ $ delta_j = y_j (1 - y_j) sum^c _(k=1) w_(k j) delta_k $

    + _Update all the weights with learning rate $eta$:_ $ w_(k j) <- w_(k j) + eta delta_k y_j quad quad quad w_(j i) <- w_(j i) + eta delta_j x_i $

- _Where do these formulas come from?_ For a single example the error is $E = frac(1,2) sum_k (t_k - z_k)^2$ (the constants are absorbed by $eta$), and $delta = - (partial E) \/ (partial "net")$. With the chain rule:
  - For an output unit: $ delta_k = - frac(partial E, partial z_k) frac(partial z_k, partial "net"_k) = (t_k - z_k) space sigma'("net"_k) = (t_k - z_k) z_k (1 - z_k) $

  - A hidden unit influences the error through #underline()[all] the output units: $ delta_j = sum^c _(k=1) (- frac(partial E, partial "net"_k)) frac(partial "net"_k, partial y_j) frac(partial y_j, partial "net"_j) = sum^c _(k=1) delta_k w_(k j) y_j (1 - y_j) $

  - The gradient with respect to a weight is $- (partial E) \/ (partial w) = delta dot ("input of the connection")$.

- #underline()[*EXAMPLE*]: A network with 1 input, 1 hidden unit and 1 output, without biases. Let $x = 1$, $t = 1$, $w_(j i) = 0.5$, $w_(k j) = 1$ and $eta = 1$.
  - _Forward_: $y = sigma(0.5) = 0.622$ and $z = sigma(0.622) = 0.651$.

  - _Backward_: $delta_k = 0.651 dot 0.349 dot 0.349 = 0.079$ and $delta_j = 0.622 dot 0.378 dot 1 dot 0.079 = 0.019$.

  - _Update_: $w_(k j) = 1 + 0.079 dot 0.622 = 1.049$ and $w_(j i) = 0.5 + 0.019 dot 1 = 0.519$.

  - With the new weights $z = 0.659$, closer to the target.

```py
def backpropagation(X, T, n_hidden, eta=0.5, epochs=5000):
  X = np.c_[np.ones(len(X)), X]                     # Bias x_0 = 1
  W1 = np.random.uniform(-0.5, 0.5, (n_hidden, X.shape[1]))
  W2 = np.random.uniform(-0.5, 0.5, (T.shape[1], n_hidden + 1))

  for _ in range(epochs):
    for x, t in zip(X, T):
      y = np.r_[1, sigmoid(W1 @ x)]                 # Forward phase
      z = sigmoid(W2 @ y)
      delta_k = z * (1 - z) * (t - z)               # Backward phase
      delta_j = (y * (1 - y) * (W2.T @ delta_k))[1:]
      W2 += eta * np.outer(delta_k, y)              # Update
      W1 += eta * np.outer(delta_j, x)
  return W1, W2
```

- #underline()[*NOTE*]: The error function is #underline()[not convex]. Even with a very small network its surface has flat regions, narrow valleys and local minima. These are the same traps of hill-climbing: the result depends on the initial weights, and in the flat regions the gradient is almost 0 so the learning is very slow.

#figure(
  image("asset/artificial-intelligence-64.png", width: 75%),
  caption: [
    Error surface of a network with one hidden unit
  ],
)

=== Deep Learning

*Deep networks* are neural networks with many hidden layers. Each layer builds more abstract features from those of the previous one: in an image the first layer detects the edges, the second one corners and contours, the third one parts of objects, and the last one recognizes the object.

#figure(
  image("asset/artificial-intelligence-65.png", width: 50%),
  caption: [
    Hierarchy of features learned by a deep network
  ],
)

- *Representation Learning*: The main difference between the various approaches is _which parts are designed by hand and which are learned_.

#figure(
  table(
    columns: (1.3fr, 1.5fr, 1.6fr),
    inset: 6pt,
    align: horizon,
    fill: (col, row) => if row == 0 or col == 0 { rgb("f0f0f0") } else { none },
    table.header([*Approach*], [*Designed by Hand*], [*Learned from Data*]),
    [*Rule-Based Systems*], [The whole program], [Nothing],
    [*Classic Machine Learning*], [The features], [The mapping from the features to the output],
    [*Representation Learning*], [Nothing], [The features and the mapping],
    [*Deep Learning*], [Nothing], [Simple features, more and more abstract features, and the mapping],
  ),
  caption: [
    From rule-based systems to deep learning
  ],
)

#figure(
  image("asset/artificial-intelligence-66.png", width: 70%),
  caption: [
    Comparison between the approaches, where the gray blocks are learned from data
  ],
)

- _Why do we need depth?_
  - *Insufficient depth can hurt*: Some functions can be represented compactly with many layers, but would need a huge number of units with only a few.

  - The brain has a deep architecture, and the cognitive processes also seem organized on different levels of abstraction.

  - *Results*: On the ImageNet dataset (images divided into 1000 classes) the error went from $28.2%$ to $3.5%$ as the shallow models were replaced by networks with 8 and then up to 152 layers. The human error is about $5%$. The error is *top-5*, meaning that a prediction is wrong only if the correct class is not among the 5 most probable ones.

#figure(
  image("asset/artificial-intelligence-67.png", width: 80%),
  caption: [
    Error on ImageNet (bars) and depth of the networks (line)
  ],
)

- _What made it possible?_ Training many layers is hard, for example because with sigmoidal units the derivative is at most $0.25$: the error is multiplied by a small number at each layer, and it almost vanishes before reaching the first ones (*vanishing gradient*).
  - *New Types of Units*: Such as *ReLU* ($max(0, "net")$), whose derivative is 1 when the unit is active.

  - *Dropout*: Some units are turned off at random during the training, so the network can't rely too much on any of them. It reduces the overfitting.

  - *Batch Normalization*: Normalizes the values inside the network, making the training faster and more stable.

  - *Specific Architectures*: Such as deep convolutional networks for images, and probabilistic models.

  - *Pre-training*: The network starts from weights already trained on another task. Originally the layers were trained one at a time with unsupervised learning, using *autoencoders* (networks that learn to reconstruct their own input).

  - *Computational Tools*: The network is described as a *computational graph* of simple operations, and the gradients are computed automatically.

  - *Hardware*: Brute force training with GPUs and other accelerators, on very large datasets.

#pagebreak()

== Reinforcement Learning

In *Reinforcement Learning (RL)* an agent learns _what to do_ by interacting with the environment. At each step it observes the state, chooses an action, and receives a reward.

#figure(
  image("asset/artificial-intelligence-68.png", width: 55%),
  caption: [
    Interaction between the agent and the environment
  ],
)

- *Goal*: Learning to choose the actions that maximize the *discounted cumulative reward*: $ r_0 + gamma r_1 + gamma^2 r_2 + ... quad quad quad 0 <= gamma < 1 $
  - *Discount Factor $gamma$*: It says how much the future rewards count. With $gamma = 0$ the agent only considers the immediate reward, while with $gamma$ close to 1 it becomes far-sighted. It also guarantees that the sum is finite, even with infinite steps.

- _What makes it difficult?_
  - *Delayed Reward*: The reward can arrive long after the action that caused it. In chess we only know at the end if we won, so which move was the good one? (*credit assignment problem*)

  - *Exploration*: The agent has to try new actions to discover the best ones, and its own actions decide which examples it sees.

- *Difference from Supervised Learning*: We want to learn a function $S -> A$, but nobody gives us examples of the correct action $(s, a)$. We only have examples of the form $((s, a), r)$, that say #underline()[how good] the chosen action was and not which one was the best.

=== Markov Decision Process (MDP)

It's the formal model of the environment:

- A finite set of states $S$ and a set of actions $A$.

- At each discrete time $t$ the agent observes the state $s_t in S$ and chooses an action $a_t in A$ among those possible in $s_t$.

- It receives an immediate reward $r_t = r(s_t, a_t)$, that can be positive, negative or neutral (0).

- The state changes to $s_(t+1) = delta(s_t, a_t)$.

- *Markov Assumption*: $r_t$ and $s_(t+1)$ depend #underline()[only] on the current state and action, and not on the previous history.

- #underline()[*NOTE*]: The functions $delta$ and $r$ can be nondeterministic, and the agent doesn't necessarily know them. This is the difference from the search problems we have already seen, where the model of the environment was given.

=== Policy and Value Function

- *Policy $pi: S -> A$*: It says which action to choose in each state. It's what the agent has to learn.

- *Value Function*: For now let's consider a deterministic environment. The value of a state is the discounted reward obtained by starting from it and following the policy $pi$. $ V^pi (s) = r_t + gamma r_(t+1) + gamma^2 r_(t+2) + ... = sum^infinity _(i=0) gamma^i r_(t+i) $

- *Optimal Policy*: The policy that maximizes the value of #underline()[every] state. Its value function is written $V^*$. $ pi^* = arg max_pi V^pi (s) quad (forall s) $

- _What should the agent learn?_ We could try to learn $V^*$, and then choose the best action by looking one step ahead: $ pi^* (s) = arg max_a [r(s,a) + gamma V^* (delta(s,a))] $
  - *Problem*: This works only if the agent #underline()[knows] $delta$ and $r$, because it has to predict the effects of each action. If it doesn't know them, $V^*$ is not enough to choose.

- *Q Function*: The solution is to learn directly the value of the #underline()[pairs] state-action: the reward obtained by executing $a$ in $s$ and then acting optimally. $ Q(s,a) = r(s,a) + gamma V^* (delta(s,a)) $ Now the choice of the action doesn't require $delta$ or $r$: $ pi^* (s) = arg max_a Q(s,a) $

- #underline()[*EXAMPLE*]: In a grid of 6 squares, the action that enters the goal $G$ has reward 100 and all the others 0. When the agent reaches $G$ it stays there. With $gamma = 0.9$:
  - From the squares next to $G$: $V^* = 100$.

  - From a square at distance 2: $V^* = 0 + 0.9 dot 100 = 90$.

  - From the square at distance 3: $V^* = 0 + 0.9 dot 0 + 0.9^2 dot 100 = 81$.

  - The $Q$ value of an action that goes away from the goal is lower. For example, going down from the top left square leads to the one with value 81, so $Q = 0 + 0.9 dot 81 = 72.9$ (72 in the figure).

#figure(
  image("asset/artificial-intelligence-69.png", width: 44%),
  caption: [
    Immediate rewards, $Q$ values, $V^*$ values and one of the optimal policies
  ],
)

=== Q-Learning

$Q$ and $V^*$ are closely related, because the value of a state is the value of its best action: $ V^* (s) = max_(a') Q(s, a') $ So we can write $Q$ #underline()[recursively], without $V^*$: $ Q(s_t, a_t) = r(s_t, a_t) + gamma max_(a') Q(s_(t+1), a') $

The agent keeps a table $hat(Q)$ with its current approximation of $Q$, and uses this equation as an *update rule*. After executing $a$ in $s$, it observes the reward $r$ and the new state $s'$: $ hat(Q)(s,a) <- r + gamma max_(a') hat(Q)(s', a') $

- *How it works* (deterministic environment):
  - _Initialize $hat(Q)(s,a) = 0$ for each $s$ and $a$._

  - _Observe the current state $s$ and repeat forever:_
    - _Select an action $a$ and execute it._

    - _Receive the reward $r$ and observe the new state $s'$._

    - _Update $hat(Q)(s,a) <- r + gamma max_(a') hat(Q)(s', a')$._

    - _Set $s <- s'$._

```py
def q_learning(env, gamma=0.9, epsilon=0.1, episodes=1000):
  Q = defaultdict(float)                            # Q[s, a], initially 0
  for _ in range(episodes):
    s = env.reset()
    while not env.is_terminal(s):
      if random.random() < epsilon:                 # Exploration
        a = random.choice(env.actions(s))
      else:                                         # Exploitation
        best = max(Q[s, b] for b in env.actions(s))
        a = random.choice([b for b in env.actions(s) if Q[s, b] == best])
      r, s1 = env.step(s, a)
      Q[s, a] = r + gamma * max((Q[s1, b] for b in env.actions(s1)), default=0)
      s = s1
  return Q
```

- #underline()[*EXAMPLE*]: The robot is in $s_1$ and moves right to $s_2$, with reward 0. The current estimates for the actions in $s_2$ are 63, 81 and 100. $ hat(Q)(s_1, a_"right") <- 0 + 0.9 dot max{63, 81, 100} = 90 $ The old value 72 is replaced by 90.

#figure(
  image("asset/artificial-intelligence-70.png", width: 85%),
  caption: [
    Update of a $hat(Q)$ value
  ],
)

- _How does the information spread?_ At the beginning all the values are 0, so nothing changes until the agent reaches the goal for the first time, and only the #underline()[last] action gets the value 100. In the next episode the action before it gets 90, then 81 and so on: the reward propagates *backwards*, one step at a time.

- *Properties*: If the rewards are non-negative and the initial values are 0, the estimates never decrease and never exceed the true values: $ hat(Q)_(n+1) (s,a) >= hat(Q)_n (s,a) quad quad quad 0 <= hat(Q)_n (s,a) <= Q(s,a) quad quad quad forall s, a, n $

=== Exploration and Exploitation

_How should the agent select the action?_ There are two opposite strategies:

- *Exploitation*: Choose $arg max_a hat(Q)(s,a)$, the best action according to what it knows. If it does only this, it can get stuck on the first acceptable solution and never discover the better ones.

- *Exploration*: Choose a random action, to get new information. If it does only this, it never uses what it has learned.

We need a compromise between the two:

- *$epsilon$-Greedy*: With probability $epsilon$ choose a random action, otherwise the best one.

- *Probabilistic Choice*: The actions with a higher $hat(Q)$ are more probable, but all of them have a non-zero probability. $ P(a | s) = frac(e^(hat(Q)(s,a) \/ T), sum_(a') e^(hat(Q)(s,a') \/ T)) $ As in *Simulated Annealing*, a high temperature $T$ favors exploration and a low one exploitation.

Usually we explore a lot at the beginning, and then less and less.

=== Convergence of Q-Learning

- *Theorem*: In a deterministic environment with limited rewards, if each pair $(s,a)$ is visited #underline()[infinitely often], then $hat(Q)$ converges to $Q$.

  - *Proof*: Let $hat(Q)_n$ be the table after $n$ updates, and $Delta_n$ its maximum error: $ Delta_n = max_(s,a) |hat(Q)_n (s,a) - Q(s,a)| $ For any entry updated at the iteration $n+1$, the new error is: $ |hat(Q)_(n+1) (s,a) - Q(s,a)| & = |(r + gamma max_(a') hat(Q)_n (s',a')) - (r + gamma max_(a') Q(s',a'))| \ & = gamma |max_(a') hat(Q)_n (s',a') - max_(a') Q(s',a')| \ & <= gamma max_(a') |hat(Q)_n (s',a') - Q(s',a')| \ & <= gamma max_(s'',a') |hat(Q)_n (s'',a') - Q(s'',a')| = gamma Delta_n $ The third step uses the general fact that $ |max_a f_1 (a) - max_a f_2 (a)| <= max_a |f_1 (a) - f_2 (a)| $
    So every updated entry has an error of at most $gamma Delta_n$. Let's call *full interval* an interval in which each pair $(s,a)$ is visited at least once. After a full interval all the entries have been updated, so the maximum error is reduced at least by a factor $gamma$. After $k$ full intervals the error is at most $gamma^k Delta_0$, which tends to 0 because $gamma < 1$ and $Delta_0$ is finite.
#align(right)[$square.filled$]

- #underline()[*NOTE*]: The theorem doesn't say anything about the order in which the actions are chosen. The agent can learn the optimal policy even while it's following a different one, as long as it keeps visiting all the pairs.

=== Nondeterministic Case

If the reward and the next state are random, we redefine $V$ and $Q$ with the *expected values*: $ V^pi (s) = EE[sum^infinity _(i=0) gamma^i r_(t+i)] $ $ Q(s,a) = EE[r(s,a) + gamma V^* (delta(s,a))] = EE[r(s,a)] + gamma sum_(s') P(s' | s,a) max_(a') Q(s',a') $

- *Problem*: The previous update rule would never converge. Even if $hat(Q)$ was already correct, each new random result would replace the value and change it.

- *Solution*: We compute a *weighted average* between the old value and the new one. $ hat(Q)_n (s,a) <- (1 - alpha_n) hat(Q)_(n-1) (s,a) + alpha_n [r + gamma max_(a') hat(Q)_(n-1) (s',a')] $ $ alpha_n = frac(1, 1 + "visits"_n (s,a)) $ where $"visits"_n (s,a)$ is the number of times the pair has been visited. The more visits, the smaller the changes, so the random oscillations are averaged out. With $alpha_n = 1$ we have the deterministic rule again.

- Under specific conditions we can still prove that $hat(Q)$ converges to $Q$, but it can require a lot of iterations.

=== Temporal Difference Learning

Q-Learning reduces the difference between two *successive* estimates of $Q$. It looks only one step ahead, and then it trusts the table: $ Q^((1)) (s_t, a_t) = r_t + gamma max_a hat(Q)(s_(t+1), a) $

_Why don't we look two steps ahead, or $n$?_ $ Q^((2)) (s_t, a_t) & = r_t + gamma r_(t+1) + gamma^2 max_a hat(Q)(s_(t+2), a) \ Q^((n)) (s_t, a_t) & = r_t + gamma r_(t+1) + ... + gamma^(n-1) r_(t+n-1) + gamma^n max_a hat(Q)(s_(t+n), a) $ With a larger $n$ we use more real rewards and we rely less on the estimates.

- *TD($lambda$)*: It blends all these estimates, with a parameter $0 <= lambda <= 1$ that gives less and less weight to the longer ones. $ Q^lambda (s_t, a_t) = (1 - lambda) [Q^((1)) (s_t, a_t) + lambda Q^((2)) (s_t, a_t) + lambda^2 Q^((3)) (s_t, a_t) + ...] $ The factor $(1 - lambda)$ makes the weights sum to 1. It can also be written recursively: $ Q^lambda (s_t, a_t) = r_t + gamma [(1 - lambda) max_a hat(Q)(s_(t+1), a) + lambda Q^lambda (s_(t+1), a_(t+1))] $
  - With $lambda = 0$ we have the estimate of Q-Learning.

  - With $lambda = 1$ we only use the observed rewards, and not the estimates $hat(Q)$.

- *Properties*:
  - It sometimes converges faster than Q-Learning, because a reward immediately updates all the actions that led to it, and not only the last one.

  - For learning $V^*$ it converges for any $0 <= lambda <= 1$.

- *Generalization*: The table has two problems: with many states it's too big, and it says nothing about the states never visited. We can replace it with a *neural network* that receives the state and approximates $hat(Q)$, generalizing to similar states. With a deep network we talk about *Deep Reinforcement Learning*. In this case the convergence is no longer guaranteed.

#pagebreak()

== Constraint Satisfaction Problems (CSP)

In the search problems we have seen so far the state is a "black box": the algorithms can only ask if it's a goal, evaluate it, and generate its successors. In a *Constraint Satisfaction Problem* the state has instead an #underline()[internal structure], that is the same for all the problems:

- *Variables*: $X_1, ..., X_n$.

- *Domains*: Each variable $X_i$ has a set $D_i$ of possible values.

- *Constraints*: Each one specifies the combinations of values allowed for a subset of the variables.

A state is an *assignment* of values to some or all of the variables:

- *Consistent Assignment*: It doesn't violate any constraint.

- *Complete Assignment*: All the variables have a value.

- *Solution*: An assignment that is both complete and consistent.

- _What do we gain?_ It's a simple example of a formal representation language, and it allows us to use *general-purpose* algorithms and heuristics that are more powerful than the standard ones. We don't have to invent a different heuristic for each problem, because they all come from the structure of the constraints.

=== Example: Map Coloring

We have to color the map of Australia with three colors, so that adjacent regions have different colors.

- *Variables*: $"WA", "NT", "Q", "NSW", "V", "SA", "T"$.

- *Domains*: $D_i = {"red", "green", "blue"}$.

- *Constraints*: One for each pair of adjacent regions, for example $"WA" != "NT"$. If the language doesn't allow this notation we can list the allowed pairs: $ ("WA", "NT") in {("red", "green"), ("red", "blue"), ("green", "red"), ("green", "blue"), ...} $

- *Solution*: There are 18 of them, one is: $ {"WA" = "red", "NT" = "green", "Q" = "red", "NSW" = "green", "V" = "red", "SA" = "blue", "T" = "green"} $

- *Constraint Graph*: When each constraint involves at most two variables (*binary CSP*) we can represent the problem with a graph, where the nodes are the variables and the edges are the constraints. The algorithms use its structure to speed up the search. For example Tasmania ($"T"$) isn't connected to anything, so it's an *independent subproblem*.

#figure(
  grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    align: horizon,
    image("asset/artificial-intelligence-71.png", width: 90%),
    image("asset/artificial-intelligence-72.png", width: 80%),
  ),
  caption: [
    A solution of the map coloring problem (left) and its constraint graph (right)
  ],
)

=== Types of CSPs and Constraints

- *Discrete Variables*:
  - *Finite Domains*: With $n$ variables and domains of size $d$ there are $O(d^n)$ complete assignments. They include the boolean CSPs, such as the boolean satisfiability problem (SAT), which is *NP-complete*.

  - *Infinite Domains* (integers, strings, ...): For example in job scheduling the variables are the start days of each job. We can't list all the allowed combinations, so we need a *constraint language*, like $"StartJob"_1 + 5 <= "StartJob"_3$. The problems with linear constraints can be solved, while those with nonlinear constraints are undecidable in general.

- *Continuous Variables*: For example the start and end times of the observations of a telescope. With linear constraints they can be solved in polynomial time with *Linear Programming*.

#figure(
  table(
    columns: (1.1fr, 1.5fr, 1.7fr),
    inset: 6pt,
    align: horizon,
    fill: (col, row) => if row == 0 or col == 0 { rgb("f0f0f0") } else { none },
    table.header([*Constraint*], [*Involves*], [*Example*]),
    [*Unary*], [A single variable], [$"SA" != "green"$],
    [*Binary*], [Pairs of variables], [$"SA" != "WA"$],
    [*Higher-Order*], [3 or more variables], [The columns of a cryptarithmetic puzzle],
    [*Preference (Soft)*], [Any number of variables, it can be violated by paying a cost], [Red is better than green],
  ),
  caption: [
    Types of constraints
  ],
)

With the preferences the problem becomes a *constrained optimization problem*: among all the solutions we look for the one with the lowest cost.

- #underline()[*EXAMPLE (Cryptarithmetic)*]: We have to assign a different digit to each letter, so that the sum $"TWO" + "TWO" = "FOUR"$ is correct.
  - *Variables*: The letters $F, T, U, W, R, O$ and the carries $X_1, X_2, X_3$ of the three columns.

  - *Domains*: ${0, ..., 9}$ for the letters and ${0, 1}$ for the carries.

  - *Constraints*: $"alldiff"(F, T, U, W, R, O)$, no number starts with zero ($T != 0$ and $F != 0$), and the sum of each column: $ O + O & = R + 10 dot X_1 \ X_1 + W + W & = U + 10 dot X_2 \ X_2 + T + T & = O + 10 dot X_3 \ X_3 & = F $

  - A solution is $734 + 734 = 1468$.

#figure(
  image("asset/artificial-intelligence-73.png", width: 65%),
  caption: [
    Cryptarithmetic puzzle and its constraint hypergraph, where the squares are the constraints and $C_i$ are the carries $X_i$
  ],
)

- *Real-World CSPs*: Assignment problems (who teaches which class), timetabling (when and where), hardware configuration, spreadsheets, transportation and factory scheduling, floorplanning. Many of them involve real-valued variables.

=== Backtracking Search

- *Standard Formulation*: Let's start with a naive approach, treating the CSP as a normal search problem.
  - _Initial State_: The empty assignment ${}$.

  - _Successor Function_: Assign a value to an unassigned variable, without conflicts with the current assignment. If there are no legal values it fails.

  - _Goal Test_: The assignment is complete.

  This formulation is the same for all the CSPs, and every solution is at depth $n$, so we can use Depth First Search without the risk of infinite paths.

  - *Problem*: At depth $l$ we can choose any of the $n - l$ remaining variables and any of the $d$ values, so $b = (n - l) d$ and the tree has $n! dot d^n$ leaves, even if the complete assignments are only $d^n$!

- *Backtracking Search*: The assignments are *commutative*: $["WA" = "red" "then" "NT" = "green"]$ is the same as $["NT" = "green" "then" "WA" = "red"]$. So in each node we can consider #underline()[a single variable], and try only its values. Now $b = d$ and the leaves are $d^n$.
  - In the map example they go from $7! dot 3^7 approx 11$ million to $3^7 = 2187$.

  - It's a Depth First Search that assigns one variable at a time and goes back when a variable has no legal values left.

  - It's the basic uninformed algorithm for CSPs, and it can solve the $n$-queens problem for $n approx 25$.

```py
def backtracking_search(csp):
  return backtrack(csp, {})

def backtrack(csp, assignment):
  if len(assignment) == len(csp.variables):
    return assignment
  var = select_unassigned_variable(csp, assignment)
  for value in order_domain_values(csp, var, assignment):
    if csp.is_consistent(var, value, assignment):
      assignment[var] = value
      removed = inference(csp, var, assignment)     # e.g. forward checking
      if removed is not None:                       # None: a domain is empty
        result = backtrack(csp, assignment)
        if result is not None:
          return result
        csp.restore(removed)                        # Undo the inferences
      del assignment[var]                           # Undo the assignment
  return None
```

#figure(
  image("asset/artificial-intelligence-74.png", width: 60%),
  caption: [
    Backtracking example
  ],
)

The efficiency depends on four questions, that don't require any knowledge of the specific problem:

+ _Which variable should be assigned next?_

+ _In what order should its values be tried?_

+ _Can we detect inevitable failures early?_

+ _Can we take advantage of the structure of the problem?_

=== Heuristics for Variables and Values

- *Most Constrained Variable (Minimum Remaining Values)*: Choose the variable with the #underline()[fewest legal values].
  - If a variable has no legal values left we find out immediately, without wasting time on the others. If it has only one, we have to assign it anyway.

#figure(
  image("asset/artificial-intelligence-75.png", width: 65%),
  caption: [
    Most constrained variable: after WA and NT, SA has only one legal value
  ],
)

- *Most Constraining Variable (Degree Heuristic)*: Choose the variable with the #underline()[most constraints on the remaining variables]. It's used to break the ties of the previous heuristic, for example at the beginning, when all the variables have the same number of values.
  - #underline()[*EXAMPLE*]: The first variable to assign is $"SA"$, which is connected to 5 regions.

#figure(
  image("asset/artificial-intelligence-76.png", width: 65%),
  caption: [
    Most constraining variable: we start from SA
  ],
)

- *Least Constraining Value*: Once the variable is chosen, try first the value that #underline()[rules out the fewest values] of the remaining variables.
  - #underline()[*EXAMPLE*]: With $"WA" = "red"$ and $"NT" = "green"$, for $"Q"$ it's better to try red, which leaves one value for $"SA"$, than blue, which leaves none.

#figure(
  image("asset/artificial-intelligence-77.png", width: 60%),
  caption: [
    Least constraining value: the two alternatives for Q
  ],
)

- _Why do we choose the most difficult variable but the easiest value?_ All the variables have to be assigned sooner or later, so it's better to find the failures #underline()[as soon as possible] and cut large parts of the tree. For the values instead we only need one that works, so it's better to try first the one that is most likely to lead to a solution.

- Combining these heuristics makes even the 1000-queens problem feasible.

=== Forward Checking

*Idea*: Keep track of the legal values of the unassigned variables. When we assign a variable, we remove the incompatible values from the domains of the variables connected to it. If a domain becomes empty, we go back immediately.

- #underline()[*EXAMPLE*]: The table shows the domains (R, G, B) after each assignment.

#figure(
  table(
    columns: (1.8fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
    inset: 6pt,
    align: horizon,
    fill: (col, row) => if row == 0 or col == 0 { rgb("f0f0f0") } else { none },
    table.header([*Assignment*], [*WA*], [*NT*], [*Q*], [*NSW*], [*V*], [*SA*], [*T*]),
    [*Initial Domains*], [R G B], [R G B], [R G B], [R G B], [R G B], [R G B], [R G B],
    [*WA = red*], [*R*], [G B], [R G B], [R G B], [R G B], [G B], [R G B],
    [*Q = green*], [*R*], [B], [*G*], [R B], [R G B], [B], [R G B],
    [*V = blue*], [*R*], [B], [*G*], [R], [*B*], [$emptyset$], [R G B],
  ),
  caption: [
    Forward checking execution
  ],
)

  After $"V" = "blue"$ the domain of $"SA"$ is empty, so we have a failure and we go back, without having to assign the remaining variables.

#figure(
  image("asset/artificial-intelligence-78.png", width: 65%),
  caption: [
    Forward checking on the map
  ],
)

- *Synergy*: Forward checking computes exactly the information needed by the most constrained variable heuristic, so they are usually used together.

- *Limit*: It propagates the information only from the assigned variables to the unassigned ones, and it doesn't check the unassigned variables with each other. In the third row of the table $"NT"$ and $"SA"$ can both be only blue, but they are adjacent! The failure is already inevitable, but forward checking doesn't notice it.

=== Constraint Propagation

It solves the limit of forward checking, by applying the constraints locally and #underline()[repeatedly] until nothing changes. The most common technique is *arc consistency*.

- *Arc Consistency*: The arc $X --> Y$ is consistent if for #underline()[every] value $x$ in the domain of $X$ there is at least one value $y$ in the domain of $Y$ allowed by the constraint. To make the arc consistent, we remove the values of $X$ that don't satisfy this condition.

- *Propagation*: If $X$ loses a value, we have to check again all the arcs that point to $X$, because the values of its neighbours could have relied on the removed one.

- #underline()[*EXAMPLE*]: In the third row of the table, let's check the arc $"SA" --> "NT"$. The only value of $"SA"$ is blue, but there is no value of $"NT"$ different from blue, so it's removed. The domain of $"SA"$ is empty and the failure is detected one step earlier than with forward checking.

- #underline()[*NOTE*]: It can be used before the search or after each assignment. Even if all the arcs are consistent, there could still be no solutions: for example with three variables all different from each other and only two colors. So in general the search is still necessary.

=== Problem Structure

- *Independent Subproblems*: They are the connected components of the constraint graph, and they can be solved separately. If each of them has $c$ of the $n$ variables, the worst-case cost is $ frac(n, c) dot d^c $ which is #underline()[linear] in $n$, instead of $d^n$.
  - #underline()[*EXAMPLE*]: With $n = 80$, $d = 2$ and $c = 20$, at 10 million nodes per second, we go from $2^80$ nodes (4 billion years) to $4 dot 2^20$ nodes (0.4 seconds).

  - Completely independent subproblems are rare, but there are other structures that help.

- *Theorem (Tree-Structured CSPs)*: If the constraint graph has no loops, the CSP can be solved in $O(n d^2)$, while in general the worst case is $O(d^n)$.
  - *How it works*:
    + _Choose a variable as the root and order the variables from the root to the leaves, so that every node comes after its parent._

    + _For $j$ from $n$ down to 2, make the arc $"Parent"(X_j) --> X_j$ consistent, removing from the domain of the parent the values without a compatible value in $X_j$. If a domain becomes empty there are no solutions._

    + _For $j$ from 1 to $n$, assign to $X_j$ any value consistent with the one of its parent._

  - _Why does it work?_ After step 2, each value left in the domain of a parent has at least one compatible value in #underline()[every] child. So in step 3 we always find a value and we never have to go back. Going from the leaves to the root ensures that the removed values can't break the arcs already processed.

  - _Why $O(n d^2)$?_ A tree has $n - 1$ edges, and for each of them we compare at most $d dot d$ pairs of values.

```py
def tree_csp_solver(csp, root):
  order, parent = topological_sort(csp, root)       # Parents before children
  for x in reversed(order[1:]):
    p = parent[x]
    csp.domains[p] = [v for v in csp.domains[p]
                      if any(csp.allowed(p, v, x, w) for w in csp.domains[x])]
    if len(csp.domains[p]) == 0:
      return None
  if len(csp.domains[root]) == 0:
    return None
  assignment = {root: csp.domains[root][0]}
  for x in order[1:]:
    p = parent[x]
    assignment[x] = next(w for w in csp.domains[x]
                         if csp.allowed(p, assignment[p], x, w))
  return assignment
```

#figure(
  image("asset/artificial-intelligence-79.png", width: 65%),
  caption: [
    Constraint tree (left) and ordering of the variables from the root A (right)
  ],
)

- *Nearly Tree-Structured CSPs*: Sometimes we can obtain a tree by assigning only a few variables. In the map example, if we fix the color of $"SA"$ and remove it from the graph, the remaining regions form a tree. We only have to repeat the algorithm for each color of $"SA"$ (*cutset conditioning*).

- #underline()[*NOTE*]: The same property also holds for logical and probabilistic reasoning, for example the inference in Bayesian networks is linear if the graph has no loops. It's an important example of the relation between the #underline()[syntactic restrictions] of a problem and the #underline()[complexity] of reasoning on it.

=== Local Search for CSPs

Hill-climbing and simulated annealing work with *complete* states, where all the variables have a value. To use them for CSPs we have to:

- Allow states with violated constraints.

- Use operators that #underline()[reassign] the value of a variable.

- *Min-Conflicts*: It's hill-climbing with $h(n) =$ total number of violated constraints, to be minimized.
  - _Start from a complete assignment, for example a random one._

  - _If there are no violated constraints return the assignment._

  - _Choose at random a variable that is in conflict._

  - _Assign to it the value that violates the fewest constraints, choosing at random in case of a tie._

  - _Repeat up to a maximum number of steps._

```py
def min_conflicts(csp, max_steps):
  current = {x: random.choice(csp.domains[x]) for x in csp.variables}
  for _ in range(max_steps):
    conflicted = [x for x in csp.variables
                  if csp.conflicts(x, current[x], current) > 0]
    if len(conflicted) == 0:
      return current
    x = random.choice(conflicted)
    best = min(csp.conflicts(x, v, current) for v in csp.domains[x])
    current[x] = random.choice([v for v in csp.domains[x]
                                if csp.conflicts(x, v, current) == best])
  return None
```

- #underline()[*EXAMPLE (4-Queens)*]:
  - _States_: 4 queens in 4 columns, one for each column ($4^4 = 256$ states).

  - _Operators_: Move a queen inside its column.

  - _Goal Test_: No queen attacks another one.

  - _Evaluation_: $h(n) =$ number of pairs of queens that attack each other.

#figure(
  image("asset/artificial-intelligence-80.png", width: 60%),
  caption: [
    Solution of the 4-queens problem in two steps
  ],
)

- *Performance*: Starting from a random state, it can solve the $n$-queens problem in almost constant time for any $n$ with high probability, even with $n = 10000000$. The solutions are many and spread over the whole state space, so there is always one nearby.

- *Critical Ratio*: The same seems to be true for any CSP generated at random, #underline()[except] in a narrow range of the ratio $ R = frac("number of constraints", "number of variables") $
  - With a low $R$ there are few constraints and many solutions, so it's easy to find one.

  - With a high $R$ there are so many constraints that a complete algorithm quickly finds out that there are no solutions.

  - Around the critical value the problems have just a few solutions or almost one, and they are the #underline()[most difficult].

- *Limits*: Like all the local search algorithms it's incomplete. It can get stuck in local minima, and it can't prove that a problem has no solutions.

#figure(
  image("asset/artificial-intelligence-81.png", width: 40%),
  caption: [
    Time needed as a function of the ratio R
  ],
)

#figure(
  table(
    columns: (1fr, 1.4fr, 1.4fr),
    inset: 6pt,
    align: horizon,
    fill: (col, row) => if row == 0 or col == 0 { rgb("f0f0f0") } else { none },
    table.header([*Aspect*], [*Backtracking*], [*Min-Conflicts*]),
    [*States*], [Partial and consistent assignments], [Complete assignments, even with conflicts],
    [*Completeness*], [YES], [NO],
    [*No Solutions*], [It can prove it], [It never finds out],
    [*Best for*], [Problems with few solutions], [Large problems with many solutions, or problems that change over time],
  ),
  caption: [
    Backtracking vs Min-Conflicts
  ],
)

#pagebreak()

== Natural Language Processing (NLP)

Language is so important for intelligence that the most famous test for a machine is based on it. In the *Turing Test* (_Imitation Game_) an interrogator exchanges written messages with two players that he can't see, a computer and a human, and has to understand who is who. If he can't, the machine passes the test.

- *Human Language*: It's a system built to convey the *meaning* intended by the speaker or the writer. It's a deliberate communication and not just a signal of the environment, and surprisingly young children can learn it quickly.

- It's mainly a *symbolic (discrete)* system: the same symbol can be encoded with sound, gestures, writing or images, and it remains the same across the different encodings.

- *Natural Language Processing (NLP)*: Its objective is an agent capable of understanding natural language, to acquire knowledge and communicate with humans.
  - Understanding and representing completely the meaning of language, or even just defining it, is very difficult. A perfect understanding is considered *AI-complete*, meaning as hard as solving the whole problem of artificial intelligence.

  - The main difficulty is *ambiguity*. For example in _"He saw her duck"_ the last word can be an animal or a movement.

=== Levels and Applications

The analysis of a text goes through different levels, from the signal to the meaning:

- *Tokenization / OCR* (text) or *Phonetic Analysis* (speech): Divides the input into words.

- *Morphological Analysis*: Studies the structure of the words (e.g. _eat_, _eats_, _eaten_).

- *Syntactic Analysis*: Finds how the words are combined into a sentence.

- *Semantic Interpretation*: Finds the meaning of the sentence.

- *Discourse Processing*: Connects the sentences with each other.

#figure(
  image("asset/artificial-intelligence-82.png", width: 50%),
  caption: [
    Levels of NLP
  ],
)

- *Applications*, from the simplest to the most complex:
  - _Spell checking, keyword search, synonym search._

  - _Extracting information from documents_ (prices, dates, places, names of people or companies).

  - _Text classification_ (reading level of school texts, sentiment analysis).

  - _Machine translation._

  - _Conversational agents_ (chatbots) and _question answering._

- *Core Tasks*: Let's consider _"Mark is from Seattle. But housing is so expensive in San Francisco that he used to sleep in the garage of a house."_
  - *Named Entity Recognition (NER)*: Finds the names and their type: _Mark_ is a person, _Seattle_ and _San Francisco_ are places.

  - *Entity Mention Detection*: Finds all the references to entities, even without a proper name (_he_, _the garage_, _a house_).

  - *Relation Extraction*: Finds the relations between the entities, for example _the garage_ is part of _a house_.

  - *Coreference Resolution*: Finds the expressions that refer to the same entity, here _he_ and _Mark_.

#figure(
  image("asset/artificial-intelligence-83.png", width: 100%),
  caption: [
    Four of the core tasks of NLP
  ],
)

=== Language Models

- *Formal Languages*: For example a programming language. They are defined by a set of rules, called *grammar*, that says exactly which strings are legal. ```py print(2 + 2)``` is a legal program in Python, while ```py ) 2 + 2) print``` is not. Other rules define the *semantics*, for example the meaning of ```py 2 + 2``` is 4.

- *Natural Languages*: They can't be described as a definitive set of sentences.
  - Not everyone agrees on what is correct: _"Not to be invited is sad"_ is fine for everybody, _"To be not invited is sad"_ only for someone.

  - They are ambiguous, very large, and constantly evolving.

- *Language Model*: Instead of asking if a string belongs to the language or not, we ask #underline()[how probable] it is. A (statistical) language model is a *probability distribution over sequences* of words or characters. $ P(S = "words") $

=== n-gram Models

An *n-gram* is a sequence of $n$ symbols, that can be characters, words or other units. The special cases are *unigram* ($n = 1$), *bigram* ($n = 2$) and *trigram* ($n = 3$).

Let $P(c_(1:N))$ be the probability of a sequence of $N$ characters, from $c_1$ to $c_N$. For example in a web corpus $P("the") = 0.027$ and $P("zgq") = 0.000000002$.

- *Chain Rule*: In general each character depends on all the previous ones. $ P(c_(1:N)) = product^N _(i=1) P(c_i | c_(1:i-1)) $
  - *Problem*: We can't estimate these probabilities by counting, because there are too many possible sequences and most of them never appear in the data.

- *Markov Assumption*: An n-gram model is a *Markov chain of order $n - 1$*, meaning that each symbol depends only on the $n - 1$ symbols that precede it. For a trigram model: $ P(c_i | c_(1:i-1)) approx P(c_i | c_(i-2:i-1)) quad ==> quad P(c_(1:N)) approx product^N _(i=1) P(c_i | c_(i-2:i-1)) $

- #underline()[*EXAMPLE (Language Identification)*]: We want to know in which language a text is written, like _"Hello World"_ or _"Wie geht es dir"_.
  - For each language $l$ we build a trigram model $P(c_i | c_(i-2:i-1), l)$ by counting the trigrams in a corpus of that language. About 100000 characters are enough.

  - We choose the most probable language given the text, using Bayes' rule: $ l^* = arg max_l P(l | c_(1:N)) = arg max_l P(l) P(c_(1:N) | l) = arg max_l P(l) product^N _(i=1) P(c_i | c_(i-2:i-1), l) $

  - The prior $P(l)$ can be estimated by looking at random web pages. Its choice is not critical, because usually the trigram model prefers one language by several orders of magnitude.

- *Other Applications*: Spelling correction, genre classification, named entity recognition.

=== Smoothing

The training corpus only gives an #underline()[estimate] of the true distribution. For common sequences like `_th` (where `_` is a space), which is about 1.5% of all the trigrams, any English corpus is fine. But the rare ones, like `_ht`, may never appear:

$ P("The program issues an http request") = P("The") dot ... dot P("_ht") dot ... dot P("est") = 0 $

A perfectly normal sentence would be impossible because of a single trigram, so the model *doesn't generalize*. *Smoothing* gives a small non-zero probability to the sequences with low or zero counts.

- *Laplace (Add-One) Smoothing*: We pretend that we have seen each outcome once more. If a boolean variable $X$ has been false in all the $n$ observations: $ P(X = "true") = frac(1, n+2) $ as if there were two more observations, one true and one false. For bigrams with a vocabulary of $V$ symbols: $ P(w_i | w_(i-1)) = frac("Count"(w_(i-1), w_i) + 1, "Count"(w_(i-1)) + V) $
  - It's simple but not very accurate: when $V$ is large it moves too much probability to the sequences never seen.

- *Backoff Model*: If a sequence has a low or zero count, we go back to the $(n-1)$-grams, for which we have more data.
  - *Linear Interpolation Smoothing*: Combines trigrams, bigrams and unigrams. $ hat(P)(c_i | c_(i-2:i-1)) = lambda_3 P(c_i | c_(i-2:i-1)) + lambda_2 P(c_i | c_(i-1)) + lambda_1 P(c_i) $ with $lambda_3 + lambda_2 + lambda_1 = 1$. The weights can be fixed, chosen on a validation set, or depend on the counts (the more data we have on the trigram, the more we trust it).

  - #underline()[*EXAMPLE*]: With $lambda = (0.7, 0.2, 0.1)$, if the trigram was never seen but $P(c_i | c_(i-1)) = 0.1$ and $P(c_i) = 0.02$, then $hat(P) = 0 + 0.02 + 0.002 = 0.022$.

=== Evaluation of a Language Model

- *Cross-Validation*: The data is divided into $k$ parts (e.g. 10). We train the model on $k - 1$ of them and test it on the remaining one, we repeat with each part, and we average the results. We can use a metric that is specific for the task, like the accuracy.

#figure(
  image("asset/artificial-intelligence-84.png", width: 65%),
  caption: [
    10-fold Cross-Validation
  ],
)

- *Perplexity*: It measures the quality of a language model #underline()[independently of the task]. It's the reciprocal of the probability of a test sequence, normalized by its length. $ "Perplexity"(c_(1:N)) = P(c_(1:N))^(- frac(1, N)) $
  - #underline()[Lower is better]: minimizing the perplexity is equivalent to maximizing the probability.

  - Without the normalization the longer texts would always look worse, because we multiply more numbers smaller than 1.

  - *Meaning*: It's the average number of equally probable symbols among which the model is undecided. If each symbol is one of 10 digits with the same probability, the perplexity is $((1 \/ 10)^N)^(-1 \/ N) = 10$.

- *Intuition (Shannon's Game)*: _How well can we predict the next word?_ After _"I always order pizza with cheese and"_ we expect _mushrooms_ ($0.1$) or _ham_ ($0.1$), less likely _sardines_ ($0.01$) or _dates_ ($0.001$), and certainly not _tree_ ($10^(-100)$). A good model gives a high probability to the word that actually occurs. The unigrams are terrible in this game, because they don't look at the context.

=== n-gram Models on Words

The mechanism is the same, but the vocabulary is much larger: from about 100 characters to tens of thousands of words, or even millions.

- *Unknown Words*: There are always words that are not in the vocabulary. A common trick is to define a special word `<UNK>`: in the training corpus the rarest words are replaced with it, and so are the unknown words in a new text.

- *Order of the Model*: These are random sequences generated by models trained on an AI textbook. A higher order gives more fluent sentences, but it requires much more data.

#figure(
  table(
    columns: (0.6fr, 3fr),
    inset: 6pt,
    align: horizon,
    fill: (col, row) => if row == 0 or col == 0 { rgb("f0f0f0") } else { none },
    table.header([*Model*], [*Generated Text*]),
    [*Unigram*], [logical are as are confusion a may right tries agent goal the was ...],
    [*Bigram*], [systems are very similar computational approach would be represented ...],
    [*Trigram*], [planning and scheduling are integrated the success of naive bayes model is ...],
  ),
  caption: [
    Texts generated by n-gram models
  ],
)

- *General Formula*: An n-gram model on words looks at the previous $n - 1$ words. $ P(w_1 w_2 ... w_m) = product_i P(w_i | w_(1:i-1)) approx product_i P(w_i | w_(i-n+1:i-1)) $ For example with bigrams $P("hot" | "Today is") approx P("hot" | "is")$.

- *Maximum Likelihood Estimate*: The probabilities are the relative frequencies in the corpus. For bigrams: $ P(w_i | w_(i-1)) = frac("Count"(w_(i-1), w_i), "Count"(w_(i-1))) $

  - #underline()[*EXAMPLE*]: `<s>` and `</s>` mark the beginning and the end of a sentence.
    - `<s> I am Sam </s>`

    - `<s> Sam I am </s>`

    - `<s> I do not like green eggs and ham </s>`

    $ P("I" | "<s>") = 2 \/ 3 quad quad P("Sam" | "<s>") = 1 \/ 3 quad quad P("am" | "I") = 2 \/ 3 \ P("</s>" | "Sam") = 1 \/ 2 quad quad P("Sam" | "am") = 1 \/ 2 quad quad P("do" | "I") = 1 \/ 3 $

- #underline()[*EXAMPLE (Restaurant Corpus)*]: A corpus of about 9200 sentences on restaurants in Berkeley, like _"can you tell me about any good cantonese restaurants close by"_. The first table shows the counts of the bigrams (the row is the first word), and the second one the probabilities, obtained by dividing each row by the count of its word.

#figure(
  table(
    columns: 10,
    inset: 5pt,
    align: horizon,
    fill: (col, row) => if row == 0 or col == 0 { rgb("f0f0f0") } else { none },
    table.header([], [*i*], [*want*], [*to*], [*eat*], [*chinese*], [*food*], [*lunch*], [*spend*], [*Total*]),
    [*i*], [5], [827], [0], [9], [0], [0], [0], [2], [2533],
    [*want*], [2], [0], [608], [1], [6], [6], [5], [1], [927],
    [*to*], [2], [0], [4], [686], [2], [0], [6], [211], [2417],
    [*eat*], [0], [0], [2], [0], [16], [2], [42], [0], [746],
    [*chinese*], [1], [0], [0], [0], [0], [82], [1], [0], [158],
    [*food*], [15], [0], [15], [0], [1], [4], [0], [0], [1093],
    [*lunch*], [2], [0], [0], [0], [0], [1], [0], [0], [341],
    [*spend*], [1], [0], [1], [0], [0], [0], [0], [0], [278],
  ),
  caption: [
    Counts of the bigrams, and total count of each word
  ],
)

#figure(
  table(
    columns: 9,
    inset: 5pt,
    align: horizon,
    fill: (col, row) => if row == 0 or col == 0 { rgb("f0f0f0") } else { none },
    table.header([], [*i*], [*want*], [*to*], [*eat*], [*chinese*], [*food*], [*lunch*], [*spend*]),
    [*i*], [0.002], [0.33], [0], [0.0036], [0], [0], [0], [0.0008],
    [*want*], [0.0022], [0], [0.66], [0.0011], [0.0065], [0.0065], [0.0054], [0.0011],
    [*to*], [0.0008], [0], [0.0017], [0.28], [0.0008], [0], [0.0025], [0.087],
    [*eat*], [0], [0], [0.0027], [0], [0.021], [0.0027], [0.056], [0],
    [*chinese*], [0.0063], [0], [0], [0], [0], [0.52], [0.0063], [0],
    [*food*], [0.014], [0], [0.014], [0], [0.0009], [0.0037], [0], [0],
    [*lunch*], [0.0059], [0], [0], [0], [0], [0.0029], [0], [0],
    [*spend*], [0.0036], [0], [0.0036], [0], [0], [0], [0], [0],
  ),
  caption: [
    Probabilities of the bigrams
  ],
)

  - *Probability of a Sentence*: $ & P("<s> I want English food </s>") \ & = P("I" | "<s>") P("want" | "I") P("English" | "want") P("food" | "English") P("</s>" | "food") \ & = 0.25 dot 0.33 dot 0.0011 dot 0.5 dot 0.68 approx 0.000031 $ In practice we sum the logarithms, to avoid the numerical problems caused by multiplying many small numbers.

- _What kind of knowledge is in these numbers?_ A simple count captures many different things:
  - *World*: $P("chinese" | "want") = 0.0065$ and $P("english" | "want") = 0.0011$, because Chinese food is more popular.

  - *Grammar*: $P("to" | "want") = 0.66$, because _want_ is followed by the infinitive, and $P("eat" | "to") = 0.28$. Instead $P("want" | "spend") = 0$ because it would be a mistake.

  - *Chance*: $P("food" | "to") = 0$ only because it never appeared in this corpus. The model can't distinguish it from the previous case, so we need smoothing.

=== Text Classification

Given a text, decide to which of the predefined classes it belongs. Some examples are language identification, genre classification, sentiment analysis, and *spam detection* (_spam_ or _ham_).

- *Rule-Based Approach*: The rules are written by hand, for example: ``` spam: black-list-address OR ("dollars" AND "have been selected")```
  - If they are refined by an expert the accuracy can be high, but building and maintaining them is very expensive and not always possible.

- *Language Modeling Approach*: We train an n-gram model on each class, $P("message" | "spam")$ and $P("message" | "ham")$, and we classify a new message with Bayes' rule: $ arg max_(c in {"spam", "ham"}) P(c | "message") = arg max_(c in {"spam", "ham"}) P("message" | c) P(c) $
  - $P(c)$ is estimated with the fraction of messages of each class.

  - n-grams like _"for cheap"_ and _"you can buy"_ are typical of spam, even if their probability in ham is not zero. Character models also help to recognize words altered on purpose, like _"d-eserve"_.

- *Naive Bayes Classifier*: Let the document $d$ be represented by $n$ features $x_1, ..., x_n$. The most probable class (*Maximum a Posteriori*) is: $ c_"MAP" = arg max_(c in C) P(c | d) = arg max_(c in C) frac(P(d | c) P(c), P(d)) = arg max_(c in C) underbrace(P(x_1, ..., x_n | c), "likelihood") underbrace(P(c), "prior") $
  - The prior is easy to estimate, with the frequency of the class in the corpus.

  - The likelihood would require an enormous number of examples. As we saw with the naive Bayes model, we assume that the features are *conditionally independent* given the class: $ P(x_1, ..., x_n | c) = P(x_1 | c) P(x_2 | c) ... P(x_n | c) $

  - We obtain the *Multinomial Naive Bayes* classifier, where the features are the words of the text. It's equivalent to a unigram model for each class. $ c_"NB" = arg max_(c in C) P(c) product_i P(x_i | c) $

- *Machine Learning Approach*: More in general, we represent each message as a vector of features and we use any classifier (k-NN, SVM, logistic regression, neural networks, ...).

=== Bag-of-Words

It represents a text with the *number of occurrences* of each word, ignoring everything else.

- #underline()[*EXAMPLE*]:
  - $D_1$ = _"John likes to watch movies. Mary likes movies too."_ \ ``` {John:1, likes:2, to:1, watch:1, movies:2, Mary:1, too:1}```

  - $D_2$ = _"John also likes to watch football."_ \ ``` {John:1, also:1, likes:1, to:1, watch:1, football:1}```

- *Vector Form*: Each dimension is a word of the vocabulary. With 10 words, $D_1$ could be $[0,1,2,0,1,1,0,2,1,0]$. In a simpler *binary* version we only say if the word appears or not: $[0,1,1,0,1,1,0,1,1,0]$.

- *Properties*:
  - The vectors are *large* (even 500000 words) and *sparse*, because a text contains only a few of the words.

  - The *order is lost*: any permutation of the words has the same representation, and also the same probability in a unigram model. _"The dog bites the man"_ and _"The man bites the dog"_ are identical.

  - The higher-order n-grams keep a local notion of order, but the number of possible features grows quickly: quadratically for bigrams, cubically for trigrams and so on.

=== Representing the Meaning of Words

In traditional NLP the words are *discrete symbols*. Each word is a *one-hot vector*, with a single 1 in the position of the word: $ "hotel" = [0,0,0,0,1,0,...,0] quad quad quad "motel" = [0,1,0,0,0,0,...,0] $

- *Problem*: All these vectors are *orthogonal*, so there is no notion of similarity. For a search engine _"San Francisco hotel"_ and _"San Francisco motel"_ have nothing more in common than two random words.

There are two possible solutions:

- *Knowledge Representation*: We use resources built by experts, such as *WordNet*, that contains sets of synonyms (*synsets*) and hypernyms (*"is a"* relations, for example _panda_ is a _carnivore_, which is a _mammal_, which is an _animal_).
  - The nuances are missing: _proficient_ is listed as a synonym of _good_, but this is true only in some contexts.

  - New words and meanings are often missing, and it's impossible to keep it always updated.

  - It's subjective and requires human work.

  - It's difficult to compute an exact similarity between words.

- #underline()[*EXAMPLE*]: Synonym sets that contain the word _good_.

```py
from nltk.corpus import wordnet as wn

pos = {"n": "n", "v": "v", "a": "adj", "s": "adj", "r": "adv"}
for synset in wn.synsets("good"):
  print(f"({pos[synset.pos()]})", ", ".join(l.name() for l in synset.lemmas()))
```

```
(adj) full, good
(adj) estimable, good, honorable, respectable
(adj) beneficial, good
(adj) good, just, upright
(adj) adept, expert, good, practiced, proficient, skillful
(adj) dear, good, near
(adj) good, right, ripe
...
(adv) well, good
(adv) thoroughly, soundly, good
(n) good, goodness
(n) commodity, trade good, good
```

- #underline()[*EXAMPLE*]: Hypernyms of _panda_, from the most specific to the most general.

```py
panda = wn.synset("panda.n.01")
hyper = lambda s: s.hypernyms()
print(list(panda.closure(hyper)))
```

```
[Synset('procyonid.n.01'), Synset('carnivore.n.01'),
 Synset('placental.n.01'), Synset('mammal.n.01'),
 Synset('vertebrate.n.01'), Synset('chordate.n.01'),
 Synset('animal.n.01'), Synset('organism.n.01'),
 Synset('living_thing.n.01'), Synset('whole.n.02'),
 Synset('object.n.01'), Synset('physical_entity.n.01'),
 Synset('entity.n.01')]
```

- *Machine Learning*: We #underline()[learn] vectors that encode the similarity. The basic idea is that _the meaning of a word is given by the words that often appear nearby_.
  - *Context*: The set of words that appear near a word $w$, within a window of fixed size. We use the many contexts of $w$ to build its representation.

  - *Word Vectors (Word Embeddings)*: *Dense* vectors with a few hundred dimensions, chosen so that words that appear in similar contexts have similar vectors.

#figure(
  image("asset/artificial-intelligence-86.png", width: 85%),
  caption: [
    The context words represent the meaning of "banking"
  ],
)

=== Word2Vec

It's a framework for learning word vectors from a large corpus, without any label.

- *How it works*:
  - _Assign a random vector to each word of the vocabulary._

  - _Go through each position $t$ of the text, which has a center word $c$ and some context words $o$._

  - _Use the similarity between the vectors of $c$ and $o$ to compute the probability of $o$ given $c$ (or vice versa)._

  - _Adjust the vectors to increase this probability, with gradient descent._

- *Probability*: Each word has two vectors, $v$ when it's the center word and $u$ when it's a context word. Their similarity is the dot product, and the softmax turns it into a probability. $ P(o | c) = frac(e^(u_o dot v_c), sum_(w in V) e^(u_w dot v_c)) $

#figure(
  image("asset/artificial-intelligence-87.png", width: 70%),
  caption: [
    Probabilities of the context words with a window of size 2
  ],
)

- *Two Versions*: It's implemented as a neural network with a single hidden layer, whose weights are the word vectors.
  - *CBOW (Continuous Bag-of-Words)*: Uses the context to predict the center word.

  - *Skip-Gram*: Uses the center word to predict the context.

#figure(
  image("asset/artificial-intelligence-88.png", width: 80%),
  caption: [
    CBOW (left) and Skip-gram (right)
  ],
)

- *Vector Composition*: The learned vectors capture syntactic and semantic regularities in a very simple way, because the same relation often corresponds to the same difference between vectors. $ "king" - "man" + "woman" approx "queen" $
  - It works for different kinds of relations: _France - Paris_ and _Italy - Rome_, _big - bigger_ and _cold - colder_, _Einstein - scientist_ and _Picasso - painter_.

#figure(
  image("asset/artificial-intelligence-89.png", width: 80%),
  caption: [
    Composition of vectors and examples of learned relations
  ],
)

=== Part-of-Speech Tagging

The texts have a very complex structure, and a simple bag-of-words is not enough to understand them. The next step is assigning to each word its grammatical category.

- *Part of Speech (POS)*: The category of a word: noun, verb, adjective, preposition, adverb, article, pronoun, conjunction etc.
  - *Closed Classes*: They have a small and fixed number of words, and they differ more from one language to another. For example prepositions (_on, under_), particles (_up, off_), determiners (_a, the_), pronouns (_she, who_), conjunctions (_and, but_), auxiliary verbs (_can, may_) and numerals (_one, third_).

  - *Open Classes*: New words are continuously created.
    - _Nouns_: Proper (_Philadelphia_) or common. The common ones can be countable (_goat, goats_) or uncountable (_snow, salt_).

    - _Verbs_: In English they have different forms (_eat, eats, eaten_).

    - _Adjectives and Adverbs_: They tend to modify the nouns and the verbs. The adverbs can be of place (_here, downhill_), degree (_extremely, very_) or manner (_slowly_).

- *Tagset*: The set of tags to work with. It can be coarse-grained (N, V, Adj, Adv), but the most used one is the *Penn TreeBank*, with 45 tags (e.g. NN for the singular nouns, VBD for the verbs in the past tense, PRP\$ for the possessive pronouns). There are also the _Universal_ tagset, common to many languages, and others for specific tasks such as Twitter.

#figure(
  image("asset/artificial-intelligence-90.png", width: 60%),
  caption: [
    Penn TreeBank tagset
  ],
)

- *POS Tagging*: The process of assigning a tag to each word of a corpus. For example: \ _the_/DET _koala_/N _put_/V _the_/DET _keys_/N _on_/P _the_/DET _table_/N

- *Problem*: Many words have more than one possible tag, and we have to find the right one for the #underline()[specific instance]. For example _back_:

#figure(
  table(
    columns: (1.8fr, 1.2fr),
    inset: 6pt,
    align: horizon,
    fill: (col, row) => if row == 0 { rgb("f0f0f0") } else { none },
    table.header([*Sentence*], [*Tag*]),
    [The #underline()[back] door], [JJ (adjective)],
    [On my #underline()[back]], [NN (noun)],
    [Win the voters #underline()[back]], [RB (adverb)],
    [Promised to #underline()[back] the bill], [VB (verb)],
  ),
  caption: [
    Different tags for the word "back"
  ],
)

  - In the Brown corpus only about 11% of the word #underline()[types] (distinct words) are ambiguous, but they are very common words, so about 40% of the #underline()[occurrences] in the texts are ambiguous.

=== Approaches for POS Tagging

- *Rule-Based Tagging*: Assign to each word all its possible tags using a dictionary, then remove the wrong ones with rules written by hand, until only the correct tag is left.

- *Most Frequent Tag*: Assign to each word its most frequent tag in the corpus. It's very simple but already about *91%* correct, so it's the baseline for the other methods.

- *Hidden Markov Model (HMM)*: We look for the most probable #underline()[sequence] of tags $T = t_1 ... t_n$ given the words $W = w_1 ... w_n$. It's about *95-96%* correct. $ arg max_T P(T | W) = arg max_T P(W | T) P(T) $ with two independence assumptions:
  - _Each tag depends only on the previous one_ (a bigram model on the tags): $ P(T) = P(t_1) P(t_2 | t_1) ... P(t_n | t_(n-1)) $

  - _Each word depends only on its own tag_: $ P(W | T) = P(w_1 | t_1) P(w_2 | t_2) ... P(w_n | t_n) $

  The probabilities are estimated by counting in an annotated corpus, with smoothing. With $K$ tags there are $K^n$ possible sequences, but we don't have to try them all. The *Viterbi algorithm* uses dynamic programming: for each word and each tag it keeps only the best sequence that ends with that tag, so the cost is $O(n K^2)$.

```py
def viterbi(words, tags, start, trans, emit):
  best = {t: (start[t] * emit[t].get(words[0], 0), [t]) for t in tags}
  for w in words[1:]:
    new = {}
    for t in tags:
      p, path = max((best[s][0] * trans[s][t], best[s][1]) for s in tags)
      new[t] = (p * emit[t].get(w, 0), path + [t])
    best = new
  return max(best.values())                         # (probability, tags)
```

- *Classification with a Sliding Window*: We use any classifier, with features taken from the word and its neighbours (e.g. the previous and the next word). The window slides along the sentence, one word at a time.
  - #underline()[*EXAMPLE*]: In _"John saw the saw and decided to take it to the table"_ the first _saw_ is a verb because it comes after _John_, while the second one is a noun because it comes after _the_.

#figure(
  image("asset/artificial-intelligence-91.png", width: 80%),
  caption: [
    Classification with a sliding window
  ],
)

- *Classification with the Output as Input*: The best features would be the #underline()[tags] of the surrounding words, but we don't know them yet. The idea is to go through the sentence in one direction (forward or backward) and use the tags already predicted as input for the next ones.
  - *Limit*: If a tag is wrong, the error can propagate to the following words.

=== Syntactic Parsing

*Parsing* finds the syntactic structure of a sentence. There are two main theories:

- *Constituency*: The words are organized into nested groups that behave as single units.

- *Dependency*: The structure is given by binary relations between single words.

==== Constituency

- *Constituent*: A group of words that behaves as a single unit, for example a *noun phrase* (NP): _"a course"_, _"our AI course"_, _"the course usually taking place on Thursdays"_. The linguists don't completely agree on the definition, but there are two useful tests:
  - *Distribution*: It can appear in different positions of the sentence. \ _I'm attending #underline()[the AI course]. #underline()[The AI course] is on Thursday._

  - *Substitution / Expansion*: It can be replaced by something shorter or longer. \ _I'm attending #underline()[it]. I'm attending #underline()[the course of Prof. Sperduti]._

- *Context-Free Grammar (CFG)*: It models the constituents with *production rules*, like $"S" --> "NP VP"$ (a sentence is a noun phrase followed by a verb phrase). The *lexicon* contains the rules that produce the words. The result of the parsing is a tree, with the words in the leaves.

#figure(
  image("asset/artificial-intelligence-92.png", width: 30%),
  caption: [
    Production rules and constituency tree
  ],
)

#figure(
  grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    align: horizon,
    image("asset/artificial-intelligence-93.png", width: 100%),
    image("asset/artificial-intelligence-94.png", width: 100%),
  ),
  caption: [
    The same constituent in two positions gives the same subtree (left), and replacing it doesn't change the rest of the structure (right)
  ],
)

- *Classic Parsing*: Uses symbolic grammars and lexicons, and *proof systems* to prove that the words can be derived from S, like in logic.
  - *Problem*: They don't scale and have a poor coverage, about 30% of the sentences don't have any parsing. The richer grammars, where the rules depend on the context, are computationally prohibitive.

- *Ambiguity*: To improve the coverage we can use a grammar with fewer constraints, but then the same sentence has #underline()[too many] possible trees. For example in _"I saw the man with the telescope"_ who has the telescope? How do we choose the right one?

- *Statistical Parsing (PCFG)*: A *Probabilistic CFG* assigns a probability to each rule, so we can choose the *most probable tree*.
  - The probabilities of the rules with the same left side sum to 1. They are estimated from a *treebank* (a corpus annotated with the trees), by counting the rules and normalizing.

  - *Probability of a Tree*: The product of the probabilities of all its rules. $ P(t) = product_("rule" in t) P("rule") $

  - *Probability of a Sentence*: The sum over all the trees that produce it. $ P(s) = sum_(t " produces " s) P(t) $

  - #underline()[*EXAMPLE*]: _"Fed raises interest rates"_ with the grammar in the figure. $ P(t) = & underbrace(1.0, "S" -> "NP VP") dot underbrace(0.3, "NP" -> "N") dot underbrace(0.5, "N" -> "Fed") dot underbrace(0.9, "VP" -> "V NP") dot underbrace(0.7, "V" -> "raises") \ & dot underbrace(0.7, "NP" -> "N N") dot underbrace(0.2, "N" -> "interest") dot underbrace(0.1, "N" -> "rates") approx 0.00132 $

#figure(
  image("asset/artificial-intelligence-95.png", width: 75%),
  caption: [
    PCFG grammar and parsing tree
  ],
)

- *CKY Algorithm (Cocke-Kasami-Younger)*: The number of possible trees grows exponentially with the length of the sentence. CKY finds the best one efficiently with *dynamic programming*.
  - It's *bottom-up*: it starts from the words and combines short sequences into longer and longer ones. The results for each part of the sentence are saved in a table, so they are computed only once.

  - It requires a grammar in *Chomsky Normal Form*, with only binary rules ($A --> B space C$) and rules that produce a word ($A --> w$). Every CFG can be converted into this form.

  - *Complexity*: $O(n^3 |G|)$, where $n$ is the number of words and $|G|$ the size of the grammar. The more advanced versions are faster on average.

```py
def cky(words, lexicon, rules):                     # Rules A -> B C
  n = len(words)
  best = defaultdict(float)                         # best[i, j, A]
  back = {}
  for i, w in enumerate(words):
    for (A, word), p in lexicon.items():
      if word == w:
        best[i, i + 1, A] = p
        back[i, i + 1, A] = w
  for length in range(2, n + 1):
    for i in range(n - length + 1):
      j = i + length
      for k in range(i + 1, j):                     # Split point
        for (A, B, C), p in rules.items():
          prob = p * best[i, k, B] * best[k, j, C]
          if prob > best[i, j, A]:
            best[i, j, A] = prob
            back[i, j, A] = (k, B, C)               # To rebuild the tree
  return best[0, n, "S"], back
```

  - #underline()[*EXAMPLE*]: In the previous grammar $"NP" --> "N"$ is neither binary nor lexical. We remove it by adding the rules that produce the words directly, for example $"NP" --> "Fed"$ with probability $0.3 dot 0.5 = 0.15$. Each cell contains the best probability of each symbol for the words from the row to the column.

#figure(
  table(
    columns: (0.9fr, 1.1fr, 1.2fr, 1.4fr, 1.3fr),
    inset: 6pt,
    align: horizon,
    fill: (col, row) => if row == 0 or col == 0 { rgb("f0f0f0") } else { none },
    table.header([], [*Fed*], [*raises*], [*interest*], [*rates*]),
    [*Fed*], [N: 0.5 \ NP: 0.15], [NP: 0.07], [S: 0.00567], [*S: 0.00132*],
    [*raises*], [], [N: 0.2, V: 0.7 \ NP: 0.06], [VP: 0.0378 \ NP: 0.028], [VP: 0.00882],
    [*interest*], [], [], [N: 0.2 \ NP: 0.06], [NP: 0.014],
    [*rates*], [], [], [], [N: 0.1, V: 0.3 \ NP: 0.03],
  ),
  caption: [
    CKY table for "Fed raises interest rates"
  ],
)

  The top right cell covers the whole sentence. It's obtained from NP (_Fed_) and VP (_raises interest rates_): $1.0 dot 0.15 dot 0.00882 = 0.00132$, the same probability as before.

==== Dependency

- *Dependency Tree*: The nodes are the words (with their tags) and the edges are the syntactic dependencies between them. Each edge goes from a *head* to a word that depends on it, and has a label:
  - *Argument*: Subject (_subj_), object (_obj_), indirect object (_iobj_), ...

  - *Modifier*: Determiner (_det_), noun modifier (_nmod_), ...

- #underline()[*EXAMPLE*]: In _"I missed the course on Friday"_ the dependencies are missed $->$ I, missed $->$ course, course $->$ the, course $->$ on, on $->$ Friday.

#figure(
  image("asset/artificial-intelligence-96.png", width: 55%),
  caption: [
    Tagging and dependency tree of a sentence
  ],
)

- *Properties*: The dependency graph is connected, acyclic, and each word has at most one head. In other words it's a tree, whose root is usually the main verb.

- *Dynamic Programming and Global Optimization*: They search the space of all the trees to optimize a criterion.
  - *CKY-Style*: The dependencies are treated as constituents (Eisner's algorithm).

  - *Maximum Spanning Tree (MST)*: Each possible edge between two words has a score, and we look for the tree with the highest sum.

- *Deterministic (Shift-Reduce) Parsing*: Reads the sentence from left to right and builds the tree one step at a time, without going back. At each step a *classifier* chooses the next action by looking at the current word and at what has been built so far:
  - _Shift_: Move the next word from the input to a stack.

  - _Left-Arc_: The top word of the stack becomes the head of the second one, which is removed.

  - _Right-Arc_: The second word of the stack becomes the head of the top one, which is removed.

  It's very fast (linear in the length of the sentence), but an error can influence all the following decisions.

#figure(
  table(
    columns: (1.4fr, 1.2fr, 1.8fr),
    inset: 6pt,
    align: horizon,
    fill: (col, row) => if row == 0 { rgb("f0f0f0") } else { none },
    table.header([*Stack*], [*Input*], [*Action*]),
    [ROOT], [I missed it], [Shift],
    [ROOT I], [missed it], [Shift],
    [ROOT I missed], [it], [Left-Arc: missed $->$ I],
    [ROOT missed], [it], [Shift],
    [ROOT missed it], [--], [Right-Arc: missed $->$ it],
    [ROOT missed], [--], [Right-Arc: ROOT $->$ missed],
  ),
  caption: [
    Shift-reduce parsing of "I missed it"
  ],
)

- *Deep Learning*: The recent progress on all these tasks comes from neural networks, that learn the representation of the words and of their context directly from the data, using only partially the linguistic knowledge described here.

#pagebreak()