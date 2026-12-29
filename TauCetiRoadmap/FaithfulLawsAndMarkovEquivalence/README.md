# Roadmap: faithful laws and Markov equivalence of acyclic digraphs

**Summary.** This roadmap develops the mathematical theory of the conditional-independence models
determined by finite acyclic digraphs. Its basic objects are independence models, independence
maps, perfect maps and faithful probability laws. Its first headline theorem is completeness of
d-separation: whenever two sets are not d-separated by a third, there is a finite probability law
that factorizes over the digraph but does not make those sets conditionally independent. Combining
the finitely many witnesses gives a single finite probability law whose conditional independences
are exactly the d-separations of the digraph.

The second headline theorem characterizes Markov equivalence. Two finite acyclic digraphs determine
the same conditional-independence model if and only if they have the same undirected skeleton and
the same unshielded colliders. Equivalent digraphs are connected by reversals of covered arrows.
The final layer associates to every equivalence class its essential graph: an adjacency is directed
precisely when every digraph in the class gives it the same orientation, and is undirected precisely
when both orientations occur. The roadmap proves the intrinsic characterization of essential graphs
by chain components, chordality and strong protection.

This roadmap builds directly on **GraphicalModelsAndConditionalIndependence**. That roadmap supplies
finite laws and conditional independence, acyclic digraphs and their parent and ancestor sets,
d-separation, recursive factorization, and the equivalence of recursive factorization with the
directed global Markov property. The Lean prototype repeats the supplier’s graph and kernel
definitions locally to state the results against the pinned library. The roadmap builds on
**PerfectAndChordalGraphs** for chordal simple graphs and perfect elimination orderings; these enter
the characterization and orientation of the undirected components of essential graphs.

This roadmap is the mathematical continuation of the faithful-law completeness and
acyclic-digraph Markov-equivalence subjects that GraphicalModelsAndConditionalIndependence
explicitly places outside its own scope.

Layer 1 packages conditional-independence statements into independence models and develops maps,
faithfulness and products of finite laws. Layer 2 constructs witnesses to failed d-separation
statements, proves completeness and assembles a faithful law for every finite acyclic digraph.
Layer 3 develops skeletons, unshielded colliders and covered reversals, and proves the
characterization of Markov equivalence. Layer 4 constructs essential graphs and proves their
intrinsic characterization. Every layer uses the preceding one, while all probability-theoretic
input comes from GraphicalModelsAndConditionalIndependence.

## Conventions

- **Vertices.** The vertex type `V` is finite and has decidable equality. Empty vertex types and
  one-vertex digraphs are allowed.
- **State spaces.** A state family is `X : V → Type*`, with every `X v` finite and having decidable
  equality. A configuration is `x : ∀ v, X v`. When existence of a law is asserted without a
  previously fixed state family, the theorem supplies finite nonempty state spaces.
- **Laws.** A law is a function `p : (∀ v, X v) → ℝ≥0`. A probability law has total mass one.
  Products, margins and conditional independence are those of
  GraphicalModelsAndConditionalIndependence §1.1.
- **Acyclic digraphs.** A graph is a Mathlib `Digraph V` together with `IsAcyclic G` from
  GraphicalModelsAndConditionalIndependence §4.1. Parents, descendants and ancestors use that
  roadmap's definitions.
- **Conditional-independence statements.** A conditional-independence statement consists of three
  pairwise disjoint finite sets `A`, `B`, `C` of vertices. Its intended reading is that the
  coordinates in `A` are conditionally independent of those in `B` given those in `C`. The two
  sides may be empty.
- **Independence models.** An independence model is a set of conditional-independence statements.
  No closure axioms are included in the definition. Closure properties are proved separately for
  the independence models arising from laws and from d-separation.
- **Graphical independence.** The independence model of an acyclic digraph consists of the
  statements for which `DSeparated G A B C` holds.
- **Probabilistic independence.** The independence model of a law consists of the statements for
  which `CondIndep p A B C` holds.
- **Markov equivalence.** Two acyclic digraphs are Markov equivalent when their d-separation
  independence models are equal.
- **Unshielded colliders.** An ordered triple `(a, b, c)` is an unshielded collider when `a`, `b`,
  `c` are distinct, the arrows $a \to b$ and $c \to b$ occur, and `a` and `c` are not adjacent in
  either direction. Interchanging `a` and `c` gives the same collider.
- **Partially directed graphs.** A partially directed graph has directed arrows and undirected
  lines, with no loops, no pair carrying both a line and an arrow, and no pair carrying arrows in
  both directions. This structure is introduced only to state the theory of essential graphs.

## Layer 1: independence models and faithful laws

### 1.1 Conditional-independence statements

Define a structure `CIStatement V` with finite sets `left`, `right` and `condition` and proofs that
they are pairwise disjoint.

Develop its basic API.

- Define the statement obtained by exchanging `left` and `right`, and prove that this operation is
  an involution.
- Define the transport of a statement along an equivalence `V ≃ W`.
- Prove extensionality by equality of the three finite sets.
- Give `CIStatement V` decidable equality and a finite instance when `V` is finite.
- Define containment of the left or right set and the operations induced by replacing either side
  with a subset.
