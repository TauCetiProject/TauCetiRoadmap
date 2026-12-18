# Roadmap: cell-like maps and near-homeomorphisms

**Summary.** A continuous map `f : X → Y` is a *near-homeomorphism* when it can be approximated by
homeomorphisms as closely as any open cover of `Y` prescribes. A compact metrizable space is
*cell-like* when every map from it to an absolute neighbourhood retract is null-homotopic, and a
*cell-like map* is a proper surjection all of whose fibres are cell-like. This roadmap builds the
theory that decides when a map with large fibres is nevertheless a limit of homeomorphisms: the
convergence of infinite compositions of homeomorphisms, Bing's shrinking criterion, inverse limits,
perfect maps as upper semicontinuous decompositions, cell-like compacta and maps, and fine homotopy
equivalences.

The headline theorems are these.

- **Convergence of infinite compositions.** On a completely metrizable space, a sequence of
  homeomorphisms each of which is close enough to the identity, in a sense depending only on the
  earlier terms, has left products converging to a homeomorphism.
- **Bing's shrinking criterion.** A continuous map `f` with dense range from a completely
  metrizable space `X` to a completely metrizable space `Y` is a near-homeomorphism if and only if,
  for all open covers `𝒰` of `Y` and `𝒱` of `X`, there is a homeomorphism `h` of `X` such that
  `f ∘ h` is `𝒰`-close to `f` and the preimages under `f ∘ h` of the members of some open cover of
  `Y` lie in members of `𝒱`. For a closed map `f` the last condition says that each fibre of
  `f ∘ h` lies in a member of `𝒱`, and for compact metric spaces it says that `f ∘ h` is within `ε`
  of `f` and has fibres of diameter less than `ε`.
- **Brown's theorem.** The inverse limit of a sequence of compact metrizable spaces whose bonding
  maps are near-homeomorphisms is homeomorphic to each of them, through projections that are
  near-homeomorphisms.
- **Perfect images.** The image of a metrizable space under a closed continuous map with compact
  fibres is metrizable, and is completely metrizable when the source is (Hanai, Morita, Stone).
- **Cell-like maps are fine homotopy equivalences.** A proper surjection between ANRs is cell-like
  if and only if it is a fine homotopy equivalence, and if and only if its restriction over every
  open subset of the target is a homotopy equivalence (Haver, Lacher, Toruńczyk). If a proper
  surjection from an ANR onto a metrizable space is a fine homotopy equivalence, the target is an
  ANR.

The AbsoluteRetractsAndExtensors roadmap supplies ANRs and the closeness and homotopies controlled
by open covers in which every statement here is phrased. The FourManifolds roadmap owns the
decomposition space API and Bing's criterion for locally compact metrizable spaces with their
relative forms; the criterion proved here, for completely metrizable spaces with control by open
covers, specialises to it. The HilbertCubeAndZSets, HilbertCubeManifolds and HilbertSpaceManifolds
roadmaps use the convergence criterion to build homeomorphisms of the Hilbert cube and of Hilbert
space, and the shrinking criterion and the fine homotopy equivalence theorem to prove Toruńczyk's
approximation theorems.

Layer 1 treats near-homeomorphisms, convergence of compositions, Bing's criterion and inverse
limits. Layer 2 treats perfect maps and upper semicontinuous decompositions. Layer 3 treats
cell-like compacta and cell-like maps. Layer 4 treats fine homotopy equivalences and the theorem
that cell-like maps between ANRs are fine homotopy equivalences, with the mapping cylinder lemmas.

## Conventions

- **Spaces and maps.** Spaces are metrizable unless stated otherwise; maps are continuous.
  Completely metrizable is Mathlib's `TopologicalSpace.IsCompletelyMetrizableSpace`.
- **Covers and control.** Open covers, refinement, star-refinement, `𝒰`-closeness and
  `𝒰`-homotopies are those of AbsoluteRetractsAndExtensors §2.1. For a map `f : X → Y` and a cover
  `𝒰` of `Y`, `f⁻¹𝒰` is the cover `{f ⁻¹' U | U ∈ 𝒰}` of `X`.
- **ANRs.** ANR and AR are as in AbsoluteRetractsAndExtensors (Conventions and §1.1).
- **Homeomorphisms.** A homeomorphism is Mathlib's `X ≃ₜ Y`; products of homeomorphisms of `X`
  are compositions, `(h * k) x = h (k x)`. The *left products* of a sequence `h 0, h 1, …` are
  `f n = h n ∘ ⋯ ∘ h 1 ∘ h 0`.
