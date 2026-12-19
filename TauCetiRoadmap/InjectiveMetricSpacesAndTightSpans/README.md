# Roadmap: injective metric spaces and tight spans

**Summary.** A metric space is *injective* when every `1`-Lipschitz map into it from a subset of
another metric space extends to a `1`-Lipschitz map on the whole space, and *hyperconvex* when every
family of closed balls `B[cᵢ, rᵢ]` with `dist cᵢ cⱼ ≤ rᵢ + rⱼ` for all `i, j` has a common point.
The real line, nonempty closed intervals and `ℓ^∞(S)` are the basic examples; the Euclidean plane is
not one. This roadmap builds the theory of these spaces and of Isbell's tight span (the injective
hull) on Mathlib's pseudometric spaces and `1`-Lipschitz maps. Its basic objects are *admissible*
functions (`f x + f y ≥ dist x y`), *Katětov* functions (admissible and `1`-Lipschitz) and
*extremal* functions (minimal admissible functions).

The headline theorems are these.

- *Aronszajn–Panitchpakdi.* For a pseudometric space `Y` the following are equivalent: `Y` is
  hyperconvex; `Y` is injective; every extremal function on `Y` is the distance function
  `x ↦ dist x p` of a point `p`. A metric space is hyperconvex exactly when it is an absolute
  `1`-Lipschitz retract: every isometric embedding of it into a metric space has a `1`-Lipschitz
  left inverse. Hyperconvexity needs no universe; injectivity tested on spaces of any universe at
  least that of `Y` is equivalent to it, and hyperconvexity gives extensions from spaces of every
  universe.
- *Hyperconvex spaces.* A hyperconvex pseudometric space is complete, geodesic and contractible. A
  bounded hyperconvex metric space has the fixed-point property: every `1`-Lipschitz self-map has a
  fixed point.
- *Isbell's tight span.* For every pseudometric space `X`, the extremal functions with the supremum
  distance form a hyperconvex metric space `T(X)`, and `p ↦ dist · p` maps `X` into it preserving
  distances. A `1`-Lipschitz self-map of `T(X)` fixing the embedded points is the identity; no
  smaller hyperconvex subspace contains the image of `X`; and every such minimal hyperconvex
  extension of `X` is isometric to `T(X)` by exactly one isometry over `X`.
- *Hyperbolicity (Lang).* For `δ ≥ 0`, if `X` satisfies the four-point condition with constant
  `δ`, so does `T(X)`; if moreover `X` is nonempty and geodesic, every point of `T(X)` lies within
  `δ` of the embedded copy of `X`, up to any `ε > 0`.

The roadmap uses Tau Ceti's geodesic spaces (the class of CATZeroSpaces) and its Fréchet–Kuratowski
embedding, and Mathlib's extension of Lipschitz maps into `ℓ^∞`, which is the injectivity of
`ℓ^∞(S)` in function form.

Layer 1 treats admissible, Katětov and extremal functions. Layer 2 proves the equivalences of
hyperconvexity, injectivity and absolute retracts. Layer 3 proves completeness, geodesics,
contractibility and the fixed-point theorem. Layer 4 builds the tight span and proves that it is
the injective envelope, unique up to isometry, and inherits hyperbolicity.

## Conventions

- Spaces are Mathlib's `PseudoMetricSpace` unless a statement says `MetricSpace`; the metric case
  is needed where a statement asks for equality of points (an absolute retract, the fixed point,
  the isometry onto an envelope). Extended metrics are not treated. Maps are `1`-Lipschitz in
  Mathlib's sense, `LipschitzWith 1`.
- A real function `f` on `X` is *admissible* when `dist x y ≤ f x + f y` for all `x, y`; taking
  `x = y` gives `f ≥ 0`. It is a *Katětov function* when it is admissible and `1`-Lipschitz, and
  *extremal* when it is admissible and every admissible `g ≤ f` (pointwise) equals `f` (Mathlib's
  `Minimal`). Functions are real-valued; the value `∞` that some sources allow for admissible
  functions is not used. On the empty space the only function is extremal.
- *Hyperconvex.* Families of balls are subsets `S` of `Y × ℝ` of centre–radius pairs. `Y` is
  hyperconvex when every `S` with `dist c c' ≤ r + r'` for all `(c, r), (c', r') ∈ S` has a
  point `y` with `dist y c ≤ r` for all `(c, r) ∈ S`. The empty family makes a hyperconvex space
  nonempty, and the condition for the pair `((c, r), (c, r))` makes every radius nonnegative.
- *Injective.* `IsInjectiveMetric.{u, v} Y`, for `Y` in universe `u`: for every pseudometric
  space `X` in universe `v`, every subset `s` and every `1`-Lipschitz `f : s → Y` on the subspace
  `s`, some `1`-Lipschitz `g : X → Y` agrees with `f` on `s`. The map is given on the subspace,
  not as a function on `X` that is Lipschitz on `s` (the form of Mathlib's extension lemmas): with
  `s = ∅` the definition asks for a map from every space into `Y`, so injective spaces are
  nonempty, as hyperconvex ones are.
- *Absolute `1`-Lipschitz retract.* `IsAbsoluteLipschitzRetract.{u, v} Y`, for a metric space `Y`
  in universe `u`: every isometry `ι : Y → Z` into a metric space `Z` in universe `v` has a
  `1`-Lipschitz `ρ : Z → Y` with `ρ (ι y) = y` for all `y`.
- *Universes.* Hyperconvexity quantifies over subsets of `Y × ℝ` and needs no universe. The
  equivalences with injectivity and absolute retracts are stated for test spaces in universe
  `max u v`, any `v`: the proofs embed `Y` into a space built from `Y` (a one-point extension,
  `ℓ^∞(Y)`), lifted to that universe. Hyperconvexity gives extensions from test spaces in every
  universe, smaller ones included.
- *Tight span.* `TightSpan X`, the set of extremal functions on `X` with the supremum distance
  `dist f g = ⨆ x, |f x − g x|`. It is the subtype of Mathlib's `X →ᵤ ℝ` (functions with the
  uniform extended distance) cut out by the Katětov and extremal conditions; the Katětov condition
  follows from extremality (1.2) and is recorded so that the extended distance is visibly finite,
  which makes `TightSpan X` a metric space. For empty `X` the tight span is a single point (the
  empty function). `embed p` is the distance function `x ↦ dist x p`.
- *Hyperbolicity.* `IsFourPointHyperbolic δ X`:
  `dist w x + dist y z ≤ max (dist w y + dist x z) (dist x y + dist w z) + δ` for all points.
  This is the convention of [Lang]. [PMG] writes `+ 2δ` in place of `+ δ`, so its constant is half
  of ours, and the Gromov-product form `(x | z)_w ≥ min ((x | y)_w, (y | z)_w) − δ'` corresponds
  to `δ = 2δ'`.

## Layer 1: admissible and extremal functions

### 1.1 Extremal functions below admissible ones

Define `IsAdmissible`, `IsKatetov` and `IsExtremal` as in the Conventions. Prove that every
admissible function `s` on a pseudometric space has an extremal function `f ≤ s`
(`IsAdmissible.exists_isExtremal_le`).

