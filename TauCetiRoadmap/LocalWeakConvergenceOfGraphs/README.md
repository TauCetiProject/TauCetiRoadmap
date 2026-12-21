# Roadmap: local weak convergence of graphs

**Summary.** Pick a vertex of a finite graph uniformly, keep its connected component and
forget the labels. Which rooted graphs describe the view from that vertex as the graph
grows? This roadmap constructs the Polish space of connected locally finite rooted simple
graphs up to isomorphism, identifies weak convergence by finite neighbourhoods, and proves
that every limit of uniform rootings satisfies the mass-transport principle. In a random
graph, the distribution seen by a uniform vertex **given the graph** is itself random.
Two independent choices of vertex in the same graph test whether this distribution
concentrates.

The applications give convergence in probability of the entire empirical rooted law.

* In the binomial random graph with $n p_n\to c\in[0,\infty)$ the limit is a
  Bienaymé–Galton–Watson (BGW) tree with Poisson($c$) offspring, with the order of the
  children forgotten.
* For $p_n=c/n$ with fixed $c>1$, restricting the root to the largest component gives
  the same tree conditioned on survival. Restricting it to the complement gives a
  Poisson($cq$) BGW tree, where $q<1$ is the extinction probability.
* In a uniform labelled tree on $n$ vertices the limit is the critical Poisson Kesten
  tree, with the spine and child order forgotten.

Mathlib supplies simple graphs and their binomial law. Tau Ceti supplies independent edge
patterns and locally finite plane trees. BienaymeGaltonWatsonTrees gives the branching and
spine laws. MarkovBranchingTrees represents unordered trees by their successive balls.
BranchingProcessesAndRandomGraphs gives the giant's asymptotic size, while
SpanningTreesAndShortestPaths supplies the Prüfer correspondence used to count simultaneous
neighbourhoods in labelled trees.

Layer 1 constructs the rooted space. Layer 2 treats sampling and concentration, Layer 3
mass transport, and Layer 4 the projection of ordered trees and a disjoint-ball criterion.
Layers 5 and 6 apply these to binomial graphs and Cayley trees independently.

## Conventions

* Use `SimpleGraph V` for $V$ in `Type`. A representative can be disconnected, and only
  the root component is observed. Local finiteness means that each neighbour set is
  finite, equivalently there exists a `SimpleGraph.LocallyFinite` instance. No uniform
  degree bound is implicit. Rooted isomorphisms match the roots and all distinguished
  vertices. They preserve and reflect adjacency.
* $B_r(G,v)$ is **induced** on the vertices at extended distance at most $r$ from $v$.
  Mathlib's ball is open, so use `G.induce (G.ball v (r + 1))` for $r\in\mathbb N$.
  Write $C_{r,i}$ for the event that the radius-$r$ ball has code $i$.
  Numbering the classes is an implementation choice. All results about a presented
  graph must also be usable with rooted isomorphism in place of codes.
* Use Borel measures. In limits of graph laws the vertex set is `Fin n` and the input
  measures $P_n$ are probability laws for all sufficiently large $n$. This allows the
  zero tree measure at $n=0$. Limits are probability measures. Convergence in probability
  to a constant means that for every $\varepsilon>0$ the $P_n$-probability of absolute
  error greater than $\varepsilon$ tends to zero. No joint realization is assumed.
* A choice of eligible vertices can depend on the input. Frequencies are divided by the
  eligible count. An empty choice gives the zero measure, including when $n=0$. Every
  assertion of convergence to a probability law must account for such choices.

## Layer 1: the rooted space

### 1.1 Finite observations

Construct `Model`, a graph, root and witness of local finiteness. Prove that $B_0$
is the singleton root, that all balls are finite and connected, and that distances
**from the root** in each ball agree with the original distances. For $s\le r$ the
radius-$s$ ball inside the radius-$r$ ball is canonically isomorphic to the
radius-$s$ ball. The root component is the increasing union of these balls, hence
countable. Use induction by adding neighbours, and shortest paths to the root.

If given a second vertex $w$, mark it exactly when it lies in the ball.
Use all presentations on `Fin k` for all $k$ with a root and at most one mark
(`Piece` and `Presents`). Number these presentations injectively by natural numbers
and take the minimum over presentations of a ball (`traceAt`). Prove attainment
(`exists_presentation`) by labelling the finite vertex set. Prove that equality of
codes at radius $r$ is equivalent to an isomorphism of the two rooted balls respecting
the retained mark. Restrict the isomorphism to deduce `traceAt_restrict` at all
$s\le r$. Prove that dropping the mark is a function of the code at the same radius.
See [H] Definitions 2.1–2.3, pp. 48–49, for the unmarked objects.

*Needs:* Mathlib `SimpleGraph.ball`, `SimpleGraph.ball_top`, `SimpleGraph.induce`,
`SimpleGraph.Iso`, `SimpleGraph.ConnectedComponent.supp`, `exists_injective_nat`,
`Nat.sInf_mem`.

**Checks.** At radius one the middle vertex of a three-vertex path and a vertex of a
triangle give distinct observations. Keeping only edges incident to the root would
identify them. In a two-vertex edge marked at the opposite end the mark is invisible
at radius zero and visible at radius one.

### 1.2 Isomorphism classes and topology

The unmarked record `Model.record` lists the codes by radius. Take `Rooted` to be its
range with the subspace topology and measurable space from $\mathbb N^{\mathbb N}$.
The map `Model.toRooted` passes to the class. Prove `traceAt_eq_iff` for records
with or without a mark. Equality is equivalent to an isomorphism of the two root
components matching the roots and the predicates “this vertex is the mark”. An
unreachable mark is indistinguishable from no mark. For the reverse construction
choose isomorphisms at increasing radii and successively pass to infinite subsequences
with constant restrictions at each fixed radius. The stabilized maps and their inverses
agree on overlaps. This is [H] Lemma A.11, pp. 466–467, with the same argument for marks.

