# Roadmap: simple random walk on Bienaymé–Galton–Watson trees

**Summary.** How fast does simple random walk escape on a surviving
Bienaymé–Galton–Watson (BGW) tree? Let the offspring law on the natural numbers
have masses $p_k$, mean $m>1$ (possibly infinite) and extinction probability
$q$. For almost every surviving tree, start at its root and let $X_n$ be the
vertex visited at time $n$. Almost surely for this walk,
$$
  \lim_{n\to\infty}\frac{|X_n|}{n}
  =\sum_{k\ge 0} p_k\frac{k-1}{k+1}
                   \frac{1-q^{k+1}}{1-q^2} >0.
$$
Here $|x|$ is distance from the initial root. Without leaves this is simply the
mean of $(k-1)/(k+1)$ under the offspring law. With leaves, time spent in
finite branches affects the answer.

Give the root one extra child with an independent BGW descendant tree. For every
offspring law, the sequence of unordered rooted trees seen by the walker on this
augmented tree is stationary. For $m>1$, conditioning the augmented tree to be
infinite makes that sequence ergodic. The formula comes from the resulting
degree frequencies. Avoiding the extra edge transfers the speed to the ordinary
tree.

Tau Ceti supplies the BGW law and the walk on a tree with unit conductances.
LocalWeakConvergenceOfGraphs supplies rooted graph observations.
PercolationOnGaltonWatsonTrees gives the branching number on survival, which
turns the transience theorem in Tau Ceti into escape from every bounded level.
Layer 1 builds the stationary observations, Layer 2 proves ergodicity and
Layer 3 computes and transfers the speed.

## Conventions

* Use the pinned locally finite plane trees with root the empty word, children
  numbered from $1$, and $|x|$ the word length. Retain the addresses throughout
  a walk. Forget their labels and the child order in each observation.
* Write $G$ for the BGW tree law of the probability measure $\nu$ on $\mathbb N$,
  $p_k=\nu\{k\}$, $f(s)=\sum_k p_k s^k$, $m=\nu.\mathrm{offspringMean}$ and
  $q=\nu.\mathrm{extinctionProb}$. Thus $q$ is the probability of a finite tree.
  Denote the event of an infinite tree by $S$ (`survival`). Use normalized
  restriction for conditioning on positive mass. Keep restrictions unnormalized
  in identities that include zero-probability cases.
* Use all product Borel spaces. The walk starts at time zero with the root and
  takes uniform neighbour steps. An isolated root holds forever. All powers,
  subtractions and divisions in the speed formula are real after casting the
  indices. LP denotes the edition under References.

## Layer 1: the tree seen from the walker

### 1.1 Paths in labelled trees

Define `walkLaw T` on sequences of words by projecting the Markov chain law of
the walk of `T.biasedNetwork 1` from vertices to addresses. For every tree
prove it is a probability law supported on walks as in Conventions. Give
the prefix probabilities. An admissible prefix starting at the root has mass
the product of the reciprocals of the degrees at its departure vertices,
using factor one at an isolated root. Other prefixes have mass zero.

Prove `measurable_walkLaw` and define `joint μ`, the law of the tree and this
path for a probability law $\mu$ on trees. For Borel sets $D$ of trees and
$B$ of paths, prove `joint_rect`
$$
    \mathrm{joint}(\mu)(D\times B)=\int_D \mathrm{walkLaw}(T)(B)\,d\mu(T).
$$
Prove `ae_joint_iff`. A measurable event has full joint measure exactly when
for $\mu$-almost every tree its path section has full walk measure.
For the proof, vertex and edge
tests at fixed words involve finitely many coordinates, as do the successive
degrees. Extend from the countable prefix tests by a monotone class argument,
then use integration against a measurable family of probability measures.

*Needs:* Tau Ceti `TauCeti.LocallyFiniteTree.biasedNetwork_cond_dropLast`,
`graph_biasedNetwork_adj`, `TauCeti.ElectricalNetwork.walk_apply_singleton`,
`walk_apply_of_weight_eq_zero` and
`TauCeti.Probability.markovChainLaw_map_prefix_apply_singleton`; Mathlib
`MeasureTheory.Measure.bind` and integration of nonnegative functions.

**Check.** At a non-root vertex with no children the sole step returns to its
parent with probability one.

### 1.2 Observations at a moving root

Define `view T u` as the rooted class of the address graph at $u$.
At the empty address this is the supplier's projection forgetting order.
Prove joint measurability and that `degree`, the root degree of any
representative, is well defined and measurable. Prove `degree_view` for
vertices $u$. It gives the child count plus one exactly off the root.
Prove `measurable_observations` for `seen`, the sequence of views along a path,
and the degree test. Write `environment μ` for the image of `joint μ` by `seen`.