*Route.* ([PMG, Obs. 3.9, p. 32], by Zorn's lemma, with the chain step written out; [Lang,
Prop. 3.1, pp. 10–11] gives a construction without choice, iterating `f ↦ (f + f*)/2` with
`f*(x) = sup_y (dist x y − f y)`.) Let `A` be the set of admissible `g ≤ s`, ordered pointwise;
`s ∈ A`. A nonempty chain `C ⊆ A` has the lower bound `h x = inf_{g ∈ C} g x`, finite since every
`g ≥ 0`. It is admissible: given `x, y` and `ε > 0`, choose `g₁, g₂ ∈ C` with `g₁ x < h x + ε`
and `g₂ y < h y + ε`; the smaller `g` of the two (they are comparable) gives
`dist x y ≤ g x + g y < h x + h y + 2ε`. So `h ∈ A`. Mathlib's `zorn_le_nonempty₀`, applied in the
order dual, gives a minimal `f ∈ A` below `s`. If `g` is admissible and `g ≤ f`, then `g ∈ A`, so
`g = f`: `f` is extremal.

*Needs:* Mathlib `zorn_le_nonempty₀`, `Minimal`.

**Checks.**

- On the two-point space `{v, w}` with `dist v w = 1`, the constant `1` is admissible and the
  extremal functions below it are `(t, 1 − t)` for `t ∈ [0, 1]`: the minimal elements of
  `{f : f v + f w ≥ 1, f ≥ 0}` below `(1, 1)` ([PMG, Ex. 3.21(a) and its semisolution, p. 80]).
- On the empty space the only function is admissible and extremal, and the statement holds with
  `f = s`.

### 1.2 Characterisation of extremal functions

Prove that `f` is extremal if and only if `f` is a Katětov function and, for every point `p` and
every `ε > 0`, some `q` has `f p + f q < dist p q + ε` (`isExtremal_iff`). Equivalently
`f p = sup_q (dist p q − f q)` for every `p`.

*Route.* ([PMG, Lemma 3.10 and Obs. 3.11(b)(c), pp. 33–34]; [Lang, (3.1), p. 10].) *Lemma.* If
`r` is extremal, `s` admissible and `r ≥ s − c` for a constant `c ≥ 0`, then `r ≤ s + c`: the
function `r̄ = min(r, s + c)` is admissible, because `r̄ x + r̄ y = r x + r y` when both minima
are attained by `r`, and otherwise, say `r̄ x = s x + c`, we have `r̄ y ≥ s y − c` (both `r y` and
`s y + c` are at least `s y − c`), so `r̄ x + r̄ y ≥ s x + s y ≥ dist x y`; minimality gives
`r = r̄ ≤ s + c`. *Katětov.* For extremal `r` and a point `p`, admissibility gives
`r ≥ dist · p − r p` and `c = r p ≥ 0`, so `r ≤ dist · p + r p`: `r x − r p ≤ dist x p`, and `r` is
`1`-Lipschitz. *The approximate equality.* If for some `p` and `ε > 0` every `q` had
`r p + r q ≥ dist p q + ε`, then `r ≥ dist · p − c` with `c = r p − ε`. If `c ≥ 0` the lemma gives
`r ≤ dist · p + c`, and at `q = p` this says `r p ≤ r p − ε`; if `c < 0` then `r ≥ dist · p + |c|`
is strictly above the admissible function `dist · p` at `p`, against minimality. *Converse.* Let
`f` be Katětov with the approximate equality, and let `g ≤ f` be admissible with `g p < f p` for
some `p`; put `ε = f p − g p`. Every `q` has `f p + f q ≥ g p + ε + g q ≥ dist p q + ε`,
contradicting the approximate equality at `p` with this `ε`.

*Needs:* Mathlib `LipschitzWith.of_le_add`, `Minimal`.

**Checks.**

- Katětov is weaker than extremal: on `{v, w}` with `dist v w = 1`, the constant `1` is
  admissible and `1`-Lipschitz, but `1 + 1 = 2` exceeds `dist v w + ε` for `ε < 1`, and `(½, ½)`
  is a smaller admissible function.
- On the equilateral triple `{a, b, c}` with all distances `1`, the function `(½, ½, ½)` is
  extremal: for `p = a` the point `q = b` gives `½ + ½ = 1 = dist a b`. The function
  `(1 − x, 1 + x, 1 + x)` with `x ∈ [0, ½]` is admissible but not extremal: at `p = b` every `q`
  has `f b + f q ≥ 1 + x + 1 − x = 2 > 1` (exact enumeration on the grid of step `1/8`).

### Examples

- For every point `p`, `dist · p` is extremal (the body of `TightSpan.embed`): it is admissible by
  the triangle inequality, and an admissible `g ≤ dist · p` has `g p ≤ 0`, hence
  `g x ≥ dist x p − g p ≥ dist x p`.
- On a finite space the approximate equality of 1.2 becomes an equality: `f` is extremal if and
  only if it is admissible and every `p` has a `q` with `f p + f q = dist p q` (`q = p` allowed,
  meaning `f p = 0`). On a three-point space this holds exactly when `f` is admissible and at
  least two of `f a + f b = dist a b`, `f b + f c = dist b c`, `f a + f c = dist a c` hold
  (exact enumeration over all 175 integer pseudometrics on three labelled points with distances
  at most 6, coincident points included, and all functions on the grid of step `1/2` in
  `[0, 13/2]`).

### Dependencies

Mathlib `Minimal`, `zorn_le_nonempty₀`, `LipschitzWith`.

## Layer 2: hyperconvexity and injectivity

### 2.1 Hyperconvex spaces are injective

Define `Hyperconvex`, `IsInjectiveMetric` and `IsAbsoluteLipschitzRetract` as in the Conventions.
Prove that a hyperconvex pseudometric space is injective for pseudometric test spaces of every
universe (`Hyperconvex.isInjectiveMetric`).

*Route.* ([PMG, Thm. 3.14, (c) implies (a), pp. 35–36]; [Lang, p. 7].) Let `X` be a pseudometric
space, `s ⊆ X` and `f : s → Y` `1`-Lipschitz. Consider pairs `(t, g)` with `s ⊆ t ⊆ X` and
`g : t → Y` `1`-Lipschitz extending `f`, ordered by extension. A chain has an upper bound on the
union of its domains (two members agree where both are defined, and any two points of the union
lie in one member), and `(s, f)` is a member; Zorn's lemma gives a maximal `(t, g)`. If `b ∉ t`,
take `S = {(g a, dist a b) : a ∈ t}`; it satisfies the hypothesis of hyperconvexity, since
`dist (g a) (g a') ≤ dist a a' ≤ dist a b + dist a' b`. A common point `y` (any point if `t` is
empty) has `dist y (g a) ≤ dist a b` for all `a ∈ t`, so `g` extended by `b ↦ y` is
`1`-Lipschitz on `t ∪ {b}`, against maximality. Hence `t = X`.

