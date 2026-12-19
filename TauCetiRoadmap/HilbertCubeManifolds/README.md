# Roadmap: Hilbert cube manifolds and Toruńczyk's characterisation of the Hilbert cube

**Summary.** A *Hilbert cube manifold*, or *Q-manifold*, is a separable metrizable space in which
every point has a neighbourhood homeomorphic to an open subset of the Hilbert cube `Q`, the
countable product of unit intervals. A metrizable space has the *disjoint cells property* when any
two maps of a finite-dimensional cube into it can be approximated, as closely as any open cover
prescribes, by maps with disjoint images. This roadmap develops the theory of Q-manifolds up to
the theorems that recognise them among locally compact absolute neighbourhood retracts.

The headline theorems are these.

- **Stability** (Anderson, Schori). For every Q-manifold `M`, the projection `M × Q → M` is a
  near-homeomorphism; in particular `M × Q` is homeomorphic to `M`.
- **Z-set unknotting** (Anderson, Chapman). In a Q-manifold, a homeomorphism between two Z-sets
  that is joined to the inclusion by a sufficiently small homotopy extends to a homeomorphism of
  the manifold close to the identity, and every proper map of a locally compact separable
  metrizable space into a Q-manifold can be approximated by closed embeddings onto Z-sets.
- **Toruńczyk's approximation theorem.** A cell-like map from a Q-manifold onto a locally compact
  ANR with the disjoint cells property is a near-homeomorphism. In particular a cell-like map
  between Q-manifolds is a near-homeomorphism.
- **Cell-like resolutions** (West, Miller). The mapping cylinder of a cell-like map from a
  Q-manifold onto a locally compact ANR is a Q-manifold, the cone over every compact ANR is a
  cell-like image of `Q`, and every compact ANR is a cell-like image of a compact Q-manifold.
- **Edwards's theorem for compact ANRs.** For every compact ANR `X`, the product `X × Q` is a
  Q-manifold, and for every compact AR `X` the product `X × Q` is homeomorphic to `Q`.
- **Toruńczyk's characterisation.** A compact ANR is a Q-manifold if and only if it has the
  disjoint cells property. A compact metrizable space is homeomorphic to `Q` if and only if it is
  an absolute retract with the disjoint cells property.
- **Applications.** A countably infinite product of compact metrizable absolute retracts, each
  with more than one point, is homeomorphic to `Q`. Every infinite-dimensional compact metrizable
  convex subset of a locally convex topological vector space is homeomorphic to `Q` (Keller). The
  cone over `Q` is homeomorphic to `Q`, and `Q` with a point removed is homeomorphic to
  `Q × [0, 1)`.

The HilbertCubeAndZSets roadmap supplies `Q`, Z-sets and Anderson's homeomorphism extension
theorem for `Q`, of which the unknotting theorem here is the manifold form. The
CellLikeMapsAndNearHomeomorphisms roadmap supplies Bing's shrinking criterion, cell-like maps and
the theorem that cell-like maps between ANRs are fine homotopy equivalences, the two inputs to the
approximation theorem. The AbsoluteRetractsAndExtensors roadmap supplies ANRs, Hanner's theorems
and control by open covers. The HilbertSpaceManifolds roadmap proves the analogues of the
stability and characterisation theorems for manifolds modelled on Hilbert space.

Layer 1 treats Q-manifolds, stability and Z-sets in Q-manifolds. Layer 2 treats the disjoint cells
property. Layer 3 proves Toruńczyk's approximation theorem. Layer 4 proves West's theorems on
Hilbert cube factors and cell-like resolutions, and Edwards's theorem for compact ANRs. Layer 5
proves the characterisation theorems. Layer 6 gives the applications to infinite products, convex
sets and cones.

## Conventions

- **The Hilbert cube.** `Q` is `ℕ → unitInterval`, with the standard metric `ρ`, pseudo-interior,
  pseudo-boundary and endfaces of HilbertCubeAndZSets (Conventions and Layer 1).
