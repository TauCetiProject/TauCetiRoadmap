# Roadmap: Hilbert space manifolds and Toruńczyk's characterisation of Hilbert space

**Summary.** An *`ℓ²`-manifold* is a separable metrizable space in which every point has a
neighbourhood homeomorphic to an open subset of the separable Hilbert space `ℓ²`. A space has the
*discrete approximation property* when every sequence of maps of the Hilbert cube into it can be
approximated, as closely as any open cover prescribes, by maps whose images form a discrete
family. This roadmap develops the theory of `ℓ²`-manifolds up to the theorems that recognise them
among separable completely metrizable absolute neighbourhood retracts, and applies those theorems
to Fréchet spaces, infinite products and topological groups.

The headline theorems are these.

- **Stability** (Anderson, Schori). For every `ℓ²`-manifold `M`, the projection `M × ℓ² → M` is a
  near-homeomorphism; in particular `M × ℓ²` is homeomorphic to `M`.
- **Z-sets** (Anderson, McCharen, Cutler). In an `ℓ²`-manifold every compact set is a Z-set, every
  map of a Polish space into the manifold is approximated by closed embeddings onto Z-sets,
  homeomorphisms between Z-sets that are close to the inclusion in the sense of homotopy extend to
  homeomorphisms of the manifold, and the complement of a Z-set is homeomorphic to the manifold.
- **Open embedding and classification** (Henderson, Schori). Every `ℓ²`-manifold is homeomorphic
  to an open subset of `ℓ²`, and homotopy equivalent `ℓ²`-manifolds are homeomorphic.
- **Toruńczyk's factor theorem.** For every Polish ANR `X` the product `X × ℓ²` is an
  `ℓ²`-manifold, and for every Polish AR `X` the product `X × ℓ²` is homeomorphic to `ℓ²`.
- **Toruńczyk's characterisation.** A Polish ANR is an `ℓ²`-manifold if and only if it has the
  discrete approximation property. A topological space is homeomorphic to `ℓ²` if and only if it
  is a Polish absolute retract with the discrete approximation property.
- **The Anderson–Kadec theorem.** Every separable infinite-dimensional Fréchet space is
  homeomorphic to `ℓ²`.
- **Infinite products** (Toruńczyk). A countably infinite product of Polish absolute retracts,
  infinitely many of which are not compact, is homeomorphic to `ℓ²`.
- **The Dobrowolski–Toruńczyk theorem.** A Polish topological group that is an ANR and is not
  locally compact is an `ℓ²`-manifold; if it is an absolute retract, it is homeomorphic to `ℓ²`.

The HilbertCubeAndZSets roadmap supplies Z-sets, strong Z-sets and the homeomorphism of `ℓ²` with
the countable product of lines. The CellLikeMapsAndNearHomeomorphisms roadmap supplies Bing's
shrinking criterion for completely metrizable spaces and fine homotopy equivalences. The
AbsoluteRetractsAndExtensors roadmap supplies ANRs, Dugundji's theorem for locally convex spaces
and control by open covers. The HilbertCubeManifolds roadmap proves the corresponding theorems for
manifolds modelled on the Hilbert cube, where the disjoint cells property plays the part of the
discrete approximation property; its results are not used here.

Layer 1 treats `ℓ²`-manifolds, stability and Z-sets. Layer 2 treats open embedding and
classification. Layer 3 proves the factor theorem. Layer 4 proves the characterisation theorems.
Layer 5 gives the applications to Fréchet spaces, products and groups.

## Conventions

- **Hilbert space.** `ℓ²` is `lp (fun _ : ℕ => ℝ) 2` (`L2`), with its norm topology. `s` is
  `ℕ → ℝ` with the product topology; `ℓ²` and `s` are homeomorphic (HilbertCubeAndZSets §4.2).
  `Q` is `ℕ → unitInterval`.