- Define the union statement used by contraction: from statements on `(A, B, C)` and
  `(A, D, B ∪ C)`, form the statement on `(A, B ∪ D, C)` when all required disjointness hypotheses
  hold.

Define `IndependenceModel V := Set (CIStatement V)`.

Develop the order-theoretic API inherited from sets: inclusion, equality, intersection, union, top
and bottom. Define transport of an independence model along a vertex equivalence and prove
compatibility with identity, composition and inverse transport.

Define symmetry of an independence model and the semigraphoid closure conditions corresponding to
symmetry, decomposition, weak union and contraction. Define the intersection property separately.
Prove that these properties are preserved by equality and transport.

*Needs:* Mathlib `Finset`, `Set`, `Equiv`, finite products and decidable equality.

**Checks.**

- On a vertex type with fewer than two vertices, every statement has an empty left or right side.
- Exchanging the two sides twice returns the original statement.
- Transport along the identity equivalence fixes every statement and every independence model.

### 1.2 Independence models of laws and digraphs

For a law `p`, define `lawIndependenceModel p` by membership

`S ∈ lawIndependenceModel p` exactly when `CondIndep p S.left S.right S.condition`.

For an acyclic digraph `G`, define `dSeparationModel G` by membership

`S ∈ dSeparationModel G` exactly when `DSeparated G S.left S.right S.condition`.

Prove:

- `lawIndependenceModel p` is symmetric.
- It satisfies decomposition, weak union and contraction.
- If `p` is positive, it satisfies intersection.
- `dSeparationModel G` is symmetric and satisfies the semigraphoid laws.
- Relabelling a law or digraph transports its independence model.
- Isomorphic acyclic digraphs have isomorphic d-separation models.
- Equality of laws gives equality of their independence models.
- Multiplication of a law by a positive constant does not change its independence model.

For the law results use GraphicalModelsAndConditionalIndependence §§1.3–1.4 (Dawid 1979, §§2–4).
Prove the d-separation closure laws directly from open paths. For weak union, if extra
conditioning activates a collider, follow a directed path from the first such collider to the
extra conditioning set to obtain a connection to the enlarged right side.

*Needs:* §1.1; GraphicalModelsAndConditionalIndependence §§1.1, 1.3, 1.4, 4.1 and 4.3.

**Checks.**

- The d-separation model of the empty digraph contains every statement.
- On the chain $a \to b \to c$, the statement $\{a\} \perp \{c\} | \{b\}$ belongs to the model, while
  $\{a\} \perp \{c\} | \varnothing$ does not.
- On the collider $a \to b \gets c$, $\{a\} \perp \{c\} | \varnothing$ belongs to the model, while
  $\{a\} \perp \{c\} | \{b\}$ does not.

### 1.3 Independence maps, perfect maps and faithfulness

Use the map conventions of Geiger–Verma–Pearl (1990, p. 512). For models `M` and `N`, define:

- `M.IsIMap N` to mean `M ⊆ N`;
- `M.IsDMap N` to mean `N ⊆ M`;
- `M.IsPerfectMap N` to mean `M = N`.

Prove the elementary order theory of these notions: reflexivity and transitivity of `IsIMap` and
`IsDMap`; antisymmetry in the form that being both an independence map and a dependence map is
equivalent to being a perfect map; preservation by transport; replacement of either model by an
equal model; and composition of maps through an intermediate model.

For an acyclic digraph `G` and finite law `p`, define the following model comparisons.

- `IsIMap G p` to mean `dSeparationModel G ⊆ lawIndependenceModel p`;
- `IsDMap G p` to mean the reverse inclusion;
- `IsPerfectMap G p` to mean equality;
- `IsFaithful p G` as the same equality, with the law as the grammatical subject.

Prove that `IsPerfectMap G p` is equivalent to `IsFaithful p G`; a probability law factorizing over
`G` makes `G` an independence map; the directed global Markov property is equivalent to
`IsIMap G p`; a faithful probability law satisfies both factorization and the directed global Markov property; and
all four notions are preserved by simultaneous relabelling of vertices and state spaces.

Define minimality (proposed name `IsMinimalIMap G p`) by requiring that `G` is an independence
map of `p` and deleting any one arrow destroys this property. Define arrow deletion and prove that it preserves acyclicity.

*Needs:* §§1.1–1.2; GraphicalModelsAndConditionalIndependence §§4.2 and 4.4.

**Checks.**

- Both orientations of a single adjacency are perfect maps of every faithful two-variable law with
  no nontrivial independence.
- The empty digraph is a perfect map exactly for laws whose coordinate independence model is the
  full d-separation model of the empty digraph.
- Both orientations of a single edge are minimal independence maps for two copies of one fair bit.

### 1.4 Products of finite laws

For state families `X` and `Y` on the same vertex type, identify configurations in the pointwise
product family `v ↦ X v × Y v` with pairs of configurations.

For laws `p` on `X` and `q` on `Y`, define their pointwise product law by

`prodLaw p q x = p (fun v ↦ (x v).1) * q (fun v ↦ (x v).2)`.

Prove:

- the total mass of `prodLaw p q` is the product of the total masses;
- the product of probability laws is a probability law;
- margins of the product law are products of margins;
- if both laws have nonzero total mass, a statement holds in the product exactly when it holds
  in both factors. Under the same hypothesis,
  `lawIndependenceModel (prodLaw p q) =
    lawIndependenceModel p ∩ lawIndependenceModel q`;
- finite iterated products of nonzero-mass laws satisfy the analogous intersection theorem;
- if every factor recursively factorizes over the same acyclic digraph, their product law
  recursively factorizes over that digraph;
- the same conclusion holds for the directed global Markov property.

To recover the identity for one factor, sum the product identity over configurations in the
other factor. The multiplier is the sum of squared conditioning margins of that factor. Nonzero
total mass makes this sum positive even when individual configurations have zero mass.

*Needs:* §§1.1–1.3; GraphicalModelsAndConditionalIndependence §§1.1 and 4.2; Mathlib finite sums and
finite dependent products.

**Checks.**

- A product with a one-point probability space has the same independence model as the original
  law.
- If both factors have nonzero mass and either violates a statement, the product violates it.
- Two copies of one fair bit are dependent. Multiplying their joint law by a zero law gives
  the zero law, which satisfies every statement.
- Over the same acyclic digraph, the product of two factorizing probability laws
  is normalized and factorizes.

### Dependencies

§1.1 uses Mathlib only. §§1.2–1.3 use GraphicalModelsAndConditionalIndependence §§1.1, 1.3–1.4,
4.1–4.4. §1.4 uses §§1.1–1.3 and the finite-law API supplied by
GraphicalModelsAndConditionalIndependence §1.1.

## Layer 2: completeness of d-separation

### 2.1 Minimal open paths and witness subgraphs

Suppose that singleton sets `{a}` and `{b}` are not d-separated by `C`. Starting from an open path
from `a` to `b`, prove that there is one minimizing first its number of colliders and then its
length.

Develop the structural properties of such a minimal path.

- Every collider on the path has a directed path to some vertex of `C`.
- Choose a shortest directed path from each collider to the conditioning set, allowing a
  path of length zero. No internal vertex belongs to the conditioning set.
- The union of the minimal path and the chosen descendant paths supports an acyclic subgraph
  on the original vertex set (proposed name `witnessSubgraph G a b C`).
- Inclusion of this subgraph into `G` preserves the chosen open path.
- Every open path in the subgraph remains open in the original graph. Deduce that every
  d-separation in the original graph holds in the subgraph.

State the construction independently of arbitrary choices: the subsequent theorem may quantify
over a chosen minimal path and chosen descendant paths rather than selecting them canonically.

*Needs:* §1.2; GraphicalModelsAndConditionalIndependence §§4.1 and 4.3; Mathlib finiteness and minimal
elements of finite nonempty sets.

**Checks.**

- A collider-free open path has no descendant paths to add.
- For $a \to d \gets b$ with $d \to c$ and $C = \{c\}$, the witness subgraph contains the four vertices and
  all three arrows.
- No internal noncollider of the selected path lies in `C`.

### 2.2 Finite witness laws

Construct a parity witness on the subgraph of §2.1 (compare Geiger–Verma–Pearl 1990,
Theorem 10, pp. 523–525). Use separate bit coordinates for overlapping routes.

- Cut the open path at its colliders. Give each resulting segment an independent fair bit
  at its unique source and copy it along the segment up to the colliders.
- Each collider stores the sum modulo two of the two incoming bits. Copy this parity along
  its chosen directed path, using a separate coordinate for each collider. All unused vertices
  have one-point state spaces.
- Conditioning on all observed parities fixes the sum modulo two of the endpoint bits.
  Flipping all source bits preserves every parity and complements each endpoint bit.
  Prove dependence on the positive-mass event where all parities vanish.
- Give the law by explicit normalized kernels, so recursive factorization is immediate.
- Prove that the law recursively factorizes over the witness subgraph and over the original
  digraph after adding kernels independent of unused parent coordinates.
- Prove that the endpoint variables are conditionally dependent given the coordinates in `C`.
- Extend the singleton construction to disjoint nonempty finite sets `A` and `B` by selecting
  endpoints `a ∈ A` and `b ∈ B` joined by an open path.
- Treat empty `A` or `B` separately: such a statement always holds and therefore cannot witness
  failure.

Obtain the following witness theorem.

> If `DSeparated G A B C` fails, there are finite nonempty state spaces and a probability law `p`
> such that `DagFactorizes G p` holds while `CondIndep p A B C` fails.

The state spaces in this theorem are supplied by the construction. No fixed binary-state theorem
is asserted.

*Needs:* §2.1; GraphicalModelsAndConditionalIndependence §§4.2–4.4; Mathlib `ZMod 2`
together with finite sums.

**Checks.**

- On $a \to b$, choose the same fair bit at both vertices; then $\{a\} \perp \{b\} | \varnothing$ fails.
- On $a \to d \gets b$, independent fair bits at `a` and `b` and the parity value at `d` make `a` and
  `b` independent unconditionally but dependent given `d`.
- On $a \to d \gets b$ and $d \to c$, conditioning on `c` also makes the endpoints dependent.

### 2.3 Semantic completeness

For an acyclic digraph `G` and a statement `S`, prove the following equivalent forms of
completeness (Geiger–Verma–Pearl 1990, §3).

