# Roadmap: absolute retracts and extensors for metrizable spaces

**Summary.** A metrizable space `X` is an *absolute retract* (AR) when it is a retract of every
metrizable space that contains it as a closed subset, and an *absolute neighbourhood retract* (ANR)
when it is a retract of a neighbourhood of itself in every such space. This roadmap builds the
theory of these two classes for arbitrary metrizable spaces, with no separability, compactness or
dimension hypothesis: the extension and homotopy extension properties, control of homotopies by
open covers, the local and homotopical characterisations, and homotopy dense subsets.

The headline theorems are these.

- **Extensors.** A metrizable space is an AR exactly when every continuous map into it from a
  closed subset of a metrizable space extends to the whole space. Every nonempty convex subset of a
  locally convex topological vector space has this extension property, and a map from a nonempty
  closed subset extends with values in the convex hull of its image (Dugundji).
- **Contractibility.** A metrizable space is an AR exactly when it is a contractible ANR. A
  countable product of nonempty metrizable spaces is an ANR exactly when every factor is an ANR and
  all but finitely many factors are ARs.
- **Homotopy extension.** If `A` is closed in a metrizable space `Z` and `Y` is an ANR, every
  homotopy of `A` in `Y` whose initial map extends to `Z` extends to a homotopy of `Z`, and if every
  track of the given homotopy lies in a member of an open cover of `Y`, so does every track of the
  extension (Borsuk).
- **Small homotopies.** Every open cover `𝒰` of an ANR has an open refinement `𝒱` such that any two
  maps into the ANR that are `𝒱`-close are joined by a homotopy whose tracks lie in members of `𝒰`.
- **Hanner's theorems.** A metrizable space that is a union of open ANRs is an ANR. A metrizable
  space is an ANR exactly when, for every open cover `𝒰`, it is dominated by a simplicial complex
  through maps whose composite is joined to the identity by a homotopy with tracks in members of
  `𝒰`. A metrizable adjunction space of ANRs along a closed ANR is an ANR.
- **Finite dimension.** A metrizable space of covering dimension at most `n` is an ANR exactly when
  it is locally `n`-connected, and an AR exactly when it is moreover `n`-connected (Kuratowski,
  Dugundji). An ANR all of whose homotopy groups vanish is an AR.
- **Homotopy density.** If a subset `A` of a metrizable space `X` is homotopy dense, meaning that
  the identity of `X` is the start of a homotopy that maps `X` into `A` at every positive time, then
  `X` is an ANR exactly when `A` is.

The AlgebraicTopology roadmap owns the definitions of metric ANRs and absolute neighbourhood
extensors, their equivalence, Dugundji's theorem for convex subsets of normed spaces, the
Kuratowski–Wojdysławski embedding and the uncontrolled domination of an ANR by a simplicial complex;
this roadmap starts from those and adds the absolute case and every statement with control. The
Tau Ceti library supplies locally equiconnected spaces, Euclidean neighbourhood retracts and
covering dimension, and Mathlib supplies paracompactness, partitions of unity and homotopies. The
CellLikeMapsAndNearHomeomorphisms, HilbertCubeAndZSets, HilbertCubeManifolds and
HilbertSpaceManifolds roadmaps use the whole of this roadmap: cover-controlled homotopies are the
language in which their approximation theorems are stated, and homotopy dense subsets are the
complements of their Z-sets.

Layer 1 treats ARs and absolute extensors, convex sets and countable products. Layer 2 introduces
closeness and homotopies controlled by open covers and proves the homotopy extension theorem and
the small homotopy theorem. Layer 3 proves Hanner's local and domination theorems and the union and
adjunction theorems. Layer 4 treats local connectedness in dimension `n` and finite-dimensional
ANRs. Layer 5 treats homotopy dense subsets.

## Conventions