- **Polish spaces.** *Polish* is Mathlib's
  [`PolishSpace`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Topology/MetricSpace/Polish.html#PolishSpace):
  separable and completely metrizable. A *Polish ANR* or *Polish AR* is a Polish space that is an
  ANR or AR in the sense of AbsoluteRetractsAndExtensors (Conventions, §1.1), whose predicates
  `Suggested.lean` restates as `IsAbsoluteNeighborhoodRetract` and `IsAbsoluteRetract`.
- **`ℓ²`-manifolds.** An *`ℓ²`-manifold* is a topological space `M` with `[MetrizableSpace M]`,
  `[SeparableSpace M]` and a `ChartedSpace ℓ² M` structure. Metrizability is part of the
  definition. No connectedness is assumed, and the empty space is an `ℓ²`-manifold.
- **Covers and control.** Open covers, `𝒰`-closeness and `𝒰`-homotopies are those of
  AbsoluteRetractsAndExtensors (Conventions, §2.1); `IsOpenCoverSet` and `CoverClose` restate the
  first two.
- **Z-sets.** Z-sets, strong Z-sets and Z-embeddings are those of HilbertCubeAndZSets (Conventions,
  Layer 2); `IsZSet` restates the first.
- **Near-homeomorphisms and cell-like maps** are those of CellLikeMapsAndNearHomeomorphisms
  (§§1.1, 3.1, 3.2); `IsNearHomeomorph`, `IsCellLike` and `IsCellLikeMap` restate them.
- **Discrete families.** A family `A n`, `n : ℕ`, of subsets of a space `X` is *discrete* when
  every point of `X` has a neighbourhood `V` such that `V ∩ A m` and `V ∩ A n` are both nonempty
  only for `m = n`. This is the notion of MetrizationTheorems §1.1 for the index type `ℕ`, and its
  API (the members are pairwise disjoint, their closures form a discrete family, a discrete family
  is locally finite) is used from there.
- **The discrete approximation property.** A topological space `X` has the *discrete
  approximation property* when for every sequence of continuous maps `f n : Q → X` and every open
  cover `𝒰` of `X` there are continuous maps `g n : Q → X` with `g n` `𝒰`-close to `f n` for every
  `n` and with `range (g n)` a discrete family (`HasDiscreteApproximation`).
- **Fréchet spaces.** A *Fréchet space* is a real topological vector space that is locally convex
  and completely metrizable.
- **Homes.** `TauCeti/Topology/HilbertSpace/Manifold/` for Layers 1 to 4,
  `TauCeti/Analysis/LocallyConvex/AndersonKadec.lean` for §5.1 and
  `TauCeti/Topology/Algebra/Group/HilbertManifold.lean` for §5.3.

## Layer 1: Hilbert space manifolds

### 1.1 `ℓ²`-manifolds

Prove the basic properties of an `ℓ²`-manifold `M`.

- `M` is an ANR (AbsoluteRetractsAndExtensors §3.1 with the AR `ℓ²`;
  `isAbsoluteNeighborhoodRetract_of_chartedSpace_l2`), is locally contractible, and is Polish
  (`polishSpace_of_chartedSpace_l2`): a separable metrizable space covered by open completely
  metrizable subspaces is completely metrizable.
- Every open subset of an `ℓ²`-manifold is an `ℓ²`-manifold; `ℓ²` is one; a space homeomorphic to
  an `ℓ²`-manifold is one; a countable disjoint union of `ℓ²`-manifolds is one.
- **The model.** A separable metrizable space is an `ℓ²`-manifold if and only if every point has
  an open neighbourhood homeomorphic to an open subset of `s`.
- **Products.** `ℓ² × ℓ²`, `ℓ² × ℝⁿ` and `ℕ → ℓ²` are homeomorphic to `ℓ²`, by regrouping the
  coordinates of `s` (HilbertCubeAndZSets §§1.2, 4.2). `ℓ² × unitInterval` and `ℓ² × Q` are
  homeomorphic to `ℓ²`: in `Q`, the union of the endfaces in the coordinates `n ≥ 1`, and the
  union of the endfaces in the odd coordinates, are cap sets, and their complements are
  `[0, 1] × s` and `Q × s` after regrouping (HilbertCubeAndZSets §4.1). The product of two
  `ℓ²`-manifolds is an
  `ℓ²`-manifold, and for an `ℓ²`-manifold `M` the spaces `M × ℓ²`, `M × ℝⁿ`, `M × unitInterval`
  and `M × Q` are `ℓ²`-manifolds.
- **Not locally compact.** No nonempty open subset of an `ℓ²`-manifold has compact closure, and
  every compact subset of an `ℓ²`-manifold has empty interior.
- **Homogeneity.** For a connected `ℓ²`-manifold `M` and points `x y : M` there is a homeomorphism
  of `M` carrying `x` to `y`.

*Needs:* Mathlib `ChartedSpace`, `PolishSpace`, `lp`; AbsoluteRetractsAndExtensors §§1.2, 3.1;
HilbertCubeAndZSets §§1.2, 4.1, 4.2.

**Checks.**

- The open unit ball of `ℓ²` and `ℓ²` with a point removed are `ℓ²`-manifolds; both are
  homeomorphic to `ℓ²` (HilbertCubeAndZSets §4.2 for the second).
- The closed half-space `{x | 0 ≤ x 0}` of `ℓ²` is homeomorphic to `[0, ∞) × ℓ²`, hence to
  `[0, 1) × ℓ²`, an open subset of `[0, 1] × ℓ²`, and so it is an `ℓ²`-manifold; its boundary
  points are not distinguished from the others.
- `Q` is not an `ℓ²`-manifold and `ℓ²` is not a Q-manifold: one is compact and the other has no
  nonempty open subset with compact closure.
- The empty space is an `ℓ²`-manifold and an ANR: for a closed embedding `e` of it into `Z`, the
  open set `∅ ⊇ range e` carries the empty retraction. A definition asking for the retraction as a
  function on all of `Z` would exclude it. It is not an AR, since a point admits no map to it.

### 1.2 Stability

Prove the **stability theorem** (Anderson and Schori, *Factors of infinite-dimensional manifolds*;
Sakai, *Topology of Infinite-Dimensional Manifolds*, §2.3): for every `ℓ²`-manifold `M`, the
projection `M × ℓ² → M` is a near-homeomorphism (`isNearHomeomorph_fst_prod_l2`).

Targets:

- for every open `U ⊆ s`, the projection `U × s → U` is a near-homeomorphism, by reindexing the
  coordinates of `s × s` with the number of fixed coordinates of the first factor governed by a
  continuous function on `U`;
- the stability theorem, by Bing's shrinking criterion for completely metrizable spaces
  (CellLikeMapsAndNearHomeomorphisms §1.3) or the convergence criterion
  (CellLikeMapsAndNearHomeomorphisms §1.2) over a locally finite cover by charts;
- corollaries: `M × ℓ²`, `M × Q`, `M × unitInterval` and `M × ℝⁿ` are homeomorphic to `M`.

*Needs:* §1.1; HilbertCubeAndZSets §§1.2, 4.2; CellLikeMapsAndNearHomeomorphisms §§1.1, 1.2, 1.3.

**Checks.**

- For `M = s` the theorem is the reindexing homeomorphism `s × s ≃ₜ s`, and interleavings that fix
  the first `k` coordinates of the first factor converge to the projection uniformly for the
  metric `∑ 2⁻ⁿ⁻¹ min(|x n − y n|, 1)`.
- For `M = ℝ` the conclusion fails; `ℝ` is not an `ℓ²`-manifold.

### 1.3 Z-sets, unknotting and negligibility

Let `M` be an `ℓ²`-manifold. Prove the following (Anderson, *On topological infinite deficiency*;
Anderson and McCharen, *On extending homeomorphisms to Fréchet manifolds*, whose `F`-manifolds
include the `ℓ²`-manifolds; Cutler; Sakai, *Topology of Infinite-Dimensional Manifolds*, §§2.4,
2.5, 2.9). The approximation and unknotting theorems are proved by Anderson and McCharen from the
factor theorem `M ≃ₜ M × s` (§1.2) and the characterisation of Z-sets by deficiency.

- **Compact sets.** Every compact subset of `M` is a Z-set
  (`IsCompact.isZSet_of_chartedSpace_l2`): for compact `K ⊆ ℓ²` and a map `f : Q → ℓ²`, the
  compact set `K − range f` is nowhere dense, so there are vectors `a n → 0`
  outside it and the translates `f + a n` miss `K` (Toruńczyk, *On CE-images of the Hilbert cube
  and characterization of Q-manifolds*, §3, Sublemma; HilbertCubeAndZSets §2.2, local nature).
- **Strong Z-sets.** Every Z-set of `M` is a strong Z-set (Henderson, *Z-sets in ANR's*, as stated
  in Toruńczyk, *A correction of two papers concerning Hilbert manifolds*, A1).
- **Deficiency.** A closed subset `A` of `M` is a Z-set if and only if there is a homeomorphism
  `M ≃ₜ M × ℓ²` carrying each `a ∈ A` to `(a, 0)` (Chapman, *Deficiency in infinite-dimensional
  manifolds*; Toruńczyk, the correction, Remark B2; Anderson and McCharen, item (D)). The converse
  direction holds because `M × {0}` is a Z-set of `M × ℓ²`.
- **Approximation by Z-embeddings** (Anderson and McCharen, Theorem 3.1). For every Polish space
  `A`, every continuous `f : A → M` and every open cover `𝒰` of `M` there is a Z-embedding
  `g : A → M` that is `𝒰`-close to `f` (`exists_isZEmbedding_coverClose`). If `B ⊆ A` is closed
  and `f` restricts to a Z-embedding of `B`, then `g` can be chosen to agree with `f` on `B`.
- **Z-set unknotting** (Anderson and McCharen, Theorem 4.2). For every open cover `𝒰` of `M` there
  is an open cover `𝒱` of `M` such that: if `A`, `B` are Z-sets of `M` and `h : A ≃ₜ B` is a
  homeomorphism for which the inclusion `A → M` and `a ↦ h a` are joined by a `𝒱`-homotopy, then
  there is a homeomorphism `H : M ≃ₜ M` extending `h` that is `𝒰`-close to the identity
  (`exists_cover_forall_exists_homeomorph_extension`); any `𝒱` whose fourfold star refines `𝒰`
  serves. If `h`, as a map `A → M`, is homotopic to the inclusion, then `h` extends to a
  homeomorphism of `M`, by an ambient isotopy.
- **Negligibility** (Cutler, *Negligible subsets of infinite-dimensional Fréchet manifolds*,
  Theorem 2 and Corollary 1). For every countable union `A` of Z-sets of `M` the complement
  `M ∖ A` is homeomorphic to `M`, by a homeomorphism `𝒰`-close to the inclusion for any
  prescribed open cover `𝒰`; for a single Z-set this is `nonempty_homeomorph_compl_of_isZSet`.
  Cutler's sets with Anderson's Property Z, closed sets `K` such that `U ∖ K` is nonempty and
  homotopically trivial for every nonempty homotopically trivial open `U`, are the Z-sets of `M`
  by HilbertCubeAndZSets §2.2.

*Needs:* §§1.1, 1.2; HilbertCubeAndZSets §§2.1, 2.2, 3.1, 4.1, 4.2; AbsoluteRetractsAndExtensors
§§2.2, 2.3, 5.1; CellLikeMapsAndNearHomeomorphisms §§1.2, 1.3.

**Checks.**

- In `M = ℓ²` the statements on compact sets specialise to HilbertCubeAndZSets §4.2: compact sets
  are Z-sets, homeomorphisms between them extend, and their complements are homeomorphic to `ℓ²`.
- A closed linear hyperplane of `ℓ²` is a closed set that is not a Z-set: its complement is
  disconnected, while the complement of a Z-set in a connected ANR is connected. A closed linear
  subspace of infinite codimension is a Z-set.
- In the approximation statement no properness is asked of `f`, in contrast to Q-manifolds: the
  constant map `ℝ → ℓ²` is approximated by closed embeddings of the line.
- The countable dense union of the finite-dimensional coordinate subspaces of `ℓ²` is a countable
  union of Z-sets, and its complement is homeomorphic to `ℓ²`.

## Layer 2: open embedding and classification

### 2.1 Open embedding and triangulation

Prove (Henderson, *Infinite-dimensional manifolds are open subsets of Hilbert space*; Sakai,
*Topology of Infinite-Dimensional Manifolds*, §2.6):

- **Triangulation.** For every `ℓ²`-manifold `M` there is a countable locally finite simplicial
  complex `K` with `M` homeomorphic to `|K| × ℓ²`, where `|K|` is the metric realization.
- **Open embedding.** Every `ℓ²`-manifold is homeomorphic to an open subset of `ℓ²`
  (`exists_isOpen_nonempty_homeomorph`).
- For every countable locally finite simplicial complex `K`, the product `|K| × ℓ²` is an
  `ℓ²`-manifold.

*Needs:* §§1.1, 1.2, 1.3; AlgebraicTopology §8.11; AbsoluteRetractsAndExtensors §3.3.

**Checks.**

- `S¹ × ℓ²` is homeomorphic to `(ℝ² ∖ {0}) × ℓ²`, through `S¹ × ℝ ≃ₜ ℝ² ∖ {0}` and
  `ℝ × ℓ² ≃ₜ ℓ²`, and this is the complement in `ℝ² × ℓ² ≃ₜ ℓ²` of a closed linear subspace of
  codimension 2.
- The open embedding theorem has no finite-dimensional analogue: the circle is not homeomorphic
  to an open subset of any `ℝⁿ`.

### 2.2 Classification by homotopy type

Prove the **classification theorem** (Henderson and Schori, *Topological classification of
infinite-dimensional manifolds by homotopy type*, Theorem C, for connected manifolds modelled on a
normed space `F` homeomorphic to its countable power, which `ℓ²` is by HilbertCubeAndZSets §4.2;
Sakai, *Topology of Infinite-Dimensional Manifolds*, §2.6): if `ℓ²`-manifolds `M` and `N` are
homotopy equivalent, they are homeomorphic (`nonempty_homeomorph_of_homotopyEquiv`), and every
homotopy equivalence `M → N` is homotopic to a homeomorphism. For manifolds that are not
connected, a homotopy equivalence induces a bijection of components, which are open, and the
theorem applies componentwise.

Route (Henderson and Schori, §§2–3): the open embedding theorem (§2.1) and the closed and open
embedding approximation of Theorem B reduce to Henderson's theorem H5, that a homotopy equivalence
`f : M → N` gives a homeomorphism `M × ℓ² → N × ℓ²` homotopic to `f × id`, and stability (§1.2)
removes the factor `ℓ²`.

Corollaries, each a target.

- A contractible `ℓ²`-manifold is homeomorphic to `ℓ²`
  (`nonempty_homeomorph_l2_of_contractibleSpace`).
- Every open subset of `ℓ²` that is contractible is homeomorphic to `ℓ²`; every nonempty open
  convex subset of `ℓ²` is.
- For countable locally finite simplicial complexes `K`, `L`: `|K| × ℓ²` and `|L| × ℓ²` are
  homeomorphic if and only if `|K|` and `|L|` are homotopy equivalent.

*Needs:* §§1.2, 1.3, 2.1; HilbertCubeAndZSets §4.2; AlgebraicTopology §8.11.

**Checks.**

- `S¹ × ℓ²` and `ℓ²` with a closed linear subspace of codimension 2 removed are homotopy
  equivalent to the circle, and are homeomorphic (§2.1, Checks).
- `ℓ²` with a point removed is contractible, since the unit sphere of `ℓ²` is contractible, and
  it is homeomorphic to `ℓ²`.
- In finite dimensions the statement fails: `ℝ` and `ℝ²` are homotopy equivalent and not
  homeomorphic, and the open Möbius band and the open annulus are homotopy equivalent and not
  homeomorphic.

## Layer 3: products with Hilbert space

### 3.1 Toruńczyk's factor theorem

Prove **Toruńczyk's factor theorem** (Toruńczyk, *Absolute retracts as factors of normed linear
spaces*, Theorem 4.3, and Theorem 3.2 in the case `i = 1`, where `E₁(A) = ℓ²(A)`; Sakai, *Topology
of Infinite-Dimensional Manifolds*, §2.2):