1. `S ∈ dSeparationModel G`.
2. Every finite probability law that recursively factorizes over `G` satisfies `S`.
3. Every finite probability law satisfying the directed local Markov property for `G` satisfies
   `S`.
4. Every finite probability law satisfying the directed global Markov property for `G` satisfies
   `S`.

The forward implications use GraphicalModelsAndConditionalIndependence §4.4
(Kiiveri–Speed–Carlin 1984 and Lauritzen–Dawid–Larsen–Leimer 1990). The reverse implication
is the witness theorem of §2.2.

Also prove the model-level form: `dSeparationModel G` is the intersection of
`lawIndependenceModel p` over all finite probability laws `p` that recursively factorize over `G`,
allowing the finite state family to vary with `p`.

Package the varying state spaces by a structure containing the state family, its finite nonempty
instances, the law and its normalization proof. Do not quantify over an untyped collection of
laws.

*Needs:* §§1.2–1.3 and §2.2; GraphicalModelsAndConditionalIndependence §4.4.

**Checks.**

- For the empty digraph, every factorizing probability law satisfies every d-separation statement.
- For a complete acyclic orientation, the completeness theorem produces no nontrivial graphical
  conditional independence.
- The reverse implication genuinely ranges over varying finite state spaces; it does not assume a
  witness exists on a previously fixed family.

### 2.4 Existence of faithful finite laws

Because `V` is finite, `CIStatement V` is finite. Enumerate the statements outside
`dSeparationModel G`. For each such statement, choose the witness package of §2.2. Take their finite
pointwise product using §1.4.

Prove:

- the resulting state space at every vertex is finite and nonempty;
- the resulting law is a probability law;
- it recursively factorizes over `G`;
- it satisfies every statement in `dSeparationModel G`;
- it violates every statement outside `dSeparationModel G`;
- hence it is faithful to `G`.

Prove finite faithfulness (Meek 1995, Theorem 5).

> Every finite acyclic digraph has a faithful probability law on some family of finite nonempty
> state spaces.

Also prove that an iterated product over an empty family gives the one-point law; a complete
one-vertex digraph therefore receives a faithful one-point law; faithful laws are preserved by
relabelling; and if `p` is faithful to `G`, then the d-separation model of `G` can be recovered as
`lawIndependenceModel p`.

Do not strengthen this result to prescribed state-space cardinalities or to strict positivity.

*Needs:* §1.4 and §§2.2–2.3; Mathlib finite products, `Fintype` and finite choice.

**Checks.**

- The two orientations of a one-edge graph admit faithful laws and have the same independence
  model.
- The collider and the noncollider orientations of a three-vertex path cannot share a faithful
  law.
- The product construction violates each nongraphical independence because at least one factor
  violates it.

### Dependencies

§2.1 uses §1.2 and GraphicalModelsAndConditionalIndependence §§4.1 and 4.3. §2.2 uses §2.1 and
GraphicalModelsAndConditionalIndependence §§4.2–4.4. §§2.3–2.4 use Layer 1 and §§2.1–2.2.

## Layer 3: Markov equivalence

### 3.1 Skeletons and unshielded colliders

For a digraph `G`, define its simple undirected skeleton `skeleton G` by joining distinct vertices
`a` and `b` when either `G.Adj a b` or `G.Adj b a`.

Develop the basic API: adjacency in the skeleton is symmetric; arrows with distinct endpoints give skeleton edges; for an
acyclic digraph, each skeleton edge has exactly one of its two orientations; skeleton commutes with
induced subgraphs and vertex relabelling; and equality of digraphs gives equality of skeletons.

Define `IsUnshieldedCollider G a b c` by:

- `a`, `b`, `c` are pairwise distinct;
- `G.Adj a b`;
- `G.Adj c b`;
- `a` and `c` are nonadjacent in `skeleton G`.

Prove symmetry under exchange of `a` and `c`; invariance under relabelling; that every unshielded
collider gives the three-vertex induced pattern $a \to b \gets c$; and that reversing either incident
arrow in an acyclic digraph destroys the collider at the same ordered triple.

Use the proposed name `unshieldedColliders G` for the finite set of ordered triples satisfying
`IsUnshieldedCollider G a b c`. Prove the membership equivalence and closure under endpoint
exchange.

*Needs:* GraphicalModelsAndConditionalIndependence §4.1; Mathlib `SimpleGraph`, `Digraph` and finite
sets.

**Checks.**

- The chain and fork orientations of a three-vertex path have no unshielded collider.
- The collider orientation gives exactly two ordered triples, exchanged by swapping endpoints.
- A triangle has no unshielded collider, regardless of its acyclic orientation.

### 3.2 Recovering the skeleton and colliders from separation

For distinct vertices `a` and `b`, define the finite set `separatingSets G a b` of finite sets `C`
disjoint from `{a, b}` such that `DSeparated G {a} {b} C`.

Prove the adjacency criterion:

> `a` and `b` are adjacent in `skeleton G` if and only if `separatingSets G a b` is empty.

For nonadjacent vertices take the ancestors of the two endpoints, including the endpoints.
In the moral graph on this set the two vertices have no edge. A common child in the set
would be an ancestor of one of its parents, contradicting acyclicity. Condition on all other
vertices of the set and apply the moralization theorem.

