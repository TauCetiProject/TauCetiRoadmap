# Roadmap: cones of rank k and monotone flows

**Summary.** A flow is monotone in the classical sense when it preserves the order defined by a
convex cone `K`; equivalently, when it preserves the relation `x − y ∈ K ∪ (−K)`. The set
`K ∪ (−K)` is closed, invariant under multiplication by every real number, and contains lines
but no planes. A *cone of rank `k`* is a closed subset of a real normed space that is invariant
under multiplication by every real number and contains a linear subspace of dimension `k` but
none of larger dimension. Such a set is convex only when it is a linear subspace, and it defines
a relation `x ∼ y`, meaning `x − y ∈ C`, that is reflexive and symmetric but in general not
transitive. A flow is
*strongly monotone* with respect to `C` when it carries any two distinct related points, after
any positive time, to points whose difference lies in the interior of `C`. This roadmap develops
cones of rank `k`, the structure of the limit sets of strongly monotone flows and semiflows, and
its consequence in rank 2: a Poincaré–Bendixson theorem in arbitrary finite dimension.

The headline theorems are these. A point `x` is *pseudo-ordered* when two distinct points of its
forward orbit are related; a set is *ordered* when any two of its points are related.

- *Limit sets of pseudo-ordered orbits* (Feng–Wang–Wu). Let a continuous semiflow on a subset of
  a real normed space be strongly monotone with respect to a closed symmetric set `C` containing
  `0`, and let `x` be a pseudo-ordered point whose forward orbit lies in a compact set and on
  whose ω-limit set the time maps are injective. Then the closure of every orbit inside the
  ω-limit set of `x` is ordered. The ω-limit set itself is ordered, or consists of equilibria,
  or contains a proper ordered invariant subset to which every other orbit of it is asymptotic
  in both time directions, in backward time through equilibria. In particular an ω-limit set of a
  pseudo-ordered orbit that contains no equilibrium is ordered.
- *Reduction to dimension `k`.* Let `C` be a cone of rank `k` in a finite-dimensional space that
  meets some subspace of codimension `k` only at the origin. For a locally Lipschitz vector
  field, a compact ordered invariant set is carried by a linear projection of rank `k`
  injectively onto a compact invariant set of a Lipschitz vector field on a `k`-dimensional
  space, and the projection conjugates the two flows.
- *The Poincaré–Bendixson theorem for cones of rank 2* (Sánchez; Feng–Wang–Wu). Let `C` be a
  cone of rank 2 in a finite-dimensional real normed space that meets some subspace of
  codimension 2 only at the origin, and let `F` be a locally Lipschitz vector field that is
  strongly monotone with respect to `C`. If a solution on `[0, ∞)` stays in a compact set, is
  pseudo-ordered, and has no equilibrium in its ω-limit set, then that ω-limit set is a periodic
  orbit. In Sánchez's form: if `C` is the closure of its interior, the closure of its
  complement contains a subspace of codimension 2 that lies in its interior apart from the
  origin, `F` is continuously differentiable and `C`-cooperative, and a solution with nonempty
  compact ω-limit set free of equilibria has its velocity in `C` at some time, then that ω-limit
  set is a periodic orbit.
- *Quadratic cones* (R. A. Smith; Sánchez; Feng–Wang–Wu). If `Q` is a quadratic form on a
  finite-dimensional real normed space that is negative definite on a subspace of dimension `k`
  and positive definite on a complement, then
  `{x | Q x ≤ 0}` is a cone of rank `k`, and a field `F` with
  `B(x − y, F x − F y + λ (x − y)) < 0` for all `x ≠ y`, where `B` is the bilinear form of `Q`
  and `λ` a real constant, is strongly monotone with respect to it. For `k = 2` the
  Poincaré–Bendixson theorem above applies.

The roadmap builds on Mathlib's flows and ω-limit sets, integral curves, convex cones and
quadratic forms. From [PoincareBendixson](../PoincareBendixson/README.md) it takes the theory of
limit sets and of internal chain transitivity for semiflows, the reduction of a solution confined
to a compact set to an orbit of a globally Lipschitz field, the planar Poincaré–Bendixson theorem,
and the theorem that a planar chain transitive set without equilibria consists of periodic
orbits. From Tau Ceti it takes the flow of a globally Lipschitz field
(`TauCeti.flowOfLipschitz`).

Layer 1 is linear geometry: cones of rank `k`, solid and complemented cones, the two families
of examples, and the relation between complementedness and solidity of the complementary cone.
Layer 2 defines monotone and strongly monotone semiflows and proves the local lemmas. Layer 3
proves the theorems on the order structure of ω-limit sets. Layer 4 passes to
vector fields: strong monotonicity of a field, criteria for it, and the reduction to dimension
`k`. Layer 5 proves the Poincaré–Bendixson theorem for cones of rank 2 and its corollaries.

## Conventions

- **Spaces.** `E` is a real normed space. Layers 2 and 3 assume nothing more. Layers 4 and 5,
  and the statements of Layer 1 that say so, assume `FiniteDimensional ℝ E`.