Prove `isClosed_range_record`. A point in the closure specifies a realizable ball at
each height and each successive pair agrees under restriction. Identify each smaller
ball with the induced inner ball in the next, relabelling new vertices by pairs of
their first radius and an index. Take the union. Any path lies in some finite stage,
so root distances stabilize. A vertex at depth $s$ has its full neighbour set by stage
$s+1$. This gives a locally finite representative ([H] Lemma A.13, pp. 467–468).
Deduce Polishness by closedness and identify the inherited σ-algebra with the Borel
one. The cylinders `cylinder r i` form a countable clopen basis and generate it. For
each $r$ the attained codes partition the space into these cylinders.

Give the compatible complete ultrametric `localDist`, zero at equality, otherwise the
reciprocal of the first differing radius ([H] Definition 2.5 and Propositions A.10,
A.12). Prove the metric axioms. The first difference is positive since all unmarked
zero-balls agree. Prove `localDist_spec`, which gives the strong triangle inequality
and identifies the closed ball of radius $1/(r+1)$ about a point with its $r$-cylinder.
Cauchy sequences stabilize at each coordinate and give a point of the closed range.

Prove `isCompact_boundedDegree` for the set `boundedDegree d` of classes with degree
at most $d$ everywhere. A violation is witnessed at finite radius and each radius has
only finitely many possible balls under this bound. Embed in the product of those
finite coordinate sets and use closedness.

*Needs:* §1.1; Mathlib `IsClosed.polishSpace`, product and subtype topologies and
Borel spaces, compactness of products of compact spaces.

**Checks.** An isolated root with any disjoint locally finite graph gives the
singleton class. The triangle and rooted path of §1.1 have distance $1$. A path
of length two rooted at an end and an edge rooted at an end have distance $1/2$.
Stars rooted at their centres with strictly increasing degrees have no convergent
subsequence.

### 1.3 Laws determined by balls

Prove that two probability measures agreeing on all cylinders agree everywhere,
and `weak_iff_cylinders`. For probability laws $\mu_n,\mu$, convergence against all
bounded continuous real tests is equivalent to $\mu_n(C_{r,i})\to\mu(C_{r,i})$ for
each $r,i$. State the bridge to weak convergence in `ProbabilityMeasure Rooted`.
This extends [H] Theorem 2.7, p. 51, from empirical laws to all laws. For
uniqueness see the statement of [H] Proposition A.15, p. 469. The sets of graphs
sharing a radius-$r$ ball with some member of a set decrease to its closure.

Route. Cylinder indicators are continuous. For the converse and a bounded continuous
test $f$, cover by basic cylinders of oscillation at most $\delta>0$. Keep finitely
many with union of $\mu$-mass greater than $1-\delta$, removing contained cylinders
to make them disjoint. Replace $f$ on each by one value there. The lost mass for
$\mu_n$ has limsup at most $\delta$. For uniqueness, use the generating π-system
of cylinders together with the empty set. Two intersecting cylinders are nested.

*Needs:* §1.2; Mathlib `ProbabilityMeasure.tendsto_iff_forall_integral_tendsto`,
uniqueness of finite measures and continuity from below.

## Layer 2: Benjamini–Schramm convergence

### 2.1 Uniform root, empirical measure and averages

For a finite graph $G$ and eligible vertex set $S$, define `atVertex` and `empirical`,
the sum of the Dirac masses of the rooted classes at $v\in S$, divided by $|S|$.
Prove the mass, integral and cylinder counting formulas, invariance under relabelling
of the graph together with $S$, and the weighted mixture formula for a disjoint union
of root sets. All choices see the full component in $G$. On graphs with a chosen
set $S(G)$, integrate the empirical law against the input measure to obtain `annealed`.
Prove measurability on each finite input type and the corresponding averaged integral
and cylinder formulas. The mass of the average is the probability of nonempty $S$.
For the whole vertex set use `allVertices`.

For a sequence of deterministic nonempty finite graphs (allowing varying vertex types),
define `BenjaminiSchramm` as weak convergence of the uniform empirical laws to a
probability law. Deduce the ball-frequency criterion `benjaminiSchramm_iff` from §1.3.
For random inputs distinguish the weak convergence of the averages from
`LocallyInProbability`, convergence in probability of the random empirical frequencies
`freq` for every $C_{r,i}$ to the corresponding mass of a fixed limit $\mu$.
Prove `locallyInProbability_iff_tests`, equivalence to convergence in probability of the
empirical integral of each bounded continuous test to its $\mu$-integral. Apply the
finite disjoint approximation in §1.3, using a union bound for simultaneous closeness of
the finitely many frequencies and the total mass bound one. In particular emptiness
has vanishing probability, by the zero-radius test. See [H] Definitions 2.6 and 2.11
and Theorem 2.15 for all vertices. The same proof treats graph-dependent subsets.

*Needs:* §1.3; Mathlib `Measure.dirac`, `Measure.bind` and finite measure sums.

**Checks.** The disjoint union of an edge and an isolated vertex puts masses $2/3$
and $1/3$ on the two rooted classes. Choosing only the middle vertex of a three-vertex
path leaves its observed degree equal to two. Empty sets have empirical mass zero.

### 2.2 The two-root criterion

Let $p_A$ be the random empirical mass of cylinder $A$. Prove
`locallyInProbability_iff_two_roots`. For all cylinder pairs $A,B$ require

$$
\mathbb E p_A\longrightarrow\mu(A),\qquad
\mathbb E[p_A p_B]\longrightarrow\mu(A)\mu(B).
$$

