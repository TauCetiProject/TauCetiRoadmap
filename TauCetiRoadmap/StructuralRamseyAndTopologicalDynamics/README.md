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
discrete space, the logic action on relational configurations, the finite hypergraph Ramsey
theorem, the Rado graph, amenability of topological groups with `UCB`, the non-amenability of free
groups, and McDiarmid's inequality.

Four other roadmaps supply the rest:

- RandomGraphs: the Fraïssé limit of a Fraïssé class (§2.2), the transport between simple graphs
  and graph-language structures (§0.1), and the identification of Tau Ceti's Rado graph as the
  Fraïssé limit of the finite graphs (§4.2);
- AmenableGroups: Day's fixed point theorem (§9.4) and invariant measures of amenable groups on
  compact spaces (§9.6);
- CountableStructureSpaces: automorphism groups as stabilizers under the logic action, and their
  closedness (§1.2);
- ClassicalErgodicTheory: the natural extension of an endomorphism and its history law (§0.7).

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
    action `(g • r) x y = r (g⁻¹ x) (g⁻¹ y)`. It is Tau Ceti's
    `RelationalConfiguration Language.order M` (the order language has one binary symbol) under an
    equivariant homeomorphism (§0.3), through which the topological facts come from Tau Ceti.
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

- a permutation lies in `autGroup L M` iff it preserves every relation in both directions, that
  is, iff it fixes the configuration of `M` (Tau Ceti `RelationalConfiguration.ofStructure`) under
  the logic action. So `autGroup L M` is a stabilizer, closed in `Equiv.Perm M` by
  CountableStructureSpaces §1.2, and Polish when `M` is countable;
- the pointwise stabilizers of finite sets, intersected with `autGroup L M`, form a basis of
  neighbourhoods of `1` consisting of open subgroups;
- for the empty language `autGroup L M = ⊤`, identified with `Equiv.Perm M` as a topological group
  by `Subgroup.topEquiv`.

*Needs:* Mathlib `FirstOrder.Language.Equiv`, `Subgroup.topEquiv`; Tau Ceti
`Equiv.Perm.instTopologicalSpace`, `Equiv.Perm.instPolishSpace`,
`Equiv.Perm.hasBasis_nhds_one_fixingSubgroup`, `Equiv.Perm.isOpen_fixingSubgroup`,
`RelationalConfiguration.ofStructure`; CountableStructureSpaces §1.2 (stabilizers are closed).

**Checks.**

- For the empty language, `autGroup L M` is all of `Equiv.Perm M`.
- For `ℚ` with its order and the discrete topology, the stabilizer of `{0}` is open and
  isomorphic to `Aut(ℚ_{<0}) × Aut(ℚ_{>0})`.

### 0.2 Cosets and embeddings

For relational `L` (`[L.IsRelational]`), finite subsets of `M` are exactly the finitely generated
substructures. For ultrahomogeneous `M` and finite `A ⊆ M` with induced substructure `𝐀`, prove
that `g G_(A) ↦ g|_A` is a `G`-equivariant bijection from the left cosets of the pointwise
stabilizer `G_(A)` onto the embeddings `𝐀 ↪[L] M`. In particular `G` acts transitively on these
embeddings.

*Needs:* §0.1; Mathlib `FirstOrder.Language.IsUltrahomogeneous`,
`FirstOrder.Language.Substructure.closure`.

**Checks.**

- Without ultrahomogeneity the map is injective but need not be onto: in the disjoint union of
  a triangle and an isolated vertex, no automorphism moves the isolated vertex into the triangle.

### 0.3 Relations, linear orders and orbit closures

Define `BinRel`, the logic action, `linearOrders` and `orbitClosure`.

Prove:

- `BinRel M ≃ₜ RelationalConfiguration Language.order M`, equivariantly for the logic action and
  Tau Ceti's relabelling action. So the action of `Equiv.Perm M` on `BinRel M` is jointly
  continuous, by Tau Ceti's `instContinuousSMulPerm`;
- `linearOrders M` is closed and invariant, so it is a flow of every subgroup of `Equiv.Perm M`;
- `orbitClosure H r` is a closed `H`-invariant subset;
- a linear order lies in `X*` iff every restriction to a finite set `B` is the restriction of a
  translate `g • (<)` to `B` (KPT Proposition 7.1, read inside `M`). In particular, if every
  linear order of every finite set is such a restriction, `X* = linearOrders M`.

*Needs:* §0.1; Mathlib `continuous_pi`, `map_mem_closure`, `nhds_pi`, `Filter.mem_pi'`; Tau Ceti
`RelationalConfiguration`, `RelationalConfiguration.instContinuousSMulPerm`,
`RelationalConfiguration.continuous_iff`, `RelationalConfiguration.continuous_eval`,
`RelationalConfiguration.eval_perm_smul`.

**Checks.**

- For the empty language on `ℕ`, `X* = linearOrders ℕ`.
- A transposition moves every linear order of `ℕ`, so `linearOrders ℕ` has no fixed point under
  `S∞`.

### 0.4 Order expansions

