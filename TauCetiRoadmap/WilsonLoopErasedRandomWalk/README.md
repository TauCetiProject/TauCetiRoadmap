# Roadmap: Wilson's algorithm and loop-erased random walk

**Summary.** Start with a single vertex of a finite connected network.
Run a random walk from a new vertex until it hits the growing tree,
erase loops in chronological order, and attach the resulting path.
Continue with fresh walks until all vertices have been added.

Prove **Wilson's theorem**. For any root and deterministic order of
the vertices, this algorithm terminates almost surely and gives each
spanning tree probability proportional to the product of its edge
conductances. Thus its output law is independent of both choices and
agrees with that of the Aldous–Broder algorithm. Deduce that the branch
from $x$ to $y$ in this random tree has the law of the loop-erased walk
from $x$ stopped at $y$. In particular, reversing the erased list gives
the law obtained by starting at $y$ and stopping at $x$.

Mathlib supplies paths and their uniqueness in trees. Tau Ceti supplies
the network, walk law, occupation measure, finite mean hitting times
and weighted spanning tree law. Layer 1 identifies chronological erasure
on graph walks.
Layer 2 calculates a path probability by summing over erased loops.
Layer 3 multiplies the path probabilities to get the tree law.
Layer 4 reads the path in either direction.

## Conventions

- Let $N$ be a Tau Ceti electrical network on a finite type $V$.
  Write $c(x,y)$ for `N.cond x y`, $c(x)=\sum_y c(x,y)$ for `N.weight x`,
  and $G$ for `N.graph`. The conductances are nonnegative and symmetric.
  Distinct vertices are adjacent exactly when their conductance is
  positive. Assume $G$ connected for the hitting, branch and tree laws.
- Allow self-conductances. The walk `N.walk` has transition probabilities
  $p(x,y)=c(x,y)/c(x)$ at vertices of positive weight. At a vertex of
  weight zero it stays put. Under connectedness the latter case is
  possible only on a one-vertex network. A waiting step has no edge in $G$.
- Use the discrete measurable structures on vertices and finite words.
  Write $\mathbf P_x$ for `trajectory N x`, the Markov chain law from $x$.
  Time starts at zero. For $S\subseteq V$, let $\tau_S$ be the first
  $n\ge0$ at which the chain visits $S$, with value $\infty$ on a miss.
- Represent a tree by its finite set of undirected edges in
  `Finset (Sym2 V)`. Write $w(T)=\prod_{e\in T}c(e)$ using `N.edgeCond`.
  The weighted spanning tree law `N.ust` has mass $w(T)/Z$ on
  $T\in G.\mathrm{spanningTrees}$, where $Z$ is the sum of these weights.
  Empty products are one.

## Layer 1: chronological erasure

### 1.1 Reading a walk in the right direction

Scan a list from left to right with a list of retained vertices,
initially empty. Append a new vertex. On seeing a retained vertex,
delete all entries after it, keeping that vertex exactly once.
Call the result $\mathrm{LE}$ (`push`, `eraseLoops`). Prove the retained
list has no repetitions, has the original endpoints for a nonempty
word, and acts as the identity on lists without repetitions.

For every `G.Walk` $p$ identify $\mathrm{LE}(p.\mathrm{support})$ with
`p.reverse.bypass.reverse.support` (`chronological`).
Mathlib's `bypass` recurses on the suffix first. Induct on the reversed walk.
On a repeat the suffix retained by `dropUntil` reverses to a simple
prefix ending at the repeated vertex, exactly the prefix kept by `push`.
Also prove that deleting consecutive repetitions preserves the answer
(`erase_stays`).

Prove the equivalent last-visit rule used below. On a nonempty word with
first vertex $x$, output $x$ followed by $\mathrm{LE}$ of the suffix
strictly after its **last** visit to $x$. Indeed at that visit the stack
is just $[x]$. Subsequent updates never touch $x$ and reproduce the scan
of that suffix above it. This is the deterministic rule of LP §4.1.

*Needs:* Mathlib list folds, `List.destutter` and `SimpleGraph.Walk.bypass`.

**Check.** The walk $0,1,2,0,3,1,4$ in the complete graph on five
vertices erases to $0,3,1,4$. A direct `bypass` gives $0,1,4$.

### 1.2 Stopping on the first hit

For any $S\subseteq V$, take all vertices up to **and including**
time $\tau_S$ (`stopped`), with the empty list on a miss. Return their
chronological erasure (`lerw`). Prove measurability on all inputs,
including $S=\varnothing$ (`measurable_lerw`). Partition by the first
hit time and read a fixed list of coordinates on each finite part.

