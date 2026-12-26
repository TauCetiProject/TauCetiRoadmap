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
directed global Markov property. This roadmap does not redefine any of those notions. It builds on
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
  `c` are distinct, the arrows `a → b` and `c → b` occur, and `a` and `c` are not adjacent in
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

**Checks.**

- On a vertex type with fewer than two vertices, every statement has an empty left or right side.
- Exchanging the two sides twice returns the original statement.
- Transport along the identity equivalence fixes every statement and every independence model.

*Needs:* Mathlib `Finset`, `Set`, `Equiv`, finite products and decidable equality.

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

The law results are packaging lemmas around GraphicalModelsAndConditionalIndependence §§1.3–1.4.
The d-separation closure laws may be proved either directly from open paths or by the moralization
theorem of GraphicalModelsAndConditionalIndependence §4.3 and the separation calculus of its §2.1.
Choose one route and expose the resulting statements independently of that proof.

**Checks.**

- The d-separation model of the empty digraph contains every statement.
- On the chain `a → b → c`, the statement `{a} ⊥ {c} | {b}` belongs to the model, while
  `{a} ⊥ {c} | ∅` does not.
- On the collider `a → b ← c`, `{a} ⊥ {c} | ∅` belongs to the model, while
  `{a} ⊥ {c} | {b}` does not.

*Needs:* §1.1; GraphicalModelsAndConditionalIndependence §§1.1, 1.3, 1.4, 2.1, 4.1 and 4.3.

### 1.3 Independence maps, perfect maps and faithfulness

For independence models `M` and `N`, define:

- `M.IsIMap N` to mean `M ⊆ N`;
- `M.IsDMap N` to mean `N ⊆ M`;
- `M.IsPerfectMap N` to mean `M = N`.

Prove the elementary order theory of these notions: reflexivity and transitivity of `IsIMap` and
`IsDMap`; antisymmetry in the form that being both an independence map and a dependence map is
equivalent to being a perfect map; preservation by transport; replacement of either model by an
equal model; and composition of maps through an intermediate model.

For an acyclic digraph `G` and probability law `p`, define:

- `G.IsIMap p` to mean `dSeparationModel G ⊆ lawIndependenceModel p`;
- `G.IsDMap p` to mean the reverse inclusion;
- `G.IsPerfectMap p` to mean equality;
- `p.IsFaithful G` as the same equality, with the law as the grammatical subject.

Prove that `G.IsPerfectMap p` is equivalent to `p.IsFaithful G`; a probability law factorizing over
`G` makes `G` an independence map; the directed global Markov property is equivalent to
`G.IsIMap p`; faithfulness implies both factorization and the directed global Markov property; and
all four notions are preserved by simultaneous relabelling of vertices and state spaces.

Define `G.IsMinimalIMap p` to mean that `G` is an independence map of `p` and deleting any one
arrow of `G` destroys this property. Define arrow deletion and prove that it preserves acyclicity.
Prove that a faithful acyclic digraph is a minimal independence map.

Do not claim uniqueness of a minimal independence map: Markov-equivalent digraphs provide distinct
minimal independence maps of the same faithful law.

**Checks.**

- Both orientations of a single adjacency are perfect maps of every faithful two-variable law with
  no nontrivial independence.
- The empty digraph is a perfect map exactly for laws whose coordinate independence model is the
  full d-separation model of the empty digraph.
- Every perfect map is a minimal independence map, but minimality alone need not imply perfection.

*Needs:* §§1.1–1.2; GraphicalModelsAndConditionalIndependence §§4.2 and 4.4.

### 1.4 Products of finite laws

For state families `X` and `Y` on the same vertex type, identify configurations in the pointwise
product family `v ↦ X v × Y v` with pairs of configurations.

For laws `p` on `X` and `q` on `Y`, define their pointwise product law by

`prodLaw p q x = p (fun v ↦ (x v).1) * q (fun v ↦ (x v).2)`.

Prove:

- the total mass of `prodLaw p q` is the product of the total masses;
- the product of probability laws is a probability law;
- margins of the product law are products of margins;
- a conditional-independence statement holds in the product law if and only if it holds in both
  factors;
- consequently,
  `lawIndependenceModel (prodLaw p q) =
    lawIndependenceModel p ∩ lawIndependenceModel q`;