- for every Polish ANR `X`, the product `X × ℓ²` is an `ℓ²`-manifold
  (`nonempty_chartedSpace_prod_l2`);
- for every Polish AR `X`, the product `X × ℓ²` is homeomorphic to `ℓ²`
  (`nonempty_homeomorph_prod_l2`).

Targets:

- every Polish space is homeomorphic to a closed subset of `ℓ²`, so every Polish AR is
  homeomorphic to a retract of `ℓ²` and every Polish ANR to a closed subset of `ℓ²` that is a
  retract of an open subset of `ℓ²`;
- the second statement, for a retract `X` of `ℓ²` (Corollary 3.4 there), by Toruńczyk's
  construction, which uses the decomposition of `ℓ²` as the Hilbert sum of countably many copies of
  itself;
- the first statement, for a closed subset `X` of `ℓ²` that is a retract of an open subset `U` of
  `ℓ²`, by the same construction carried out over `U`;
- the projection `X × ℓ² → X` is a fine homotopy equivalence for every metrizable space `X`, by
  the linear contraction of `ℓ²`.

Corollaries, each a target.

- A topological space `X` is a Polish ANR if and only if `X × ℓ²` is an `ℓ²`-manifold, and is a
  Polish AR if and only if `X × ℓ²` is homeomorphic to `ℓ²`.
- Every Polish ANR `X` is homotopy equivalent to the `ℓ²`-manifold `X × ℓ²`.
- Two Polish ANRs `X`, `Y` are homotopy equivalent if and only if `X × ℓ²` and `Y × ℓ²` are
  homeomorphic (§2.2).

*Needs:* §§1.1, 1.2, 1.3, 2.2; AbsoluteRetractsAndExtensors §§1.1, 1.3;
CellLikeMapsAndNearHomeomorphisms §4.1; Mathlib `PolishSpace`.

**Checks.**

- For `X` a point, `X × ℓ²` is `ℓ²`. For `X = unitInterval` or `X = Q`, the theorem gives
  `X × ℓ² ≅ ℓ²`, which is §1.1.
- For `X = ℚ`, which is not completely metrizable, `X × ℓ²` is not completely metrizable and is
  not an `ℓ²`-manifold. For `X` the Cantor set, which is Polish and not an ANR, `X × ℓ²` is not
  locally connected. Both hypotheses on `X` are needed.
- For `X = S¹`, the theorem gives the `ℓ²`-manifold `S¹ × ℓ²`, which is not homeomorphic to `ℓ²`:
  the circle is an ANR and not an AR.

## Layer 4: the characterisation theorems

### 4.1 The discrete approximation property

Define the discrete approximation property `HasDiscreteApproximation` as in the Conventions, for
discrete families in the sense of MetrizationTheorems §1.1. Prove the API.