For nonempty $S$, prove that under $\mathbf P_x$ almost surely the
output is a simple path from $x$ to some $y\in S$, with every earlier
vertex outside $S$ (`lerw_path`). The chain starts at $x$ and visits
every vertex almost surely. Its steps almost surely have positive transition
probability, hence after collapsing consecutive runs we have a walk
in $G$. Apply §1.1 and `Walk.bypass_isPath`. Erasure keeps only vertices
from the original word, so the first-hit condition survives.

*Needs:* §1.1, Tau Ceti walk law, coverage, step support, measurable hitting times and lists, Mathlib hitting times and paths.

**Check.** If $x\in S$, the stopped and erased lists are both $[x]$
almost surely. This includes a root of weight zero.

## Layer 2: the probability of one branch

### 2.1 Green products and adjacent transpositions

Let $S$ be nonempty. For the coordinate process $X$ under $\mathbf P_x$,
use Tau Ceti's `MeasureTheory.Measure.occupationMeasure` before $\tau_S$.
Define `green` as its real mass at the singleton $\{y\}$. By
`occupationMeasure_apply_singleton` this gives (`green_eq_tsum`)
$$
 G_S(x,y)=\sum_{n\ge0}\mathbf P_x(X_n=y,\ n<\tau_S).
$$
Indeed, $n<\tau_S$ means $X_j\notin S$ for every $0\le j\le n$.
The count includes time zero outside $S$ and excludes the hitting step.
Use `occupationMeasure_apply_eq_lintegral_encard` for the expected visit
count and `occupationMeasure_univ` for the total mass $\mathbf E_x\tau_S$.

Prove summability (`green_summable`) by bounding the singleton mass by
this total mass **before** converting to real numbers. From each start,
reach a fixed member of $S$ in some number of steps with positive
probability and use Tau Ceti's criterion for finite mean hitting time.
Zero steps suffice if the start already belongs to $S$. In that case
$\tau_S=0$ almost surely, even at a vertex of zero weight, and all
summands vanish.
Show $G_S(x,x)\ge1$ outside $S$ and $G_S(x,y)=0$ if either input is in $S$.

For any vertex list $l=(v_1,\ldots,v_k)$ define `factors` by
$$
 F_S(l)=\prod_{i=1}^k G_{S\cup\{v_1,\ldots,v_{i-1}\}}(v_i,v_i).
$$
Prove the concatenation rule
$F_S(l\,{+\!\!+}\,m)=F_S(l)F_{S\cup\mathrm{set}(l)}(m)$ and
invariance under permutations of $l$ (`factors_perm`).
For distinct entries outside $S$ this is L Proposition 3.3 and Exercise 3,
using $S$ for the killed set. If a list meets $S$ or repeats a vertex,
a diagonal factor vanishes in every ordering. Thus it suffices to treat
lists of distinct vertices outside $S$.

For the swap of distinct $x,y$ outside $S$, write
$h_{xy}=\mathbf P_x(\tau_{\{y\}}<\tau_S)$.
Split the finite words contributing to $G_S(x,y)$ at the first
visit to $y$. Their weights factor, giving
$G_S(x,y)=h_{xy}G_S(y,y)$. Split those for $G_S(y,y)$ according to
whether $x$ has been visited and, if so, at its first visit. Hence
$$
 G_{S\cup\{x\}}(y,y)
 =G_S(y,y)-h_{yx}G_S(x,y)
 =(1-h_{yx}h_{xy})G_S(y,y).
$$
Multiply by $G_S(x,x)$ and swap $x,y$. Subsequent factors see the
same killed set in either order. To justify the splits use the
finite-dimensional chain probabilities on consecutive times and
reindex nonnegative sums over words, counting the shared endpoint
just once.

*Needs:* §1.2, Tau Ceti occupation measures, finite mean hitting time, reachability and cylinder probabilities, Mathlib nonnegative series and list permutations.

**Check.** In the unit triangle with $S=\{2\}$, the chance of returning
to $0$ before absorption after time zero is $1/4$. Thus $G_S(0,0)=4/3$.
The second factor $G_{S\cup\{0\}}(1,1)$ is $1$, so $F_S([0,1])=4/3$.
Keeping the killed set fixed would give $16/9$.

### 2.2 The erased path formula

Let $\eta=(v_0=x,\ldots,v_k)$ be a simple path with $v_k\in S$ and
all earlier vertices outside $S$. Prove (`lerw_mass`)
$$
 \mathbf P_x\big(\mathrm{LE}(X_0,\ldots,X_{\tau_S})=\eta\big)
 =
 F_S([v_0,\ldots,v_{k-1}])\prod_{i=0}^{k-1}p(v_i,v_{i+1}).
