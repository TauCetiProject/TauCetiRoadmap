# Roadmap: cones of rank k and monotone flows

**Summary.** A flow is monotone in the classical sense when it preserves the order defined by a
closed salient convex cone `K` not contained in `{0}`; equivalently, when it preserves the
relation `x − y ∈ K ∪ (−K)`. The set `K ∪ (−K)` is closed, invariant under multiplication by
every real number, and contains lines but no planes. A *cone of rank `k`* is a closed subset
of a real normed space that is invariant
under multiplication by every real number and contains a linear subspace of dimension `k` but
none of larger dimension. Such a set is convex only when it is a linear subspace, and it defines
a relation `x ∼ y`, meaning `x − y ∈ C`, that is reflexive and symmetric but in general not
transitive. A flow is *strongly monotone* with respect to `C` when it carries any two distinct
related points, after any positive time, to points whose difference lies in the interior of `C`.
This roadmap develops the notions that make up a cone of rank `k` separately (conic sets, which
are the sets invariant under positive scalars, their symmetry under negation, and the rank of a
set, the largest dimension of a linear subspace it contains), then the structure of the limit
sets of strongly monotone flows and
semiflows, and its consequence in rank 2: a Poincaré–Bendixson theorem in arbitrary dimension.

The headline theorems are these. A point `x` is *pseudo-ordered* when two distinct points of its
forward orbit are related; a set is *ordered* when any two of its points are related.

- *Limit sets of pseudo-ordered orbits* (Feng–Wang–Wu). Let a continuous semiflow on a space
  mapped continuously into a topological vector space be strongly monotone with respect to a
  closed symmetric set `C`, and let `x` be a pseudo-ordered point on whose ω-limit set the
  semiflow extends to a flow. Then the closure of every orbit inside the ω-limit set of `x` is
  ordered. If moreover the forward orbit of `x` lies in a compact set, the ω-limit set itself is
  ordered, or consists of equilibria, or contains a proper closed ordered invariant subset to
  which every other orbit of it is asymptotic in both time directions, in backward time through
  equilibria. In particular an ω-limit set of a pseudo-ordered orbit that contains no equilibrium
  is ordered.
- *The Poincaré–Bendixson theorem for cones of rank 2* (Sánchez; Feng–Wang–Wu). Let `C` be a
  closed set, symmetric under negation, in a real normed space, that meets some closed
  subspace of codimension 2 only at the origin; such a set has rank at most 2. Let a continuous
  semiflow on a phase space mapped continuously into that space be strongly monotone with
  respect to `C`, and let `x` be a pseudo-ordered point whose forward orbit lies in a compact
  set and has a closure on which the map is injective, and on whose ω-limit set the
  semiflow extends to a flow, without equilibria. If every point of the ω-limit set has a
  transversal for the projection of the ω-limit set to the plane along that subspace, in the
  sense of PoincareBendixson, then the ω-limit set is a periodic orbit. This is Theorem C of
  Feng–Wang–Wu under the hypothesis on transversals; when `C` is moreover conic, that
  hypothesis holds as soon as the orbits in the ω-limit set are differentiable with a velocity
  that depends continuously on the point and never vanishes there.
- *Vector fields.* In finite dimension, for a locally Lipschitz vector field that is strongly
  monotone with respect to such a `C`, moreover conic: if a solution on `[0, ∞)` stays in a
  compact set, is pseudo-ordered, and has no equilibrium in its ω-limit set, then that ω-limit
  set is a periodic orbit. In Sánchez's form: if `C` is closed, conic and symmetric, the
  closure of its complement contains a subspace of codimension 2 that lies in its interior
  apart from the origin, `F` is continuously differentiable and `C`-cooperative, and a solution with nonempty
  compact ω-limit set free of equilibria has its velocity in `C` at some time, then that ω-limit
  set is a periodic orbit.
- *Quadratic cones* (R. A. Smith; Sánchez; Feng–Wang–Wu). If `Q` is a quadratic form on a
  finite-dimensional real normed space that is negative definite on a subspace of dimension `k`
  and positive definite on a complement, then `{x | Q x ≤ 0}` is a cone of rank `k`, and a field
  `F` with `B(x − y, F x − F y + λ (x − y)) < 0` for all `x ≠ y`, where `B` is the bilinear form
  of `Q` and `λ` a real constant, is strongly monotone with respect to it. For `k = 2` the
  Poincaré–Bendixson theorem above applies.

The roadmap builds on Mathlib's flows and ω-limit sets, integral curves, convex cones, quadratic
forms and dimension theory. From [PoincareBendixson](../PoincareBendixson/README.md) it takes the
theory of limit sets and of internal chain transitivity for semiflows, the separation of a plane
by a Jordan curve, transversals and the Poincaré–Bendixson theory of a flow that is mapped
injectively into a plane, in particular the theorem that a compact chain transitive set
of such a flow without fixed points, each of whose points has a transversal, consists of
periodic orbits, the existence of transversals for differentiable orbits, and the reduction
of a solution
confined to a compact set to an orbit of a globally Lipschitz field. From Tau Ceti it takes the
flow of a globally Lipschitz field (`TauCeti.flowOfLipschitz`).

Layer 1 is linear geometry: conic sets, the rank of a set, solid and
complemented sets, and the two families of examples. Layer 2 defines monotone and strongly
monotone semiflows and proves the local lemmas. Layer 3 proves the theorems on the order
structure of ω-limit sets. Layer 4 passes to vector fields: strong monotonicity of a field,
criteria for it, and the reduction of ordered invariant sets to dimension `k`. Layer 5 proves the
Poincaré–Bendixson theorem for cones of rank 2 and its corollaries.

## Conventions

- **Spaces.** What is asked of `E` is stated layer by layer and is the least each uses.
  Sections 1.1 and 1.2 are over a general scalar ring or field and a module, with a topology
  where closures and interiors occur. Sections 1.3 and 1.4 are in a real normed space, finite-
  dimensional where a statement says so. Layers 2 and 3 use of `E` only that it is a Hausdorff
  topological additive group: they form differences, closures and interiors and never multiply
  by a scalar. Layer 4 is about ordinary differential equations in a finite-dimensional real
  normed space, except the topological form of 4.3. Sections 5.1 and 5.2 are in a real normed
  space of any dimension, which need not be complete: the norm is used to make the quotient by
  a closed subspace of codimension 2 a plane and, in 5.2, to differentiate curves. Sections 5.3
  and 5.4 are in finite dimension.