*Needs:* Mathlib `zorn_le_nonempty₀`, `LipschitzWith.of_dist_le'`.

**Checks.**

- `(ℝ², ℓ^∞)` meets the condition for the centres `(0, 0)`, `(2, 0)`, `(1, 2)` with radii `1`, `1`,
  `3/2` (the pairwise `ℓ^∞` distances `2, 2, 2` are at most the radius sums `2, 5/2, 5/2`) at the
  common point `(1, 1/2)`. The Euclidean plane with the same data is not hyperconvex: the
  Euclidean distances `2, √5, √5` are at most `2, 5/2, 5/2`, but the first two balls meet only at
  `(1, 0)`, which is at distance `2 > 3/2` from `(1, 2)`.
- Hypothesis on the domain form: with `f` a function on all of `X` that is Lipschitz on `s` (the
  form of `LipschitzOnWith.extend_real`), the empty space `Y` would satisfy the extension property
  vacuously, as no function from a nonempty `X` to it exists; with `f : s → Y` and `s = ∅`, the
  extension asks for a map `X → Y`, and the empty `Y` fails, as it fails hyperconvexity.

### 2.2 The Aronszajn–Panitchpakdi equivalences

Prove that for a pseudometric space `Y` in universe `u` and any universe `v` the following are
equivalent (`tfae_hyperconvex`): (1) `Y` is hyperconvex; (2) `IsInjectiveMetric.{u, max u v} Y`;
(3) for every extremal `f` on `Y` there is a point `p` with `f = dist · p`.

*Route.* ([PMG, Thm. 3.14, pp. 35–36]; the step (3) to (1) is written here for real-valued
functions.) (1) to (2) is 2.1. *(2) to (3).* With `X` the lift of a point to universe `max u v`
and `s = ∅`, (2) gives a map into `Y`, so `Y` is nonempty. Let `f` be extremal. On `Option Y`
put the pseudometric that is `dist` on `Y`, `0` on the new point and `f y` between the new point
and `y`; the triangle inequalities are `f y ≤ f y' + dist y y'` (1.2, `f` is `1`-Lipschitz) and
`dist y y' ≤ f y + f y'` (admissibility). Lift it to universe `max u v` (Mathlib's pseudometric on
`ULift`) and apply (2) to the identity of the copy of `Y`: the image `p` of the new point has
`dist y p ≤ f y` for all `y`. Since `dist · p` is admissible and `f` is minimal, `f = dist · p`.
*(3) to (1).* If `Y` is empty, the empty function is extremal and (3) gives a point, which is
absurd; so `Y` is nonempty, which settles `S = ∅`. For nonempty `S` satisfying the hypothesis of
hyperconvexity, every radius is nonnegative, and `s y = inf_{(c, r) ∈ S} (r + dist c y)` is
finite and admissible:
`s y + s y' = inf (r + r' + dist c y + dist c' y')`, which is at least
`inf (dist c c' + dist c y + dist c' y') ≥ dist y y'`. By 1.1 some extremal `f ≤ s`, and (3)
gives `p` with `f = dist · p`; then `dist c p = f c ≤ s c ≤ r` for every `(c, r) ∈ S`, so `p` is
a common point.

*Needs:* 1.1, 1.2, 2.1; Mathlib `ULift` pseudometric, `Minimal`.

**Checks.**

- The empty space satisfies none of (1), (2), (3), and a one-point space satisfies all three.
- (3) fails on the two-point space `{v, w}` with `dist v w = 1`: the extremal function `(½, ½)` is
  neither `dist · v = (0, 1)` nor `dist · w = (1, 0)`; and the space is not hyperconvex, since the
  balls `B[v, ½]` and `B[w, ½]` satisfy the hypothesis and are disjoint.

### 2.3 Absolute `1`-Lipschitz retracts

Prove that a metric space `Y` in universe `u` is an absolute `1`-Lipschitz retract for metric
spaces of universe `max u v` if and only if it is hyperconvex
(`isAbsoluteLipschitzRetract_iff_hyperconvex`).

*Route.* ([Lang, Prop. 2.2, p. 7].) *If.* Let `ι : Y → Z` be an isometry; it is injective because
`Y` is a metric space. The map `ι y ↦ y` on the subspace `range ι` is `1`-Lipschitz, and 2.1 with
`X = Z` extends it to `ρ : Z → Y`. *Only if.* With the empty map into the lift of a point, the
retraction shows `Y` nonempty; fix `z₀ ∈ Y`. Tau Ceti's `TauCeti.kuratowskiEmbedding z₀` is an
isometry into `Y →ᵇ ℝ` (`TauCeti.isometry_kuratowskiEmbedding`); forgetting continuity is an
isometry of `Y →ᵇ ℝ` into `ℓ^∞(Y, ℝ)`, as both norms are the supremum of `|f x|`. Call the composite
`k`, and let `ρ` be a `1`-Lipschitz left inverse of the lift of `k` to universe `max u v`. Given a
pseudometric space `X`, `s ⊆ X` and a `1`-Lipschitz `f : s → Y`, the function on `X` equal to
`k ∘ f` on `s` and `0` elsewhere is `1`-Lipschitz on `s`; Mathlib's
`LipschitzOnWith.extend_lp_infty` extends it to a `1`-Lipschitz `G : X → ℓ^∞(Y, ℝ)`, and `ρ ∘ G`
(through the lift) extends `f`. So `Y` satisfies (2) of 2.2, and 2.2 makes it hyperconvex.

*Needs:* 2.1, 2.2; Tau Ceti `TauCeti.kuratowskiEmbedding`, `TauCeti.isometry_kuratowskiEmbedding`;
Mathlib `LipschitzOnWith.extend_lp_infty`, `memℓp_infty`, `lp.norm_eq_ciSup`,
`BoundedContinuousFunction.norm_eq_iSup_norm`, `Isometry.injective`.

**Checks.**

- Hypothesis `MetricSpace`: in the pseudometric space with two points at distance `0`, the
  isometry onto a single point of a metric space identifies them, so no left inverse exists,
  though the space is hyperconvex (every ball contains both points).
- The two-point space `{v, w}` at distance `1`, not hyperconvex by 2.2's Check, is not a retract
  of its isometric copy `{0, 1} ⊆ ℝ` inside `[0, 1]`: a `1`-Lipschitz retraction of `[0, 1]` onto
  `{0, 1}` would be a continuous surjection of a connected space onto a disconnected one.

### Examples

- `ℓ^∞(S, ℝ)` is hyperconvex for every type `S`: `LipschitzOnWith.extend_lp_infty` gives (2) of
  2.2 after extending a map on `s` by `0`. In particular `ℝ` and `(ℝⁿ, ℓ^∞)`, isometric to
  `ℓ^∞(Unit, ℝ)` and `ℓ^∞(Fin n, ℝ)`, are hyperconvex.

### Dependencies

Layer 1; Tau Ceti `TauCeti.kuratowskiEmbedding`; Mathlib `LipschitzOnWith.extend_lp_infty`, `lp`.

## Layer 3: properties of hyperconvex spaces