Define, for a class `K`, the class `K ∗ LO` of its members with all linear orders, and reasonable
expansion classes (KPT Definition 5.1). Define, for `n ≥ 3`, the class of finite `K_n`-free
graphs, and the *Henson graph* property of a graph `G` on `ℕ`: `G` is `K_n`-free, and for every
finite `K_{n−1}`-free set `s` and every finite `t` disjoint from it some vertex outside `s ∪ t` is
adjacent to every vertex of `s` and to none of `t`.

Prove:

- KPT Proposition 5.2: for a Fraïssé order class `K*`, the reduct of its Fraïssé limit to `L` is
  the Fraïssé limit of the reducts iff `K*` is reasonable;
- if `K` has strong amalgamation (RandomGraphs Layer 1), then `K ∗ LO` has amalgamation: take a
  strong amalgam of the reducts. The orders of the two factors agree on the image of the base, and
  the two images meet only there, so their union extends to a linear order of the amalgam: among
  new points lying in the same cut of the base, put those of the first factor before those of the
  second, and put points outside both images after everything else. This is the direction the
  roadmap uses, and it holds with empty bases;
- KPT Proposition 5.3, in KPT's setting of nonempty structures: `K ∗ LO` has amalgamation over
  nonempty bases iff `K` has strong amalgamation over nonempty bases. For the forward half, order
  the new points of one factor above, and those of the other below, the image of the base; an
  amalgam of these ordered structures is then strong;
- finite `K_n`-free graphs (`n ≥ 3`) have strong amalgamation, by RandomGraphs' free amalgam (a
  clique of a free amalgam lies in one factor), and form a Fraïssé class. For finite graphs,
  strong amalgamation and the free amalgam are RandomGraphs Layer 1, and the Fraïssé class is
  RandomGraphs §4.2 (`isFraisse_finiteGraphs`);
- *the Henson characterization*: a graph on `ℕ` is a Henson graph iff it is a Fraïssé limit of
  the finite `K_n`-free graphs. So a Henson graph `H_n` exists and is unique up to isomorphism;
- so the ordered random graph and the ordered Henson graphs exist as Fraïssé limits of
  `K ∗ LO`, and their reducts are the Rado graph and the Henson graphs.

*Needs:* Mathlib `IsFraisse`, `IsFraisseLimit`, `IsFraisseLimit.nonempty_equiv`,
`FirstOrder.Language.sum`, `SimpleGraph.CliqueFree`, `Language.Theory.simpleGraph`,
`Language.simpleGraphOfStructure`; RandomGraphs Layer 1 (strong amalgamation, the free amalgam
of finite graphs), RandomGraphs §2.2 `exists_isFraisseLimit_of_isFraisse`, RandomGraphs §4.2
`isFraisse_finiteGraphs`, `isFraisseLimit_radoGraph`.

**Checks.**

- Finite linear orders form `K ∗ LO` for the class of finite sets, and its Fraïssé limit is
  `(ℚ, <)` (Mathlib `isFraisseLimit_of_countable_nonempty_dlo`).
- A Henson graph `H_3` is triangle-free, and every finite triangle-free graph embeds in it as an
  induced subgraph.
- With empty bases allowed, the equivalence of Proposition 5.3 fails. In the empty language let
  `K` be the sets with at most one element. Then `K ∗ LO` has amalgamation (two one-point
  extensions of the empty structure amalgamate in one point), but `K` has no strong amalgamation
  (RandomGraphs Layer 1, Checks on strong AP). Over nonempty bases both sides hold trivially.

### Examples

- The empty language on `ℕ`: `autGroup` is `S∞`, and `X*` is `linearOrders ℕ`.
- `(ℚ, <)` on a discrete copy of `ℚ`.

### Dependencies

Mathlib model theory and topology; Tau Ceti's topology on `Equiv.Perm` and relational
configurations; RandomGraphs Layer 1 and §§2.2 and 4.2; CountableStructureSpaces §1.2.

## Layer 1: topological dynamics of topological groups

### 1.1 Flows and minimal subflows

Define flows and factor maps as in the conventions. Prove:

- every flow contains a minimal subflow (Zorn's lemma on nonempty closed invariant sets);
- a nonempty closed invariant subset of a flow, and a product of flows, are flows;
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
- For a compact Hausdorff group `G`, `G` itself with left translation is the universal minimal
  flow, and
  every self-factor map is a right translation, hence injective.

### 1.4 Existence and extreme amenability

Prove:

- *orbit functions*: for a flow `X`, a point `x₀` and `f ∈ C(X)`, the function `g ↦ f (g • x₀)`
  lies in Tau Ceti's `UCB G`. It is bounded by compactness, and
  `sup_g |f (u g • x₀) − f (g • x₀)| ≤ sup_(y ∈ X) |f (u • y) − f y|`, which tends to `0` as
  `u → 1` by joint continuity and compactness of `X`. (AmenableGroups §9.4 proves the case of a
  continuous affine function on a compact convex set by the same estimate.)
- the *greatest ambit*: the character space `S(G)` of `UCB G`, with the point evaluation `e` at
  `1`, is a flow in which the orbit of `e` is dense. For every flow `X` and point `x₀` there is a
  continuous equivariant map `S(G) → X` sending `e` to `x₀`, built from the orbit functions. Its
  image is the orbit closure of `x₀`, so it is a factor map when the orbit of `x₀` is dense, in
  particular when `X` is minimal;
- every topological group has a universal minimal flow: any minimal subflow `M` of `S(G)`
  (KPT Theorems 1.1–1.3). For a minimal flow `Y`, the image of `M` under the map `S(G) → Y` is a
  nonempty closed invariant subset of `Y`, hence all of `Y`;
- `G` is extremely amenable iff its universal minimal flow is a point.

*Needs:* §§1.1, 1.3; Mathlib `WeakDual.characterSpace`, `WeakDual.CharacterSpace.homeoEval`;
Tau Ceti `TauCeti.UCB`.

**Checks.**

- For a compact Hausdorff group, `S(G) = G`.
- For a discrete group, `S(G)` is the Stone–Čech compactification of `G`.

### 1.5 Amenability and unique ergodicity

Define `IsUniquelyErgodic G X` for flows and `UniquelyErgodic G` for groups. Prove, for a
universal minimal flow `M` (Angel–Kechris–Lyons, Proposition 8.1):

- `G` is amenable iff `M` carries an invariant measure;
- `G` is uniquely ergodic iff `M` is uniquely ergodic;
- extremely amenable groups are uniquely ergodic, and uniquely ergodic groups are amenable.

For the first item, the forward direction is AmenableGroups §9.6. For the reverse, let `ν` be an
invariant measure on `M`. Map `M` onto a minimal subflow `Y` of `S(G)` (§1.4) and push `ν` forward
to an invariant measure `ν_Y` on `Y`. Characters of `UCB G` are positive and unital, hence means,
so `m(f) = ∫ φ(f) dν_Y(φ)` is a mean on `UCB G`, and it is invariant because `ν_Y` is.

For the second item, suppose `M` is uniquely ergodic. It carries an invariant measure, so `G` is
amenable by the first item. Let `π : M → Y` be a factor map onto a minimal flow and `ν` an
invariant measure on `Y`. The probability measures on `M` with image `ν` form a compact convex
set, nonempty because `π` is onto: the functional `f ∘ π ↦ ∫ f dν` extends positively from
`C(Y) ∘ π` to `C(M)` (Hahn–Banach), and the Riesz–Markov–Kakutani theorem represents the
extension. `G` acts on this set affinely and jointly continuously, so Day's theorem (AmenableGroups
§9.4) gives an invariant lift. Distinct invariant measures on `Y` have distinct lifts, so `Y` is
uniquely ergodic. The converse is the case `Y = M`.

*Needs:* §§1.1, 1.4; Mathlib `ProbabilityMeasure`, `MeasureTheory.Measure.Regular`,
`SMulInvariantMeasure`, `MeasureTheory.Measure.map`, `RealRMK.rieszMeasure`,
`WeakDual.characterSpace`; AmenableGroups §§9.4, 9.6.

**Checks.**

- A finite discrete group is amenable. It is uniquely ergodic: its minimal flows are its coset
  spaces, each with the uniform measure as its only invariant measure.

### 1.6 Natural extensions

For a continuous surjection `T : X → X` of a nonempty compact Hausdorff space, take Tau Ceti's
natural extension `TauCeti.NaturalExtensionSpace T`, the compatible histories
`{x : ℕ → X | ∀ n, T (x (n + 1)) = x n}` (ClassicalErgodicTheory §0.7), with the forward shift
`TauCeti.naturalExtensionForward`, `(x₀, x₁, …) ↦ (T x₀, x₀, x₁, …)`, and its inverse
`TauCeti.naturalExtensionBackward`, `(x₀, x₁, …) ↦ (x₁, x₂, …)`. Package the two shifts as a
permutation, and let `ℤ` act by its powers. Prove:

- the histories form a closed subset of `X^ℕ`, so the natural extension is compact; it is
  nonempty because `X` is nonempty and `T` is onto; both shifts are continuous, so it is a
  `ℤ`-flow;
- if every forward orbit of `T` is dense, the natural extension is minimal;
- if `X` is moreover Polish, every `T`-invariant Borel probability measure `μ` lifts to a regular
  `ℤ`-invariant measure on the natural extension whose image at coordinate `0` is `μ`.

For minimality, the coordinate projections of a closed invariant set are closed and
`T`-invariant, hence all of `X`. The lift is Tau Ceti's history law
(`TauCeti.existsUnique_naturalExtensionHistoryLaw`, ClassicalErgodicTheory §0.7): `X` is standard
Borel, invariance under the forward shift gives invariance under `ℤ`, and a finite Borel measure
on a compact metrizable space is regular. The lift is stated in the compact Polish setting of
ClassicalErgodicTheory §0.7, which contains Oxtoby's subshift (§4.5).

*Needs:* §1.1; ClassicalErgodicTheory §0.7; Mathlib `zpowersHom`, `MulAction.compHom`,
`continuous_prod_of_discrete_left`,
`MeasureTheory.Measure.Regular.of_sigmaCompactSpace_of_isLocallyFiniteMeasure`.

**Checks.**

- For a homeomorphism `T`, the natural extension is isomorphic to `X` with the `ℤ`-action
  generated by `T`.