$$
The second factor is `transitions`. Both factors are one for $k=0$.
This is the boundary case of L Propositions 3.1–3.4.

By §1.1 a stopped word erasing to $\eta$ consists, in order, of a
closed vertex word from $v_i$ to itself for each $i<k$, followed by the
step to $v_{i+1}$. Each word may be a single vertex or contain stays.
It must avoid $S$ and all $v_j$ for $j<i$. To see uniqueness, cut at
the last visit to $v_0$ and proceed recursively after its outgoing step.
Conversely any such choices give a word first hitting $S$ at its end, with erasure
$\eta$. These words specify disjoint cylinder events. Multiply the
probabilities along each word and sum over the closed words by §2.1.
A forbidden transition contributes zero. There is no closed word to
sum over at the absorbing vertex. This calculation avoids applying a
stopping-time identity at a last visit.

*Needs:* §§1.1–1.2, 2.1, Tau Ceti cylinder probabilities, Mathlib countable additivity and series.

**Check.** On two vertices with $c(0,0)=a\ge0$, $c(0,1)=b>0$ and
target $\{1\}$, the only erased path has probability
$((a+b)/b)(b/(a+b))=1$. Deleting holding steps from the path while
keeping them in the transition denominator alone would give $b/(a+b)$.

## Layer 3: growing the tree

### 3.1 The independent walks and termination

Fix a root $r$ and a deterministic list $l$ containing every vertex
exactly once (`Schedule`). A schedule starting at any prescribed $x$
is given by `x :: (Finset.univ.erase x).toList` (`schedule_first`).
Use the product `input N` of $\mathbf P_x$ over $x\in V$. This is a
probability measure even without connectedness (`input_probability`).
Write $W_x$ for its coordinate paths.
Start at $(\{r\},\varnothing)$. At start $x$ with current state $(S,E)$,
stop $W_x$ at its first hit of $S$ and append the vertices and
undirected edges of its erasure by set union (`grow`, `links`).
Write `wilson` for the final edge set. Including the root in the
schedule amounts to an extra trivial step. This is LP §4.1 with the
independent paths drawn in advance.

Prove measurability of the output for any finite list of starts
(`measurable_wilson`). Append one start at a time, partition by the
current finite state and use `measurable_lerw` for each fixed target.

For a schedule, prove that almost surely every step stops at finite
time and the final vertices and edges form a spanning tree of $G$
(`termination`). Apply §1.2 simultaneously for all vertices and all
nonempty sets, of which there are only finitely many. At each step
the old graph on $S$ is a tree, and the simple path
meets $S$ only at its end. Adding its edges from that end attaches
one new leaf at a time. Every processed vertex belongs to the new
vertex set, even if the corresponding path was trivial.

*Needs:* §1.2, Tau Ceti spanning tree edge sets, Mathlib product measures, finite sets and tree paths.

**Check.** For a single vertex the final tree is empty as an edge set.
Ignoring the separate set of vertices in the state would lose the root
before the first walk.

### 3.2 The weighted tree law and order independence

For a fixed spanning tree $T$ prove the exact formula (`tree_mass`)
$$
 \Pr(\mathrm{wilson}(r,l,W)=T)
 = \frac{F_{\{r\}}(l\setminus r)}{\prod_{x\ne r}c(x)}\,w(T).
$$
Here $l\setminus r$ deletes the root from the list. This is L
Proposition 4.7 with each tree edge directed towards the root for the
calculation.

Determine the required paths from $T,r,l$ **before sampling**. The
subtree already prescribed is connected and contains $r$. Take the
unique path in $T$ from the next start to $r$, stopping on first
meeting that subtree. Attach this prefix and repeat. Prove that the
event of output $T$ agrees up to a null set with the event that all
prescribed paths are realized. Each added path belongs to the final tree.
In $T$ it must be the prescribed prefix, since continuing from its
terminal vertex inside the old subtree to $r$ gives a simple path.
Conversely adding all prescribed paths yields a spanning connected
subgraph of $T$, hence $T$ itself.

The event defined by the prescribed paths is a product of events on
separate coordinates, each with a deterministic target set. Multiply
the probabilities of §2.2. The lists of vertices before the terminal
hits concatenate to a permutation of all nonroot vertices. At each
stage the current target set is exactly the root together with all
vertices previously added. Thus §2.1 combines the Green products into
the single factor in the formula. The transitions use each tree edge
once and each nonroot vertex once as a departure. Every such vertex
has positive weight since it has a neighbor on the path to the root.
The denominator therefore remains valid on every network in scope.