### 3.1 Completeness, geodesics, contractibility

Prove that a hyperconvex pseudometric space is complete, geodesic in the sense of Tau Ceti's
`TauCeti.IsGeodesicSpace`, and contractible
(`Hyperconvex.completeSpace_isGeodesicSpace_contractibleSpace`).

*Route.* *Complete* (proved here; [PMG, semisolution 3.3(a), p. 78] argues with injectivity). Let
`(xₙ)` be Cauchy and `εₙ = sup_{m ≥ n} dist xₙ xₘ`, finite by `cauchySeq_bdd` and tending to `0`.
For `n ≤ m`, `dist xₙ xₘ ≤ εₙ ≤ εₙ + εₘ`, so the balls `B[xₙ, εₙ]` have a common point `x`, and
`dist xₙ x ≤ εₙ → 0`; `Metric.complete_of_cauchySeq_tendsto` concludes. *Geodesic* ([Lang,
pp. 5–6]). Let `ℓ = dist x y`. If `ℓ = 0`, the curve equal to `x` on `[0, 1)` and to `y` from `1`
on is a geodesic segment, all distances being `0`. If `ℓ > 0`, the map `0 ↦ x`, `ℓ ↦ y` on
`{0, ℓ} ⊆ ℝ` is `1`-Lipschitz; 2.1 extends it to a `1`-Lipschitz `g : ℝ → Y`, and `γ t = g (t ℓ)`
has, for `0 ≤ s ≤ t ≤ 1`, `dist (γ s) (γ t) ≤ (t − s) ℓ` and
`ℓ ≤ dist x (γ s) + dist (γ s) (γ t) + dist (γ t) y ≤ s ℓ + (t − s) ℓ + (1 − t) ℓ = ℓ`, so every
inequality is an equality and `γ` is a geodesic segment. *Contractible* ([Lang, p. 7]; [PMG,
semisolution 3.3(c), p. 78]). `Y` is nonempty; fix `z₀` and the isometry `k : Y → ℓ^∞(Y, ℝ)` of
2.3. Choosing for each point of `range k` a preimage gives a `1`-Lipschitz map on `range k`, and
2.1 extends it to `ρ : ℓ^∞(Y, ℝ) → Y` with `dist (ρ (k y)) y = 0`. Put `H(0, y) = y` and
`H(t, y) = ρ ((1 − t) • k y)` for `t ∈ (0, 1]`. In every case
`dist (H(t, y)) (H(t', y')) ≤ ‖(1 − t) • k y − (1 − t') • k y'‖` (for `t = 0` through
`dist y (ρ (k y)) = 0`), so `H` is continuous on `[0, 1] × Y`; it joins the identity to the
constant `ρ 0`, and `contractible_iff_id_nullhomotopic` concludes.

*Needs:* 2.1; Tau Ceti `TauCeti.IsGeodesicSpace`, `TauCeti.IsGeodesicSegment`,
`TauCeti.kuratowskiEmbedding`, `TauCeti.isometry_kuratowskiEmbedding`; Mathlib `cauchySeq_bdd`,
`Metric.complete_of_cauchySeq_tendsto`, `contractible_iff_id_nullhomotopic`,
`ContinuousMap.Homotopy`.

**Checks.**

- `ℚ` is not hyperconvex: with `xₙ` the truncation of `√2` to `n` decimal digits and `εₙ = 10⁻ⁿ`,
  the balls `B[xₙ, εₙ]` satisfy the hypothesis (`|xₙ − xₘ| < 10⁻ⁿ` for `n ≤ m`), and their only
  common point in `ℝ` is `√2`, so they have none in `ℚ`.
- The circle with its arc-length metric is geodesic and complete but not contractible, hence not
  hyperconvex; directly, the three balls of radius `π/3` around three equally spaced points
  satisfy the hypothesis (distances `2π/3`) and have no common point.

### 3.2 The fixed-point theorem

Prove that every `1`-Lipschitz self-map `s` of a bounded hyperconvex metric space `Y` has a fixed
point (`Hyperconvex.exists_isFixedPt`).

*Route.* ([PMG, Ex. 3.7 and its semisolution, p. 79]; the steps the semisolution leaves to the
reader are written out here.) *Ball intersections.* If `W ⊆ Y` is a nonempty intersection of
closed balls `B[c, r]`, `(c, r) ∈ T`, then `W` with the restricted metric is hyperconvex: for a
family `S` of balls centred in `W` satisfying the hypothesis, the family `S ∪ T` in `Y` satisfies
it too (two members of `T`: through a point of `W`; `(a, ρ) ∈ S` and `(c, r) ∈ T`:
`dist a c ≤ r ≤ r + ρ`, as `a ∈ W` and `ρ ≥ 0`), and a common point lies in `W`. *One step.* Let
`D = diam Y` (finite) and `R = D/2`. Any family of balls of radius `R` satisfies the hypothesis, so
every intersection of `R`-balls is nonempty. Among the sets `Z_C = ⋂_{c ∈ C} B[c, R]`, `C ⊆ Y`,
with `s(Z_C) ⊆ Z_C` (`Z_∅ = Y` is one), Zorn's lemma gives a minimal one `Z`: for a chain,
`Z_{⋃ C_α} = ⋂ Z_{C_α}` is invariant and is a lower bound. Put `Y' = Z ∩ ⋂_{p ∈ Z} B[p, R]`,
again an intersection of `R`-balls, hence nonempty, closed and hyperconvex. For `y ∈ Y'` the set
`Z ∩ B[s y, R]` is invariant, since `z ∈ Z` gives `s z ∈ Z` and `dist (s z) (s y) ≤ dist z y ≤ R`;
by minimality it is `Z`, so `s y ∈ Y'`. And `diam Y' ≤ R`, since `y ∈ Y'` is within `R` of every
point of `Z ⊇ Y'`. *Iteration.* Starting from `Y₀ = Y` and applying the step to `Yₙ` gives
nonempty closed invariant hyperconvex sets `Y₀ ⊇ Y₁ ⊇ ⋯` with `diam Yₙ ≤ 2⁻ⁿ D`. Points
`yₙ ∈ Yₙ` form a Cauchy sequence (`yₘ ∈ Yₙ` for `m ≥ n`), whose limit `y` exists by 3.1 and lies
in every `Yₙ`. Then `s y ∈ Yₙ` and `dist (s y) y ≤ 2⁻ⁿ D` for all `n`, so `s y = y`.

*Needs:* 3.1; Mathlib `Metric.diam`, `zorn_le_nonempty₀`, `Metric.isClosed_closedBall`.

**Checks.**

- Hypothesis `MetricSpace`: the pseudometric space of two points at distance `0` is bounded and
  hyperconvex, and the swap of the two points is `1`-Lipschitz without a fixed point.
- Hypothesis bounded: the translation `x ↦ x + 1` of the hyperconvex space `ℝ` is an isometry
  without a fixed point.
- On the tripod of 4.1's Check (three segments of length `½` glued at a centre), the rotation of
  the three legs is an isometry; its unique fixed point is the centre.

### Examples