- For the one-sided shift on `{0,1}^ℕ`, the natural extension is the two-sided shift on
  `{0,1}^ℤ`.

### Examples

- `linearOrders ℕ` as an `S∞`-flow.
- The greatest ambit of a discrete group.

### Dependencies

Layer 0; AmenableGroups §§9.4 and 9.6; ClassicalErgodicTheory §0.7; Tau Ceti `UCB` and natural
extensions; Mathlib character spaces and the Riesz–Markov–Kakutani theorem.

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
- A class consisting of one finite rigid structure `A` satisfies both, with `C = A`.

### 2.2 Finite linear orders

Prove that the finite linear orders, the age of `(ℚ, <)`, have the embedding Ramsey property. The
embeddings of finite linear orders are the increasing maps, determined by their images, so this
is the finite Ramsey theorem for `|A|`-subsets.

*Needs:* §2.1; Tau Ceti `TauCeti.exists_hypergraphRamseyProp`; Mathlib
`isFraisse_finite_linear_order`.

**Checks.**

- For `|A| = 1` this is the pigeonhole principle.

### 2.3 The partite lemma

A *partite graph with `n` levels* is a finite graph with a linear quasi-order whose equivalence
classes, the *levels*, number exactly `n` (Bodirsky, Definition 4.2). It is *transversal* when
every level is a single vertex. Copies are graph embeddings `f` that preserve and reflect the
quasi-order, `x ≼_A y ↔ f x ≼_B f y`. Between objects with the same number of levels, such a copy
carries each level into the corresponding level; preservation alone would let distinct levels
collapse into one.

For a transversal `A` and an arbitrary `B`, both with `n` levels, and `r` colours, construct `C`
with `n` levels such that every `r`-colouring of the copies of `A` in `C` is constant on the
copies of `A` inside some copy of `B` (Bodirsky, Lemma 4.3). The construction is the Nešetřil–Rödl
power (Bodirsky, Definition 4.6) with Hales–Jewett. Partite objects stay graphs: the power
preserves symmetric irreflexive relations.

*Needs:* Mathlib `Combinatorics.Line.exists_mono_in_high_dimension`.

**Checks.**

- For `n = 1`, `A` a single vertex and `B` an independent set of `m` vertices, an independent set
  of `r (m − 1) + 1` vertices works, by the pigeonhole principle. For `B` with edges inside its one
  level the lemma is a vertex-Ramsey statement for induced copies, which already needs the
  Hales–Jewett argument.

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

Free amalgamation and linear refinement, like the power of §2.3, preserve symmetric irreflexive
relations. A free amalgam of `K_n`-free graphs is `K_n`-free, because a clique lies in one
factor.

*Needs:* §§2.2–2.3; Mathlib `SimpleGraph.CliqueFree`, `SimpleGraph.Embedding`.

**Checks.**

- For `A` an edge and `B` a triangle-free graph, the theorem gives a triangle-free `C` whose
  edges, coloured in two colours, contain a monochromatic induced ordered copy of `B`.

### 2.5 The ordering property

Prove: for every finite `K_n`-free graph `A` (`n ≥ 3`) with a linear order of its vertices, there
is a finite `K_n`-free graph `B` such that, for every linear order of the vertices of `B`, some
induced embedding of `A` into `B` is increasing. The same holds for all finite graphs.

Proof, by a comparison colouring (KPT §8; Nešetřil 1995, p. 1376). Let `C` be the ordered disjoint
union of `A`, of `A` with the reversed order, and of the ordered path `x < y < z` with `x ~ y`,
`y ~ z`, `x ≁ z`. Apply §2.4 to edges and then to non-edges. Colour an increasing pair by whether
the given order agrees with the order of `B` on it. In a monochromatic copy of `C`, all edges
compare alike and all non-edges compare alike. The path excludes both mixed cases. So the given
order agrees with the order of the copy, or reverses it, and `A` embeds increasingly through the
first or the reversed block.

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

- For the pure set `ℕ`, a two-element set has a nontrivial automorphism, so the age is not rigid
  and, by §2.1 and the theorem, `S∞` is not extremely amenable.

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
then `X*` is the universal minimal flow of `autGroup L M` (KPT Theorem 7.5). Write `G` for
`autGroup L M` and `G*` for the automorphism group of the expansion, the stabilizer of `<`.

- `G*` is extremely amenable (§3.1). Given a minimal flow `Y`, take a point `y₀` fixed by `G*`.
  Then `g • < ↦ g • y₀` is well defined on the orbit of `<`.
- It is uniformly continuous. Suppose `g • <` and `h • <` agree on a finite `F`. The map
  `g⁻¹ x ↦ h⁻¹ x` (`x ∈ F`) is an isomorphism of finite substructures of the expansion, so
  ultrahomogeneity of the expansion gives `u ∈ G*` with `u g⁻¹ x = h⁻¹ x` on `F`. Then
  `v = h u g⁻¹` lies in the pointwise stabilizer `G_(F)` and `h • y₀ = v • (g • y₀)`. By joint
  continuity and compactness of `Y`, every entourage of `Y` contains all pairs `(v • y, y)` with
  `v` in some neighbourhood of `1`, and by §0.1 that neighbourhood contains some `G_(F)`.