These conditions together are equivalent to local convergence in probability.
The product inside the expectation is the joint probability for two roots sampled
with replacement, independently conditional on the same graph, with zero contribution
on empty choices. Give the equivalent criterion using only $A=B$ in the second
condition in addition to the first moments. Expand the mean square and apply Markov's
inequality. Conversely boundedness turns convergence in probability into convergence
of expectations by splitting at an arbitrary positive error, also for products.
This argument with §2.1 gives convergence of the averaged integrals
(`LocallyInProbability.tendsto_annealed`).

*Needs:* §2.1; Mathlib integration against finite measures and Markov's inequality.

**Check.** For $n\ge3$ toss a fair coin to choose between the empty-edge graph and
the cycle on $n$ vertices. Their averaged rooted laws converge to the equal mixture
of the singleton and the two-sided path rooted at zero. For any fixed $r$ the cycle
ball agrees with the path ball when $n>2r+1$. The empirical mass of an isolated root
has second moment $1/2$, although the square of its mean is $1/4$.

## Layer 3: unimodularity

### 3.1 Counting a second root

Use ordered pairs of vertices in one component, allowing equality. Observe the first as
root and the second as the mark of §1.1. Identify the range of these records as a Borel
subset of Baire space. Require a consistent finite marked presentation through every
radius and a visible mark at some radius. The first condition is
closed because the space of prefixes of any fixed length is discrete. The second
is relatively open. Glue successive presentations as in §1.2, preserving the mark once visible.
Equality detects ordered two-root isomorphism by §1.2. Prove measurability of
forgetting the second root and of interchanging the roots.
On the piece where their distance is $d$, the swapped radius-$r$ ball is determined by
the unswapped radius-$(d+r)$ ball. Use all records in Baire space as the domain of
tests. Extending by zero realizes every Borel test on the two-root subspace.

For a nonnegative Borel $F$ with extended values on these records let
`traffic false` and `traffic true` be the sums, respectively,

$$
\sum_{w\in C(v)} F(G,v,w),\qquad \sum_{w\in C(v)} F(G,w,v).
$$

The sums run over vertices with multiplicities, even when many give isomorphic pairs.
Prove `traffic_spec`. The sums are independent of representative by reindexing along
a rooted isomorphism and they are Borel functions of the rooted class. In particular
the definition by one chosen representative per class requires no measurable selection.

Route. Restrict to pairs at distance at most $R$ with **both** radius-$R$ balls of
size at most $m$. For a test indicator determined by the first $s+1$ coordinates,
each restricted sum is bounded by $m$ and determined by the radius-$(2R+s)$ ball
at the original root. This bound allows re-rooting and checking both cutoffs.
For fixed $R,m$ the sets of records giving measurable sums for their indicators
form a Dynkin system by finite total counts. Extend from cylinders to Borel sets,
then use simple functions and monotone convergence. Remove $m$ first for fixed $R$,
then let $R$ increase. These constructions give the unmarked simple graph case of
the spaces and sums in [A] §2, pp. 9–11.

*Needs:* §§1.1–1.2; Mathlib Borel subspaces, π-λ theorem, measurable nonnegative
sums and monotone convergence.

**Check.** At the centre of a star with $d$ leaves the indicator of an adjacent pair
gives outgoing total $d$ even though all $d>0$ marked leaf choices give the same record.

### 3.2 The mass-transport principle and weak limits

Define `IsUnimodular` by equality of the two lower integrals of these sums for every
such $F$, allowing infinite values. Call a probability law satisfying this identity
unimodular ([A] Definition 2.1, p. 10).

* Prove `empirical_unimodular` for the whole vertex set by exchanging two finite sums
  over pairs in the same component. Prove stability under probability mixtures of
  finitely many unimodular laws by linearity.
* Prove `unimodular_of_tendsto`, weak closure among probability laws. Apply the
  defining identity to cylinder indicators times the **symmetric** restriction in §3.1.
  The two sums are bounded locally constant functions. Their integrals pass to the
  limit. The resulting two finite measures on ordered pair records agree on cylinders,
  so agree on all Borel sets. Pass to general tests and remove the cutoffs in the order
  of §3.1. This proof supplies the limit step with no integrability assumption on degree.
* Deduce `unimodular_of_annealed`. Any probability limit of the averaged laws with a
  uniform root in the whole graph is unimodular. Discard the finite initial segment
  where the graphs can be empty or the input laws unnormalized. Apply the result also
  under convergence in probability via §2.2.

*Needs:* §§1.3, 2.1–2.2, 3.1; Mathlib integration of bounded continuous functions
and monotone convergence.

**Check.** Give the middle vertex of the path on three vertices probability one.
Send one unit from each degree-two vertex to each neighbour. The expected totals
are $2$ outgoing and $0$ incoming. For the uniform root they both equal $2/3$.

## Layer 4: from ordered trees to graph neighbourhoods

### 4.1 Forgetting child order

Define `addressGraph` on lists of natural numbers. Join $u$ to the address
$u\mathbin{+\!\!+}[j]$ for $1\le j\le T(u)$ in the Ulam–Harris degree field.
Only valid addresses are reachable from the empty list. Other words are isolated
by canonicity. Identify the vertex predicates in the plane tree supplier and in
Tau Ceti by induction on words, generalizing the degree field. Both recursions
check the first letter and then pass to the subtree at that letter. Hence the
predicates of finiteness agree as well. Prove that the root component is a tree
and the distance of each valid address is its length, by repeatedly taking the
unique parent. Identify the vertex set of the radius-$r$ ball exactly
(`ball_addressGraph`). The finiteness proof in
`finite_address_neighbors` bounds the neighbours by the parent and the finite
set of children.