- Nonempty closed intervals, `ℓ^∞(S, ℝ)` and their nonempty intersections of closed balls are
  hyperconvex (the Example of Layer 2 and the first step of 3.2's route), hence complete,
  geodesic and contractible by 3.1; boxes `[a₁, b₁] × ⋯ × [aₙ, bₙ]` with `aᵢ ≤ bᵢ` and the
  `ℓ^∞` distance, which are intersections of closed balls of `(ℝⁿ, ℓ^∞)`, have the fixed-point
  property by 3.2.

### Dependencies

Layer 2; Tau Ceti `TauCeti.IsGeodesicSpace`; Mathlib `ContractibleSpace`, `Metric.diam`.

## Layer 4: the tight span

### 4.1 The tight span and its metric

Define `TightSpan X`, its metric, its coercion to functions `TightSpan.toFun` and
`TightSpan.embed` as in the Conventions. Prove that the distance of `TightSpan X` is the supremum
distance, `dist f g = ⨆ x, |f x − g x|` (`TightSpan.dist_eq_iSup`); that the distance from `f` to
`embed p` is the value `f p` (`TightSpan.dist_embed`); and that `embed` preserves distances
(`TightSpan.isometry_embed`).

*Route.* ([Lang, (3.2), p. 10]; [PMG, p. 37, ➊].) The distance is the real part of the uniform
extended distance `⨆ x, edist (f x) (g x)` (`UniformFun.edist_def`), which is finite: for any
`p`, 1.2 and admissibility give `|f x − g x| ≤ f p + g p` (`f x ≤ f p + dist x p` and
`dist x p ≤ g x + g p`, and symmetrically). So the real part equals `⨆ x, |f x − g x|`, a supremum
bounded above; for empty `X` both sides are `0`. For extremal `f` and a point `p`, 1.2 gives
`f x − f p ≤ dist x p` and admissibility gives `dist x p ≤ f x + f p`, so
`|f x − dist x p| ≤ f p` for every `x`, with equality at `x = p`; by the first statement this is
`dist f (embed p) = f p`. With `f = embed q` it gives `dist (embed q) (embed p) = dist p q`, and
`Isometry.of_dist_eq` makes `embed` an isometry (in Mathlib's sense, which does not ask for
injectivity: points at distance `0` in a pseudometric `X` go to one point). An extremal function
is a Katětov function by 1.2, so every extremal function on `X` is a point of `TightSpan X`.

*Needs:* 1.2; Mathlib `UniformFun.edist_def`, `EMetricSpace.toMetricSpace`, `ENNReal.toReal_iSup`,
`Isometry.of_dist_eq`.

**Checks.**

- The equilateral triple `{a, b, c}` with all distances `1`: the extremal functions are
  `(½ − x, ½ + x, ½ + x)` and its two permutations, `x ∈ [0, ½]`, and the supremum distance is
  `|x − y|` on one leg and `x + y` across legs: a tripod of three segments of length `½` (exact
  enumeration on the grid of step `1/8`). Writing `1 ± x` for `½ ± x` gives functions that are
  admissible but not extremal (1.2).
- The four points `p, q, x, y` with `dist p x = dist p y = dist q x = dist q y = 1` and
  `dist p q = dist x y = 2`: the extremal functions are
  `(f p, f q, f x, f y) = (1 + b, 1 − b, 1 + a, 1 − a)` with `|a| + |b| ≤ 1`, and the distance is
  `max (|a − a'|, |b − b'|)`: the rhombus `|a| + |b| ≤ 1` with the `ℓ^∞` distance ([PMG,
  semisolution 3.21(c), pp. 80–81]; exact enumeration on the grid of step `1/4`).
- The distance is finite although extremal functions are unbounded on unbounded `X`:
  `|f x − g x| ≤ f p + g p` for any `p`.

### 4.2 Isbell's theorem

Prove that `TightSpan X` is hyperconvex for every pseudometric space `X` (`hyperconvex_tightSpan`).

*Route.* ([PMG, Prop. 3.23 and Lemma 3.24, pp. 38–39].) Write `T = TightSpan X` and `ē = embed`.
By 2.2, (3) to (1), it suffices that every extremal `σ` on `T` is a distance function.
*Restriction.* `s₀ = σ ∘ ē` is extremal on `X`. It is admissible, as `ē` is an isometry (4.1).
Suppose an admissible `s ≤ s₀` has `s p < s₀ p`. Let `σ̄` equal `σ` off the point `ē p` and `s p`
at it. For `f ≠ ē p`, given `ε > 0` take `q` with `f p + f q < dist p q + ε` (1.2); since `σ` is
`1`-Lipschitz (1.2) and `dist f (ē q) = f q` (4.1),
`σ f + s p ≥ σ (ē q) − f q + s p ≥ s q + s p − f q ≥ dist p q − f q > f p − ε`, so
`σ̄ f + σ̄ (ē p) ≥ f p = dist f (ē p)`; at `f = ē p`, `2 s p ≥ 0`. So `σ̄` is admissible, `σ̄ ≤ σ`
and `σ̄ ≠ σ`, against minimality. *The point.* By 4.1 some `t ∈ T` has `t = s₀` as a function.
For `f ∈ T` and `x ∈ X`: `s₀ x − f x = σ (ē x) − dist f (ē x) ≤ σ f`, and admissibility of `σ`
gives `f x − s₀ x ≤ σ f`; so `dist t f ≤ σ f` by 4.1 (for empty `X`, `dist t f = 0 ≤ σ f`). As
`dist t ·` is admissible and `σ` minimal, `σ = dist · t`.

*Needs:* 1.2, 2.2, 4.1.

**Checks.**

- The tight span of the four-point space with distances `d(1,2) = 5`, `d(1,3) = 7`, `d(1,4) = 6`,
  `d(2,3) = 6`, `d(2,4) = 9`, `d(3,4) = 5`: the opposite-pair sums are `16, 12, 10`; there are 8
  extremal vertices, the four distance functions and four vertices of a rectangle whose sides,
  `2 = (16 − 12)/2` and `3 = (16 − 10)/2`, carry the `ℓ¹` distance (diagonal `5`), with whiskers of
  lengths `1, 2, 1, 2` to the four points (exact enumeration on the grid of step `1/2`).

### 4.3 The injective envelope

Define `IsInjectiveEnvelope e` for an isometry `e : X → E` into a metric space: `E` is hyperconvex
and the only hyperconvex subspace of `E` containing `range e` is `E`. Prove that `embed` is an
injective envelope and that a `1`-Lipschitz `L : T → T` fixing every `embed x` is the identity
(`isInjectiveEnvelope_embed`).

*Route.* ([Lang, Thm. 3.3(1)(2), pp. 12–13]; [PMG, Thm. 3.27, pp. 39–40].) *Rigidity.* For `f ∈ T`
and `g = L f`, `g x = dist g (ē x) = dist (L f) (L (ē x)) ≤ dist f (ē x) = f x` by 4.1, so `g ≤ f`;
`g` is admissible and `f` minimal, so `g = f` as functions, hence as points (a point of `T` is its
function with the two conditions). *Envelope.* `ē` is an isometry (4.1) and `T` is hyperconvex
(4.2). If `S ⊇ range ē` is hyperconvex, 2.1 extends the identity of `S` to a `1`-Lipschitz
`w : T → S`; the map `L = w` followed by the inclusion fixes every `ē x`, so it is the identity and
every point of `T` lies in `S`.

*Needs:* 2.1, 4.1, 4.2.

**Checks.**

- For empty `X`, `T` is a single point and the empty set is not hyperconvex, so `T` is the
  envelope; for a one-point `X`, `T` is that point.
- `(ℝ², ℓ^∞)` is hyperconvex but not an envelope of the four points `(±1, 0)`, `(0, ±1)`: their
  tight span is the rhombus `|a| + |b| ≤ 1` of 4.1's Check (the distances agree with the `K₂,₂`
  space), a proper hyperconvex subspace.