Also construct `edgeView`, the record of a tree rooted at the departure
vertex with the destination marked, for adjacent addresses. Prove it measurable.
Show that the measurable forgetful and reversal maps of LocalWeakConvergenceOfGraphs
§3.1 send this record to `view T u` and `edgeView T v u`, respectively, when
the walk steps from $u$ to $v$. In `edgeView_spec`, extend both maps to Baire
space with constant defaults off the supplier's Borel set of two-root records.
Only their values on tree edges enter the first-step law. For a fixed valid
address $u$ the original tree truncated at height $|u|+r$ determines the rooted
radius-$r$ ball there, with the mark retained if visible. Invalid words are
isolated. The radius-one code gives the degree.

*Needs:* §1.1; LocalWeakConvergenceOfGraphs §§1.1–1.2, 3.1, 4.1; Tau Ceti
`TauCeti.LocalWeakConvergence.Model.traceAt`.

### 1.3 Augmentation and survival

Construct `joinTree T U` by appending $U$ as the last child of the root of
$T$. Prove measurability, identify each child and show that the result survives
exactly when either input survives. The law $A$ (`augmented`) joins two
independent trees of law $G$. It is a probability law. Prove `root_children`.
On restriction to root degree $k+1$, the ordered child subtrees have joint law
$p_k G^{\otimes(k+1)}$. In particular the root always has positive degree.
Derive $A(S)=1-q^2$ and `surviving_root`
$$
    A(S\cap\{\deg(o)=k+1\})=p_k(1-q^{k+1}).
$$
Use the branching property of the first input and independence of the second.
This is LP p. 569 and (17.5) on p. 571, with the extra child placed last.

*Needs:* Tau Ceti `TauCeti.prune`, `MeasureTheory.Measure.bgwLaw`,
`map_restrict_rootDegree_bgwLaw` and `bgwLaw_isFinite`; Mathlib product measures.

**Check.** For $p_0=p_3=1/2$ the unconditioned augmented root has degrees
one and four with equal probabilities. Size bias of the offspring number
would lose the first of them.

### 1.4 Reversibility and stationarity

Prove `first_edge`. The marked first edge has the law of the joining edge
between independent trees of law $G$, directed from the first to the second.
Conditional on $k+1$ children, move the chosen child to the last position,
keeping the others in order. The product law is unchanged. Forgetting the
order now identifies the two marked trees. Swapping the two independent
inputs reverses the mark, so the two successive views have symmetric joint
law (`reversible_pair`).

Prove `stationary`. The one-sided left shift preserves `environment A`.
For a test on the first $l+1$ views through radius $r$, its walk probability
from a given vertex depends only on the rooted ball of radius $l+r$ there.
All departure degrees are visible in this ball. Condition on the first step,
use the equality of the two single-view laws and extend by cylinders.
Prove `stationary_surviving` by the same argument on conditioning by $S$
whenever $A(S)>0$, since infinitude of the observed component is measurable and
unchanged by rerooting. This proves LP Theorem 17.11 for all offspring laws.

*Needs:* §§1.1–1.3; Tau Ceti `TauCeti.Probability.shift`; Mathlib uniqueness of
finite measures on a generating π-system.

**Check.** For deterministic offspring two the ordinary root degree starts
at two and becomes three after one step. The augmented root has degree three
at every step.

## Layer 2: escape and ergodicity

### 2.1 Escape on survival

For $m>1$, prove $q<1$. Under each of $G$ and $A$, almost every tree in
$S$ has branching number greater than one and simple random walk transient at
every vertex. Prove `escape`. For almost every such tree the walk almost surely
has $|X_n|\to\infty$. For $G$ use the branching number theorem on survival.
For $A$, among its finitely many children some subtree survives on $S$.
Apply the ordinary result to every surviving child using §1.3, then compare
branching numbers. Use the walk theorem at bias one and finiteness of every
bounded level set. No integrability of the offspring number enters.

*Needs:* §§1.1, 1.3; PercolationOnGaltonWatsonTrees §3.6; Tau Ceti
`MeasureTheory.Measure.extinctionProb_eq_one_iff`, `extinctionProb_le_one`,
`TauCeti.LocallyFiniteTree.branchingNumber_child_le`,
`isTransient_walk_biasedNetwork_of_lt_branchingNumber`,
`connected_graph_biasedNetwork`, `isLocallyFiniteNetwork_biasedNetwork`,
`TauCeti.ElectricalNetwork.IsLocallyFiniteNetwork.isIrreducible_walk` and
`ProbabilityTheory.Kernel.IsTransient.ae_forall_finite_setOf_mem`.