- **Proper maps.** A *proper* map is Mathlib's
  [`IsProperMap`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Topology/Maps/Proper/Basic.html#IsProperMap):
  continuous and universally closed, equivalently (Mathlib's
  `isProperMap_iff_isClosedMap_and_compact_fibers`) continuous, closed and with compact fibres. In
  the literature on metrizable spaces these are the *perfect* maps; for locally compact Hausdorff
  targets they are the maps for which preimages of compact sets are compact.
- **Decompositions.** A decomposition of `X` is a `Setoid X`; its elements are the equivalence
  classes and its decomposition space is `Quotient s` with the quotient topology. It is *upper
  semicontinuous with compact elements* when the quotient map is proper.
- **Inverse limits.** The inverse limit of spaces `X n` with bonding maps `p n : X (n + 1) → X n`
  is the subspace `{x : ∀ n, X n | ∀ n, p n (x (n + 1)) = x n}` of the product.
- **Mapping cylinders.** The mapping cylinder of `f : C(X, Y)` is Tau Ceti's
  `TauCeti.MappingCylinder f`, in which `(1, x)` is identified with `f x`; its collapse to `Y` is
  `TauCeti.MappingCylinder.proj f`.
- **Homes.** `TauCeti/Topology/NearHomeomorph/` for Layer 1,
  `TauCeti/Topology/Maps/Proper/Metrizable.lean` and `TauCeti/Topology/Decomposition/` for Layer 2,
  `TauCeti/Topology/CellLike/` for Layers 3 and 4.

## Layer 1: near-homeomorphisms and Bing's shrinking criterion

### 1.1 Near-homeomorphisms

A map `f : C(X, Y)` is a *near-homeomorphism* when for every open cover `𝒰` of `Y` there is a
homeomorphism `h : X ≃ₜ Y` that is `𝒰`-close to `f`. Prove the API.

- A homeomorphism is a near-homeomorphism. If `f` is a near-homeomorphism and `a : X' ≃ₜ X`,
  `b : Y ≃ₜ Y'`, then `b ∘ f ∘ a` is a near-homeomorphism.
- The composite of two near-homeomorphisms between metrizable spaces is a near-homeomorphism.
- The image of a near-homeomorphism is dense.
- **Compact case.** For compact metric spaces `X`, `Y`, a map `f` is a near-homeomorphism if and
  only if for every `ε > 0` there is a homeomorphism `h` with `dist (h x) (f x) < ε` for all `x`,
  that is, if and only if `f` lies in the closure of the set of homeomorphisms in `C(X, Y)` with
  its uniform metric. In this case `f` is surjective.
- For compact metrizable spaces, a product of two near-homeomorphisms is a near-homeomorphism, and
  a countable product of near-homeomorphisms is a near-homeomorphism between the countable
  products.
- If a near-homeomorphism `f : X → Y` exists then `X` and `Y` are homeomorphic.

*Needs:* Mathlib `Homeomorph`, `ContinuousMap.instMetricSpace` for the uniform metric on `C(X, Y)`
with `X` compact; AbsoluteRetractsAndExtensors §2.1.

**Checks.**

- The map `[0, 1] → [0, 1]` that is `0` on `[0, 1/2]` and `2x − 1` on `[1/2, 1]` is a
  near-homeomorphism: it is the uniform limit of the piecewise linear homeomorphisms with slope
  `δ` on `[0, 1/2]`. It is not injective.
- The fold `x ↦ |2x − 1|` of `[0, 1]` is surjective and not a near-homeomorphism: a homeomorphism
  of `[0, 1]` is monotone, and the fold is at uniform distance at least `1/2` from every monotone
  map.
- The constant map of the circle onto a point of the circle is not a near-homeomorphism, and the
  map of the circle that collapses a closed arc to a point is one.

### 1.2 Convergence of infinite compositions of homeomorphisms

Prove the **inductive convergence criterion** in two forms.

- **Compact form.** Let `X` be a compact metric space. There is a function assigning to each
  finite list `(h 0, …, h (n − 1))` of homeomorphisms of `X` a number
  `ε (h 0, …, h (n − 1)) > 0` such that for every sequence of homeomorphisms `h n` of `X` with
  `dist (h n x) x < ε (h 0, …, h (n − 1))` for all `n` and `x`, the left products
  `f n = h n ∘ ⋯ ∘ h 0` converge uniformly to a homeomorphism of `X`. One admissible choice is
  `ε = min (2⁻ⁿ, 3⁻ⁿ · m)`, where `m` is the minimum over `k < n` of
  `inf {dist (f k x) (f k y) | dist x y ≥ 1/n}` (van Mill, *Infinite-Dimensional Topology*,
  Chapter 6, section "Constructing New Homeomorphisms from Old").
- **Complete form.** Let `X` be a completely metrizable space and `𝒲` an open cover of `X`. There
  is a function assigning to each finite list of homeomorphisms of `X` an open cover
  `𝒞 (h 0, …, h (n − 1))` of `X` such that for every sequence of homeomorphisms with `h n`
  `𝒞 (h 0, …, h (n − 1))`-close to the identity for all `n`, the left products converge pointwise
  to a homeomorphism `f` of `X`, the convergence is uniform on a neighbourhood of each point for a
  fixed compatible complete metric, the inverses of the left products converge pointwise to the
  inverse of `f`, and `f` is `𝒲`-close to the identity.
- **Supports.** In both forms, if every `h n` is the identity on a closed set `A`, so is the limit.
  If the sets `{x | h n x ≠ x}` form a locally finite family, and so do the sets
  `f (n − 1) ⁻¹' {x | h n x ≠ x}` for `n ≥ 1`, then the left products and their inverses are
  eventually constant near each point and their limit is a homeomorphism of `X`, with no smallness
  condition on the `h n`. Both families are locally finite when the sets `{x | h n x ≠ x}` are
  pairwise disjoint and form a locally finite family.

*Needs:* Mathlib `Homeomorph`, `TopologicalSpace.IsCompletelyMetrizableSpace`, `LocallyFinite`;
AbsoluteRetractsAndExtensors §2.1.

**Checks.**

- On `[0, 1]`, the homeomorphisms `h n x = x ^ 2` do not satisfy the smallness condition, and
  their left products converge pointwise to the indicator of `{1}`, which is not continuous.
- Summable displacements are not sufficient. On `[0, 1]` put `a n = 2⁻ⁿ⁻¹` and let `h n` be the
  piecewise linear homeomorphism fixing `0` and `1` and mapping `a n` to `a (n + 1)`. Then
  `dist (h n x) x ≤ 2⁻ⁿ⁻²` for all `x`, the left product `h n ∘ ⋯ ∘ h 0` maps `[0, 1/2]` onto
  `[0, a (n + 1)]`, and the left products converge uniformly to a map that collapses `[0, 1/2]` to
  `0`. So the bound `ε` must depend on the earlier terms.
- Locally finite supports alone are not sufficient. On `ℝ` let `h n` be the piecewise linear
  homeomorphism that is the identity outside `(n, n + 2)` and maps `n + 1/2` to `n + 3/2`. The
  sets `{x | h n x ≠ x} = (n, n + 2)` form a locally finite family, but the left products send
  `1/2` to `n + 3/2`, so they do not converge at `1/2`: the point `1/2` lies in every set
  `f (n − 1) ⁻¹' (n, n + 2)`, since `f (n − 1)` sends it to `n + 1/2`.

### 1.3 Bing's shrinking criterion

Let `X` and `Y` be completely metrizable and `f : C(X, Y)` with dense range. Prove (Toruńczyk,
*Characterizing Hilbert space topology*, Theorem 1.5 and Remark 1.6; Toruńczyk, *A correction of
two papers concerning Hilbert manifolds*, Appendix, Proposition, case (1)):

- **The criterion.** The following are equivalent.
  1. `f` is a near-homeomorphism.
  2. For every open cover `𝒰` of `Y` and every open cover `𝒱` of `X` there are a homeomorphism
     `h : X ≃ₜ X` and an open cover `𝒲` of `Y` such that `f ∘ h` is `𝒰`-close to `f` and for every
     `W ∈ 𝒲` the set `(f ∘ h) ⁻¹' W` is contained in a member of `𝒱`.
- **Closed maps** (Remark 1.6 of the first paper). If `f` is a closed map, statement 2 is
  equivalent to: for all open covers `𝒰` of
  `Y` and `𝒱` of `X` there is a homeomorphism `h : X ≃ₜ X` such that `f ∘ h` is `𝒰`-close to `f`
  and every fibre `(f ∘ h) ⁻¹' {y}` is contained in a member of `𝒱`.
- **The inverse form.** For a homeomorphism `h` of `X` and an open cover `𝒰` of `Y`, `f ∘ h` is
  `𝒰`-close to `f` if and only if `f ∘ h.symm` is; so the criterion may be stated with the sets
  `h '' (f ⁻¹' {y})` contained in members of `𝒱`, the form in which a decomposition is *shrunk*.
- **Compact metric form.** If `X` and `Y` are compact metric spaces, `f` is a near-homeomorphism
  if and only if for every `ε > 0` there is a homeomorphism `h` of `X` with
  `dist (f (h x)) (f x) < ε` for all `x` and `Metric.diam ((f ∘ h) ⁻¹' {y}) < ε` for all `y`.

Route for 2 ⇒ 1 (Toruńczyk, *A correction of two papers concerning Hilbert manifolds*, Appendix,
Proposition, case (1)). The approximating homeomorphism is a limit, obtained as in §1.2. Using
statement 2 once for each `n`, with covers chosen after the earlier steps, one builds homeomorphisms
`u n` of `X` that converge for a complete metric on `X`, that carry the preimages under `f` of the
members of finer and finer open covers of `Y` onto sets whose diameters tend to zero, and for which
the maps `f ∘ (u n)⁻¹` converge for a complete metric on `Y`. The limit of these maps is a
continuous `g : X → Y`. Completeness of `X` turns the shrinking sets into a continuous map
`Y → X`, which is inverse to `g` because `f` has dense range. Keeping every step small for a
positive continuous function attached to `𝒰` (AbsoluteRetractsAndExtensors §2.1, comparison with
metrics) keeps `g` `𝒰`-close to `f`. For 1 ⇒ 2 take `h = g₂⁻¹ ∘ g₁` for homeomorphisms
`g₁, g₂ : X ≃ₜ Y` approximating `f`, the second much more closely than the first. (Toruńczyk's
Theorem 1.5 proves the same equivalence through the Baire property of `C(X, Y)` with the
limitation topology; Sakai, *Topology of Infinite-Dimensional Manifolds*, §2.7, treats the
criterion in book form.)

*Needs:* §§1.1, 1.2; AbsoluteRetractsAndExtensors §2.1; Mathlib `IsClosedMap`, `Metric.diam`.

**Checks.**

- Let `q : [0, 2] → [0, 1]` be `0` on `[0, 1]` and `x − 1` on `[1, 2]`; it is a near-homeomorphism.
  For `0 < δ < 1` let `h` be the piecewise linear homeomorphism of `[0, 2]` mapping `[0, δ]` onto
  `[0, 1]`, `[δ, 1]` onto `[1, 1 + δ]` and `[1, 2]` onto `[1 + δ, 2]`. Then `q ∘ h` is `0` on
  `[0, δ]`, its other fibres are points, and `dist (q (h x)) (q x) ≤ δ` for all `x`: the compact
  metric form holds with `ε = 2δ`.
- Each of the two conditions alone is weaker than the criterion. For `q`, the identity has
  `q ∘ id` equal to `q` with a fibre of diameter `1`, and the homeomorphism mapping `[0, δ]` onto
  `[0, 1]` and `[δ, 2]` onto `[1, 2]` linearly has fibres of diameter at most `δ` while
  `q (h 1) = (1 − δ)/(2 − δ)` and `q 1 = 0`.
- The quotient of the 2-sphere collapsing a great circle to a point is a closed surjection onto a
  wedge of two spheres, which is not homeomorphic to the sphere; so the criterion fails for it,
  and no homeomorphism of the sphere shrinks the circle to small diameter while moving its
  complement little in the quotient.

### 1.4 Inverse limits of near-homeomorphisms

Prove **Brown's theorem**: let `X n`, `n : ℕ`, be compact metrizable spaces and
`p n : C(X (n + 1), X n)` near-homeomorphisms. Then each projection of the inverse limit to `X n`
is a near-homeomorphism; in particular the inverse limit is homeomorphic to `X 0` (Brown, *Some
applications of an approximation theorem for inverse limits*; van Mill, *Infinite-Dimensional
Topology*, Chapter 6, section "Inverse Limits").

Targets:

- the inverse limit of compact metrizable spaces is compact and metrizable, is nonempty when all
  `X n` are nonempty, and its projections are surjective when all bonding maps are;
- **Brown's approximation theorem**: for compact metric spaces `X n`, maps
  `p n : C(X (n + 1), X n)` and sets `K n ⊆ C(X (n + 1), X n)` with `p n` in the closure of `K n`
  for the uniform metric, there are `q n ∈ K n` such that the inverse limits of `(X n, p n)` and
  `(X n, q n)` are homeomorphic;
- Brown's theorem.

*Needs:* §§1.1, 1.2; Mathlib `CompactSpace`, `Pi.topologicalSpace`.

**Checks.**

- With all `X n` a point the inverse limit is a point. With `X n = [0, 1]` and every `p n` the
  first map of the Checks of §1.1, the inverse limit is an arc.
- With `X n` the circle and every `p n` the squaring map `z ↦ z²`, the inverse limit is the dyadic
  solenoid, which is not locally connected and not homeomorphic to the circle. The squaring map is
  a surjection with finite fibres and not a near-homeomorphism.

## Layer 2: perfect maps and upper semicontinuous decompositions

### 2.1 Perfect images of metrizable spaces

Let `f : X → Y` be a proper surjection, with `X` metrizable and `Y` a topological space. Prove:

- `f` is a quotient map, and `Y` is homeomorphic to the decomposition space of the decomposition
  of `X` into the fibres of `f`;
- **Hanai–Morita–Stone.** `Y` is metrizable (Stone, *Metrizability of decomposition spaces*);
- if `X` is completely metrizable, so is `Y`; if `X` is locally compact, so is `Y`;
- conversely, if `Y` is metrizable and `f : X → Y` is a proper map from a metrizable space, then
  `X` is completely metrizable when `Y` is;
- **upper semicontinuity.** For a `Setoid` on a metrizable space `X` with compact classes, the
  quotient map is proper if and only if it is closed, and if and only if for every class `g` and
  every open `U ⊇ g` there is an open `V` with `g ⊆ V ⊆ U` that is a union of classes.

The decomposition space API for locally compact metrizable spaces is FourManifolds §3.2's; the
statements here are about proper maps of arbitrary metrizable spaces and are consistent with it.

*Needs:* Mathlib `IsProperMap`, `isProperMap_iff_isClosedMap_and_compact_fibers`,
`Topology.IsQuotientMap`, `Setoid`, `TopologicalSpace.MetrizableSpace`,
`TopologicalSpace.IsCompletelyMetrizableSpace`.

**Checks.**

- Collapsing the closed set `ℕ ⊆ ℝ` to a point is a closed map with one noncompact fibre; the
  quotient is not first countable at the collapsed point, hence not metrizable. Compactness of the
  fibres is needed.
- Collapsing `[−1, 1] ⊆ ℝ` to a point is proper and the quotient is homeomorphic to `ℝ`.
- The decomposition of `ℝ²` whose nondegenerate elements are the vertical segments
  `{x} × [0, 1]` for `x > 0` has compact elements and is not upper semicontinuous: every union of
  elements that contains a neighbourhood of the one-point element `{(0, 1/2)}` contains whole
  segments `{x} × [0, 1]` with `x` small, so the open ball of radius `1/4` about `(0, 1/2)`
  contains no saturated neighbourhood of that element. Its quotient map is not closed.

### 2.2 Shrinkable decompositions

Let `X` be completely metrizable and `f : X → Y` a proper surjection onto a metrizable space. The
decomposition of `X` into the fibres of `f` is *shrinkable* when for all open covers `𝒰` of `Y` and
`𝒱` of `X` there is a homeomorphism `h : X ≃ₜ X` with `f ∘ h` `𝒰`-close to `f` and every set
`h '' (f ⁻¹' {y})` contained in a member of `𝒱`. Prove:

- the decomposition is shrinkable if and only if `f` is a near-homeomorphism (§1.3, closed maps
  and the inverse form, which applies because `Y` is completely metrizable by §2.1);
- **metric form.** For a compatible metric on `X`, shrinkability is equivalent to: for every open
  cover `𝒰` of `Y` and every continuous `ε : X → ℝ` with positive values there is a homeomorphism
  `h` with `f ∘ h` `𝒰`-close to `f` and `Metric.diam (h '' (f ⁻¹' {y})) < ε x` for every `y` and
  every `x ∈ h '' (f ⁻¹' {y})`. For locally compact `X` this is the shrinkability of FourManifolds
  §3.2 when its tolerance for the pieces in the source metric is, as here, a positive continuous
  function on `X`; read in that way, Bing's criterion there is the case of §1.3 in which `X` is
  locally compact;
- **a ball in Euclidean space.** For a closed ball or a compact convex set `B` in
  `EuclideanSpace ℝ (Fin n)`, the decomposition whose only nondegenerate element is `B` is
  shrinkable, by radial homeomorphisms supported in a neighbourhood of `B`; so the quotient
  `ℝⁿ / B` is homeomorphic to `ℝⁿ`. The radial shrinking inside an open set homeomorphic to
  `ℝⁿ` is Tau Ceti's `Topology.IsOpenEmbedding.exists_homeomorph_diam_image_lt`, and for a closed
  ball Tau Ceti's `TauCeti.isCellularSet_closedBall` and `TauCeti.IsCellularSet.exists_collapse`
  give a continuous surjection of `ℝⁿ` onto itself whose only fibre with more than one point is
  `B`.

*Needs:* §§1.3, 2.1; AbsoluteRetractsAndExtensors §2.1; FourManifolds §3.2; Tau Ceti
`Topology.IsOpenEmbedding.exists_homeomorph_diam_image_lt`, `TauCeti.isCellularSet_closedBall`,
`TauCeti.IsCellularSet.exists_collapse`.

**Checks.**

- The decomposition of `ℝ` with the single nondegenerate element `[−1, 1]` is shrinkable; the
  decomposition of the circle with a single nondegenerate element that is a closed arc is
  shrinkable.
- The decomposition of the 2-sphere whose only nondegenerate element is a great circle is not
  shrinkable (§1.3, Checks).
- The decomposition of the circle whose only nondegenerate element is a two-point set is not
  shrinkable: the quotient is a figure eight.

## Layer 3: cell-like compacta and cell-like maps

### 3.1 Cell-like compacta

A compact metrizable space `K` is *cell-like* when it is nonempty and every continuous map from
`K` to an ANR is null-homotopic. Prove the characterisations and the API.

- **Characterisation by neighbourhoods.** For a nonempty compact subset `K` of an ANR `M`, the
  following are equivalent: `K` is cell-like; for every open `U ⊇ K` the inclusion `K → U` is
  null-homotopic; for every open `U ⊇ K` there is an open `V` with `K ⊆ V ⊆ U` such that the
  inclusion `V → U` is null-homotopic (property `UV^∞`). In particular the last two properties do
  not depend on the embedding of `K` in an ANR.
- **Universe independence.** The definition quantifies over ANRs in the universe of `K`; by the
  previous item applied to a closed embedding of `K` in a convex subset of a normed space, the
  property then holds for maps into ANRs in every universe.
- Invariance under homeomorphism. A one-point space is cell-like. A compact metrizable
  contractible space is cell-like; in particular a compact AR is cell-like.
- A cell-like compactum is connected. A cell-like compactum that is an ANR is an AR.
- **Nested intersections.** The intersection of a decreasing sequence of cell-like compact subsets
  of a metrizable space is cell-like. In particular the intersection of a decreasing sequence of
  compact contractible subsets is cell-like.
- **Products.** A finite or countable product of cell-like compacta is cell-like.
- Every map from a cell-like compactum to an ANR extends over the cone on the compactum.

*Needs:* Mathlib `ContinuousMap.Nullhomotopic`, `CompactSpace`,
`TopologicalSpace.exists_embedding_l_infty`; AbsoluteRetractsAndExtensors §§1.1, 1.2, 1.3, 2.2;
AlgebraicTopology §8.11 (an open subset of an ANR is an ANR).

**Checks.**

- The closed topologist's sine curve, the closure in `ℝ²` of the graph of `sin (1/x)` on
  `(0, 1]`, is cell-like: it is the intersection of the compact contractible sets obtained by
  thickening the limit segment to the rectangles `[0, 1/n] × [−1, 1]` and adjoining the rest of the
  graph. It is not path connected, so it is not contractible: cell-like is strictly weaker than
  contractible.
- The Warsaw circle, obtained from the closed topologist's sine curve by joining its two ends with
  an arc, is path connected with all homotopy groups trivial, and is not cell-like: it separates
  the plane, and the map to the circle given by the argument around a point of a bounded
  complementary domain is not null-homotopic. So cell-like is not the vanishing of homotopy
  groups.
- The circle and the two-point space are not cell-like.

### 3.2 Cell-like maps

A map `f : C(X, Y)` between metrizable spaces is *cell-like* when it is proper, surjective, and
every fibre `f ⁻¹' {y}` is cell-like. Prove the API.

- A homeomorphism is cell-like. A cell-like map has connected fibres and is a quotient map.
- **Restriction.** If `f : X → Y` is cell-like and `B ⊆ Y` is any subset, the restriction
  `f ⁻¹' B → B` is cell-like.
- **Products.** The product `f × f' : X × X' → Y × Y'` of two cell-like maps is cell-like. For a
  cell-like compactum `K`, the projection `K × Y → Y` is cell-like; in particular the projection
  `Y × (ℕ → unitInterval) → Y` is cell-like.
- **Compact case.** A continuous surjection between compact metrizable spaces is cell-like as
  soon as its fibres are cell-like.
- **Pull-backs.** The pull-back of a cell-like map along any continuous map of metrizable spaces is
  cell-like.
- If `f : X → Y` is cell-like, then `Y` is connected, compact, locally compact, separable or
  completely metrizable exactly when `X` is (§2.1 for the transfer of local compactness and
  complete metrizability to `Y`; connectedness, compactness and separability pass to every
  continuous image).

*Needs:* §§2.1, 3.1; Mathlib `IsProperMap`, `IsProperMap.prodMap`,
`Function.Surjective.compactSpace`, `DenseRange.separableSpace`.

**Checks.**

- The projection of the closed topologist's sine curve to the first coordinate is a cell-like map
  onto `[0, 1]`; its fibre over `0` is a segment and its other fibres are points. The source is
  not locally connected and the target is an AR: a cell-like map need not be a homotopy
  equivalence when the source is not an ANR, since the source here is not path connected.
- The squaring map of the circle and the fold of `[0, 1]` are not cell-like: their fibres have two
  points.
- The projection `ℝ × ℝ → ℝ` has contractible fibres and is not cell-like: it is not proper.

## Layer 4: fine homotopy equivalences

### 4.1 Fine homotopy equivalences

A map `f : C(X, Y)` is a *fine homotopy equivalence* when for every open cover `𝒰` of `Y` there is
`g : C(Y, X)` such that `f ∘ g` is `𝒰`-homotopic to the identity of `Y` and `g ∘ f` is
`f⁻¹𝒰`-homotopic to the identity of `X`. Prove the API, for metrizable `X` and `Y`.

- A homeomorphism is a fine homotopy equivalence, and a fine homotopy equivalence is a homotopy
  equivalence.
- The composite of two fine homotopy equivalences is a fine homotopy equivalence.
- A near-homeomorphism between ANRs is a fine homotopy equivalence.
- **The target is an ANR.** If `f : X → Y` is a fine homotopy equivalence and `X` is an ANR, then
  `Y` is an ANR, by Hanner's domination theorem (AbsoluteRetractsAndExtensors §3.2).
- If `A ⊆ X` is homotopy dense (AbsoluteRetractsAndExtensors §5.1), the inclusion `A → X` is a
  fine homotopy equivalence.

*Needs:* AbsoluteRetractsAndExtensors §§2.1, 2.3, 3.2, 5.1; §1.1.

**Checks.**

- The constant map `[0, 1] → point` is a fine homotopy equivalence, and it is cell-like. The
  constant map `ℝ → point` is a fine homotopy equivalence and is not proper; properness is a
  separate hypothesis in §4.2.
- The projection `[0, 1] × S¹ → S¹` is a fine homotopy equivalence; the inclusion
  `S¹ → [0, 1] × S¹` at height `0` is a homotopy equivalence and not a fine one, since for a cover
  `𝒰` of the cylinder by small sets no map `g` back to the circle has `incl ∘ g` `𝒰`-close to the
  identity of the cylinder.

### 4.2 Cell-like maps between ANRs

Let `X` and `Y` be ANRs and `f : X → Y` a proper surjection. Prove that the following are
equivalent.

1. `f` is cell-like.
2. `f` is a fine homotopy equivalence.
3. For every open `V ⊆ Y` the restriction `f ⁻¹' V → V` is a homotopy equivalence.

(Haver, *Mappings between ANRs that are fine homotopy equivalences*, Theorem, for closed maps
with fibres having property `UV^∞` between separable ANRs; Toruńczyk, *Concerning locally homotopy
negligible sets and characterization of ℓ₂-manifolds*, 6.1 and 6.4, without separability; Lacher,
*Cell-like mappings and their generalizations*; Sakai, *Geometric Aspects of General Topology*,
§7.4, and *Topology of Infinite-Dimensional Manifolds*, §1.15; van Mill, *Infinite-Dimensional
Topology*, Chapter 7, section "Cell-Like Maps and Fine Homotopy Equivalences", for compact spaces.)

Route. 1 ⇒ 2: for an open cover `𝒰` of `Y`, dominate `Y` by the nerve `|K|` of a fine cover
(AbsoluteRetractsAndExtensors §3.3) and lift the map `|K| → Y` to `X` up to small error, skeleton
by skeleton: a map of the boundary of a simplex into the preimage of a small open set `V` extends
over the simplex into the preimage of a slightly larger open set, because each fibre has property
`UV^∞` in `X` (§3.1) and `f` is closed, so that every neighbourhood of a fibre contains the
preimage of a neighbourhood of the point. The resulting `g : Y → X` has `f ∘ g` close, hence
`𝒰`-homotopic, to the identity (AbsoluteRetractsAndExtensors §2.3), and the same lifting applied
to homotopies gives the homotopy from `g ∘ f` to the identity. 2 ⇒ 1: for a fibre `F` over `y`
and an open `U ⊇ F`, choose an open `V ∋ y` with `f ⁻¹' V ⊆ U` and a cover `𝒰` whose only members
containing `y` lie in `V`; the homotopy from the identity to `g ∘ f` contracts `F` inside `U`.
1 ⇒ 3 follows from 1 ⇒ 2 applied to the restriction (§3.2), and 3 ⇒ 1 from the local
contractibility of `Y`.

Consequences, each a target.

- The composite of two cell-like maps between ANRs is cell-like.
- If `f : X → Y` is a proper surjection that is a fine homotopy equivalence, `X` is an ANR and `Y`
  is metrizable, then `Y` is an ANR and `f` is cell-like (§4.1 and 2 ⇒ 1).
- A cell-like map between ANRs induces a bijection of path components and isomorphisms of all
  homotopy groups, and its restriction over each open subset of the target does too.
- A near-homeomorphism between ANRs that is proper and surjective is cell-like. In particular a
  near-homeomorphism between compact ANRs has cell-like fibres.
- For a cell-like map `f : X → Y` between ANRs and every open cover `𝒰` of `Y`: every map
  `φ : Z → Y` from a metrizable space lifts up to `𝒰`-homotopy, that is, there is `ψ : Z → X` with
  `f ∘ ψ` `𝒰`-homotopic to `φ`; and if `A ⊆ Z` is closed and `ψ₀ : A → X` satisfies
  `f ∘ ψ₀ = φ` on `A`, then `ψ` can be chosen to extend `ψ₀`.

*Needs:* §§3.1, 3.2, 4.1; AbsoluteRetractsAndExtensors §§2.2, 2.3, 2.4, 3.2, 3.3;
AlgebraicTopology §8.11 (an open subset of an ANR is an ANR).

**Checks.**

- The map `[0, 2] → [0, 1]` that collapses `[0, 1]` to `0` is cell-like between ARs, and its
  restriction over `(0, 1]` is a homeomorphism; over `[0, 1/2)` it is the map
  `[0, 3/2) → [0, 1/2)`, a homotopy equivalence of contractible spaces.
- The collapse of a great circle of the 2-sphere to a point has a fibre that is not cell-like, and
  it is not a homotopy equivalence: the wedge of two spheres has second homology of rank two.
- The projection of the closed topologist's sine curve to `[0, 1]` (§3.2, Checks) is cell-like
  and is not a homotopy equivalence. The hypothesis that the source is an ANR is needed.

### 4.3 Mapping cylinders

Let `X`, `Y` be compact metrizable and `f : C(X, Y)`. Prove:

- `TauCeti.MappingCylinder f` is compact and metrizable;
- the collapse `TauCeti.MappingCylinder.proj f` to `Y` is cell-like, whether or not `f` is
  surjective: its fibre over `y` is the cone on `f ⁻¹' {y}`, a point when that fibre is empty;
- if `f` is cell-like, the map `TauCeti.MappingCylinder f → Y × unitInterval` given by
  `(t, x) ↦ (f x, t)` on the cylinder and `y ↦ (y, 1)` on the base is cell-like: its fibres are
  the fibres of `f` at heights `t < 1` and points at height `1`;
- the inclusion `TauCeti.MappingCylinder.incl f` of `X` at height `0` followed by the collapse is
  `f`; if `X`, `Y` are ANRs, the collapse is a fine homotopy equivalence between compact ANRs, and
  so is the map of the previous item when `f` is cell-like (§4.2 and AbsoluteRetractsAndExtensors
  §3.4);
- the same four statements for locally compact, second countable `X`, `Y` and proper `f`, with
  "locally compact, second countable and metrizable" in place of "compact and metrizable".

*Needs:* §§2.1, 3.1, 3.2, 4.2; Tau Ceti `TauCeti.MappingCylinder`; AbsoluteRetractsAndExtensors
§3.4.

**Checks.**

- For `f` the identity of `Y` the mapping cylinder is `Y × unitInterval`, the collapse is the
  projection, and the map of the third item is the identity.
- For `f : X → point` the mapping cylinder is the cone on `X` and the collapse is the constant
  map, cell-like because the cone is contractible. For `X` the two-point space `f` is not
  cell-like, and the map of the third item, from the cone, which is an arc, onto `unitInterval`,
  has two-point fibres over every `t < 1`.

## Scope and ownership

This roadmap owns:

- near-homeomorphisms, the inductive convergence criterion for compositions of homeomorphisms, and
  Bing's shrinking criterion for completely metrizable spaces with control by open covers, with
  its closed and compact forms (§§1.1–1.3);
- Brown's theorem on inverse limits of near-homeomorphisms (§1.4);
- the Hanai–Morita–Stone theorem and the correspondence between proper surjections and upper
  semicontinuous decompositions for arbitrary metrizable spaces, and shrinkable decompositions of
  completely metrizable spaces (Layer 2);
- cell-like compacta, property `UV^∞`, cell-like maps (Layer 3);
- fine homotopy equivalences, the equivalence of cell-like maps and fine homotopy equivalences
  between ANRs, and the mapping cylinder lemmas (Layer 4).

The following belong elsewhere.

- The decomposition space API and Bing's criterion for locally compact metrizable spaces, with
  their countable, locally finite and relative forms and the compatible inverse limits of
  controlled shrinking maps, belong to FourManifolds §3.2. §2.2 here proves that, with the
  tolerance in the source metric a positive continuous function, the criterion of §1.3 specialises
  to that one. Gropes, Casson handles, Bing and Whitehead doubles, mixed Bing–Whitehead
  decompositions, the ball-to-ball theorem and every other shrinking argument specific to
  manifolds of a given dimension are not part of this roadmap.
- Cellular subsets of manifolds and the shrinking of cellular decompositions in the proof of the
  generalized Schoenflies theorem belong to GeometricTopology §2.2.
- ANRs, control by covers, Hanner's theorems and homotopy dense subsets belong to
  AbsoluteRetractsAndExtensors.
- The transfer of separability, σ-compactness and compactness to the image of a continuous
  surjection is already in Mathlib, and that of second countability to the image of a proper
  surjection is already in Tau Ceti (supplier contracts below); §2.1 states only the transfers of
  metrizability, complete metrizability and local compactness.
- The theorem that a cell-like map from a Hilbert cube manifold onto an ANR with the disjoint
  cells property is a near-homeomorphism belongs to HilbertCubeManifolds, and its analogue for
  Hilbert space manifolds to HilbertSpaceManifolds. The cell-like approximation theorems for
  finite-dimensional manifolds (Armentrout, Siebenmann, Quinn, Edwards) are not part of this
  roadmap.
- Shape theory beyond trivial shape, hereditary shape equivalences, cell-like maps that raise
  dimension, and the question of when the image of an ANR under a cell-like map is an ANR without
  assuming that the map is a fine homotopy equivalence are not part of this roadmap. There is a
  cell-like map from a compact metrizable space onto the Hilbert cube that is not a shape
  equivalence (Taylor; Sakai, *Geometric Aspects*, §7.7).

## Exact supplier contracts

### From Mathlib

- `Mathlib/Topology/Homeomorph/Defs.lean`: `Homeomorph`.
- `Mathlib/Topology/Maps/Proper/Basic.lean`: `IsProperMap`, `IsProperMap.isClosedMap`,
  `isProperMap_iff_isClosedMap_and_compact_fibers`, `IsProperMap.prodMap`.
- `Mathlib/Topology/Homotopy/Contractible.lean`: `ContinuousMap.Nullhomotopic`,
  `ContractibleSpace`. `Mathlib/Topology/Homotopy/Equiv.lean`: `ContinuousMap.HomotopyEquiv`.
- `Mathlib/Topology/Metrizable/CompletelyMetrizable.lean`:
  `TopologicalSpace.IsCompletelyMetrizableSpace`.
- `Mathlib/Topology/Metrizable/Urysohn.lean`: `TopologicalSpace.exists_embedding_l_infty`.
- `Mathlib/Topology/Bases.lean`: `DenseRange.separableSpace`.
  `Mathlib/Topology/Compactness/Compact.lean`: `Function.Surjective.compactSpace`.
  `Mathlib/Topology/Compactness/SigmaCompact.lean`: `IsSigmaCompact.image`. These carry
  separability, compactness and σ-compactness to continuous images.
- Mathlib has no near-homeomorphisms, no shrinking criterion, no theorem on the metrizability of
  perfect images, and no cell-like sets.

### From Tau Ceti

All paths are relative to the Tau Ceti repository.

- `TauCeti/Topology/Homotopy/MappingCylinder.lean`: `TauCeti.MappingCylinder`,
  `TauCeti.MappingCylinder.mkCyl`, `mkBase`, `incl`, `proj`, `lift`.
- `TauCeti/Topology/Maps/Proper/SecondCountable.lean`: `IsProperMap.secondCountableTopology`, a
  proper surjection carries second countability to its target.
- `TauCeti/Topology/Homeomorph/Shrink.lean`:
  `Topology.IsOpenEmbedding.exists_homeomorph_diam_image_lt`, the shrinking of a compact subset of
  an open embedded copy of a finite-dimensional real normed space by a homeomorphism fixing every
  point outside that copy; used in §2.2.
- `TauCeti/Topology/CellularSet/Basic.lean`: `TauCeti.IsCellularSet`,
  `TauCeti.isCellularSet_closedBall`, `TauCeti.IsCellularSet.exists_collapse`, the collapse of a
  cellular subset of a metric manifold by a continuous surjection onto itself; used in §2.2.
- `TauCeti/Topology/Stratification/CellLike.lean` and `TauCeti/Topology/ImplicitAtlas/CellLike/`
  use "cell-like" for stratifications in the sense of Pardon; that notion is unrelated and is not
  used here.

### From TauCetiRoadmap.AbsoluteRetractsAndExtensors

- Conventions and §1.1: ANR, AR. §1.2: `ℕ → unitInterval` is an AR. §1.3: ARs are the contractible
  ANRs.
- §2.1: covers, star-refinements, `𝒰`-closeness and `𝒰`-homotopies, with the comparison with
  metrics. §2.2: homotopy extension with control. §2.3: small homotopies. §2.4: local
  contractibility of ANRs.
- §3.2: Hanner's domination theorem. §3.3: controlled domination by nerves. §3.4: mapping
  cylinders of maps between ANRs are ANRs.
- §5.1: homotopy dense subsets.

### From TauCetiRoadmap.FourManifolds

- §3.2: the decomposition-space API, shrinkability and Bing's criterion for locally compact
  metrizable spaces. §2.2 uses its shrinkability, with the tolerance in the source metric a
  positive continuous function, in comparing it with the shrinkability defined here.

### From TauCetiRoadmap.AlgebraicTopology

- §8.11: metric ANRs; an open subset of an ANR is an ANR, used in §§3.1 and 4.2.

## References

- M. Brown, *Some applications of an approximation theorem for inverse limits*, Proc. Amer. Math.
  Soc. 11 (1960), 478–483.
- R. D. Edwards, *The topology of manifolds and cell-like maps*, Proceedings of the International
  Congress of Mathematicians (Helsinki, 1978), 111–127.
- W. E. Haver, *Mappings between ANRs that are fine homotopy equivalences*, Pacific J. Math. 58
  (1975), 457–461.
- R. C. Lacher, *Cell-like mappings and their generalizations*, Bull. Amer. Math. Soc. 83 (1977),
  495–552.
- J. van Mill, *Infinite-Dimensional Topology: Prerequisites and Introduction*, North-Holland
  Mathematical Library 43, North-Holland, Amsterdam, 1989. Chapter 6 (sections "Constructing New
  Homeomorphisms from Old" and "Inverse Limits") and Chapter 7 (section "Cell-Like Maps and Fine
  Homotopy Equivalences").
- K. Sakai, *Geometric Aspects of General Topology*, Springer Monographs in Mathematics, Springer,
  2013. Chapter 7: §7.4 (fine homotopy equivalences between ANRs), §7.7 (the Taylor example).
- K. Sakai, *Topology of Infinite-Dimensional Manifolds*, Springer Monographs in Mathematics,
  Springer, 2020. §1.15 (cell-like maps and fine homotopy equivalences), §2.7 (the Bing shrinking
  criterion).
- A. H. Stone, *Metrizability of decomposition spaces*, Proc. Amer. Math. Soc. 7 (1956), 690–700.
- H. Toruńczyk, *Characterizing Hilbert space topology*, Fund. Math. 111 (1981), 247–262. §1
  (Theorem 1.5, Remark 1.6).
- H. Toruńczyk, *A correction of two papers concerning Hilbert manifolds*, Fund. Math. 125 (1985),
  89–93. Appendix (a version of Bing's shrinking criterion).
- H. Toruńczyk, *Concerning locally homotopy negligible sets and characterization of
  ℓ₂-manifolds*, Fund. Math. 101 (1978), 93–110. Appendix (6.1–6.4, UV maps and fine homotopy
  equivalences between ANRs).