### 4.4 Uniqueness of the envelope

Prove that if `e : X → E` is an injective envelope, with `E` a metric space in any universe, then
exactly one isometry `ι` of `T` onto `E` has `ι (embed x) = e x` for all `x`
(`IsInjectiveEnvelope.existsUnique_isometryEquiv`).

*Route.* ([Lang, Thm. 3.3(3), p. 13]; [PMG, Thm. 3.27 and semisolution 3.28, pp. 40, 81].) The
map `ē x ↦ e x` on `range ē` is well defined (`ē x = ē x'` forces `dist x x' = 0`, hence
`e x = e x'` in the metric space `E`) and isometric; 2.1 extends it to a `1`-Lipschitz `I : T → E`.
Likewise `e x ↦ ē x` extends to `J : E → T`. `J ∘ I` fixes every `ē x`, so it is the identity
(4.3), and `dist f g = dist (J (I f)) (J (I g)) ≤ dist (I f) (I g) ≤ dist f g`: `I` is isometric.
Its range is isometric to `T`, hence hyperconvex, and contains `range e`, so it is `E`. Thus `I`
is an isometry of `T` onto `E` over `X`. If `I'` is another, `I⁻¹ ∘ I'` is an isometry of `T`
fixing every `ē x`, hence the identity (4.3).

*Needs:* 2.1, 4.1, 4.3; Mathlib `IsometryEquiv`.

**Checks.**

- For the two-point space at distance `1`, the envelope is a segment of length `1`, and the only
  isometry over the two points is the identity; the reflection of the segment swaps the
  endpoints and is excluded.

### 4.5 Hyperbolicity of the tight span

Define `IsFourPointHyperbolic δ X` as in the Conventions. Prove that for `δ ≥ 0`, if `X` is
`δ`-hyperbolic, then `T` is `δ`-hyperbolic, and if moreover `X` is nonempty and geodesic, every
`f ∈ T` has, for each `ε > 0`, a point `x` with `dist f (embed x) ≤ δ + ε`
(`isFourPointHyperbolic_tightSpan`).

*Route.* ([Lang, Prop. 1.3, p. 4, proof pp. 31–32].) For empty `X`, `T` is a point and the
inequality is `0 ≤ δ`. Otherwise let `e, f, g, h ∈ T` and `ε > 0`. *Approximation.* Choose `x`
with `|e x − f x| > dist e f − ε` (4.1). If `e x ≥ f x`, 1.2 for `e` at `x` gives `w` with
`e x + e w < dist x w + ε`, so `dist e f < dist w x − e w − f x + 2ε`; if `f x > e x`, 1.2 for `f`
at `x` gives the same form with the roles of the two points exchanged. Likewise
`dist g h < dist y z − g y − h z + 2ε` for some `y, z`. Put `Σ = e w + f x + g y + h z`. By the
hypothesis on `X`,
`dist e f + dist g h < max (dist w y + dist x z, dist x y + dist w z) − Σ + δ + 4ε`. By
admissibility of `e` and `f`, `dist w y + dist x z − Σ ≤ e y + f z − g y − h z`, which is at most
`dist e g + dist f h`, and by admissibility of `g` and `h`,
`dist x y + dist w z − Σ ≤ g x + h w − e w − f x ≤ dist f g + dist e h`. Let `ε → 0`.
*Geodesic case.* Given `f ∈ T` and `ε > 0`, pick `x` and, by 1.2, `y` with
`f x + f y < dist x y + ε`. On a geodesic segment from `x` to `y` take `v` with
`dist x v ≤ f x` and `dist v y ≤ f y` (possible as `dist x y ≤ f x + f y`; `v = x` if
`dist x y = 0`). The four-point inequality in `T` for `f, embed v, embed x, embed y` and 4.1 give
`f v + dist x y ≤ max (f x + dist v y, dist v x + f y) + δ ≤ f x + f y + δ < dist x y + ε + δ`, so
`dist f (embed v) = f v < δ + ε`.

*Needs:* 1.2, 4.1; Tau Ceti `TauCeti.IsGeodesicSpace`,
`TauCeti.IsGeodesicSegment.dist_source_apply`, `TauCeti.IsGeodesicSegment.dist_apply_target`.

**Checks.**

- Hypothesis `δ ≥ 0`: for empty `X` and `δ = −1` the hypothesis holds vacuously, but the
  one-point tight span fails `0 ≤ 0 + δ`.
- Hypothesis nonempty in the second part: the empty space is geodesic and `δ`-hyperbolic, its
  tight span has a point, and no `embed x` exists.
- The four-point space of 4.2's Check has constant `16 − 12 = 4` (largest minus middle pair
  sum), and the four-point constant of the 71 extremal functions of its tight span on the grid of
  step `1/2` is again `4` (exact computation); the rhombus of 4.1 has constant `2 = 4 − 2`.
- A tree metric: `d(1,2) = 3`, `d(1,3) = 6`, `d(1,4) = 7`, `d(2,3) = 5`, `d(2,4) = 6`, `d(3,4) = 3`
  has pair sums `12, 12, 6`, constant `0`, and its tight span is a tree: two inner vertices at
  distance `3 = (12 − 6)/2` and no two-dimensional cell (exact computation).

### Examples

- Tight spans of finite spaces are compact polyhedral complexes in `(ℝ^X, ℓ^∞)` ([Lang, p. 14];
  [PMG, Remarks after semisolution 3.21, p. 81]). The Checks above show a tripod (three points), a
  rectangle with four whiskers (pair sums `16, 12, 10`) and a tree (pair sums `12, 12, 6`).
- For a finite space with four-point constant `0`, 4.5, 4.2 and 3.1 make the tight span a
  complete geodesic `0`-hyperbolic space into which the points map preserving distances.

### Dependencies

Layers 1–3; Mathlib `UniformFun`, `IsometryEquiv`; Tau Ceti `TauCeti.IsGeodesicSpace`.

## Scope and ownership