### 2.2 Keeping the old paths

For any $T,U$, restrict the path law of `joinTree T U` to `avoids T`, the
paths never taking the new edge. Prove `avoid_density` for all input trees.
The density relative to `walkLaw T` is the measurable function `avoidWeight`
given by $(d/(d+1))^N$ for finite $N$ and zero otherwise. Here $d=\deg_T(o)$
and $N$ counts the times $i\ge 0$ at which $X_i$ is the root. This gives
independence from $U$ (`avoid_independent`). If the walk on $T$ is transient
at the root, prove `avoid_equivalent`. This restricted measure and `walkLaw T`
then have the same null sets.

The counts through time $n$ are measurable, and their supremum gives $N$.
First require avoidance through time $n$ and test a prefix ending by time $n$.
Sum the prefix formula over extensions to time $n$, weighting by the same
power with departures before $n$. Pass to the limit by dominated convergence,
then extend to all events. The transient case has $d>0$ and $N<\infty$ almost
surely. If $d=0$ the restriction is zero.

*Needs:* §§1.1, 1.3; Tau Ceti
`ProbabilityTheory.Kernel.IsTransient.ae_forall_finite_setOf_mem`,
`TauCeti.LocallyFiniteTree.connected_graph_biasedNetwork`,
`isLocallyFiniteNetwork_biasedNetwork`,
`TauCeti.ElectricalNetwork.IsLocallyFiniteNetwork.isIrreducible_walk`;
Mathlib `MeasureTheory.Measure.withDensity`, dominated convergence and uniqueness on cylinders.

### 2.3 The first entrance into a new level

Assume $m>1$. Let $P$ denote `joint A`, before conditioning. Let $K$
(`killed`) be the finite measure on tree-path pairs obtained by sampling $T$
from $G$ and using the unnormalized restriction in §2.2 with a leaf attached.
Prove its mass $\alpha$ (`noReturn`) is positive by §§2.1–2.2.
Write $\tau_d$ for first hitting time of depth $d$, infinite if missed.
On $\{\tau_d=n\}$ with $d>0$, let $H_n$ mean the path never visits the
parent of $X_n$ from time $n$ onwards. On this event take `below n`, the
descendant tree at $X_n$ and the path from time $n$ with the common prefix
$X_n$ removed. Prove measurability of these maps and events.

Prove `fresh`. Let $B$ be determined by the radius-$r$ observations at times
$0,\ldots,l$ and let $d>l+r$. Write $B$ also for its preimage under `seen`.
Then
$$
 (\mathrm{below}_n)_*\big(P|_{B\cap\{\tau_d=n\}\cap H_n}\big)
     = P(B\cap\{\tau_d=n\})\,K.
$$
Condition on the truncation at depth $d$ and the path through first entrance.
The truncation specifies every earlier departure degree and all observations
in $B$. The subtrees at level $d$ are independent with law $G$ by applying
the branching property at level $d-1$ separately in each child tree.
The prefix probability has no dependence on these subtrees. Until it hits
the parent, the future walk uses exactly the transition weights of a walk
in the selected subtree with one extra edge at its root. Verify on finite
future prefixes avoiding that edge, let the avoidance horizon grow, and
extend by cylinders. Conditioning first on survival would bias the unseen
subtrees.

*Needs:* §§1.1–1.3, 2.1–2.2; Tau Ceti
`MeasureTheory.Measure.map_foldl_child_restrict_setOf_truncate_eq_bgwLaw`;
Mathlib continuity of finite measures from above.

### 2.4 Ergodicity on the sequence of rooted classes

For $m>1$ prove `ergodic_surviving`. The shift is ergodic under the law
$Q=\mathrm{environment}(A(\cdot\mid S))$. The following one-sided argument
uses the fresh-subtree idea of LP Proposition 17.12.

Let $E$ be an invariant measurable event of the views. Approximate it under
$Q$ in symmetric difference by events $C_j$ of finitely many views of finite
radius. These events form a generating algebra by restriction of ball codes.
Choose $t_j$ so large that under $K$, the path from $t_j$ onwards stays at
depth greater than the observation radius of $C_j$ except on mass at most
$1/j$. Indeed $K$ gives no mass to finite trees, since in a finite tree
the added edge is eventually taken almost surely (uniform positive chance
in a fixed number of steps from every vertex). Apply §§2.1–2.2 on the rest.