- **Q-manifolds.** A *Q-manifold* is a topological space `M` with `[T2Space M]`,
  `[SecondCountableTopology M]` and a `ChartedSpace Q M` structure
  ([`ChartedSpace`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Geometry/Manifold/ChartedSpace.html#ChartedSpace)):
  every point lies in an open set homeomorphic to an open subset of `Q`. Such a space is
  metrizable and separable (§1.1), and conversely every separable metrizable space with such an
  atlas satisfies the three hypotheses. No compactness or connectedness is assumed, and the empty
  space is a Q-manifold.
- **ANRs, covers, control.** ANR, AR, open covers, `𝒰`-closeness and `𝒰`-homotopies are those of
  AbsoluteRetractsAndExtensors (Conventions, §§1.1, 2.1). A *locally compact separable ANR* is an
  ANR that is locally compact and second countable.
- **Z-sets.** Z-sets and Z-embeddings are those of HilbertCubeAndZSets (Conventions, Layer 2).
- **Maps.** Proper maps, near-homeomorphisms, cell-like maps and fine homotopy equivalences are
  those of CellLikeMapsAndNearHomeomorphisms (Conventions, §§1.1, 3.2, 4.1).
- **Cubes.** `Iⁿ` is `Fin n → unitInterval`.
- **Disjoint cells.** A metrizable space `X` has the *disjoint cells property* when for every `n`,
  all continuous `f g : Iⁿ → X` and every open cover `𝒰` of `X` there are continuous
  `f' g' : Iⁿ → X` with `f'` `𝒰`-close to `f`, `g'` `𝒰`-close to `g`, and
  `range f' ∩ range g' = ∅`.
- **Cones.** The cone over a space `X` is the mapping cylinder `TauCeti.MappingCylinder` of the
  map from `X` to a one-point space.
- **Homes.** `TauCeti/Topology/HilbertCube/Manifold/` for Layers 1 to 5 and
  `TauCeti/Topology/HilbertCube/Characterization.lean` and `TauCeti/Analysis/Convex/Keller.lean`
  for Layer 6.

## Layer 1: Hilbert cube manifolds

### 1.1 Q-manifolds

Prove the basic properties of a Q-manifold `M`.

- `M` is locally compact, metrizable, separable, completely metrizable, locally contractible, and
  an ANR (AbsoluteRetractsAndExtensors §3.1 with the ANR `Q`).
- Every open subset of a Q-manifold is a Q-manifold; `Q` is a Q-manifold; a space homeomorphic to
  a Q-manifold is a Q-manifold; a countable disjoint union of Q-manifolds is a Q-manifold.
- **Products.** The product of two Q-manifolds is a Q-manifold. For a Q-manifold `M` the spaces
  `M × Q`, `M × Iⁿ`, `M × ℝⁿ` and `M × [0, 1)` are Q-manifolds. For every second countable
  Hausdorff topological manifold `N` of finite dimension, with or without boundary, `N × Q` is a
  Q-manifold. These follow from the reindexing homeomorphisms of `Q` (HilbertCubeAndZSets §1.1)
  and from the fact that `(0, 1)ⁿ × Q` and `[0, 1) × (0, 1)ⁿ × Q` are open subsets of products of
  intervals homeomorphic to `Q`.
- **Homogeneity.** For a connected Q-manifold `M` and points `x y : M` there is a homeomorphism of
  `M` carrying `x` to `y` (HilbertCubeAndZSets §3.2 in charts, and connectedness).
- A Q-manifold has no isolated points, and every point of a Q-manifold is a Z-set.
- A nonempty Q-manifold has infinite covering dimension, and no nonempty open subset of a
  Q-manifold is homeomorphic to an open subset of a finite-dimensional manifold.

*Needs:* Mathlib `ChartedSpace`, `SecondCountableTopology`, `LocallyCompactSpace`; Tau Ceti
`TauCeti.coveringDimension`; HilbertCubeAndZSets §§1.1, 2.2, 3.2; AbsoluteRetractsAndExtensors
§3.1.

**Checks.**

- `Q × [0, 1)` is a noncompact Q-manifold: it is the open subset `{x | x 0 < 1}` of `Q` after
  reindexing. `Q × [0, 1]` is `Q`.
- `[0, 1] × Q`, the product of a manifold with boundary and `Q`, is a Q-manifold in which the
  points over the boundary are not distinguished, in agreement with the homogeneity of `Q`.
- An uncountable discrete union of copies of `Q` has a `ChartedSpace Q` structure and is Hausdorff
  but not second countable; it is excluded by the definition.

### 1.2 Stability

Prove the **stability theorem** (Anderson and Schori, *Factors of infinite-dimensional manifolds*,
Theorem II, for `M × Q ≅ M`; Chapman, *Lectures on Hilbert Cube Manifolds*, Theorem 15.1): for
every Q-manifold `M`, the projection `M × Q → M` is a near-homeomorphism.

Targets:

- for every open `U ⊆ Q`, the projection `U × Q → U` is a near-homeomorphism;
- the stability theorem, by gluing the local statement over a locally finite cover with the
  inductive convergence criterion (CellLikeMapsAndNearHomeomorphisms §1.2), or by Bing's
  shrinking criterion (CellLikeMapsAndNearHomeomorphisms §1.3) applied to the projection;
- corollaries: `M × Q`, `M × unitInterval` and `M × Iⁿ` are homeomorphic to `M`, and the
  projections `M × unitInterval → M` and `M × Iⁿ → M` are near-homeomorphisms.

*Needs:* §1.1; HilbertCubeAndZSets §1.1; CellLikeMapsAndNearHomeomorphisms §§1.1, 1.2, 1.3.

**Checks.**

- For `M = Q` the theorem is the reindexing homeomorphism `Q × Q ≃ₜ Q`, and interleaving the
  coordinates with the first `k` coordinates fixed gives homeomorphisms within `2⁻ᵏ` of the
  projection for `ρ`.
- For a finite-dimensional manifold in place of `M` the conclusion fails: `ℝ × Q` is not
  homeomorphic to `ℝ`.

### 1.3 Z-sets in Q-manifolds

Let `M` be a Q-manifold. Prove (Chapman, *Lectures on Hilbert Cube Manifolds*; van Mill,
*Infinite-Dimensional Topology*, Chapter 7, section "Z-Sets in Q-Manifolds"; Sakai, *Topology of
Infinite-Dimensional Manifolds*, §§2.10–2.11):

- **Approximation by Z-embeddings.** For every locally compact second countable Hausdorff space
  `A`, every proper map `f : A → M` and every open cover `𝒰` of `M` there is a Z-embedding
  `g : A → M` that is `𝒰`-close to `f`. If `B ⊆ A` is closed and `f` restricts to a Z-embedding of
  `B`, then `g` can be chosen to agree with `f` on `B`.
- **Z-set unknotting.** For every open cover `𝒰` of `M` there is an open cover `𝒱` of `M` with the
  following property: if `A`, `B` are Z-sets of `M` and `h : A ≃ₜ B` is a homeomorphism such that
  the inclusion `A → M` and the map `a ↦ h a` are joined by a `𝒱`-homotopy `A × unitInterval → M`,
  then there is a homeomorphism `H : M ≃ₜ M` with `H a = h a` for `a ∈ A` that is `𝒰`-close to the
  identity.
- **Compact Z-sets.** If `A`, `B` are compact Z-sets of `M` and `h : A ≃ₜ B`, regarded as a map
  `A → M`, is homotopic to the inclusion of `A`, then `h` extends to a homeomorphism of `M`.
- A closed subset `A` of `M` is a Z-set if and only if there is a homeomorphism
  `M ≃ₜ M × unitInterval` carrying `A` into `M × {0}`.
- For every Z-set `A` of `M`, the complement `M ∖ A` is a Q-manifold and the inclusion
  `M ∖ A → M` is a fine homotopy equivalence.

*Needs:* §§1.1, 1.2; HilbertCubeAndZSets §§2.2, 2.3, 3.1; AbsoluteRetractsAndExtensors §§2.2, 2.3,
5.1; CellLikeMapsAndNearHomeomorphisms §§1.2, 4.1.

**Checks.**

- For `M = Q` and the standard metric, maps into `Q` within `ε` of each other are joined by the
  straight-line homotopy, whose tracks have `ρ`-diameter less than `ε`; so the unknotting theorem
  contains the extension theorem of HilbertCubeAndZSets §3.1 without the sharp constant.
- In `M = S¹ × Q` with `A = B = S¹ × {p}`, the homeomorphism of `A` induced by the reflection of
  the circle is not homotopic in `M` to the inclusion, and it does extend to a homeomorphism of
  `M`, the reflection times the identity of `Q`. The homotopy hypothesis is sufficient for an
  extension and is not necessary.
- In `M = Q ⊔ (S¹ × Q)`, a homeomorphism between one-point Z-sets in different components does
  not extend to a homeomorphism of `M`, since the two components are not homeomorphic; the two
  points are not joined by a path. Some hypothesis relating `h` to the inclusion is needed.

## Layer 2: the disjoint cells property

### 2.1 The disjoint cells property

Define the disjoint cells property as in the Conventions and prove the API, for a metrizable space
`X`.

- Invariance under homeomorphism; every open subset of a space with the property has it.
- **Compact metric form.** If `X` is a compact metric space, the property is equivalent to: for
  every `n`, all continuous `f g : Iⁿ → X` and every `ε > 0` there are continuous `f' g' : Iⁿ → X`
  with `dist (f' p) (f p) < ε` and `dist (g' p) (g p) < ε` for all `p` and disjoint ranges.
- **The Hilbert cube form.** The property is equivalent to the same statement for maps of `Q` in
  place of maps of the cubes `Iⁿ`: for all continuous `f g : Q → X` and every open cover `𝒰` there
  are `𝒰`-close `f' g' : Q → X` with disjoint ranges. Maps of `Q` are approximated by their
  composites with the projections to `Iⁿ` and the sections of HilbertCubeAndZSets §1.1.
- **Products with `Q`.** For every metrizable space `X`, the product `X × Q` has the disjoint
  cells property: change one far coordinate of the `Q` component of `f` to `0` and of `g` to `1`.
- `Q` and every Q-manifold have the disjoint cells property.
- If `X` has the disjoint cells property, so does `X × Y` for every metrizable space `Y`:
  approximate the `X`-components of the two maps and keep the `Y`-components.

*Needs:* HilbertCubeAndZSets §1.1; AbsoluteRetractsAndExtensors §§2.1, 2.3; §1.1.

**Checks.**

- `[0, 1]` does not have the property: two maps `I¹ → [0, 1]` close to the identity both have
  image containing `[1/4, 3/4]`.
- `Iᵐ` does not have the property for any `m`: for `f = g` the identity of `Iᵐ`, maps within
  `1/4` of the identity both cover the centre of the cube, by the no-retraction theorem.
- A space with an isolated point does not have the property: the two constant maps to that point
  cannot be separated. In particular a one-point space does not have it.

### 2.2 Z-embeddings in ANRs with the disjoint cells property

Let `X` be a locally compact separable ANR. Prove that the following are equivalent (Toruńczyk,
*On CE-images of the Hilbert cube and characterization of Q-manifolds*, §2: Theorem 1, p. 34, with
Remarks 2 and 3 and the proof of Remark 3, p. 36, for the equivalence of 1 and 3, and Lemma 1,
p. 34, for the passage from cubes to compacta in 3; van Mill, *Infinite-Dimensional Topology*,
Chapter 7, section "The Disjoint-Cells Property").

1. `X` has the disjoint cells property.
2. For every compact metrizable space `K`, every continuous `f : K → X` and every open cover `𝒰`
   of `X` there is a Z-embedding `g : K → X` that is `𝒰`-close to `f`.
3. For every `n`, every continuous `f : Iⁿ → X` and every open cover `𝒰` of `X` there is a
   continuous `g : Iⁿ → X`, `𝒰`-close to `f`, whose range is a Z-set of `X`.

Further targets, for `X` with the disjoint cells property:

- for compact metrizable `K`, the Z-embeddings `K → X` form a dense `G_δ` subset of `C(K, X)` with
  the compact-open topology;
- **relative form**: if `L ⊆ K` is closed and `f : K → X` restricts to a Z-embedding of `L`, the
  approximating Z-embedding in statement 2 can be chosen to agree with `f` on `L`;
- **proper maps**: statement 2 holds for every locally compact second countable Hausdorff `K` and
  every proper `f`.

*Needs:* §2.1; HilbertCubeAndZSets §§2.2, 2.3; AbsoluteRetractsAndExtensors §§2.2, 2.3.

**Checks.**

- In `X = Q`, statement 2 is HilbertCubeAndZSets §2.3.
- In `X = I²`, statement 3 fails for the identity of `I²`: a map within `1/4` of the identity is
  onto a neighbourhood of the centre, and no Z-set of `I²` meets the interior.

## Layer 3: Toruńczyk's approximation theorem

### 3.1 Cell-like maps from Q-manifolds

Prove **Toruńczyk's approximation theorem**: let `M` be a Q-manifold, `X` a locally compact
separable ANR with the disjoint cells property and `f : M → X` a cell-like map. Then `f` is a
near-homeomorphism (van Mill, *Infinite-Dimensional Topology*, Chapter 7, section "Toruńczyk's
Approximation Theorem and Applications", for compact spaces; Sakai, *Topology of
Infinite-Dimensional Manifolds*, §3.7). For maps between Q-manifolds this is Chapman's theorem
that cell-like maps between Q-manifolds are near-homeomorphisms (West, *Mapping Hilbert cube
manifolds to ANR's*, Appendix A, (A1a)). The proof uses Layers 1 and 2 only, and not Layer 4:
Layer 4 uses this section to prove Edwards's theorem. (Toruńczyk's own argument in *On CE-images
of the Hilbert cube and characterization of Q-manifolds*, Theorem 1 and Lemma 4, shrinks the
projection `X × Q → X` with Bing's criterion and takes Edwards's theorem as an input.)

Route. By CellLikeMapsAndNearHomeomorphisms §2.2 it suffices to shrink the fibres of `f`: for open
covers `𝒰` of `X` and `𝒱` of `M`, find a homeomorphism `h` of `M` with `f ∘ h` `𝒰`-close to `f`
and fibres in members of `𝒱`. Since `f` is a fine homotopy equivalence
(CellLikeMapsAndNearHomeomorphisms §4.2), maps into `X` lift to `M` up to small homotopy. Choose a
countable family of Z-embedded compacta in `X` (§2.2) and Z-embedded copies of them in `M` (§1.3)
through which `f` is approximately factored; Z-set unknotting in `M` (§1.3) produces
homeomorphisms of `M` moving the lifted copies onto positions transverse to the fibres, and the
disjoint cells property of `X` makes the limit injective.

Targets:

- the theorem for compact `M` and `X`;
- the theorem as stated;
- **corollary for manifolds**: a cell-like map between Q-manifolds is a near-homeomorphism;
- **corollary**: if a locally compact separable ANR `X` with the disjoint cells property is the
  image of a Q-manifold `M` under a cell-like map, then `X` is homeomorphic to `M`, and in
  particular is a Q-manifold;
- **converse**: if `f : M → X` is a near-homeomorphism from a Q-manifold onto a metrizable space
  and `f` is proper and surjective, then `X` is a Q-manifold and `f` is cell-like.

*Needs:* §§1.1, 1.3, 2.1, 2.2; CellLikeMapsAndNearHomeomorphisms §§1.3, 2.2, 3.2, 4.2.

**Checks.**

- The projection `Q × Q → Q` is cell-like and is a near-homeomorphism (§1.2); the theorem
  contains the stability theorem for projections `M × Q → M` once `M × Q` is known to be a
  Q-manifold.
- The projection `Q × [0, 1] → [0, 1]` is a cell-like map from a Q-manifold onto a compact AR
  without the disjoint cells property (§2.1), and it is not a near-homeomorphism, since `Q` and
  `[0, 1]` are not homeomorphic. The hypothesis on `X` is needed.
- The constant map from `Q` to a one-point space is cell-like onto a compact AR. A one-point
  space fails the disjoint cells property (§2.1, Checks), and the map is not a near-homeomorphism.

## Layer 4: products with the Hilbert cube

### 4.1 Polyhedra

Prove **West's theorem**: for every countable locally finite simplicial complex `K`, the product
`|K| × Q` of its metric realization with `Q` is a Q-manifold; if `K` is finite and `|K|` is
contractible, `|K| × Q` is homeomorphic to `Q` (West, *Infinite products which are Hilbert cubes*,
Theorem 4.2 for the homeomorphism `|L| × Q ≅ |L'| × Q` when a complex `L` collapses to its
subcomplex `L'`; van Mill, *Infinite-Dimensional Topology*, Chapter 6, section "Hilbert Cube
Factors").

Targets:

- a compact metrizable space `X` is a *Hilbert cube factor* when `X × Q` is homeomorphic to `Q`;
  `Q`, `Iⁿ` and every finite product of Hilbert cube factors are Hilbert cube factors;
- **mapping cylinders**: for a map `f : X → Y` between Hilbert cube factors, the mapping cylinder
  of `f` is a Hilbert cube factor, and the collapse of `M(f) × Q` to `Y × Q` is a
  near-homeomorphism;
- **sums**: if a compact metrizable space is the union of two closed Hilbert cube factors whose
  intersection is a Hilbert cube factor, it is a Hilbert cube factor;
- West's theorem, by induction over the simplices of `K`;
- a locally compact separable metrizable space `X` is a *Q-manifold factor* when `X × Q` is a
  Q-manifold;
- **relative mapping cylinders** (West, *Mapping cylinders of Hilbert cube factors II: the relative
  case*): for a map `f : X → Y` between compact Q-manifold factors and a closed `A ⊆ X`, the
  relative mapping cylinder `M(f, A)`, the quotient of the mapping cylinder in which each segment
  over a point of `A` is collapsed to its endpoint in `Y`, is a Q-manifold factor;
- **sums of Q-manifold factors** (West, *Sums of Hilbert cube factors*): if a compact metrizable
  space is the union of two closed Q-manifold factors whose intersection is a Q-manifold factor,
  it is a Q-manifold factor.

*Needs:* §§1.1, 1.2, 1.3; HilbertCubeAndZSets §§1.1, 3.1; CellLikeMapsAndNearHomeomorphisms §§1.3,
1.4, 4.3; AbsoluteRetractsAndExtensors §3.4; AlgebraicTopology §8.11.

**Checks.**

- A triod, the cone over three points, is a contractible finite polyhedron; its product with `Q`
  is homeomorphic to `Q`, although the triod is not a manifold and is not homogeneous.
- The circle is a finite polyhedron that is not contractible; `S¹ × Q` is a compact Q-manifold
  with infinite cyclic fundamental group, not homeomorphic to `Q`.

### 4.2 Cell-like resolutions and Edwards's theorem

Prove the following, in order (West, *Mapping Hilbert cube manifolds to ANR's: a solution of a
conjecture of Borsuk*; van Mill, *Infinite-Dimensional Topology*, Chapter 7, section "Cell-Like
Maps", for compact spaces). Throughout, a *cell-like resolution* of a space `X` is a cell-like map
from a Q-manifold onto `X`.

1. **The base of a mapping cylinder.** For a cell-like map `f : M → X` between locally compact
   separable ANRs, the base `X` of the mapping cylinder `M(f)` is a Z-set of `M(f)` (West, (A9)).
   Route: `M(f)` is a locally compact separable ANR (AbsoluteRetractsAndExtensors §3.4); a map of a
   cube into `M(f)` is pushed off the base by lifting its composite with the collapse through `f`
   up to a small homotopy (CellLikeMapsAndNearHomeomorphisms §4.2, lifting) and placing the lifted
   points at a small positive height of the cylinder; HilbertCubeAndZSets §2.2, statement 3,
   concludes.
2. **The manifold mapping cylinder theorem** (West, Theorem 2.4). Let `f : M → X` be a cell-like
   map from a Q-manifold onto a locally compact separable ANR. Then `M(f)` is a Q-manifold, and the
   inclusion of `M` as the top of `M(f)` is properly homotopic to a homeomorphism `M ≃ₜ M(f)`.
   Route (West, Lemmas 2.1–2.3 and the proof of Theorem 2.4): by item 1 and HilbertCubeAndZSets
   §2.2 there is a proper map of `M(f)` into `M(f) ∖ X ≅ M × [0, 1)` that is the identity near the
   top and limited by a given cover; approximate it by a closed embedding (§1.3) and use Z-set
   unknotting in `M × unitInterval` (§1.3) to straighten the image of `M(f)`, level by level, onto
   `M × unitInterval` with its bottom collapsed along the fibres of `f`.
3. **Miller's cone theorem** (West, Appendix B; Miller, *Mapping cylinder neighborhoods of some
   ANR's*). The cone over every compact ANR `X` is the image of `Q` under a cell-like map. Route
   (West, Appendix B): embed `X` in `Q` (HilbertCubeAndZSets §2.3), take a retraction `r : U → X`
   of a neighbourhood and closed neighbourhoods `N i` of `X` in `U` with `⋂ N i = X`, whose
   frontiers are bicollared compact Q-submanifolds, with `r` restricted to `N i` homotopic to the
   inclusion in `N (i − 1)` by a homotopy with tracks of diameter at most `2⁻ⁱ`. With `M i` built
   from copies of the mapping cylinders of `r` restricted to `N i` over the intervals
   `[n / 2ⁱ, (n + 1) / 2ⁱ]`, West's Lemma gives cell-like maps `M i × Q → M (i + 1) × Q` within
   `2²⁻ⁱ` of the identity, from the mapping cylinder theorem of §4.1, the corollary of §3.1 for
   maps between Q-manifolds and Z-set unknotting (§1.3). Their composites converge uniformly to a
   map `Q × unitInterval × Q → (X × unitInterval ∪ Q × {0}) × Q` whose fibres have property
   `UV^∞`, and collapsing `Q × {0}` and projecting gives the cell-like map onto the cone.
4. **Regular neighbourhoods** (West, Theorem 3.1). Let `g : L → X` be a cell-like map from a
   compact Q-manifold onto a compact ANR, and let `X` be embedded as a Z-set in a Q-manifold `M`.
   Then `X` has a closed neighbourhood `N` in `M` with a homeomorphism `M(g) ≃ₜ N` that is the
   identity on `X`. Route (West, proof of Theorem 3.1): by items 1 and 2, `M(g)` is a Q-manifold
   in which `X` is a Z-set; collar `M(g)` and `M` along `X` (§1.3, the characterisation of Z-sets
   by homeomorphisms onto `M × unitInterval`) and match the two copies of `X` by Z-set unknotting
   (§1.3).
5. **Doubling** (West, Theorem 3.5, for compact `X`). Let `X` be a compact ANR.
   - If `X` has a cell-like resolution `g : L → X` by a compact Q-manifold, then for all Z-set
     embeddings of `X` in compact Q-manifolds `M` and `N`, the union `M ∪_X N` is a Q-manifold
     factor. Route: with `N' ⊆ M` the regular neighbourhood of item 4,
     `M ∪_X N = cl (M ∖ N') ∪ M(i ∘ g)` for the embedding `i : X → N`, and `M(i ∘ g)` is a
     mapping cylinder of a map between compact Q-manifolds; §4.1 (relative mapping cylinders and
     sums of Q-manifold factors) concludes.
   - Conversely, if `X` is embedded as a Z-set in compact Q-manifolds `M` and `N` whose union
     `M ∪_X N` is a Q-manifold factor, then `X` has a cell-like resolution by a compact
     Q-manifold. Route (West, proof of Theorem 3.5): take retractions `r : L₁ → X`,
     `s : L₂ → X` of compact Q-manifold neighbourhoods `L₁ ⊆ M`, `L₂ ⊆ N` of `X`, and let
     `A = M(r, X) ∪_X M(s, X)`. Regarded instead as the union of the relative mapping cylinders
     `M(r, X)` and `M(s, X)` of `r` and `s` composed with the inclusions into `L₂` and `L₁`, which
     are maps between compact Q-manifolds, along `L₁ ∪_X L₂`, a Q-manifold factor by the
     hypothesis, `A` is a Q-manifold factor by §4.1 (relative mapping cylinders and sums). The
     composite `A × Q → A → X` of the projection and the collapse is cell-like.
   The compact Q-manifold neighbourhoods are needed only inside copies of `Q`, where finite unions
   of products of cubes `Iⁿ` with the remaining coordinates serve, by §4.1.
6. **West's resolution theorem for compact ANRs** (West, Theorem 4.1, compact case). Every compact
   ANR `X` is the image of a compact Q-manifold under a cell-like map. Route: let `f : Q → C(X)` be
   the cell-like map of item 3 onto the cone; by item 2 `M(f)` is homeomorphic to `Q`, and `C(X)`
   is a Z-set in it by item 1. By item 5 (first part, for the resolution `f`) the double
   `M(f) ∪_{C(X)} M(f)` is a Q-manifold factor. Slit it along `X × [0, 1/2] ⊆ C(X)`; away from
   `X × {1/2}` the slit space is locally the double, and the homeomorphism extension theorem in
   `M(f) ≅ Q` (HilbertCubeAndZSets §3.1) applied to the reflection of `X × [0, 1/2]` about
   `X × {1/4}` moves `X × {1/2}` to `X × {0}`, so the slit space, the union of two copies of `M(f)`
   along `X × [0, 1/2]`, is a Q-manifold factor. Item 5 (second part) resolves `X × [0, 1/2]`, and
   composing with the projection resolves `X`.
7. **Edwards's theorem for compact ANRs.** For every compact ANR `X`, the product `X × Q` is a
   Q-manifold. Proof: by item 6 there is a cell-like `f : M → X` with `M` a compact Q-manifold;
   `f × id : M × Q → X × Q` is cell-like onto a compact ANR with the disjoint cells property
   (§2.1), so it is a near-homeomorphism by §3.1, and `X × Q ≅ M × Q ≅ M` (§1.2).
8. **Compact ARs.** For every compact AR `X`, the product `X × Q` is homeomorphic to `Q`. Proof:
   the cone `C(X)` is a compact AR (AbsoluteRetractsAndExtensors §3.4) and `C(X) × Q` has the
   disjoint cells property (§2.1); the cell-like map `f × id : Q × Q → C(X) × Q`, for `f` from
   item 3, is a near-homeomorphism by §3.1, so `C(X) × Q ≅ Q`. The quotient map
   `q : X × unitInterval → C(X)` collapsing `X × {1}` is cell-like, its only nondegenerate fibre
   being the compact AR `X` (CellLikeMapsAndNearHomeomorphisms §3.1), so
   `q × id : X × unitInterval × Q → C(X) × Q` is a cell-like map from a compact Q-manifold
   (item 7) and is a near-homeomorphism by §3.1. Hence
   `X × Q ≅ X × unitInterval × Q ≅ C(X) × Q ≅ Q`.

Corollaries, each a target.

- A compact contractible Q-manifold `M` is homeomorphic to `Q`: it is a compact AR
  (AbsoluteRetractsAndExtensors §1.3), so `M ≅ M × Q ≅ Q` by §1.2 and item 8.
- Every compact ANR is homotopy equivalent to a compact Q-manifold (item 6 and
  CellLikeMapsAndNearHomeomorphisms §4.2).
- For a map `f : X → Y` between compact ANRs, the collapse `M(f) × Q → Y × Q` is a
  near-homeomorphism: it is cell-like (CellLikeMapsAndNearHomeomorphisms §4.3) from a compact
  Q-manifold (item 7) onto a compact ANR with the disjoint cells property (§2.1), so §3.1
  applies.

*Needs:* §§1.2, 1.3, 2.1, 3.1, 4.1; HilbertCubeAndZSets §§2.2, 2.3, 3.1;
AbsoluteRetractsAndExtensors §§1.3, 3.4; CellLikeMapsAndNearHomeomorphisms §§3.1, 3.2, 4.2, 4.3.

**Checks.**

- For `X = [0, 1]`, `X × Q` is `Q` by reindexing. For `X` a point, `X × Q` is `Q`.
- For `X` the Cantor set, `X × Q` is not a Q-manifold: it is not locally connected. The ANR
  hypothesis is needed in item 7.
- For `X` the closed topologist's sine curve, which is cell-like but not an ANR, `X × Q` is not
  locally connected and is not homeomorphic to `Q`: "cell-like" cannot replace "AR" in item 8.
- For `X = [0, 1]` and `f : Q × [0, 1] → [0, 1]` the projection, item 2 says that the mapping
  cylinder of `f`, which is `Q × [0, 1] × [0, 1]` with the bottom collapsed along the fibres of
  `f`, is homeomorphic to `Q × [0, 1]`.

## Layer 5: the characterisation theorems

### 5.1 Characterisation of Q-manifolds

Prove **Toruńczyk's characterisation of compact Q-manifolds**: a compact ANR `X` is a Q-manifold
if and only if it has the disjoint cells property (Toruńczyk, *On CE-images of the Hilbert cube and
characterization of Q-manifolds*, Theorem 1 and Remark 3, where it is stated for locally compact
ANRs; van Mill, *Infinite-Dimensional Topology*, Chapter 7, section "The Characterization
Theorem", for compact spaces).

Proof from the earlier layers: a Q-manifold has the property by §2.1. Conversely, by West's
resolution theorem (§4.2, item 6) there is a cell-like map `f : M → X` from a compact Q-manifold,
and by §3.1 it is a near-homeomorphism; so `X` is homeomorphic to `M`.

Corollaries, each a target.

- For a compact ANR `X`, the following are equivalent: `X` is a Q-manifold; the projection
  `X × Q → X` is a near-homeomorphism; `X` is homeomorphic to `X × Q`.
- For a compact ANR `X` and a compact ANR `Y` with the disjoint cells property, `X × Y` is a
  Q-manifold (§2.1, products).
- A compact ANR that is the image of a Q-manifold under a cell-like map and has the disjoint cells
  property is homeomorphic to that Q-manifold (§3.1).

*Needs:* §§2.1, 3.1, 4.2; CellLikeMapsAndNearHomeomorphisms §3.2.

**Checks.**

- `[0, 1]`, `Iⁿ` and every nonempty finite-dimensional compact ANR, a dendrite for example, fail
  the disjoint cells property, since a nonempty Q-manifold is infinite-dimensional (§1.1).
- `ℕ → ℝ` has the disjoint cells property and is an AR, and it is not a Q-manifold: it is not
  locally compact. `Q × [0, 1)` is a Q-manifold with the property that is not compact; the theorem
  as stated does not cover it, and it is a Q-manifold by §1.1.
- The union of two copies of `Q` glued at one point is a compact AR that fails the disjoint cells
  property: every path from one copy to the other passes through the common point, so two such
  paths, and all paths close to them, meet. It is not a Q-manifold, since the common point
  separates it.

### 5.2 Characterisation of the Hilbert cube

Prove **Toruńczyk's characterisation of the Hilbert cube**: a compact metrizable space is
homeomorphic to `Q` if and only if it is an absolute retract with the disjoint cells property
(Toruńczyk, the same paper, Theorem 1 and Remark 3 combined with Chapman's theorem that compact
contractible Q-manifolds are homeomorphic to `Q`, item (E) of its §1, p. 34, which omits the
compactness hypothesis; van Mill, *Infinite-Dimensional Topology*, Corollary 7.8.4).

Proof from the earlier layers: `Q` is an AR (HilbertCubeAndZSets §1.1) with the property (§2.1).
Conversely a compact AR `X` with the property is a Q-manifold by §5.1, it is compact and
contractible, and §4.2 gives `X ≅ X × Q ≅ Q`.

State the theorem also in the following form, which uses only Mathlib's vocabulary. Let `X` be a
compact metric space such that

- for every metrizable space `Z` and every closed embedding `e : X → Z` there is a continuous
  `r : Z → X` with `r (e x) = x` for all `x`, and
- for every `ε > 0` and all continuous `f g : (ℕ → unitInterval) → X` there are continuous
  `f' g' : (ℕ → unitInterval) → X` with `dist (f z) (f' z) < ε` and `dist (g z) (g' z) < ε` for all
  `z` and `Disjoint (range f') (range g')`.

Then `X` is homeomorphic to `ℕ → unitInterval`. The first hypothesis is the definition of an
absolute retract (AbsoluteRetractsAndExtensors §1.1), and the second is the Hilbert cube form of
the disjoint cells property in its compact metric form (§2.1).

*Needs:* §§2.1, 4.2, 5.1; HilbertCubeAndZSets §1.1; AbsoluteRetractsAndExtensors §§1.1, 1.3.

**Checks.**

- A one-point space is a compact AR; it fails the second hypothesis because two maps to a point
  never have disjoint ranges, and it is not homeomorphic to `Q`.
- `[0, 1]` is a compact AR failing the second hypothesis (§2.1, Checks).
- `S¹ × Q` satisfies the second hypothesis (§2.1) and is a compact ANR, but is not an AR and is
  not homeomorphic to `Q`.
- The Cantor set satisfies the second hypothesis, since maps of the connected space `Q` into it
  are constant and two constants can be moved to distinct nearby points; it is not an AR.

## Layer 6: applications

### 6.1 Infinite products

Prove: if `X n`, `n : ℕ`, are compact metrizable absolute retracts each with at least two points,
then `∀ n, X n` with the product topology is homeomorphic to `Q` (West, *Infinite products which
are Hilbert cubes*, for factors `X n` with `X n × Q` homeomorphic to `Q`, for dendrites and for
contractible compact polyhedra; van Mill, *Infinite-Dimensional Topology*, Chapter 8, section
"Infinite Products"; Sakai, *Topology of Infinite-Dimensional Manifolds*, §3.9).

Proof from the earlier layers: the product is a compact AR (AbsoluteRetractsAndExtensors §1.4).
For the disjoint cells property, two maps of a cube into the product are changed in one far
coordinate `m` to have `m`-th coordinates two distinct constants of `X m`.

Corollaries: the countable power of a dendrite, of a compact metrizable convex subset of a locally
convex space with more than one point, or of any compact AR with more than one point is
homeomorphic to `Q`.

*Needs:* §5.2; AbsoluteRetractsAndExtensors §1.4.

**Checks.**

- With every `X n = [0, 1]` the statement is the definition of `Q`. With every `X n` a triod, the
  product is homeomorphic to `Q` although no factor is a manifold.
- If all but finitely many `X n` are points, the product is a finite product and need not be `Q`;
  the hypothesis of at least two points is used for infinitely many factors and is stated for all.
- With every `X n` the circle, the product is not locally contractible; it is not an ANR
  (AbsoluteRetractsAndExtensors §1.4) and is not homeomorphic to `Q`. The factors must be ARs.

### 6.2 Keller's theorem

Prove **Keller's theorem** in the form of Klee: let `E` be a real Hausdorff locally convex
topological vector space and `K ⊆ E` a compact convex metrizable subset that is not contained in a
finite-dimensional subspace of `E`. Then `K` is homeomorphic to `Q` (Keller, *Die Homoiomorphie
der kompakten konvexen Mengen im Hilbertschen Raum*, §6, p. 756, for `E = ℓ²`; van Mill,
*Infinite-Dimensional Topology*, Chapter 8, section "Keller's Theorem"; Sakai, *Topology of
Infinite-Dimensional Manifolds*, §3.9).

Targets:

- **affine embedding**: a compact convex metrizable subset of a Hausdorff locally convex space is
  affinely homeomorphic to a compact convex subset of `ℓ²`: countably many continuous linear
  functionals separate its points, and a weighted sequence of them is the embedding;
- `K` is an AR (AbsoluteRetractsAndExtensors §1.2);
- `K` has the disjoint cells property: the images of two maps of a cube are pushed, by small
  moves along directions in `K − K` outside a finite-dimensional subspace that almost contains
  both images, into disjoint sets;
- Keller's theorem, by §5.2.

Corollaries, each a target: every infinite-dimensional compact convex subset of a normed space is
homeomorphic to `Q`; the closed unit ball of the dual of a separable infinite-dimensional normed
space with the weak-star topology is homeomorphic to `Q`; the space of Borel probability measures
on an infinite compact metrizable space, with the weak topology, is homeomorphic to `Q`.

*Needs:* §5.2; AbsoluteRetractsAndExtensors §1.2; HilbertCubeAndZSets §1.1; Mathlib
`LocallyConvexSpace`, `Convex`, `WeakDual`, `MeasureTheory.ProbabilityMeasure`.

**Checks.**

- The convex model `{x | ∀ n, |x n| ≤ 1 / (n + 1)}` of `Q` in `ℓ²` (HilbertCubeAndZSets §1.1) is
  an instance, where the homeomorphism is explicit.
- A compact convex set contained in a finite-dimensional subspace is homeomorphic to a closed
  ball of its affine span, not to `Q`.
- The closed unit ball of `ℓ²` with the norm topology is convex and not compact, and is not
  homeomorphic to `Q`; with the weak topology it is compact, metrizable and convex, and is
  homeomorphic to `Q`.

### 6.3 Cones and punctured Hilbert cubes

Prove:

- the cone over `Q` is homeomorphic to `Q`: it is affinely homeomorphic to the convex hull, in
  `ℓ² × ℝ`, of the convex model of `Q` at height `0` and a point at height `1`, so §6.2 applies;
- `Q` with a point removed is homeomorphic to `Q × [0, 1)`: by homogeneity (HilbertCubeAndZSets
  §3.2) remove the cone point of the cone over `Q`;
- the cone over a compact Q-manifold `M` is homeomorphic to `Q` if and only if `M` is
  contractible, that is, if and only if `M` is homeomorphic to `Q` (§4.2): removing the cone point
  leaves `M × [0, 1)`, which must be contractible.

*Needs:* §§4.2, 6.2; HilbertCubeAndZSets §§1.1, 3.2.

**Checks.**

- The cone over `[0, 1]` is a triangle, homeomorphic to `I²` and not to `[0, 1]`; the cone over
  `Iⁿ` is homeomorphic to `Iⁿ⁺¹`. Only in infinite dimension is the cube its own cone.
- `Iⁿ` with a boundary point removed is homeomorphic to `Iⁿ⁻¹ × [0, 1)`, and with an interior
  point removed it is not; in `Q` every point behaves like a boundary point.

## Scope and ownership

This roadmap owns:

- Q-manifolds, their stability, approximation by Z-embeddings in them and Z-set unknotting
  (Layer 1);
- the disjoint cells property and its equivalents (Layer 2);
- Toruńczyk's approximation theorem for cell-like maps from Q-manifolds (Layer 3);
- Hilbert cube factors and Q-manifold factors, West's theorem for polyhedra, the manifold mapping
  cylinder theorem, Miller's cone theorem, West's resolution theorem and Edwards's theorem for
  compact ANRs (Layer 4);
- Toruńczyk's characterisations of compact Q-manifolds and of `Q` (Layer 5);
- the infinite product theorem, Keller's theorem and the cone over `Q` (Layer 6).

The following belong elsewhere.

- `Q`, its metric, Z-sets in ANRs, approximation by Z-embeddings in `Q`, Anderson's homeomorphism
  extension theorem and the homogeneity of `Q` belong to HilbertCubeAndZSets.
- Bing's shrinking criterion, Brown's theorem, cell-like maps and fine homotopy equivalences belong
  to CellLikeMapsAndNearHomeomorphisms; ANR theory belongs to AbsoluteRetractsAndExtensors.
- Manifolds modelled on `ℓ²`, and the characterisation of `ℓ²`, belong to HilbertSpaceManifolds.
- Cell-like resolutions of noncompact locally compact ANRs, Edwards's theorem for them, and
  Toruńczyk's characterisation of noncompact Q-manifolds among locally compact ANRs are not part of
  this roadmap; West's proof of the noncompact resolution theorem uses the reduced cone over the
  one-point compactification and the triangulation of Q-manifolds.
- The triangulation of Q-manifolds, their classification by simple homotopy type, Chapman's
  theorem on the topological invariance of Whitehead torsion, handle straightening, and the
  classification of Q-manifolds of the form `M × [0, 1)` by homotopy type are not part of this
  roadmap.
- Hyperspaces of Peano continua (the theorem of Curtis, Schori and West), spaces of
  homeomorphisms, and Q-manifold structures on orbit spaces are not part of this roadmap.
- Compact convex sets in topological vector spaces that are not locally convex are not covered by
  §6.2: such a set is homeomorphic to `Q` when it is infinite-dimensional and an AR (Sakai,
  *Topology of Infinite-Dimensional Manifolds*, §3.9), and whether it is an AR is not addressed
  here.
- Manifolds modelled on Tychonoff cubes of uncountable weight are not part of this roadmap.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Geometry/Manifold/ChartedSpace.lean`: `ChartedSpace`, `chartAt`.
- `Mathlib/Topology/UnitInterval.lean`: `unitInterval`. `Mathlib/Analysis/Normed/Lp/lpSpace.lean`:
  `lp`.
- `Mathlib/Topology/Algebra/Module/LocallyConvex.lean`: `LocallyConvexSpace`.
  `Mathlib/Analysis/Convex/Basic.lean`: `Convex`.
- `Mathlib/Topology/Algebra/Module/WeakDual.lean`: `WeakDual`.
  `Mathlib/MeasureTheory/Measure/ProbabilityMeasure.lean`: `MeasureTheory.ProbabilityMeasure` with
  its topology of weak convergence.
- Mathlib has no Hilbert cube manifolds and no theorem identifying a space with the Hilbert cube
  other than by reindexing.

### From Tau Ceti

- `TauCeti/Topology/Homotopy/MappingCylinder.lean`: `TauCeti.MappingCylinder`, used for mapping
  cylinders and cones.
- `TauCeti/Topology/Dimension/Covering.lean`: `TauCeti.coveringDimension`, used only in §1.1.

### From TauCetiRoadmap.AbsoluteRetractsAndExtensors

- §1.1: ANR, AR. §1.2: convex subsets of locally convex spaces are ARs. §1.3: ARs are contractible
  ANRs. §1.4: countable products.
- §§2.1–2.3: covers, homotopy extension, small homotopies. §3.1: Hanner's open cover theorem and
  manifolds modelled on an ANR. §3.4: mapping cylinders of ANRs. §5.1: homotopy dense subsets.

### From TauCetiRoadmap.CellLikeMapsAndNearHomeomorphisms

- §1.1: near-homeomorphisms. §1.2: convergence of compositions. §1.3: Bing's criterion. §1.4:
  Brown's theorem. §2.2: shrinkable decompositions. §3.2: cell-like maps and projections with
  cell-like fibre. §4.1: fine homotopy equivalences. §4.2: cell-like maps between ANRs. §4.3:
  mapping cylinder lemmas.

### From TauCetiRoadmap.HilbertCubeAndZSets

- §1.1: `Q`, `ρ`, reindexing, the convex model, projections and sections. §2.2: Z-sets in ANRs.
  §2.3: Z-embeddings in `Q`. §3.1: homeomorphism extension. §3.2: homogeneity.

### From TauCetiRoadmap.AlgebraicTopology

- §8.11: simplicial complexes and their metric realizations, used in §4.1.

## References

- R. D. Anderson and R. Schori, *Factors of infinite-dimensional manifolds*, Trans. Amer. Math.
  Soc. 142 (1969), 315–330.
- T. A. Chapman, *Lectures on Hilbert Cube Manifolds*, CBMS Regional Conference Series in
  Mathematics 28, American Mathematical Society, 1976.
- R. T. Miller, *Mapping cylinder neighborhoods of some ANR's*, Ann. of Math. 103 (1976),
  417–427.
- O.-H. Keller, *Die Homoiomorphie der kompakten konvexen Mengen im Hilbertschen Raum*, Math.
  Ann. 105 (1931), 748–758.
- V. L. Klee, *Some topological properties of convex sets*, Trans. Amer. Math. Soc. 78 (1955),
  30–45.
- J. van Mill, *Infinite-Dimensional Topology: Prerequisites and Introduction*, North-Holland
  Mathematical Library 43, North-Holland, Amsterdam, 1989. Chapter 6 (section "Hilbert Cube
  Factors"), Chapter 7 (sections "The Disjoint-Cells Property", "Z-Sets in Q-Manifolds",
  "Toruńczyk's Approximation Theorem and Applications", "Cell-Like Maps", "The Characterization
  Theorem"; Corollary 7.8.4 is the characterisation of `Q`), Chapter 8 (sections "Infinite
  Products", "Keller's Theorem"). The book treats compact spaces.
- K. Sakai, *Topology of Infinite-Dimensional Manifolds*, Springer Monographs in Mathematics,
  Springer, 2020. §§2.10–2.11 (Z-sets in `Q` and Q-manifolds), §3.2 (the
  disjoint cells property), §3.7 (cell-like images of Q-manifolds), §3.8 (characterisation of
  Q-manifolds), §3.9 (Keller's theorem and countable products of ARs). The book treats the
  noncompact case.
- H. Toruńczyk, *On CE-images of the Hilbert cube and characterization of Q-manifolds*, Fund.
  Math. 106 (1980), 31–40. §1 (items (A)–(F)), §2 (Theorem 1, Lemmas 1–4, Remarks 1–3).
- J. E. West, *Infinite products which are Hilbert cubes*, Trans. Amer. Math. Soc. 150 (1970),
  1–25.
- J. E. West, *Mapping cylinders of Hilbert cube factors*, General Topology Appl. 1 (1971),
  111–125.
- J. E. West, *Sums of Hilbert cube factors*, Pacific J. Math. 54 (1974), 295–303.
- J. E. West, *Mapping cylinders of Hilbert cube factors II: the relative case*, General Topology
  Appl. 5 (1975), 35–44.
- J. E. West, *Mapping Hilbert cube manifolds to ANR's: a solution of a conjecture of Borsuk*,
  Ann. of Math. 106 (1977), 1–18. Theorems 2.4, 3.1, 3.5 and 4.1, Appendix A ((A1a), (A7)–(A9))
  and Appendix B (Miller's cone theorem).