Define `forgetOrder` by rooting at the empty address. Prove that the induced ball
is the unordered rooted graph of the truncation at height $r$. Deduce
`continuous_forgetOrder` from eventual agreement of all truncations, and
measurability from the Borel instances. Prove that the preimage of the finite
components is the event that the tree is finite.

Let `treeClasses` consist of the classes in `Rooted` whose root component is a
tree. This subspace is closed since every cycle in the component is visible at
some finite radius. Prove `treeClasses_homeomorph`. Sending each class to the
sequence of unordered shapes of its induced balls is a homeomorphism onto the
`Coherent` sequences of MarkovBranchingTrees §5.1. At `forgetOrder T` its
coordinate at radius $r$ must be `planeBall r T`. Deduce `treeClasses_eq_range`
from this equation and `planeBall_quotient`.

Route. Read a finite rooted tree as a `TauCeti.ButcherTree` by grafting
the multiset of child shapes. Induction on height shows that equality of shapes
is equivalent to rooted isomorphism. Match the children of each given shape
and combine the resulting branch isomorphisms. Cutting back a ball gives
`trunc`, so the sequence is coherent. On plane trees the recursion gives
`planeBall`, agreeing on finite trees with truncation after `forgetPlane`.
Now §1.2 gives injectivity and the supplier's realization by plane trees gives
surjectivity. Both directions are continuous because fixing one ball fixes
exactly the corresponding shape at that radius.

*Needs:* §§1.1–1.2; BienaymeGaltonWatsonTrees §§1.3–1.4;
MarkovBranchingTrees §§1.1, 5.1; Tau Ceti `TauCeti.ButcherTree.node`,
`TauCeti.LocallyFiniteTree`, `TauCeti.isAddress_append_singleton`,
`TauCeti.LocallyFiniteTree.val_eq_zero_of_not_isVertex`; Mathlib `SimpleGraph.fromRel`,
`SimpleGraph.IsTree` and `List.dropLast_concat`.

**Check.** Give the root a leaf and a two-vertex chain as children. At radius
one the branches agree, giving one plane truncation and two rooted automorphisms.
At radius two there are two plane truncations with the same unordered image
and only the identity automorphism.

### 4.2 Unordered patterns and Poisson trees

A `Pattern r` is a rooted tree $T$ on $k$ labels, all within distance $r$.
Write $a$ for its number of vertices at depth strictly less than $r$, $b=k-a$
for the number at depth $r$, and $h$ for the order of its root-preserving
automorphism group. These are `inside`, `boundary` and `symmetries`. Use the
cylinder `event` of seeing exactly $T$, allowing any rooted isomorphism. For
a graph on $n$ labels, `occurs` tests this at one specified vertex. The event
`twice` tests it at two specified vertices **and** requires the two balls to
have disjoint vertex sets.

Count labelled copies with a prescribed root and ordered pairs of copies on
disjoint labels with two prescribed distinct roots. A copy records its label
set and edge set. Write $(z)_j=z(z-1)\cdots(z-j+1)$ for the falling factorial.
Prove `Pattern.ncard_copies` and `Pattern.ncard_disjointCopies`, giving the counts
$(n-1)_{k-1}/h$ and $(n-2)_{2(k-1)}/h^2$. Choose injections of the remaining
labels avoiding the prescribed roots. Two choices give the same result exactly
when they differ by a rooted automorphism on each copy. The counts vanish if
there are too few labels.

Prove `Pattern.existsUnique_shape`. There is a unique unordered shape $t$
of order $k$ and symmetry $h$ such that, for every plane tree $U$,
`forgetOrder U` belongs to `T.event` exactly when `planeBall r U = t`.
Take the shape of the pattern as in §4.1. Ordering the children of the
pattern gives a witness that forces this shape. To identify $h$, group
the root's branches by shape. A rooted automorphism permutes branches of
each shape and chooses an isomorphism for each matched pair. Each pair
has as many isomorphisms as the source branch has automorphisms. Induction
therefore gives `ButcherTree.symmetry_node`, including the factorial of
each multiplicity.

Push forward the Poisson($c$) BGW law by `forgetOrder` to obtain `poissonTree c`
for $c\ge0$. Use the same projection on Kesten's tree for Poisson(1) offspring
to obtain `kestenTree`. Under the homeomorphism of §4.1, prove that both
laws on the tree subspace, viewed in the product of shapes, are the images
of the respective plane laws by `U ↦ (fun r ↦ planeBall r U)`.
This follows by composition of measurable maps, factoring `forgetOrder`
through `treeClasses`. Prove `tree_laws`. Both measures are probability laws
supported at each radius on tree patterns. Prove `tree_probabilities`, giving
the masses of the pattern under these laws respectively,

$$
\frac{c^{k-1}e^{-ca}}{h},\qquad \frac{b e^{-a}}{h}.
$$

Route. Use the node-preserving equivalences of BienaymeGaltonWatsonTrees §1.2
and the description of `forgetPlane` in MarkovBranchingTrees §1.1. The plane
truncations giving $T$ correspond exactly to ordered representatives of $t$.
Every representative has height at most $r$. By RungeKuttaOrderTheoryAndBSeries
§2.2, `ButcherTree.symmetry_mul_orderingCount`, their number is
$\prod_u d_u!/h$, where $d_u$ counts children in the truncated tree.
Sum the plane cylinder masses
([H] (2.4.17)–(2.4.18), p. 61). Only depths $|u|<r$ contribute offspring
probabilities, and the total number of children counted is $k-1$.
The factorials cancel. The first factorial moment of Poisson(1) equals one.
Hence size bias at level $r$ multiplies the critical mass by $b$ using the
supplier's Kesten cylinder formula.