Deduce that every perfect map is a minimal independence map. After deleting one arrow, its
endpoints admit a separating set. The original edge rules out that separation, so faithfulness
shows the new statement fails in the law.

For distinct `a`, `b`, `c` with skeleton edges $a \mathbin{-} b$ and $b \mathbin{-} c$ but no edge $a \mathbin{-} c$, prove:

- if $a \to b \gets c$, then no set separating `a` and `c` contains `b`;
- if `b` is a noncollider on the path $a \mathbin{-} b \mathbin{-} c$, then every set separating `a` and `c` contains `b`;
- consequently the d-separation model determines whether the triple is an unshielded collider.

Deduce that equal d-separation models imply equal skeletons and, after identifying the common
skeleton, equal unshielded colliders.

*Needs:* §1.3 and §3.1; GraphicalModelsAndConditionalIndependence §§2.1, 4.1 and 4.3.

**Checks.**

- Adjacent vertices are joined by an open path of length one for every permitted conditioning set.
- On $a \to b \to c$, every separating set for `a` and `c` contains `b`.
- On $a \to b \gets c$, no separating set for `a` and `c` contains `b`.

### 3.3 Covered arrows and reversals

For an acyclic digraph `G`, use Chickering (1995, Definition 2). An arrow $a \to b$ is covered when

`parents G b = insert a (parents G a)`.

Define `reverseArrow G a b` by replacing $a \to b$ with $b \to a$ and leaving every other adjacency
unchanged.

Prove the basic reversal theory. For preservation of d-separation, use the ancestral
moral graphs. When both endpoints occur in both ancestral sets, the moral graphs agree.
When reversal adds a parent to the ancestral set, show that its neighbors form a clique
and remove it from paths by shortcutting. Treat a lost parent by reversing the comparison.

- Reversing an arrow preserves the skeleton.
- If $a \to b$ is covered, its reversal is acyclic.
- A covered reversal preserves all unshielded colliders.
- A covered reversal preserves the d-separation model.
- If two acyclic digraphs differ only in the orientation of one skeleton edge and have the same
  unshielded colliders, that edge is covered in both orientations.
- Reversing a single arrow gives an acyclic Markov-equivalent graph exactly when the arrow
  is covered (Chickering 1995, Lemma 1).

Prove the transformation theorem (Chickering 1995, Theorem 2).

> If two acyclic digraphs have the same skeleton and the same unshielded colliders, one can be
> transformed into the other by a finite sequence of covered arrow reversals, with every
> intermediate digraph acyclic and having the same skeleton and unshielded colliders.

Under the theorem's hypotheses, induct on the number of differing orientations. Prove that
if any differ, some differing arrow is covered in the current graph. Return a finite list
starting at the first graph and ending at the second. Record the reversal at every consecutive
pair. When the graphs coincide, use the singleton list.

*Needs:* §§3.1–3.2; GraphicalModelsAndConditionalIndependence §§2.1, 4.1 and 4.3; Mathlib finite
relations and lists.

**Checks.**

- The arrow in a two-vertex digraph is covered and may be reversed.
- In $a \to b \to c$, the arrow $a \to b$ is covered, while $b \to c$ is not covered before the first
  reversal.
- Neither arrow entering an unshielded collider is covered.

### 3.4 Characterization of Markov equivalence

Define `MarkovEquivalent G H` for acyclic digraphs on the same vertex type by

`dSeparationModel G = dSeparationModel H`.

Prove that it is an equivalence relation and is preserved by simultaneous relabelling.

Prove the characterization (Andersson–Madigan–Perlman 1997, Theorem 2.1, and
Frydenberg 1990, Theorem 5.6).

> Two finite acyclic digraphs are Markov equivalent if and only if they have the same skeleton and
> the same unshielded colliders.

The forward direction is §3.2. The reverse direction follows from the covered-reversal sequence of
§3.3.

Prove the following equivalent formulations.

1. `MarkovEquivalent G H`.
2. `G` and `H` have the same skeleton and unshielded colliders.
3. `G` and `H` are connected by a finite sequence of covered reversals.
4. For every finite state family and every probability law `p`, `DagFactorizes G p` if and only if
   `DagFactorizes H p`.
5. For every finite state family and probability law `p`, `IsIMap G p` if and only if
   `IsIMap H p`.
6. There is a finite probability law faithful to both `G` and `H`.

For $1 \to 6$, use the faithful law supplied by §2.4. For $6 \to 1$, use equality with the law's
independence model. For the equivalence with factorization, use
GraphicalModelsAndConditionalIndependence §4.4 and semantic completeness §2.3.

Deduce that Markov-equivalent digraphs are independence maps of exactly the same probability
laws; a law faithful to one member of an equivalence class is faithful to every member; and if
one probability law is faithful to two acyclic digraphs, those digraphs are Markov equivalent.

*Needs:* §§2.3–2.4 and §§3.1–3.3; GraphicalModelsAndConditionalIndependence §§4.2–4.4.

**Checks.**

- The chain $a \to b \to c$, reverse chain $a \gets b \gets c$, and fork $a \gets b \to c$ are pairwise Markov
  equivalent.