- finite iterated products satisfy the analogous intersection theorem;
- if every factor recursively factorizes over the same acyclic digraph, their product law
  recursively factorizes over that digraph;
- the same conclusion holds for the directed global Markov property.

The reverse implication in the conditional-independence theorem is proved by summing the product
identity over configurations in the other factor. It must not rely on positivity.

**Checks.**

- A product with a one-point probability space has the same independence model as the original
  law.
- If one factor violates a statement and the other satisfies it, their product violates it.
- The product of two factorizing laws remains normalized and factorizing.

*Needs:* §§1.1–1.3; GraphicalModelsAndConditionalIndependence §§1.1 and 4.2; Mathlib finite sums and
finite dependent products.

### Dependencies

§1.1 uses Mathlib only. §§1.2–1.3 use GraphicalModelsAndConditionalIndependence §§1.1, 1.3–1.4,
2.1 and 4.1–4.4. §1.4 uses §§1.1–1.3 and the finite-law API supplied by
GraphicalModelsAndConditionalIndependence §1.1.

## Layer 2: completeness of d-separation

### 2.1 Minimal open paths and witness subgraphs

Suppose that singleton sets `{a}` and `{b}` are not d-separated by `C`. Starting from an open path
from `a` to `b`, prove that there is one minimizing first its number of colliders and then its
length.

Develop the structural properties of such a minimal path.

- Every collider on the path has a directed path to some vertex of `C`.
- These directed paths may be chosen so that their internal vertices avoid the original path and
  avoid one another except where equality is forced.
- Segments between successive colliders can be replaced by directed paths without introducing new
  open paths relevant to the chosen endpoints.
- The union of the minimal path and the chosen descendant paths supports an acyclic subgraph
  `witnessSubgraph G a b C`.
- Inclusion of this subgraph into `G` preserves the chosen open path.
- The independence model of `G` is contained in the independence model forced by the recursive
  basis of the witness subgraph.

State the construction independently of arbitrary choices: the subsequent theorem may quantify
over a chosen minimal path and chosen descendant paths rather than selecting them canonically.

**Checks.**

- A collider-free open path has no descendant paths to add.
- For `a → d ← b` with `d → c` and `C = {c}`, the witness subgraph contains the four vertices and
  all three arrows.
- No internal noncollider of the selected path lies in `C`.

*Needs:* GraphicalModelsAndConditionalIndependence §§4.1 and 4.3; Mathlib finiteness and minimal
elements of finite nonempty sets.

### 2.2 Finite witness laws

For the witness subgraph of §2.1, construct a finite probability law from independent fair bits and
deterministic parity relations.

- Every source vertex carries an independent fair bit.
- Every other relevant vertex is the sum modulo two of its relevant parents.
- Vertices outside the witness subgraph carry one-point state spaces or independent dummy
  coordinates, with the choice stated uniformly.
- Give the law by explicit normalized kernels, so recursive factorization is immediate.
- Prove that the law recursively factorizes over the witness subgraph and over the original
  digraph after adding kernels independent of unused parent coordinates.
- Prove that the endpoint variables are conditionally dependent given the coordinates in `C`.
- Extend the singleton construction to disjoint nonempty finite sets `A` and `B` by selecting
  endpoints `a ∈ A` and `b ∈ B` joined by an open path.
- Treat empty `A` or `B` separately: such a statement always holds and therefore cannot witness
  failure.

Obtain the witness theorem:

> If `DSeparated G A B C` fails, there are finite nonempty state spaces and a probability law `p`
> such that `DagFactorizes G p` holds while `CondIndep p A B C` fails.

The state spaces in this theorem are supplied by the construction. No fixed binary-state theorem
is asserted.

**Checks.**

- On `a → b`, choose `b = a`; then `{a} ⊥ {b} | ∅` fails.
- On `a → d ← b`, independent fair bits at `a` and `b` and the parity value at `d` make `a` and
  `b` independent unconditionally but dependent given `d`.
- On `a → d ← b` and `d → c`, conditioning on `c` also makes the endpoints dependent.

*Needs:* §2.1; GraphicalModelsAndConditionalIndependence §§4.2–4.4; Mathlib `ZMod 2` or `Bool`
together with finite sums.