- Invariance under homeomorphism.
- **Cube form.** For a metrizable space `X` the property is equivalent to: for every sequence of
  natural numbers `k n`, every sequence of continuous maps `f n : I^(k n) → X` and every open cover
  `𝒰` there are continuous `g n : I^(k n) → X`, with `g n` `𝒰`-close to `f n`, whose ranges form a
  discrete family. Here `I^k` is `Fin k → unitInterval`.
- **Compact sets are Z-sets.** In an ANR with the property every compact subset is a Z-set
  (`HasDiscreteApproximation.isZSet_of_isCompact`): approximate the constant sequence `f n = f`
  and note that a compact set meets only finitely many members of a discrete family.
- **Nowhere locally compact.** In a metrizable space with the property no point has a compact
  neighbourhood.
- `ℓ²` and every open subset of `ℓ²` have the property (`hasDiscreteApproximation_l2` for `ℓ²`):
  the maps `g n` are translates of the maps `f n` by vectors `ε e_m`, with `m` depending on `n`
  and `ε` governed by the cover. Hence every `ℓ²`-manifold has the property (§2.1), and so does
  `s`.

*Needs:* HilbertCubeAndZSets §§1.1, 2.2, 4.2; AbsoluteRetractsAndExtensors §2.1;
MetrizationTheorems §1.1; §2.1.

**Checks.**

- `ℝ` fails the property: for `f n` all equal to the constant `0` and the cover by intervals of
  length `1`, the sets `range (g n)` all meet `[-1, 1]`, and infinitely many nonempty subsets of
  a compact set never form a discrete family.
- `Q` fails the property, and so does every nonempty locally compact metrizable space.
- The metric hedgehog with countably many spines, the cone over `ℕ` with the metric topology, is
  a Polish AR that is not locally compact at its vertex; it fails the property because it is
  locally compact away from the vertex.
- For the sequence of constant maps `f n = 0` into `ℓ²` and the cover by open balls of radius
  `1`, the maps `g n = (1/2) e_n` are `𝒰`-close to `f n`, and their ranges are at mutual distance
  `1/√2`, so they form a discrete family.

### 4.2 Characterisation of `ℓ²`-manifolds

Prove **Toruńczyk's characterisation of `ℓ²`-manifolds** (Toruńczyk, *Characterizing Hilbert space
topology*, Corollary 3.2, with the corrections of *A correction of two papers concerning Hilbert
manifolds*, §C; Sakai, *Topology of Infinite-Dimensional Manifolds*, §§3.1–3.4): a Polish ANR is
an `ℓ²`-manifold if and only if it has the discrete approximation property
(`nonempty_chartedSpace_l2_iff`).

An `ℓ²`-manifold has the property by §4.1. The converse follows Toruńczyk's papers, for a
connected Polish ANR `X` (components of an ANR are open, and the property passes to them).

1. **Strong Z-sets and enlarging** (the correction, Theorem B1 with `E = ℓ²`). If `X` is a Polish
   ANR, `K` is a strong Z-set of `X` and `X ∖ K` is an `ℓ²`-manifold, then `X` is an
   `ℓ²`-manifold. Let `(X × ℓ²)_K` be `(X ∖ K) × ℓ² ∪ K`, topologised by the open subsets of
   `(X ∖ K) × ℓ²` and the sets `(U ∩ K) ∪ (U ∖ K) × ℓ²` for `U` open in `X`, and
   `π : X × ℓ² → (X × ℓ²)_K` the identity off `K × ℓ²` and the projection on `K × ℓ²`. Then
   `(X × ℓ²)_K` is homeomorphic to `X`, by a homeomorphism `(X ∖ K) × ℓ² ≃ₜ X ∖ K` close to the
   projection (§1.2) extended by the identity of `K` (Toruńczyk, *Concerning locally homotopy
   negligible sets and characterization of ℓ₂-manifolds*, proof of Proposition 5.1), and the
   correction proves that `π` is a near-homeomorphism, so `X ≅ X × ℓ²`. Route of the correction:
   with `C` the metric cone over `ℓ²`, which is homeomorphic to `ℓ²` (the metric cone target
   below), embed `X × ℓ² × {1}` in `X × C`
   as a Z-set missing `N × C` for a closed neighbourhood `N` of `K`, extend by Z-set unknotting
   (§1.3) to a homeomorphism of `X × C` close to the projection, push the image of `N × C` towards
   the vertex along the cone parameter, and apply Bing's shrinking criterion
   (CellLikeMapsAndNearHomeomorphisms §1.3) to `π`. The Bowers–Walsh and Bestvina–Walsh examples
   of the correction (§A, A2 and A3) show that "strong Z-set" cannot be weakened to "Z-set".
2. **Approximation by strong Z-embeddings** (*Characterizing Hilbert space topology*,
   Proposition 2.1, in the corrected form of the correction, §C.1). A connected Polish ANR `X` is
   an `ℓ²`-manifold if and only if for every Polish space `Y` the maps `Y → X` that are closed
   embeddings onto strong Z-sets are dense in `C(Y, X)` with the limitation topology. Route: the
   necessity is §1.3; for the sufficiency apply item 1 inside `X × ℓ²`, an `ℓ²`-manifold by §3.1,
   and Bing's shrinking criterion to the projection `X × ℓ² → X` (Toruńczyk, Lemma 2.3, with item 1
   in place of Lemma 2.2, as §C.1 of the correction directs).
3. **Discrete approximation suffices** (*Characterizing Hilbert space topology*, Theorem 3.1 and
   Corollary 3.2, with the proof of Theorem 3.1 as corrected in §C.2 of the correction). A
   connected Polish ANR with the discrete approximation property satisfies the hypothesis of
   item 2. Route: first every map `Y → X` is approximated by closed embeddings, from the
   discrete approximation property through the metric simplicial complexes of Lemmas 3.4–3.8;
   then, in `C = C(X × (0, 1], X × (0, 1))` with the limitation topology, which has the Baire
   property, the maps `f` whose composite with the projection to `X` embeds each
   `X × [1/n, 1]` form a dense `G_δ`, and for `u` in it close to the identity the maps
   `x ↦ p_X (u (x, α x))`, for continuous `α : X → (0, 1]`, are closed embeddings onto strong
   Z-sets with pairwise disjoint ranges for distinct constant `α`, approximating the identity of
   `X`; composing gives item 2.

Targets:

- **the metric cone**: let `C` be the metric cone over `ℓ²`, the set `ℓ² × (0, 1]` with a vertex
  `v` added, topologised by the open subsets of `ℓ² × (0, 1]` and the sets `{v} ∪ ℓ² × (0, ε)`
  for `ε > 0`. Then `C` is homeomorphic to `ℓ²` (Henderson, *Corrections and extensions of two
  papers about infinite-dimensional manifolds*, the result the correction uses in the proof of
  Theorem B1). Route, which does not pass through the characterisation: let `S` and `B` be the
  unit sphere and the closed unit ball of `ℓ²`, and `p ∈ S`. Stereographic projection from `p`
  identifies `S ∖ {p}` with the hyperplane orthogonal to `p`, and the inversion
  `x ↦ p + (2 / ‖x − p‖²) • (x − p)` carries `B ∖ {p}` onto the closed half-space
  `{y | ⟪y, p⟫ ≤ 0}`; both are homeomorphic to open subsets of `[0, 1] × ℓ² ≃ₜ ℓ²` (§1.1). So
  `S` and `B`, each covered by two such open sets, are contractible `ℓ²`-manifolds, hence
  homeomorphic to `ℓ²` (§2.2). The topology of `C` depends only on that of `ℓ²`, so `C` is
  homeomorphic to the cone over `S`, which `(x, t) ↦ t • x` identifies with `B`;