- So the map extends continuously to `X*`. The extension is equivariant, and its image is closed,
  invariant and nonempty, hence all of `Y` by minimality. With §3.2, `X*` is minimal.

*Needs:* §§0.1, 1.3, 3.1, 3.2.

**Checks.**

- For `(ℚ, <)` as an expansion of itself (`L = Language.order`), `X*` is the single point `<`.
  This matches §1.4: the group is then the group of the expansion, extremely amenable by §§2.2
  and 3.1.

### 3.4 Transfer to the applications

Prove the bridges that carry §§2.2–2.5 and 3.3 to the groups of Layer 4.

- *Transport along bijections.* A bijection `e : M ≃ N` conjugates `Equiv.Perm M` onto
  `Equiv.Perm N` as topological groups, carries `autGroup L M` onto `autGroup L N` for the
  transported structure, and induces an equivariant homeomorphism `BinRel M ≃ₜ BinRel N` mapping
  `linearOrders M` onto `linearOrders N`. Universal minimal flows are preserved by isomorphisms of
  topological groups together with equivariant homeomorphisms of flows. So a universal minimal
  flow computed on a Fraïssé limit with its own order moves to `ℕ`.
- *Languages.* For relational `L`, an `L.sum Language.order`-structure is an `L`-structure and an
  order structure on one carrier, and its embeddings are the maps that are embeddings of both
  reducts (Mathlib `LHom.sumInl`, `LHom.sumInr`, `LHom.reduct`). For `L = Language.empty` the
  reduct along `LHom.sumInr` matches the ordered age of an ordered pure set with the finite linear
  orders, embeddings included, so §2.2 gives its embedding Ramsey property.
- *Ordered graphs.* For `L = Language.graph`, the finite structures in the ordered age of an
  ordered graph correspond to finite simple graphs on finite linear orders, and their embeddings
  to `OrdEmb` (the graph reduct through RandomGraphs §0.1). So §2.4 gives the embedding Ramsey
  property of the ordered ages of the ordered random graph and the ordered Henson graphs, which
  are all finite ordered graphs and all finite ordered `K_n`-free graphs (§0.4).
- *All orders are admissible.* If the ordered age of `M` is `K ∗ LO` for the age `K` of `M`, then
  every linear order of a finite `F ⊆ M` is the restriction of a translate `g • (<)`: realize the
  ordered substructure in the expansion and extend the resulting partial isomorphism of `M` to an
  automorphism by ultrahomogeneity of `M`. So `X* = linearOrders M` by §0.3.
- *The ordering property inside `M`.* Suppose the ordered age is `K ∗ LO`, `K` is closed under
  disjoint unions, and the finite form of §2.5 holds: for every `A ∈ K` and every order `≺` of `A`
  there is `B_≺ ∈ K` such that every order of `B_≺` admits an increasing embedding of `(A, ≺)`.
  Then the ordering property of §3.2 holds. For finite `A ⊆ M`, embed the disjoint union of the
  `B_≺` over the orders of `A` into `M` as `B`. For translates `g • <` and `h • <`, an increasing
  embedding of `(A, g • <)` into `(B, h • <)` is a partial isomorphism of `M`, and extends to an
  automorphism by ultrahomogeneity.

*Needs:* §§0.1, 0.3, 0.4, 2.2, 2.4, 2.5, 3.2; Mathlib `LHom.sumInl`, `LHom.sumInr`,
`LHom.reduct`, `Subgroup.topEquiv`; RandomGraphs §0.1.

**Checks.**

- For the pure set, every finite set `A` serves as its own `B`: any two linear orders of `A` are
  matched by a bijection of `A`, which extends to a permutation.
- `(ℕ, <)` is not an ultrahomogeneous expansion of the pure set `ℕ`: the partial isomorphism
  `0 ↦ 1` does not extend to an order automorphism. So the expansion used for `S∞` is `(ℚ, <)`,
  transported to `ℕ`.

### Examples

- `(ℚ, <)` as a structure (§3.1) and as an expansion of the pure set (§§3.2–3.4).

### Dependencies

Layers 0–2; RandomGraphs §0.1.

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
  Theorem 8.1(iii)). Apply §3.3 to the pure set `ℚ` with the expansion `(ℚ, <)`: its ordered age
  is Ramsey by §§2.2 and 3.4, and the ordering property and `X* = linearOrders ℚ` come from §3.4.
  Transport to `ℕ` along a bijection `ℚ ≃ ℕ`, with `autGroup Language.empty ℕ = ⊤` (§0.1);
- `S∞` is not extremely amenable;
- the *uniform measure* on `linearOrders ℕ` gives each order of `n` points mass `1/n!` and is
  invariant under every subgroup of `S∞` (Angel–Kechris–Lyons, Proposition 9.3). It is the image
  of the product of uniform measures on `[0, 1]^ℕ` under `u ↦ ≺_u`, where `i ≺_u j` iff
  `u_i < u_j`, or `u_i = u_j` and `i < j`. Each `≺_u` is a linear order, each coordinate
  `u ↦ (i ≺_u j)` is measurable, and ties have measure zero;