### 2.3 Semantic completeness

For an acyclic digraph `G` and a statement `S`, prove the following equivalent forms of
completeness.

1. `S ∈ dSeparationModel G`.
2. Every finite probability law that recursively factorizes over `G` satisfies `S`.
3. Every finite probability law satisfying the directed local Markov property for `G` satisfies
   `S`.
4. Every finite probability law satisfying the directed global Markov property for `G` satisfies
   `S`.

The forward implications use GraphicalModelsAndConditionalIndependence §4.4. The reverse implication
is the witness theorem of §2.2.

Also prove the model-level form: `dSeparationModel G` is the intersection of
`lawIndependenceModel p` over all finite probability laws `p` that recursively factorize over `G`,
allowing the finite state family to vary with `p`.

Package the varying state spaces by a structure containing the state family, its finite nonempty
instances, the law and its normalization proof. Do not quantify over an untyped collection of
laws.

**Checks.**

- For the empty digraph, every factorizing law satisfies every d-separation statement.
- For a complete acyclic orientation, the completeness theorem produces no nontrivial graphical
  conditional independence.
- The reverse implication genuinely ranges over varying finite state spaces; it does not assume a
  witness exists on a previously fixed family.

*Needs:* §§1.2–1.3 and §2.2; GraphicalModelsAndConditionalIndependence §4.4.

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

State the main theorem:

> Every finite acyclic digraph has a faithful probability law on some family of finite nonempty
> state spaces.

Also prove that an iterated product over an empty family gives the one-point law; a complete
one-vertex digraph therefore receives a faithful one-point law; faithful laws are preserved by
relabelling; and if `p` is faithful to `G`, then the d-separation model of `G` can be recovered as
`lawIndependenceModel p`.

Do not strengthen this result to prescribed state-space cardinalities or to strict positivity.

**Checks.**

- The two orientations of a one-edge graph admit faithful laws and have the same independence
  model.
- The collider and the noncollider orientations of a three-vertex path cannot share a faithful
  law.
- The product construction violates each nongraphical independence because at least one factor
  violates it.

*Needs:* §§1.4 and 2.2–2.3; Mathlib finite products, `Fintype` and finite choice.

### Dependencies

§2.1 uses GraphicalModelsAndConditionalIndependence §§4.1 and 4.3. §2.2 uses §2.1 and
GraphicalModelsAndConditionalIndependence §§4.2–4.4. §§2.3–2.4 use Layer 1 and §§2.1–2.2.

## Layer 3: Markov equivalence

### 3.1 Skeletons and unshielded colliders

For a digraph `G`, define its simple undirected skeleton `G.skeleton` by joining distinct vertices
`a` and `b` when either `G.Adj a b` or `G.Adj b a`.

Develop the basic API: adjacency in the skeleton is symmetric; arrows give skeleton edges; for an
acyclic digraph, each skeleton edge has exactly one of its two orientations; skeleton commutes with
induced subgraphs and vertex relabelling; and equality of digraphs gives equality of skeletons.

Define `G.IsUnshieldedCollider a b c` by:

- `a`, `b`, `c` are pairwise distinct;
- `G.Adj a b`;
- `G.Adj c b`;
- `a` and `c` are nonadjacent in `G.skeleton`.

Prove symmetry under exchange of `a` and `c`; invariance under relabelling; that every unshielded
collider gives the three-vertex induced pattern `a → b ← c`; and that reversing either incident
arrow destroys that collider unless another required equality is impossible by distinctness.

Define `G.unshieldedColliders` as the finite set of endpoint-symmetric triples, using either a
quotient by endpoint exchange or a set of ordered triples closed under that exchange. Choose one
representation and provide membership lemmas that allow theorem statements without quotient
manipulation.

**Checks.**

- The chain and fork orientations of a three-vertex path have no unshielded collider.
- The collider orientation has exactly the collider with middle vertex at the arrowheads.
- A triangle has no unshielded collider, regardless of its acyclic orientation.

*Needs:* GraphicalModelsAndConditionalIndependence §4.1; Mathlib `SimpleGraph`, `Digraph` and finite
sets.

### 3.2 Recovering the skeleton and colliders from separation