- **Spaces.** All retract notions are for metrizable spaces,
  [`TopologicalSpace.MetrizableSpace`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Topology/Metrizable/Basic.html#TopologicalSpace.MetrizableSpace),
  with no separability assumption. A statement that needs a metric fixes one compatible metric as
  a hypothesis. Maps are continuous, written `C(X, Y)`.
- **ANR and ANE.** A *metric ANR* and a *metric ANE* are those of AlgebraicTopology §8.11 (its
  block 8.11a), used unchanged: `X` is an ANR when it is metrizable and for every closed embedding
  `e : X → Z` into a metrizable space there are an open `U ⊇ range e` and a continuous `r : U → X`
  with `r (e x) = x`; a space `Y` is an ANE when every continuous map into `Y` from a closed subset
  `A` of a metrizable space `Z` extends continuously to an open neighbourhood of `A` in `Z`. The
  empty space is an ANR and an ANE.
- **AR and AE.** `X` is an *absolute retract* when it is metrizable and for every closed embedding
  `e : X → Z` into a metrizable space there is a continuous `r : Z → X` with `r (e x) = x` for all
  `x`. A topological space `Y` is an *absolute extensor* (AE) when every continuous map into `Y`
  from a closed subset `A` of a metrizable space `Z` extends continuously to `Z`. Taking `Z` a
  point and `A` empty shows that an AE is nonempty; taking `Z` a point shows that an AR is nonempty.
- **Universes.** The definitions quantify over test spaces `Z` in the universe of the space being
  tested. §1.1 proves that the extension property then holds for test spaces in every universe, so
  the choice of universe does not change the classes.
- **Covers.** An open cover of `Y` is a set `𝒰 : Set (Set Y)` of open sets with `⋃₀ 𝒰 = univ`. A
  cover `𝒱` *refines* `𝒰` when every member of `𝒱` is contained in a member of `𝒰`. The *star* of a
  set `S` in `𝒰` is the union of the members of `𝒰` that meet `S`, and `𝒱` *star-refines* `𝒰` when
  the star in `𝒱` of every member of `𝒱` is contained in a member of `𝒰`.
- **Closeness and limited homotopies.** Two functions `f g : T → Y` are *`𝒰`-close* when for every
  `t` some member of `𝒰` contains both `f t` and `g t`. A homotopy `H` between maps `T → Y`
  (Mathlib's `ContinuousMap.Homotopy`, with `H (s, t)` for `s : unitInterval`, `t : T`) is a
  *`𝒰`-homotopy* when for every `t : T` some member of `𝒰` contains the whole track
  `{H (s, t) | s}`. Two maps are *`𝒰`-homotopic* when some `𝒰`-homotopy joins them.
- **Spheres, balls and cubes.** `Sⁿ` is `Metric.sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1`,
  `Bⁿ⁺¹` is the closed unit ball of the same space, `Iⁿ` is `Fin n → unitInterval`, and `∂Iⁿ` is
  Mathlib's `Cube.boundary (Fin n)`, the points of `Iⁿ` with some coordinate `0` or `1` (empty for
  `n = 0`).
- **Dimension.** `dim` is Tau Ceti's covering dimension `TauCeti.coveringDimension`.
- **Simplicial complexes.** A simplicial complex is Mathlib's `AbstractSimplicialComplex`, and its
  metric realization is that of AlgebraicTopology §8.11: the points of Tau Ceti's
  `AbstractSimplicialComplex.Realization`, the barycentric points of finite support, with the
  distance `d(a, b) = Σ_v |a_v − b_v|` in place of the weak topology that the declaration carries.
  On these points the distance gives the coarsest topology making every barycentric coordinate
  continuous, `metricRealizationTopology`: if the coordinates of `a` on the finite support `S` of
  `b` differ from those of `b` by less than `δ` in total, the coordinates of `a` off `S` sum to less
  than `δ`, so `d(a, b) < 2δ`.
- **Homes.** `TauCeti/Topology/Retract/Absolute/` for Layers 1 and 3,
  `TauCeti/Topology/Homotopy/CoverControl/` for Layer 2,
  `TauCeti/Topology/Retract/LocalConnectedness/` for Layer 4 and
  `TauCeti/Topology/Homotopy/HomotopyDense.lean` for Layer 5.

## Layer 1: absolute retracts and absolute extensors

### 1.1 Absolute retracts and absolute extensors

Define `IsAbsoluteRetract X` and `IsAbsoluteExtensor Y` as in the Conventions. Prove the basic API.

- An AR is an ANR, and an AE is an ANE.
- Invariance under homeomorphism, for both notions.
- A retract of an AE is an AE: if `i : C(Y', Y)` and `r : C(Y, Y')` satisfy `r ∘ i = id` and `Y`
  is an AE, so is `Y'`. A metrizable retract of an AR is an AR.
- **AR is AE.** A metrizable space is an AR if and only if it is an AE for test spaces in its own
  universe, equivalently in any universe at least its own. From left to right: embed
  `X` by the Kuratowski–Wojdysławski embedding as a closed subset of a convex subset `C` of a
  normed space (AlgebraicTopology §8.11), retract `C` onto `X`, extend a given map into `C` by
  Dugundji's theorem and compose with the retraction. From right to left: extend the inverse of
  `e` on the closed set `range e`.
- **Universe independence.** If `X : Type u` is an AR, then for every universe `w`, every
  metrizable `Z : Type w`, every closed `A ⊆ Z` and every `f : C(A, X)` there is `F : C(Z, X)`
  extending `f`. The same holds for ANRs with an open neighbourhood of `A` in place of `Z`. The
  proof is the one above: the convex set `C` lies in the universe of `X`, and Dugundji's theorem
  (§1.2) has no universe restriction on the source.
- A metrizable space `X` is an AR if and only if `X` is nonempty and, for *one* closed embedding
  of `X` into a convex subset `C` of a normed space, `X` is a retract of `C`; it is an ANR if and
  only if for one such embedding it is a retract of an open subset of `C`.

*Needs:* Mathlib `TopologicalSpace.MetrizableSpace`, `Topology.IsClosedEmbedding`, `ContinuousMap`;
AlgebraicTopology §8.11.

**Checks.**

- The empty space is an ANR and is not an AR: it is closed in a one-point space and admits no map
  from it. A definition of AR as "ANR with every extension problem solvable from nonempty closed
  subsets" would wrongly admit it.
- A one-point space is an AR. The two-point discrete space is an ANR and not an AR: it is closed in
  `unitInterval` as `{0, 1}` and is not a continuous image of a connected space onto both points.
- The circle is an ANR (AlgebraicTopology §8.11) and not an AR: it is not a retract of the closed
  disc, by the no-retraction theorem.

### 1.2 Convex sets and Dugundji's theorem for locally convex spaces

Prove Dugundji's extension theorem at its natural generality. Let `Z` be a metrizable space,
`A ⊆ Z` closed and nonempty, `E` a real topological vector space with `LocallyConvexSpace ℝ E`,
and `f : C(A, E)`. Then there is `F : C(Z, E)` extending `f` with
`range F ⊆ convexHull ℝ (range f)` (Dugundji, *An extension of Tietze's theorem*, Theorem 4.1,
p. 357, where the nonemptiness of `A`, which the convex hull clause needs, is not stated; Sakai,
*Geometric Aspects of General Topology*, §6.1). No Hausdorff or metrizability hypothesis is placed
on `E`. The case of a normed `E` is AlgebraicTopology §8.11's; the proof here uses the same
locally finite partition of unity on `Z ∖ A` subordinate to a cover by balls of radius comparable
to the distance to `A`, and local convexity to control the barycentric combinations near `A`.

Consequences, each a target.

- Every nonempty convex subset of a locally convex real topological vector space is an AE; a
  metrizable one is an AR.
- Every open subset of a metrizable convex subset of a locally convex real topological vector space
  is an ANR.
- `ℝ`, `unitInterval`, every real normed space and every closed ball of radius at least `0` and
  every open ball of positive radius in it, `ℕ → ℝ` with the product topology, `ℕ → unitInterval`,
  every simplex and every Fréchet space are ARs.
- The **linear extension operator**: for `Z` metrizable and `A ⊆ Z` closed and nonempty there is a
  linear map `C(A, E) → C(Z, E)` extending functions and preserving convex hulls of ranges, which
  for normed `E` and bounded continuous functions is an isometry for the sup norms (Dugundji,
  *An extension of Tietze's theorem*, Theorem 5.1, p. 360, for bounded real-valued functions).

*Needs:* Mathlib `LocallyConvexSpace`, `convexHull`, `PartitionOfUnity`, `ParacompactSpace` for
metrizable spaces; AlgebraicTopology §8.11; §1.1.

**Checks.**

- For `A = {0, 1} ⊆ unitInterval` and `f 0 = a`, `f 1 = b` in a locally convex space, an extension
  with values in the convex hull has values in the segment `[a, b]`; the affine map
  `t ↦ (1 − t)a + tb` is one.
- The convex hull clause is not automatic for extensions: `f : {0, 1} → ℝ²` with values `(0,0)` and
  `(1,0)` extends through `(1/2, 1)`, outside the segment.
- The nonemptiness of `A` is needed: for `Z` a point and `A` empty the range of `f` and its convex
  hull are empty, and no `F : C(Z, E)` has its range in them.

### 1.3 Contractibility

Prove: a metrizable space is an AR if and only if it is an ANR and a `ContractibleSpace` (Dugundji,
*Absolute neighborhood retracts and local connectedness in arbitrary metric spaces*, Theorem 12.4,
p. 240).

- An AR `X` is contractible: extend the map `X × {0, 1} → X` that is the identity at `0` and a
  constant at `1` over `X × unitInterval`.
- A contractible ANR `X` is an AE: given `f : A → X`, extend `f` to a neighbourhood `U` of `A`,
  choose an Urysohn function `Z → unitInterval` that is `0` on `A` and `1` outside a closed
  neighbourhood of `A` contained in `U`, and combine the extension with a contraction of `X`.
- A retract of an AR is an AR, and a metrizable space that is a retract of a contractible ANR is an
  AR.
- If `X` is an AR and `A ⊆ X` is closed, then `A` is an AR if and only if `A` is a retract of `X`.
  If `X` is an ANR and `A ⊆ X` is closed, then `A` is an ANR if and only if `A` is a retract of a
  neighbourhood of `A` in `X`.

*Needs:* Mathlib `ContractibleSpace`, `exists_continuous_zero_one_of_isClosed`; AlgebraicTopology
§8.11; §1.1.

**Checks.**

- The comb space `([0,1] × {0}) ∪ ({0} ∪ {1/n : n ≥ 1}) × [0,1]` is compact, metrizable and
  contractible but not an AR: it is not locally connected at `(0, 1)`, and an ANR is locally path
  connected by the connecting homotopy of AlgebraicTopology §8.11. So "contractible" alone does not
  characterise ARs.

### 1.4 Countable products

- Every product of AEs, over any index type, is an AE. Hence a countable product of ARs is an AR.
- Let `X n`, `n : ℕ`, be nonempty metrizable spaces. Then `∀ n, X n` with the product topology is
  an ANR if and only if every `X n` is an ANR and all but finitely many `X n` are ARs (Warner,
  *Topics in Topology and Homotopy Theory*, §6, p. 6-13, stated there without proof). From right to
  left: a finite product of ANRs is an ANR (AlgebraicTopology §8.11), and the product of an ANR
  with an AR is an ANR by coordinatewise extension. From left to right: each factor is a retract of
  the product; a nonempty basic open set that is contractible in the product, which exists by the
  connecting homotopy of AlgebraicTopology §8.11, contains a full factor `X n` for all large `n`,
  whose identity map is therefore null-homotopic.
- A finite product of ARs is an AR, and for nonempty spaces a product `X × Y` is an AR if and only
  if both factors are.

*Needs:* Mathlib `Pi.topologicalSpace`; AlgebraicTopology §8.11; §§1.1, 1.3.

**Checks.**

- `ℕ → unitInterval` and `ℕ → ℝ` are ARs by this section, in agreement with §1.2.
- The countable power of the circle is not an ANR: no factor is an AR. It is compact, connected
  and locally connected, so local connectedness does not detect the failure.
- The countable power of the two-point discrete space is the Cantor space, which is not an ANR.

## Layer 2: control by open covers

### 2.1 Open covers, closeness and limited homotopies

Define refinement, star, star-refinement, `𝒰`-closeness and `𝒰`-homotopies as in the Conventions,
and prove their API.

- `𝒰`-closeness is reflexive and symmetric, and is monotone under refinement: if `𝒱` refines `𝒰`,
  `𝒱`-close maps are `𝒰`-close. If `f, g` are `𝒱`-close and `g, h` are `𝒱`-close and `𝒱`
  star-refines `𝒰`, then `f, h` are `𝒰`-close. The same three statements for `𝒰`-homotopies, with
  concatenation of homotopies in the third.
- Naturality: if `f, g : T → Y` are `𝒰`-close and `k : T' → T`, then `f ∘ k, g ∘ k` are `𝒰`-close;
  if `p : C(Y, Y')` and `𝒰'` is an open cover of `Y'`, then maps that are close for the cover
  `{p ⁻¹' U | U ∈ 𝒰'}` have `𝒰'`-close composites with `p`. The same for homotopies.
- **Star-refinements exist.** Every open cover of a metrizable space has an open star-refinement
  (A. H. Stone; Dugundji, *Absolute neighborhood retracts and local connectedness in arbitrary
  metric spaces*, 2.1 and 2.2, p. 230). More generally this holds in every paracompact Hausdorff
  space.
- **Comparison with metrics.** Let `Y` be a metric space. For every open cover `𝒰` there is a
  continuous `ε : Y → ℝ` with positive values such that every ball `Metric.ball y (ε y)` lies in a
  member of `𝒰`; so `dist (f t) (g t) < ε (f t)` for all `t` implies that `f, g` are `𝒰`-close.
  Conversely for every continuous positive `ε` there is an open cover `𝒰` such that `𝒰`-close
  functions satisfy `dist (f t) (g t) < ε (f t)` for all `t`.
- If `Y` is a compact metric space, then for every open cover `𝒰` there is `δ > 0` (a Lebesgue
  number) such that functions with `dist (f t) (g t) < δ` for all `t` are `𝒰`-close, and for every
  `δ > 0` the cover by open balls of radius `δ / 2` has the converse property.

*Needs:* Mathlib `ContinuousMap.Homotopy`, `ParacompactSpace`, `lebesgue_number_lemma_of_metric`,
`Metric.exists_continuous_real_forall_closedBall_subset`.

**Checks.**

- On `Y = ℝ` with the cover `𝒰` by the intervals `(n − 1, n + 1)`, `n : ℤ`, the maps `x ↦ x` and
  `x ↦ x + 1/2` are `𝒰`-close and the maps `x ↦ x` and `x ↦ x + 2` are not.
- On `Y = (0, 1)` with the cover by the intervals `(1/(n+2), 1/n)`, the identity is `𝒰`-close to
  no map that moves the points near `0` by a fixed positive distance: closeness for covers is
  strictly stronger than uniform closeness on a noncompact space.
- The straight-line homotopy from `x ↦ x` to `x ↦ x + 1/2` on `ℝ` is a `𝒰`-homotopy for the first
  cover; the homotopy from the identity of the circle to itself that rotates once is not a
  `𝒰`-homotopy for any cover by proper arcs, although its two ends are equal.

### 2.2 Borsuk's homotopy extension theorem

Let `Z` be a metrizable space, `A ⊆ Z` closed, `Y` an ANE, `f : C(Z, Y)` and `h` a homotopy from
`f ∘ (↑) : C(A, Y)` to some `g : C(A, Y)`. Prove:

- **Homotopy extension.** There is a homotopy `H` from `f` to some `G : C(Z, Y)` with
  `H (s, a) = h (s, a)` for `a ∈ A` (Borsuk; van Mill, *Infinite-Dimensional Topology*, Chapter 1,
  section "The Borsuk Homotopy Extension Theorem"; Sakai, *Geometric Aspects*, §6.4).
- **Controlled form.** If `𝒰` is an open cover of `Y` and `h` is a `𝒰`-homotopy, then `H` can be
  chosen to be a `𝒰`-homotopy. If moreover `W ⊆ Z` is open and contains `A`, `H` can be chosen
  stationary outside `W`: `H (s, z) = f z` for `z ∉ W`.
- **Corollaries.** If `g : C(A, Y)` is homotopic to the restriction of a map `Z → Y`, then `g`
  extends to `Z`. Whether a map `A → Y` extends to `Z` depends only on its homotopy class.

Route: extend `f ∪ h` from the closed set `Z × {0} ∪ A × unitInterval` of `Z × unitInterval` to an
open neighbourhood, find an open `V ⊇ A` with `V × unitInterval` in that neighbourhood and, for
the controlled form, with every track over `V` in a member of `𝒰`, and reparametrize by an Urysohn
function that is `1` on `A` and `0` outside `V ∩ W`.

*Needs:* Mathlib `ContinuousMap.Homotopy`, `exists_continuous_zero_one_of_isClosed`, the tube
lemma `generalized_tube_lemma`; AlgebraicTopology §8.11; §2.1.

**Checks.**

- For `Z = unitInterval`, `A = {0, 1}`, `Y` the circle, `f` constant and `h` the homotopy that
  moves the image of `1` once around the circle and fixes the image of `0`, the extension ends at a
  loop of degree `±1`: the end map of the extension is not determined by `f` and `g` alone.
- The hypothesis on `Y` is needed. Let `Y` be the comb space of §1.3, `Z = unitInterval`,
  `A = {0} ∪ {1/n : n ≥ 1}`, `f x = (x, 0)` and `h (s, a) = (a, s)`, which slides each point of `A`
  up its tooth. An extension would end at a path through the tips `(1/n, 1)` converging to
  `(0, 1)`; such a path returns to the base between consecutive tips and is not continuous at `0`.

### 2.3 Small homotopies

Let `X` be an ANR. Prove:

- **Close maps are homotopic with control.** For every open cover `𝒰` of `X` there is an open
  refinement `𝒱` of `𝒰` such that for every topological space `T`, any two `𝒱`-close maps
  `f g : C(T, X)` are joined by a `𝒰`-homotopy that is stationary on `{t | f t = g t}` (Sakai,
  *Geometric Aspects*, §6.3). The uncontrolled statement for the diagonal neighbourhood is
  AlgebraicTopology §8.11's; the cover `𝒱` is obtained from it by intersecting with `𝒰` and
  shrinking so that the connecting paths of `𝒱`-close points lie in members of `𝒰`.
- **Small extensions.** For every open cover `𝒰` of `X` there is an open refinement `𝒱` such that
  for every metrizable `Z`, closed `A ⊆ Z` and maps `f : C(Z, X)`, `g : C(A, X)` with `g` and
  `f ∘ (↑)` `𝒱`-close, there is `G : C(Z, X)` extending `g` and `𝒰`-homotopic to `f`.
- **Compact form.** If `X` is a compact ANR with a metric, for every `ε > 0` there is `δ > 0` such
  that maps `f, g` into `X` with `dist (f t) (g t) < δ` for all `t` are joined by a homotopy whose
  tracks have diameter less than `ε`.

*Needs:* AlgebraicTopology §8.11; §§2.1, 2.2.

**Checks.**

- On the circle of circumference `1` with the arc-length distance, two maps at distance less than
  `1/2` at every point are joined along the short arcs by a homotopy whose tracks have diameter
  less than `1/2`. The inequality must be strict: a reflection is at distance at most `1/2` from the
  identity, with equality at two points, and is not homotopic to it.

### 2.4 Local equiconnectedness, local contractibility and Euclidean neighbourhood retracts

- Every ANR is a `TauCeti.LocallyEquiconnectedSpace`: the diagonal neighbourhood and connecting
  homotopy of AlgebraicTopology §8.11 are an equiconnecting map. Hence every ANR is a
  `LocallyContractibleSpace`, locally path connected and semilocally simply connected, by the Tau
  Ceti theorems for locally equiconnected spaces.
- In an ANR `X`, every neighbourhood `U` of a point `x` contains a neighbourhood `V` of `x` such
  that the inclusion `V → U` is null-homotopic by a homotopy fixing `x`.
- A space with `TauCeti.IsEuclideanNeighborhoodRetract` is an ANR.
- A nonempty metrizable space is an AR if and only if it is an ANR and equiconnected by an
  equiconnecting map defined on all of `X × X`.

*Needs:* Mathlib `LocallyContractibleSpace`; Tau Ceti `TauCeti.LocallyEquiconnectedSpace`,
`TauCeti.LocallyEquiconnectedSpace.locallyContractibleSpace`,
`TauCeti.IsEuclideanNeighborhoodRetract`; AlgebraicTopology §8.11; §§1.1, 1.3.

**Checks.**

- The Hawaiian earring is compact, metrizable, connected, locally path connected and of dimension
  one, and is not an ANR: it is not semilocally simply connected at the wedge point.
- The Hilbert cube `ℕ → unitInterval` is an AR and is not a Euclidean neighbourhood retract, since
  its covering dimension is infinite: an ANR need not be a Euclidean neighbourhood retract.
- The nonemptiness in the AR criterion is needed: the empty space is an ANR, the empty map on the
  empty `X × X` is an equiconnecting map, and the empty space is not an AR.

## Layer 3: Hanner's theorems

### 3.1 The local characterisation

Prove **Hanner's open cover theorem**: a metrizable space that is the union of a family of open
subsets, each of which is an ANR in the subspace topology, is an ANR (Hanner, *Some theorems on
absolute neighborhood retracts*, Theorem 3.3, for separable spaces; Sakai, *Geometric Aspects*,
§6.2 and §2.6 for the passage from local to global in paracompact spaces). No countability is
assumed on the family or the space.

Route (Michael's local-to-global principle): a property of open subsets of a paracompact Hausdorff
space that passes to open subsets, to unions of two open sets and to discrete unions holds for the
whole space once it holds locally. Open subsets of ANRs are ANRs (AlgebraicTopology §8.11), a
discrete union of ANRs is an ANR, and for two open ANRs `U₁ ∪ U₂` the extension of a map from a
closed subset is built from extensions into `U₁` and `U₂` by separating the closed sets
`A ∖ f ⁻¹' U₂` and `A ∖ f ⁻¹' U₁`.

Targets:

- the local-to-global principle for paracompact Hausdorff spaces, in the form just stated;
- every topological sum (`Sigma` type) of ANRs is an ANR;
- Hanner's open cover theorem;
- **manifolds are ANRs**: every metrizable space with a `ChartedSpace H M` structure, where `H` is
  an ANR, is an ANR. In particular every metrizable topological manifold, with or without
  boundary, modelled on `EuclideanSpace ℝ (Fin n)` or on a Euclidean half-space, is an ANR, and
  every metrizable manifold modelled on a normed space or on `ℕ → unitInterval` is an ANR;
- a metrizable space in which every point has a neighbourhood that is an ANR is an ANR. (A
  neighbourhood that is an ANR contains an open neighbourhood, which is an ANR.)

*Needs:* Mathlib `ParacompactSpace`, `ChartedSpace`, `LocallyFinite`; AlgebraicTopology §8.11;
§§1.1, 1.2.

**Checks.**

- The line with two origins is locally homeomorphic to `ℝ` and is not metrizable; the theorem does
  not apply and the space is not an ANR in the sense used here.
- The long line is locally Euclidean, Hausdorff and not metrizable, hence outside the statement.
- A discrete space of any cardinality is an ANR: it is a sum of points. A definition of ANR that
  assumed separability would exclude an uncountable discrete space.

### 3.2 Fine domination

A space `X` is *`𝒰`-dominated* by a space `Y`, for an open cover `𝒰` of `X`, when there are maps
`u : C(X, Y)` and `v : C(Y, X)` with `v ∘ u` `𝒰`-homotopic to the identity of `X`.

Prove **Hanner's domination theorem**: a metrizable space `X` that is `𝒰`-dominated by an ANR
(which may depend on `𝒰`) for every open cover `𝒰` of `X` is an ANR (Hanner, *Some theorems on
absolute neighborhood retracts*, Theorem 7.2, for separable spaces; Sakai, *Geometric Aspects*,
§6.6).

Targets:

- domination is transitive with control: if `X` is `𝒱`-dominated by `Y` through `(u, v)`, and `Y`
  is `{v ⁻¹' V | V ∈ 𝒱}`-dominated by `W`, and `𝒱` star-refines `𝒰`, then `X` is `𝒰`-dominated by
  `W`;
- Hanner's domination theorem.

*Needs:* §§2.1, 2.2, 2.3; AlgebraicTopology §8.11.

**Checks.**

- For the Cantor set and its cover `𝒰` by `2ⁿ` clopen pieces, let `u` collapse each piece to a
  point of a discrete space with `2ⁿ` points and let `v` send that point back into its piece. Then
  `v ∘ u` is `𝒰`-close to the identity but not `𝒰`-homotopic to it: every homotopy in the Cantor
  set is stationary, and `v ∘ u` has finite image. Since every open cover of the Cantor set is
  refined by such a cover, replacing "`𝒰`-homotopic" by "`𝒰`-close" in the theorem would make the
  Cantor set an ANR.

### 3.3 Nerves and domination by simplicial complexes

For a locally finite open cover `𝒱` of a metrizable space `X` and a partition of unity subordinate
to it, define the **canonical map** from `X` to the metric realization of the nerve of `𝒱`, with
barycentric coordinates the values of the partition of unity (AlgebraicTopology §8.11 for the
nerve, its metric realization and the fact that the realization is an ANR; Sakai, *Geometric
Aspects*, §4.9 of the first edition, §4.15 of the second).

Prove:

- any two canonical maps for the same cover are joined by the straight-line homotopy, whose tracks
  lie in closed simplices;
- **controlled domination**: for every ANR `X` and every open cover `𝒰` of `X` there are a
  simplicial complex `K` and maps `u : X → |K|`, `v : |K| → X`, for the metric realization, with
  `v ∘ u` `𝒰`-homotopic to the identity. Here `K` is the nerve of a locally finite open cover of
  `X` and `u` a canonical map; `K` is countable and locally finite when `X` is separable and
  locally compact, and finite when `X` is compact;
- **characterisation**: a metrizable space `X` is an ANR if and only if for every open cover `𝒰` it
  is `𝒰`-dominated by the metric realization of a simplicial complex whose vertex type lies in the
  universe of `X` (Dugundji, *Absolute neighborhood retracts and local connectedness in arbitrary
  metric spaces*, Theorem 14.3, p. 243, where the complex carries the weak topology). This combines
  the previous item with §3.2.

*Needs:* Mathlib `PartitionOfUnity`, `LocallyFinite`, `AbstractSimplicialComplex`; Tau Ceti
`AbstractSimplicialComplex.Realization`; AlgebraicTopology §8.11; §§2.3, 3.2.

**Checks.**

- For `X = unitInterval` and the cover by the three intervals `[0, 1/2)`, `(1/4, 3/4)`,
  `(1/2, 1]`, the nerve is a path with two edges. A point of `[0, 1/4]` lies only in the first
  interval, so every canonical map sends `[0, 1/4]` to the first vertex, `1/2` to the middle vertex
  and `[3/4, 1]` to the last: it maps onto the path and is not injective. Taking for `v` the
  piecewise linear map sending the vertices to `0`, `1/2` and `1`, the straight-line homotopy from
  `v ∘ u` to the identity has each track in one of the three intervals.
- For the circle and a cover by three arcs with empty triple intersection the nerve is the
  boundary of a triangle; with two arcs whose intersection has two components the nerve is an
  edge, which is contractible, and no `v` exists with `v ∘ u` homotopic to the identity: the
  nerve of an arbitrary cover does not dominate, and the theorem chooses the cover.

### 3.4 Unions and adjunction spaces

Prove:

- **Unions.** Let `X` be metrizable and `X = X₁ ∪ X₂` with `X₁`, `X₂` closed and `X₀ = X₁ ∩ X₂`.
  If `X₀`, `X₁`, `X₂` are ANRs, then `X` is an ANR. If `X` and `X₀` are ANRs, then `X₁` and `X₂`
  are ANRs. Both statements hold with AR in place of ANR throughout.
- **Adjunction spaces.** Let `X`, `Y` be ANRs, `A ⊆ X` a closed subset that is an ANR, and
  `f : C(A, Y)`. If the adjunction space `X ∪_f Y` (the pushout of `X ← A → Y` in topological
  spaces) is metrizable, then it is an ANR (Borsuk, Whitehead, Hanner; Sakai, *Geometric Aspects*,
  §6.5). It is metrizable when `X` and `Y` are compact, and when `X` and `Y` are locally compact
  and second countable and `f` is a proper map.
- **Mapping cylinders.** For compact ANRs `X`, `Y` and `f : C(X, Y)`, Tau Ceti's
  `TauCeti.MappingCylinder f` is a compact ANR, and it is an AR when `Y` is. The same holds for
  locally compact second countable ANRs and proper `f`, with "locally compact second countable
  ANR" in the conclusion.
- **Cones and suspensions.** The cone of `X` is the mapping cylinder of the map from `X` to a
  point, so the cone of the empty space is a point. The cone and the suspension of a compact ANR
  are compact, the cone is an AR and the suspension is an ANR.
- **Quotients by AR subsets.** If `X` is a compact ANR and `A ⊆ X` is a closed AR, then `X / A` is
  an ANR and the quotient map is a homotopy equivalence.

*Needs:* Tau Ceti `TauCeti.MappingCylinder`; §§1.1, 1.3, 2.2, 3.2; AlgebraicTopology §8.11.

**Checks.**

- `unitInterval` is the union of `[0, 1/2]` and `[1/2, 1]` along a point: three ARs with AR union.
  The circle is the union of two arcs along a two-point set: the arcs and the intersection are
  ANRs, the intersection is not an AR, and the union is not an AR.
- Collapsing the closed subset `{0} ∪ {1/n}` of `unitInterval`, which is not an ANR, gives the
  Hawaiian earring, which is not an ANR (§2.4): the hypothesis on `A` is needed.

## Layer 4: local connectedness in dimension n

### 4.1 Locally n-connected and n-connected spaces

For `n : ℕ` a space `X` is *`n`-connected* (written `Cⁿ`) when it is nonempty and every continuous
map `Sᵏ → X` with `k ≤ n` extends continuously to `Bᵏ⁺¹`. It is *locally `n`-connected* (`LCⁿ`)
when for every point `x` and neighbourhood `U` of `x` there is a neighbourhood `V ⊆ U` of `x` such
that every continuous map `Sᵏ → V` with `k ≤ n` extends to a continuous map `Bᵏ⁺¹ → U`.

Prove the API and the extension theorem.

- `C⁰` is path connectedness and `LC⁰` is local path connectedness (Mathlib's
  `PathConnectedSpace` and `LocallyPathConnectedSpace`); `Cⁿ` is nonemptiness together with the
  vanishing of the homotopy groups `π_k` for `k ≤ n` at every base point; both are monotone in `n`,
  invariant under homeomorphism, and `LCⁿ` passes to open subsets. A locally contractible space is
  `LCⁿ` for every `n`, and a contractible space is `Cⁿ` for every `n`.
- **Kuratowski–Dugundji theorem.** A metrizable space `X` is `LCⁿ` if and only if every continuous
  map into `X` from a closed subset `A` of a metrizable space `Z` with `dim Z ≤ n + 1` extends to a
  neighbourhood of `A` in `Z`; it is `LCⁿ` and `Cⁿ` if and only if every such map extends to `Z`
  (Sakai, *Geometric Aspects*, §§6.11–6.12; Dugundji, *Absolute neighborhood retracts and local
  connectedness in arbitrary metric spaces*, Theorems 3.2 and 9.1, pp. 232 and 238, stated there
  for `dim (Z ∖ A) ≤ n + 1`).
- For `LCⁿ` metrizable `X` and every open cover `𝒰` there is an open refinement `𝒱` such that
  `𝒱`-close maps into `X` from a metrizable space of dimension at most `n` are `𝒰`-homotopic
  (Dugundji, *Absolute neighborhood retracts and local connectedness in arbitrary metric spaces*,
  Theorem 5.1, p. 234).

*Needs:* Mathlib `PathConnectedSpace`, `LocallyPathConnectedSpace`, `HomotopyGroup`; Tau Ceti
`TauCeti.coveringDimension`; §§2.1, 3.3.

**Checks.**

- The Cantor set is not `LC⁰`. The closure of the graph of `sin (1/x)` is not `LC⁰` at the points
  of the limit segment. The Hawaiian earring is `LC⁰` and not `LC¹`.
- For `n ≥ 1`, `Sⁿ` is `C^{n−1}` and `LC^m` for every `m`, and is not `Cⁿ`: the identity of `Sⁿ`
  does not extend to the ball.

### 4.2 Finite-dimensional ANRs

Let `X` be metrizable with `dim X ≤ n`. Prove that the following are equivalent: `X` is an ANR;
`X` is `LCⁿ`; `X` is locally contractible. And the following are equivalent: `X` is an AR; `X` is
`LCⁿ` and `Cⁿ`; `X` is contractible and locally contractible (Sakai, *Geometric Aspects*, §6.12;
van Mill, *Infinite-Dimensional Topology*, Chapter 5, section "Characterization of
Finite-Dimensional ANR's and AR's"; Dugundji, *Absolute neighborhood retracts and local
connectedness in arbitrary metric spaces*, Theorems 15.1 and 15.2, p. 244, stated there with
`LCⁿ` for some `n ≥ dim X`).

Route: embed `X` as a closed subset of a convex set `C` in a normed space; a neighbourhood of `X`
in `C` maps to the nerve of a cover of the complement by sets small compared with their distance
to `X`, and since `dim X ≤ n` the part of this nerve needed to reach `X` can be taken of dimension
at most `n + 1`, over which the `LCⁿ` extension theorem of §4.1 applies.

*Needs:* Tau Ceti `TauCeti.coveringDimension`; §§1.3, 2.4, 3.3, 4.1; AlgebraicTopology §8.11.

**Checks.**

- A dendrite (a compact, connected, locally connected metrizable space containing no circle) has
  dimension at most one, is `LC¹` and `C¹`, hence is an AR.
- Every finite graph is an ANR, and it is an AR exactly when it is a nonempty tree.
- The dimension hypothesis is needed: a locally contractible compact metrizable space of infinite
  dimension need not be an ANR (Borsuk's example), so the first equivalence is not stated without
  it.

### 4.3 Homotopically trivial ANRs

Prove: an ANR that is `Cⁿ` for every `n` is an AR (Dugundji, *Absolute neighborhood retracts and
local connectedness in arbitrary metric spaces*, Theorem 12.4, p. 240). Equivalently, a nonempty
path connected ANR all of whose homotopy groups vanish is contractible.

Route: by §3.3 the ANR `X` is dominated by the metric realization `|K|` of a simplicial complex,
through `u : X → |K|` and `v : |K| → X`. The map `v` on `|K| × {0}` and a constant map on
`|K| × {1}` extend over `|K| × unitInterval` skeleton by skeleton because `X` is `Cⁿ` for all `n`;
the extension is continuous on the weak realization, Tau Ceti's
`AbstractSimplicialComplex.Realization`, and passes to the metric realization through
the homotopy equivalence between the two realizations (AlgebraicTopology §8.11). Composing with
`u` contracts `X`.

*Needs:* Tau Ceti `AbstractSimplicialComplex.Realization`; §§1.3, 3.3, 4.1; AlgebraicTopology §8.11.

**Checks.**

- The Warsaw circle (the closed topologist's sine curve with its two ends joined by an arc) is
  path connected with all homotopy groups trivial and is not contractible; it is not an ANR, so the
  hypothesis that `X` is an ANR is needed.

## Layer 5: homotopy dense subsets

### 5.1 Homotopy dense subsets

A subset `A` of a space `X` is *homotopy dense* when there is a continuous
`h : unitInterval × X → X` with `h (0, x) = x` for all `x` and `h (t, x) ∈ A` for all `x` and all
`t > 0`.

Prove the API and the transfer theorems.

- A homotopy dense subset is dense; a superset of a homotopy dense subset is homotopy dense; the
  image of a homotopy dense subset under a homeomorphism is homotopy dense; a product of homotopy
  dense subsets `A ⊆ X`, `B ⊆ Y` is homotopy dense in `X × Y`, and a countable product of homotopy
  dense subsets is homotopy dense in the product.
- The inclusion `A → X` of a homotopy dense subset is a homotopy equivalence, with inverse
  `h (1, ·)`.
- **Control.** If `X` is metrizable and `A` is homotopy dense, then for every open cover `𝒰` of `X`
  the homotopy `h` can be chosen to be a `𝒰`-homotopy, and for every open `U ⊆ X` the set `A ∩ U`
  is homotopy dense in `U`. Both follow by replacing `h (t, x)` with `h (t · φ x, x)` for a
  continuous `φ : X → (0, 1]` chosen with a partition of unity.
- **Transfer of the ANR property.** Let `X` be metrizable and `A ⊆ X` homotopy dense. Then `X` is
  an ANR if and only if `A` is an ANR, and `X` is an AR if and only if `A` is an AR (Sakai,
  *Geometric Aspects*, §6.6). Each of `X` and `A` is `𝒰`-dominated by the other for every open
  cover, so §3.2 applies in both directions; the AR statement follows from §1.3 and the homotopy
  equivalence.

*Needs:* Mathlib `ContinuousMap.HomotopyEquiv`, `PartitionOfUnity`; §§1.3, 2.1, 3.2.

**Checks.**

- `(0, 1)` is homotopy dense in `[0, 1]` through `h (t, x) = (1 − t) x + t/2`; `[0, 1)` is too.
  The set `[0, 1] ∖ {1/2}` is dense and open but not homotopy dense: the two sides of `1/2` cannot
  be reached continuously.
- The rationals are dense in `ℝ` and not homotopy dense, since a homotopy dense subset of a path
  connected space is path connected.
- `{x | ∀ n, 0 < x n ∧ x n < 1}` is homotopy dense in `ℕ → unitInterval` through the coordinatewise
  homotopy of the first check, and it is an AR, homeomorphic to `ℕ → ℝ`.

### 5.2 Characterisation in ANRs

Let `X` be an ANR and `A ⊆ X`. Prove that the following are equivalent (Toruńczyk, *Concerning
locally homotopy negligible sets and characterization of ℓ₂-manifolds*, Theorems 2.3 and 2.4,
stated there for the complement `X ∖ A`, which is *locally homotopy negligible* in Toruńczyk's
terms exactly when statement 2 holds).

1. `A` is homotopy dense in `X`.
2. For every open `U ⊆ X`, every `n : ℕ` and every continuous `f : Iⁿ → U` with `f (∂Iⁿ) ⊆ A` there
   is a homotopy in `U`, stationary on `∂Iⁿ`, from `f` to a map with values in `A`. (For `n = 0`
   the cube is a point with empty boundary: every point of `U` is joined in `U` to a point of `A`.)
3. Every point of `X` has a neighbourhood basis consisting of open sets `U` such that for every
   `n` and every continuous `f : Iⁿ → U` with `f (∂Iⁿ) ⊆ A` there is a homotopy in `U`, stationary
   on `∂Iⁿ`, from `f` to a map with values in `A`.

Route, following Toruńczyk's paper.

- 2 ⇔ 3 holds for every metrizable `X` (Theorem 2.3, (a) ⇔ (d) ⇔ (e), with `n = ∞`). Toruńczyk
  states 2 with homotopies of pairs `(Iⁿ, ∂Iⁿ) → (U, A ∩ U)` ending in `A`, not stationary on
  `∂Iⁿ`; the two forms agree by the compression criterion for relative homotopy classes.
- 2 ⇒ 1. First, for every map `f : |K| → X` from the metric realization of a simplicial complex
  and every continuous `γ : |K| → (0, ∞)` there is `g : |K| → A` with
  `dist (g p) (f p) < γ p`: build `g` over a fine subdivision skeleton by skeleton, using
  Theorem 2.3 (b), the controlled form of statement 2 for finite simplicial pairs. Combined with
  the controlled domination of §3.3 this gives the same for every map from an ANR (Theorem 2.4,
  sublemma). Then apply it to the map `X × (0, 1] → X × (0, 1]`, `(x, t) ↦ (x, t)`, with target
  the ANR `X × (0, 1]` and subset `A × (0, 1]`, which satisfies statement 2 again, and with
  `γ (x, t) = t`; the first coordinate of the result, extended by the identity at `t = 0`, is the
  homotopy required in statement 1 (Theorem 2.4 with `M = X` and `f` the identity).
- 1 ⇒ 2. By §5.1 the homotopy `h` may be chosen limited by any open cover; for `f` as in
  statement 2 and `h` limited so finely that `h (t, f p) ∈ U` for all `t` and `p`, the homotopy
  `t ↦ h (t, f ·)` moves `f` in `U` to a map into `A` and keeps `∂Iⁿ` in `A`, and the compression
  criterion makes it stationary on `∂Iⁿ`.

*Needs:* §§2.2, 2.3, 3.3, 5.1; AlgebraicTopology §8.11.

**Checks.**

- For `X = [0, 1]` and `A = [0, 1] ∖ {1/2}`, statement 2 fails for `n = 1`, `U = X` and `f` the
  identity path, whose endpoints lie in `A`.
- For `X = ℝ²` and `A = ℝ² ∖ {0}`, statement 2 holds for `n ≤ 1` and fails for `n = 2` with `f`
  the inclusion of a square centred at `0`: the complement of a point of the plane is not homotopy
  dense, although it is dense, open and path connected.

## Scope and ownership

This roadmap owns:

- absolute retracts and absolute extensors, their equivalence, and the universe independence of
  the retract and extension properties (§1.1);
- Dugundji's extension theorem for arbitrary, not necessarily metrizable, locally convex spaces and
  its linear extension operator (§1.2);
- the characterisation of ARs as contractible ANRs and the theorems on countable products
  (§§1.3–1.4);
- closeness and homotopies controlled by open covers, Borsuk's homotopy extension theorem with
  control, the small homotopy theorem and the small extension theorem (Layer 2);
- Hanner's open cover theorem for arbitrary metrizable spaces, the domination theorem, controlled
  domination by nerves, and the union, adjunction and mapping cylinder theorems (Layer 3);
- `LCⁿ` and `Cⁿ` spaces, the Kuratowski–Dugundji theorem, finite-dimensional ANRs and
  homotopically trivial ANRs (Layer 4);
- homotopy dense subsets (Layer 5).

The following belong elsewhere.

- The definitions of metric ANR and ANE, the Kuratowski–Wojdysławski embedding, Dugundji's theorem
  for convex subsets of normed spaces, the equivalence of ANR and ANE, the neighbourhood of the
  diagonal with its connecting homotopy, open subsets and finite products of ANRs, the ANR property
  of metric realizations of simplicial complexes and of `C(X, Y)` for compact `X`, and domination
  without control belong to AlgebraicTopology §8.11. They are cited, not restated.
- Dugundji's extension theorem for metrizable locally convex spaces, Hanner's open cover theorem
  for separable metrizable spaces, and the ANR property of separable metrizable manifolds modelled
  on metrizable locally convex spaces belong to DiffeomorphismGroupsOfThreeManifolds §1.1. §1.2
  and §3.1 above state the forms for every locally convex space, every metrizable space and every
  charted space modelled on an ANR, which contain them.
- Locally equiconnected spaces, Euclidean neighbourhood retracts and covering dimension are Tau
  Ceti's; §2.4 and Layer 4 only relate them to ANRs. The converse of §2.4's comparison, that a
  locally compact, second countable ANR of finite covering dimension is a Euclidean neighbourhood
  retract, rests on the embedding of finite-dimensional separable metrizable spaces in Euclidean
  space, a theorem of dimension theory, and is not part of this roadmap.
- Z-sets, which are the closed sets with homotopy dense complement, belong to HilbertCubeAndZSets
  Layer 2. Cell-like maps and fine homotopy equivalences belong to
  CellLikeMapsAndNearHomeomorphisms.
- Absolute retracts in the category of metric spaces and 1-Lipschitz maps (injective metric spaces,
  hyperconvexity) are a different notion and are not part of this roadmap.
- Retracts in non-metrizable classes of spaces (ANRs for compact Hausdorff, paracompact or
  stratifiable spaces), equivariant retracts, and absolute retracts for uniformly continuous maps
  are not part of this roadmap.
- Hyperspaces as ARs (Wojdysławski's theorem) are not part of this roadmap.
- Metrizable topological vector spaces that are not locally convex are not covered by §1.2: there
  is a separable completely metrizable topological vector space that is not an AR (Cauty; Sakai,
  *Geometric Aspects*, §7.12).

## Exact supplier contracts

### From Mathlib

- `Mathlib/Topology/Metrizable/Basic.lean`: `TopologicalSpace.MetrizableSpace`.
  `Mathlib/Topology/Metrizable/CompletelyMetrizable.lean`:
  `TopologicalSpace.IsCompletelyMetrizableSpace`.
- `Mathlib/Topology/Homotopy/Basic.lean`: `ContinuousMap.Homotopy`, `ContinuousMap.Homotopic`.
  `Mathlib/Topology/Homotopy/Equiv.lean`: `ContinuousMap.HomotopyEquiv`.
  `Mathlib/Topology/Homotopy/Contractible.lean`: `ContinuousMap.Nullhomotopic`,
  `ContractibleSpace`.
- `Mathlib/Topology/PartitionOfUnity.lean`: `PartitionOfUnity`,
  `PartitionOfUnity.exists_isSubordinate`. Paracompactness of metrizable spaces
  (`Mathlib/Topology/EMetricSpace/Paracompact.lean`: `Metric.instParacompactSpace`).
  `Mathlib/Topology/MetricSpace/PartitionOfUnity.lean`:
  `Metric.exists_continuous_real_forall_closedBall_subset`.
- `Mathlib/Topology/UrysohnsLemma.lean`: `exists_continuous_zero_one_of_isClosed`.
- `Mathlib/Analysis/LocallyConvex/Basic.lean` and
  `Mathlib/Topology/Algebra/Module/LocallyConvex.lean`: `LocallyConvexSpace`.
  `Mathlib/Analysis/Convex/Hull.lean`: `convexHull`.
- `Mathlib/Geometry/Manifold/ChartedSpace.lean`: `ChartedSpace`.
- `Mathlib/Topology/Homotopy/HomotopyGroup.lean`: `Cube.boundary`, for `∂Iⁿ`.
- `Mathlib/Topology/Category/TopCat/Limits/Basic.lean`: colimits in `TopCat`, whose pushout of
  `X ← A → Y` is the adjunction space of §3.4.
- `Mathlib/AlgebraicTopology/SimplicialComplex/Basic.lean`: `AbstractSimplicialComplex`.
- Mathlib has no absolute retracts, no extensors, no Dugundji theorem and no closeness with respect
  to a cover.

### From Tau Ceti

All paths are relative to the Tau Ceti repository.

- `TauCeti/Topology/Homotopy/LocallyEquiconnected/Basic.lean`: `TauCeti.IsEquiconnecting`,
  `TauCeti.LocallyEquiconnectedSpace`,
  `TauCeti.LocallyEquiconnectedSpace.locallyContractibleSpace`,
  `TauCeti.LocallyEquiconnectedSpace.of_retract`.
- `TauCeti/Topology/EuclideanNeighborhoodRetract.lean`: `TauCeti.NeighborhoodRetraction`,
  `TauCeti.IsEuclideanNeighborhoodRetract`.
- `TauCeti/Topology/Dimension/Covering.lean`: `TauCeti.coveringDimension`,
  `TauCeti.coveringDimension_le_iff`.
- `TauCeti/Topology/Homotopy/MappingCylinder.lean`: `TauCeti.MappingCylinder`, with the convention
  `mkCyl f (1, x) = mkBase f (f x)`.
- `TauCeti/AlgebraicTopology/SimplicialComplex/Realization/Basic.lean`:
  `AbstractSimplicialComplex.Realization`, the weak realization, whose points carry the metric
  realization of the Conventions.

### From TauCetiRoadmap.AlgebraicTopology

- §8.11, block 8.11a: metric ANR and ANE and their API without separability; the
  Kuratowski–Wojdysławski closed embedding into the convex hull of the image in the Banach space of
  bounded continuous functions; Dugundji's extension theorem for convex subsets of normed spaces
  with values in the convex hull, for maps from a nonempty closed subset; ANR ⇔ ANE; the open
  neighbourhood of the diagonal of an ANR with its connecting homotopy, and the consequence that
  maps close in it are homotopic, with the relative version; homeomorphism invariance, open subsets
  and finite products; simplicial complexes, their weak and metric realizations and Dowker's
  homotopy equivalence between them; the ANR property of the metric realization; domination of an
  ANR by a simplicial complex.

## References

- K. Borsuk, *Theory of Retracts*, Monografie Matematyczne 44, PWN, Warsaw, 1967.
- J. Dugundji, *An extension of Tietze's theorem*, Pacific J. Math. 1 (1951), 353–367.
- J. Dugundji, *Absolute neighborhood retracts and local connectedness in arbitrary metric
  spaces*, Compositio Math. 13 (1958), 229–246.
- O. Hanner, *Some theorems on absolute neighborhood retracts*, Ark. Mat. 1 (1951), 389–408.
- S.-T. Hu, *Theory of Retracts*, Wayne State University Press, Detroit, 1965.
- E. Michael, *Local properties of topological spaces*, Duke Math. J. 21 (1954), 163–171.
- J. van Mill, *Infinite-Dimensional Topology: Prerequisites and Introduction*, North-Holland
  Mathematical Library 43, North-Holland, Amsterdam, 1989. Chapter 1 (sections "AR's and ANR's"
  and "The Borsuk Homotopy Extension Theorem") and Chapter 5, for separable metrizable spaces.
- K. Sakai, *Geometric Aspects of General Topology*, Springer Monographs in Mathematics, Springer,
  2013, and its second edition. Chapter 6, whose §§6.1–6.13 carry the same numbers in both editions,
  for arbitrary metrizable spaces.
- H. Toruńczyk, *Concerning locally homotopy negligible sets and characterization of
  ℓ₂-manifolds*, Fund. Math. 101 (1978), 93–110. §2 (Definition 2.1, Theorems 2.3, 2.4) for
  Layer 5.
- G. Warner, *Topics in Topology and Homotopy Theory*, arXiv:2007.02467, 2020 (version 2,
  2022). §6, for the product theorem of §1.4.