- `linearOrders ℕ` is uniquely ergodic for `S∞` (Angel–Kechris–Lyons, §10). The cylinders of
  complete orders of initial segments `{0, …, n − 1}`, together with `∅`, form a π-system
  generating the Borel σ-algebra, and `Sym({0, …, n − 1})` acts transitively on the orders of the
  segment;
- `S∞` is amenable and uniquely ergodic (§1.5).

*Needs:* §§0.1, 0.3, 1.5, 2.2, 3.3, 3.4; Mathlib `MeasureTheory.Measure.infinitePi`,
`MeasureTheory.Measure.infinitePi_map_piCongrLeft`, `MeasureTheory.ext_of_generate_finite`.

**Checks.**

- Cylinders on arbitrary finite sets are not a π-system: the conditions `0 < 1` and `0 < 2`
  together leave two orders of `{0, 1, 2}`.

### 4.3 The Rado graph

Let `R` be Tau Ceti's `radoGraph`. Prove:

- the universal minimal flow of `Aut(R)` is `linearOrders ℕ` (KPT Theorem 8.1(i)). Apply §3.3 to
  the ordered random graph of §0.4: its ordered age is Ramsey by §§2.4 and 3.4, and the ordering
  property and `X* = linearOrders` come from §§2.5 and 3.4. Transport to `ℕ` along an isomorphism
  of its reduct with `R` (§3.4);
- `Aut(R)` is amenable (§§1.5, 4.2) and not extremely amenable.

*Needs:* §§0.4, 2.4, 2.5, 3.3, 3.4, 4.2; Tau Ceti `TauCeti.radoGraph`,
`TauCeti.hasExtensionProperty_radoGraph`; RandomGraphs §4.2 `isFraisseLimit_radoGraph`.

**Checks.**

- `Aut(R)` is a proper closed subgroup of `S∞` with the same universal minimal flow.

### 4.4 The Henson graphs

For `n ≥ 3` and a Henson graph `H_n` on `ℕ` (§0.4), prove:

- the universal minimal flow of `Aut(H_n)` is `linearOrders ℕ` (KPT Theorem 8.1(ii)), by §3.3
  applied to the ordered Henson graph of §0.4, with §§2.4, 2.5 and 3.4 as for the Rado graph;
- `Aut(H_n)` is amenable and not extremely amenable.

*Needs:* §§0.4, 2.4, 2.5, 3.3, 3.4, 4.2.

**Checks.**

- `Aut(H_3)` and `Aut(R)` are different closed subgroups of `S∞` acting on the same flow
  `linearOrders ℕ`, and the uniform measure of §4.2 is invariant under both.

### 4.5 The integers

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
- The subshift is closed in `{0,1}^ℕ`, hence compact Polish. Its natural extension (§1.6) is a
  minimal `ℤ`-flow, and the two measures lift to distinct invariant measures.

*Needs:* §§1.5, 1.6; Tau Ceti `TauCeti.Amenable.multiplicative_int`.

**Checks.**

- The rotation of the circle by an irrational angle `α` is minimal but no witness: an invariant
  measure `μ` satisfies `μ̂(k) = e^(2πikα) μ̂(k)`, so `μ̂(k) = 0` for `k ≠ 0` and `μ` is Lebesgue
  measure.

### 4.6 Unique ergodicity of the Rado graph's automorphism group

Prove that `linearOrders ℕ` is uniquely ergodic for `Aut(R)`, hence that `Aut(R)` is uniquely
ergodic (Angel–Kechris–Lyons, Theorem 1.4; Theorem 1.1 is the uniqueness of consistent random
orderings of finite graphs, used below).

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

The applications separate extreme amenability, unique ergodicity and amenability:

| Group | Extremely amenable | Uniquely ergodic | Amenable |
| --- | --- | --- | --- |
| `Aut(ℚ, <)` | yes (§4.1) | yes (§1.5) | yes (§1.5) |
| `S∞`, `Aut(R)` | no | yes (§§4.2, 4.6) | yes |
| `ℤ` | no | no (§4.5) | yes (Tau Ceti) |
| `F₂` | no | no | no (Tau Ceti `TauCeti.not_amenable_freeGroup`) |

`Aut(H_3)` is amenable and not extremely amenable (§4.4).

### Dependencies

Layers 0–3; RandomGraphs §4.2; AmenableGroups §§9.4, 9.6; Tau Ceti `radoGraph`,
`Amenable.multiplicative_int`, `not_amenable_freeGroup` and McDiarmid's inequality.

## Scope and ownership

This roadmap owns:

- automorphism groups of countable structures as subgroups of `Equiv.Perm`, binary relations as
  configurations of the order language, spaces of linear orders and orbit closures;
- order expansions and reasonable classes, finite `K_n`-free graphs and the Henson graphs;
- the transfer lemmas of §3.4;
- flows, extreme amenability, universal minimal flows, their existence and uniqueness, and
  inverse limits of flows;
- the greatest ambit, and unique ergodicity of flows and of groups;
- the topological dynamics of natural extensions: the shift as a `ℤ`-flow, its compactness and
  minimality, and the lift of invariant measures to regular `ℤ`-invariant ones;
- embedding and copy Ramsey properties, the partite lemma, the Nešetřil–Rödl theorem for graphs
  and the ordering property;