For distinct vertices `a` and `b`, define the finite set `separatingSets G a b` of finite sets `C`
disjoint from `{a, b}` such that `DSeparated G {a} {b} C`.

Prove the adjacency criterion:

> `a` and `b` are adjacent in `G.skeleton` if and only if `separatingSets G a b` is empty.

For the reverse direction, construct a separating set for nonadjacent vertices using a topological
order and the directed local Markov property at the later vertex, or use the moralization theorem
with an appropriate ancestral set. The proof must produce the actual separating set.

For distinct `a`, `b`, `c` with skeleton edges `a-b` and `b-c` but no edge `a-c`, prove:

- if `a → b ← c`, then no set separating `a` and `c` contains `b`;
- if `b` is a noncollider on the path `a-b-c`, then every set separating `a` and `c` contains `b`;
- consequently the d-separation model determines whether the triple is an unshielded collider.

Deduce that equal d-separation models imply equal skeletons and, after identifying the common
skeleton, equal unshielded colliders.

**Checks.**

- Adjacent vertices are joined by an open path of length one for every permitted conditioning set.
- On `a → b → c`, every separating set for `a` and `c` contains `b`.
- On `a → b ← c`, no separating set for `a` and `c` contains `b`.

*Needs:* §3.1; GraphicalModelsAndConditionalIndependence §§4.1, 4.3 and 4.4.

### 3.3 Covered arrows and reversals

For an acyclic digraph `G`, define an arrow `a → b` to be covered when

`parents G b = insert a (parents G a)`.

Define `reverseArrow G a b` by replacing `a → b` with `b → a` and leaving every other adjacency
unchanged.

Prove the basic reversal theory.

- Reversing an arrow preserves the skeleton.
- If `a → b` is covered, its reversal is acyclic.
- A covered reversal preserves all unshielded colliders.
- A covered reversal preserves the d-separation model.
- If two acyclic digraphs differ only in the orientation of one skeleton edge and have the same
  unshielded colliders, that edge is covered in both orientations.
- Coveredness is preserved in the precise form needed after a preceding covered reversal.

Prove the transformation theorem:

> If two acyclic digraphs have the same skeleton and the same unshielded colliders, one can be
> transformed into the other by a finite sequence of covered arrow reversals, with every
> intermediate digraph acyclic and having the same skeleton and unshielded colliders.

The proof may induct on the finite set of arrows whose orientations differ, choosing a maximal
differing vertex in a common topological comparison. The theorem must return a finite list of
intermediate digraphs and record the property of every consecutive pair.

**Checks.**

- The arrow in a two-vertex digraph is covered and may be reversed.
- In `a → b → c`, the arrow `a → b` is covered, while `b → c` is not covered before the first
  reversal.
- Neither arrow entering an unshielded collider is covered.

*Needs:* §§3.1–3.2; GraphicalModelsAndConditionalIndependence §4.1; Mathlib finite relations, lists
and topological orders supplied by GraphicalModelsAndConditionalIndependence §4.1.

### 3.4 Characterization of Markov equivalence

Define `G.MarkovEquivalent H` for acyclic digraphs on the same vertex type by

`dSeparationModel G = dSeparationModel H`.

Prove that it is an equivalence relation and is preserved by simultaneous relabelling.

Prove the main characterization:

> Two finite acyclic digraphs are Markov equivalent if and only if they have the same skeleton and
> the same unshielded colliders.

The forward direction is §3.2. The reverse direction follows from the covered-reversal sequence of
§3.3.

Prove the following equivalent formulations.

1. `G.MarkovEquivalent H`.
2. `G` and `H` have the same skeleton and unshielded colliders.
3. `G` and `H` are connected by a finite sequence of covered reversals.
4. For every finite state family and every probability law `p`, `DagFactorizes G p` if and only if
   `DagFactorizes H p`.
5. For every finite state family and probability law `p`, `G.IsIMap p` if and only if
   `H.IsIMap p`.
6. There is a finite probability law faithful to both `G` and `H`.

For `1 → 6`, use the faithful law supplied by §2.4. For `6 → 1`, use equality with the law's
independence model. For the equivalence with factorization, use
GraphicalModelsAndConditionalIndependence §4.4 and semantic completeness §2.3.