For any fixed $B,d,n$ as in §2.3, let $F=B\cap\{\tau_d=n\}\cap H_n$.
Up to null sets $F$ implies survival by the same finite-tree argument.
Replace $E$ on $F$ by $C_j$ observed from time $n+t_j$. The error in
$P$-mass is at most $A(S) Q(E\triangle C_j)$ by invariance and stationarity.
On $F$, apart from the depth error, those tests are exactly $C_j$ observed
from $t_j$ in the descendant tree. By §2.3 their masses equal
$P(B\cap\{\tau_d=n\})$ times the same number
$K(\mathrm{seen}^{-1}(\mathrm{shift}^{-t_j} C_j))$ up to an error tending
to zero. This number converges to a constant $c$ by taking $B$ the whole
space and $d=n=1$. Hence
$P(E\cap F)=c P(B\cap\{\tau_d=n\})$ for all these choices.

Sum over $n$ and use escape on survival to get
$Q(E\cap B)\ge c Q(B)$. The inequality extends from the algebra by monotone
classes. For the complementary event the same proof gives constant
$\alpha-c$ by §2.3. At least one constant is positive. Testing against the
opposite event gives triviality.

*Needs:* §§1.2–1.4, 2.1–2.3; Mathlib `Ergodic`, finite measure approximation
by a generating algebra and the monotone class theorem.

## Layer 3: speed

### 3.1 Radial drift on a transient tree

For any tree transient at its root, prove `drift`. Along almost every path
the following difference tends to zero as $n\to\infty$ (LP (13.5)).
$$
   \frac{1}{n}\left(|X_n|-\sum_{i=0}^{n-1}
         \left(1-\frac2{\deg X_i}\right)\right).
$$
A departure from a non-root has one inward choice and all others outward.
The actual conditional drift at the root is one. Prove the sum of the
increments centered by their actual drifts has second moment at most $4n$
by expanding and summing each cross term over the last step. Use Chebyshev
and Borel–Cantelli at square times for every positive rational tolerance,
then interpolate using the bound two on each centered increment. Transience
makes the root correction a finite sum.

*Needs:* §§1.1–1.2; Tau Ceti
`ProbabilityTheory.Kernel.IsTransient.ae_forall_finite_setOf_mem`,
`TauCeti.LocallyFiniteTree.connected_graph_biasedNetwork`,
`isLocallyFiniteNetwork_biasedNetwork`,
`TauCeti.ElectricalNetwork.IsLocallyFiniteNetwork.isIrreducible_walk`;
Mathlib Chebyshev inequality and first Borel–Cantelli lemma.

### 3.2 Frequencies and speed for the augmented tree

Assume $m>1$. For $A$-almost every tree in $S$, along almost every walk
prove `frequencies`. Simultaneously for all $k\ge 0$, the fraction of times
$i<n$ with degree $k+1$ tends to
$p_k(1-q^{k+1})/(1-q^2)$. Prove `speed_augmented`, convergence of
$|X_n|/n$ to `speed ν` from the Summary. Apply the pointwise ergodic theorem
under $Q$ to each degree indicator and separately to the bounded drift.
Evaluate using §1.3, pull back to paths, use §3.1 and separate the almost
sure quantifiers. Absolute convergence follows by domination by the
conditional degree probabilities.

Prove `speed_pos`. Multiply the formula by $1-q^2$. Expanding
$(k-1)/(k+1)=1-2/(k+1)$ and integrating the nonnegative generating
series termwise gives
$$
     (1-q^2)\,\mathrm{speed}(\nu)
       =1-q^2-2\int_q^1 f(s)\,ds=2\int_q^1(s-f(s))\,ds.
$$
Here $f(q)=q$ and $f(s)<s$ on $(q,1)$, since $m>1$ excludes the law with unit
offspring almost surely. For $p_0=0$, the formula `speed ν` reduces to
$\sum_k p_k(k-1)/(k+1)$ since zero is already a fixed point and $q$ is
the least one in $[0,1]$. This algebraic check (`speed_leafless`) even
applies to the deterministic one-child law.

*Needs:* §§1.1–1.3, 2.1, 2.4, 3.1; Tau Ceti
`Ergodic.ae_tendsto_birkhoffAverage_integral`,
`TauCeti.Probability.pgf`, `MeasureTheory.Measure.pgf_extinctionProb`,
`eq_extinctionProb_or_eq_one_of_le_pgf`, `isLeast_extinctionProb` and
`TauCeti.Probability.pgf_zero`; Mathlib integration of nonnegative
series and integrals of powers.

### 3.3 Transfer to the ordinary tree