- The collider $a \to b \gets c$ is not equivalent to any of those three.
- Every acyclic orientation of a complete graph is Markov equivalent to every other acyclic
  orientation of that graph.
- Take a law faithful to the collider $a \to b \gets c$. The complete orientation in order
  $a,b,c$ is minimal since each deletion asserts a false independence. In order $c,a,b$,
  deleting $c \to a$ leaves the collider, so minimality differs within this class.

### Dependencies

§3.1 uses GraphicalModelsAndConditionalIndependence §4.1. §3.2 uses §1.3 and §3.1 and the
moralization theorem of GraphicalModelsAndConditionalIndependence §4.3. §3.3 uses §§3.1–3.2. §3.4 uses
§§2.3–2.4, §§3.1–3.3 and GraphicalModelsAndConditionalIndependence §§4.2–4.4.

## Layer 4: essential graphs

### 4.1 Partially directed graphs

Define a structure `PartiallyDirectedGraph V` consisting of a loopless directed relation `arrow`,
a simple graph `line`, disjointness of directed and undirected adjacency, and asymmetry of `arrow`.

Define its skeleton, directed part, undirected part, induced subgraphs, transport along a vertex
equivalence, and an orientation, meaning an acyclic digraph with the same skeleton that preserves
every arrow and chooses one direction for every line. A semi-directed path visits distinct vertices, traverses
each consecutive pair along a line or a forward arrow and uses at least one arrow. A
semi-directed cycle follows the same traversal rules with at least three distinct vertices
and repeats only its starting vertex at the end. A chain graph has no such cycle. Define each
chain component by reachability through lines and induce the line graph on its vertices.

Prove that reachability through lines is an equivalence relation whose classes partition the vertices; in a chain graph every arrow
between two chain components points consistently with the acyclic order of components; every
finite chain graph has a linear order of its chain components compatible with all arrows; induced
subgraphs of chain graphs are chain graphs; a loopless asymmetric digraph viewed as a partially directed graph is a
chain graph exactly when it is acyclic; and a simple graph viewed as an entirely undirected
partially directed graph is always a chain graph.

This roadmap does not develop general Markov properties for partially directed graphs.

*Needs:* Mathlib `Digraph`, `SimpleGraph`, reachability and finite quotient orders.

**Checks.**

- A single arrow cannot be traversed back to its tail to form a semi-directed cycle.
- A directed cycle is a semi-directed cycle.
- An undirected cycle lies in one chain component but is not a semi-directed cycle.
- The configuration $a \to b \mathbin{-} c$ is a chain graph.
- Two vertices lie in the same chain component exactly when they are joined by a path consisting
  only of lines.

### 4.2 Essential graphs of equivalence classes

For an acyclic digraph `G`, define its essential graph `essentialGraph G` on the same vertices.

For every skeleton edge `{a, b}`:

- put the arrow $a \to b$ when every acyclic digraph Markov equivalent to `G` contains $a \to b$;
- put the arrow $b \to a$ under the symmetric condition;
- put the line $a \mathbin{-} b$ when the equivalence class contains one member with $a \to b$ and another with
  $b \to a$.

Prove that exactly one of these three alternatives holds.

Develop the essential-graph API (Andersson–Madigan–Perlman 1997, Propositions 4.1–4.3).

- `essentialGraph G` has the same skeleton as `G`;
- every arrow of `essentialGraph G` occurs with that orientation in every member of the
  equivalence class;
- every line admits both orientations among members of the class;
- `essentialGraph G = essentialGraph H` if and only if `MarkovEquivalent G H`;
- `essentialGraph` is invariant under vertex relabelling;
- every member of the equivalence class is an orientation of `essentialGraph G`;
- an acyclic orientation of `essentialGraph G` belongs to the equivalence class exactly when it
  introduces no new unshielded collider.

Define an arrow to be compelled when it has the same orientation in every member of the class and
reversible otherwise. Prove that the arrows of the essential graph are exactly the compelled
adjacencies and its lines are exactly the reversible adjacencies.

*Needs:* §3.4 and §4.1.

**Checks.**

- The essential graph of a two-vertex arrow is one undirected line.
- The essential graph of the three-vertex chain equivalence class is the undirected path.
- The essential graph of an unshielded collider has its two arrows directed into the middle
  vertex.
- An acyclic orientation of an essential graph that introduces a new unshielded collider is not in
  the represented equivalence class.

### 4.3 Protected and strongly protected arrows

For an arrow $a \to b$ in an acyclic digraph, define it to be protected when

`parents G a ≠ (parents G b).erase a`.

Reversing just this arrow gives an acyclic Markov-equivalent digraph exactly when the arrow
is unprotected (Chickering 1995, Lemma 1). Prove that an adjacency is compelled exactly when
its orientation is protected in every member of the class (Andersson–Madigan–Perlman 1997,
Lemmas 3.1–3.2).

In a partially directed graph an arrow $a \to b$ is strongly protected when one of the following
patterns occurs on distinct vertices (Hauser–Bühlmann 2012, Definition 14).

1. $c \to a$ and $c,b$ are nonadjacent.
2. $c \to b$ and $c,a$ are nonadjacent.
3. $a \to c \to b$.
4. There are lines $a \mathbin{-} c$ and $a \mathbin{-} d$, arrows $c \to b$ and $d \to b$, and no adjacency
   between $c$ and $d$.