Deduce that Markov-equivalent digraphs have the same minimal independence maps among acyclic
digraphs; a law faithful to one member of an equivalence class is faithful to every member; and if
one probability law is faithful to two acyclic digraphs, those digraphs are Markov equivalent.

**Checks.**

- The chain `a → b → c`, reverse chain `a ← b ← c`, and fork `a ← b → c` are pairwise Markov
  equivalent.
- The collider `a → b ← c` is not equivalent to any of those three.
- Every acyclic orientation of a complete graph is Markov equivalent to every other acyclic
  orientation of that graph.

*Needs:* §2.4 and §§3.1–3.3; GraphicalModelsAndConditionalIndependence §§4.2–4.4.

### Dependencies

§3.1 uses GraphicalModelsAndConditionalIndependence §4.1. §3.2 uses §3.1 and the d-separation
theory of GraphicalModelsAndConditionalIndependence §§4.3–4.4. §3.3 uses §§3.1–3.2. §3.4 uses
§2.4, §§3.1–3.3 and GraphicalModelsAndConditionalIndependence §§4.2–4.4.

## Layer 4: essential graphs

### 4.1 Partially directed graphs

Define a structure `PartiallyDirectedGraph V` consisting of a loopless directed relation `arrow`,
a simple graph `line`, disjointness of directed and undirected adjacency, and asymmetry of `arrow`.

Define its skeleton, directed part, undirected part, induced subgraphs, transport along a vertex
equivalence, and an orientation, meaning an acyclic digraph with the same skeleton that preserves
every arrow and chooses one direction for every line. Define a semi-directed path and
semi-directed cycle; a chain graph, meaning a partially directed graph with no semi-directed
cycle; the undirected chain component of a vertex, defined by reachability through lines; and the
simple graph induced by a chain component.

Prove that chain components form an equivalence relation and partition the vertices; every arrow
between two chain components points consistently with the acyclic order of components; every
finite chain graph has a linear order of its chain components compatible with all arrows; induced
subgraphs of chain graphs are chain graphs; a digraph viewed as a partially directed graph is a
chain graph exactly when it is acyclic; and a simple graph viewed as an entirely undirected
partially directed graph is always a chain graph.

This roadmap does not develop general Markov properties for partially directed graphs.

**Checks.**

- A directed cycle is a semi-directed cycle.
- An undirected cycle lies in one chain component but is not a semi-directed cycle.
- The configuration `a → b-c` is a chain graph.
- Two vertices lie in the same chain component exactly when they are joined by a path consisting
  only of lines.

*Needs:* Mathlib `Digraph`, `SimpleGraph`, reachability and finite quotient orders.

### 4.2 Essential graphs of equivalence classes

For an acyclic digraph `G`, define its essential graph `essentialGraph G` on the same vertices.

For every skeleton edge `{a, b}`:

- put the arrow `a → b` when every acyclic digraph Markov equivalent to `G` contains `a → b`;
- put the arrow `b → a` under the symmetric condition;
- put the line `a-b` when the equivalence class contains one member with `a → b` and another with
  `b → a`.

Prove that exactly one of these three alternatives holds.

Develop the essential-graph API:

- `essentialGraph G` has the same skeleton as `G`;
- every arrow of `essentialGraph G` occurs with that orientation in every member of the
  equivalence class;
- every line admits both orientations among members of the class;
- `essentialGraph G = essentialGraph H` if and only if `G.MarkovEquivalent H`;
- `essentialGraph` is invariant under vertex relabelling;
- every member of the equivalence class is an orientation of `essentialGraph G`;
- an acyclic orientation of `essentialGraph G` belongs to the equivalence class exactly when it
  introduces no new unshielded collider.

Define an arrow to be compelled when it has the same orientation in every member of the class and
reversible otherwise. Prove that the arrows of the essential graph are exactly the compelled
adjacencies and its lines are exactly the reversible adjacencies.

**Checks.**

- The essential graph of a two-vertex arrow is one undirected line.
- The essential graph of the three-vertex chain equivalence class is the undirected path.
- The essential graph of an unshielded collider has its two arrows directed into the middle
  vertex.
- An acyclic orientation of an essential graph that introduces a new unshielded collider is not in
  the represented equivalence class.

*Needs:* §3.4 and §4.1.