- **Conic sets.** For a set `s` in a module over `𝕜`, `IsConic 𝕜 s` means
  `∀ c : 𝕜, 0 < c → ∀ x ∈ s, c • x ∈ s` (1.1). In the literature such a set is a cone, in
  general not convex; microlocal analysis calls it conic. A set is *symmetric* when
  `∀ x ∈ s, −x ∈ s`, written out as a hypothesis as Mathlib does. A *symmetric conic* set is one
  with both properties; if it contains `0` it is invariant under multiplication by every
  scalar, which is Mathlib's
  [`MulAction.IsInvariantBlock 𝕜 s`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/GroupTheory/GroupAction/Blocks.html#MulAction.IsInvariantBlock)
  (it unfolds to `∀ c : 𝕜, c • s ⊆ s`), and conversely (1.1). No predicate for invariance under
  all scalars is introduced.
- **Rank.** `subspaceRank 𝕜 s` is the supremum, a `Cardinal`, of `Module.rank 𝕜 W` over the
  submodules `W` with `(W : Set M) ⊆ s` (1.2). It is `0` when `s` contains no submodule, that
  is when `0 ∉ s`.
- **Cones of rank `k`.** A *cone of rank `k`*, for `C : Set E` and `k : ℕ`, is a set with
  `IsClosed C`, `C.Nonempty`, `IsConic ℝ C`, `∀ v ∈ C, −v ∈ C` and `subspaceRank ℝ C = k`
  (Sánchez, Definition 1, p. 1980, in `ℝⁿ`; Feng–Wang–Wu, Definition 2.1; by 1.1 the first four
  say that `C` is closed, contains `0` and is invariant under all real scalars). It is a phrase
  of the prose and not a declaration: every statement carries those of the hypotheses that it
  uses, and many use fewer. A cone of rank `k` is not a `ConvexCone` unless it is a linear
  subspace. The
  *complementary cone* of `C` is `closure Cᶜ` (Sánchez's `Cᶜ`); it is written out, with `ᶜ`
  meaning the set complement.
- **The relation.** For `C : Set E`, write `u ∼ v` for `u − v ∈ C` and `u ≈ v` for
  `u − v ∈ interior C`. A set `S ⊆ E` is *ordered* (`IsOrderedWrt C S`) when `u ∼ v` for all
  `u, v ∈ S`, *strongly ordered* when `S.Pairwise fun u v ↦ u − v ∈ interior C`, and *unordered*
  when `S.Pairwise fun u v ↦ u − v ∉ C`. For sets, `A ∼ B` means `a ∼ b` for all `a ∈ A`,
  `b ∈ B`. These are written out with `C` in every formal statement; no notation is introduced in
  Lean. (Sánchez, Definitions 3 and 4, pp. 1980–1981; his *strongly balanced* sets are the unordered
  sets here, and his *balanced* sets, those without two strongly ordered points, are not used.)
- **Standing hypotheses on `C` in Layers 2 and 3.** `C` is closed and `−v ∈ C` for every
  `v ∈ C`. Where `0 ∈ C` is used it is stated, or follows from the existence of two related
  points. Every nonempty closed symmetric conic set satisfies all three; rank and conicity play
  no role in those layers.
- **Phase spaces.** The phase space is a Hausdorff topological space `X` with a continuous map
  `e : X → E`. A semiflow is `φ : Flow (AddSubmonoid.nonneg ℝ) X`, the convention of
  PoincareBendixson; the time monoid is written `ℝ₊`. For points of `X`, `x ∼ y` means
  `e x − e y ∈ C`, and a subset of `X` is ordered, strongly ordered or unordered when its points
  are so related, that is with `e x − e y` in place of `u − v` above; an injective `e` makes
  this the corresponding property of the image. A semiflow on a subset `D ⊆ E` is the case
  `X = ↥D`, `e = Subtype.val`; a flow `Φ : Flow ℝ E` is the case `Φ.restrictNonneg`, `e = id`.
  The map `e` is not assumed injective in Layers 2 and 3; Layer 5 assumes it injective on the
  closure of the forward orbit considered. An *equilibrium*
  of a semiflow is a point fixed by every time map (a fixed point, in the vocabulary of
  PoincareBendixson). The ω-limit set of `x : X` is `omegaLimit atTop φ {x}`, a subset of `X`,
  written `ω(x)`.
- **Precompact orbits.** The forward orbit of `x : X` is *precompact* when it is contained in a
  compact subset of `X`. For `X = ↥D`, a bounded orbit in a finite-dimensional space whose
  closure leaves `D` is not precompact.
- **Vector fields.** In Layers 4 and 5 a vector field is `F : E → E` with
  `LocallyLipschitzOn S F` for a set `S ⊆ E`; `S` need not be open. A forward solution is a
  curve `γ : ℝ → E` with `IsIntegralCurveOn γ (fun _ ↦ F) (Set.Ici 0)`, a complete solution one
  with `IsIntegralCurve γ (fun _ ↦ F)`, confinement to `K` is `Set.MapsTo γ (Set.Ici 0) K`, and
  the ω-limit set of a curve is `{y | MapClusterPt y atTop γ}`, as in PoincareBendixson.
- **Junk values.** If `interior C` is empty, a strongly monotone semiflow has no two distinct
  related points at any positive time, so no pseudo-ordered point; the theorems hold vacuously
  and no solidity hypothesis is added to them. If `C = E`, every semiflow is strongly monotone
  and every set is ordered. The averaged derivative in the definition of cooperativity (4.2) is
  a Bochner integral, which is `0` by convention when `E` is not complete; every theorem that
  uses cooperativity assumes finite dimension.

## Layer 1: conic sets, rank, and cones of rank k

### 1.1 Conic sets

This subsection is general: `𝕜` is an ordered semiring, or a linearly ordered field where
inverses are used, `M` and `N` are modules over it, and `s`, `t` are sets. Define

- `IsConic 𝕜 s : Prop := ∀ c : 𝕜, 0 < c → ∀ x ∈ s, c • x ∈ s`.

It is a predicate on sets, placed with the general theory of modules and not with dynamics, so
that other areas find it. Mathlib has no such predicate: `ConvexCone 𝕜 M` and `PointedCone 𝕜 M`
are bundled and convex. For invariance under all scalars Mathlib has two notions, and they are
used as they are: the predicate `MulAction.IsInvariantBlock 𝕜 s`, from the theory of blocks of a
group action but defined for any type acting on `M`, and the bundled `SubMulAction 𝕜 M`, which
has no closures, interiors or complements. Symmetry is the hypothesis `∀ x ∈ s, −x ∈ s`. Prove:

- *Relations.* The carriers of a `ConvexCone`, a `PointedCone` and a `Submodule` are conic.
  Over a linearly ordered field, a convex conic set is the carrier of a `ConvexCone`.
- *All scalars.* Over a linearly ordered field,
  `MulAction.IsInvariantBlock 𝕜 s ↔ IsConic 𝕜 s ∧ (∀ x ∈ s, −x ∈ s) ∧ (s.Nonempty → 0 ∈ s)`
  (`isInvariantBlock_iff_isConic`), and `MulAction.IsInvariantBlock 𝕜 s` if and only if `s` is
  the carrier of a `SubMulAction 𝕜 M`, over any scalars. A nonempty convex set with
  `MulAction.IsInvariantBlock 𝕜 s` is the carrier of a `Submodule`.
- *Membership.* Over a linearly ordered field: for a conic set, `c • x ∈ s ↔ x ∈ s` for
  `0 < c`; for a symmetric conic set the same for `c ≠ 0`, and `−x ∈ s ↔ x ∈ s`.
- *Set operations.* `Set.univ`, `∅` and `{0}` are conic and symmetric. Conicity is preserved by
  arbitrary unions and intersections, by pointwise negation and pointwise sums, by products
  `s ×ˢ t`, by `insert 0`, and by images and preimages under linear maps; so is symmetry. Over a
  linearly ordered field the complement of a conic set is conic, and the complement of a
  symmetric set is symmetric.
- *Topology.* In a topological vector space over `ℝ`: the closure, the interior and the
  frontier of a conic set are conic, and those of a symmetric set are symmetric;
  `0 ∈ interior s ↔ s = Set.univ` for conic `s`; a nonempty conic set has `0` in its closure, so
  a nonempty closed conic set contains `0` (`IsConic.zero_mem`). Consequently a nonempty closed
  set is conic and symmetric if and only if `MulAction.IsInvariantBlock ℝ s`. If `s` is conic
  and symmetric and `s ≠ Set.univ`, the complementary cone `closure sᶜ` is closed, nonempty,
  conic and symmetric; and so is `closure (interior s)` when `interior s` is nonempty.
- *Homogeneous functions.* If `f : M → N` satisfies `f (c • x) = c ^ n • f x` for all `c > 0`
  and `x`, the preimage under `f` of a conic set is conic. For a quadratic form `Q` over a
  linearly ordered field, `{x | Q x ≤ 0}`, `{x | 0 ≤ Q x}` and `{x | Q x = 0}` are conic and
  symmetric and contain `0`, because `Q (c • x) = c * c * Q x`.
- *The relation.* If `C` contains `0` and is symmetric, the relation `u ∼ v` is reflexive and
  symmetric and invariant under translation; over a linearly ordered field, if `C` is conic and
  symmetric and contains `0` it is invariant under multiplication by scalars.
  `IsOrderedWrt C S` is `S − S ⊆ C` for the pointwise difference, and it is monotone in `C`
  and antitone in `S`.

Conicity written out by hand, as the hypothesis `∀ t : ℝ, 0 < t → ∀ ξ ∈ Γ, t • ξ ∈ Γ`, is what
`IsConic ℝ Γ` unfolds to. Statements of the library that carry such a hypothesis, or such a
field of a structure, are restated with `IsConic ℝ`, as part of this subsection; lemmas on
negation, complements, sums, `insert 0`, `{0}` and `0 ∈ s` stated in that form become the
corresponding `IsConic` lemmas above.

**Checks.**
- The closed upper half plane of `ℝ²` is conic and not symmetric. The union of the two
  coordinate axes is conic and symmetric and not convex, and the relation it defines is not
  transitive: `(1, 0) ∼ (0, 0)` and `(0, 0) ∼ (0, 1)` but not `(1, 0) ∼ (0, 1)`.
- The open first quadrant is conic and does not contain `0`: closedness is needed for
  `0 ∈ s`. The empty set is closed, conic and symmetric and does not contain `0`: nonemptiness
  is needed.
- The complement of `{0}` is conic and symmetric and is not invariant under all scalars, since
  `0 • x = 0`: the clause `s.Nonempty → 0 ∈ s` of the characterization is needed.
- Over `𝕜 = ℤ` acting on `ℤ`, the set of positive integers is conic and not symmetric, and the
  set of even integers satisfies `MulAction.IsInvariantBlock ℤ`.
- "`0 ∈ closure s`" uses continuity of `c ↦ c • x`: on the module `ℝ` with the discrete
  topology, for which that map is not continuous, the set `(0, ∞)` is conic, nonempty and
  closed and does not contain `0`. The statement is made for topological vector spaces over
  `ℝ` only.

*Needs:* Mathlib `MulAction.IsInvariantBlock`, `SubMulAction`, `ConvexCone`, `PointedCone`,
`Submodule`, `QuadraticMap.map_smul`. (Proved here.)

### 1.2 The rank of a set

Let `𝕜` be a division ring and `M`, `N` modules over it. Define

`subspaceRank 𝕜 s : Cardinal := ⨆ W : {W : Submodule 𝕜 M // (W : Set M) ⊆ s}, Module.rank 𝕜 W`.

The family is bounded by `Module.rank 𝕜 M`, so the supremum is a least upper bound. Prove:

- `Module.rank 𝕜 W ≤ subspaceRank 𝕜 s` for every submodule `W ⊆ s`;
  `subspaceRank 𝕜 s ≤ c` if and only if every submodule inside `s` has rank at most `c`;
  `subspaceRank 𝕜 s ≤ Module.rank 𝕜 M`; monotonicity in `s`.
- `subspaceRank 𝕜 (W : Set M) = Module.rank 𝕜 W` for a submodule `W`; in particular
  `subspaceRank 𝕜 Set.univ = Module.rank 𝕜 M` and `subspaceRank 𝕜 {0} = 0`. If `0 ∉ s` then
  `subspaceRank 𝕜 s = 0`. Over a linearly ordered field, if `s` is conic and symmetric and
  `0 ∈ s`, then `subspaceRank 𝕜 s = 0 ↔ s ⊆ {0}`.
- *Attainment.* If `subspaceRank 𝕜 s = k` for a natural number `k` and `0 ∈ s`, there is a
  submodule `W ⊆ s` with `Module.finrank 𝕜 W = k` (a supremum of natural numbers bounded by
  `k` and equal to `k` is attained; for `k = 0` take `W = ⊥`).
- *Top rank.* If `M` is finite-dimensional and `0 ∈ s`, then
  `subspaceRank 𝕜 s = Module.finrank 𝕜 M` if and only if `s = Set.univ`.
- *Linear maps.* The modules `M` and `N` may lie in different universes, and the three
  statements that follow are given, as Mathlib does for `Module.rank`
  (`LinearEquiv.lift_rank_eq` and `LinearEquiv.rank_eq`), in a form with `Cardinal.lift` on both
  sides and in the form without it for one universe. For an injective linear `f : M → N`,
  `subspaceRank 𝕜 (f '' s) = subspaceRank 𝕜 s` (a submodule inside `f '' s` is the image of its
  preimage, which lies in `s`); in particular the rank is invariant under linear equivalences.
  For a surjective linear `f : M → N` and `t ⊆ N` with `0 ∈ t`,
  `subspaceRank 𝕜 (f ⁻¹' t) = subspaceRank 𝕜 t + Module.rank 𝕜 (LinearMap.ker f)`. (A submodule
  `V ⊆ f ⁻¹' t` has `f V ⊆ t` and `V ∩ ker f ⊆ ker f`; conversely `f ⁻¹' W` works for `W ⊆ t`;
  the supremum of the sums is the sum with the supremum by `Cardinal.ciSup_add`, the family
  being nonempty because `0 ∈ t`.)
- *Products.* For `s ⊆ M` and `t ⊆ N` with `0 ∈ s` and `0 ∈ t`,
  `subspaceRank 𝕜 (s ×ˢ t) = subspaceRank 𝕜 s + subspaceRank 𝕜 t`, with `Cardinal.lift` when
  the universes differ. (A submodule of the product lies in the product of its two
  projections.)

**Checks.**
- In `ℝ²`, the union of the two coordinate axes has rank 1, and so does the union of the closed
  first and third quadrants; the closed upper half plane has rank 1 as well, by the horizontal
  axis, although it is not symmetric: rank is defined for every set.
- In `ℝ³`, `{(x, y, z) | x² + y² ≥ z²}` has rank 2 and `{(x, y, z) | x² + y² ≤ z²}` has rank 1;
  each is the closure of the complement of the other.
- The unit sphere has rank `0`, and so has the unit ball: a submodule inside a bounded set is
  `⊥`. An affine line missing the origin has rank `0`.
- In an infinite-dimensional space the rank is an infinite cardinal for `s = Set.univ`; the
  statements with a natural number `k` are about `subspaceRank 𝕜 s = (k : Cardinal)`.
- An infinite rank need not be attained. In `ℓ²` with its standard basis `e₁, e₂, …`, the
  union of the subspaces `span {e₁}`, `span {e₂, e₃}`, `span {e₄, e₅, e₆}`, … is conic and
  symmetric and has rank `ℵ₀`, and every subspace inside it lies in one of them, because a sum
  of nonzero vectors of two of them lies in none.

*In Tau Ceti:* the statements of this section except the checks of the union of the two coordinate
axes, the closed upper half plane, the unit ball, and the union of subspaces of `ℓ²`, in
`TauCeti/LinearAlgebra/Dimension/SubspaceRank.lean`,
`TauCeti/Topology/Algebra/QuadraticForm/Cone.lean` and `TauCeti/Analysis/Convex/Cone/UnionNeg.lean`
(Tau Ceti `main` commit `38ecd6e11b535a4ee1ec5b05e4ee2c1908dacd99`): `TauCeti.subspaceRank`,
`TauCeti.subspaceRank_def`, `TauCeti.rank_le_subspaceRank`, `TauCeti.subspaceRank_le_iff`,
`TauCeti.subspaceRank_le_rank` and `TauCeti.subspaceRank_mono` define the rank and its basic bounds;
`TauCeti.subspaceRank_coe`, `TauCeti.subspaceRank_univ`, `TauCeti.subspaceRank_singleton_zero`,
`TauCeti.subspaceRank_eq_zero_of_zero_notMem` and `TauCeti.subspaceRank_eq_zero_iff` give the rank
of submodules and the rank-zero criteria. Attainment and top rank are
`TauCeti.exists_finrank_eq_of_subspaceRank_eq` and `TauCeti.subspaceRank_eq_finrank_iff`. Across
universes, linear maps are treated by `TauCeti.lift_subspaceRank_image_of_injective`,
`TauCeti.lift_subspaceRank_preimage_of_surjective` and `LinearEquiv.lift_subspaceRank_image`; in one
universe by `TauCeti.subspaceRank_image_of_injective`, `TauCeti.subspaceRank_preimage_of_surjective`
and `LinearEquiv.subspaceRank_image`. Products are `TauCeti.subspaceRank_prod` across universes and
`TauCeti.subspaceRank_prod'` in one universe. For the checks,
`ConvexCone.Salient.subspaceRank_union_neg` gives rank 1 for the union of a closed salient convex
cone with a nonzero vector and its negative, such as the closed first and third quadrants. The two
quadratic-cone ranks and their complementarity are general cases of
`QuadraticForm.subspaceRank_eq_and_isSolidOfRank_and_isComplementedOfRank_setOf_nonpos`,
`QuadraticForm.closure_compl_setOf_nonpos` and `QuadraticForm.closure_compl_setOf_nonneg`. The unit
sphere and an affine line missing the origin have rank 0 by
`TauCeti.subspaceRank_eq_zero_of_zero_notMem`, and the rank of the whole space is
`TauCeti.subspaceRank_univ`. The checks for the union of the two coordinate axes, the closed upper
half plane, the unit ball, and the union of subspaces of `ℓ²` showing that an infinite rank need not
be attained remain.

*Needs:* 1.1; Mathlib `Module.rank`, `Module.finrank`, `Submodule.finrank_mono`,
`LinearMap.ker`, `Cardinal.lift`, `Cardinal.ciSup_add`, `LinearEquiv.lift_rank_eq`. (Proved
here.)

### 1.3 Solid and complemented sets

Let `E` be a real normed space. Define, for `C : Set E` and `k : ℕ` (Sánchez, Definition 2,
p. 1980, for solidity; Feng–Wang–Wu, §2, p. 5, for both):

- `IsSolidOfRank C k`: there is a linear subspace `W` of dimension `k` with
  `W \ {0} ⊆ interior C` (the set is *`k`-solid*);
- `IsComplementedOfRank C k`: there is a closed linear subspace `H` with `E ⧸ H` of dimension
  `k` and `H ∩ C ⊆ {0}` (the set is *complemented*). In finite dimension every subspace is
  closed and this is the definition of Feng–Wang–Wu; in general closedness of `H` is what makes
  the quotient map `E → E ⧸ H` a continuous linear map onto a normed space of dimension `k`.

Prove:

- *Variation.* `IsSolidOfRank C k` is monotone in `C` and antitone in `k`, and
  `IsSolidOfRank C 0` always holds. `IsComplementedOfRank C k` is
  antitone in `C` and monotone in `k` for `k ≤ finrank ℝ E`, and for every `k` when `E` is
  infinite-dimensional (replace `H` by a closed subspace of `H` of finite codimension in it);
  `IsComplementedOfRank C 0 ↔ C ⊆ {0}`. Both are invariant under continuous linear equivalences.
- *Complementedness by a map.* `IsComplementedOfRank C k` if and only if there is a continuous
  linear surjection `Θ : E →L[ℝ] EuclideanSpace ℝ (Fin k)` with `Θ v = 0 → v = 0` for all
  `v ∈ C` (`isComplementedOfRank_iff_exists_continuousLinearMap`). This is the form consumers
  use: `H` is the kernel of `Θ`, and `Θ` is the quotient map `H.mkQL` followed by a linear
  isomorphism.
- *Bounds on the rank.* If `C` is `k`-solid and `0 ∈ C`, then `k ≤ subspaceRank ℝ C`, and
  `C` has nonempty interior when `k ≥ 1`. If `C` is complemented of rank `k`, then
  `subspaceRank ℝ C ≤ k`: a subspace inside `C` meets `H` only at `0`, so it embeds in
  `E ⧸ H`. In finite dimension, if `C` is `k`-solid then
  `subspaceRank ℝ (closure Cᶜ) ≤ finrank ℝ E − k`: a larger subspace meets `W` in a nonzero
  vector, which lies in `interior C`, disjoint from `closure Cᶜ`.
- In finite dimension, if `C` is conic and symmetric, `k`-solid and complemented of rank `k`, with
  `k < finrank ℝ E`, then `closure Cᶜ` is a cone of rank `finrank ℝ E − k`.
- *The projection.* Let `H` be as in `IsComplementedOfRank C k` and `Θ = H.mkQL : E →L[ℝ] E ⧸ H`
  the quotient map. For `v ∈ C`, `Θ v = 0` implies `v = 0`; so `Θ` is injective on every ordered
  set. If `W ⊆ C` is a linear subspace of dimension `k`, then `W` and `H` are complementary
  (`IsCompl`; `isCompl_of_subset_of_forall_mem_eq_zero`, which takes
  `finrank ℝ W = finrank ℝ (E ⧸ H)`, `W ⊆ C` and `H ∩ C ⊆ {0}` and no topology), topologically
  so (`Submodule.IsCompl.isTopCompl_of_finiteDimensional_quotient`), and `Θ` restricts to a
  linear isomorphism of `W` with `E ⧸ H`, through which `Θ` is the projection onto `W` along
  `H`. If `E` is finite-dimensional and `C` is closed and conic, there is `m > 0` with
  `m ‖v‖ ≤ ‖Θ v‖` for all `v ∈ C` (the continuous function `‖Θ v‖` is positive on the compact
  set `C ∩ Metric.sphere 0 1`; `exists_pos_le_norm_map_of_isConic`, for every continuous linear
  map that vanishes on `C` only at `0`), so the inverse of `Θ` on the image of an ordered set is
  Lipschitz.
- *Complementedness from the complementary cone.* For every set `C` in a topological space,
  `interior (closure Cᶜ) = (closure (interior C))ᶜ`. Hence, for `E` finite-dimensional of
  dimension `n` and `k ≤ n`,
  `IsSolidOfRank (closure Cᶜ) (n − k) ↔ IsComplementedOfRank (closure (interior C)) k`
  (`isSolidOfRank_closure_compl_iff`): a subspace `H` of dimension `n − k` has
  `H \ {0} ⊆ interior (closure Cᶜ)` exactly when `H ∩ closure (interior C) ⊆ {0}`. In
  particular, if `C = closure (interior C)` and `closure Cᶜ` is `(n − k)`-solid, then `C` is
  complemented of rank `k`; this holds whenever `C` is the closure of an open set, for instance
  for the quadratic cones of 1.4 with `k ≥ 1`, for `K ∪ −K` with `K` of nonempty interior, and
  for the complementary cone of any closed set. Without any hypothesis on the complementary
  cone, every conic symmetric set `C ≠ E` that contains `0` is complemented of rank `n − 1`
  (`IsConic.isComplementedOfRank_of_ne_univ`): a vector `v ∉ C` is not `0`, and the line through
  it meets `C` only at the origin.

**Checks.**
- In `ℝ³`, `C = {x² + y² ≥ z²}` is 2-solid (`W` the plane `z = 0`) and complemented of rank 2
  (`H` the `z`-axis); `Θ` is the vertical projection, and `m = 1/√2` for the Euclidean norm.
- The union of the two coordinate axes of `ℝ²` is complemented of rank 1 (`H` the diagonal) and
  not 1-solid: its interior is empty.
- A cone of rank 2 that is 2-solid, with 2-solid complementary cone, need not be complemented,
  although the closure of its interior is, by the equivalence above.
  In `ℝ⁴` let `Q x = x₃² + x₄² − x₁² − x₂²`, `f x = x₁³ + x₂³ + x₃³ + x₄³` and
  `C = {x | Q x ≤ 0} ∪ {x | f x = 0}`. Then `C` is closed, conic and symmetric. It contains the
  plane `x₃ = x₄ = 0` and no subspace `V` of dimension 3: if `V` met `{Q > 0}`, the cubic `f`
  would vanish on an open subset of `V`, hence on `V`, and substituting the equation of `V`
  shows that `f` vanishes on no hyperplane; otherwise `V ⊆ {Q ≤ 0}`, but `V` meets the plane
  `x₁ = x₂ = 0`, where `Q > 0` off the origin. So `C` has rank 2, and it is 2-solid since
  `{Q < 0}` is open. Since `{f ≠ 0}` is dense, `closure Cᶜ = {Q ≥ 0}`, with interior `{Q > 0}`,
  which is 2-solid by the plane `x₁ = x₂ = 0`. But the restriction of `f` to any plane `H` is a
  binary cubic form, which has a nontrivial real zero; so `H ∩ C ≠ {0}` for every plane `H`.
  Here `closure (interior C) = {Q ≤ 0} ≠ C`, and `{Q ≤ 0}` is complemented of rank 2 by the
  plane `x₁ = x₂ = 0`.
- Complementedness of rank `k` does not determine the rank: `{0}` is complemented of rank `k`
  for every `k ≤ finrank ℝ E`, and has rank `0`.
- The hypothesis `0 ∈ C` of the statement on rank `n − 1` is needed. In a space of dimension
  `n ≥ 1` the set `E \ {0}` is conic and symmetric and is not `E`, but every subspace `H ≠ ⊥`
  has nonzero points, all of which lie in it; so it is complemented of rank `k` only for
  `k = n`.
- In `ℝ³`, the `z`-axis is complemented of rank 1 by the plane `z = 0`. The set
  `{x² + y² ≥ z²}` is not complemented by any line through a nonzero point of it, for instance
  the `x`-axis: complementedness depends on `H`, and the definition asks only that some `H`
  exist.
- Closedness of `H` matters in infinite dimension: the kernel of a discontinuous linear
  functional has codimension 1 and is dense, and the quotient map is not continuous for any
  norm on the one-dimensional quotient.

*Needs:* 1.1, 1.2; Mathlib `IsCompl`, `Submodule.mkQL`, `Submodule.Quotient.normedAddCommGroup`,
`EuclideanSpace`, `interior_compl`, `closure_compl`,
`Submodule.IsCompl.isTopCompl_of_finiteDimensional_quotient`, `Module.finrank`,
`Submodule.finrank_sup_add_finrank_inf_eq`, `IsCompact.exists_isMinOn`. (Proved here.)

### 1.4 Two families of examples

**Cones of rank 1 from convex cones.** Let `K : ConvexCone ℝ E` be closed as a set, salient
(`K.Salient`, that is `K ∩ (−K) ⊆ {0}`) and not contained in `{0}`. Then `0 ∈ K` by 1.1. Prove:

- `(K : Set E) ∪ −(K : Set E)` is closed, conic and symmetric (1.1) and of rank 1
  (`subspaceRank_union_neg`). Route: it contains
  the line through any nonzero `v ∈ K`. If it contained a plane `V`, then `V \ {0}` would be the
  disjoint union of the nonempty relatively closed sets `V ∩ K \ {0}` and `V ∩ (−K) \ {0}`,
  contradicting the connectedness of a punctured plane.
- `interior (K ∪ −K) \ {0} = interior K ∪ −interior K`, and `K ∪ −K` is 1-solid if and only
  if `K` has nonempty interior. (A small ball around a nonzero point of the interior misses `0`,
  is connected, and is the disjoint union of its closed traces on `K` and `−K`. The point `0`
  is removed because for `E = ℝ` and `K = [0, ∞)` the union is all of `ℝ`.)
- If `E` is finite-dimensional it is complemented of rank 1: there is a linear functional that
  is positive on `K \ {0}`, and `H` is its kernel. Route: `K ∩ Metric.sphere 0 1` is compact,
  its convex hull is compact (Carathéodory, `convexHull_eq_union`) and does not contain `0`
  because `K` is salient, and `geometric_hahn_banach_point_closed` separates.
- A semiflow that preserves the order of `K` (`y − x ∈ K` implies `φ t y − φ t x ∈ K`) is
  monotone with respect to `K ∪ −K` in the sense of 2.1.

**Quadratic cones.** Let `E` be finite-dimensional, `Q : QuadraticForm ℝ E`, and `W`, `H`
complementary subspaces with `finrank ℝ W = k`, `Q w < 0` for nonzero `w ∈ W`, and `Q h > 0`
for nonzero `h ∈ H`. Prove:

- `{x | Q x ≤ 0}` is closed, conic and symmetric (1.1), of rank `k`, `k`-solid and complemented
  of rank `k`, with `W` and `H` as witnesses (`subspaceRank_setOf_quadraticForm_nonpos`); `Q` is
  nondegenerate; `{x | Q x < 0} ⊆ interior {x | Q x ≤ 0}`, with equality when `H ≠ ⊥`.
  (Feng–Wang–Wu, §6, for `k = 2`.)
- `{x | 0 ≤ Q x}` is a cone of rank `finrank ℝ E − k`, the closure of the complement of
  `{x | Q x ≤ 0}` when `0 < k < finrank ℝ E`.

**Checks.**
- `K = ℝ²₊`, the closed first quadrant: `K ∪ −K` is the union of the first and third
  quadrants, of rank 1, 1-solid, complemented by the antidiagonal.
- `K` a closed half plane is not salient, and `K ∪ −K = ℝ²` has rank 2: salience is needed.
- `Q (x, y, z) = z² − x² − y²` on `ℝ³` with `W` the plane `z = 0` and `H` the `z`-axis gives
  the cone of rank 2 of 1.2; `−Q` with the roles of `W` and `H` exchanged gives the cone of
  rank 1.
- `Q (x, y) = x y` on `ℝ²`: with `W` the antidiagonal and `H` the diagonal, `{x y ≤ 0}` is the
  union of the second and fourth closed quadrants, of rank 1.

*Needs:* 1.1, 1.2, 1.3; Mathlib `ConvexCone`, `ConvexCone.Salient`, `convexHull_eq_union`,
`geometric_hahn_banach_point_closed`, `QuadraticForm`, `QuadraticMap.polar`, `IsCompl`.

## Layer 2: monotone semiflows

In Layers 2 and 3, `E` is a Hausdorff topological additive group, `C ⊆ E` satisfies the
standing hypotheses, `X` is a Hausdorff space, `e : X → E` is continuous and `φ` is a semiflow
on `X`.

### 2.1 Monotone and strongly monotone semiflows

Define (Sánchez, Definition 5 and p. 1981, for semiflows of `C¹` fields on `ℝⁿ`;
Feng–Wang–Wu, Definition 2.2, for `k`-solid cones on a Banach space), for a flow `φ : Flow τ X`
over any time monoid `τ`, with an order where one is used:

- `IsMonotoneWrt φ e C`: for all `x, y : X` with `x ∼ y` and all `t`, `φ t x ∼ φ t y`;
- `IsStronglyMonotoneWrt φ e C`: for all `x, y : X` with `x ≠ y` and `x ∼ y` and all `t > 0`,
  `φ t x ≈ φ t y`.

Prove:

- A strongly monotone semiflow is monotone (`IsStronglyMonotoneWrt.isMonotoneWrt`), for every
  set `C`: for `x = y` the hypothesis `x ∼ y` already says `0 ∈ C`.
- Strong monotonicity pulls back along an injective map that intertwines the time maps: if
  `f : Y → X` is injective and `f (ψ t y) = φ t (f y)`, then `ψ` is strongly monotone through
  `e ∘ f`. Injectivity is needed, as a constant map onto a fixed point shows.
- *Passing to the closure of the interior.* If `C` is closed and `φ` is strongly monotone with
  respect to `C`, then `φ` is strongly monotone with respect to `closure (interior C)`
  (`IsStronglyMonotoneWrt.closure_interior`): that set is contained in `C`, and its interior
  contains `interior C`.
- (Feng–Wang–Wu, Remark 3.2.) If `φ` is strongly monotone, `x ≠ y`, `x ∼ y` and `τ > 0`,
  there are neighbourhoods `U` of `x` and `V` of `y` in `X` with `φ t u ∼ φ t v` for all
  `u ∈ U`, `v ∈ V` and `t ≥ τ`.
- (Feng–Wang–Wu, Lemma 4.1.) If `φ` is strongly monotone, `K₁, K₂ ⊆ X` are compact and
  disjoint and `K₁ ∼ K₂`, then for every `T > 0` there are open sets `U ⊇ K₁`, `V ⊇ K₂` of `X`
  with `φ t u ∼ φ t v` for all `u ∈ U`, `v ∈ V` and `t ≥ T`.
- If `φ` is strongly monotone, `S ⊆ X` is ordered and `φ t '' S = S` for some `t > 0`, then
  `S` is strongly ordered.
- If `φ` is monotone and `x ∼ y` fails for `φ t x`, `φ t y` at some time `t`, it fails at all
  earlier times: being unrelated is inherited backwards along pairs of orbits.

**Checks.**
- The flow `φ t x = e^(At) x` of a linear field `A` on a finite-dimensional `E` (Tau Ceti's
  `ContinuousLinearMap.flow`) is strongly monotone with respect to a set `C` if
  and only if `e^(At) (C \ {0}) ⊆ interior C` for all `t > 0`. For `A = diag(1, 1, −1)` on `ℝ³`
  and `C = {x² + y² ≥ z²}` this holds: `e^(At) (x, y, z) = (e^t x, e^t y, e^(−t) z)`.
- The identity flow on `E` is monotone with respect to every `C`, and strongly monotone exactly
  when `C \ {0} ⊆ interior C`. For a closed set containing `0` in a real normed space of
  dimension at least 2 this forces `C = {0}` or `C = E`, because `C \ {0}` is then open and
  closed in the connected set `E \ {0}`. The hypothesis `0 ∈ C` is needed: for `C = ∅` the
  condition holds vacuously.
- For `C = E` every semiflow is strongly monotone; for `C = {0}` and injective `e` also,
  vacuously.

*Needs:* Mathlib `Flow`, `interior`, `IsCompact.elim_finite_subcover`; Tau Ceti
`ContinuousLinearMap.flow` for the Check.

### 2.2 Pseudo-ordered and unordered orbits

Define `IsPseudoOrdered φ e C x`: there are times `s, t` with `φ s x ≠ φ t x` and
`φ s x ∼ φ t x` (Feng–Wang–Wu, Definition 2.3). A pseudo-ordered point is not an equilibrium.
A point that is not pseudo-ordered has an unordered forward orbit. Prove:

- If `φ` is strongly monotone, the set of pseudo-ordered points is open in `X`. Route: let
  `φ s x ≠ φ t x` be related. For small `r > 0` the points `φ (s + r) x` and `φ (t + r) x` are
  still distinct, by continuity, and the difference of their images is interior to `C`. Both
  properties are open conditions on `x`. The statement needs neither `0 ∉ interior C` nor the
  standing hypotheses on `C`.
- If `φ` is strongly monotone with respect to `C` and `x` is pseudo-ordered for `C`, then `x`
  is pseudo-ordered for `closure (interior C)` (`IsPseudoOrdered.closure_interior`), by the
  same advance by a small time.
- (Feng–Wang–Wu, Theorem D; `IsStronglyMonotoneWrt.sub_notMem_of_not_isPseudoOrdered`.) If `φ`
  is strongly monotone and `x` is not pseudo-ordered, then `ω(x)` is unordered: `p ∼ q` fails
  for all distinct `p, q ∈ ω(x)`. Route: if `p ≠ q` in `ω(x)` were related, 2.1 gives disjoint
  neighbourhoods `U`, `V` and `T` with `φ T '' U ∼ φ T '' V`; the orbit of `x` visits both, at
  times `t₁ ≠ t₂`, so `φ (t₁ + T) x ∼ φ (t₂ + T) x`. If these two points are distinct, `x` is
  pseudo-ordered. If they are equal, the orbit of `x` is eventually periodic, so `ω(x)` is
  contained in the forward orbit, which is unordered. The statement needs no precompactness and
  no hypothesis on `C`, not even the standing ones: the neighbourhoods of 2.1 (Remark 3.2) exist
  for every set `C`, since for distinct related `p`, `q` the difference `e (φ τ p) − e (φ τ q)`
  lies in the open set `interior C` and monotonicity carries the relation to later times, and a
  pseudo-ordered point asks for two related points in either order.

**Checks.**
- For the linear flow `(e^t x, e^t y, e^(−t) z)` and `C = {x² + y² ≥ z²}`: a point with
  `(x, y) ≠ 0` is pseudo-ordered; a point `(0, 0, z)`, `z ≠ 0`, is not, and its forward orbit,
  on the `z`-axis, is unordered.
- For a classical strongly monotone flow (`C = K ∪ −K`), a pseudo-ordered orbit is one that
  contains two points comparable in the order of `K`.

*Needs:* 2.1; PoincareBendixson 1.1.

## Layer 3: the order structure of limit sets

In this layer `φ` is strongly monotone with respect to `C` through `e`. For a point `x` with
precompact forward orbit on whose ω-limit set the time maps are injective
(`∀ t, Set.InjOn (φ t) (ω(x))`), PoincareBendixson 1.3 gives the flow `ψ : Flow ℝ ↥(ω(x))`
extending `φ`, that is with `ψ t p = φ t p` for `t ≥ 0`; orbits, α-limit sets and invariance
inside `ω(x)` refer to `ψ`. Conversely, a flow on `ω(x)` extending `φ` makes the time maps
injective there and is unique, so the statements below take `ψ` as a hypothesis in place of
injectivity. Such a flow is the flow extension of Feng–Wang–Wu (Definition 2.4), whose
existence is their assumption (A2); injectivity holds for semiflows generated by locally
Lipschitz vector fields (4.1).

### 3.1 Non-wandering points

A point `x : X` is *non-wandering* when for every neighbourhood `U` of `x` in `X` and every
time `T` there are `y ∈ U` and `t ≥ T` with `φ t y ∈ U`. Every point of the ω-limit set of any
point is non-wandering. Prove (Feng–Wang–Wu, Proposition 3.1):

- If `x` is non-wandering and `x ∼ φ T x`, `x ≠ φ T x` for some `T > 0`, then the closure of
  the forward orbit of `x` is ordered.
- *Periodic orbits.* (Sánchez, Proposition 2, p. 1982, for cooperative fields.) If
  `φ T x = x` for some `T > 0`, the forward orbit of `x` is either strongly ordered or
  unordered. (A periodic point is non-wandering; if two distinct points of the orbit are
  related the first bullet makes the orbit ordered, and 2.1 makes it strongly ordered.)

Route: let `T₁` be the supremum of the `t ≥ T` such that `x ∼ φ s x` for all `s ∈ [T, t]`. If
`T₁ < ∞` and `φ T₁ x ≠ x`, the neighbourhoods of 2.1 at the pair `(x, φ T₁ x)` and the returns
of nearby points to `x` give `x ∼ φ (T₁ + s) x` for small `|s|`, contradicting the choice of
`T₁`; this is the argument of the source. If `T₁ < ∞` and `φ T₁ x = x`, the orbit is periodic
and one argues directly: the set `A` of `s ≥ 0` with `x ∼ φ s x` is closed and invariant under
adding periods, and by monotonicity and periodicity `s ∈ A` gives `p ∼ φ s p` for every `p` on
the orbit; if moreover `φ s x ≠ x`, strong monotonicity and periodicity give `p ≈ φ s p` for
all `p` on the compact orbit, hence `s' ∈ A` for `s'` near `s`. So `A` is open and closed in
the complement of the set of periods, it contains `T`, and therefore it contains everything
between two consecutive periods; `A = [0, ∞)`. The same argument run downwards from `T` shows
`x ∼ φ s x` for `0 < s ≤ T`. Then `φ a x ∼ φ b x` for all `a, b` by monotonicity, and the
closure is ordered because `C` is closed.

**Checks.**
- For the rotation flow on `ℂ = ℝ²` with `C = ℝ²`, every orbit is ordered.
- The hypothesis `x ≠ φ T x` matters. On `ℂ × ℂ` let `F (u, v) = (u, i v)`, with flow
  `φ t (u, v) = (e^t u, e^(it) v)`, and `C = {(u, v) | ‖v‖ ≤ ‖u‖}`, the quadratic cone of
  `Q (u, v) = ‖v‖² − ‖u‖²`, of rank 2. The flow is strongly monotone: if
  `‖dv‖ ≤ ‖du‖` and `(du, dv) ≠ 0` then `du ≠ 0`, so `‖e^(it) dv‖ = ‖dv‖ < e^t ‖du‖` for
  `t > 0`. The point `x = (0, 1)` is periodic of period `2π` and `x ∼ φ (2π) x` holds
  trivially, but its orbit, the unit circle of the plane `u = 0`, is unordered: the difference
  of two of its points is `(0, d)` with `d ≠ 0`. (After Sánchez, p. 1989.)

*Needs:* 2.1.

### 3.2 Orbit closures in a limit set

Prove (Feng–Wang–Wu, Theorem A):

- Let `x` be pseudo-ordered and `ψ` a flow on `ω(x)` extending `φ`. Then for every `p ∈ ω(x)`
  the closure of the `ψ`-orbit of `p` is ordered
  (`IsStronglyMonotoneWrt.isOrderedWrt_closure_orbit`). No compact set containing the forward
  orbit is assumed, and `0 ∈ C` follows from the hypotheses.

Route. Let `a = φ t₁ x` and `b = φ t₂ x` be distinct and related, `t₁ < t₂`, and put
`L = t₂ − t₁`, so `b = φ L a`. Let `q = ψ s p` be a point of the orbit of `p` that is not an
equilibrium; it is a cluster point of `τ ↦ φ τ a`. Along a net of times `τ` with `φ τ a → q`
one has `φ τ b = φ L (φ τ a) → φ L q`, and `q ∼ φ L q` because `C` is closed. If these two
points are distinct, take `T = L`. If they are equal, apply 2.1 at the pair `(a, b)`, which is
distinct and related: there are neighbourhoods `U` of `a` and `V` of `b` with `φ t u ∼ φ t v`
for `t ≥ 1`. For small `r ≥ 0` the point `φ r a` lies in `U`, so `φ (τ + r) a ∼ φ τ b` for
`τ ≥ 1` and `0 ≤ r ≤ δ`, and in the limit `φ r q ∼ φ L q = q` for `0 ≤ r ≤ δ`. Since `q` is
not an equilibrium there is `T ∈ (0, δ]` with `φ T q ≠ q`. In both cases `q ∼ φ T q` and
`q ≠ φ T q` for some `T > 0`, and `q` is non-wandering, so by 3.1 the closure of the forward
orbit of every `ψ s p` is ordered. Two points of the closure of the full orbit are limits of
pairs lying on a common forward orbit, so they are related. The lemma of 2.1 is applied at the
original pair `(a, b)` and both orbits are then advanced by a common time; it may not be applied
at a later pair, since two points of a semiflow can merge.

**Checks.**
- Merging does occur. On `X = [0, ∞) ⊆ ℝ` let `φ t x = max (x − t) 0` and `C = ℝ`. The semiflow
  is strongly monotone, the ω-limit set of every point is `{0}`, on which the time maps are
  injective, and for `x = 1/2` the points at times `0` and `1/4` are distinct and related,
  while one unit of time later both are `0`.

*Needs:* 2.1, 2.2, 3.1; PoincareBendixson 1.1, 1.3.

### 3.3 The trichotomy

Let `x` be pseudo-ordered with precompact forward orbit, and `ψ` a flow on `ω(x)` extending
`φ`. Prove:

- (Feng–Wang–Wu, Lemma 4.2.) If `A ⊆ ω(x)` is compact and invariant and some
  `a ∈ ω(x) \ A` has `a ∼ A`, then `A ∼ ω(x)`, and moreover there is a time `s₀` with
  `φ s x ∼ A` for all `s ≥ s₀`. This statement does not use that `x` is pseudo-ordered.
- (Feng–Wang–Wu, Theorem B; `IsStronglyMonotoneWrt.omegaLimit_trichotomy`.) One of the
  following holds:
  1. `ω(x)` is ordered;
  2. `ω(x)` is unordered and consists of equilibria;
  3. there is a nonempty closed ordered set `B ⊆ ω(x)`, invariant under `ψ` (Mathlib's
     `IsInvariant ψ B`) and with `B ≠ ω(x)`, such that for every `p ∈ ω(x) \ B` the α-limit set
     and the ω-limit set of `p` under `ψ` are contained in `B` and the α-limit set of `p`
     consists of equilibria.
- *Corollary.* If `ω(x)` contains no equilibrium, then `ω(x)` is ordered
  (`IsStronglyMonotoneWrt.isOrderedWrt_omegaLimit`), and it is strongly ordered (2.1).

Route (Feng–Wang–Wu, §4). Write `Ω = ω(x)` and, for `a ∈ Ω`, `O(a)` for the `ψ`-orbit of `a`
and `Ō(a)` for its closure, a compact invariant set that is ordered by 3.2. If `Ō(a) = Ω` for
some `a`, the first alternative holds; assume from now on that `Ō(a) ≠ Ω` for every `a`. Call
`Ō(a)` *of the first kind* when `Ō(a) ∼ Ω` and *of the second kind* otherwise, and let
`B = {b ∈ Ω | ∀ t : ℝ, ψ t b ∼ Ω}`, the union of the orbit closures of the first kind; `B` is
closed and invariant and `B ∼ Ω`, so `B` is ordered. The following statements are proved in
this order.

1. (Proposition 4.4.) If `Ō(a)` is of the second kind, then `B ⊆ Ō(a)` and `B ≠ Ō(a)`. Of two
   distinct orbit closures of the second kind, neither contains the other. Both follow from
   the first bullet above (Lemma 4.2) and 3.2.
2. (Lemma 4.6.) Let `a₁, a₂ ∈ Ω` be unrelated and `tₖ → ∞` with `ψ (−tₖ) aᵢ → bᵢ`. If
   `b₁ ≠ b₂` then `b₁` and `b₂` are unrelated, no point of `O(b₁)` is related to `b₂`, and no
   point of `O(b₂)` is related to `b₁`. The second assertion uses `b₂ ∉ O(b₁)`, which follows
   from the first because `Ō(b₁)` is ordered (3.2); the source applies its Remark 3.2 to
   `ψ (±G) b₁` and `b₂` without noting that the two points differ. Route for the second
   assertion: let `Γ(c₁, c₂)` be the supremum of the `r ≥ 0` such that `ψ s c₁` is unrelated
   to `c₂` for all `|s| ≤ r`. The function `t ↦ Γ(ψ (−t) a₁, ψ (−t) a₂)` is nondecreasing
   (2.1, backward inheritance), and its supremum is at least `Γ(b₁, b₂)` because being
   unrelated is an open condition. If `Γ(b₁, b₂) = G` were finite, one of `ψ (±G) b₁` would be
   related to `b₂` and distinct from it, and 2.1 at that pair would relate
   `ψ (−t ± (G − η)) a₁` to `ψ (−t) a₂` for small `η > 0` and arbitrarily large `t`, contrary to
   the previous sentence.
3. (Lemma 4.3 (ii).) Let `a₁, a₂ ∈ Ω` be unrelated and `tₖ → ∞` with `ψ (−tₖ) a₁ → c` and
   `ψ (−tₖ) a₂ → c`. Then `c` is an equilibrium. Route: being unrelated is an open condition,
   so there is `δ > 0` such that `ψ σ₁ a₁` and `ψ σ₂ a₂` are unrelated for all
   `|σ₁|, |σ₂| ≤ δ`, and by backward inheritance (2.1), applied to each such pair,
   `ψ (−tₖ + σ₁) a₁` and `ψ (−tₖ + σ₂) a₂` are unrelated for all `k`. If `ψ s₁ c` and `ψ s₂ c`
   were distinct and related for some `|s₁|, |s₂| ≤ δ/2`, then for small `ε > 0` the difference
   of `ψ (s₁ + ε) c` and `ψ (s₂ + ε) c` would be interior to `C`, and so would that of
   `ψ (−tₖ + s₁ + ε) a₁` and `ψ (−tₖ + s₂ + ε) a₂` for large `k`, which are unrelated. So any two
   distinct points among the `ψ s c`, `|s| ≤ δ/2`, are unrelated; if `c` were not an
   equilibrium there would be two distinct ones, and they are related by 3.2.
4. (Lemma 4.7.) If `a, b ∈ Ω` are related and `Ō(a) ∩ Ō(b) = ∅`, then some orbit closure is
   of the first kind. Route: take `tₖ → ∞` with `φ tₖ a → z₁` and `φ tₖ b → z₂`; then
   `z₁ ∼ z₂` and `z₁ ≠ z₂`. Let `Γ*(c₁, c₂)` be the supremum of the `r ≥ 0` with
   `c₁ ∼ ψ s c₂` for all `|s| ≤ r`. Then `t ↦ Γ*(φ t a, φ t b)` is nondecreasing and bounded
   by `Γ*(z₁, z₂)`, because `C` is closed; and if `Γ*(z₁, z₂)` were finite, 2.1 applied to
   `z₁` and the compact orbit segment of `z₂` would push `Γ*(φ t a, φ t b)` beyond it. So
   `z₁ ∼ O(z₂)`, and the first bullet gives `Ō(z₂) ∼ Ω`.
5. (Proposition 4.5.) Suppose `B ≠ ∅` and `Ω` is not ordered. Then there are at least two
   distinct orbit closures of the second kind, and for each `Ō(a₁)` of the second kind there
   are another one, `Ō(a₂)`, and points on the two orbits that are unrelated; call them `a₁`
   and `a₂` again. (By step 1, `O(a₂) ⊄ Ō(a₁)`; a point `z ∈ O(a₂) \ Ō(a₁)` is not related to
   all of `Ō(a₁)`, by the first bullet, so by openness it is unrelated to a point of `O(a₁)`.)
   If `ψ (−tₖ) a₁ → c₁` and `ψ (−tₖ) a₂ → c₂`, then `c₁ = c₂`: otherwise step 2
   and the first bullet give `Ō(aᵢ) = α(aᵢ)`, and a point `b ≠ a₁` with `ψ (−τₖ) a₁ → a₁`,
   `ψ (−τₖ) a₂ → b`, to which step 2 applies (`b ∉ O(a₁)` because `a₁` and `a₂` are unrelated
   while `Ō(a₂)` is ordered); relating `a₁` to a point of `B ⊆ Ō(b)` by 2.1 then contradicts
   it. Hence `α(a₁) = α(a₂)`, this set consists of equilibria by step 3, it is a proper
   subset of `Ō(a₁)` by step 1, and by the first bullet it is related to `Ω`, so it lies in
   `B`. Then `a₁ ∼ α(a₂)` and 2.1 give `φ t a₁ ∼ a₂` for large `t`, so `ω(a₁) ∼ a₂`, and the
   first bullet gives `ω(a₁) ∼ Ω`, that is `ω(a₁) ⊆ B`. This is the third alternative.
6. (Proposition 4.8.) Suppose `B = ∅`. By step 1 two distinct orbit closures are disjoint, and
   by step 4 points of distinct orbit closures are unrelated. Every orbit closure is a minimal
   set. No orbit closure is open in `Ω`, since `Ω` is connected (PoincareBendixson 1.2) and
   is not an orbit closure; by minimality this means that every neighbourhood of every
   `a ∈ Ω` contains points of `Ω` outside `Ō(a)`. If `a ∈ Ω` were not an equilibrium, take
   `T > 0` with `ψ T a ≠ a`; these two points are related by 3.2, so by 2.1 the points near
   `ψ T a` are related to `a` after a common positive time, among them points of other orbit
   closures. This is a contradiction, so `Ω` consists of equilibria, and it is unordered by
   step 4. This is the second alternative.

The corollary follows because `Ω` is nonempty, which excludes the second alternative, and
because in the third alternative the α-limit set of a point of `Ω \ B` is a nonempty set of
equilibria.

Steps 2 and 4 can be merged into one statement, with the same proof: for two points `p`, `q`
of `Ω` with disjoint orbits that are limits, along a filter below `atTop` or `atBot`, of two
orbits of `ψ`, the set of pairs `(r₁, r₂) ∈ ℝ × ℝ` with `ψ r₁ p ∼ ψ r₂ q` is open and closed.

**Checks.**
- For the linear flow `(e^t x, e^t y, e^(−t) z)` and `C = {x² + y² ≥ z²}`, the precompact
  forward orbits are those on the `z`-axis, none of which is pseudo-ordered (2.2), so the
  theorem says nothing; for the field of the Check of 5.3, `ω(x)` is a periodic orbit in the
  plane `w = 0`, which is ordered: the first alternative.
- An ω-limit set consisting of one equilibrium satisfies the first two alternatives
  simultaneously; the alternatives are not exclusive.
- Without strong monotonicity the corollary fails: for `C = {x² + y² ≥ z²}` in `ℝ³` and the
  flow that rotates about the `x`-axis, the orbit of `(0, 1, 0)` is the unit circle of the
  plane `x = 0`; it is pseudo-ordered, since `(0, 1, 0) ∼ (0, −1, 0)`, it is its own ω-limit
  set, it contains no equilibrium, and it is not ordered, since
  `(0, 1, 0) − (0, 1/2, √3/2) = (0, 1/2, −√3/2) ∉ C`. This flow is not monotone with respect
  to `C`.

*Needs:* 2.1, 2.2, 3.1, 3.2; PoincareBendixson 1.1, 1.2, 1.3; Mathlib `IsInvariant`.

## Layer 4: strongly monotone vector fields

In this layer `E` is a finite-dimensional real normed space, `S ⊆ E`, and `F : E → E` with
`LocallyLipschitzOn S F`, except where a statement says that it needs less.

### 4.1 Strong monotonicity of a field and the semiflow on an orbit closure

Define `IsStronglyMonotoneOn F C S`: for every `T > 0` and all curves `u, v : ℝ → E` that are
integral curves of `F` on `Set.Icc 0 T` with values in `S` there, if `u 0 ≠ v 0` and
`u 0 ∼ v 0` then `u t ≈ v t` for all `t ∈ Set.Ioc 0 T`. It is antitone in `S`. Prove:

- If `C` is closed and `IsStronglyMonotoneOn F C S`, then
  `IsStronglyMonotoneOn F (closure (interior C)) S`, and a forward solution in `S` that is
  pseudo-ordered for `C` is pseudo-ordered for `closure (interior C)`: the difference of two
  distinct related points of it is interior to `C` a short time later, and the two points are
  still distinct then.

- If `φ : Flow ℝ E` is generated by `F` in the sense of PoincareBendixson 8.2 (so
  `S = Set.univ`), then `IsStronglyMonotoneOn F C Set.univ` if and only if
  `IsStronglyMonotoneWrt φ.restrictNonneg id C`.
- *The semiflow on an orbit closure.* Let `γ` be a forward solution with values in a compact
  set `K₀ ⊆ S`, and `K = closure (γ '' Set.Ici 0)`. Let `G` be the globally Lipschitz field
  equal to `F` on `K₀` given by PoincareBendixson 8.3. Then `K` is forward invariant under
  `TauCeti.flowOfLipschitz G`, and the restriction is a semiflow `φ` on `K`
  (`Flow.restrictNonneg`, `Flow.restrict`) such that: `φ t (γ s) = γ (s + t)` for `s, t ≥ 0`;
  every forward orbit of `φ` is a forward solution of `F` with values in `K`; the time maps of
  `φ` are injective; `φ` does not depend on the choice of `G`; the image in `E` of
  `omegaLimit atTop φ {γ 0}` is `{y | MapClusterPt y atTop γ}`; and the flow `ψ` on that
  ω-limit set that extends `φ` is the restriction of `TauCeti.flowOfLipschitz G`, whose orbits
  there are complete solutions of `F`.
- If `IsStronglyMonotoneOn F C S`, the semiflow `φ` on `K` is strongly monotone with respect
  to `C` through `Subtype.val`; the point `γ 0` is pseudo-ordered for `φ` if and only if
  `γ s ≠ γ t` and `γ s ∼ γ t` for some `s, t ≥ 0`; an equilibrium of `φ` is a zero of `F` in `K`.
- If `F (γ τ) ∈ interior C` and `F (γ τ) ≠ 0` for some `τ ≥ 0`, and `C` is conic, then `γ` is
  pseudo-ordered in this sense: `(γ (τ + h) − γ τ) / h` lies in the open set `interior C` for
  small `h > 0`. (In Sánchez's terms, §3, p. 1982, a solution *of type I*, one whose velocity
  is eventually interior to `C`, is pseudo-ordered.)

**Checks.**
- `F x = A x` linear: `IsStronglyMonotoneOn F C Set.univ` is the condition
  `e^(At) (C \ {0}) ⊆ interior C` for `t > 0` of the Check of 2.1.
- `S` a single point `{p}` with `F p = 0`: the only solutions in `S` are constant, and the
  field is strongly monotone on `S` for every `C`.

*Needs:* 1.1, 2.1, 2.2; PoincareBendixson 1.1, 1.3, 8.2, 8.3; Mathlib `IsIntegralCurveOn`,
`Flow.restrict`, `Flow.restrictNonneg`; Tau Ceti `TauCeti.flowOfLipschitz`.

### 4.2 Criteria for strong monotonicity

Let `Q : QuadraticForm ℝ E`, `C = {x | Q x ≤ 0}`, and `B` the symmetric bilinear form with
`B(x, x) = Q x` (half of `QuadraticMap.polar Q`). No subspaces `W`, `H` and no definiteness are
assumed in this subsection; they enter only through 1.4, when the rank of `C` is wanted. Prove:

- *Quadratic cones.* (Feng–Wang–Wu, Proposition 6.1; the hypothesis there is written for all
  `x, y` and is meant for `x ≠ y`.) Suppose there is a real `λ`, of either sign, with
  `B(x − y, F x − F y + λ • (x − y)) < 0` for all `x ≠ y` in `S`. Then
  `IsStronglyMonotoneOn F C S` (`isStronglyMonotoneOn_of_polar_neg`), for every map `F`, with
  no Lipschitz hypothesis. Route: for two solutions `u, v` in `S`, the function
  `g t = e^(2λt) Q(u t − v t)` has derivative
  `2 e^(2λt) B(u − v, F u − F v + λ (u − v))`, which is nonpositive, and negative where
  `u t ≠ v t`. If `u 0 ≠ v 0` and `g 0 ≤ 0`, then `g` is negative just after `0` and
  nonincreasing, so negative at all positive times, and the open set `{x | Q x < 0}` lies in
  `interior C`.
- *Differential form.* If `S` is open and convex, `F` is continuously differentiable on `S`,
  and `B(z, fderiv ℝ F x z) + λ Q z < 0` for all `x ∈ S` and all `z ≠ 0`, then the hypothesis
  of the previous bullet holds, by integrating along the segment from `y` to `x`. In
  coordinates with `Q z = zᵀ P z` the condition is that `P DF(x) + DF(x)ᵀ P + 2λ P` is negative
  definite for every `x ∈ S`.
- *Cooperativity.* (Sánchez, Definition 6 and Proposition 1, p. 1982, for `S = ℝⁿ`.) For two
  integral curves `u, v` of `F` in `S` on `[0, T]`, which may be equal, put
  `A(t) = ∫₀¹ fderiv ℝ F (v t + s • (u t − v t)) ds`; for `u = v` this is `fderiv ℝ F (u t)`.
  Call `F` *`C`-cooperative on `S`* (`IsCooperativeOn F C S`, for an arbitrary set `C`) when,
  for all such `u`, `v`, `T`, every solution `w` on `[0, T]` of the linear equation
  `w' = A(t) w` with `w 0 ∈ C \ {0}` has `w t ∈ interior C` for `0 < t ≤ T`. The definition is
  antitone in `S`. If `S` is open and convex and `F` is continuously differentiable on `S`, a
  `C`-cooperative field is strongly monotone on `S`
  (`IsCooperativeOn.isStronglyMonotoneOn`): the difference `u − v` solves that equation.
- *Velocities of a cooperative field.* (Sánchez, §3, p. 1982.) Let `S` be open and `F`
  continuously differentiable on `S`; convexity is not needed. If `F` is `C`-cooperative on `S`
  and `γ` is a forward solution with values in `S` and `F (γ τ) ∈ C \ {0}` for some `τ ≥ 0`,
  then `F (γ t) ∈ interior C` (`IsCooperativeOn.mem_interior_of_mem`) and `F (γ t) ≠ 0` for all
  `t > τ`; in particular, for conic `C`, `γ` is pseudo-ordered (4.1). Route: `w t = F (γ t)` is
  the derivative of `γ` and solves `w' = fderiv ℝ F (γ t) w`, the linear equation of the pair
  `u = v = γ`.
- *The pointwise criterion for quadratic cones.* (Sánchez, Proposition 7, p. 1988.) Let `S` be
  open and convex and `F` continuously differentiable on `S`. If `B(ξ, fderiv ℝ F x ξ) < 0` for
  every `x ∈ S` and every `ξ ≠ 0` with `Q ξ = 0`, then `F` is `{x | Q x ≤ 0}`-cooperative on `S`
  (`isCooperativeOn_of_polar_neg_of_eq_zero`). Route: for a solution `w` of `w' = A(t) w` with
  `w 0 ≠ 0`, the function `a t = Q (w t)` has
  `a' t = 2 ∫₀¹ B(w t, fderiv ℝ F (v t + s • (u t − v t)) (w t)) ds`, which is negative whenever
  `a t = 0`; so `a 0 ≤ 0` gives `a t < 0` for `t > 0`, and `w t` lies in the open set
  `{x | Q x < 0} ⊆ interior C`. The hypothesis holds as soon as for every `x ∈ S` there is a
  real `λ(x)` with `B(ξ, fderiv ℝ F x ξ) + λ(x) Q ξ < 0` for all `ξ ≠ 0` (Sánchez's
  condition (8), p. 1989: `P DF(x) + DF(x)ᵀ P + 2λ(x) P` negative definite); with `λ`
  independent of `x` this is the hypothesis of the second bullet. R. A. Smith's condition is
  the stronger, uniform form recorded in 5.4.

**Checks.**
- `F (z, w) = (f z, −μ w)` on `ℂ × ℝ`, where `f` is a field on `ℂ` with Lipschitz constant `L`
  for the Euclidean norm and `μ > L`, with `Q (z, w) = w² − ‖z‖²`: for `d = (dz, dw)`,
  `B(d, ΔF + λ d) ≤ (L − λ) ‖dz‖² + (λ − μ) dw²`, negative for `d ≠ 0` when `L < λ < μ`. So
  `F` is strongly monotone with respect to `{‖z‖² ≥ w²}`, a cone of rank 2.
- The constant `λ` may be negative: for `F = A` linear with `A = diag(1, 1, −1)` and
  `Q = z² − x² − y²`, `B(d, A d + λ d) = −(1 + λ)(dx² + dy²) − (1 − λ) dz²`, negative for
  `−1 < λ < 1`.
- For a linear field `F = A` the pointwise criterion reads `B(ξ, A ξ) < 0` on the null cone
  of `Q`. For `A = diag(1, 1, −1)` and `Q = z² − x² − y²` one has
  `B(ξ, A ξ) = −(ξ₁² + ξ₂² + ξ₃²)`, negative for every `ξ ≠ 0`.
- Sánchez's example (p. 1989). On `ℝ² × ℝᵐ` let `F (u, v) = (α u, G v)` with `G` Lipschitz
  with constant `L` for the Euclidean norm and `α > L`, and `Q (u, v) = ‖v‖² − ‖u‖²`. For
  `d = (du, dv)`, `B(d, ΔF + λ d) ≤ (L + λ) ‖dv‖² − (α + λ) ‖du‖²`, negative for `d ≠ 0` when
  `−α < λ < −L`. So `F` is strongly monotone with respect to `{‖v‖ ≤ ‖u‖}`, a cone of rank 2,
  whatever the dynamics of `G`. The subspace `u = 0` is invariant and unordered and carries
  the flow of `G`; every other solution is unbounded.
- For `Q x = ‖x‖²` on a Euclidean space, the hypothesis with `λ = 0` is
  `⟨x − y, F x − F y⟩ < 0`; the cone is `{0}`, and strong monotonicity holds vacuously.

*Needs:* 1.1, 4.1; Mathlib `QuadraticMap.polar`, `fderiv`, `intervalIntegral`.

### 4.3 Reduction of ordered invariant sets to dimension k

Let `C` be closed with `IsComplementedOfRank C k`, `H` a closed subspace as in that definition
and `Θ = H.mkQL : E →L[ℝ] E ⧸ H`, a continuous linear map onto a normed space of dimension `k`
that vanishes on `C` only at `0` (1.3). Prove:

- *Topological form.* (The last assertion of Theorem B of Feng–Wang–Wu.) Here `E` is any real
  normed space. Let `Y` be a compact Hausdorff space with a flow `ψ : Flow ℝ Y` and
  `e : Y → E` continuous and injective with `e '' Set.univ` ordered. Then `Θ ∘ e` is a
  homeomorphism of `Y` onto the compact set `A = Θ '' (e '' Set.univ)` (a continuous injection
  of a compact space into a Hausdorff space), and it carries `ψ` to a flow on `A`, a compact
  subset of a space of dimension `k`. No flow on a neighbourhood of `A` is asserted.
- *Rank one.* If `k = 1`, such a `Y` contains no periodic orbit: the orbit of a periodic point
  that is not fixed is a Jordan curve (PoincareBendixson 3.1), and no subset of a line is one.
  With 3.1 it follows that a periodic orbit of a semiflow that is strongly monotone with
  respect to a set complemented of rank 1 through an injective `e`, for instance with respect
  to `K ∪ −K` for `K` as in 1.4, is unordered: if two of its points were related, 3.1 would make
  the whole orbit ordered. This is
  the classical fact that a strongly monotone flow has no periodic orbit containing two
  comparable points.
- *Fields.* (Hirsch–Smith, Theorem 3.17, to which Feng–Wang–Wu refer.) Let `E` be
  finite-dimensional, `C` moreover conic, `G : E → E` globally Lipschitz with flow
  `Φ = TauCeti.flowOfLipschitz G`, and `L ⊆ E` an ordered set with `Φ t '' L = L` for all `t`.
  Then `Θ` is injective on `L` with `m ‖a − b‖ ≤ ‖Θ a − Θ b‖` for `a, b ∈ L` (1.3);
  `G a ∈ C` for every `a ∈ L`, so `Θ (G a) = 0` if and only if `G a = 0` (the difference
  quotients of the solution through `a` lie in `C`, which is closed and conic); there is a
  globally Lipschitz `Ĝ : E ⧸ H → E ⧸ H` with `Ĝ (Θ a) = Θ (G a)` for all `a ∈ L`
  (`a ↦ Θ (G a)` is Lipschitz on `L`, the inverse of `Θ` on `Θ '' L` is Lipschitz, and
  `LipschitzOnWith.extend_finite_dimension` extends); and with `Ψ = TauCeti.flowOfLipschitz Ĝ`,
  `Θ (Φ t a) = Ψ t (Θ a)` for all `a ∈ L` and `t : ℝ`
  (`exists_lipschitzWith_mkQL_conj`). So in finite dimension the flow on `A` of the first
  bullet is the restriction of the flow of a Lipschitz field on the `k`-dimensional space.
  When `L` is compact the homeomorphism of the first bullet transports internal chain
  transitivity (PoincareBendixson 2.3).

The headline of Layer 5 uses only the injectivity of `Θ` on ordered sets. The form for fields
is kept for its own sake: it is the statement of Hirsch–Smith and of Feng–Wang–Wu for ordinary
differential equations, and it is what makes an ordered limit set of a monotone field a limit
set of a `k`-dimensional field.

**Checks.**
- `C = E`, `H = ⊥`, `k = finrank ℝ E`: `Θ` is a linear isomorphism and the statements are
  empty.
- For the field `F (z, w) = (f z, −μ w)` of 4.2 and `L` a periodic orbit of `f` in the plane
  `w = 0`: `Θ` is the projection to the plane and `Ĝ` may be taken to be `f`.
- In the topological form no finite dimension is needed: for `E = ℓ²`, `C` the set of vectors
  with `Σₙ≥₃ xₙ² ≤ x₁² + x₂²` and `H` the closed subspace `x₁ = x₂ = 0`, `Θ` is the projection
  to the first two coordinates.

*Needs:* 1.1, 1.3, 3.1; PoincareBendixson 2.3, 3.1; Mathlib
`LipschitzOnWith.extend_finite_dimension`, `Submodule.mkQL`; Tau Ceti
`TauCeti.flowOfLipschitz`, `TauCeti.eq_flowOfLipschitz`.

## Layer 5: the Poincaré–Bendixson theorem for cones of rank 2

### 5.1 The theorem for semiflows

Let `E` be a real normed space, `C ⊆ E` closed and symmetric, and `H` a closed subspace of
codimension 2 with `H ∩ C ⊆ {0}`, so that `IsComplementedOfRank C 2` and, by 1.3, the rank of
`C` is at most 2. Let `P = E ⧸ H`, a normed space of dimension 2, and `Θ = H.mkQL`. Let `X` be
a Hausdorff space, `e : X → E` continuous, and `φ` a semiflow on `X` that is strongly monotone
with respect to `C` through `e`. Let `x` be pseudo-ordered with precompact forward orbit, and
suppose `e` is injective on the closure `K'` of the forward orbit of `x`. Let `Ω = ω(x)`,
`ψ : Flow ℝ ↥Ω` a flow extending `φ`, and `j = Θ ∘ e ∘ Subtype.val : ↥Ω → P`. Assume

**(T)** every point of `↥Ω` has a transversal for `ψ` and `j`, in the sense of
PoincareBendixson 5.1 (`HasTransversal ψ j p` for every `p`). A point with a transversal is
not fixed, so under (T) the flow `ψ` has no fixed point.

Prove (Feng–Wang–Wu, Theorem C, stated there without (T); see Scope):

- There is `p : ↥Ω` with `0 < Flow.minimalPeriod ψ p` and `Flow.orbit ψ p = Set.univ`: the
  ω-limit set of `x` is a single periodic orbit. Moreover `Ω` is strongly ordered.
- The same conclusions hold when `H` is only assumed to meet `closure (interior C)` at most at
  `0`; in finite dimension `n` such an `H` exists exactly when the complementary cone
  `closure Cᶜ` is `(n − 2)`-solid (1.3). Route: by 2.1 and 2.2 the semiflow is strongly monotone
  and `x` is pseudo-ordered with respect to `closure (interior C)`, which is closed and
  symmetric; apply the first bullet to it, with the same `j`. Strong order with respect to it
  is strong order with respect to `C`.

Route.

1. By 3.3, `Ω` is ordered and strongly ordered. It is compact, connected and invariant
   (PoincareBendixson 1.1, 1.2). The set `K'` is compact, Hausdorff and forward invariant, so
   it carries exactly one uniform structure, and `Ω` is internally chain transitive for the
   restriction of `φ` to `K'` (PoincareBendixson 2.2), hence, as the whole space `↥Ω` with its
   unique uniform structure, for `ψ.restrictNonneg` (PoincareBendixson 2.3). No uniform
   structure on `X` is assumed.
2. The map `j` is continuous, and injective because `e` is injective on `K' ⊇ Ω` and `Θ`
   vanishes on `C` only at `0`; as `↥Ω` is compact, `j` is a topological embedding
   (`Continuous.isClosedEmbedding`). The plane `P` has the Jordan separation property
   (PoincareBendixson 4.1).
3. By PoincareBendixson 6.3, applied to the whole space `A = Set.univ` of `↥Ω`, which is
   nonempty, compact, invariant, internally chain transitive, without fixed points, and by (T)
   has a transversal at each of its points: every point of `Ω` is periodic for `ψ`, and either
   `Ω` is a single periodic orbit, which is the claim, or there are a periodic orbit `ζ ⊆ Ω`
   and points `a, b ∈ Ω \ ζ` such that `j a` and `j b` lie on different sides of the Jordan
   curve `j '' ζ` in `P`.
4. Exclude the second case. The set `ζ` is a compact invariant proper subset of `Ω`, and every
   point of `Ω \ ζ` is related to `ζ`, so by the first statement of 3.3 there is `s₀` with
   `φ s x ∼ ζ` for all `s ≥ s₀`. If `φ s x ∈ ζ` for some `s`, then `Ω = ζ`, which is excluded.
   Otherwise, for `s ≥ s₀` and `w ∈ ζ` the difference `e (φ s x) − e w` is a nonzero element of
   `C`, so `Θ (e (φ s x)) ≠ j w`: the continuous curve `s ↦ Θ (e (φ s x))`, `s ≥ s₀`, avoids
   `j '' ζ`, hence stays on one side of it (PoincareBendixson 4.1). Every point of `j '' Ω` is
   a limit of points of this curve, so `j '' (Ω \ ζ)` lies in the closure of one side, hence on
   one side, of `j '' ζ`. This contradicts step 3.

The planar set `j '' Ω` is compact and carries the flow conjugate to `ψ`, but it need not be a
surface and no flow on a neighbourhood of it in `P` is given; (T) is exactly what
PoincareBendixson 6.3 asks of such a flow, and 5.2 gives the case in which it is known.

**Checks.**
- The injectivity of `e` cannot be dropped. Let `X` be the torus `ℝ²/ℤ²` with an irrational
  linear flow, `E = ℝ²`, `C = E`, `H = ⊥`, and `e (θ₁, θ₂) = (cos 2πθ₁, sin 2πθ₁)`. The flow is
  strongly monotone, every point is pseudo-ordered, `Ω` is the torus, and it is not a periodic
  orbit. Here `j` is not injective, so PoincareBendixson 5.1 does not define transversals for
  it, although the curves `s ↦ e (ψ s p)` cross every short segment through a point of the unit
  circle that is not tangent to it in one direction.
- Codimension 2 cannot be replaced by 3: for `E = ℝ³` and `C = E`, complemented of rank 3 by
  `⊥`, every flow is strongly monotone and every point that is not an equilibrium is
  pseudo-ordered, but the Poincaré–Bendixson theorem fails in `ℝ³`.
- The conclusion is about pseudo-ordered points only. For a point that is not pseudo-ordered,
  2.2 says that `Ω` is unordered and nothing more.

*Needs:* 1.3, 2.1, 2.2, 3.3; PoincareBendixson 1.1, 1.2, 1.3, 2.2, 2.3, 4.1, 5.1, 6.3; Mathlib
`Submodule.mkQL`, `Continuous.isClosedEmbedding`; Tau Ceti `Flow.minimalPeriod`.

### 5.2 Differentiable limit orbits

In the setting of 5.1, with `C` moreover conic and without assuming that `ψ` has no fixed
points, replace (T) by

**(D)** there is a continuous `v : ↥Ω → E` such that for every `p : ↥Ω` the curve
`s ↦ e (ψ s p)` has derivative `v p` at `0`, and `v p ≠ 0` for every `p`. (By the group law the
curve then has derivative `v (ψ t p)` at every `t`.)

Prove:

- (D) implies that `ψ` has no fixed point and that (T) holds; hence the conclusions of 5.1
  hold, in both its forms
  (`IsStronglyMonotoneWrt.exists_minimalPeriod_pos_orbit_eq_univ_of_hasDerivAt`).
  Route: the orbit of a fixed point has velocity `0`. For `p : ↥Ω` the difference quotients
  `(e (ψ h p) − e p) / h` lie in `C`, because `Ω` is ordered (the corollary of 3.3, `ψ`
  having no fixed point) and `C` is conic; `C` is closed, so `v p ∈ C`, and
  `v p ≠ 0` gives `Θ (v p) ≠ 0`. The curve `s ↦ j (ψ s p)` has derivative `Θ (v p)` at `0`, and
  `Θ ∘ v` is continuous and has no zero; `j` is a topological embedding. By
  PoincareBendixson 8.1 every point of `↥Ω` has a transversal for `ψ` and `j`, a straight
  segment of `P`. In the second form of 5.1 the same argument runs with
  `closure (interior C)`, which is conic.

**Checks.**
- `E` a plane and `C = E`, complemented of rank 2 by `H = ⊥`, `X ⊆ E` and `e` the inclusion:
  every semiflow is strongly monotone, a point is pseudo-ordered exactly when it is not an
  equilibrium, and the statement is the Poincaré–Bendixson theorem of PoincareBendixson 8.1
  for a flow with a velocity field on a subset of a plane.
- In the torus Check of 5.1 the curves `s ↦ e (ψ s p)` have a continuous nowhere vanishing
  velocity, so (D) holds there: the injectivity of `e` is used in 5.2 as well.

*Needs:* 1.1, 3.3, 5.1; PoincareBendixson 8.1.

### 5.3 The theorem for vector fields

Let `E` be finite-dimensional of dimension `n`, `C` closed, conic and symmetric, with
`IsComplementedOfRank C 2` or, more generally, with `closure Cᶜ` an `(n − 2)`-solid set (1.3),
`S ⊆ E`, `F` locally Lipschitz on `S` with `IsStronglyMonotoneOn F C S`. Let `γ` be a forward
solution with values in a compact set `K₀ ⊆ S`, pseudo-ordered (`γ s ≠ γ t` and `γ s ∼ γ t` for
some `s, t ≥ 0`), and let `Ω = {y | MapClusterPt y atTop γ}`. Prove:

- If `F` has no zero in `Ω`, then there are `η : ℝ → E` and `T > 0` with
  `IsIntegralCurve η (fun _ ↦ F)`, `Function.Periodic η T` and `Set.range η = Ω`
  (`IsStronglyMonotoneOn.exists_periodic_isIntegralCurve_range_eq`).
- Moreover `Ω` is strongly ordered
  (`IsStronglyMonotoneOn.sub_mem_interior_of_mapClusterPt`). This statement uses of `C` only
  that it is closed and symmetric; it needs neither conicity nor complementedness.

Route. Let `φ` be the semiflow on `K = closure (γ '' Set.Ici 0)` of 4.1, with `X = ↥K` and
`e = Subtype.val`, and `x = γ 0`; it is strongly monotone with injective time maps, `x` is
pseudo-ordered, `ω(x)` corresponds to `Ω`, and the flow `ψ` on it is the restriction of the
flow of the Lipschitz field `G`. Its orbits are complete solutions of `F`, so (D) holds with
`v = F ∘ Subtype.val`, which is continuous on `Ω` and has no zero there. Apply 5.2, in the
second form of 5.1 when only the complementary cone is assumed solid (4.1); a periodic
point `p` with orbit `Ω` gives `η t = ψ t p` and `T = Flow.minimalPeriod ψ p`.

**Checks.**
- `E = ℂ × ℝ`, `F (z, w) = ((i + (1 − ‖z‖) / (1 + ‖z‖²)) z, −μ w)` with `μ` larger than a
  Lipschitz constant of the planar factor, `C = {‖z‖² ≥ w²}` (4.2). The solution from
  `(z₀, w₀)` with `z₀ ≠ 0` is bounded and pseudo-ordered (at large times `w` is small and `z`
  moves around the unit circle), `Ω` is the unit circle of the plane `w = 0`, which contains
  no zero of `F`, and it is a periodic orbit. The solution from `(0, w₀)`, `w₀ ≠ 0`, stays on
  the `w`-axis, is unordered and not pseudo-ordered, and converges to the equilibrium `0`.
- `E` a plane and `C = E`: every field is strongly monotone, a solution is pseudo-ordered
  exactly when it is not constant, and the statement is the planar theorem
  PoincareBendixson 8.3.

*Needs:* 4.1, 5.2; PoincareBendixson 8.3.

### 5.4 Corollaries

Prove:

- *Sánchez's theorem.* (Sánchez, Theorem 1, p. 1982; `IsCooperativeOn.exists_periodic`.) Let `E`
  have dimension `n ≥ 2`, let `C` be closed, conic and symmetric with complementary cone
  `closure Cᶜ` an `(n − 2)`-solid set, and let `F` be continuously differentiable and
  `C`-cooperative on `E` (4.2). Let `γ` be a forward solution whose ω-limit set `Ω` is nonempty
  and compact and contains no zero of `F`, and suppose `F (γ τ) ∈ C` for some `τ ≥ 0`. Then `Ω`
  is the range of a periodic complete solution of `F`. Route: `γ` is bounded (PoincareBendixson
  1.3), so it stays in a compact set; `F (γ τ) ≠ 0`, since otherwise `γ` is constant from time
  `τ` on and `Ω` is a zero of `F`; so `γ` is pseudo-ordered and `F` is strongly monotone (4.2),
  and 5.3 applies in its form for a solid complementary cone. These are Sánchez's hypotheses
  without two of them: he assumes also that `C` has rank 2 and is 2-solid, and neither is
  used. His reduction to the plane (Proposition 3, p. 1984) projects along a subspace `H` with
  `H \ {0} ⊆ interior (closure Cᶜ)` and uses that the projection is injective on the limit
  set. Such an `H` meets `closure (interior C)` only at `0` (1.3), and need not meet `C` only
  at `0` (the Check of 1.3); the limit set is ordered with respect to `closure (interior C)`,
  which is why the projection is injective on it.
- *Flows.* (`IsStronglyMonotoneWrt.omegaLimit_eq_orbit`.) Let `E` be finite-dimensional, `C`
  closed, conic and symmetric with `IsComplementedOfRank (closure (interior C)) 2`, as in 5.3
  (in particular when `IsComplementedOfRank C 2`), and `φ : Flow ℝ E` generated by
  `F` (PoincareBendixson 8.2; so `F` is locally Lipschitz on `E`), with
  `IsStronglyMonotoneWrt φ.restrictNonneg id C`. If the forward orbit of `x` is bounded,
  `IsPseudoOrdered φ.restrictNonneg id C x`, and `ω(x)` contains no zero of `F`, then
  `ω(x)` is a periodic orbit: there is `y` with `0 < Flow.minimalPeriod φ y` and
  `omegaLimit atTop φ {x} = Flow.orbit φ y`.
- *Existence of a closed orbit.* Under the same hypotheses on `φ`, a compact forward invariant
  set that contains a pseudo-ordered point and no equilibrium contains a periodic orbit.
- *Quadratic cones.* (`QuadraticForm.exists_periodic_of_polar_neg`.) Let `Q`, `W`, `H` be as
  in 1.4 with `finrank ℝ W = 2`, and let `F` be locally Lipschitz on `S` with
  `B(x − y, F x − F y + λ • (x − y)) < 0` for all `x ≠ y` in `S` and some real `λ`. If a
  forward solution `γ` stays in a compact subset of `S`, has `γ s ≠ γ t` and
  `Q (γ s − γ t) ≤ 0` for some `s, t ≥ 0`, and `F` has no zero in its ω-limit set, then that
  ω-limit set is the range of a periodic complete solution. (Feng–Wang–Wu, Proposition 6.1 with
  Theorem C; under the stronger hypothesis `B(x − y, F x − F y + λ (x − y)) ≤ −ε ‖x − y‖²` with
  `λ, ε > 0` this is the setting of R. A. Smith's theorem.)
- *Velocity in the cone.* In 5.3 the hypothesis that `γ` is pseudo-ordered may be replaced by:
  `F (γ τ) ∈ interior C` for some `τ ≥ 0` (4.1; `F (γ τ) ≠ 0` follows, since a zero of `F` on
  the solution would make `Ω` a zero of `F`); and, when `S` is open and convex and `F` is
  continuously differentiable and `C`-cooperative on `S`, by: `F (γ τ) ∈ C` for some `τ ≥ 0`
  (4.2).

**Checks.**
- The first Check of 5.3 is an instance of the quadratic-cone corollary with
  `Q (z, w) = w² − ‖z‖²` and of the flow corollary, the field being globally Lipschitz.
- For Sánchez's example of 4.2, `F (u, v) = (α u, G v)`, every bounded solution lies in the
  subspace `u = 0`, where no solution is pseudo-ordered and the velocity is never in `C`
  unless it is zero; the theorems apply to nothing, and the dynamics of `G` is unconstrained.
- In Sánchez's theorem with `n = 2` every set is complemented of rank 2, by `H = ⊥`, and every
  complementary cone is `0`-solid. For `C = E` every `C¹` field is `C`-cooperative and the
  statement is the planar theorem for `C¹` fields; for a double sector `C` it is a special case
  of that theorem.
- For the linear flow of `A = diag(1, 1, −1)`, strongly monotone with respect to
  `{x² + y² ≥ z²}`, the bounded forward orbits are those on the `z`-axis, which consists of the
  equilibrium `0` and of points that are not pseudo-ordered: the corollaries apply to nothing,
  consistently with the absence of periodic orbits.

*Needs:* 1.3, 1.4, 4.1, 4.2, 5.3; PoincareBendixson 1.3, 8.2; Tau Ceti `Flow.minimalPeriod`.

## Scope and ownership

This roadmap owns: conic sets (`IsConic`) and the rank of a set (`subspaceRank`), as general
notions; solid and complemented sets and the associated
quotient projection; monotone and strongly monotone semiflows with respect to a closed symmetric
set; pseudo-ordered and unordered orbits; the theorems of Feng–Wang–Wu on the order structure
of ω-limit sets (their Theorems A, B, D); strong monotonicity of vector fields with the
quadratic-cone criteria of R. A. Smith, Sánchez and Feng–Wang–Wu and Sánchez's cooperativity;
the reduction of ordered invariant sets to dimension `k`; and the Poincaré–Bendixson theorem
for cones of rank 2.

It takes from PoincareBendixson everything planar and all general topological dynamics, and
repeats none of it.

The restatement with `IsConic ℝ` of conicity hypotheses and lemmas that the library writes out
by hand is a target of 1.1.

Generality. The theorems of Layer 3 are stated for continuous semiflows on a Hausdorff space
mapped continuously into a topological additive group, which contains the semiflows on subsets
of Banach spaces of Feng–Wang–Wu, since their proofs use only the topology of the phase space
and the closedness and symmetry of `C`. The theorem of 5.1 is stated for continuous semiflows on
a space mapped into any real normed space, under hypothesis (T); 5.2 gives it under (D) for
conic `C`, and 5.3 for locally Lipschitz vector fields in finite dimension, where (D) holds.
This covers the locally Lipschitz fields on subsets of `ℝⁿ` of Feng–Wang–Wu, §6, and Sánchez's
theorem for cooperative `C¹` fields on `ℝⁿ` (5.4) under his hypotheses.

Theorem C of Feng–Wang–Wu. They state the theorem of 5.1 for a continuous semiflow on a Banach
space with no hypothesis such as (T) or (D). Their proof takes the ordered limit set, by the
last assertion of their Theorem B, to be a compact invariant set of a Lipschitz vector field in
`ℝᵏ`, and applies the planar theory of ordinary differential equations; for a continuous
semiflow, 4.3 gives the compact planar set and the flow on it, and no vector field. A
related published statement is Theorem 3.1 (p. 7) of van den Berg, Munaò and Vandervorst, for
a continuous flow on a compact Hausdorff space with a continuous map `π` to `ℝ²`, a closed
set `Σ` containing the diagonal and an integer-valued function `W`, subject to their axioms
(A1) to (A5); these hold when `π` is injective, `Σ` is the diagonal and `W` is constant. In
that case the theorem says that the ω-limit set of each point of the space is a single
periodic orbit or has all its limit sets among the fixed points. The only space to which this
applies here is `Ω` with the flow `ψ`, since the orbit closure of `x` carries a semiflow and
`Θ ∘ e` need not be injective on it; so it gives, for a limit set without equilibria, that
the ω-limit set of every point of `Ω` is a periodic orbit, which is the conclusion of
PoincareBendixson 6.1 for the points of `Ω`. It does not give Theorem C: that `Ω` itself is
one periodic orbit needs in addition the step for chain transitive sets
(PoincareBendixson 6.3) followed by step 4 of 5.1. On p. 10 they note that continuous flows on
the whole plane have transversals, while their flow lives only on a closed invariant planar set
that may have empty interior, so that a section which is also a curve need not exist there;
their proof replaces the transversal by Jordan curve arguments that are less local.
Their proof is not reproduced here: it builds Jordan curves from orbit arcs and straight
segments joining local orbit arcs and is written with reference to figures, and two steps
that a formal route needs are not written out there, namely that the orbit arc between two
returns to a small piece of a section avoids the straight segments and the small quadrilateral
they bound, and the nesting of closed curves in their Proposition 3.4; the Scope section of
PoincareBendixson describes both. In the terms of this roadmap what is missing is exactly
(T): the
existence of transversals, in the sense of PoincareBendixson 5.1, at the points of a compact
invariant subset of a plane that has no surface structure and whose orbits have no velocity.
(T) is sufficient: with it established for such flows, 5.1 is Theorem C with no further
change. No statement is
made here without (T), and Theorem C without it is not a target.

Hypothesis (D) is what the semiflows of the applications provide: for ordinary differential
equations, and for delay and parabolic equations whose limit sets consist of classical
solutions, the orbits in the limit set are differentiable in time with a velocity depending
continuously on the point. The parabolic and delay equations themselves, with the cones
defined by a zero number or another integer-valued Lyapunov functional, the proof that their
semiflows are strongly monotone with respect to those cones, and the verification of (D) on
their limit sets, are not in this roadmap; 5.2 applies to them as it stands.

Not in this roadmap: the cones of sign variations (the sets of vectors with at most `k − 1`
sign changes) and `k`-cooperative systems, with their theory of compound matrices and total
positivity; monotone cyclic feedback systems and integer-valued Lyapunov functionals; the
generalized Perron–Frobenius and Krein–Rutman theorems for operators preserving a cone of rank
`k` (Krasnosel'skij–Lifshits–Sobolev, Fusco–Oliva), which the route taken here does not use;
generic convergence and the generic Poincaré–Bendixson theorem for strongly monotone flows; the
closing lemma and the invariant manifold theory used in Sánchez's original proof; classical
monotone dynamical systems beyond the identification of 1.4 (monotone convergence criterion,
limit set dichotomy, competitive and cooperative systems); and the conic hull of a set and the
duality theory of conic sets.

## Exact supplier contracts

### From Mathlib

- `Flow`, `Flow.restrict`, `Flow.restrictNonneg`, `Flow.orbit`, `IsInvariant`, `omegaLimit`
  (`Mathlib.Dynamics.Flow`, `Mathlib.Dynamics.OmegaLimit`).
- `IsIntegralCurve`, `IsIntegralCurveOn` (`Mathlib.Analysis.ODE.Basic`).
- `LocallyLipschitzOn`, `LipschitzWith`, `LipschitzOnWith.extend_finite_dimension`.
- `MulAction.IsInvariantBlock` (`Mathlib.GroupTheory.GroupAction.Blocks`), `SubMulAction`
  (`Mathlib.GroupTheory.GroupAction.SubMulAction`), `ConvexCone`,
  `ConvexCone.Salient` (`Mathlib.Geometry.Convex.Cone.Basic`), `PointedCone`, `Submodule`.
- `Module.rank`, `Module.finrank`, `Submodule.finrank_mono`,
  `Submodule.finrank_sup_add_finrank_inf_eq`, `LinearMap.ker`, `IsCompl`, `Submodule.mkQL`,
  `Submodule.Quotient.normedAddCommGroup`,
  `Submodule.IsCompl.isTopCompl_of_finiteDimensional_quotient`.
- `convexHull_eq_union`; `geometric_hahn_banach_point_closed`.
- `QuadraticForm`, `QuadraticMap.polar`, `QuadraticMap.map_smul`.
- `Cardinal.lift`, `Cardinal.ciSup_add`, `LinearEquiv.lift_rank_eq`, `EuclideanSpace`,
  `Continuous.isClosedEmbedding`.
- `IsCompact.exists_isMinOn`, `IsCompact.elim_finite_subcover`, `MapClusterPt`,
  `Function.Periodic`, `fderiv`, `intervalIntegral`, `Set.Pairwise`, `Set.MapsTo`.

### From Tau Ceti

- `TauCeti.flowOfLipschitz`, `TauCeti.eq_flowOfLipschitz`,
  `TauCeti.hasDerivAt_flowOfLipschitz` (`TauCeti.Dynamics.Flow.OfLipschitz`).
- `Flow.minimalPeriod` (`TauCeti.Dynamics.Flow.ClosedOrbit`).
- `ContinuousLinearMap.flow` (`TauCeti.Analysis.ODE.Linear`), in a Check.

### From TauCetiRoadmap.PoincareBendixson

- 1.1: limit sets of a point: closedness, invariance, and for a point with precompact forward
  orbit compactness and nonemptiness of the ω-limit set and attraction of the orbit to it.
- 1.2: connectedness of the ω-limit set of a point with precompact forward orbit, for real
  time.
- 1.3: the flow on a compact invariant set on which the time maps of a semiflow are injective;
  a curve in a finite-dimensional space with nonempty compact ω-limit set is bounded.
- 2.2: the ω-limit set of a precompact orbit of a semiflow on a uniform space is internally
  chain transitive.
- 2.3: transport of internal chain transitivity along a conjugacy into a Hausdorff space.
- 3.1: the orbit of a periodic point of a continuous flow that is not a fixed point is a
  Jordan curve.
- 4.1: a plane has the Jordan separation property, with the two sides of a Jordan curve `J`
  being `TauCeti.filledHull J \ J` and `(TauCeti.filledHull J)ᶜ`; a connected set avoiding a
  Jordan curve lies on one side of it; each side is open; two points are on different sides
  when every pair of sides separates them.
- 5.1: `Transversal ψ j` and `HasTransversal ψ j y`, for a flow `ψ` on a space `Y` and a
  continuous injective `j` from `Y` into a space with the Jordan separation property.
- 6.3: for such `ψ` and `j`, with a uniform structure on `Y` (the unique compatible one when
  `Y` is compact Hausdorff): a nonempty compact set `A` with `IsInvariant ψ A`, internally
  chain transitive for `ψ.restrictNonneg`, without fixed points, every point of which has a
  transversal, consists of periodic points, and either it is a single periodic orbit or there
  are a periodic orbit `J ⊆ A` and points `a, b ∈ A \ J` with `j a` and `j b` on different
  sides of `j '' J`.
- 8.1: for a flow on a space `Y` with a topological embedding `j` into a plane whose orbits are
  differentiable through `j` with a continuous velocity field, every point where the velocity
  is not zero has a transversal; the Poincaré–Bendixson theorem in that setting, used in a
  Check.
- 8.2: flows generated by locally Lipschitz fields; uniqueness; the fixed points are the zeros
  of the field.
- 8.3: a field locally Lipschitz on `S` agrees on a compact `K ⊆ S` with a globally Lipschitz
  field `G`; a forward solution in `K` is a forward orbit of the flow of `G`; its ω-limit set
  is invariant under that flow and consists of complete solutions of `F`; the planar
  Poincaré–Bendixson theorem for a solution confined to a compact set, used in a Check.

## References

- L. A. Sánchez, *Cones of rank 2 and the Poincaré–Bendixson property for a new class of
  monotone systems*, J. Differential Equations 246 (2009), 1978–1990,
  doi:10.1016/j.jde.2008.10.015. Definitions 1–6 (pp. 1980–1982), Proposition 1 and Theorem 1
  (p. 1982), §3 (types of solutions, Proposition 2, pp. 1982–1983), Proposition 3 (p. 1984),
  Proposition 7 (p. 1988), conditions (8) and (9) and the final example (p. 1989).
- L. Feng, Y. Wang, J. Wu, *Semiflows "monotone with respect to high-rank cones" on a Banach
  space*, SIAM J. Math. Anal. 49 (2017), doi:10.1137/16M1064295; arXiv:1603.05129, to whose
  numbering the citations refer. Definitions 2.1–2.4, Theorems A–D, Remark 3.2,
  Proposition 3.1, §4, Theorem 5.1, Proposition 6.1 and Remark 6.2.
- L. Feng, Y. Wang, J. Wu, *Generic behavior of flows strongly monotone with respect to
  high-rank cones*, arXiv:1905.06787. §2 (definitions for flows on `ℝⁿ`), §6 (cooperative
  systems and quadratic cones).
- L. Niu, X. Xie, *Generic Poincaré–Bendixson theorem for singularly perturbed monotone
  systems with respect to cones of rank 2*, arXiv:2110.11783. Definition 2.1 (cooperativity on
  an open convex set).
- J. B. van den Berg, S. Munaò, R. C. A. M. Vandervorst, *The Poincaré–Bendixson theorem and
  the non-linear Cauchy–Riemann equations*, Physica D 334 (2016), 19–28,
  doi:10.1016/j.physd.2016.04.009; arXiv:1604.05241, to whose pages the citations refer.
  Theorem 3.1 (p. 7), the passage on transversals (p. 10), Lemma 4.5, Propositions 3.2 to 3.4.
- E. Weiss, M. Margaliot, *A generalization of linear positive systems with applications to
  nonlinear systems: invariant sets and the Poincaré–Bendixson property*, arXiv:1902.01630.
  §5.1 and §6.2 (cones of sign variations and strongly 2-cooperative systems).
- M. A. Krasnosel'skij, Je. A. Lifshits, A. V. Sobolev, *Positive Linear Systems: The Method
  of Positive Operators*, Heldermann, 1989.
- G. Fusco, W. M. Oliva, *A Perron theorem for the existence of invariant subspaces*, Ann.
  Mat. Pura Appl. 160 (1991), 63–76.
- R. A. Smith, *Existence of periodic orbits of autonomous ordinary differential equations*,
  Proc. Roy. Soc. Edinburgh Sect. A 85 (1980), 153–172; *Orbital stability for ordinary
  differential equations*, J. Differential Equations 69 (1987), 265–287.
- M. W. Hirsch, H. L. Smith, *Monotone dynamical systems*, Handbook of Differential Equations:
  Ordinary Differential Equations, vol. 2, Elsevier, 2005, 239–358. Theorem 3.17.
- H. L. Smith, *Monotone Dynamical Systems: An Introduction to the Theory of Competitive and
  Cooperative Systems*, Mathematical Surveys and Monographs 41, American Mathematical Society,
  1995.