Use §3.1 to sum this identity over spanning trees. The common multiplier
of $w(T)$ must be $1/Z$. Compare singleton masses, including zero on
all other edge sets, to obtain (`wilson_law`)
$$
 (\mathrm{wilson}(r,l,\cdot))_*\mathrm{input}(N)=N.\mathrm{ust}.
$$
Deduce independence in law of the deterministic order and the root
(`independent_of_order`), and equality in law with the first-entrance
tree of one walk from any vertex (`same_as_first_entrance`).
The latter uses Tau Ceti's Aldous–Broder theorem.

*Needs:* §§2.1–2.2, 3.1, Tau Ceti network transition formula, tree masses and Aldous–Broder theorem, Mathlib uniqueness of paths in a tree and finite product measures.

**Check.** Take a triangle on $r,a,b$ with unit conductances, with
initial segments $W_a=(a,b,a,r,\ldots)$ and $W_b=(b,r,\ldots)$.
Starting at $a$ first gives edges $ar,br$. Starting at $b$ first
gives $br,ab$. These prefixes have positive probability. Coupling
the schedules by the same input paths does not give pointwise equality.

## Layer 4: a branch of the random tree

### 4.1 Identifying and reversing a branch

For an edge set forming a tree, let `branch x y` return the vertex list
on its unique simple path from $x$ to $y$. Set the list to empty on
other graphs. Prove measurability and that reversing the list exchanges
the endpoints (`branch_reverse`).

Take root $y$ and put $x$ first by `schedule_first`. Almost surely the first
erased path is exactly the branch from $x$ to $y$ in the final tree,
since later steps keep every one of its edges. Apply §3.2 and project
the product law to the $x$ coordinate to prove `branch_law`
(LP §4.1, Corollary 4.3, p. 101).
$$
 \mathrm{Law}_{T\sim N.\mathrm{ust}}(\mathrm{branch}(x,y,T))
 =\mathrm{Law}_{\mathbf P_x}(\mathrm{lerw}(\{y\},X)).
$$
Map the tree law in both directions and use `branch_reverse`. The
reversal of the list on the right has the law of $\mathrm{lerw}(\{x\},X)$
under $\mathbf P_y$ (`reversible`, LP §4.1, Corollary 4.4, p. 102).
Both conclusions include $x=y$.

*Needs:* §§1.2, 3.1–3.2, Tau Ceti measurable lists, Mathlib reversal, uniqueness of paths and pushforwards.

## Worked examples

**A weighted triangle.** Let $c(0,1)=1$, $c(0,2)=2$, $c(1,2)=3$
with no self-conductances. The three spanning trees have weights
$2,3,6$, so the branch from $0$ to $1$ goes directly with probability
$5/11$ and through $2$ with probability $6/11$.

Check the same numbers using the walk. With target $\{1\}$ the
probability of a return to $0$ before the hit, after at least one step,
is $(2/3)(2/5)=4/15$. The diagonal factor is $15/11$. The direct branch
has mass $(15/11)(1/3)=5/11$. The branch through $2$ has mass
$(15/11)(2/3)\cdot1\cdot(3/5)=6/11$. In reverse, the diagonal factor at
$1$ is $1/(1-(3/4)(3/5))=20/11$. Hence the direct branch has mass
$(20/11)(1/4)=5/11$ despite the different first-step probabilities.

**The normalizer.** Take root $1$ in the same example. The two
nonroot weights have product $3\cdot5=15$, and §2.1 gives
$F_{\{1\}}([0,2])=15/11$. Their quotient in §3.2 is $1/11$.
Choosing root $0$ replaces the product by $4\cdot5=20$ and the
Green factor by $20/11$, leaving the same normalizing constant.

## Scope and ownership

Use the finite network and walk from ElectricalNetworksAndRandomWalks §1.1
and the tree law and first-entrance theorem of
UniformSpanningTreesAndTransferCurrents §§1.1, 4.2, all implemented in
Tau Ceti. The single-target diagonal visit calculation of
ElectricalNetworksAndRandomWalks §3.1 is compatible with §2.1. Here the
target grows after every vertex, and the required result is invariance
of the product. FirstPassagePercolationShapeTheorem §2.2 uses path extraction
by `bypass` without a chronological law.

This roadmap concerns finite undirected conductance networks, a fixed
order and a walk per start. Adaptive schedules, the cycle-popping
coupling by stacks of instructions, infinite forests, planar scaling
limits and identification with SLE are outside its scope.