### 4.3 Protected and strongly protected arrows

For an arrow `a → b` in an acyclic digraph, define it to be protected when

`parents G a ≠ parents G b \ {a}`.

Prove that an arrow is reversible within its Markov-equivalence class if and only if it is
unprotected; an arrow is compelled if and only if it is protected in every member of the
equivalence class; and every arrow of an essential graph is protected in every acyclic orientation
belonging to its class.

For a partially directed graph, define a strongly protected arrow by the four induced local
configurations of Andersson–Madigan–Perlman: the configurations in which reversing the arrow would
create a directed cycle, destroy an existing unshielded collider, or create a new unshielded
collider. State the configurations explicitly as adjacency and nonadjacency conditions rather than
only by a diagram.

Prove that every strongly protected arrow is compelled in every acyclic orientation; every arrow
of an essential graph is strongly protected in the essential graph; in an acyclic digraph, strong
protection agrees with protection; and protection and strong protection are invariant under
relabelling.

**Checks.**

- Each arrow entering an unshielded collider is strongly protected.
- The only arrow of a two-vertex digraph is unprotected.
- An arrow on a directed triangle cannot occur because the digraph is acyclic; the protection
  configurations must not accidentally accept such a cycle.

*Needs:* §§3.3–3.4 and §§4.1–4.2.

### 4.4 Characterization of essential graphs

Prove that `essentialGraph G` is a chain graph.

For every chain component `τ` of `essentialGraph G`, prove that its induced undirected simple graph
is chordal. Use PerfectAndChordalGraphs §1.1 for chordality and §1.4 for perfect elimination
orderings.

Prove that the induced configuration `a → b-c` with no adjacency between `a` and `c` cannot occur
in an essential graph.

Prove the characterization theorem:

> A finite partially directed graph `P` is the essential graph of an acyclic digraph if and only
> if:
>
> 1. `P` is a chain graph;
> 2. the undirected graph induced by every chain component is chordal;
> 3. no induced configuration `a → b-c` occurs with `a` and `c` nonadjacent;
> 4. every arrow of `P` is strongly protected.

For the reverse implication, choose a perfect elimination ordering in each chordal chain component;
orient its lines consistently with the reverse elimination order; prove that the resulting digraph
is acyclic; prove that it has no unshielded colliders beyond those forced by `P`; prove that all
arrows of `P` are compelled by strong protection; prove that every line of `P` is reversible in
some member of the resulting equivalence class; and conclude that `P` is the essential graph of
the constructed digraph.

Also prove the orientation theorem:

> The members of the equivalence class of `G` are exactly the digraphs obtained by orienting each
> chordal chain component of `essentialGraph G` according to a perfect elimination ordering,
> without changing its directed arrows.

Deduce that an entirely undirected simple graph is an essential graph exactly when it is chordal;
an acyclic digraph equals its own essential graph exactly when every arrow is protected; and an
acyclic digraph has an entirely undirected essential graph exactly when it has no unshielded
colliders.

**Checks.**

- A chordless undirected four-cycle is not an essential graph.
- Every tree, viewed as an undirected partially directed graph, is an essential graph because it is
  chordal.
- The essential graph of an unshielded collider satisfies the strong-protection condition.
- The forbidden induced configuration distinguishes essential graphs from arbitrary chain graphs.

*Needs:* §§4.1–4.3; PerfectAndChordalGraphs §§1.1 and 1.4.

### Dependencies

§4.1 uses Mathlib graph theory. §4.2 uses §3.4 and §4.1. §4.3 uses §§3.3–3.4 and §§4.1–4.2. §4.4
uses §§4.1–4.3 and PerfectAndChordalGraphs §§1.1 and 1.4.

## Worked examples

### Chains, forks and colliders

On three vertices with path skeleton `a-b-c`, verify directly that `a → b → c`, `a ← b ← c` and
`a ← b → c` have the same d-separation model; their essential graph is the undirected path;
`a → b ← c` has a different d-separation model; and its essential graph is itself.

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
properties. This roadmap imports those notions without restating them.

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
- `ZMod 2` or `Bool` for the parity witness laws.
- quotient or symmetric-set infrastructure if unshielded colliders are represented modulo exchange
  of their endpoints.

## References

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