- Mathlib owns the extension of real-valued and `ℓ^∞`-valued Lipschitz maps
  (`LipschitzOnWith.extend_real`, `LipschitzOnWith.extend_lp_infty`), which is the injectivity of
  `ℝ` and `ℓ^∞(S, ℝ)` in function form, used in 2.3 and the Examples of Layer 2, not restated;
  `Metric.gromovProduct`; `ContractibleSpace`. It has no hyperconvex or injective metric spaces and
  no tight span.
- Tau Ceti owns geodesic spaces and segments (`TauCeti.IsGeodesicSpace`,
  `TauCeti.IsGeodesicSegment`) and the Fréchet–Kuratowski embedding into `X →ᵇ ℝ`, consumed in 2.3,
  3.1 and 4.5. CATZeroSpaces uses the same geodesic class; nothing of either roadmap is restated
  in the other.
- Not treated here: complete ℝ-trees are hyperconvex ([Lang, Prop. 2.1]) needs an ℝ-tree predicate
  on Mathlib metric spaces. Also not treated: the polyhedral structure of tight spans of finite
  spaces [Lang, §4]; Isbell's Banach-space structure on the hull of a normed space; finite,
  countable and `n`-hyperconvexity and the Miesch–Pavón theorem [PMG, 3.17–3.19, 3.31]; the
  injective normed spaces (`ℓ^∞ⁿ` in finite dimension, `C(K)` with `K` extremally disconnected); the
  equivariance of the hull under isometries and bicombings [Lang, Prop. 3.7, 3.8]; discretely
  geodesic spaces in 4.5.
- *Generality.* The equivalences of 2.2 and 2.3 are for test spaces in universe `max u v`.
  Injectivity for test spaces of a smaller universe is implied by hyperconvexity (2.1), and its
  converse is not claimed. The absolute retract characterisation (2.3) and the fixed-point theorem
  (3.2) need a metric space, by the Checks there.
- *Prior formalization, PaperLib.* The repository
  [google-deepmind/formal-papers](https://github.com/google-deepmind/formal-papers) (commit
  `73c76b4ba`, Apache-2.0; the files named here contain no `sorry`) proves in
  `PaperLib/Topology/MetricSpace/IsbellHull.lean`, for metric spaces, the following targets of this
  roadmap in other shapes: `K`-Lipschitz extensions into a hyperconvex metric space from subsets of
  pseudometric spaces of any universe (`Metric.IsHyperconvex.exists_lipschitzWith_extend`; 2.1 for
  metric `Y`); `1`-Lipschitz left inverses of isometries of a hyperconvex metric space into
  pseudometric spaces (`Metric.IsHyperconvex.exists_lipschitzWith_retraction`; the "if" half of
  2.3); hyperconvexity exactly when every extremal function is a distance function
  (`Metric.isHyperconvex_iff_surjective_isbellEmbedding`, with
  `Metric.IsHyperconvex.isometryEquivIsbellHull`; (1) ⇔ (3) of 2.2 for metric `Y`); the embedding
  into the hull `Metric.IsbellHull`, its distance and `dist f (embed p) = f p`
  (`Metric.isometry_isbellEmbedding`, `Metric.dist_isbellEmbedding_eq`,
  `Metric.IsbellHull.dist_def`; 4.1 for metric `X`); and Isbell's theorem
  (`Metric.isHyperconvex_isbellHull`; 4.2 for metric `X`). It also proves
  `Metric.compactSpace_isbellHull`. That library is not a dependency of Tau Ceti, so these results
  are stated here as targets, on `TightSpan X` and for pseudometric spaces, with routes from [PMG]
  and [Lang] that do not use it. Its extremal functions (`Metric.IsExtremal`) are defined by the
  approximate equality of 1.2, not by minimality, and its `Metric.IsHyperconvex`
  (`AdmissibleHull.lean`) asks for nonnegative radii; the same file proves `ℝ`, `(ℝⁿ, ℓ^∞)` and
  `ℓ^∞(ℕ)` hyperconvex (`Metric.isHyperconvex_real`, `Metric.isHyperconvex_piLp_top`,
  `Metric.isHyperconvex_lp_top`). `InjectiveHull.lean` builds a second hull for nonempty metric
  spaces, proves it complete and extends isometric group actions to it; `GromovHyperbolic.lean`
  defines `Metric.IsGromovHyperbolicWith` in the Gromov-product form, whose four-point form
  (`Metric.isGromovHyperbolicWith_iff_four_point`) is `IsFourPointHyperbolic` here with constant
  `2δ`. `FiniteSubset.lean` defines absolute `C`-Lipschitz retracts among metric spaces of one
  universe (`Metric.IsAbsoluteLipschitzRetract`) and proves `ℝ` and `ℓ^∞(Γ, ℝ)` absolute
  `1`-Lipschitz retracts (`Metric.isAbsoluteLipschitzRetract_one_real`,
  `Metric.isAbsoluteLipschitzRetract_one_lp_infty`), without relating the notion to
  hyperconvexity. PaperLib does not prove that injective spaces or absolute retracts are
  hyperconvex, geodesics, contractibility, the fixed-point theorem, minimality or uniqueness of the
  hull, or hyperbolicity of the hull ((2) ⇒ (1) of 2.2, the "only if" half of 2.3, 3.1, 3.2, 4.3,
  4.4 and 4.5 here). Its `PaperLib/Topology/MetricSpace/QuasiMetric/HyperconvexHull.lean` treats
  `q`-hyperconvexity of quasi-metric spaces, a different notion.