*Needs:* §4.1; BienaymeGaltonWatsonTrees §§1.2, 3.1, 5.1;
MarkovBranchingTrees §§1.1, 5.1; RungeKuttaOrderTheoryAndBSeries §2.2;
Tau Ceti `TauCeti.ButcherTree.symmetry_node`, `TauCeti.ButcherTree.orderedWeight_node`;
Mathlib finite group actions, `Sym2.map`, `Nat.descFactorial`, `poissonMeasure`
and `poissonMeasure_singleton`;
Tau Ceti `TauCeti.Probability.hasSum_descFactorial_poissonMeasure`.

**Checks.** At $r=0$, $(k,a,b,h)=(1,0,1,1)$, giving mass one in both laws,
also for $c=0$ in the first. A radius-one star rooted at its centre with $d$
leaves has $h=d!$. The two probabilities are $e^{-c}c^d/d!$ and $d e^{-1}/d!$.
If $b=0$ the Kesten probability vanishes.

### 4.3 Disjoint balls suffice

Prove `of_disjoint_patterns`. Let $\mu$ be a probability law supported at each
radius on tree patterns. Assume, for every $r$ and every such $T$, writing
$p=\mu(T.\mathrm{event})$,

1. the probability of `occurs` tends to $p$, uniformly over all labels,
2. the probability of `twice` tends to $p^2$, uniformly over distinct labels.

Then the graphs converge locally in probability to $\mu$ with the whole vertex
set eligible.

Route. At each radius, a finite collection of distinct tree cylinders has total
$\mu$-mass arbitrarily close to one. The first assumption gives the same lower
bound up to vanishing error for the averaged root. Thus every other cylinder
of limit mass zero has vanishing first and second moments. At radius $2r$ the
largest size among the finitely many chosen patterns gives tightness of the
uniform root's ball size. Two radius-$r$ balls intersect exactly when the second
root lies in the first root's radius-$2r$ ball. For independent uniform roots
in the same graph this has conditional probability $|B_{2r}|/n$ given the graph
and first root. The unconditional bound is $\Pr(|B_{2r}|>K)+K/n$. Let $n$
and then $K$ go to infinity. Hence the second assumption, averaged over ordered
distinct labels and multiplied by $(n-1)/n$, gives the correct diagonal second
moment up to vanishing error. Use §2.2.

*Needs:* §§2.2, 4.2.

**Check.** At $r=0$ all distinct roots give disjoint balls, whereas two roots
sampled with replacement coincide with probability $1/n$ for $n>0$.

## Layer 5: sparse Erdős–Rényi graphs

### 5.1 Exact observations and empirical convergence

Use `SimpleGraph.binomialRandom (Fin n) p` for $p\in[0,1]$. With $T,k,a,b,h$
as in §4.2, let $L=\binom{k}{2}-(k-1)+a(n-k)$ (`Pattern.absent`). Prove the
following exact formulas.

* For $n\ge k$ and a fixed root, `binomial_pattern` gives
  $$(n-1)_{k-1}\,p^{k-1}(1-p)^L/h.$$
* For $n\ge2k$ and fixed distinct roots, `binomial_twice` gives
  $$(n-2)_{2(k-1)}\,p^{2(k-1)}(1-p)^{2L-a^2}/h^2$$
  for two disjoint copies.

Route. Use the injection counts of §4.2. For each embedding force exactly the
internal tree edges and exclude edges from the strict interior to outside.
This characterizes the labelled ball event. Consider the first step leaving
the chosen image.
For two copies the $a^2$ pairs between the two interiors were forbidden twice.
Edges between the two boundaries remain free. Apply the finite edge-pattern law.
Compare [C] Proposition 6.3, p. 99, which counts a prescribed labelled whole
component. Here the exclusion of outside edges affects just the interior.

Prove `locally_binomial` for $np_n\to c\ge0$. The empirical rooted law converges
in probability to `poissonTree c`. This extends [H] Theorem 2.18, p. 60, from
fixed $p_n=c/n$, $c>0$. For fixed $k$, dividing the falling factorials by the
corresponding powers of $n$ gives limits one. Both absent-edge powers have
exponent $u n+O(1)$ with $u=a$ or $2a$. For each positive $\delta$, bound $p_n$
eventually between $\max(0,c-\delta)/n$ and $(c+\delta)/n$ and use the exponential
limit, with fixed shifts of the exponents contributing factors tending to one.
When $u=0$ the exponents are bounded. This gives the two limits of §4.3 including
$c=0$.

*Needs:* §§4.2–4.3; Mathlib `SimpleGraph.binomialRandom`, `Nat.descFactorial`,
`SimpleGraph.IsTree.card_edgeFinset`, `Real.tendsto_one_add_div_pow_exp`;
Tau Ceti `SimpleGraph.binomialRandom_real_setOf_subset_and_disjoint_edgeSet`.

**Checks.** At radius one a singleton requires isolation. The two-root probability
is $(1-p)^{2n-3}$ for $n\ge2$. For the three-vertex path rooted in the middle on
$n=3$ the one-root probability is $p^2(1-p)$. The last factor excludes the edge
between the leaves. On $n=4$ two disjoint radius-one edges at prescribed distinct
roots have probability $2p^2(1-p)^3$. The leaves can be joined.

### 5.2 Local law of a largest component

Define `largest` to choose a component of maximum size, breaking ties by the least
label among vertices attaining that size. Return the empty set on the empty graph.
Prove `largest_spec`. Its cardinality is `maxComponentSize` and it is a component
when $n>0$. Let $I$ (`infiniteComponent`) be the set of infinite rooted classes.
Prove `measurableSet_infiniteComponent` by writing $I$ as the decreasing
intersection of the events $D_K$ of having at least $K$ vertices. For $K\ge1$
this is equivalent to having at least $K$ vertices in the radius-$K$ ball.
Each $D_K$ is clopen since its truth is determined at
fixed radius.