Prove that every arrow of an essential graph is strongly protected, that strong protection
agrees with protection in an acyclic digraph, and that both are invariant under relabelling.

*Needs:* §§3.3–3.4 and §§4.1–4.2.

**Checks.**

- Each arrow entering an unshielded collider is strongly protected.
- The only arrow of a two-vertex digraph is unprotected.
- In $a \to b \to c$, the second arrow is protected but reverses after reversing the first.
- In the triangle $a \to b \gets c$ with line $a \mathbin{-} c$, neither arrow is strongly protected.
- A lone arrow cannot serve as its own second incoming arrow in pattern 2.

### 4.4 Characterization of essential graphs

Prove that `essentialGraph G` is a chain graph.

For every chain component `τ` of `essentialGraph G`, prove that its induced undirected simple graph
is chordal. Use PerfectAndChordalGraphs §1.1 for chordality and §1.4 for perfect elimination
orderings.

Prove that the induced configuration $a \to b \mathbin{-} c$ with no adjacency between `a` and `c` cannot occur
in an essential graph.

Prove the characterization theorem (Andersson–Madigan–Perlman 1997, Theorem 4.1).

> A finite partially directed graph `P` is the essential graph of an acyclic digraph if and only
> if:
>
> 1. `P` is a chain graph;
> 2. the undirected graph induced by every chain component is chordal;
> 3. no induced configuration $a \to b \mathbin{-} c$ occurs with `a` and `c` nonadjacent;
> 4. every arrow of `P` is strongly protected.

For the reverse implication, choose a perfect elimination ordering in each chordal chain component;
orient its lines consistently with the reverse elimination order; prove that the resulting digraph
is acyclic; prove that it has no unshielded colliders beyond those forced by `P`; prove that all
arrows of `P` are compelled by strong protection; prove that every line of `P` is reversible in
some member of the resulting equivalence class; and conclude that `P` is the essential graph of
the constructed digraph.

Prove the orientation theorem (Andersson–Madigan–Perlman 1997, Propositions 4.1–4.3).

> The members of the equivalence class of `G` are exactly the digraphs obtained by orienting each
> chordal chain component of `essentialGraph G` in reverse perfect elimination order,
> without changing its directed arrows.

Deduce that an entirely undirected simple graph is an essential graph exactly when it is chordal;
an acyclic digraph equals its own essential graph exactly when every arrow is protected; and an
acyclic digraph has an entirely undirected essential graph exactly when it has no unshielded
colliders.

*Needs:* §§4.1–4.3; PerfectAndChordalGraphs §§1.1 and 1.4.

**Checks.**

- A chordless undirected four-cycle is not an essential graph.
- Every tree, viewed as an undirected partially directed graph, is an essential graph because it is
  chordal.
- The essential graph of an unshielded collider satisfies the strong-protection condition.
- The forbidden induced configuration distinguishes essential graphs from arbitrary chain graphs.

### Dependencies

§4.1 uses Mathlib graph theory. §4.2 uses §3.4 and §4.1. §4.3 uses §§3.3–3.4 and §§4.1–4.2. §4.4
uses §§4.1–4.3 and PerfectAndChordalGraphs §§1.1 and 1.4.

## Worked examples

### Chains, forks and colliders

On three vertices with path skeleton $a \mathbin{-} b \mathbin{-} c$, verify directly that $a \to b \to c$, $a \gets b \gets c$ and
$a \gets b \to c$ have the same d-separation model; their essential graph is the undirected path;
$a \to b \gets c$ has a different d-separation model; and its essential graph is itself.

*Needs:* §§3.4 and 4.2.

### Complete skeletons

For every finite complete simple graph, prove that all of its acyclic orientations are Markov
equivalent and that their common essential graph is the entirely undirected complete graph. Relate
acyclic orientations of the complete graph to linear orders of its vertices.

*Needs:* §§3.4 and 4.2; Mathlib finite linear orders.

### Trees

For a finite tree `T`, characterize the Markov-equivalence classes of its acyclic orientations by
their unshielded colliders. Prove that an orientation with no unshielded collider has `T` itself as
its entirely undirected essential graph.

*Needs:* §§3.4 and 4.4; Mathlib finite trees.

### A partially directed diamond

Give a four-vertex example whose essential graph has both directed and undirected adjacencies.
Enumerate its equivalence class, verify the common skeleton and unshielded colliders, and check the
strongly protected arrows and the chordal chain components.

*Needs:* §§4.2–4.4.

## Scope and ownership

This roadmap owns conditional-independence statements and independence models as reusable finite
combinatorial objects; independence maps, dependence maps, perfect maps and faithful laws for
finite acyclic digraphs; products of finite laws and the intersection theorem for their
independence models; finite witness laws for failed d-separation statements; semantic completeness
of d-separation; existence of a faithful finite law for every finite acyclic digraph; skeletons and
unshielded colliders of digraphs; covered arrows and covered-reversal sequences; Markov equivalence
and its characterization by skeletons and unshielded colliders; partially directed graphs to the
extent required for essential graphs; compelled, reversible, protected and strongly protected
arrows; and essential graphs and their characterization by chain structure, chordal components,
forbidden flags and strong protection.