- items 1–3 and the characterisation theorem;
- **fine domination** (*Characterizing Hilbert space topology*, Theorem 4.1 and Remark 4.2): a
  Polish ANR `X` that for every open cover `𝒰` admits a proper map `p : M → X` from an
  `ℓ²`-manifold and a map `q : X → M` with `p ∘ q` `𝒰`-homotopic to the identity is an
  `ℓ²`-manifold; in particular the image of an `ℓ²`-manifold under a proper cell-like map onto a
  Polish ANR (`IsCellLikeMap.nonempty_chartedSpace_l2`), or under a proper retraction, is an
  `ℓ²`-manifold;
- **corollary**: for every `ℓ²`-manifold `M` the spaces `M × Q`, `M × unitInterval` and `M × ℝⁿ`
  are `ℓ²`-manifolds homotopy equivalent to `M`, hence homeomorphic to `M` (§2.2);
- **corollary**: every open subset of a Polish ANR with the discrete approximation property has
  the property, and a Polish ANR in which every point has an open neighbourhood with the property
  has the property;
- **corollary**: for a Polish ANR `X`, the following are equivalent: `X` is an `ℓ²`-manifold; `X`
  has the discrete approximation property; `X` is homeomorphic to `X × ℓ²`;
- **strong universality**: a Polish ANR `X` has the discrete approximation property if and only
  if for every Polish space `A`, every continuous `f : A → X` and every open cover `𝒰` of `X`
  there is a Z-embedding `g : A → X` that is `𝒰`-close to `f`. Forward by the theorem and §1.3;
  backward by applying the hypothesis to `A = ℕ × Q`, whose closed embeddings carry the sets
  `{n} × Q` to a discrete family.

*Needs:* §§1.1, 1.2, 1.3, 2.2, 3.1, 4.1; CellLikeMapsAndNearHomeomorphisms §§1.1, 1.3, 4.1, 4.2;
HilbertCubeAndZSets §2.2; AbsoluteRetractsAndExtensors §§2.2, 2.3, 3.3.

**Checks.**

- The projection `ℝ × ℓ² → ℝ` is a fine homotopy equivalence from an `ℓ²`-manifold onto a Polish
  AR without the discrete approximation property (§4.1, Checks), and `ℝ` is not an `ℓ²`-manifold:
  it is locally compact. A fine homotopy equivalence from an `ℓ²`-manifold does not by itself make
  its target one; the fine domination target asks for properness.
- In the strong universality statement with `A = ℕ × Q`, a closed embedding `g` carries the sets
  `{n} × Q` to a discrete family, which is the discrete approximation property.
- The linear span `ℓ²_f` of the unit vectors `e_n` in `ℓ²` is a separable AR, being convex, and
  has the discrete approximation property by the translation argument of §4.1. It is σ-compact
  and has no point with a compact neighbourhood, so it is not completely metrizable by the Baire
  category theorem, and it is not an `ℓ²`-manifold. Completeness is needed.

### 4.3 Characterisation of Hilbert space

Prove **Toruńczyk's characterisation of Hilbert space**: a topological space is homeomorphic to
`ℓ²` if and only if it is a Polish absolute retract with the discrete approximation property
(`nonempty_homeomorph_l2_iff`; Toruńczyk, *Characterizing Hilbert space topology*, statement (i) of
the introduction, p. 248).

Proof from the earlier sections: `ℓ²` is an AR (AbsoluteRetractsAndExtensors §1.2), is Polish, and
has the property (§4.1). Conversely a Polish AR `X` with the property is an `ℓ²`-manifold by
§4.2, so `X` is homeomorphic to `X × ℓ²` (§1.2), which is homeomorphic to `ℓ²` (§3.1).

State the theorem also in the following form, which uses only Mathlib's vocabulary. Let `X` be a
topological space with `[PolishSpace X]` such that

- for every metrizable space `Z` and every closed embedding `e : X → Z` there is a continuous
  `r : Z → X` with `r (e x) = x` for all `x`, and
- for every set `𝒰` of open subsets of `X` with union `X` and every sequence of continuous maps
  `f n : (ℕ → unitInterval) → X` there is a sequence of continuous maps
  `g n : (ℕ → unitInterval) → X` such that for all `n` and `z` some member of `𝒰` contains both
  `f n z` and `g n z`, and such that every point of `X` has a neighbourhood `V` for which
  `V ∩ range (g m)` and `V ∩ range (g n)` are both nonempty only when `m = n`.

Then `X` is homeomorphic to `lp (fun _ : ℕ => ℝ) 2` (`nonempty_homeomorph_lp_two`).

*Needs:* §§1.2, 3.1, 4.1, 4.2; AbsoluteRetractsAndExtensors §§1.1, 1.2.

**Checks.**

- `ℝ` is a Polish AR failing the second hypothesis (§4.1, Checks), and is not homeomorphic to
  `ℓ²`.
- `S¹ × ℓ²` is Polish and satisfies the second hypothesis, and is an ANR but not an AR; it is not
  homeomorphic to `ℓ²`.
- The space of irrational numbers is Polish and satisfies the second hypothesis: it is
  homeomorphic to `ℕ → ℕ`, maps of the connected space `Q` into it are constant, and constants
  `c n` are moved within any open cover to distinct points forming a closed discrete set by
  changing far coordinates. It is not an AR.
- `ℕ → ℝ` satisfies both hypotheses, and the conclusion is Anderson's theorem
  (HilbertCubeAndZSets §4.2), which is an input of this roadmap and not a consequence of it.

## Layer 5: applications

### 5.1 Fréchet spaces and convex sets

Prove the **Anderson–Kadec theorem**: every separable infinite-dimensional Fréchet space is
homeomorphic to `ℓ²` (`nonempty_homeomorph_l2_of_locallyConvexSpace`; Kadec for Banach spaces,
Anderson for Fréchet spaces; Bessaga and Pełczyński, *Selected Topics in Infinite-Dimensional
Topology*; Toruńczyk, *Characterizing Hilbert space topology*, Appendix to §6, for the proof from
§4.3 followed here; Sakai, *Topology of Infinite-Dimensional Manifolds*, §3.5).

Targets:

- a separable Fréchet space `E` is a Polish AR (AbsoluteRetractsAndExtensors §1.2);
- **Banach spaces**: a separable infinite-dimensional Banach space `E` has the discrete
  approximation property, hence is homeomorphic to `ℓ²` by §4.3. Route (Toruńczyk, Appendix to §6,
  case 1°): given `f n : Iⁿ → E` and `α : E → (0, ∞)`, build `g n` inductively: take a piecewise
  linear `h : Iⁿ → E` with `‖h y − f n y‖ < α (f n y) / 4`, let `F` be the finite-dimensional span
  of the ranges of `g 1, …, g (n − 1)` and of `h`, choose `x` with `‖x‖ < 3` at distance `1` from
  `F` (Riesz's lemma), and put `g n y = h y + (α (f n y) / 4) • x`. Then
  `‖g n y − f n y‖ < α (f n y)`, points of different ranges are at distance at least `α (f n y) / 4`
  apart, and a convergent sequence `g (n k) (y k)` with `n k → ∞` would force
  `α (f (n k) (y k)) → 0` while `f (n k) (y k)` converges, contradicting `α > 0` at the limit;
- **Eidelheit's theorem**: a Fréchet space `E` whose topology is induced by no norm has a closed
  linear subspace `E₀` such that `E / E₀` is isomorphic, as a topological vector space, to
  `ℕ → ℝ` (Bessaga and Pełczyński, *Selected Topics in Infinite-Dimensional Topology*, p. 184, the
  reference given for Eidelheit's theorem in Toruńczyk, *Characterizing Hilbert space topology*,
  Appendix to §6, case 3°);
- **the general case** (case 3° there): if the topology of `E` is induced by no norm, take `E₀`
  by Eidelheit's theorem. The quotient map `q : E → E / E₀` is open
  (`QuotientAddGroup.isOpenMap_coe`), so `y ↦ q ⁻¹' {y}` is lower hemicontinuous
  (`isOpenMap_iff_lowerHemicontinuous`) with closed convex nonempty values on the metrizable, hence
  paracompact and normal, space `E / E₀`, and Michael's selection theorem
  (`LowerHemicontinuous.exists_continuous_selection`) gives a continuous `σ : E / E₀ → E` with
  `q ∘ σ = id`, the Bartle–Graves right inverse. Then `x ↦ (q x, x − σ (q x))` is a homeomorphism
  `E ≃ₜ (E / E₀) × E₀ ≃ₜ (ℕ → ℝ) × E₀ ≃ₜ ℓ² × E₀` (HilbertCubeAndZSets §4.2), and
  `ℓ² × E₀ ≃ₜ ℓ²` by §3.1 because `E₀` is a Polish AR;
- the Anderson–Kadec theorem, from the two previous targets;
- **convex sets**: every closed convex subset of a separable Fréchet space that is not locally
  compact is homeomorphic to `ℓ²` (Dobrowolski and Toruńczyk, *Separable complete ANR's admitting
  a group structure are Hilbert manifolds*, statement (b) of the abstract).

Corollaries, each a target: every separable infinite-dimensional Banach space is homeomorphic to
`ℓ²`; `C([0, 1], ℝ)`, `ℓᵖ` and `Lᵖ([0, 1])` for `1 ≤ p < ∞`, and `c₀` are homeomorphic to `ℓ²`;
the space `C(ℝ, ℝ)` with the compact-open topology is homeomorphic to `ℓ²`; every separable
infinite-dimensional Banach manifold that is metrizable is an `ℓ²`-manifold.

*Needs:* §§3.1, 4.1, 4.3; HilbertCubeAndZSets §4.2; AbsoluteRetractsAndExtensors §1.2; Mathlib
`LocallyConvexSpace`, `PolishSpace`, `QuotientAddGroup.isOpenMap_coe`,
`isOpenMap_iff_lowerHemicontinuous`, `LowerHemicontinuous.exists_continuous_selection`.

**Checks.**

- For `E = ℕ → ℝ` the theorem is HilbertCubeAndZSets §4.2.
- `ℝⁿ` is a separable Fréchet space that is locally compact; it fails the discrete approximation
  property and is not homeomorphic to `ℓ²`.
- `ℓ^∞` is a Banach space that is not separable and is not homeomorphic to `ℓ²`.
- The closed unit ball of `ℓ²` is a closed convex set that is not locally compact, and it is
  homeomorphic to `ℓ²` by the target on convex sets. The convex model of `Q` in `ℓ²` is closed,
  convex and compact, and is not.

### 5.2 Infinite products

Prove (Toruńczyk, *Characterizing Hilbert space topology*, Theorem 5.1 (a); Sakai, *Topology of
Infinite-Dimensional Manifolds*, §3.5): if `X n`, `n : ℕ`, are Polish absolute retracts and
`X n` is not compact for infinitely many `n`, then `∀ n, X n` with the product topology is
homeomorphic to `ℓ²` (`nonempty_homeomorph_pi_l2`).

Route (Toruńczyk, proof of Theorem 5.1 and the Lemma before it). The product `X` is a Polish AR
(AbsoluteRetractsAndExtensors §1.4).

- **The Lemma.** If every `X n` contains a closed subset homeomorphic to `ℓ²`, then `X ≃ₜ ℓ²`.
  Choose closed embeddings `φ n` of a given Polish space `Y` into `X n` (every Polish space is
  homeomorphic to a closed subset of `ℓ²`, §3.1) and, by contractibility of the ARs `X n`, maps
  `c n : X n × X n × [0, ∞) → X n` with `c n (a, b, t) = a` for `t ≤ 1` and `= b` for `t ≥ 2`. For
  `f : Y → X` and `α : X → (0, 1)` put
  `g y n = c n (f y n, φ n y, 2ⁿ * α (f y))`. With the metric `max n, min (2⁻ⁿ) (d n)` on `X`,
  `g` is within `α ∘ f` of `f` and is a closed embedding. Applied to `Y = ℕ × Q` this gives the
  discrete approximation property, and §4.3 applies.
- **Closed rays.** If `A` and `B` are noncompact Polish ARs, then `A × B` contains a closed
  subset homeomorphic to `[0, ∞)` (Toruńczyk, proof of Theorem 5.1, p. 258, with a reference to
  Curtis and Vo-Thanh-Liem, *Infinite products which are homeomorphic to Hilbert space*).
- **Reduction.** Partition `ℕ` into infinitely many infinite sets, each containing infinitely many
  `n` with `X n` noncompact, and regroup the product accordingly. A product of two noncompact
  Polish ARs contains a closed copy of `[0, ∞)` (closed rays, above), so after a second
  regrouping each factor contains a closed copy of the countable power of
  `[0, ∞)`, in which every Polish space, in particular `ℓ²`, embeds as a closed subset through a
  sequence of partitions of unity. The Lemma concludes.

*Needs:* §§3.1, 4.3; AbsoluteRetractsAndExtensors §§1.3, 1.4.

**Checks.**

- With every `X n = ℝ` the statement is HilbertCubeAndZSets §4.2. With every `X n = [0, 1)` it
  gives `[0, 1)^ℕ ≅ ℓ²`.
- With every `X n = [0, 1]` the product is `Q`, which is compact; with `X 0 = ℝ` and
  `X n = [0, 1]` for `n ≥ 1` the product is `ℝ × Q`, which is locally compact. Infinitely many
  noncompact factors are needed.
- With every `X n = ℕ` the product is the space of irrationals, which is not an AR; the factors
  must be ARs.

### 5.3 Topological groups

Prove the **Dobrowolski–Toruńczyk theorem** (Dobrowolski and Toruńczyk, *Separable complete ANR's
admitting a group structure are Hilbert manifolds*): let `G` be a topological group whose
topology is Polish and which is an ANR. If `G` is not locally compact, then `G` is an
`ℓ²`-manifold (`nonempty_chartedSpace_l2_of_isTopologicalGroup`).

For a metrizable group `G`, fix a left-invariant metric `d` inducing its topology, which exists by
LocallyCompactGroupsAndGleasonYamabe §0.3 (Birkhoff–Kakutani, for Hausdorff first countable
groups); left translations are isometries for `d`. Targets, following Banakh and Repovš,
*Detecting Hilbert manifolds among isometrically homogeneous metric spaces*, §§4–5, whose
Corollary 2.3 (2) recovers the theorem:

- **two-sided completeness**: for a Polish group `G`, the metric
  `ρ (x, y) = d x y + d x⁻¹ y⁻¹` induces the topology of `G` and is complete. Route: inversion is
  an isometry of `ρ`, and the product `(x n * y n)` of two `ρ`-Cauchy sequences is `ρ`-Cauchy.
  Left invariance gives
  `d (x n * y n) (x m * y m) ≤ d (y n) (y m) + d ((y m)⁻¹ * ((x m)⁻¹ * x n) * y m) 1`,
  where `d ((x m)⁻¹ * x n) 1 = d (x n) (x m)`, and the conjugations `a ↦ (y m)⁻¹ * a * y m` are
  equicontinuous at `1` because the set of the `y m` is totally bounded for `d`; the same bound
  for `(y n)⁻¹ * (x n)⁻¹` handles the inverses. So multiplication and inversion extend
  continuously to the completion `Ĝ` of `(G, ρ)` (`UniformSpace.Completion`,
  `IsDenseInducing.continuous_extend`) and make it a topological group with `G` a dense subgroup
  (Raikov). Being completely metrizable, `G` is a `G_δ` in `Ĝ`; a coset `g * G` with `g ∉ G`
  would be a second dense `G_δ` subset of `Ĝ` disjoint from `G`, which the Baire category theorem
  excludes, so `G = Ĝ` (Banakh and Repovš, proof of Corollary 2.2, where both facts are used);
- **no small ball is totally bounded**: if a Polish group `G` has a neighbourhood of the identity
  that is totally bounded for `d`, then `G` is locally compact. Route: some closed ball `W` about
  `1` is then totally bounded; `W` is symmetric, since `d 1 g⁻¹ = d g 1`, so every sequence in
  `W` has a subsequence `(g n)` with `(g n)` and `(g n⁻¹)` both `d`-Cauchy, that is, a
  `ρ`-Cauchy subsequence, which converges in `W` by two-sided completeness; so `W` is a compact
  neighbourhood of `1`. So every ball `B (1, r)` of a Polish group that is not locally compact
  contains an infinite set whose points are pairwise at distance at least some `δ > 0`;
- **separated cubes** (Banakh and Repovš, Lemma 5.1 with `κ = ω`, for the group acting on itself
  by left translations): let `G` be a Polish ANR group that is not locally compact. For every
  `ε > 0` there is `δ > 0` such that for every finite `A ⊆ G` and every `f : Iⁿ → G` there is
  `g : Iⁿ → G`, joined to `f` by a homotopy with tracks of diameter at most `ε`, with
  `dist (g p) a ≥ δ` for all `p` and all `a ∈ A`. Route: choose `δ₁ > 0` such that every point of
  `B (1, δ₁)` is joined to `1` by a path of diameter less than `ε` (local path connectedness of
  the ANR `G`), an infinite `3δ`-separated set `S ⊆ B (1, δ₁)` by the previous target, and put
  `g p = f p * s` for a suitable `s ∈ S`. Since `d (f p * s) a = d s ((f p)⁻¹ * a)`, a point
  `s` fails for `a ∈ A` only if it lies within `δ` of the compact set `(range f)⁻¹ * {a}`, and only
  finitely many points of the `3δ`-separated set `S` do; so some `s ∈ S` works for all `a ∈ A` at
  once, and a path of diameter less than `ε` from `1` to `s` gives the homotopy;
- **separated implies discrete** (Banakh and Repovš, Lemmas 4.5 and 4.4, proved by Banakh and
  Zarichnyi, *Topological groups and convex sets homeomorphic to non-separable Hilbert spaces*, the
  second by the method of Lemma 1 of Dobrowolski and Toruńczyk): a metric space with the property
  of the previous target has, for every `ε > 0` a `δ > 0` such that every sequence of maps
  `f n : Iⁿ → X` is joined by homotopies with tracks of diameter at most `ε` to maps `g n` whose
  ranges are pairwise at distance at least `δ` (Lemma 4.5); and a metric space with this
  property has the discrete approximation property (Lemma 4.4);
- the theorem, by §4.2;
- **the group theorem for absolute retracts**: a Polish group that is an absolute retract and is
  not locally compact is homeomorphic to `ℓ²`, by §4.3.

State the last target also in the following form, which uses only Mathlib's vocabulary. Let `G`
be a group with a topology such that `[IsTopologicalGroup G]` and `[PolishSpace G]`. Suppose that
for every metrizable space `Z` and every closed embedding `e : G → Z` there is a continuous
`r : Z → G` with `r (e x) = x` for all `x`, and that `G` is not a `LocallyCompactSpace`. Then `G`
is homeomorphic to `lp (fun _ : ℕ => ℝ) 2` (`nonempty_homeomorph_lp_two_of_isTopologicalGroup`).

Corollaries, each a target.

- A separable completely metrizable real topological vector space of infinite dimension is
  homeomorphic to `ℓ²` if and only if it is an AR. For locally convex spaces this is §5.1.
- The group of increasing homeomorphisms of `[0, 1]` with the topology of uniform convergence is
  homeomorphic to `ℓ²`: it is a Polish group, it is a convex subset of `C([0, 1], ℝ)` and so an AR
  (AbsoluteRetractsAndExtensors §1.2), and it is not locally compact.

*Needs:* §§4.1, 4.2, 4.3; AbsoluteRetractsAndExtensors §§1.1, 1.2, 2.4;
LocallyCompactGroupsAndGleasonYamabe §0.3; Mathlib `IsTopologicalGroup`, `PolishSpace`,
`LocallyCompactSpace`, `UniformSpace.Completion`, `IsDenseInducing.continuous_extend`.

**Checks.**

- `ℝⁿ` and the circle are Polish ANR groups that are locally compact, and are not
  `ℓ²`-manifolds. The hypothesis of the theorem excludes them.
- `ℤ^ℕ` with the product topology is a Polish group that is not locally compact. It is totally
  disconnected, so it is not an ANR, and it is not an `ℓ²`-manifold.
- `ℝ^ℕ` under addition is a Polish AR group that is not locally compact, and the conclusion is
  HilbertCubeAndZSets §4.2.
- `S¹ × ℝ^ℕ` is a Polish ANR group that is not locally compact and not contractible; it is an
  `ℓ²`-manifold, homeomorphic to `S¹ × ℓ²`, and not homeomorphic to `ℓ²`.
- The rational numbers under addition form a separable metrizable group that is not locally
  compact and not Polish; they are not an ANR either.

## Scope and ownership

This roadmap owns:

- `ℓ²`-manifolds, their stability, Z-sets in them, unknotting and negligibility (Layer 1);
- the open embedding, triangulation and classification theorems (Layer 2);
- Toruńczyk's factor theorem (Layer 3);
- the discrete approximation property and Toruńczyk's characterisations of `ℓ²`-manifolds and of
  `ℓ²` (Layer 4);
- the Anderson–Kadec theorem, the product theorem and the Dobrowolski–Toruńczyk theorem for
  groups that are not locally compact (Layer 5).

The following belong elsewhere.

- Z-sets in general ANRs, the homeomorphism `ℓ² ≅ s` and the Hilbert cube belong to
  HilbertCubeAndZSets; Q-manifolds and the characterisation of `Q` belong to HilbertCubeManifolds.
- Bing's shrinking criterion and fine homotopy equivalences belong to
  CellLikeMapsAndNearHomeomorphisms; ANR theory and Dugundji's theorem belong to
  AbsoluteRetractsAndExtensors.
- Discrete families of sets and their basic properties belong to MetrizationTheorems §1.1, and
  left-invariant metrics on metrizable groups (Birkhoff–Kakutani) to
  LocallyCompactGroupsAndGleasonYamabe §0.3.
- Manifolds modelled on nonseparable Hilbert spaces `ℓ²(Γ)`, the characterisation of them, and the
  theorem that every Fréchet space is homeomorphic to a Hilbert space of the same weight are not
  part of this roadmap.
- The locally compact half of the Dobrowolski–Toruńczyk theorem, that a locally compact ANR group
  is a Lie group, is not part of this roadmap.
- Manifolds modelled on incomplete spaces such as `ℓ²_f` and `Σ`, absorbing sets in
  `ℓ²`-manifolds, and spaces of homeomorphisms and of maps as `ℓ²`-manifolds are not part of this
  roadmap.
- Smooth Hilbert manifolds, the diffeomorphism classification of them and Kuiper's theorem on the
  contractibility of the unitary group are not part of this roadmap.
- Whether a given completely metrizable topological vector space that is not locally convex is an
  AR is not addressed here (AbsoluteRetractsAndExtensors, Scope).

## Exact supplier contracts

### From Mathlib

- `Mathlib/Analysis/Normed/Lp/lpSpace.lean`: `lp`, with its normed space structure for `p = 2`.
- `Mathlib/Topology/MetricSpace/Polish.lean`: `PolishSpace`.
- `Mathlib/Geometry/Manifold/ChartedSpace.lean`: `ChartedSpace`.
- `Mathlib/Topology/Algebra/Group/Defs.lean`: `IsTopologicalGroup`.
- `Mathlib/Topology/Algebra/Module/LocallyConvex.lean`: `LocallyConvexSpace`.
- `Mathlib/Topology/Algebra/Group/Quotient.lean`: `QuotientAddGroup.isOpenMap_coe`, the quotient
  map by a subgroup is open.
- `Mathlib/Topology/Semicontinuity/Hemicontinuity.lean`: `isOpenMap_iff_lowerHemicontinuous`.
  `Mathlib/Topology/Semicontinuity/Michael.lean`: `LowerHemicontinuous.exists_continuous_selection`,
  Michael's selection theorem for a lower hemicontinuous map from a paracompact normal space to a
  Fréchet space with closed convex nonempty values; used for the Bartle–Graves step of §5.1.
- `Mathlib/Topology/UniformSpace/Completion.lean`: `UniformSpace.Completion`.
  `Mathlib/Topology/DenseEmbedding.lean`: `IsDenseInducing.continuous_extend`, the continuous
  extension of a map from a dense subspace; used for the two-sided completion of §5.3.
- Mathlib has no manifolds modelled on `ℓ²` in the topological category beyond `ChartedSpace`,
  and no theorem identifying a space with `ℓ²` up to homeomorphism other than through linear
  isometries.

### From TauCetiRoadmap.AbsoluteRetractsAndExtensors

- §1.1: ANR, AR. §1.2: Dugundji's theorem; convex subsets of metrizable locally convex spaces are
  ARs. §1.3: ARs are the contractible ANRs. §1.4: countable products of ARs.
- §§2.1–2.3: covers, homotopy extension, small homotopies. §2.4: ANRs are locally path
  connected. §3.1: manifolds modelled on an ANR.
  §3.3: nerves. §5.1: homotopy dense subsets.

### From TauCetiRoadmap.CellLikeMapsAndNearHomeomorphisms

- §1.1: near-homeomorphisms. §1.2: convergence of compositions. §1.3: Bing's criterion for
  completely metrizable spaces. §4.1: fine homotopy equivalences.

### From TauCetiRoadmap.HilbertCubeAndZSets

- §1.1: `Q`. §1.2: `s` and its reindexings. §§2.1, 2.2: Z-sets and strong Z-sets. §3.1: extension
  of homeomorphisms between compact subsets of `s`. §4.1: cap sets. §4.2: `ℓ² ≅ s` and its
  consequences for compact subsets of `ℓ²`.

### From TauCetiRoadmap.AlgebraicTopology

- §8.11: simplicial complexes and their metric realizations, used in Layer 2.

### From TauCetiRoadmap.MetrizationTheorems

- §1.1: discrete families of sets, used here for families indexed by `ℕ`: a discrete family is
  locally finite, its members are pairwise disjoint and their closures form a discrete family.
  Used in the Conventions and §4.1.

### From TauCetiRoadmap.LocallyCompactGroupsAndGleasonYamabe

- §0.3: a Hausdorff first countable topological group, in particular a metrizable one, has a
  left-invariant metric inducing its topology. Used in §5.3.

## References

- R. D. Anderson, *Hilbert space is homeomorphic to the countable infinite product of lines*,
  Bull. Amer. Math. Soc. 72 (1966), 515–519.
- R. D. Anderson, *On topological infinite deficiency*, Michigan Math. J. 14 (1967), 365–383.
- R. D. Anderson and J. D. McCharen, *On extending homeomorphisms to Fréchet manifolds*, Proc.
  Amer. Math. Soc. 25 (1970), 283–289.
- R. D. Anderson and R. Schori, *Factors of infinite-dimensional manifolds*, Trans. Amer. Math.
  Soc. 142 (1969), 315–330.
- T. Banakh and D. Repovš, *Detecting Hilbert manifolds among isometrically homogeneous metric
  spaces*, arXiv:0908.4205. The proof of Corollary 2.2, Corollary 2.3, Lemmas 4.4, 4.5 and 5.1.
- T. Banakh and I. Zarichnyi, *Topological groups and convex sets homeomorphic to non-separable
  Hilbert spaces*, Cent. Eur. J. Math. 6 (2008), 77–86.
- C. Bessaga and A. Pełczyński, *Selected Topics in Infinite-Dimensional Topology*, Monografie
  Matematyczne 58, PWN, Warsaw, 1975. Eidelheit's theorem, p. 184.
- W. H. Cutler, *Negligible subsets of infinite-dimensional Fréchet manifolds*, Proc. Amer. Math.
  Soc. 23 (1969), 668–675.
- T. A. Chapman, *Deficiency in infinite-dimensional manifolds*, General Topology and Appl. 1
  (1971), 263–272.
- D. W. Curtis and Vo-Thanh-Liem, *Infinite products which are homeomorphic to Hilbert space*,
  General Topology Appl. 10 (1979), 19–26.
- T. Dobrowolski and H. Toruńczyk, *Separable complete ANR's admitting a group structure are
  Hilbert manifolds*, Topology Appl. 12 (1981), 229–235.
- D. W. Henderson, *Infinite-dimensional manifolds are open subsets of Hilbert space*, Topology 9
  (1970), 25–33.
- D. W. Henderson, *Corrections and extensions of two papers about infinite-dimensional
  manifolds*, General Topology Appl. 1 (1971), 321–327.
- D. W. Henderson, *Z-sets in ANR's*, Trans. Amer. Math. Soc. 213 (1975), 205–216.
- D. W. Henderson and R. Schori, *Topological classification of infinite-dimensional manifolds by
  homotopy type*, Bull. Amer. Math. Soc. 76 (1970), 121–124. Theorems A–C and the quoted H5.
- M. I. Kadec, *A proof of the topological equivalence of all separable infinite-dimensional
  Banach spaces*, Funkcional. Anal. i Priložen. 1 (1967), 61–70.
- K. Sakai, *Topology of Infinite-Dimensional Manifolds*, Springer Monographs in Mathematics,
  Springer, 2020. §2.2 (Toruńczyk's factor theorem), §2.3 (stability), §2.4 (negligibility), §2.5
  (unknotting), §2.6 (classification), §2.9 (Z-sets and strong Z-sets in manifolds), §§3.1–3.3
  (universality and the discrete cells property), §3.4 (characterisation), §3.5 (Fréchet spaces
  and countable products of ARs).
- H. Toruńczyk, *Absolute retracts as factors of normed linear spaces*, Fund. Math. 86 (1974),
  53–67. Theorems 3.2 and 4.3, Corollary 3.4.
- H. Toruńczyk, *Concerning locally homotopy negligible sets and characterization of
  ℓ₂-manifolds*, Fund. Math. 101 (1978), 93–110. Proposition 5.1.
- H. Toruńczyk, *On CE-images of the Hilbert cube and characterization of Q-manifolds*, Fund.
  Math. 106 (1980), 31–40. §3, Sublemma.
- H. Toruńczyk, *Characterizing Hilbert space topology*, Fund. Math. 111 (1981), 247–262.
  Statement (i) of the introduction (p. 248), Proposition 2.1, Theorem 3.1, Corollary 3.2,
  Theorem 4.1 and Remark 4.2, Theorem 5.1 and its proof (p. 258), and the Appendix to §6.
- H. Toruńczyk, *A correction of two papers concerning Hilbert manifolds*, Fund. Math. 125 (1985),
  89–93. §A (Z-sets and strong Z-sets), Theorem B1 and its proof, Remark B2, §C (corrections to
  Proposition 2.1 and Theorem 3.1 of the 1981 paper).