Prove `split_largest`. If the empirical laws on all vertices converge locally in
probability to $\mu$, $0<\zeta=\mu(I)<1$, and the largest size divided by $n$
converges in probability to $\zeta$, then the empirical laws inside and outside
`largest` converge locally in probability to $\mu(\cdot\mid I)$ and
$\mu(\cdot\mid I^c)$ respectively.

Route. For every cylinder $A$, $A\cap D_K$ has bounded continuous indicator.
For fixed $K$ the largest component has size at least $K$ with probability tending
to one. On that event the fraction **of all vertices** in the largest component
with observation $A$ differs from the empirical mass of $A\cap D_K$ by at most
the empirical mass of $D_K$ minus the largest fraction. The bound tends in
probability to $\mu(D_K)-\zeta$, which goes to zero. Then subtract from the full
frequency and divide by fractions tending to strictly positive limits. This proves
the normalized conclusion from the two convergence assumptions directly. [G]
Theorem 2.5, (2.37)–(2.38), p. 7, gives the limits normalized by the full vertex
count under its own criterion for the giant. See (2.40) for the cutoff.

*Needs:* §§1.2, 2.1; BranchingProcessesAndRandomGraphs, Conventions (Random graphs)
for `componentSize` and `maxComponentSize`; Mathlib
`ProbabilityTheory.cond` and continuity of finite measures from above.

**Check.** Along orders $4j$ with $j\ge3$, take two $j$-cycles and $2j$ isolates.
The local limit gives infinite components mass $1/2$, but the largest component
fraction is $1/4$. The complement of one largest component still has a third of its
vertices in the other cycle.

### 5.3 The supercritical split

For $c\ge0$ let $q$ be the extinction probability of Poisson($c$) offspring.
Prove `poissonTree_infinite`, the identity $\mathrm{poissonTree}(c)(I)=1-q$,
using §4.1 and the BGW finiteness identity. Identify $q$ as the smallest root in
$[0,1]$ of $q=\exp(c(q-1))$ by the pinned generating function and least fixed
point theorem.

Now fix $c>1$. Then $0<q<1$. Indeed the exponential is positive and its derivative
at one exceeds one, so there is a smaller fixed point. Strict convexity gives
$cq<1$.

Prove `poissonTree_cond_finite`. Conditional on $I^c$ the graph law is
`poissonTree (c*q)`. On each plane truncation with $b$ vertices at the last
level the remaining descendants die out with probability $q^b$ by branching.
Thus conditioning multiplies that truncation probability by $q^b/q$, including
the factor $1/q$ when $b=0$.
With $a=k-b$, the ratio between the §4.2 probabilities at $cq$ and $c$ is
$q^{k-1}\exp(c(1-q)a)=q^b/q$. These agree on every tree pattern and both
measures give the other patterns zero mass. This argument identifies the entire
rooted law beyond the generation sizes in process duality.

Prove `locally_giant`. For $G(n,c/n)$ the empirical rooted laws of the largest
component and its complement converge in probability to `poissonTree c`
conditioned on $I$ and to `poissonTree (c*q)` respectively. Use the supplier's
clipped `edgeProb`, equal to $c/n$ eventually. Its giant theorem with exponent
$3/4$ gives the size hypothesis of §5.2 since $1-q$ is positive and solves
$1-\zeta=\exp(-c\zeta)$. Apply §§5.1–5.2.

*Needs:* §§1.3, 4.1–4.2, 5.1–5.2; BienaymeGaltonWatsonTrees §§3.2–3.3;
BranchingProcessesAndRandomGraphs §4.1; Tau Ceti `Measure.extinctionProb`,
`Measure.isLeast_extinctionProb`, `TauCeti.Probability.pgf_poissonMeasure`.

**Check.** The limiting probability of an isolated root in the largest component
is zero. Outside it the probability is $\exp(-cq)$, which after multiplication by
$q$ recovers $\exp(-c)$.

## Layer 6: uniform labelled trees

### 6.1 Extensions of prescribed balls

Define `cayley n` by `uniformOn` the graphs on `Fin n` satisfying `IsTree`.
Prove it is a probability law for $n\ge1$, invariant under permutations, and zero
for $n=0$. Each labelled tree for $n\ge2$ has probability $1/n^{n-2}$ by the
supplier's count. At $n=1$ the edgeless graph has probability one.

Prove the weighted identity `weighted_trees`. For $m\ge2$ and natural vertex
weights $w_i$ on $m$ labels,

$$
\sum_{H\ {\rm tree}}\prod_i w_i^{\deg_H(i)}
  =\left(\prod_i w_i\right)\left(\sum_i w_i\right)^{m-2}.
$$

In a Prüfer word label $i$ occurs $\deg_H(i)-1$ times. Sum products over all
words, without cancelling weights, so zero weights are allowed.

For the §4.2 pattern prove the probabilities

* `cayley_pattern` at a fixed root, $n>k$,
  $$\frac{(n-1)_{k-1}}{h}\frac{b(n-k+b)^{n-k-1}}{n^{n-2}},$$
* `cayley_twice` at distinct fixed roots with disjoint balls, $n\ge2k$,
  $$\frac{(n-2)_{2(k-1)}}{h^2}
    \frac{b^2(n-2k+2b)^{n-2k}}{n^{n-2}}.$$

At $n=k$ the one-ball probability is the number of relabellings fixing the
root divided by the tree count, so use $(k-1)!/h$ for its numerator. In the
two-ball formula the zero power is one.