- *Prior formalization, other formal-papers repositories.* These are not dependencies of Tau Ceti;
  where they prove a target in another shape, the statement remains a target here.
  [google-deepmind/formal-papers-2020](https://github.com/google-deepmind/formal-papers-2020)
  (commit `25d19ce0e`, Apache-2.0), formalising Fujii's arXiv:2005.05311, proves in
  `arxiv/2005.05311/Papers/arxiv_2005_05311/Hyperconvex.lean` the Aronszajn–Panitchpakdi theorem
  for metric spaces, `thm_AP : Metric.IsHyperconvex E ↔ IsMetricInjective E`, where injectivity
  asks for `1`-Lipschitz extensions along isometric embeddings between metric spaces of the
  universe of `E`; this is (1) ⇔ (2) of 2.2 for a metric space `Y` and metric test spaces of its
  universe, while 2.2 here is for pseudometric `Y`, maps on subsets of pseudometric spaces of
  universe `max u v`, and includes (3). The same file proves the Euclidean plane not hyperconvex
  (`not_isHyperconvex_euclideanPlane`; the Check of 2.1). Its `InjectiveEnvelope.lean` proves
  that injective envelopes for a class of embeddings in an abstract category are unique up to
  isomorphism (`inj_hull_uniqueness`), not instantiated for metric spaces and without uniqueness
  of the isomorphism (compare 4.4), and its `IsbellConvexity.lean` proves injectivity equivalent
  to `q`-hyperconvexity for `T₀` quasi-metric spaces (`thm_KKO`), a different notion (`ℝ` with
  `|x − y|` is not injective there). `google-deepmind/formal-papers-2023` (commit `757f8f128`),
  formalising arXiv:2306.14303, proves in `NormalStructureApplications.lean` that every self-map
  of `Metric.IsbellHull X`, for a compact metric space `X`, whose iterates are uniformly
  `k`-Lipschitz along orbits with `k < √2` has a fixed point
  (`fixedPt_isbellHull_of_lt_sqrt_two`); `1`-Lipschitz maps are such maps, so this is 3.2 for
  tight spans of compact metric spaces, while 3.2 is for every bounded hyperconvex metric space.
  `google-deepmind/formal-papers-2025` (commit `b815034cd`), formalising arXiv:2510.27491, proves
  in `GromovHyperbolic.lean` that the tight span of the five-cycle is geodesic and
  `½`-hyperbolic in that file's convention (`instIsGeodesicSpaceTightSpanC5`, `isDeltaHyperbolic_tightSpanC5`), single
  instances of 3.1 and 4.5. `google-deepmind/formal-papers-2019` (commit `cfe79bb28`),
  formalising arXiv:1909.07620, builds Isbell hulls of quantale-valued matrices and characterises
  the directed tight span of a Lawvere metric space by minimal pairs of functions
  (`IsbellHull.mem_directedTightSpan_iff`), an asymmetric construction not treated here.
- *Prior formalization, atlas-lean.* The repository `facebookresearch/atlas-lean` (commit
  `f99a5a5dc`; its licence file restricts use for machine-learning development) defines
  `Metric.IsDeltaHyperbolic` in `MathlibExt/Topology/MetricSpace/GromovHyperbolic.lean`,
  `δ`-hyperbolicity in the Gromov-product form with `0 ≤ δ` built in, which is the four-point
  condition of 4.5 with constant `2δ`; proves Buneman's four-point theorem
  `isTreeMetric_iff_fourPointCondition` in `MathlibExt/Combinatorics/SimpleGraph/TreeMetric.lean`,
  the combinatorial side of the tree-metric Example of Layer 4; and states, without proof, the
  Bandelt–Dress split decomposition in
  `WantedExt/Biology/ComputationalBiology/SplitDecompositionWanted.lean`, whose coherence
  condition is phrased through injective hulls of finite metrics. It has no hyperconvex spaces or
  tight spans.

## Exact supplier contracts

### From Mathlib

- `Minimal` (`Mathlib/Order/Defs/Unbundled.lean`): the definition of `IsExtremal`.
- `zorn_le_nonempty₀` (`Mathlib/Order/Zorn.lean`): 1.1, 2.1, 3.2.
- `LipschitzWith`, `LipschitzWith.of_le_add`, `LipschitzWith.of_dist_le'`
  (`Mathlib/Topology/EMetricSpace/Lipschitz.lean`, `Mathlib/Topology/MetricSpace/Lipschitz.lean`):
  1.2, 2.1, 2.3.
- `LipschitzOnWith.extend_lp_infty` (`Mathlib/Topology/MetricSpace/Kuratowski.lean`;
  `[PseudoMetricSpace α]`, any index type, any constant): 2.3 and the Examples of Layer 2.
- `UniformFun` with its extended distance, `UniformFun.edist_def`, `UniformFun.edist_le`
  (`Mathlib/Topology/MetricSpace/UniformConvergence.lean`), `EMetricSpace.toMetricSpace`
  (`Mathlib/Topology/MetricSpace/Basic.lean`; finite extended distance), `ENNReal.toReal_iSup`:
  the definition of `TightSpan` and 4.1.
- `lp`, `memℓp_infty`, `lp.norm_eq_ciSup` (`Mathlib/Analysis/Normed/Lp/lpSpace.lean`): 2.3,
  3.1. `BoundedContinuousFunction.norm_eq_iSup_norm`
  (`Mathlib/Topology/ContinuousMap/Bounded/Normed.lean`): 2.3.
- The pseudometric and metric on `ULift` (`Mathlib/Topology/MetricSpace/Pseudo/Constructions.lean`,
  `Mathlib/Topology/MetricSpace/Basic.lean`): 2.2, 2.3.
- `cauchySeq_bdd` (`Mathlib/Topology/MetricSpace/Cauchy.lean`),
  `Metric.complete_of_cauchySeq_tendsto` (`Mathlib/Topology/MetricSpace/Cauchy.lean`): 3.1.
- `ContractibleSpace`, `contractible_iff_id_nullhomotopic`
  (`Mathlib/Topology/Homotopy/Contractible.lean`; nonempty space): 3.1.
- `Metric.diam`, `Metric.isClosed_closedBall`, `Bornology.IsBounded`, `Function.IsFixedPt`: 3.2.
- `Isometry`, `Isometry.of_dist_eq`, `Isometry.injective`, `IsometryEquiv`: 2.3, 4.1, 4.3, 4.4.

### From Tau Ceti

- `TauCeti.IsGeodesicSpace`, `TauCeti.IsGeodesicSegment`,
  `TauCeti.IsGeodesicSegment.dist_source_apply`, `TauCeti.IsGeodesicSegment.dist_apply_target`
  (`TauCeti/Topology/MetricSpace/Length.lean`; pseudometric spaces; segments parametrised on
  `[0, 1]` proportionally to arc length): 3.1, 4.5.
- `TauCeti.kuratowskiEmbedding`, `TauCeti.isometry_kuratowskiEmbedding`
  (`TauCeti/Topology/MetricSpace/Kuratowski.lean`; pseudometric space, a base point): the
  isometry `x ↦ (y ↦ dist x y − dist x₀ y)` into `X →ᵇ ℝ`; 2.3, 3.1.

## References

- [PMG] A. Petrunin, *Pure metric geometry: introductory lectures*, arXiv:2007.09846v9
  (25 April 2023), https://arxiv.org/pdf/2007.09846, Lecture 3 (pp. 31–42): Def. 3.2, Ex. 3.3,
  3.5–3.7, Obs. 3.8–3.11 with Lemma 3.10, Thm. 3.14, the space `Ext X` with ➊ (p. 37), Ex. 3.21,
  Prop. 3.23 with Lemma 3.24, Thm. 3.27, Ex. 3.28; semisolutions pp. 78–81 (3.3, 3.6, 3.7, 3.21,
  3.28). The semisolution of 3.21(b) prints `1 ± x` where the extremal functions are `½ ± x`.
- [Lang] U. Lang, *Injective hulls of certain discrete metric spaces and groups*,
  arXiv:1107.5971v2 (28 June 2012), https://arxiv.org/pdf/1107.5971, published in J. Topol. Anal.
  5 (2013): Prop. 1.3 (p. 4) with its proof (pp. 31–32); §2 (pp. 5–7), Props. 2.1–2.3; §3
  (pp. 9–13), (3.1), (3.2), Prop. 3.1, Prop. 3.2, Thm. 3.3.
- N. Aronszajn and P. Panitchpakdi, *Extension of uniformly continuous transformations and
  hyperconvex metric spaces*, Pacific J. Math. 6 (1956), 405–439 (cited from [PMG] and [Lang]).
- J. R. Isbell, *Six theorems about injective metric spaces*, Comment. Math. Helv. 39 (1964),
  65–76 (cited from [PMG] and [Lang]).