GraphicalModelsAndConditionalIndependence owns conditional independence by margins, its calculus,
acyclic digraphs, parents, ancestors and descendants, recursive factorization, directed local and
global Markov properties, d-separation, moralization and the equivalence of the directed Markov
properties. The prototype follows the definitions in GraphicalModelsAndConditionalIndependence §§4.1–4.3.

PerfectAndChordalGraphs owns chordal simple graphs, simplicial vertices and perfect elimination
orderings. This roadmap uses those results for the undirected chain components of essential graphs.

Outside the scope are general chain-graph Markov properties, arbitrary mixed-graph separation
theories, infinite vertex sets, prescribed-cardinality faithful laws, strictly positive
faithful-law existence, Gaussian laws, parameter spaces, numerical procedures, estimation,
interventions and complexity bounds.

## Exact supplier contracts

### From GraphicalModelsAndConditionalIndependence

- **§1.1:** `margin` and `CondIndep` for finite laws on dependent finite state spaces, including
  trivial conditional independences with an empty side.
- **§1.3:** `condIndep_union_iff`, giving decomposition, weak union and contraction.
- **§1.4:** the intersection property for positive laws.
- **§2.1:** separation in simple graphs, used through the moralization comparison.
- **§4.1:** `IsAcyclic`, `parents`, `descendants`, `ancestors`, topological orders and the basic
  closure properties of these sets.
- **§4.2:** `DagFactorizes` and `IsDirectedLocalMarkov`.
- **§4.3:** open paths, `DSeparated`, moral graphs and
  `dSeparated_iff_separates_moralGraphOn`.
- **§4.4:** `IsDirectedGlobalMarkov` and `dagFactorizes_tfae`, identifying recursive
  factorization, the directed local property and the directed global property for probability
  laws.

### From PerfectAndChordalGraphs

- **§1.1:** `SimpleGraph.IsChordal`, induced-subgraph preservation and the basic chordal-graph API.
- **§1.3:** simplicial vertices in finite chordal graphs.
- **§1.4:** perfect elimination orderings and
  `isChordal_iff_exists_isPerfectEliminationOrder`.

### From Mathlib

- `Finset`, `Fintype`, `Set`, finite dependent products and finite sums.
- `Equiv` and transport of finite structures.
- `Digraph` and `SimpleGraph`.
- `Relation.TransGen` and `Relation.ReflTransGen`.
- finite minima and finite choice.
- lists and pairwise relations for paths and reversal sequences.
- `ZMod 2` for the parity witness laws.
- finite sets of ordered triples for unshielded colliders.

## References

- D. M. Chickering, [A Transformational Characterization of Equivalent Bayesian Network Structures](https://arxiv.org/abs/1302.4938), UAI 1995, Definition 2, Lemma 1 and Theorem 2.
- C. Meek, [Strong Completeness and Faithfulness in Bayesian Networks](https://arxiv.org/abs/1302.4973), UAI 1995, Theorem 5.
- A. Hauser and P. Bühlmann, [Characterization and Greedy Learning of Interventional Markov Equivalence Classes of Directed Acyclic Graphs](https://www.jmlr.org/papers/v13/hauser12a.html), JMLR 13 (2012), Definition 14.

- A. P. Dawid, "Conditional Independence in Statistical Theory," *Journal of the Royal
  Statistical Society, Series B*, 41 (1979), 1–31. Use §§2–4 for the conditional-independence
  calculus and its symmetry, decomposition, weak-union and contraction properties.
- H. Kiiveri, T. P. Speed and J. B. Carlin, "Recursive Causal Models," *Journal of the Australian
  Mathematical Society, Series A*, 36 (1984), 30–52. Use the factorization and directed Markov
  equivalence statements only through GraphicalModelsAndConditionalIndependence, which owns their
  formalization.
- S. L. Lauritzen, A. P. Dawid, B. N. Larsen and H.-G. Leimer, "Independence Properties of
  Directed Markov Fields," *Networks*, 20 (1990), 491–505. Use the directed local, global and
  recursive-factorization equivalences only through GraphicalModelsAndConditionalIndependence.
- D. Geiger, T. Verma and J. Pearl, "Identifying Independence in Bayesian Networks," *Networks*,
  20 (1990), 507–534. Use the definitions of independence maps and perfect maps on p. 512; §3 for
  soundness and completeness of d-separation; and Theorem 10 and its binary witness construction
  on pp. 523–525.
- M. Frydenberg, "The Chain Graph Markov Property," *Scandinavian Journal of Statistics*, 17
  (1990), 333–353. Use Theorem 5.6 for the graph-theoretic characterization of Markov equivalence.
- S. A. Andersson, D. Madigan and M. D. Perlman, "A Characterization of Markov Equivalence
  Classes for Acyclic Digraphs," *The Annals of Statistics*, 25 (1997), 505–541. Use Theorem 2.1
  for the skeleton-and-unshielded-collider characterization; Lemmas 3.1–3.2 for reversible arrows
  and reversal sequences; Propositions 4.1–4.3 for the elementary properties and orientations of
  essential graphs; and Theorem 4.1 for their intrinsic characterization.