Route. Choose one or two disjoint labelled copies using the counts of §4.2.
Prove a bijection for each choice.
Contract each specified subtree to one vertex. An edge leaving a copy must meet
its boundary in the copy, and two edges between the same contracted vertices
would create a cycle. The result is a tree with a choice of one boundary endpoint
for each incidence at a contracted vertex. Conversely expand each contracted
vertex using those endpoints. The graph is connected and has $n-1$ edges, and
any path from a root leaving its copy takes at least $r+1$ steps. Apply the
weighted identity with weight $b$ at each contracted vertex and one at each
remaining vertex. This includes direct edges between contracted vertices and
covers $b=0$.

*Needs:* §4.2; SpanningTreesAndShortestPaths §§5.1–5.2; Mathlib
`ProbabilityTheory.uniformOn`, finite products of sums and the tree criterion by
connectivity and edge count.

**Checks.** Two labels of weights $2,3$ give weighted sum $6$. For $n=4$, a
radius-one edge at a fixed root has probability $9/16$. At two prescribed roots
the disjoint version has probability $2/16$. The unrestricted probability of
two leaves is $4/16$, including the two stars centred at the other labels.

### 6.2 Empirical convergence to the Poisson Kesten tree

Prove `locally_cayley`. A uniform labelled tree rooted in turn at every vertex
has empirical law converging in probability to `kestenTree`. Thus the annealed
law converges weakly to the same limit and that limit is unimodular.

Route. In §6.1 divide each falling factorial by the corresponding power of $n$.
After cancellation, the remaining powers are $(1-a/n)^{n-k-1}$ and
$(1-2a/n)^{n-2k}$, tending to $e^{-a}$ and $e^{-2a}$. The one-root limit is
$b e^{-a}/h$ and the disjoint two-root limit is its square. Apply §§4.2–4.3
and then §§2.2 and 3.2. The counts give the empirical assertion directly.
For comparison, [J] Example 10.2, pp. 130–131, identifies a uniform rooted
labelled tree after randomizing child orders with a conditioned Poisson BGW tree.

*Needs:* §§2.2, 3.2, 4.2–4.3, 6.1; Mathlib `Real.tendsto_one_add_div_pow_exp`.

**Check.** The limiting fraction of leaves equals $e^{-1}$. Indeed the first
formula in §6.1 for $k=2,r=1$ gives $(1-1/n)^{n-2}$ for $n>2$. The limiting
fraction of isolated vertices is zero.

## Scope and ownership

This roadmap owns local weak convergence for unweighted, simple, vertex-rooted graphs,
the ordered pair space for mass transport, and the empirical local limits above.
It includes neither arbitrary marked networks nor a characterization of the laws
realizable as limits of finite graphs.

* RandomGraphs §0.2 covers the finite edge patterns implemented in Tau Ceti. Its
  formulas with named roots concern logical satisfaction. DenseGraphLimits uses
  homomorphism densities. Neither notion is the distribution of induced metric balls.
* BranchingProcessesAndRandomGraphs owns the comparison between component sizes and
  total progeny, and the subcritical and supercritical component theorems. Here the
  size theorem is an input. The output outside the giant concerns neighbourhoods
  of uniform vertices. It makes no claim of total variation convergence for the
  entire remainder graph.
* BienaymeGaltonWatsonTrees owns the plane tree space, BGW and Kesten laws and
  conditioned plane tree limits. Its Layer 4 example already relates conditioned
  Poisson trees to uniform labelled trees. Here the graph projection and the
  empirical theorem for unordered balls require controlling two roots.
* MarkovBranchingTrees owns the space of coherent unordered tree balls and
  the projection from plane trees. Its §4.1 projects the finite part of a BGW
  law under its offspring hypotheses. Our §4.1 identifies the coherent sequences
  of MarkovBranchingTrees §5.1 with the tree subspace of rooted graphs.
  Our §4.2 transports the full Poisson BGW and critical Kesten laws.
* RungeKuttaOrderTheoryAndBSeries owns the ordering count for a finite
  unordered shape. Here §4.2 identifies its symmetry factor with the number
  of rooted graph automorphisms. SymbolicMethodAndCombinatorialClasses §5.1
  takes the quotient by rooted isomorphism on a fixed label set. Our
  patterns retain the labels to count embeddings with prescribed roots.
* UniformInfinitePlanarTriangulation §§1.2–1.3 uses dart-rooted maps whose balls can
  omit an edge between two boundary vertices. The present induced balls retain it.
* SpanningTreesAndShortestPaths owns Prüfer coding and the two labelled tree counts.
  The weighted identity here concerns vertex factors raised to degrees.
  UniformSpanningTreesAndTransferCurrents §1.1 uses conductances on edges and
  a law on edge sets. For the complete graph with unit conductances, under the
  bijection between simple trees and their edge sets each tree has weight one,
  giving exactly the uniform measure of §6.1.

## Exact supplier contracts

### From Mathlib

* `SimpleGraph.ball`, `ball_top`, `ConnectedComponent.supp`, `induce` and `Iso`
  give the open balls, root component, induced subgraph and graph isomorphisms
  for §1.1. Use `SimpleGraph.fromRel` in §4.1. For a finite tree the number of
  edges plus one is the number of vertices (`SimpleGraph.IsTree.card_edgeFinset`
  with enumerations). Conversely `SimpleGraph.isTree_iff_connected_and_card`
  gives the tree criterion used for expansion in §6.1.
