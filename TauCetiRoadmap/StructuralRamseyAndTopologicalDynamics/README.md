# Roadmap: structural Ramsey theory and the topological dynamics of automorphism groups

**Summary.** The automorphism group of a countable ultrahomogeneous structure is a closed subgroup
of the permutation group of its universe, and its dynamics is controlled by the finite
combinatorics of the structure's finite substructures. The two headline theorems are due to
Kechris, Pestov and Todorčević. First, the automorphism group is *extremely amenable* (every
continuous action on a nonempty compact Hausdorff space has a fixed point) exactly when the class
of finite substructures has the Ramsey property for embeddings. Second, when an expansion of the
structure by a linear order has the Ramsey property and the *ordering property*, the closure of
the orbit of that order is the *universal minimal flow*: the unique minimal flow that maps onto
every other.

The roadmap builds the theory on both sides. On the dynamical side it defines flows, extreme
amenability, universal minimal flows and unique ergodicity. It proves that universal minimal flows
exist and are unique, by Gutman and Li's transfinite argument, and it relates amenability and
unique ergodicity of the group to invariant measures on the universal minimal flow
(Angel–Kechris–Lyons). On the combinatorial side it proves that finite linear orders, finite
ordered graphs and finite ordered `K_n`-free graphs are Ramsey classes (the finite Ramsey theorem
and the Nešetřil–Rödl theorem, through the partite construction and Hales–Jewett). It derives the
ordering property from the Ramsey property by a comparison colouring.

The applications are worked in full:

- `Aut(ℚ, <)` is extremely amenable (Pestov);
- the universal minimal flow of `S∞` is the space of linear orders of `ℕ` (Glasner–Weiss), and
  `S∞` is uniquely ergodic;
- the same holds for the automorphism group of the Rado graph, which is uniquely ergodic by
  Angel, Kechris and Lyons's counting argument;
- the automorphism groups of the Henson graphs are amenable and not extremely amenable;
- the discrete group `ℤ` is amenable and not uniquely ergodic, through the natural extension of
  Oxtoby's Toeplitz subshift.

Together with the free group `F₂`, which is not amenable, these witnesses separate extreme
amenability, unique ergodicity and amenability.

Mathlib supplies Fraïssé theory (`IsFraisse`, `IsUltrahomogeneous`, `IsFraisseLimit` and the
Fraïssé limit of dense linear orders), the Hales–Jewett theorem, minimal actions, character spaces
and invariant measures. Tau Ceti supplies the Polish topology on `Equiv.Perm` of a countable
discrete space, the finite hypergraph Ramsey theorem, the Rado graph, amenability of topological
groups with `UCB`, and McDiarmid's inequality.

Layer 0 sets up automorphism groups, cosets and spaces of orders. Layer 1 develops the topological
dynamics. Layer 2 is structural Ramsey theory. Layer 3 proves the Kechris–Pestov–Todorčević
correspondence. Layer 4 works the applications.

## Conventions

- **Flows.** A flow of a topological group `G` is a type `X` with
  `[TopologicalSpace X] [CompactSpace X] [T2Space X] [Nonempty X] [MulAction G X]
  [ContinuousSMul G X]`. A factor map is a continuous surjective equivariant map. Minimality is
  Mathlib's `MulAction.IsMinimal`.
- **Universes.** `ExtremelyAmenable G` quantifies over flows in a universe `v` given as a
  parameter. `IsUniversalMinimalFlow G X` asks `X` to map onto every minimal flow in the universe
  of `G`, with `X` in that universe. Every construction of Layer 1 stays in that universe.
- **Automorphism groups.**
  - For an `L`-structure `M`, `autGroup L M : Subgroup (Equiv.Perm M)` is the range of
    `Language.Equiv.toEquiv` on `M ≃[L] M`.
  - Its topology is the subspace topology from Tau Ceti's `Equiv.Perm.instTopologicalSpace`,
    which is induced by the topology of `M`. The carrier always carries the discrete topology,
    `[TopologicalSpace M] [DiscreteTopology M]`. Where a type has another standard topology (as
    `ℚ` does), the roadmap works on a type synonym with the discrete topology.
  - The structures of Layers 3 and 4 are countable, ultrahomogeneous and relational:
    `[Countable M] [L.IsRelational]` and Mathlib's `L.IsUltrahomogeneous M`.
- **Relations and orders.**
  - `BinRel M := M → M → Bool` with the product topology. `Equiv.Perm M` acts by the logic
    action `(g • r) x y = r (g⁻¹ x) (g⁻¹ y)`.
  - `linearOrders M ⊆ BinRel M` is the set of strict linear orders. `ofLT M` is the order of a
    linearly ordered `M`.
  - For `H ≤ Equiv.Perm M`, `orbitClosure H r` is the closure of the `H`-orbit of `r`, as an
    `H`-invariant subset. The expansion order of an ordered structure `M` gives
    `X* := orbitClosure (autGroup L M) (ofLT M)`.