## Exact supplier contracts

### From Tau Ceti

- In `TauCeti.ElectricalNetwork` use `walk`,
  `walk_apply_of_weight_eq_zero` for the degenerate one-vertex case,
  `toReal_walk_apply_singleton` for positive vertex weight,
  `adj_of_walk_apply_singleton_ne_zero` for **distinct** successive
  vertices and `ae_forall_exists_apply_eq` for coverage on finite
  preconnected networks. Use `reaches_walk_of_reachable` to reach a
  fixed target with positive probability in some number of steps.
  The summability hypothesis follows from
  `isLocallyFiniteNetwork_of_finite` and
  `IsLocallyFiniteNetwork.tsum_ofReal_cond_ne_top`.
- Use `TauCeti.Probability.markovChainLaw`,
  `TauCeti.Probability.markovChainLaw_dirac_ae_apply_zero` for the start,
  `TauCeti.Probability.measurable_hittingAfter_coord` for the hitting time,
  `MeasureTheory.Measure.markovChainLaw_setOf_forall_apply_eq` on
  consecutive times and `ProbabilityTheory.Kernel.ae_forall_apply_singleton_ne_zero`.
  In the latter namespace use `meanHittingTime_def` and
  `meanHittingTime_dirac_ne_top` with the finite-state reachability
  criterion of §2.1.
- In `MeasureTheory.Measure` use `occupationMeasure` for the coordinate
  process and `Function.hittingAfter` starting at zero. Each coordinate
  is measurable, as are the survival events by measurability of the
  hitting time. Use `occupationMeasure_apply_singleton` for the series,
  `occupationMeasure_apply_eq_lintegral_encard` for the visit count and
  `occupationMeasure_univ` with `ProbabilityTheory.Kernel.meanHittingTime_def`
  for the total mass. For the diagonal check in §2.1,
  `markovChainLaw_setOf_lt_encard_before_hittingAfter` gives the geometric
  tail of the number of visits from a starting vertex outside $S$ back
  to itself before absorption.
- Use `TauCeti.instDiscreteMeasurableSpaceList` on countable spaces
  with measurable singletons and `TauCeti.measurable_list_map` to
  read a fixed list of coordinates.
- `SimpleGraph.mem_spanningTrees` characterizes edge subsets giving
  trees via `fromEdgeSet`. Use `TauCeti.ElectricalNetwork.ust`,
  `isProbabilityMeasure_ust` under connectedness,
  `ust_real_singleton_of_mem`, `ust_real_singleton_of_notMem` and
  `map_firstEntranceTree` for the comparison with Aldous–Broder.

### From Mathlib

Use `Function.hittingAfter_le_iff` for the survival event,
`ENNReal.tsum_toReal_eq` for the series of finite terms and
`ENNReal.summable_toReal` when the total mass is finite.
Use `List.Perm` and `List.destutter`, `Function.hittingAfter`,
`SimpleGraph.Walk.bypass`, `bypass_isPath`, `support_reverse`,
`IsPath.reverse` and `SimpleGraph.IsTree.existsUnique_path`.
Use `measurable_from_prod_countable_left` to partition by a countable
second coordinate, `MeasureTheory.Measure.pi_pi` for the mass of a rectangle
and `MeasureTheory.Measure.map_map` for composition of the path laws.

## References

- **LP.** Russell Lyons and Yuval Peres, [*Probability on Trees and
  Networks*](https://rdlyons.pages.iu.edu/prbtree/), Cambridge University
  Press, 2016, §4.1. In the authors' hardback version of 8 November 2016
  see p. 97 for loop erasure, Wilson's method and Theorem 4.1, and
  pp. 101–102 for Corollaries 4.3–4.4. Theorem 4.1 covers finite
  irreducible chains. We take its conductance specialization and use
  the path probability argument of L.
- **L.** Gregory F. Lawler, [*Topics in loop measures and the loop-erased
  walk*, lecture notes of 22 March 2017](https://www.math.uchicago.edu/~lawler/fall16.pdf#page=11),
  §3, Propositions 3.1–3.4 and Exercise 3, on last visits, the boundary
  factor and permutation invariance. See [§4.4, Proposition 4.7](https://www.math.uchicago.edu/~lawler/fall16.pdf#page=22)
  for Wilson's algorithm and the probability of a prescribed rooted tree.
  In that notation $A=V\setminus S$ and $G_A$ counts visits inside
  $A$ before leaving it.
- David Bruce Wilson, [*Generating random spanning trees more quickly
  than the cover time*](https://doi.org/10.1145/237814.237880),
  STOC 1996, 296–303.