- the Kechris–Pestov–Todorčević correspondence for order expansions;
- the applications of Layer 4.

Other roadmaps and libraries own:

- general Fraïssé existence and the identification of the Rado graph (RandomGraphs);
- amenability of topological groups, Day's theorem and invariant measures on compact spaces
  (AmenableGroups); the non-amenability of `F₂` is in Tau Ceti;
- the logic action on spaces of countable structures, stabilizers as automorphism groups and their
  closedness (CountableStructureSpaces §1.2, on Tau Ceti's relational configurations). §0.1
  consumes the closedness, and §0.3 compares `BinRel` with the configurations of the order
  language;
- Ramsey numbers and Hales–Jewett numbers (RamseyNumbers, ArithmeticRamseyTheory), and Ramsey
  numbers of non-complete graphs (GraphRamseyNumbers). That roadmap counts non-induced copies
  only. The existence of induced Ramsey graphs follows from §2.4 by forgetting the order, and no
  roadmap targets induced Ramsey numbers;
- natural extensions of measure-preserving endomorphisms: the history space, its shifts, the
  history law and its uniqueness (ClassicalErgodicTheory §0.7, in Tau Ceti). §1.6 works on that
  carrier.
- unique ergodicity of a single map, `TauCeti.UniquelyErgodic T` (ClassicalErgodicTheory §5.1).
  For a homeomorphism `T` of a compact metrizable space, `IsUniquelyErgodic (Multiplicative ℤ) X`
  for the action generated by `T` is equivalent to `TauCeti.UniquelyErgodic T`: every Borel
  probability measure there is regular, and `T`-invariance is invariance under `ℤ`.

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

- `FirstOrder.Language.Equiv`, `FirstOrder.Language.Embedding`,
  `FirstOrder.Language.Substructure.closure`, `Subgroup.topEquiv`, for §§0.1–0.2, 2.1.
- `continuous_pi`, `map_mem_closure`, `nhds_pi`, `Filter.mem_pi'`, for §§0.3, 1.3.
- `FirstOrder.Language.IsFraisse`, `IsUltrahomogeneous`, `IsFraisseLimit`,
  `IsFraisseLimit.nonempty_equiv`, `age`, `Language.sum`, `Language.order`,
  `Language.orderStructure`, `Language.order.OrderedStructure`, `Language.Theory.simpleGraph`,
  `Language.simpleGraphOfStructure`, `isFraisseLimit_of_countable_nonempty_dlo`,
  `isFraisse_finite_linear_order`, for §§0.4, 2.2, 4.1.
- `LHom.sumInl`, `LHom.sumInr`, `LHom.reduct`, for §3.4.
- `MulAction.IsMinimal`, `isMinimal_iff_isClosed_smul_invariant`, `zorn_superset`, for §§1.1,
  1.3.
- `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed`,
  `Continuous.homeoOfEquivCompactToT2`, `Cardinal.mk_le_of_injective`,
  `Cardinal.mk_le_of_surjective`, `Cardinal.ord`, `WellFounded.fix`, for §1.3.
- `WeakDual.characterSpace`, `WeakDual.CharacterSpace.homeoEval`, for §§1.4–1.5.
- `ProbabilityMeasure`, `MeasureTheory.Measure.Regular`, `SMulInvariantMeasure`,
  `MeasureTheory.Measure.map`, `RealRMK.rieszMeasure`, for §§1.5–1.6.
- `zpowersHom`, `MulAction.compHom`, `continuous_prod_of_discrete_left`,
  `MeasureTheory.Measure.Regular.of_sigmaCompactSpace_of_isLocallyFiniteMeasure`, for §1.6.
- `Combinatorics.Line.exists_mono_in_high_dimension`, for §2.3.
- `SimpleGraph.CliqueFree`, `SimpleGraph.Embedding`, `SimpleGraph.sum`, `Lex`, `OrderDual`, for
  §§2.4–2.5.
- `MeasureTheory.Measure.infinitePi`, `MeasureTheory.Measure.infinitePi_map_piCongrLeft`,
  `MeasureTheory.ext_of_generate_finite`, for §§4.2, 4.6.

### From Tau Ceti

- `Equiv.Perm.instTopologicalSpace`, `Equiv.Perm.instIsTopologicalGroup`,
  `Equiv.Perm.instPolishSpace`, `Equiv.Perm.hasBasis_nhds_one_fixingSubgroup`,
  `Equiv.Perm.isOpen_fixingSubgroup` (`Topology/Algebra/Group/Perm.lean`).
- `TauCeti.RelationalConfiguration`, `TauCeti.RelationalConfiguration.ofStructure`,
  `TauCeti.RelationalConfiguration.eval_perm_smul`
  (`ModelTheory/RelationalConfiguration/Basic.lean`),
  `TauCeti.RelationalConfiguration.instContinuousSMulPerm`,
  `TauCeti.RelationalConfiguration.continuous_iff`,
  `TauCeti.RelationalConfiguration.continuous_eval`
  (`ModelTheory/RelationalConfiguration/Topology.lean`).
- `TauCeti.HypergraphRamseyProp`, `TauCeti.exists_hypergraphRamseyProp`
  (`Combinatorics/Ramsey/Hypergraph.lean`).
- `SimpleGraph.HasExtensionProperty`, `TauCeti.radoGraph`, `TauCeti.hasExtensionProperty_radoGraph`
  (`Combinatorics/SimpleGraph/ExtensionProperty.lean`).
- `TauCeti.Amenable` (`GroupTheory/Amenable/Basic.lean`), `TauCeti.Amenable.multiplicative_int`
  (`GroupTheory/Amenable/Int.lean`), `TauCeti.not_amenable_freeGroup`
  (`GroupTheory/Amenable/FreeGroup.lean`), `TauCeti.UCB`
  (`Topology/Algebra/Group/UCB/Basic.lean`).
- `ProbabilityTheory.iIndepFun.measureReal_abs_sub_integral_ge_le_of_bounded_differences`
  (`Probability/McDiarmid/Independent.lean`).
- `TauCeti.NaturalExtensionSpace`, `TauCeti.naturalExtensionHistories`,
  `TauCeti.naturalExtensionForward`, `TauCeti.naturalExtensionBackward`,
  `TauCeti.naturalExtensionProjection` (`Dynamics/Ergodic/NaturalExtension/Space.lean`),
  `TauCeti.existsUnique_naturalExtensionHistoryLaw`
  (`Dynamics/Ergodic/NaturalExtension/HistoryLaw.lean`).

### From RandomGraphs

- §0.1: the transport between induced embeddings of simple graphs and embeddings of
  graph-language structures, for §3.4.
- Layer 1: strong amalgamation and the free amalgam of finite graphs, for §0.4.
- §2.2: `exists_isFraisseLimit_of_isFraisse`, for §0.4.
- §4.2: `isFraisse_finiteGraphs`, for §0.4, and `isFraisseLimit_radoGraph`, identifying Tau
  Ceti's `radoGraph` with the Fraïssé limit of the finite graphs, for §§0.4 and 4.3.

### From AmenableGroups

- §9.4: Day's fixed point theorem (`exists_forall_smul_eq_of_amenable`), for §1.5.
- §9.6: invariant regular probability measures for amenable groups
  (`exists_regular_smulInvariantMeasure_of_amenable`), for §1.5.

### From ClassicalErgodicTheory

- §0.7: the natural extension of an endomorphism, its forward and backward shifts, and the
  history law with its uniqueness, for §§1.6 and 4.5 (in the library,
  `TauCeti.existsUnique_naturalExtensionHistoryLaw`).

### From CountableStructureSpaces

- §1.2: stabilizers under the logic action are automorphism groups (`mem_stabilizer_iff`) and are
  closed subgroups, for §0.1.

## References

| Targets | Source and locator |
| --- | --- |
| §0.3 orbit closures | KPT, Proposition 7.1 |
| §0.4 order expansions | KPT, Definition 5.1, Propositions 5.2–5.3, §6 |
| §0.4 Henson graphs | Henson 1971, §2, condition (Aₚ), Lemmas 2.1–2.2, Theorem 2.3 |
| §1.2 fixed points | KPT, Lemma 4.1, Proposition 4.2 |
| §1.3 uniqueness | Gutman–Li, Theorem 1 |
| §1.4 existence | KPT, Theorems 1.1–1.3 |
| §1.5 measures on `M(G)` | Angel–Kechris–Lyons (AKL), Proposition 8.1 |
| §2.1 rigid form, compactness | Nguyen Van Thé, Theorem 1, Proposition 3; Bodirsky, Theorem 2.13 |
| §2.3 partite lemma | Bodirsky, Definition 4.2, Lemma 4.3, Definition 4.6 |
| §2.4 partite construction | Bodirsky, Theorems 4.1, 4.7, Definition 4.8, Lemma 4.9 |
| §2.5 ordering property | KPT, §8; Nešetřil 1995, p. 1376 |
| §3.1 extreme amenability | KPT, Theorems 4.5, 4.7, 4.8; Nguyen Van Thé, Theorem 1 |
| §§3.2–3.3 minimal flows | KPT, Theorems 7.4–7.5; Nguyen Van Thé, Theorem 4 |
| §4.1 Pestov | KPT, Theorem 6.5; Pestov 1998 |
| §§4.2–4.4 applications | KPT, Theorem 8.1; Glasner–Weiss 2002; AKL, Proposition 9.3, §10 |
| §4.5 Oxtoby's subshift | Deka–Jackson–Kwietniak–Mance 2022, §9, Theorem 35, Fact 36 |
| §4.5, original sources | Oxtoby 1952, §10; Downarowicz 2005, Example 10.3 (through DJKM) |
| §4.6 Rado graph | Angel–Kechris–Lyons, Theorems 1.1, 1.4, Lemma 2.1, Theorem 2.2, §9 |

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
- C. W. Henson, "A family of countable homogeneous graphs", *Pacific Journal of Mathematics* 38
  (1971), 69–83.
- J. Nešetřil, "Ramsey theory", in *Handbook of Combinatorics*, Elsevier, 1995, 1331–1403.
- J. Nešetřil and V. Rödl, "Partitions of finite relational and set systems", *Journal of
  Combinatorial Theory, Series A* 22 (1977), 289–312.