* The product and subspace instances on Baire space, `IsClosed.polishSpace` and
  `ProbabilityMeasure.tendsto_iff_forall_integral_tendsto` give the topology and
  bounded continuous integral test in Layer 1. Use `Measure.bind` and `Measure.dirac`
  in §2.1, nonnegative sums and integration in Layer 3, `ProbabilityTheory.cond`
  in §5.2 and `ProbabilityTheory.uniformOn` in §6.1.
* `SimpleGraph.binomialRandom` is the graph measure in §5.1, with parameter in
  `unitInterval`. `ProbabilityTheory.poissonMeasure` is the offspring law with
  nonnegative real rate in §4.2. `Nat.descFactorial` and
  `Real.tendsto_one_add_div_pow_exp` give the product and exponential limits
  used in §§5.1 and 6.2.

### From Tau Ceti

* `TauCeti.Combinatorics.Tree.LocallyFinite` provides the canonical degree-field
  carrier, its vertex predicate and the address and invalid-word lemmas used by §4.1.
* `TauCeti.Combinatorics.ButcherTree.Basic` provides `ButcherTree.node` for the
  shape of a ball and the recursions `symmetry_node` and `orderedWeight_node`
  for its symmetry factor and product of child-count factorials.
* `TauCeti.Probability.Combinatorics.BinomialRandomGraph.Basic` provides
  `SimpleGraph.binomialRandom_real_setOf_subset_and_disjoint_edgeSet`. In §5.1 the
  prescribed present and absent finite sets are disjoint and consist of non-diagonal
  pairs on a countable carrier, giving $p^{|A|}(1-p)^{|B|}$.
* `TauCeti.Probability.GaltonWatson.Extinction` gives `Measure.isLeast_extinctionProb`
  for a probability measure on the natural numbers.
  `TauCeti.Probability.Distributions.Poisson.Basic` gives the Poisson generating
  function $e^{c(t-1)}$ for $c\ge0$. Use them together in §5.3. The same Poisson
  module gives the first factorial moment for §4.2.

### From BienaymeGaltonWatsonTrees

* §1.2 identifies finite plane trees with `PlaneTree Unit` and `OrderedTree`
  by equivalences preserving the ordered children. Use these in §4.2.
* §§1.3–1.4 give truncation through height $r$ and the convergence criterion for
  the degree field. §4.1 forgets order after truncating.
* §3.1 gives the probability law of the BGW tree for any offspring probability
  law, and the cylinder probability of any tree of height at most $r$ as a product
  over depths less than $r$. §5.1 gives the Kesten law and multiplies this mass by
  the size of level $r$ divided by $m^r$ for finite positive mean $m$. Use $m=1$
  for size bias in §4.2.
* The generation form of §3.2 and finite-tree probability of §3.3 apply to
  Poisson($c$) in §5.3. Given a positive-probability truncation through height $r$,
  the subtrees rooted at that height are independent copies of the original tree.
  The probability that the tree is finite equals the process extinction probability.
  Both the supplier and Tau Ceti start the process at one and use the same kernel
  of convolution powers.

### From MarkovBranchingTrees

* §1.1 gives `trunc` and identifies `forgetPlane` with taking the unordered
  shape of an ordered representative via `ButcherTree.mk`. It commutes with
  truncation. Use this for finite balls in §§4.1–4.2.
* §5.1 gives the closed subspace of `Coherent` sequences in the product of
  discrete shapes. By `planeBall_quotient` the map from plane trees to these
  sequences is continuous and onto. Use it for the comparison in §4.1
  and for the images of the plane laws in §4.2.

### From RungeKuttaOrderTheoryAndBSeries

* §2.2 gives `ButcherTree.symmetry_mul_orderingCount`. On the finite
  `TauCeti.ButcherTree` of §4.2 the symmetry factor times the number of ordered
  representatives is the ordered weight. Use the theorem on this carrier.
  In the supplier's prototype the ordered trees and their quotient are local
  types. Recursing on nodes in both directions identifies the ordered trees,
  preserves sibling swaps and hence identifies the quotients and the fibres
  of `mk`. The two weight recursions agree under this identification.

### From BranchingProcessesAndRandomGraphs

* Use Conventions (Random graphs) for `componentSize` and `maxComponentSize`,
  with size the cardinality of the component support and maximum zero on the
  empty graph. For $c>1$ and $\zeta>0$ satisfying $1-\zeta=e^{-c\zeta}$,
  §4.1 gives for each $1/2<\alpha<1$
  some $\delta>0$ such that the probability of absolute deviation at least
  $n^\alpha$ from $\zeta n$ is $O(n^{-\delta})$. Use it at the clipped parameter
  `edgeProb c n` in §5.3.

### From SpanningTreesAndShortestPaths

* Use §5.1, the Prüfer bijection for at least two vertices counting occurrences
  as degrees minus one, and §5.2, Cayley's count on a nonempty finite carrier.
  Both feed §6.1.

## References

* [H] R. van der Hofstad, [*Random Graphs and Complex Networks*, vol. 2](https://rhofstad.win.tue.nl/NotesRGCNII.pdf),
  author version of 16 April 2024. Chapter 2 and Appendix A.
* [A] D. Aldous and R. Lyons, [*Processes on unimodular random networks*](https://arxiv.org/abs/math/0603062v6),
  version 6, §2.
* [C] N. Curien, [*A random walk among random graphs*](https://arxiv.org/abs/2412.19752v1),
  version 1, §6.1.
* [G] R. van der Hofstad, [*The giant in random graphs is almost local*](https://arxiv.org/abs/2103.11733v3),
  version 3, §2.3.
* [J] S. Janson, [*Simply generated trees, conditioned Galton–Watson trees, random
  allocations and condensation*](https://doi.org/10.1214/11-PS188),
  Probability Surveys 9 (2012), 103–252, Example 10.2,
  [pp. 130–131](https://emis.de/ft/46862#page=28).