- **Cones of rank `k`.** `IsConeOfRank C k`, for `C : Set E` and `k : ℕ`, means: `C` is closed;
  `c • v ∈ C` for every real `c` and every `v ∈ C`; some linear subspace of dimension `k` is
  contained in `C`; and every linear subspace contained in `C` has dimension at most `k`
  (Sánchez, Definition 1, p. 1980, in `ℝⁿ`; Feng–Wang–Wu, Definition 2.1). The word cone is
  kept from the literature; a cone of rank `k` is not a `ConvexCone` unless it is a linear
  subspace. The *complementary cone* of `C` is `closure Cᶜ` (Sánchez's `Cᶜ`); it is written
  out, with `ᶜ` meaning the set complement.
- **The relation.** For `C : Set E`, write `x ∼ y` for `x − y ∈ C` and `x ≈ y` for
  `x − y ∈ interior C`. A set `S ⊆ E` is *ordered* (`IsOrderedWrt C S`) when `x ∼ y` for all
  `x, y ∈ S`, *strongly ordered* when `x ≈ y` for all distinct `x, y ∈ S`, and *unordered* when
  `x ∼ y` fails for all distinct `x, y ∈ S`. For sets, `A ∼ B` means `a ∼ b` for all `a ∈ A`,
  `b ∈ B`. These are written out with `C` in every formal statement; no notation is introduced in
  Lean. (Sánchez, Definitions 3 and 4, pp. 1980–1981; his *strongly balanced* sets are the unordered
  sets here, and his *balanced* sets, those without two strongly ordered points, are not used.)
- **Standing hypotheses on `C` in Layers 2 and 3.** `C` is closed, `0 ∈ C`, and `−v ∈ C` for
  every `v ∈ C`. Every cone of rank `k` satisfies them; rank plays no role in those layers.
- **Semiflows on a subset.** `D : Set E` carries the subspace topology, and a semiflow on `D` is
  `φ : Flow (AddSubmonoid.nonneg ℝ) D`, the convention of PoincareBendixson; the time monoid is
  written `ℝ₊`. Points of `D` are coerced to `E` to form differences. A flow `Flow ℝ E` is used
  through `Flow.restrictNonneg` and `D = Set.univ`. An *equilibrium* of a semiflow is a point
  fixed by every time map. The ω-limit set of `x : D` is `omegaLimit atTop φ {x}`, a subset of
  `D`, written `ω(x)`.
- **Precompact orbits.** The forward orbit of `x : D` is *precompact* when it is contained in a
  compact subset of `D`. A bounded orbit in a finite-dimensional space whose closure leaves `D`
  is not precompact.
- **Vector fields.** In Layers 4 and 5 a vector field is `F : E → E` with
  `LocallyLipschitzOn S F` for a set `S ⊆ E`; `S` need not be open. A forward solution is a
  curve `γ : ℝ → E` with `IsIntegralCurveOn γ (fun _ ↦ F) (Set.Ici 0)`, a complete solution one
  with `IsIntegralCurve γ (fun _ ↦ F)`, and the ω-limit set of a curve is
  `{y | MapClusterPt y atTop γ}`, as in PoincareBendixson.
- **Junk values.** If `interior C` is empty, a strongly monotone semiflow has no two distinct
  related points at any positive time, so no pseudo-ordered point; the theorems hold vacuously
  and no solidity hypothesis is added to them. If `C = E`, a cone of rank `finrank ℝ E`, every
  semiflow is strongly monotone and every set is ordered.

## Layer 1: cones of rank k

### 1.1 Definition and first properties

Define `IsConeOfRank C k` as in the Conventions. Prove:

- `0 ∈ C`, `−v ∈ C` for `v ∈ C`, and `C` is a union of lines through the origin together with
  `{0}`. The rank is unique: `IsConeOfRank C k` and `IsConeOfRank C k'` imply `k = k'`
  (`IsConeOfRank.rank_unique`).
- `IsConeOfRank C 0 ↔ C = {0}`. A closed linear subspace of finite dimension `k` is a cone of
  rank `k`. If `E` is finite-dimensional, then `k ≤ finrank ℝ E`, and
  `IsConeOfRank C (finrank ℝ E) ↔ C = Set.univ`.
- The image of a cone of rank `k` under a continuous linear equivalence is a cone of rank `k`.
- `interior C` and `closure Cᶜ` are invariant under multiplication by nonzero reals, and
  `0 ∈ interior C` if and only if `C = Set.univ`.
- If `C` is a cone of rank `k`, the relation `x ∼ y` is reflexive and symmetric, and it is
  invariant under translation and under multiplication by reals.

**Checks.**
- In `ℝ²`, the union of the two coordinate axes is a cone of rank 1, and so is the union of
  the closed first and third quadrants. Neither is convex. The relation defined by the first
  is not transitive: `(1, 0) ∼ (0, 0)` and `(0, 0) ∼ (0, 1)` but not `(1, 0) ∼ (0, 1)`.
- The closed upper half plane is not a cone of rank `k` for any `k`: it is not invariant under
  multiplication by `−1`. A definition asking only for invariance under positive scalars would
  admit it.
- In `ℝ³`, `{(x, y, z) | x² + y² ≥ z²}` is a cone of rank 2 and `{(x, y, z) | x² + y² ≤ z²}` is
  a cone of rank 1; each is the closure of the complement of the other.

*Needs:* Mathlib `Submodule`, `Module.rank`, `Module.finrank`, `ContinuousLinearEquiv`.

### 1.2 Solid and complemented cones

Define, for `C : Set E` and `k : ℕ` (Sánchez, Definition 2, p. 1980, for solidity;
Feng–Wang–Wu, §2, p. 5, for both):

- `IsSolidOfRank C k`: there is a linear subspace `W` of dimension `k` with `W \ {0} ⊆ interior C`
  (the cone is *`k`-solid*);
- `IsComplementedOfRank C k`: there is a linear subspace `H` with `E ⧸ H` of dimension `k` and
  `H ∩ C ⊆ {0}` (the cone is *complemented*).

Prove:

- A `k`-solid cone of rank `k` with `k ≥ 1` has nonempty interior. In finite dimension, if `C`
  is `k`-solid then every linear subspace contained in `closure Cᶜ` has dimension at most
  `finrank ℝ E − k`: a larger one meets `W` in a nonzero vector, which lies in `interior C`,
  disjoint from `closure Cᶜ`.
- In finite dimension, if `C` is a `k`-solid complemented cone of rank `k` and
  `k < finrank ℝ E`, then `closure Cᶜ` is a cone of rank `finrank ℝ E − k`.
- *The projection.* Let `C` be a cone of rank `k`, `H` as in `IsComplementedOfRank C k`, and
  `W ⊆ C` a linear subspace of dimension `k`. Then `W` and `H` are complementary (`IsCompl`;
  `isCompl_of_subset_of_forall_mem_eq_zero`, which uses of `C` only `W ⊆ C` and
  `H ∩ C ⊆ {0}`). Let `Θ` be the projection onto `W` along `H`. For `v ∈ C`, `Θ v = 0` implies
  `v = 0`; so `Θ` is injective on every ordered set. If `E` is finite-dimensional there is `m > 0`
  with `m ‖v‖ ≤ ‖Θ v‖` for all `v ∈ C` (the continuous function `‖Θ v‖` is positive on the compact
  set `C ∩ Metric.sphere 0 1`; `IsConeOfRank.exists_pos_le_norm_map`, for every continuous linear
  map that vanishes on `C` only at `0`), so the inverse of `Θ` on the image of an ordered set is
  Lipschitz.
- *Complementedness from the complementary cone.* Let `E` be finite-dimensional of dimension
  `n`, `C` a cone of rank `k ≤ n`, and suppose `closure Cᶜ` is `(n − k)`-solid. If
  `C = closure (interior C)`, then every subspace `H` of dimension `n − k` with
  `H \ {0} ⊆ interior (closure Cᶜ)` has `H ∩ C = {0}`, so `C` is complemented
  (`IsConeOfRank.isComplementedOfRank_of_closure_interior_eq`). (A nonzero
  `v ∈ H ∩ C` would have a neighbourhood inside `closure Cᶜ`, which is disjoint from
  `interior C`, while `v ∈ closure (interior C)`.) Without any hypothesis on the
  complementary cone, every cone of rank `n − 1` is complemented
  (`IsConeOfRank.isComplementedOfRank_of_finrank_eq_succ`): `C ≠ E`, and the line through
  any `v ∉ C` meets `C` only at the origin, because `C` is invariant under scalars. The
  hypothesis `C = closure (interior C)` holds whenever `C` is the
  closure of an open set, in particular for the quadratic cones of 1.3 with `k ≥ 1`, for
  `K ∪ −K` with `K` of nonempty interior, and for the complementary cone of any closed set.

**Checks.**
- In `ℝ³`, `C = {x² + y² ≥ z²}` is 2-solid (`W` the plane `z = 0`) and complemented (`H` the
  `z`-axis); `Θ` is the vertical projection, and `m = 1/√2` for the Euclidean norm.
- The union of the two coordinate axes of `ℝ²` is a complemented cone of rank 1 (`H` the
  diagonal) that is not 1-solid: its interior is empty.
- A cone of rank 2 that is 2-solid, with 2-solid complementary cone, need not be complemented.
  In `ℝ⁴` let `Q x = x₃² + x₄² − x₁² − x₂²`, `f x = x₁³ + x₂³ + x₃³ + x₄³` and
  `C = {x | Q x ≤ 0} ∪ {x | f x = 0}`. Then `C` is closed and invariant under real scalars. It
  contains the plane `x₃ = x₄ = 0` and no subspace `V` of dimension 3: if `V` met `{Q > 0}`,
  the cubic `f` would vanish on an open subset of `V`, hence on `V`, and substituting the
  equation of `V` shows that `f` vanishes on no hyperplane; otherwise `V ⊆ {Q ≤ 0}`, but `V`
  meets the plane `x₁ = x₂ = 0`, where `Q > 0` off the origin. So `C` has rank 2, and it is
  2-solid since `{Q < 0}` is open. Since `{f ≠ 0}` is dense, `closure Cᶜ = {Q ≥ 0}`, with
  interior `{Q > 0}`, which is 2-solid by the plane `x₁ = x₂ = 0`. But the restriction of `f` to
  any plane `H` is a binary cubic form, which has a nontrivial real zero; so `H ∩ C ≠ {0}`
  for every plane `H`. Here `closure (interior C) = {Q ≤ 0} ≠ C`.
- In `ℝ³`, the cone of rank 1 consisting of the `z`-axis alone is complemented by the plane
  `z = 0`. The cone `{x² + y² ≥ z²}` of rank 2 is not complemented by any line through a point
  of it, for instance the `x`-axis: complementedness depends on `H`, and the definition asks
  only that some `H` exist.

*Needs:* 1.1; Mathlib `IsCompl`, `Submodule.projectionOnto`, `Module.finrank`,
`Submodule.finrank_sup_add_finrank_inf_eq`, `IsCompact.exists_isMinOn`.

### 1.3 Two families of examples

**Cones of rank 1 from convex cones.** Let `K : ConvexCone ℝ E` be closed as a set, pointed
(`K.Pointed`, that is `0 ∈ K`), salient (`K.Salient`, that is `K ∩ (−K) ⊆ {0}`) and not `{0}`.
Prove:

- `(K : Set E) ∪ −(K : Set E)` is a cone of rank 1 (`isConeOfRank_union_neg`). Route: it contains
  the line through any nonzero `v ∈ K`. If it contained a plane `V`, then `V \ {0}` would be the
  disjoint union of the nonempty relatively closed sets `V ∩ K \ {0}` and `V ∩ (−K) \ {0}`,
  contradicting the connectedness of a punctured plane.
- `interior (K ∪ −K) \ {0} = interior K ∪ −interior K`, and `K ∪ −K` is 1-solid if and only
  if `K` has nonempty interior. (A small ball around a nonzero point of the interior misses `0`,
  is connected, and is the disjoint union of its closed traces on `K` and `−K`. The point `0`
  is removed because for `E = ℝ` and `K = [0, ∞)` the union is all of `ℝ`.)
- If `E` is finite-dimensional it is complemented: there is a linear functional that is
  positive on `K \ {0}`, and `H` is its kernel. Route: `K ∩ Metric.sphere 0 1` is compact, its
  convex hull is compact (Carathéodory, `convexHull_eq_union`) and does not contain `0`
  because `K` is salient, and `geometric_hahn_banach_point_closed` separates.
- A semiflow that preserves the order of `K` (`y − x ∈ K` implies `φ t y − φ t x ∈ K`) is
  monotone with respect to `K ∪ −K` in the sense of 2.1.

**Quadratic cones.** Let `E` be finite-dimensional, `Q : QuadraticForm ℝ E`, and `W`, `H`
complementary subspaces with `finrank ℝ W = k`, `Q w < 0` for nonzero `w ∈ W`, and `Q h > 0`
for nonzero `h ∈ H`. Prove:

- `{x | Q x ≤ 0}` is a `k`-solid complemented cone of rank `k`, with `W` and `H` as witnesses
  (`isConeOfRank_setOf_quadraticForm_nonpos`); `Q` is nondegenerate;
  `{x | Q x < 0} ⊆ interior {x | Q x ≤ 0}`, with equality when `H ≠ ⊥`. (Feng–Wang–Wu, §6, for
  `k = 2`.)
- `{x | 0 ≤ Q x}` is a cone of rank `finrank ℝ E − k`, the closure of the complement of
  `{x | Q x ≤ 0}` when `0 < k < finrank ℝ E`.

**Checks.**
- `K = ℝ²₊`, the closed first quadrant: `K ∪ −K` is the union of the first and third
  quadrants, of rank 1, 1-solid, complemented by the antidiagonal.
- `K` a closed half plane is pointed but not salient, and `K ∪ −K = ℝ²` has rank 2: salience
  is needed.
- `Q (x, y, z) = z² − x² − y²` on `ℝ³` with `W` the plane `z = 0` and `H` the `z`-axis gives
  the cone of rank 2 of 1.1; `−Q` with the roles of `W` and `H` exchanged gives the cone of
  rank 1.
- `Q (x, y) = x y` on `ℝ²`: with `W` the antidiagonal and `H` the diagonal, `{x y ≤ 0}` is the
  union of the second and fourth closed quadrants, of rank 1.

*Needs:* 1.1, 1.2; Mathlib `ConvexCone`, `ConvexCone.Pointed`, `ConvexCone.Salient`,
`convexHull_eq_union`, `geometric_hahn_banach_point_closed`, `QuadraticForm`,
`QuadraticMap.polar`, `IsCompl`.

## Layer 2: monotone semiflows

In Layers 2 and 3, `C` satisfies the standing hypotheses, `D ⊆ E`, and `φ` is a semiflow on `D`.

### 2.1 Monotone and strongly monotone semiflows

Define (Sánchez, Definition 5 and p. 1981, for semiflows of `C¹` fields on `ℝⁿ`;
Feng–Wang–Wu, Definition 2.2, for `k`-solid cones on a Banach space):

- `IsMonotoneWrt φ C`: for all `x, y : D` with `x ∼ y` and all `t`, `φ t x ∼ φ t y`;
- `IsStronglyMonotoneWrt φ C`: for all `x, y : D` with `x ≠ y` and `x ∼ y` and all `t > 0`,
  `φ t x ≈ φ t y`.

Prove:

- A strongly monotone semiflow is monotone (`IsStronglyMonotoneWrt.isMonotoneWrt`), for every
  set `C`: for `x = y` the hypothesis `x ∼ y` already says `0 ∈ C`.
- (Feng–Wang–Wu, Remark 3.2.) If `φ` is strongly monotone, `x ≠ y`, `x ∼ y` and `τ > 0`,
  there are neighbourhoods `U` of `x` and `V` of `y` in `D` with `φ t u ∼ φ t v` for all
  `u ∈ U`, `v ∈ V` and `t ≥ τ`.
- (Feng–Wang–Wu, Lemma 4.1.) If `φ` is strongly monotone, `K₁, K₂ ⊆ D` are compact and
  disjoint and `K₁ ∼ K₂`, then for every `T > 0` there are open sets `U ⊇ K₁`, `V ⊇ K₂` of `D`
  with `φ t u ∼ φ t v` for all `u ∈ U`, `v ∈ V` and `t ≥ T`.
- If `φ` is strongly monotone, `S ⊆ D` is ordered and `φ t '' S = S` for some `t > 0`, then
  `S` is strongly ordered.
- If `φ` is monotone and `x ∼ y` fails for `φ t x`, `φ t y` at some time `t`, it fails at all
  earlier times: being unrelated is inherited backwards along pairs of orbits.

**Checks.**
- The flow `φ t x = e^(At) x` of a linear field `A` on `E` is strongly monotone with respect to
  a cone `C` of rank `k` if and only if `e^(At) (C \ {0}) ⊆ interior C` for all `t > 0`. For
  `A = diag(1, 1, −1)` on `ℝ³` and `C = {x² + y² ≥ z²}` this holds:
  `e^(At) (x, y, z) = (e^t x, e^t y, e^(−t) z)`.
- The identity flow on `E` is monotone with respect to every `C`, and strongly monotone exactly
  when `C \ {0} ⊆ interior C`. For a closed set invariant under scalars in a space of dimension
  at least 2 this forces `C = {0}` or `C = E`, because `C \ {0}` is then open and closed in the
  connected set `E \ {0}`.
- For `C = E` every semiflow is strongly monotone; for `C = {0}` also, vacuously.

*Needs:* Mathlib `Flow`, `interior`, `IsCompact.elim_finite_subcover`.

### 2.2 Pseudo-ordered and unordered orbits

Define `IsPseudoOrdered φ C x`: there are times `s, t` with `φ s x ≠ φ t x` and
`φ s x ∼ φ t x` (Feng–Wang–Wu, Definition 2.3). A pseudo-ordered point is not an equilibrium.
A point that is not pseudo-ordered has an unordered forward orbit. Prove:

- If `φ` is strongly monotone and `0 ∉ interior C`, the set of pseudo-ordered points is open
  in `D`.
- (Feng–Wang–Wu, Theorem D; `sub_notMem_of_not_isPseudoOrdered`.) If `φ` is strongly monotone and
  `x` is not pseudo-ordered and has a precompact forward orbit, then `ω(x)` is unordered: `p ∼ q`
  fails for all distinct `p, q ∈ ω(x)`. Route: if `p ≠ q` in `ω(x)` were related, 2.1 gives disjoint
  neighbourhoods `U`, `V` and `T` with `φ T '' U ∼ φ T '' V`; the orbit of `x` visits both, at times
  `t₁ ≠ t₂`, so `φ (t₁ + T) x ∼ φ (t₂ + T) x`. If these two points are distinct, `x` is
  pseudo-ordered. If they are equal, the orbit of `x` is eventually periodic, so `ω(x)` is contained
  in the forward orbit, which is unordered. Neither this route nor the proof of the statement of
  2.1 that it uses (Remark 3.2) needs the precompactness of the orbit or the standing hypotheses
  on `C`.

**Checks.**
- For the linear flow `(e^t x, e^t y, e^(−t) z)` and `C = {x² + y² ≥ z²}`: a point with
  `(x, y) ≠ 0` is pseudo-ordered; a point `(0, 0, z)`, `z ≠ 0`, is not, and its forward orbit,
  on the `z`-axis, is unordered.
- For a classical strongly monotone flow (`C = K ∪ −K`), a pseudo-ordered orbit is one that
  contains two points comparable in the order of `K`.

*Needs:* 2.1; PoincareBendixson 1.1.

## Layer 3: the order structure of limit sets

In this layer `φ` is strongly monotone with respect to `C`. For a point `x` with precompact
forward orbit on whose ω-limit set the time maps are injective
(`∀ t, Set.InjOn (φ t) (ω(x))`), PoincareBendixson 1.1 gives the flow `ψ : Flow ℝ ↥(ω(x))`
extending `φ`, that is with `ψ t p = φ t p` for `t ≥ 0`; orbits, α-limit sets and invariance
inside `ω(x)` refer to `ψ`. Conversely, a flow on `ω(x)` extending `φ` makes the time maps
injective there and is unique, so the statements below whose conclusion mentions `ψ` take it as
a hypothesis in place of injectivity. Such a flow is the flow extension of Feng–Wang–Wu
(Definition 2.4), whose existence is their assumption (A2); injectivity holds for semiflows
generated by locally Lipschitz vector fields (4.1).

### 3.1 Non-wandering points

A point `x : D` is *non-wandering* when for every neighbourhood `U` of `x` in `D` and every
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

- Let `x` be pseudo-ordered with precompact forward orbit and time maps injective on `ω(x)`.
  Then for every `p ∈ ω(x)` the closure of the `ψ`-orbit of `p` is ordered
  (`isOrderedWrt_closure_orbit`).

Route, as in the source. Let `φ t₁ x ∼ φ t₂ x` be distinct, `t₁ < t₂`, and let `q = ψ s p`
be a point of the orbit of `p` that is not an equilibrium. Choose `τₖ → ∞` with
`φ (τₖ + t₁) x → q`; then `φ (τₖ + t₂) x → ψ (t₂ − t₁) q`, and `q ∼ ψ (t₂ − t₁) q` because `C`
is closed. If these two points are distinct, take `T = t₂ − t₁`. If they are equal, use 2.1 at
the pair `(φ (t₁ + 1) x, φ (t₂ + 1) x)`, whose difference is interior to `C`: for some `δ > 0`
and all large `k`, `φ (τₖ + t₁ + a) x ∼ φ (τₖ + t₂ + b) x` for `|a|, |b| ≤ δ`, and in the
limit `ψ a q ∼ ψ b q` for `|a|, |b| ≤ δ`; since `q` is not an equilibrium there is `T ∈ (0, δ]`
with `ψ T q ≠ q`. (The limits at negative `a` exist because the forward orbit of `x` is
precompact and the time maps are injective on `ω(x)`.) In both cases `q ∼ φ T q` and
`q ≠ φ T q` for some `T > 0`, and `q` is non-wandering, so by 3.1 the closure of the forward
orbit of every `ψ s p` is ordered. Two points of the closure of the full orbit are limits of
pairs lying on a common forward orbit, so they are related.

*Needs:* 2.1, 2.2, 3.1; PoincareBendixson 1.1.

### 3.3 The trichotomy

Let `x` be pseudo-ordered with precompact forward orbit and time maps injective on `ω(x)`.
Prove:

- (Feng–Wang–Wu, Lemma 4.2.) If `A ⊆ ω(x)` is compact and invariant and some
  `a ∈ ω(x) \ A` has `a ∼ A`, then `A ∼ ω(x)`, and moreover there is a time `s₀` with
  `φ s x ∼ A` for all `s ≥ s₀`. This statement does not use that `x` is pseudo-ordered.
- (Feng–Wang–Wu, Theorem B; `omegaLimit_trichotomy`.) One of the following holds:
  1. `ω(x)` is ordered;
  2. `ω(x)` is unordered and consists of equilibria;
  3. there is an ordered invariant set `B` with `B ⊆ ω(x)` and `B ≠ ω(x)` such that for every
     `p ∈ ω(x) \ B` the α-limit set and the ω-limit set of `p` under `ψ` are contained in `B`
     and the α-limit set of `p` consists of equilibria.
- *Corollary.* If `ω(x)` contains no equilibrium, then `ω(x)` is ordered
  (`isOrderedWrt_omegaLimit`), and it is strongly ordered (2.1).

Route (Feng–Wang–Wu, §4). Write `Ω = ω(x)` and, for `a ∈ Ω`, `O(a)` for the `ψ`-orbit of `a`
and `Ō(a)` for its closure, a compact invariant set that is ordered by 3.2. If `Ō(a) = Ω` for
some `a`, the first alternative holds; assume from now on that `Ō(a) ≠ Ω` for every `a`. Call
`Ō(a)` *of the first kind* when `Ō(a) ∼ Ω` and *of the second kind* otherwise, and let `B` be
the union of the orbit closures of the first kind; `B` is invariant and `B ∼ Ω`, so `B` is
ordered. The following statements are proved in this order.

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
   so there
   is `δ > 0` such that `ψ σ₁ a₁` and `ψ σ₂ a₂` are unrelated for all `|σ₁|, |σ₂| ≤ δ`, and by
   backward inheritance (2.1), applied to each such pair, `ψ (−tₖ + σ₁) a₁` and
   `ψ (−tₖ + σ₂) a₂` are unrelated for all `k`. If `ψ s₁ c` and `ψ s₂ c` were distinct and
   related for some `|s₁|, |s₂| ≤ δ/2`, then for small `ε > 0` the difference of
   `ψ (s₁ + ε) c` and `ψ (s₂ + ε) c` would be interior to `C`, and so would that of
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
   set. No orbit closure is open in `Ω`, since `Ω` is connected (PoincareBendixson 1.1) and
   is not an orbit closure; by minimality this means that every neighbourhood of every
   `a ∈ Ω` contains points of `Ω` outside `Ō(a)`. If `a ∈ Ω` were not an equilibrium, take
   `T > 0` with `ψ T a ≠ a`; these two points are related by 3.2, so by 2.1 the points near
   `ψ T a` are related to `a` after a common positive time, among them points of other orbit
   closures. This is a contradiction, so `Ω` consists of equilibria, and it is unordered by
   step 4. This is the second alternative.

The corollary follows because `Ω` is nonempty, which excludes the second alternative, and
because in the third alternative the α-limit set of a point of `Ω \ B` is a nonempty set of
equilibria.

**Checks.**
- For the linear flow `(e^t x, e^t y, e^(−t) z)` no nonzero orbit is precompact, and the
  theorem says nothing; for the field of the Check of 5.1, `ω(x)` is a periodic orbit in the
  plane `w = 0`, which is ordered: the first alternative.
- An ω-limit set consisting of one equilibrium satisfies the first two alternatives
  simultaneously; the alternatives are not exclusive.
- Without strong monotonicity the corollary fails: for `C = {x² + y² ≥ z²}` in `ℝ³` and the
  flow that rotates about the `x`-axis, the orbit of `(0, 1, 0)` is the unit circle of the
  plane `x = 0`; it is pseudo-ordered, since `(0, 1, 0) ∼ (0, −1, 0)`, it is its own ω-limit
  set, it contains no equilibrium, and it is not ordered, since
  `(0, 1, 0) − (0, 1/2, √3/2) = (0, 1/2, −√3/2) ∉ C`. This flow is not monotone with respect
  to `C`.

*Needs:* 2.1, 2.2, 3.1, 3.2; PoincareBendixson 1.1.

## Layer 4: strongly monotone vector fields

In this layer `E` is finite-dimensional, `S ⊆ E`, and `F : E → E` with
`LocallyLipschitzOn S F`.

### 4.1 Strong monotonicity of a field and the semiflow on an orbit closure

Define `IsStronglyMonotoneOn F C S`: for every `T > 0` and all curves `u, v : ℝ → E` that are
integral curves of `F` on `Set.Icc 0 T` with values in `S` there, if `u 0 ≠ v 0` and
`u 0 ∼ v 0` then `u t ≈ v t` for all `t ∈ Set.Ioc 0 T`. Prove:

- If `φ : Flow ℝ E` is generated by `F` in the sense of PoincareBendixson (so `S = Set.univ`),
  then `IsStronglyMonotoneOn F C Set.univ` if and only if `φ t x ≈ φ t y` for all `x ≠ y` with
  `x ∼ y` and all `t > 0`.
- *The semiflow on an orbit closure.* Let `γ` be a forward solution with values in a compact
  set `K₀ ⊆ S`, and `K = closure (γ '' Set.Ici 0)`. Let `G` be the globally Lipschitz field
  equal to `F` on `K₀` given by PoincareBendixson 2.3. Then `K` is forward invariant under
  `TauCeti.flowOfLipschitz G`, and the restriction is a semiflow `φ` on `K`
  (`Flow.restrictNonneg`, `Flow.restrict`) such that: `φ t (γ s) = γ (s + t)` for `s, t ≥ 0`;
  every forward orbit of `φ` is a forward solution of `F` with values in `K`; the time maps of
  `φ` are injective; `φ` does not depend on the choice of `G`; and the image in `E` of
  `omegaLimit atTop φ {γ 0}` is `{y | MapClusterPt y atTop γ}`.
- If `IsStronglyMonotoneOn F C S`, the semiflow `φ` on `K` is strongly monotone with respect
  to `C`; the point `γ 0` is pseudo-ordered for `φ` if and only if `γ s ≠ γ t` and
  `γ s ∼ γ t` for some `s, t ≥ 0`; an equilibrium of `φ` is a zero of `F` in `K`.
- If `C` is a cone of rank `k`, `F (γ τ) ∈ interior C` and `F (γ τ) ≠ 0` for some `τ ≥ 0`, then
  `γ` is pseudo-ordered in this sense: `(γ (τ + h) − γ τ) / h` lies in the open set
  `interior C` for small `h > 0`. (In Sánchez's terms, §3, p. 1982, a solution *of type I*,
  one whose velocity is eventually interior to `C`, is pseudo-ordered.)

**Checks.**
- `F x = A x` linear: `IsStronglyMonotoneOn F C Set.univ` is the condition
  `e^(At) (C \ {0}) ⊆ interior C` for `t > 0` of the Check of 2.1.
- `S` a single point `{p}` with `F p = 0`: the only solutions in `S` are constant, and the
  field is strongly monotone on `S` for every `C`.

*Needs:* 2.1, 2.2; PoincareBendixson 1.1, 2.1, 2.3; Mathlib `IsIntegralCurveOn`,
`Flow.restrict`, `Flow.restrictNonneg`; Tau Ceti `TauCeti.flowOfLipschitz`.

### 4.2 Criteria for strong monotonicity

Prove:

- *Quadratic cones.* (Feng–Wang–Wu, Proposition 6.1; the hypothesis there is written for all
  `x, y` and is meant for `x ≠ y`.) Let `Q`, `W`, `H` be as in 1.3, `C = {x | Q x ≤ 0}`, and
  `B` the symmetric bilinear form with `B(x, x) = Q x` (half of `QuadraticMap.polar Q`).
  Suppose there is a real `λ`, of either sign, with
  `B(x − y, F x − F y + λ • (x − y)) < 0` for all `x ≠ y` in `S`. Then
  `IsStronglyMonotoneOn F C S` (`isStronglyMonotoneOn_of_polar_neg`). Route: for two solutions
  `u, v` in `S` with `u 0 ≠ v 0`, uniqueness backwards in time gives `u t ≠ v t` throughout, and
  `d/dt [e^(2λt) Q(u − v)] = 2 e^(2λt) B(u − v, F u − F v + λ (u − v)) < 0`; so `Q(u − v)` is
  negative at positive times when it is nonpositive at time `0`, and the open set
  `{x | Q x < 0}` lies in `interior C`. The route does not use `W`, `H` or the definiteness of
  `Q` on them.
- *Differential form.* If moreover `S` is open and convex, `F` is continuously differentiable
  on `S`, and `B(z, fderiv ℝ F x z) + λ Q z < 0` for all `x ∈ S` and all `z ≠ 0`, then the
  hypothesis of the previous bullet holds, by integrating along the segment from `y` to `x`.
  In coordinates with `Q z = zᵀ P z` the condition is that `P DF(x) + DF(x)ᵀ P + 2λ P` is
  negative definite for every `x ∈ S`.
- *Cooperativity.* (Sánchez, Definition 6 and Proposition 1, p. 1982, for `S = ℝⁿ`.) Let `S`
  be open and convex and `F` continuously differentiable on `S`. For two integral curves
  `u, v` of `F` in `S` on `[0, T]`, which may be equal, put
  `A(t) = ∫₀¹ fderiv ℝ F (v t + s • (u t − v t)) ds`; for `u = v` this is
  `fderiv ℝ F (u t)`. Call `F` *`C`-cooperative on `S`* (`IsCooperativeOn F C S`) when, for all
  such `u`, `v`, `T`, every solution `w` on `[0, T]` of the linear equation `w' = A(t) w` with
  `w 0 ∈ C \ {0}` has `w t ∈ interior C` for `0 < t ≤ T`. Then a `C`-cooperative field is strongly
  monotone on `S` (`IsCooperativeOn.isStronglyMonotoneOn`): the difference `u − v` solves that
  equation.
- *Velocities of a cooperative field.* (Sánchez, §3, p. 1982.) If `F` is `C`-cooperative on
  `S` and `γ` is a forward solution with values in `S` and `F (γ τ) ∈ C \ {0}` for some
  `τ ≥ 0`, then `F (γ t) ∈ interior C` (`IsCooperativeOn.mem_interior_of_mem`) and
  `F (γ t) ≠ 0` for all `t > τ`; in particular `γ` is pseudo-ordered (4.1). Route: `w t = F (γ t)`
  is the derivative of `γ` and solves `w' = fderiv ℝ F (γ t) w`, the linear equation of the pair
  `u = v = γ`.
- *The pointwise criterion for quadratic cones.* (Sánchez, Proposition 7, p. 1988.) Let `Q`,
  `W`, `H`, `B` be as in the first bullet, `S` open and convex and `F` continuously
  differentiable on `S`. If `B(ξ, fderiv ℝ F x ξ) < 0` for every `x ∈ S` and every `ξ ≠ 0`
  with `Q ξ = 0`, then `F` is `{x | Q x ≤ 0}`-cooperative on `S`
  (`isCooperativeOn_of_polar_neg`). Route: for a solution `w` of `w' = A(t) w` with `w 0 ≠ 0`, the
  function `a t = Q (w t)` has `a' t = 2 ∫₀¹ B(w t, fderiv ℝ F (v t + s • (u t − v t)) (w t)) ds`,
  which is negative whenever `a t = 0`; so `a 0 ≤ 0` gives `a t < 0` for `t > 0`, and `w t`
  lies in the open set `{x | Q x < 0} ⊆ interior C`. As in the first bullet, the route does not
  use `W`, `H` or the definiteness of `Q` on them. The hypothesis
  holds as soon as for every `x ∈ S` there is a real `λ(x)` with
  `B(ξ, fderiv ℝ F x ξ) + λ(x) Q ξ < 0` for all `ξ ≠ 0` (Sánchez's condition (8), p. 1989:
  `P DF(x) + DF(x)ᵀ P + 2λ(x) P` negative definite); with `λ` independent of `x` this is the
  hypothesis of the second bullet. R. A. Smith's condition is the stronger, uniform form recorded in
  5.2.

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
- For `k = 0`, `W = ⊥`, `H = E` and `Q x = ‖x‖²` on a Euclidean space, the hypothesis with
  `λ = 0` is `⟨x − y, F x − F y⟩ < 0`; the cone is `{0}`, and strong monotonicity holds
  vacuously.

*Needs:* 1.3, 4.1; Mathlib `QuadraticMap.polar`, `ODE_solution_unique_of_mem_Icc_left`,
`fderiv`, `intervalIntegral`.

### 4.3 Reduction to dimension k

Let `C` be a cone of rank `k` with `IsComplementedOfRank C k`, and let `H`, `W`, `Θ` be as in
1.2. Let `K₀ ⊆ S` be compact, `G` the globally Lipschitz field equal to `F` on `K₀`
(PoincareBendixson 2.3), and `L ⊆ K₀` a compact ordered set invariant under the flow `Φ` of
`G`. Prove (the last assertion of Theorem B of Feng–Wang–Wu, whose proof refers to
Theorem 3.17 of Hirsch–Smith; here for fields, where the projected field exists):

- `Θ` is injective on `L` and `m ‖a − b‖ ≤ ‖Θ a − Θ b‖` for `a, b ∈ L`.
- `F a ∈ C` for every `a ∈ L`, so `Θ (F a) = 0` if and only if `F a = 0`. (The difference
  quotients of the solution through `a` lie in `C`, which is closed and invariant under
  scalars.)
- There is a globally Lipschitz `Ĝ : W → W` with `Ĝ (Θ a) = Θ (F a)` for all `a ∈ L`
  (`a ↦ Θ (F a)` is Lipschitz on `L`, the inverse of `Θ` on `Θ '' L` is Lipschitz, and
  `LipschitzOnWith.extend_finite_dimension` extends).
- With `Ψ = TauCeti.flowOfLipschitz Ĝ` on `W`: `Θ (Φ t a) = Ψ t (Θ a)` for all `a ∈ L` and
  `t : ℝ`; `Θ '' L` is compact and invariant under `Ψ`; `Θ` restricts to a homeomorphism
  `L ≃ₜ Θ '' L` conjugating the two flows; the zeros of `Ĝ` in `Θ '' L` are the images of the
  zeros of `F` in `L`; and `L` is internally chain transitive for `Φ` if and only if `Θ '' L`
  is for `Ψ` (PoincareBendixson 1.2).

The injectivity of `Θ` on `L`, the field `Ĝ` and the conjugacy `Θ (Φ t a) = Ψ t (Θ a)` are
stated as `exists_lipschitzWith_projection_conj` for any globally Lipschitz field `G` and any
compact ordered set invariant under its flow; since `L ⊆ K₀`, there `Θ (F a) = Θ (G a)`.

**Checks.**
- `k = finrank ℝ E`, `C = E`, `H = ⊥`, `W = ⊤`: `Θ` is the identity and the statement is
  empty.
- `k = 1`: a compact ordered invariant set is conjugate to a compact invariant set of a flow
  on a line, so it consists of equilibria and of orbits joining them, and contains no periodic
  orbit. With 3.1 it follows that a periodic orbit of a field strongly monotone with respect
  to `K ∪ −K`, for `K` as in 1.3, is unordered: if two of its points were related, 3.1 would
  make the whole orbit ordered. This is the classical fact that a strongly monotone flow has
  no periodic orbit containing two comparable points.
- For the field `F (z, w) = (f z, −μ w)` of 4.2 and `L` a periodic orbit of `f` in the plane
  `w = 0`: `Θ` is the projection to the plane and `Ĝ` may be taken to be `f`.

*Needs:* 1.2, 4.1; PoincareBendixson 1.2, 2.1, 2.3; Mathlib
`LipschitzOnWith.extend_finite_dimension`; Tau Ceti `TauCeti.flowOfLipschitz`,
`TauCeti.eq_flowOfLipschitz`.

## Layer 5: the Poincaré–Bendixson theorem for cones of rank 2

### 5.1 The theorem

Let `E` be finite-dimensional, `C` a cone of rank 2 with `IsComplementedOfRank C 2`, `S ⊆ E`,
`F` locally Lipschitz on `S` with `IsStronglyMonotoneOn F C S`. Let `γ` be a forward solution
with values in a compact set `K₀ ⊆ S`, pseudo-ordered (`γ s ≠ γ t` and `γ s ∼ γ t` for some
`s, t ≥ 0`), and let `Ω = {y | MapClusterPt y atTop γ}`. Prove (Feng–Wang–Wu, Theorem C, for a
semiflow on a Banach space; Sánchez, Theorem 1, p. 1982, for cooperative `C¹` fields on `ℝⁿ`,
whose form is the first corollary of 5.2):

- If `F` has no zero in `Ω`, then there are `η : ℝ → E` and `T > 0` with
  `IsIntegralCurve η (fun _ ↦ F)`, `Function.Periodic η T` and `Set.range η = Ω`
  (`exists_periodic_isIntegralCurve_range_eq`). Moreover `Ω` is strongly ordered
  (`sub_mem_interior_of_mapClusterPt`).

Route. Let `φ` be the semiflow on `K = closure (γ '' Set.Ici 0)` of 4.1 and `x = γ 0`; it is
strongly monotone with injective time maps, `x` is pseudo-ordered, and `ω(x)` corresponds to
`Ω`.

1. By 3.3, `Ω` is ordered and strongly ordered. It is compact, connected and invariant under
   the flow `Φ` of `G`, and internally chain transitive (PoincareBendixson 1.1, 1.2).
2. Apply 4.3 with `L = Ω` and `k = 2`: `Θ` carries `Ω` homeomorphically onto a compact
   connected set `A = Θ '' Ω` in the plane `W`, invariant and internally chain transitive for
   the flow `Ψ` of the Lipschitz field `Ĝ`, and `Ĝ` has no zero on `A`.
3. By PoincareBendixson 5.3, every point of `A` is periodic for `Ψ`, and either `A` is a
   single periodic orbit, in which case `Ω` is the orbit of a periodic complete solution of
   `F` and the theorem is proved, or there are a periodic orbit `J ⊆ A` and points
   `a, b ∈ A \ J` on different sides of `J`.
4. Exclude the second case. Let `ζ ⊆ Ω` be the preimage of `J`, a periodic orbit of `Φ`, a
   compact invariant proper subset of `Ω`. Every point of `Ω \ ζ` is related to `ζ`, so by the
   first statement of 3.3 there is `s₀` with `γ s ∼ ζ` for all `s ≥ s₀`. If `γ s ∈ ζ` for some
   `s`, then `Ω = ζ`, which is excluded. Otherwise, for `s ≥ s₀` and `w ∈ ζ` the difference
   `γ s − w` is a nonzero element of `C`, so `Θ (γ s) ≠ Θ w`: the continuous curve
   `s ↦ Θ (γ s)`, `s ≥ s₀`, avoids `J`, hence stays on one side of `J` (PoincareBendixson 3.1).
   Every point of `A` is a limit of points of this curve, so `A \ J` lies in the closure of
   one side, hence on one side, of `J`. This contradicts step 3.

**Checks.**
- `E = ℂ × ℝ`, `F (z, w) = ((i + (1 − ‖z‖) / (1 + ‖z‖²)) z, −μ w)` with `μ` larger than a
  Lipschitz constant of the planar factor, `C = {‖z‖² ≥ w²}` (4.2). The solution from
  `(z₀, w₀)` with `z₀ ≠ 0` is bounded and pseudo-ordered (at large times `w` is small and `z`
  moves around the unit circle), `Ω` is the unit circle of the plane `w = 0`, which contains
  no zero of `F`, and it is a periodic orbit. The solution from `(0, w₀)`, `w₀ ≠ 0`, stays on
  the `w`-axis, is unordered and not pseudo-ordered, and converges to the equilibrium `0`.
- `E` a plane and `C = E`, a cone of rank 2 complemented by `H = ⊥`: every field is strongly
  monotone, a solution is pseudo-ordered exactly when it is not constant, and the statement
  is the planar theorem PoincareBendixson 5.5.
- Rank 2 cannot be replaced by rank 3: for `E = ℝ³` and `C = E`, a cone of rank 3 complemented
  by `⊥`, every field is strongly monotone and every nonconstant solution pseudo-ordered, but
  the Poincaré–Bendixson theorem fails in `ℝ³`.
- The conclusion is about pseudo-ordered solutions only. For a solution that is not
  pseudo-ordered, 2.2 says that `Ω` is unordered and nothing more.

*Needs:* 1.2, 3.3, 4.1, 4.3; PoincareBendixson 1.1, 1.2, 2.3, 3.1, 5.3.

### 5.2 Corollaries

Prove:

- *Sánchez's theorem.* (Sánchez, Theorem 1, p. 1982; `exists_periodic_of_isCooperativeOn`.) Let `E`
  have dimension `n`, let `C` be a cone of rank 2 with `C = closure (interior C)` whose
  complementary cone `closure Cᶜ` is `(n − 2)`-solid, and let `F` be continuously differentiable and
  `C`-cooperative on `E` (4.2). Let `γ` be a forward solution whose ω-limit set `Ω` is nonempty and
  compact and contains no zero of `F`, and suppose `F (γ τ) ∈ C` for some `τ ≥ 0`. Then `Ω` is the
  range of a periodic complete solution of `F`. Route: `γ` is bounded (PoincareBendixson 1.1), so it
  stays in a compact set; `C` is complemented (1.2); `F (γ τ) ≠ 0`, since otherwise `γ` is constant
  from time `τ` on and `Ω` is a zero of `F`; so `γ` is pseudo-ordered and `F` is strongly monotone
  (4.2), and 5.1 applies. Sánchez assumes `C` to be 2-solid where `C = closure (interior C)` is
  assumed here. His reduction to the plane (Proposition 3, p. 1984) uses that the projection along a
  subspace `H` with `H \ {0} ⊆ interior (closure Cᶜ)` is injective on ordered sets, that is
  `H ∩ C = {0}`; by the Check of 1.2 this does not follow from the solidity of `C` and of its
  complementary cone, and by 1.2 it does follow when `C` is the closure of its interior, as it is
  for the cones of his examples: quadratic cones, `K ∪ −K` for a convex cone `K` with nonempty
  interior, and the complementary cone of the latter.
- *Flows.* Let `φ : Flow ℝ E` be generated by `F` (so `F` is locally Lipschitz on `E`) and
  strongly monotone with respect to a complemented cone `C` of rank 2. If the forward orbit of
  `x` is bounded, `x` is pseudo-ordered and `ω(x)` contains no equilibrium, then `ω(x)` is a
  periodic orbit: `ω(x) = Flow.orbit φ y` for some `y` with `F y ≠ 0` and `φ T y = y`, `T > 0`
  (`omegaLimit_eq_orbit`).
- *Existence of a closed orbit.* Under the same hypotheses on `φ`, a compact forward invariant
  set that contains a pseudo-ordered point and no equilibrium contains a periodic orbit.
- *Quadratic cones.* Let `Q`, `W`, `H` be as in 1.3 with `finrank ℝ W = 2`, and let `F` be
  locally Lipschitz on `S` with `B(x − y, F x − F y + λ • (x − y)) < 0` for all `x ≠ y` in `S`
  and some real `λ`. If a forward solution `γ` stays in a compact subset of `S`, has
  `γ s ≠ γ t` and `Q (γ s − γ t) ≤ 0` for some `s, t ≥ 0`, and `F` has no zero in its ω-limit
  set, then that ω-limit set is the range of a periodic complete solution
  (`exists_periodic_of_polar_neg`). (Feng–Wang–Wu, Proposition 6.1 with Theorem C; under the
  stronger hypothesis `B(x − y, F x − F y + λ (x − y)) ≤ −ε ‖x − y‖²` with `λ, ε > 0` this is the
  setting of R. A. Smith's theorem.)
- *Velocity in the cone.* In 5.1 the hypothesis that `γ` is pseudo-ordered may be replaced by:
  `F (γ τ) ∈ interior C` and `F (γ τ) ≠ 0` for some `τ ≥ 0` (4.1); and, when `S` is open and
  convex and `F` is continuously differentiable and `C`-cooperative on `S`, by:
  `F (γ τ) ∈ C` and `F (γ τ) ≠ 0` for some `τ ≥ 0` (4.2).

**Checks.**
- The first Check of 5.1 is an instance of the quadratic-cone corollary with
  `Q (z, w) = w² − ‖z‖²` and of the flow corollary, the field being globally Lipschitz.
- For Sánchez's example of 4.2, `F (u, v) = (α u, G v)`, every bounded solution lies in the
  subspace `u = 0`, where no solution is pseudo-ordered and the velocity is never in `C`
  unless it is zero; the theorems apply to nothing, and the dynamics of `G` is unconstrained.
- In Sánchez's theorem with `n = 2` the cone is `C = E`, the complementary cone is empty and
  vacuously `0`-solid, every `C¹` field is `C`-cooperative, and the statement is the planar
  theorem for `C¹` fields.
- For the linear flow of `A = diag(1, 1, −1)`, strongly monotone with respect to
  `{x² + y² ≥ z²}`, the bounded forward orbits are those on the `z`-axis, which consists of the
  equilibrium `0` and of points that are not pseudo-ordered: the corollaries apply to nothing,
  consistently with the absence of periodic orbits.

*Needs:* 1.2, 1.3, 4.1, 4.2, 5.1; PoincareBendixson 1.1, 2.1.

## Scope and ownership

This roadmap owns: cones of rank `k`, solid and complemented cones and the associated
projection; monotone and strongly monotone semiflows with respect to a closed symmetric set;
pseudo-ordered and unordered orbits; the theorems of Feng–Wang–Wu on the order structure of
ω-limit sets (their Theorems A, B, D); strong monotonicity of vector fields with the
quadratic-cone criteria of R. A. Smith, Sánchez and Feng–Wang–Wu and Sánchez's cooperativity;
the reduction of ordered invariant sets to dimension
`k`; and the Poincaré–Bendixson theorem for cones of rank 2.

It takes from PoincareBendixson everything planar and all general topological dynamics, and
repeats none of it.

Generality. The theorems of Layer 3 are stated for continuous semiflows on subsets of normed
spaces, the generality of Feng–Wang–Wu, since their proofs use only the topology of the phase
space, the closedness and symmetry of `C`, and `0 ∈ C`. The theorems of Layers 4 and 5 are
stated for locally Lipschitz vector fields in finite dimension, and for complemented cones in
the sense of Feng–Wang–Wu. This covers the locally Lipschitz fields on subsets of `ℝⁿ` of
Feng–Wang–Wu, §6, and it covers Sánchez's theorem for cooperative `C¹` fields on `ℝⁿ` (5.2)
for every cone that is the closure of its interior; for a cone of rank 2 that is only assumed
2-solid with `(n − 2)`-solid complementary cone, and is not complemented, no statement is made.
Theorem C of Feng–Wang–Wu for continuous semiflows on Banach spaces that are not generated by a
vector field is not a target: the reduction to the plane in 4.3 projects the vector field, and
a semiflow without one has no planar field to which the planar theory applies.

Not in this roadmap: the cones of sign variations (the sets of vectors with at most `k − 1`
sign changes) and `k`-cooperative systems, with their theory of compound matrices and total
positivity; monotone cyclic feedback systems and integer-valued Lyapunov functionals; the
generalized Perron–Frobenius and Krein–Rutman theorems for operators preserving a cone of rank
`k` (Krasnosel'skij–Lifshits–Sobolev, Fusco–Oliva), which the route taken here does not use;
generic convergence and the generic Poincaré–Bendixson theorem for strongly monotone flows; the
closing lemma and the invariant manifold theory used in Sánchez's original proof; classical
monotone dynamical systems beyond the identification of 1.3 (monotone convergence criterion,
limit set dichotomy, competitive and cooperative systems); and semiflows of delay and parabolic
equations.

## Exact supplier contracts

### From Mathlib

- `Flow`, `Flow.restrict`, `Flow.restrictNonneg`, `Flow.orbit`, `omegaLimit`
  (`Mathlib.Dynamics.Flow`, `Mathlib.Dynamics.OmegaLimit`).
- `IsIntegralCurve`, `IsIntegralCurveOn` (`Mathlib.Analysis.ODE.Basic`);
  `ODE_solution_unique_of_mem_Icc_left` (`Mathlib.Analysis.ODE.ExistUnique`).
- `LocallyLipschitzOn`, `LipschitzWith`, `LipschitzOnWith.extend_finite_dimension`.
- `Submodule`, `IsCompl`, `Submodule.projectionOnto`, `Module.rank`, `Module.finrank`,
  `Submodule.finrank_sup_add_finrank_inf_eq`, `ContinuousLinearEquiv`.
- `ConvexCone`, `ConvexCone.Pointed`, `ConvexCone.Salient` (`Mathlib.Geometry.Convex.Cone.Basic`);
  `convexHull_eq_union`; `geometric_hahn_banach_point_closed`.
- `QuadraticForm`, `QuadraticMap.polar`.
- `IsCompact.exists_isMinOn`, `IsCompact.elim_finite_subcover`, `MapClusterPt`,
  `Function.Periodic`, `fderiv`, `intervalIntegral`.

### From Tau Ceti

- `TauCeti.flowOfLipschitz`, `TauCeti.eq_flowOfLipschitz`,
  `TauCeti.hasDerivAt_flowOfLipschitz` (`TauCeti.Dynamics.Flow.OfLipschitz`).

### From TauCetiRoadmap.PoincareBendixson

- 1.1: limit sets of points of flows and semiflows: compactness, connectedness and invariance
  of the ω-limit set of a point with precompact forward orbit; the flow on a compact invariant
  set on which the time maps of a semiflow are injective; a curve in a finite-dimensional
  space with nonempty compact ω-limit set is bounded.
- 1.2: `IsInternallyChainTransitive`; ω-limit sets of precompact orbits are internally chain
  transitive; transport along a conjugacy.
- 2.1: flows generated by locally Lipschitz fields; uniqueness; equilibria are the zeros of
  the field; periodic orbits.
- 2.3: a field locally Lipschitz on `S` agrees on a compact `K ⊆ S` with a globally Lipschitz
  field `G`; a forward solution in `K` is a forward orbit of the flow of `G`; its ω-limit set
  is invariant under that flow and consists of complete solutions of `F`.
- 3.1: a continuous curve avoiding a Jordan curve in a plane stays on one side of it; each side
  is open.
- 5.3: a nonempty compact invariant internally chain transitive set without equilibria of a
  flow generated by a locally Lipschitz field on a plane consists of periodic points, and is a
  single periodic orbit unless some periodic orbit in it has points of the set on both sides.
- 5.5: the planar Poincaré–Bendixson theorem for a solution confined to a compact set, used
  only in a Check.

## References

- L. A. Sánchez, *Cones of rank 2 and the Poincaré–Bendixson property for a new class of
  monotone systems*, J. Differential Equations 246 (2009), 1978–1990,
  doi:10.1016/j.jde.2008.10.015. Definitions 1–6 (pp. 1980–1982), Proposition 1 and Theorem 1
  (p. 1982), §3 (types of solutions, Proposition 2, pp. 1982–1983), Proposition 3 (p. 1984),
  Proposition 7 (p. 1988), conditions (8) and (9) and the final example (p. 1989).
- L. Feng, Y. Wang, J. Wu, *Semiflows "monotone with respect to high-rank cones" on a Banach
  space*, SIAM J. Math. Anal. 49 (2017), doi:10.1137/16M1064295; arXiv:1603.05129, to whose
  numbering the citations refer. Definitions 2.1–2.3, Theorems A–D, Remark 3.2,
  Proposition 3.1, §4, Theorem 5.1, Proposition 6.1 and Remark 6.2.
- L. Feng, Y. Wang, J. Wu, *Generic behavior of flows strongly monotone with respect to
  high-rank cones*, arXiv:1905.06787. §2 (definitions for flows on `ℝⁿ`), §6 (cooperative
  systems and quadratic cones).
- L. Niu, X. Xie, *Generic Poincaré–Bendixson theorem for singularly perturbed monotone
  systems with respect to cones of rank 2*, arXiv:2110.11783. Definition 2.1 (cooperativity on
  an open convex set).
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