Prove `speed_bgw` for $m>1$ with the two successive almost sure quantifiers
of the Summary. Apply §3.2 to the joined tree and separate the input laws.
For $G$-almost every surviving $T$ the tree is transient and for almost every
$U$ the conclusion holds on their join. Restrict its paths to those avoiding
the new edge and apply §2.2. The addresses on these paths are unchanged and
so are their lengths. This gives the transfer in LP Exercise 17.6 and handles
leaves with the conditioning of LP p. 572.

*Needs:* §§1.1, 1.3, 2.1–2.2, 3.2; Mathlib Fubini for almost sure events.

## Worked examples

* For constant offspring $b\ge 2$ the speed is $(b-1)/(b+1)$.
* For $p_1=p_2=1/2$ it is $1/6$. For $p_0=p_3=1/2$ the mean remains
  $3/2$, but $q=(\sqrt5-1)/2$ and the speed is $(7-3\sqrt5)/8$.
  Indeed the limiting fraction of visits to leaves is $1/(2(1+q))$,
  and other visits have drift $1/2$ (LP p. 572).

## Scope and ownership

This roadmap owns the joint tree and address-path law, moving observations,
the augmented law, its stationarity, its ergodicity on survival and the
speed results. Ergodicity concerns the sequence of unordered rooted views.
It makes no assertion about shifting a sequence that retains the original
vertex addresses. The tree law, rooted space and fixed-tree network walk
belong to the suppliers. The speed results in
EntropySpeedAndLiouvillePropertyOfRandomWalks concern groups. Limit rays,
harmonic measure and its dimension, and speed for biased walks lie outside
this scope.

## Exact supplier contracts

### From LocalWeakConvergenceOfGraphs

* §§1.1–1.2 give ball records, their restriction and the Borel space of
  rooted classes. Use the numbering of the pinned observation module for all
  records. The prototype uses the range of its unmarked records for the
  supplier's `Rooted`.
* §3.1 supplies the measurable operations on doubly rooted records.
  §4.1 supplies the address graph, distance and projection at the original root.
  The prototype reproduces the address relation and its finiteness proof.

### From PercolationOnGaltonWatsonTrees

* §3.6 gives $\mathrm{br}(T)=m$ almost surely on survival, including
  infinite mean. It concerns ordinary trees.

### From Tau Ceti

* `MeasureTheory.MeasurableSpace.List` supplies the measurable space on words.
* `Combinatorics.Tree.LocallyFinite` and
  `Probability.GaltonWatson.{Tree,BranchingProperty,SubtreeIndependence}`
  give the degree fields, pruning, child maps, ordinary law and conditional
  independent subtrees at fixed depths. `GenerationSize` and `Extinction`
  give the tree extinction probability and fixed point inequalities.
* `Combinatorics.SimpleGraph.LocalWeakConvergence.Observation` supplies
  `Model`, `Model.traceAt` and restriction of finite observations.
* `Combinatorics.ElectricalNetwork.Infinite.Tree.{Biased,Lyons}` gives the
  network, its local finiteness and connectivity at bias one and transience
  below the branching number. `Combinatorics.Tree.BranchingNumber` compares
  a child's branching number with that of the tree.
  `Combinatorics.ElectricalNetwork.RandomWalk` supplies the transition
  probabilities, holding at zero weight and irreducibility.
* `Probability.Process.{MarkovChain,PathLaw.Basic}` gives the path measure,
  prefix formula and shift. `Probability.MarkovChain.Recurrence` gives
  finitely many visits to finite sets in the irreducible transient case.
  `Probability.Ergodic.PointwiseErgodic` gives the pointwise limit of
  Birkhoff averages for an ergodic probability and an integrable function.

### From Mathlib

Use product and subtype measurable spaces, finite measure uniqueness and
monotone classes, conditioning, integration, almost sure convergence and
the measure-preserving and ergodic predicates.

## References

Russell Lyons and Yuval Peres, [*Probability on Trees and Networks*](https://rdlyons.pages.iu.edu/prbtree/),
corrected paperback version of 19 August 2026. See (13.5), p. 429, and
Theorem 17.4, p. 563, for radial drift. See Theorem 17.11, p. 569,
Proposition 17.12, p. 570, and Theorem 17.13, Exercises 17.6–17.7 and
(17.5), pp. 571–572, for augmentation, regeneration, speed and conditioning.
LP starts §17.3 with nonconstant offspring and no leaves and discusses
leaves after Theorem 17.13. The routes here prove the stated generality
directly, using one-sided observations and bounded drift even for infinite mean.