- **Order expansions.** An ordered structure is an `L.sum Language.order`-structure whose order
  symbol is interpreted by a `LinearOrder` (Mathlib's `Language.order.OrderedStructure`).
  The expansion is ultrahomogeneous as an `L.sum Language.order`-structure.
- **Ramsey properties.** A class is a `K : Set (CategoryTheory.Bundled L.Structure)`. The embedding
  Ramsey property colours embeddings `A ↪[L] C` with `Fin k` colours and asks for `f : B ↪[L] C`
  making `c (f.comp e)` constant in `e : A ↪[L] B`. The copy Ramsey property colours the images
  `Set.range e`. The embedding form is primary.
- **Ordered graphs.** Finite ordered graphs are `SimpleGraph V` on a finite linearly ordered type
  `V`, and their morphisms are `OrdEmb A C`: induced embeddings `A ↪g C` that are strictly
  monotone. Arbitrary finite linear orders, not only `Fin n`, are allowed, so that lexicographic
  sums of ordered graphs need no reindexing.
- **Measures.** Measures on a flow live on its Borel σ-algebra (`borel X` with `BorelSpace X`).
  An invariant measure is a `ProbabilityMeasure X` that is `Measure.Regular` and
  `SMulInvariantMeasure G X`.
  - A flow is uniquely ergodic when it carries exactly one invariant measure.
  - A group is uniquely ergodic when every minimal flow is uniquely ergodic.
- **Amenability** is Tau Ceti's `TauCeti.Amenable`, defined through invariant means on `UCB G`.
- **The integers** are `Multiplicative ℤ` with its discrete topology.
- **Locators.** KPT is cited by the numbering of its journal version, which agrees with arXiv
  `math/0305241`. Nguyen Van Thé, Bodirsky and Angel–Kechris–Lyons are cited by theorem number.

## Layer 0: automorphism groups and spaces of orders

### 0.1 Automorphism groups

Define `autGroup L M` and prove that it is a subgroup.

Prove, for a relational language and a discrete carrier:

- `autGroup L M` is closed in `Equiv.Perm M`, hence Polish when `M` is countable;
- the pointwise stabilizers of finite sets, intersected with `autGroup L M`, form a basis of
  neighbourhoods of `1` consisting of open subgroups;
- a permutation lies in `autGroup L M` iff it preserves every relation in both directions.

*Needs:* Mathlib `FirstOrder.Language.Equiv`; Tau Ceti `Equiv.Perm.instTopologicalSpace`,
`Equiv.Perm.instPolishSpace`, `Equiv.Perm.hasBasis_nhds_one_fixingSubgroup`,
`Equiv.Perm.isOpen_fixingSubgroup`.

**Checks.**

- For the empty language, `autGroup L M` is all of `Equiv.Perm M`.
- For `ℚ` with its order and the discrete topology, the stabilizer of `{0}` is open and
  isomorphic to `Aut(ℚ_{<0}) × Aut(ℚ_{>0})`.

### 0.2 Cosets and embeddings

For ultrahomogeneous `M` and finite `A ⊆ M` with induced substructure `𝐀`, prove that
`g G_(A) ↦ g|_A` is a `G`-equivariant bijection from the left cosets of the pointwise stabilizer
`G_(A)` onto the embeddings `𝐀 ↪[L] M`. In particular `G` acts transitively on these embeddings.
For relational `L`, finite subsets are exactly the finitely generated substructures.

*Needs:* §0.1; Mathlib `FirstOrder.Language.IsUltrahomogeneous`,
`FirstOrder.Language.Substructure.closure`.

**Checks.**

- Without ultrahomogeneity the map is injective but need not be onto: in the disjoint union of
  a triangle and an isolated vertex, no automorphism moves the isolated vertex into the triangle.

### 0.3 Relations, linear orders and orbit closures

Define `BinRel`, the logic action, `linearOrders` and `orbitClosure`.

Prove:

- each permutation acts continuously on `BinRel M`, and the action of `Equiv.Perm M` is jointly
  continuous;
- `linearOrders M` is closed and invariant, so it is a flow of every subgroup of `Equiv.Perm M`;
- `orbitClosure H r` is a closed `H`-invariant subset;
- a linear order lies in `X*` iff every restriction to a finite set `B` is the restriction of a
  translate `g • (<)` to `B` (KPT Proposition 7.1, read inside `M`).

*Needs:* §0.1; Mathlib `continuous_pi`, `map_mem_closure`.

**Checks.**

- For the empty language on `ℕ`, `X* = linearOrders ℕ`.
- A transposition moves every linear order of `ℕ`, so `linearOrders ℕ` has no fixed point under
  `S∞`.

### 0.4 Order expansions

Define, for a class `K`, the class `K ∗ LO` of its members with all linear orders, and reasonable
expansion classes (KPT Definition 5.1).

Prove:

- KPT Proposition 5.2: for a Fraïssé order class `K*`, the reduct of its Fraïssé limit to `L` is
  the Fraïssé limit of the reducts iff `K*` is reasonable;
- KPT Proposition 5.3: `K ∗ LO` has amalgamation iff `K` has strong amalgamation;
- finite graphs and finite `K_n`-free graphs (`n ≥ 3`) have free, hence strong, amalgamation;
- so the ordered random graph and the ordered Henson graphs exist as Fraïssé limits, and their
  reducts are the Rado graph and the Henson graphs.

*Needs:* Mathlib `IsFraisse`, `IsFraisseLimit`, `IsFraisseLimit.nonempty_equiv`,
`FirstOrder.Language.sum`; RandomGraphs §2.2 `exists_isFraisseLimit_of_isFraisse`.

**Checks.**

- Finite linear orders form `K ∗ LO` for the class of finite sets, and its Fraïssé limit is
  `(ℚ, <)` (Mathlib `isFraisseLimit_of_countable_nonempty_dlo`).

### Examples

- The empty language on `ℕ`: `autGroup` is `S∞`, and `X*` is `linearOrders ℕ`.
- `(ℚ, <)` on a discrete copy of `ℚ`.

### Dependencies

Mathlib model theory and topology; Tau Ceti's topology on `Equiv.Perm`; RandomGraphs §2.2 for
Fraïssé existence.

## Layer 1: topological dynamics of topological groups

### 1.1 Flows and minimal subflows

Define flows and factor maps as in the conventions. Prove:

- every flow contains a minimal subflow (Zorn's lemma on nonempty closed invariant sets);
- a closed invariant subset of a flow, and a product of flows, are flows;
- the image of a minimal flow under a factor map is minimal.

*Needs:* Mathlib `MulAction.IsMinimal`, `isMinimal_iff_isClosed_smul_invariant`, `zorn_superset`.

**Checks.**

- `linearOrders ℕ` is a minimal `S∞`-flow.
- The circle with the rotation by an irrational angle is a minimal `ℤ`-flow.

### 1.2 Extreme amenability

Define `ExtremelyAmenable G`. Prove:

- *approximate fixed points* (KPT Lemma 4.1): a flow has a fixed point iff for every finite
  `S ⊆ G`, continuous `φ : X → ℝ^n` and `ε > 0` there is `x` with `‖φ (g • x) − φ x‖ ≤ ε` for
  `g ∈ S`;
- *the colouring criterion* (KPT Proposition 4.2): a closed subgroup `G` of `S∞` is extremely
  amenable iff for every open subgroup `V`, every finite colouring of `G/V` and every finite
  `A ⊆ G/V`, some translate `gA` is monochromatic.

For the reverse direction of the criterion, choose `V` so that `‖φ (v • y) − φ y‖ ≤ ε/3` for all
`v ∈ V` and `y`. Cover `φ(X)` by finitely many pieces of diameter at most `ε/3`, fix `x₀`, and
colour a *right* coset `Vh` by a piece containing `φ (h' • x₀)` for a chosen `h' ∈ Vh`. Transfer
to *left* cosets by `c (gV) := d (Vg⁻¹)`, which is well defined. Apply the criterion to
`{s⁻¹V : s ∈ S ∪ {1}}`. A monochromatic translate by `g` makes `d (V s g⁻¹)` constant, and
`x = g⁻¹ • x₀` satisfies `‖φ (s • x) − φ x‖ ≤ ε` for `s ∈ S`.

*Needs:* §1.1; §0.1 for the basis of open subgroups.

**Checks.**

- A nontrivial finite group with the discrete topology is not extremely amenable: it acts on
  itself without fixed points.
- The trivial group is extremely amenable.

### 1.3 Inverse limits and the uniqueness of universal minimal flows

Define `IsUniversalMinimalFlow G X`.

Inverse limits. For an inverse system of flows over a directed preorder `ι` in the universe of
`G`, with continuous surjective equivariant bonding maps, the threads form a flow in the same
universe. Prove:

- the projections are surjective, by compactness and the finite intersection property;
- the inverse limit is minimal when every stage is: a basic neighbourhood constrains finitely
  many coordinates, all determined by one stage above them.

Uniqueness (Gutman–Li, Theorem 1). Prove that a universal minimal flow is *coalescent*: every
self-factor map `ϕ : M → M` is injective. Then any two universal minimal flows are isomorphic, by
an equivariant homeomorphism.

- Suppose `ϕ` is not injective. Fix a well-ordered type `T` in the universe of `G`, without a top
  element and of cardinality above `#(M × M)`.
- Build a tower of minimal flows indexed by `T`, all in that universe. Successor stages are
  copies of `M`, mapped onto the previous stage by `f ∘ ϕ` with `f` from universality; limit
  stages are inverse limits.
  - Realize every stage as a closed invariant subset of the single space `T → M`. Coordinate `s`
    records the stage-`s` point when `s` is the bottom or a successor. Every other coordinate (a
    limit below the stage, or any coordinate beyond it) copies the bottom coordinate. This
    condition is closed and invariant under the coordinatewise action, and the restriction to
    `r` resets the coordinates above `r` to the bottom coordinate.
  - A fixed filler point would not do: the subset it defines is not invariant unless the filler is
    fixed by `G`, and a nontrivial minimal flow has no fixed point.
  - The successor maps then form one family `T → M → (T → M)`, defined by well-founded recursion
    with a guarded choice of the factor map given by universality. No recursion on types is
    needed.
- Splitting `ϕ` at each successor gives pairs of points of the full thread space that agree up
  to `r` and differ at `r + 1`. The full thread space is a factor of `M`, so `#T ≤ #(M × M)`.
  This is a contradiction.

*Needs:* §1.1; Mathlib `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed`,
`nhds_pi`, `Filter.mem_pi'`, `Cardinal.mk_le_of_injective`, `Cardinal.mk_le_of_surjective`,
`Cardinal.ord`, `WellFounded.fix`, `Continuous.homeoOfEquivCompactToT2`.

**Checks.**

- The `2`-adic odometer is the inverse limit of the minimal `ℤ`-flows `ZMod (2^n)` under
  translation, along the reduction maps, and is minimal.
- For a compact group `G`, `G` itself with left translation is the universal minimal flow, and
  every self-factor map is a right translation, hence injective.

### 1.4 Existence and extreme amenability

Prove:

- the *greatest ambit*: the character space `S(G)` of Tau Ceti's `UCB G`, with the point
  evaluation at `1`, is a flow, and every flow `X` with a point `x₀` receives a factor map from
  `S(G)` sending the base point to `x₀`. The input is that orbit functions `g ↦ f (g • x₀)`
  lie in `UCB G` for `f ∈ C(X)`, the same lemma as in AmenableGroups §9.4;
- every topological group has a universal minimal flow: any minimal subflow of `S(G)`
  (KPT Theorems 1.1–1.3);
- `G` is extremely amenable iff its universal minimal flow is a point.

*Needs:* §§1.1, 1.3; Mathlib `WeakDual.CharacterSpace`, `WeakDual.CharacterSpace.homeoEval`;
Tau Ceti `TauCeti.UCB`; AmenableGroups §9.4 (orbit functions).

**Checks.**

- For a compact group, `S(G) = G`.
- For a discrete group, `S(G)` is the Stone–Čech compactification of `G`.

### 1.5 Amenability and unique ergodicity

Define `IsUniquelyErgodic G X` for flows and `UniquelyErgodic G` for groups. Prove, for a
universal minimal flow `M` (Angel–Kechris–Lyons, Proposition 8.1):

- `G` is amenable iff `M` carries an invariant measure;
- `G` is uniquely ergodic iff `M` is uniquely ergodic;
- extremely amenable groups are uniquely ergodic, and uniquely ergodic groups are amenable.

For the first item, the forward direction is AmenableGroups §9.6. For the reverse, an invariant
measure on `M` and the factor map from `M` onto the means space of AmenableGroups §9.4 give an
invariant mean by integration. For the second, invariant measures lift along factor maps by Day's
theorem (AmenableGroups §9.4) applied to the compact convex set of lifts.

*Needs:* §§1.1, 1.4; Mathlib `ProbabilityMeasure`, `MeasureTheory.Measure.Regular`,
`SMulInvariantMeasure`, `MeasureTheory.Measure.map`; AmenableGroups §§9.4, 9.6.

**Checks.**

- A finite discrete group is amenable. It is uniquely ergodic: its minimal flows are its coset
  spaces, each with the uniform measure as its only invariant measure.

### 1.6 Natural extensions

For a continuous surjection `T : X → X` of a compact Hausdorff space, define the natural extension
`NatExt T := {x : ℕ → X | ∀ n, T (x (n + 1)) = x n}`. The shift
`(x₀, x₁, …) ↦ (T x₀, x₀, x₁, …)` is a permutation with inverse `(x₀, x₁, …) ↦ (x₁, x₂, …)`, and
`ℤ` acts by its powers. Prove:

- `NatExt T` is a `ℤ`-flow: closed in `X^ℕ`, nonempty because `T` is onto, with both shifts
  continuous;
- if every forward orbit of `T` is dense, `NatExt T` is minimal;
- every `T`-invariant regular Borel probability measure `μ` lifts to an invariant measure on
  `NatExt T` whose image at coordinate `0` is `μ`.

For minimality, the coordinate projections of a closed invariant set are closed and
`T`-invariant, hence all of `X`. For the lift, the functional `f ∘ π_n ↦ ∫ f dμ` is well defined
on the functions depending on finitely many coordinates, because `π_n = T ∘ π_{n+1}` and
`T_* μ = μ`. These functions are dense in `C(NatExt T)` by Stone–Weierstrass, and the
Riesz–Markov–Kakutani theorem gives the measure.

*Needs:* §1.1; Mathlib `zpowersHom`, `MulAction.compHom`, `continuous_prod_of_discrete_left`,
`ContinuousMap.subalgebra_topologicalClosure_eq_top_of_separatesPoints`,
`RealRMK.rieszMeasure`.

**Checks.**

- For a homeomorphism `T`, `NatExt T` is isomorphic to `X` with the `ℤ`-action generated by `T`.
- For the one-sided shift on `{0,1}^ℕ`, `NatExt T` is the two-sided shift on `{0,1}^ℤ`.

### Examples

- `linearOrders ℕ` as an `S∞`-flow.
- The greatest ambit of a discrete group.

### Dependencies

Layer 0; AmenableGroups §§9.4 and 9.6; Tau Ceti `UCB`; Mathlib character spaces, the
Riesz–Markov–Kakutani theorem and Stone–Weierstrass.

## Layer 2: structural Ramsey theory

### 2.1 Ramsey properties

Define `EmbeddingRamsey K` and `CopyRamsey K`. Prove:

- `EmbeddingRamsey K ↔ CopyRamsey K ∧ ∀ A ∈ K, Subsingleton (A ≃[L] A)` for an arbitrary class;
- *compactness* (Nguyen Van Thé, Proposition 3): for the age of a countable structure `F`, the
  finite form is equivalent to the infinite form, in which every colouring of `A ↪ F` has a
  monochromatic copy of every `B`;
- the Ramsey property and joint embedding give amalgamation, for a class of rigid structures
  (Bodirsky, Theorem 2.13).

Rigidity is derived with three colours and needs no finiteness of `Aut(A)`. If `α ≠ id` is an
automorphism of `A`, join each embedding `f : A ↪ C` to `f ∘ α`. There are no loops and every
vertex has degree at most two, so the graph has a proper `3`-colouring. A monochromatic copy of
`B = A` would give `c f = c (f ∘ α)` across an edge.

*Needs:* Mathlib `FirstOrder.Language.Embedding`, `FirstOrder.Language.Equiv`,
`FirstOrder.Language.age`.

**Checks.**

- The class of finite sets satisfies `CopyRamsey` (the finite Ramsey theorem) but not
  `EmbeddingRamsey`: a two-element set has a nontrivial automorphism.
- A class consisting of one rigid structure `A` satisfies both, with `C = A`.

### 2.2 Finite linear orders

Prove that the finite linear orders, the age of `(ℚ, <)`, have the embedding Ramsey property. The
embeddings of finite linear orders are the increasing maps, determined by their images, so this
is the finite Ramsey theorem for `|A|`-subsets.

*Needs:* §2.1; Tau Ceti `TauCeti.exists_hypergraphRamseyProp`; Mathlib
`isFraisse_finite_linear_order`.

**Checks.**

- For `|A| = 1` this is the pigeonhole principle.

### 2.3 The partite lemma

For a transversal ordered graph `A` (one vertex in each of `a` levels), a `p`-partite ordered
graph `B` and `r` colours, construct a `p`-partite `C` such that every `r`-colouring of the
transversal copies of `A` in `C` has a monochromatic copy of `B`, through the Nešetřil–Rödl power
(Bodirsky, Lemma 4.3 and Definition 4.6).

*Needs:* Mathlib `Combinatorics.Line.exists_mono_in_high_dimension`.

**Checks.**

- For `A` a single vertex the lemma is the pigeonhole principle on copies of `B`.

### 2.4 The Nešetřil–Rödl theorem

Prove that, for every `n ≥ 3`, the finite ordered `K_n`-free graphs form a Ramsey class, and that
so do all finite ordered graphs.

The proof is the partite construction (Bodirsky, Theorem 4.1), with templates for the forbidden
clique (Definition 4.8, Lemma 4.9, Theorem 4.7). Two points need explicit statements:

- *The template invariant.* Every stage of the construction keeps a homomorphism onto the
  template, because Lemma 4.9 at the next stage needs it. Free amalgamation preserves it, since
  the amalgamated copies agree with their projections on the shared part.
- *From the partite quasi-order to a linear order.* Partite graphs are quasi-ordered by level.
  Only copies of `A` transversal to the levels are coloured, and their order is the level order,
  which every linear refinement preserves. Every copy of `A` inside the final transversal copy of
  `B` is transversal.

Partite objects are graphs with a level function: the Nešetřil–Rödl power, free amalgamation and
linear refinement all preserve symmetric irreflexive relations. A free amalgam of `K_n`-free
graphs is `K_n`-free, because a clique lies in one factor.

*Needs:* §§2.2–2.3; Mathlib `SimpleGraph.CliqueFree`, `SimpleGraph.Embedding`.

**Checks.**

- For `A` an edge and `B` a triangle-free graph, the theorem gives a triangle-free `C` whose
  edges, coloured in two colours, contain a monochromatic induced ordered copy of `B`.

### 2.5 The ordering property

Prove: for every finite `K_n`-free graph `A` (`n ≥ 3`) with a linear order of its vertices, there
is a finite `K_n`-free graph `B` such that, for every linear order of the vertices of `B`, some
induced embedding of `A` into `B` is increasing. The same holds for all finite graphs.

Proof, by a comparison colouring (KPT §8; Nešetřil 1995). Let `C` be the ordered disjoint union of
`A`, of `A` with the reversed order, and of the ordered path `x < y < z` with `x ~ y`, `y ~ z`,
`x ≁ z`. Apply §2.4 to edges and then to non-edges. Colour an increasing pair by whether the given
order agrees with the order of `B` on it. In a monochromatic copy of `C`, all edges compare alike
and all non-edges compare alike. The path excludes both mixed cases. So the given order agrees
with the order of the copy, or reverses it, and `A` embeds increasingly through the first or the
reversed block.

*Needs:* §2.4; Mathlib `SimpleGraph.sum`, `Lex`, `OrderDual`.

**Checks.**

- For pure sets, `B = A` works: any two linear orders of a finite set are isomorphic.
- The path is needed: if edges are reversed and non-edges kept, the path gives `z < y < x` and
  `x < z`.

### Examples

- Finite linear orders (§2.2).
- Ordered triangle-free graphs (§2.4 with `n = 3`).

### Dependencies

Tau Ceti's finite hypergraph Ramsey theorem; Mathlib's Hales–Jewett theorem and simple graphs.

## Layer 3: the Kechris–Pestov–Todorčević correspondence

### 3.1 Extreme amenability and the Ramsey property

Prove: for a countable ultrahomogeneous relational structure `M`,
`ExtremelyAmenable (autGroup L M) ↔ EmbeddingRamsey (L.age M)` (KPT Theorems 4.5, 4.7, 4.8;
Nguyen Van Thé, Theorem 1). By §2.1, the right side says that the age is Ramsey and rigid.

- (⇐) Use §1.2 with `V = G_(A)` and §0.2. A colouring of `G/G_(A)` is a colouring of
  `A ↪ M`. Embed the structure given by `EmbeddingRamsey` into `M`, find a monochromatic copy of
  the finite structure spanned by the given embeddings, and extend it to an automorphism.
- (⇒) If some `A, B` admit no `C`, compactness (§2.1) gives a bad colouring of `A ↪ M`. Its
  orbit closure in `Fin k^(A ↪ M)` contains a fixed point, which is constant by transitivity
  (§0.2). Matching it on the finitely many embeddings through one copy of `B` contradicts
  badness.

*Needs:* §§0.2, 1.2, 2.1.

**Checks.**

- For the pure set `ℕ`, the age is not rigid and `S∞` is not extremely amenable (§4.2).

### 3.2 Minimality and the ordering property

Prove: for an ordered expansion of `M`, ultrahomogeneous in both languages, `X*` is a minimal
flow iff the ordering property holds (KPT Theorem 7.4; Nguyen Van Thé, Theorem 4). The ordering
property is read inside `M`: every finite `A ⊆ M` has a finite `B ⊆ M` such that `A` under any
admissible order embeds, by an automorphism, into `B` under any admissible order. The admissible
orders on a finite set are the restrictions of the translates `g • (<)` (§0.3).

*Needs:* §§0.3, 1.1.

**Checks.**

- For `(ℚ, <)` as an expansion of the pure set, the ordering property holds with `B = A`.

### 3.3 The universal minimal flow

Prove: if the ordered age has the embedding Ramsey property and the ordering property holds,
then `X*` is the universal minimal flow of `autGroup L M` (KPT Theorem 7.5). The automorphism
group of the expansion is extremely amenable (§3.1). Given a minimal flow `Y`, take a point `y₀`
fixed by that group; the closure of `{(g • <, g • y₀)}` is the graph of a factor map
`X* → Y`.

*Needs:* §§1.3, 3.1, 3.2.

**Checks.**

- For `(ℚ, <)` as an expansion of itself (`L = Language.order`), `X*` is the single point `<`,
  matching §§1.4 and 4.1.

### Examples

- `(ℚ, <)` as a structure (§3.1) and as an expansion of the pure set (§§3.2–3.3).

### Dependencies

Layers 0–2.

## Layer 4: applications

### 4.1 Pestov's theorem

Prove that `Aut(ℚ, <)` is extremely amenable, on a type synonym of `ℚ` with the discrete topology
(KPT Theorem 6.5). It follows from §§2.2 and 3.1, with ultrahomogeneity and the age from Mathlib's
`isFraisseLimit_of_countable_nonempty_dlo`.

*Needs:* §§2.2, 3.1.

**Checks.**

- With the order topology on the carrier, the stabilizer of `0` in `Aut(ℚ, <)` is not open:
  every neighbourhood of the identity contains automorphisms moving `0` by a small amount. So
  the theorem is stated for the discrete carrier.

### 4.2 The infinite symmetric group

Prove:

- the universal minimal flow of `S∞ = Equiv.Perm ℕ` is `linearOrders ℕ` (Glasner–Weiss; KPT
  Theorem 8.1(iii)), from §§2.2, 3.3 and the trivial ordering property;
- `S∞` is not extremely amenable;
- the *uniform measure* on `linearOrders ℕ`, the image of the product of uniform measures under
  `u ↦ (i ≺ j ↔ u_i < u_j)`, gives each order of `n` points mass `1/n!` and is invariant under
  every subgroup of `S∞` (Angel–Kechris–Lyons, Proposition 9.3);
- `linearOrders ℕ` is uniquely ergodic for `S∞` (Angel–Kechris–Lyons, §10). The cylinders of
  complete orders of initial segments `{0, …, n − 1}`, together with `∅`, form a π-system
  generating the Borel σ-algebra, and `Sym({0, …, n − 1})` acts transitively on the orders of the
  segment;
- `S∞` is amenable and uniquely ergodic (§1.5).

*Needs:* §§0.3, 1.5, 2.2, 3.3; Mathlib `MeasureTheory.Measure.infinitePi`,
`MeasureTheory.Measure.infinitePi_map_piCongrLeft`, `MeasureTheory.ext_of_generate_finite`.

**Checks.**

- Cylinders on arbitrary finite sets are not a π-system: the conditions `0 < 1` and `0 < 2`
  together leave two orders of `{0, 1, 2}`.

### 4.3 The Rado graph

Let `R` be Tau Ceti's `radoGraph`. Prove:

- the universal minimal flow of `Aut(R)` is `linearOrders ℕ` (KPT Theorem 8.1(i)), from §§2.4,
  2.5 and 3.3 with the ordered random graph of §0.4 transported to `ℕ`;
- `Aut(R)` is amenable (§§1.5, 4.2) and not extremely amenable.

*Needs:* §§0.4, 2.4, 2.5, 3.3, 4.2; Tau Ceti `TauCeti.radoGraph`,
`TauCeti.hasExtensionProperty_radoGraph`; RandomGraphs Layer 4 for the identification of the Rado
graph as a Fraïssé limit.

**Checks.**

- `Aut(R)` is a proper closed subgroup of `S∞` with the same universal minimal flow.

### 4.4 The Henson graphs

For `n ≥ 3`, the Henson graph `H_n` is the Fraïssé limit of the finite `K_n`-free graphs,
characterized on `ℕ` by being `K_n`-free with the extension property for `K_{n−1}`-free finite
sets. Prove:

- finite `K_n`-free graphs form a Fraïssé class, and `H_n` exists and is unique;
- the universal minimal flow of `Aut(H_n)` is `linearOrders ℕ` (KPT Theorem 8.1(ii));
- `Aut(H_n)` is amenable and not extremely amenable.

*Needs:* §§0.4, 2.4, 2.5, 3.3, 4.2; RandomGraphs §2.2 `exists_isFraisseLimit_of_isFraisse`.

**Checks.**

- `H_3` is triangle-free and every finite triangle-free graph embeds in it as an induced
  subgraph.

### 4.5 Separating the notions

Prove that the discrete group `ℤ` is amenable but not uniquely ergodic.

- *Oxtoby's subshift*, in the account of Deka, Jackson, Kwietniak and Mance (§9, Theorem 35 and
  Fact 36), which credits Oxtoby (§10) and Downarowicz (Example 10.3). Fix integers `s_j ≥ 2` with
  `∑ 1/s_j < 1`. Build words over `{0, 1, x}` by `W₀ = x` and, at stage `n`, one filled copy of
  `W_{n−1}` (holes filled with `0` at odd `n`, with `1` at even `n`) followed by `s_n − 1` copies
  of `W_{n−1}`. The limit of the alternately filled words is a Toeplitz sequence in `{0,1}^ℕ`.
  The closure of its orbit under the one-sided shift `T` is minimal, and `T` is onto it.
- The densities of `1` in the `0`-filled and `1`-filled words converge to `a < b`, since their
  difference is `∏ (1 − 1/s_j) > 0`. Minimizing and maximizing ergodic averages of the cylinder
  `{x₀ = 1}` gives `T`-invariant measures of masses `a` and `b` on it.
- The natural extension (§1.6) is a minimal `ℤ`-flow, and the two measures lift to distinct
  invariant measures.

With the other applications this separates the notions:

| Group | Extremely amenable | Uniquely ergodic | Amenable |
| --- | --- | --- | --- |
| `Aut(ℚ, <)` | yes (§4.1) | yes | yes |
| `S∞`, `Aut(R)` | no | yes (§§4.2, 4.6) | yes |
| `ℤ` | no | no | yes (Tau Ceti) |
| `F₂` | no | no | no (AmenableGroups §3.5) |

*Needs:* §§1.5, 1.6; Tau Ceti `TauCeti.Amenable.multiplicative_int`; AmenableGroups §3.5.

**Checks.**

- The rotation of the circle by an irrational angle is minimal and uniquely ergodic, so the
  failure of unique ergodicity for `ℤ` needs a non-equicontinuous flow such as Oxtoby's.

### 4.6 Unique ergodicity of the Rado graph's automorphism group

Prove that `linearOrders ℕ` is uniquely ergodic for `Aut(R)`, hence that `Aut(R)` is uniquely
ergodic (Angel–Kechris–Lyons, Theorem 1.1 for graphs).

- *Counting* (AKL Theorem 2.2 with `r = 2`). For a finite graph `H` on `k` vertices and `ε > 0`,
  there is a finite graph `G` with an induced embedding of `H` such that for all linear orders
  `σ` of `G` and `τ` of `H`, the proportion of induced embeddings carrying `τ` into `σ` is within
  `ε` of `1/k!`.
  - For `k ≤ 1` take `G = H`.
  - For `k ≥ 2` take `G = G(n, 1/2)` and `I = (n)_k 2^{−C(k,2)}`. The expected number of
    induced embeddings is `I`, and for fixed `σ, τ` the expected number of increasing ones is
    `I/k!`.
  - Both counts have bounded differences `O(n^{k−2})` in the edge indicators. McDiarmid's
    inequality and a union bound over the `n! k!` pairs of orders give, with positive
    probability, `|N_ind − I| ≤ δ I` and `|N_ord − I/k!| ≤ δ I` for all `σ, τ`, with
    `δ = O(sqrt(log n / n))`.
  - Then `N_ind > 0` and `|N_ord / N_ind − 1/k!| ≤ δ (1 + 1/k!) / (1 − δ)`.
- *Averaging* (AKL Lemma 2.1). An invariant measure on `linearOrders ℕ` restricts to a
  consistent random ordering of the finite induced subgraphs of `R` (AKL §9). Embed `G` in `R`
  over a copy of `H`. Sampling an order and a uniform induced embedding of `H` into `G` shows
  that the law of the order on `H` is within `ε` of uniform.
- So the measure is the uniform measure of §4.2, by its π-system.

*Needs:* §§1.5, 4.2, 4.3; Tau Ceti
`ProbabilityTheory.iIndepFun.measureReal_abs_sub_integral_ge_le_of_bounded_differences`;
Mathlib `Measure.infinitePi` for `G(n, 1/2)`.

**Checks.**

- For `H` an edge, each edge of `G` contributes exactly one increasing embedding out of two, so
  the proportion is exactly `1/2!` for every `G` with an edge. The first nontrivial case is
  `k = 3`.

### Examples

- `Aut(ℚ, <)`, `S∞`, `Aut(R)`, `Aut(H_3)`, `ℤ`, `F₂`.

### Dependencies

Layers 0–3; RandomGraphs; AmenableGroups; Tau Ceti `radoGraph`, `Amenable.multiplicative_int` and
McDiarmid's inequality.

## Scope and ownership

This roadmap owns:

- automorphism groups of countable structures as closed subgroups of `Equiv.Perm`, the logic
  action on binary relations, spaces of linear orders and orbit closures;
- order expansions and reasonable classes;
- flows, extreme amenability, universal minimal flows, their existence and uniqueness, and
  inverse limits of flows;
- the greatest ambit, and unique ergodicity of flows and of groups;
- natural extensions of surjective self-maps;
- embedding and copy Ramsey properties, the partite lemma, the Nešetřil–Rödl theorem for graphs
  and the ordering property;
- the Kechris–Pestov–Todorčević correspondence for order expansions;
- the applications of Layer 4.

Other roadmaps and libraries own:

- general Fraïssé existence and the identification of the Rado graph (RandomGraphs);
- amenability of topological groups, Day's theorem, invariant measures on compact spaces and the
  non-amenability of `F₂` (AmenableGroups);
- the logic action on spaces of countable structures (CountableStructureSpaces §1.2), with which
  §0.3 agrees for binary relations;
- Ramsey numbers and Hales–Jewett numbers (RamseyNumbers, ArithmeticRamseyTheory).

The following are outside this roadmap:

- the converse of §3.3 and Ramsey degrees (KPT Theorems 10.7–10.8), and big Ramsey degrees;
- precompact relational expansions (Nguyen Van Thé);
- the Nešetřil–Rödl theorem for general relational signatures with forbidden irreducible
  structures;
- dual Ramsey theorems and the groups they govern: Graham–Rothschild, finite vector spaces and
  the atomless Boolean algebra;
- the Urysohn space and unitary groups of Hilbert space (Pestov; Gromov–Milman);
- metrizability of universal minimal flows and the comeager-orbit characterization (Zucker;
  Ben Yaacov–Melleray–Tsankov);
- unique ergodicity of the automorphism groups of the Henson graphs and of the other classes of
  Angel–Kechris–Lyons §§4–7;
- the random poset and other non-amenable automorphism groups (Kechris–Sokić).

## Exact supplier contracts

### From Mathlib

- `FirstOrder.Language.IsFraisse`, `IsUltrahomogeneous`, `IsFraisseLimit`,
  `IsFraisseLimit.nonempty_equiv`, `age`, `Language.sum`, `Language.order`,
  `Language.orderStructure`, `Language.order.OrderedStructure`,
  `isFraisseLimit_of_countable_nonempty_dlo`, `isFraisse_finite_linear_order`, for §§0.4, 2.2,
  4.1.
- `MulAction.IsMinimal`, `isMinimal_iff_isClosed_smul_invariant`, for §§1.1, 1.3.
- `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed`, `nhds_pi`,
  `Filter.mem_pi'`, `Continuous.homeoOfEquivCompactToT2`, `Cardinal.mk_le_of_injective`,
  `Cardinal.mk_le_of_surjective`, for §1.3.
- `WeakDual.CharacterSpace`, `WeakDual.CharacterSpace.homeoEval`, for §1.4.
- `ProbabilityMeasure`, `MeasureTheory.Measure.Regular`, `SMulInvariantMeasure`,
  `RealRMK.rieszMeasure`, `ContinuousMap.subalgebra_topologicalClosure_eq_top_of_separatesPoints`,
  for §§1.5–1.6.
- `zpowersHom`, `MulAction.compHom`, `continuous_prod_of_discrete_left`, for §1.6.
- `Combinatorics.Line.exists_mono_in_high_dimension`, for §2.3.
- `SimpleGraph.CliqueFree`, `SimpleGraph.Embedding`, `SimpleGraph.sum`, for §§2.4–2.5.
- `MeasureTheory.Measure.infinitePi`, `MeasureTheory.Measure.infinitePi_map_piCongrLeft`, for
  §§4.2, 4.6.

### From Tau Ceti

- `Equiv.Perm.instTopologicalSpace`, `Equiv.Perm.instIsTopologicalGroup`,
  `Equiv.Perm.instPolishSpace`, `Equiv.Perm.hasBasis_nhds_one_fixingSubgroup`,
  `Equiv.Perm.isOpen_fixingSubgroup` (`Topology/Algebra/Group/Perm.lean`).
- `TauCeti.HypergraphRamseyProp`, `TauCeti.exists_hypergraphRamseyProp`
  (`Combinatorics/Ramsey/Hypergraph.lean`).
- `SimpleGraph.HasExtensionProperty`, `TauCeti.radoGraph`, `TauCeti.hasExtensionProperty_radoGraph`
  (`Combinatorics/SimpleGraph/ExtensionProperty.lean`).
- `TauCeti.Amenable` (`GroupTheory/Amenable/Basic.lean`), `TauCeti.Amenable.multiplicative_int`
  (`GroupTheory/Amenable/Int.lean`), `TauCeti.UCB` (`Topology/Algebra/Group/UCB/Basic.lean`).
- `ProbabilityTheory.iIndepFun.measureReal_abs_sub_integral_ge_le_of_bounded_differences`
  (`Probability/McDiarmid/Independent.lean`).

## References

| Targets | Source and locator |
| --- | --- |
| §0.3 orbit closures | KPT, Proposition 7.1 |
| §0.4 order expansions | KPT, Definition 5.1, Propositions 5.2–5.3 |
| §1.2 fixed points | KPT, Lemma 4.1, Proposition 4.2 |
| §1.3 uniqueness | Gutman–Li, Theorem 1 |
| §1.4 existence | KPT, Theorems 1.1–1.3 |
| §1.5 measures on `M(G)` | Angel–Kechris–Lyons (AKL), Proposition 8.1 |
| §2.1 rigid form, compactness | Nguyen Van Thé, Theorem 1, Proposition 3; Bodirsky, Theorem 2.13 |
| §2.3 partite lemma | Bodirsky, Lemma 4.3, Definition 4.6 |
| §2.4 partite construction | Bodirsky, Theorems 4.1, 4.7, Definition 4.8, Lemma 4.9 |
| §2.5 ordering property | KPT, §8; Nešetřil 1995 |
| §3.1 extreme amenability | KPT, Theorems 4.5, 4.7, 4.8; Nguyen Van Thé, Theorem 1 |
| §§3.2–3.3 minimal flows | KPT, Theorems 7.4–7.5; Nguyen Van Thé, Theorem 4 |
| §4.1 Pestov | KPT, Theorem 6.5; Pestov 1998 |
| §§4.2–4.4 applications | KPT, Theorem 8.1; Glasner–Weiss 2002; AKL, Proposition 9.3, §10 |
| §4.5 Oxtoby's subshift | Deka–Jackson–Kwietniak–Mance 2022, §9, Theorem 35, Fact 36 |
| §4.5, original sources | Oxtoby 1952, §10; Downarowicz 2005, Example 10.3 (through DJKM) |
| §4.6 Rado graph | Angel–Kechris–Lyons, Theorem 1.1, Lemma 2.1, Theorem 2.2, §9 |

- A. S. Kechris, V. G. Pestov and S. Todorčević, "Fraïssé limits, Ramsey theory, and topological
  dynamics of automorphism groups", *Geometric and Functional Analysis* 15 (2005), 106–189;
  arXiv `math/0305241`. Cited as KPT.
- L. Nguyen Van Thé, "More on the Kechris–Pestov–Todorčević correspondence: precompact
  expansions", *Fundamenta Mathematicae* 222 (2013), 19–47, <https://doi.org/10.4064/fm222-1-2>.
- M. Bodirsky, "Ramsey classes: examples and constructions", *Surveys in Combinatorics 2015*,
  LMS Lecture Note Series 424, Cambridge University Press, 2015; arXiv 1502.05146.
- Y. Gutman and H. Li, "A new short proof for the uniqueness of the universal minimal space",
  *Proceedings of the AMS* 141 (2013), 265–267; arXiv 1103.2647.
- O. Angel, A. S. Kechris and R. Lyons, "Random orderings and unique ergodicity of automorphism
  groups", *Journal of the EMS* 16 (2014), 2059–2095; arXiv 1208.2389.
- K. Deka, S. Jackson, D. Kwietniak and B. Mance, "Borel complexity of sets of points with
  prescribed Birkhoff averages in Polish dynamical systems with a specification property", arXiv
  2210.08937 (2022), §9. The account of Oxtoby's subshift followed in §4.5.
- J. C. Oxtoby, "Ergodic sets", *Bulletin of the AMS* 58 (1952), 116–136.
- T. Downarowicz, "Survey of odometers and Toeplitz flows", in *Algebraic and Topological
  Dynamics*, Contemporary Mathematics 385, AMS, 2005, 7–37.
- V. G. Pestov, "On free actions, minimal flows, and a problem by Ellis", *Transactions of the
  AMS* 350 (1998), 4149–4165.
- E. Glasner and B. Weiss, "Minimal actions of the group `S(ℤ)` of permutations of the integers",
  *Geometric and Functional Analysis* 12 (2002), 964–988.
- J. Nešetřil, "Ramsey theory", in *Handbook of Combinatorics*, Elsevier, 1995, 1331–1403.
- J. Nešetřil and V. Rödl, "Partitions of finite relational and set systems", *Journal of
  Combinatorial Theory, Series A* 22 (1977), 289–312.
