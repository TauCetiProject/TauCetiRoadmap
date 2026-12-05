# Roadmap: injective metric spaces and tight spans

**Summary.** A metric space is *injective* when every `1`-Lipschitz map into it from a subset of
another metric space extends to a `1`-Lipschitz map on the whole space, and *hyperconvex* when every
family of closed balls `B[cᵢ, rᵢ]` with `dist cᵢ cⱼ ≤ rᵢ + rⱼ` for all `i, j` has a common point.
The real line, nonempty closed intervals and `ℓ^∞(S)` are the basic examples; the Euclidean plane is
not one. This roadmap builds the theory of these spaces and of Isbell's tight span (the injective
hull) on Mathlib's metric spaces and `1`-Lipschitz maps. Its basic objects are *admissible*
functions (`f x + f y ≥ dist x y`), *Katětov* functions (admissible and `1`-Lipschitz) and
*extremal* functions (minimal admissible functions).

The directions from hyperconvexity are proved in an outside Lean library, google-deepmind's
formal-papers (see Scope): a hyperconvex metric space has `1`-Lipschitz extensions and retractions,
it is isometric to the space of its extremal functions, and that space, Isbell's tight span, is
hyperconvex and contains the space isometrically. They are cited, not restated. The headline
theorems here are the rest.

- *The converses of Aronszajn–Panitchpakdi.* An injective space is hyperconvex, and a metric
  space that is an absolute `1`-Lipschitz retract (every isometric embedding of it into a metric
  space has a `1`-Lipschitz left inverse) is hyperconvex. With the cited directions, a metric
  space is hyperconvex, injective and an absolute retract together or not at all, the last two
  tested on spaces of any universe at least its own.
- *Hyperconvex spaces.* A hyperconvex metric space is complete, geodesic and contractible. A
  bounded hyperconvex metric space has the fixed-point property: every `1`-Lipschitz self-map has a
  fixed point.
- *Isbell's tight span as envelope.* For every metric space `X`, a `1`-Lipschitz self-map of the
  tight span `T(X)` fixing the embedded points is the identity; no smaller hyperconvex subspace
  contains `X`; and every such minimal hyperconvex extension of `X` is isometric to `T(X)` by
  exactly one isometry over `X`.
- *Hyperbolicity (Lang).* For `δ ≥ 0`, if `X` satisfies the four-point condition with constant
  `δ`, so does `T(X)`; if moreover `X` is nonempty and geodesic, every point of `T(X)` lies within
  `δ` of the embedded copy of `X`, up to any `ε > 0`.

The roadmap uses Tau Ceti's geodesic spaces (the class of CATZeroSpaces) and its Fréchet–Kuratowski
embedding, and Mathlib's extension of Lipschitz maps into `ℓ^∞`, which is the injectivity of
`ℓ^∞(S)` in function form.

Layer 1 treats admissible, Katětov and extremal functions. Layer 2 proves that injective spaces
and absolute retracts are hyperconvex. Layer 3 proves completeness, geodesics, contractibility and
the fixed-point theorem. Layer 4 builds the tight span and proves that it is the injective
envelope, unique up to isometry, and inherits hyperbolicity.

## Conventions

- Layers 1 and 2 (functions, hyperconvexity, injectivity) are stated on Mathlib's
  `PseudoMetricSpace`, where their routes work as written; absolute retracts, Layer 3 and Layer 4
  are stated on `MetricSpace`, the generality of [PMG], [Lang] and the cited outside theorems.
  A pseudometric space and its metric quotient have the same hyperconvexity and the same extremal
  functions, so nothing beyond the metric case is lost there. Extended metrics are not treated.
  Maps are `1`-Lipschitz in Mathlib's sense, `LipschitzWith 1`.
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
  theorems that injective spaces and absolute retracts are hyperconvex assume injectivity or the
  retract property for test spaces in universe `max u v`, any `v`: the proofs embed `Y` into a
  space built from `Y` (a one-point extension, `ℓ^∞(Y)`), lifted to that universe. The cited
  extension theorem gives extensions from test spaces in every universe, smaller ones included.
- *Tight span.* `TightSpan X`, for a metric space `X`, the set of extremal functions on `X` with
  the supremum distance `dist f g = ⨆ x, |f x − g x|`. It is the subtype of Mathlib's `X →ᵤ ℝ`
  (functions with the uniform extended distance) cut out by the Katětov and extremal conditions;
  the Katětov condition follows from extremality (1.2) and is recorded so that the extended
  distance is visibly finite, which makes `TightSpan X` a metric space. For empty `X` the tight
  span is a single point (the empty function). `embed p` is the distance function `x ↦ dist x p`.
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

Define `Hyperconvex`, `IsInjectiveMetric` and `IsAbsoluteLipschitzRetract` as in the Conventions.

*Cited, not targets.* For a metric space `Y`, google-deepmind's formal-papers proves in
`PaperLib/Topology/MetricSpace/IsbellHull.lean` (see Scope): a hyperconvex `Y` has `K`-Lipschitz
extensions of maps from subsets of pseudometric spaces of every universe
(`Metric.IsHyperconvex.exists_lipschitzWith_extend`), hence is injective in the sense here, for
test spaces of every universe; it has a `1`-Lipschitz left inverse for every isometry into a
pseudometric space (`Metric.IsHyperconvex.exists_lipschitzWith_retraction`), hence is an absolute
`1`-Lipschitz retract; and it is hyperconvex exactly when every extremal function on it is a
distance function (`Metric.isHyperconvex_iff_surjective_isbellEmbedding`, with extremality in the
approximate form of 1.2). Its `Metric.IsHyperconvex` asks the ball condition for families with
nonnegative radii, which the families of `Hyperconvex` have automatically (the pair
`((c, r), (c, r))` gives `0 ≤ 2r`), so the two predicates agree on metric spaces. The extension
theorem takes a map on the whole space, Lipschitz on `s`: a map `f : s → Y` becomes one by sending
the points outside `s` to a point of `Y`, which exists because the empty family of balls has a
common point. Below, "the cited extension theorem" and "the cited retraction theorem" mean these
two declarations, applied in this way.

### 2.1 Injective spaces are hyperconvex

Prove that a pseudometric space `Y` in universe `u` that is injective for pseudometric test
spaces in universe `max u v` is hyperconvex (`IsInjectiveMetric.hyperconvex`).

*Route.* ([PMG, Thm. 3.14, pp. 35–36], the steps (a) to (b) to (c), written here for real-valued
functions.) *Every extremal function is a distance function.* With `X` the lift of a point to
universe `max u v` and `s = ∅`, injectivity gives a map into `Y`, so `Y` is nonempty. Let `f` be
extremal. On `Option Y` put the pseudometric that is `dist` on `Y`, `0` on the new point and
`f y` between the new point and `y`; the triangle inequalities are `f y ≤ f y' + dist y y'` (1.2,
`f` is `1`-Lipschitz) and `dist y y' ≤ f y + f y'` (admissibility). Lift it to universe `max u v`
(Mathlib's pseudometric on `ULift`) and extend the identity of the copy of `Y`: the image `p` of
the new point has `dist y p ≤ f y` for all `y`. Since `dist · p` is admissible and `f` is
minimal, `f = dist · p`. *Hyperconvexity.* `Y` is nonempty, which settles `S = ∅`. For nonempty
`S` satisfying the hypothesis of hyperconvexity, every radius is nonnegative, and
`s y = inf_{(c, r) ∈ S} (r + dist c y)` is finite and admissible:
`s y + s y' = inf (r + r' + dist c y + dist c' y')`, which is at least
`inf (dist c c' + dist c y + dist c' y') ≥ dist y y'`. By 1.1 some extremal `f ≤ s`, and the first
step gives `p` with `f = dist · p`; then `dist c p = f c ≤ s c ≤ r` for every `(c, r) ∈ S`, so
`p` is a common point.

*Needs:* 1.1, 1.2; Mathlib `ULift` pseudometric, `Minimal`.

**Checks.**

- The empty space is neither injective (no map from a point into it) nor hyperconvex (the empty
  family has no common point); a one-point space is both.
- The two-point space `{v, w}` with `dist v w = 1` is not injective: its extremal function
  `(½, ½)` is neither `dist · v = (0, 1)` nor `dist · w = (1, 0)`, so the first step fails; and it
  is not hyperconvex, since the balls `B[v, ½]` and `B[w, ½]` satisfy the hypothesis and are
  disjoint.
- `(ℝ², ℓ^∞)` meets the condition for the centres `(0, 0)`, `(2, 0)`, `(1, 2)` with radii `1`, `1`,
  `3/2` (the pairwise `ℓ^∞` distances `2, 2, 2` are at most the radius sums `2, 5/2, 5/2`) at the
  common point `(1, 1/2)`. The Euclidean plane with the same data is not hyperconvex: the
  Euclidean distances `2, √5, √5` are at most `2, 5/2, 5/2`, but the first two balls meet only at
  `(1, 0)`, which is at distance `2 > 3/2` from `(1, 2)`.
- Hypothesis on the domain form: with `f` a function on all of `X` that is Lipschitz on `s` (the
  form of `LipschitzOnWith.extend_real`), the empty space `Y` would satisfy the extension property
  vacuously, as no function from a nonempty `X` to it exists; with `f : s → Y` and `s = ∅`, the
  extension asks for a map `X → Y`, and the empty `Y` fails, as it fails hyperconvexity.

### 2.2 Absolute `1`-Lipschitz retracts are hyperconvex

Prove that a metric space `Y` in universe `u` that is an absolute `1`-Lipschitz retract for metric
spaces of universe `max u v` is hyperconvex (`IsAbsoluteLipschitzRetract.hyperconvex`).

*Route.* ([Lang, Prop. 2.2, p. 7].) With the empty map into the lift of a point, the retraction
shows `Y` nonempty; fix `z₀ ∈ Y`. Tau Ceti's `TauCeti.kuratowskiEmbedding z₀` is an isometry into
`Y →ᵇ ℝ` (`TauCeti.isometry_kuratowskiEmbedding`); forgetting continuity is an isometry of
`Y →ᵇ ℝ` into `ℓ^∞(Y, ℝ)`, as both norms are the supremum of `|f x|`. Call the composite `k`, and
let `ρ` be a `1`-Lipschitz left inverse of the lift of `k` to universe `max u v`. Given a
pseudometric space `X` in universe `max u v`, `s ⊆ X` and a `1`-Lipschitz `f : s → Y`, the
function on `X` equal to `k ∘ f` on `s` and `0` elsewhere is `1`-Lipschitz on `s`; Mathlib's
`LipschitzOnWith.extend_lp_infty` extends it to a `1`-Lipschitz `G : X → ℓ^∞(Y, ℝ)`, and `ρ ∘ G`
(through the lift) extends `f`. So `Y` is injective for test spaces in universe `max u v`, and
2.1 makes it hyperconvex.

*Needs:* 2.1; Tau Ceti `TauCeti.kuratowskiEmbedding`, `TauCeti.isometry_kuratowskiEmbedding`;
Mathlib `LipschitzOnWith.extend_lp_infty`, `memℓp_infty`, `lp.norm_eq_ciSup`,
`BoundedContinuousFunction.norm_eq_iSup_norm`, `Isometry.injective`.

**Checks.**

- Why `MetricSpace`: in the pseudometric space with two points at distance `0`, the
  isometry onto a single point of a metric space identifies them, so no left inverse exists,
  though the space is hyperconvex (every ball contains both points).
- The converse is the cited retraction theorem; the two-point space `{v, w}` at distance `1` is
  not a retract of its isometric copy `{0, 1} ⊆ ℝ` inside `[0, 1]`: a `1`-Lipschitz retraction of
  `[0, 1]` onto `{0, 1}` would be a continuous surjection of a connected space onto a
  disconnected one.

### Examples

- `ℓ^∞(S, ℝ)` is hyperconvex for every type `S`: `LipschitzOnWith.extend_lp_infty` gives the
  injectivity of 2.1 after extending a map on `s` by `0`. In particular `ℝ` and `(ℝⁿ, ℓ^∞)`,
  isometric to `ℓ^∞(Unit, ℝ)` and `ℓ^∞(Fin n, ℝ)`, are hyperconvex.

### Dependencies

Layer 1; Tau Ceti `TauCeti.kuratowskiEmbedding`; Mathlib `LipschitzOnWith.extend_lp_infty`, `lp`;
the cited PaperLib theorems.

## Layer 3: properties of hyperconvex spaces

### 3.1 Completeness, geodesics, contractibility

Prove that a hyperconvex metric space is complete, geodesic in the sense of Tau Ceti's
`TauCeti.IsGeodesicSpace`, and contractible
(`Hyperconvex.completeSpace_isGeodesicSpace_contractibleSpace`).

*Route.* *Complete* (proved here; [PMG, semisolution 3.3(a), p. 78] argues with injectivity). Let
`(xₙ)` be Cauchy and `εₙ = sup_{m ≥ n} dist xₙ xₘ`, finite by `cauchySeq_bdd` and tending to `0`.
For `n ≤ m`, `dist xₙ xₘ ≤ εₙ ≤ εₙ + εₘ`, so the balls `B[xₙ, εₙ]` have a common point `x`, and
`dist xₙ x ≤ εₙ → 0`; `Metric.complete_of_cauchySeq_tendsto` concludes. *Geodesic* ([Lang,
pp. 5–6]). Let `ℓ = dist x y`. If `ℓ = 0`, then `x = y` and the constant curve is a geodesic
segment. If `ℓ > 0`, the map `0 ↦ x`, `ℓ ↦ y` on `{0, ℓ} ⊆ ℝ` is `1`-Lipschitz; the cited
extension theorem (Layer 2) extends it to a `1`-Lipschitz `g : ℝ → Y`, and `γ t = g (t ℓ)`
has, for `0 ≤ s ≤ t ≤ 1`, `dist (γ s) (γ t) ≤ (t − s) ℓ` and
`ℓ ≤ dist x (γ s) + dist (γ s) (γ t) + dist (γ t) y ≤ s ℓ + (t − s) ℓ + (1 − t) ℓ = ℓ`, so every
inequality is an equality and `γ` is a geodesic segment. *Contractible* ([Lang, p. 7]; [PMG,
semisolution 3.3(c), p. 78]). `Y` is nonempty; fix `z₀` and the isometry `k : Y → ℓ^∞(Y, ℝ)` of
2.2's route. The cited retraction theorem (Layer 2) gives a `1`-Lipschitz `ρ : ℓ^∞(Y, ℝ) → Y`
with `ρ (k y) = y`. Put `H(t, y) = ρ ((1 − t) • k y)` for `t ∈ [0, 1]`. Then
`dist (H(t, y)) (H(t', y')) ≤ ‖(1 − t) • k y − (1 − t') • k y'‖`, so `H` is continuous on
`[0, 1] × Y`; it joins the identity to the constant `ρ 0`, and
`contractible_iff_id_nullhomotopic` concludes.

*Needs:* the cited extension and retraction theorems (PaperLib); Tau Ceti `TauCeti.IsGeodesicSpace`, `TauCeti.IsGeodesicSegment`,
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

Layer 2 and its cited theorems; Tau Ceti `TauCeti.IsGeodesicSpace`; Mathlib `ContractibleSpace`,
`Metric.diam`.

## Layer 4: the tight span

### 4.1 The tight span and its metric

Define `TightSpan X`, its metric, its coercion to functions `TightSpan.toFun` and
`TightSpan.embed` as in the Conventions. Prove that the distance of `TightSpan X` is the supremum
distance, `dist f g = ⨆ x, |f x − g x|` (`TightSpan.dist_eq_iSup`).

*Route.* ([Lang, (3.2), p. 10]; [PMG, p. 37, ➊].) The distance is the real part of the uniform
extended distance `⨆ x, edist (f x) (g x)` (`UniformFun.edist_def`), which is finite: for any
`p`, 1.2 and admissibility give `|f x − g x| ≤ f p + g p` (`f x ≤ f p + dist x p` and
`dist x p ≤ g x + g p`, and symmetrically). So the real part equals `⨆ x, |f x − g x|`, a supremum
bounded above; for empty `X` both sides are `0`.

*Needs:* 1.2; Mathlib `UniformFun.edist_def`, `EMetricSpace.toMetricSpace`, `ENNReal.toReal_iSup`.

*Cited, not targets: the embedding and Isbell's theorem.* PaperLib's `Metric.IsbellHull X`
(`IsbellHull.lean`, for a metric space `X`) is the type of functions satisfying
`Metric.IsExtremal` (admissible, and for every `x` and `ε > 0` some `y` has
`f x − ε < dist x y − f y`) with the distance `⨆ x, |f x − g x|` (`Metric.IsbellHull.dist_def`).
By 1.2 (and, for the Katětov part, PaperLib's lemma that functions satisfying
`Metric.IsExtremal` are `1`-Lipschitz) a function is extremal in the sense here exactly when it
satisfies `Metric.IsExtremal`, so `f ↦ f` is a bijection of
`TightSpan X` onto `Metric.IsbellHull X`; it is an isometry by 4.1, and it sends `embed p` to
`Metric.isbellEmbedding p` (the function `y ↦ dist p y`, equal to `dist · p`). Along it, PaperLib
gives: `dist f (embed p) = f p` (`Metric.dist_isbellEmbedding_eq`); `embed` is an isometry
(`Metric.isometry_isbellEmbedding`); and `TightSpan X` is hyperconvex (Isbell's theorem,
`Metric.isHyperconvex_isbellHull`, moved along the isometry by `IsometryEquiv.isHyperconvex_iff`,
with the agreement of the two hyperconvexity predicates of Layer 2). Every extremal function is a
point of `TightSpan X`, as it is a Katětov function by 1.2. The routes below cite these as
"(cited, 4.1)".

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
- The tight span of the four-point space with distances `d(1,2) = 5`, `d(1,3) = 7`, `d(1,4) = 6`,
  `d(2,3) = 6`, `d(2,4) = 9`, `d(3,4) = 5`: the opposite-pair sums are `16, 12, 10`; there are 8
  extremal vertices, the four distance functions and four vertices of a rectangle whose sides,
  `2 = (16 − 12)/2` and `3 = (16 − 10)/2`, carry the `ℓ¹` distance (diagonal `5`), with whiskers of
  lengths `1, 2, 1, 2` to the four points (exact enumeration on the grid of step `1/2`).
- The distance is finite although extremal functions are unbounded on unbounded `X`:
  `|f x − g x| ≤ f p + g p` for any `p`.

### 4.2 The injective envelope

Define `IsInjectiveEnvelope e` for an isometry `e : X → E` into a metric space: `E` is hyperconvex
and the only hyperconvex subspace of `E` containing `range e` is `E`. Prove that `embed` is an
injective envelope and that a `1`-Lipschitz `L : T → T` fixing every `embed x` is the identity
(`isInjectiveEnvelope_embed`).

*Route.* ([Lang, Thm. 3.3(1)(2), pp. 12–13]; [PMG, Thm. 3.27, pp. 39–40].) *Rigidity.* For `f ∈ T`
and `g = L f`, `g x = dist g (ē x) = dist (L f) (L (ē x)) ≤ dist f (ē x) = f x` (cited, 4.1), so
`g ≤ f`;
`g` is admissible and `f` minimal, so `g = f` as functions, hence as points (a point of `T` is its
function with the two conditions). *Envelope.* `ē` is an isometry and `T` is hyperconvex (cited,
4.1). If `S ⊇ range ē` is hyperconvex, the cited extension theorem (Layer 2), with the metric
space `S` as target, extends the identity of `S` to a `1`-Lipschitz `w : T → S`; the map `w`
followed by the inclusion fixes every `ē x`, so it is the identity and every point of `T` lies in
`S`.

*Needs:* 1.2; the cited extension theorem and the cited facts of 4.1 (PaperLib).

**Checks.**

- For empty `X`, `T` is a single point and the empty set is not hyperconvex, so `T` is the
  envelope; for a one-point `X`, `T` is that point.
- `(ℝ², ℓ^∞)` is hyperconvex but not an envelope of the four points `(±1, 0)`, `(0, ±1)`: their
  tight span is the rhombus `|a| + |b| ≤ 1` of 4.1's Check (the distances agree with the `K₂,₂`
  space), a proper hyperconvex subspace.

### 4.3 Uniqueness of the envelope

Prove that if `e : X → E` is an injective envelope, with `E` a metric space in any universe, then
exactly one isometry `ι` of `T` onto `E` has `ι (embed x) = e x` for all `x`
(`IsInjectiveEnvelope.existsUnique_isometryEquiv`).

*Route.* ([Lang, Thm. 3.3(3), p. 13]; [PMG, Thm. 3.27 and semisolution 3.28, pp. 40, 81].) The
map `ē x ↦ e x` on `range ē` is well defined (`ē` is injective, an isometry of the metric space
`X`) and isometric; the cited extension theorem (Layer 2; `E` is hyperconvex) extends it to a
`1`-Lipschitz `I : T → E`. Likewise `e x ↦ ē x` extends to `J : E → T` (`T` is hyperconvex, cited
in 4.1). `J ∘ I` fixes every `ē x`, so it is the identity (4.2), and
`dist f g = dist (J (I f)) (J (I g)) ≤ dist (I f) (I g) ≤ dist f g`: `I` is isometric.
Its range is isometric to `T`, hence hyperconvex, and contains `range e`, so it is `E`. Thus `I`
is an isometry of `T` onto `E` over `X`. If `I'` is another, `I⁻¹ ∘ I'` is an isometry of `T`
fixing every `ē x`, hence the identity (4.2).

*Needs:* 4.2; the cited extension theorem and the cited facts of 4.1 (PaperLib); Mathlib
`IsometryEquiv`.

**Checks.**

- For the two-point space at distance `1`, the envelope is a segment of length `1`, and the only
  isometry over the two points is the identity; the reflection of the segment swaps the
  endpoints and is excluded.

### 4.4 Hyperbolicity of the tight span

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
`dist x y = 0`). The four-point inequality in `T` for `f, embed v, embed x, embed y` and the
cited `dist f (embed p) = f p` of 4.1 give
`f v + dist x y ≤ max (f x + dist v y, dist v x + f y) + δ ≤ f x + f y + δ < dist x y + ε + δ`, so
`dist f (embed v) = f v < δ + ε`.

*Needs:* 1.2, 4.1 and its cited facts; Tau Ceti `TauCeti.IsGeodesicSpace`,
`TauCeti.IsGeodesicSegment.dist_source_apply`, `TauCeti.IsGeodesicSegment.dist_apply_target`.

**Checks.**

- Hypothesis `δ ≥ 0`: for empty `X` and `δ = −1` the hypothesis holds vacuously, but the
  one-point tight span fails `0 ≤ 0 + δ`.
- Hypothesis nonempty in the second part: the empty space is geodesic and `δ`-hyperbolic, its
  tight span has a point, and no `embed x` exists.
- The four-point space of 4.1's third Check has constant `16 − 12 = 4` (largest minus middle
  pair sum), and the four-point constant of the 71 extremal functions of its tight span on the
  grid of step `1/2` is again `4` (exact computation); the rhombus of 4.1 has constant
  `2 = 4 − 2`.
- A tree metric: `d(1,2) = 3`, `d(1,3) = 6`, `d(1,4) = 7`, `d(2,3) = 5`, `d(2,4) = 6`, `d(3,4) = 3`
  has pair sums `12, 12, 6`, constant `0`, and its tight span is a tree: two inner vertices at
  distance `3 = (12 − 6)/2` and no two-dimensional cell (exact computation).

### Examples

- Tight spans of finite spaces are compact polyhedral complexes in `(ℝ^X, ℓ^∞)` ([Lang, p. 14];
  [PMG, Remarks after semisolution 3.21, p. 81]). The Checks above show a tripod (three points), a
  rectangle with four whiskers (pair sums `16, 12, 10`) and a tree (pair sums `12, 12, 6`).
- For a finite metric space with four-point constant `0`, 4.4, 3.1 and the cited hyperconvexity
  of 4.1 make the tight span a complete geodesic `0`-hyperbolic space containing the points.

### Dependencies

Layers 1–3; the cited PaperLib theorems; Mathlib `UniformFun`, `IsometryEquiv`; Tau Ceti
`TauCeti.IsGeodesicSpace`.

## Scope and ownership

- Mathlib owns the extension of real-valued and `ℓ^∞`-valued Lipschitz maps
  (`LipschitzOnWith.extend_real`, `LipschitzOnWith.extend_lp_infty`), which is the injectivity of
  `ℝ` and `ℓ^∞(S, ℝ)` in function form, used in 2.2 and the Examples of Layer 2, not restated;
  `Metric.gromovProduct`; `ContractibleSpace`. It has no hyperconvex or injective metric spaces and
  no tight span.
- Tau Ceti owns geodesic spaces and segments (`TauCeti.IsGeodesicSpace`,
  `TauCeti.IsGeodesicSegment`) and the Fréchet–Kuratowski embedding into `X →ᵇ ℝ`, consumed in 2.2,
  3.1 and 4.4. CATZeroSpaces uses the same geodesic class; nothing of either roadmap is restated
  in the other.
- Proved outside Tau Ceti, and therefore not targets (see *Prior formalization*): that a
  hyperconvex metric space is injective (with `K`-Lipschitz extensions from test spaces of every
  universe) and an absolute `1`-Lipschitz retract; that a metric space is hyperconvex exactly when
  every extremal function is a distance function; that the tight span of a metric space contains
  it isometrically, with `dist f (embed p) = f p`, and is hyperconvex (Isbell's theorem). Layer 2
  and 4.1 say how the routes use them.
- Not treated here: complete ℝ-trees are hyperconvex ([Lang, Prop. 2.1]) needs an ℝ-tree
  predicate on Mathlib metric spaces; Tau Ceti's `Λ`-trees use a `Λ`-valued metric of their own.
  Also not treated: the polyhedral structure of tight spans of finite spaces [Lang, §4];
  Isbell's Banach-space structure on the hull of a normed space; finite, countable and
  `n`-hyperconvexity and the Miesch–Pavón theorem [PMG, 3.17–3.19, 3.31]; the injective
  normed spaces (`ℓ^∞ⁿ` in finite dimension, `C(K)` with `K` extremally disconnected); the
  equivariance of the hull under isometries and bicombings [Lang, Prop. 3.7, 3.8]; discretely
  geodesic spaces in 4.4.
- *Generality.* 2.1 and 2.2 assume injectivity or the retract property for test spaces in
  universe `max u v`; for test spaces of a smaller universe the converse of the cited extension
  theorem is not claimed. Absolute retracts and the fixed-point theorem (3.2) need a metric space,
  by the Checks there. Layers 3 and 4 are stated for metric spaces, the generality of the sources
  and of the cited theorems; for a pseudometric space the statements hold for its metric quotient,
  which has the same hyperconvexity and extremal functions.
- *Prior formalization, PaperLib.* The repository
  [google-deepmind/formal-papers](https://github.com/google-deepmind/formal-papers) (commit
  `73c76b4ba`, Apache-2.0; the files named here contain no `sorry`) proves in
  `PaperLib/Topology/MetricSpace/IsbellHull.lean`, for metric spaces:
  `Metric.IsHyperconvex.exists_lipschitzWith_extend` (Aronszajn–Panitchpakdi: `K`-Lipschitz
  extensions into a hyperconvex metric space from subsets of pseudometric spaces of any universe);
  `Metric.IsHyperconvex.exists_lipschitzWith_retraction` (`1`-Lipschitz left inverses of
  isometries into pseudometric spaces); `Metric.isHyperconvex_iff_surjective_isbellEmbedding`
  (hyperconvex exactly when every extremal function is a distance function) with
  `Metric.IsHyperconvex.isometryEquivIsbellHull` (the resulting isometry onto the hull);
  `Metric.isometry_isbellEmbedding`, `Metric.dist_isbellEmbedding_eq` and
  `Metric.IsbellHull.dist_def` (the embedding into the hull `Metric.IsbellHull`, with the supremum
  distance); `Metric.isHyperconvex_isbellHull` (Isbell's theorem); and
  `Metric.compactSpace_isbellHull`. Its extremal functions (`Metric.IsExtremal`) are defined by the
  approximate equality of 1.2, not by minimality, and its `Metric.IsHyperconvex`
  (`AdmissibleHull.lean`) asks for nonnegative radii; the same file proves `ℝ`, `(ℝⁿ, ℓ^∞)` and
  `ℓ^∞(ℕ)` hyperconvex (`Metric.isHyperconvex_real`, `Metric.isHyperconvex_piLp_top`,
  `Metric.isHyperconvex_lp_top`). `InjectiveHull.lean` builds a second hull for nonempty metric
  spaces, proves it complete (so completeness of hyperconvex metric spaces also follows by
  combining the two files) and extends isometric group actions to it; `GromovHyperbolic.lean`
  defines `Metric.IsGromovHyperbolicWith` in the Gromov-product form, whose four-point form
  (`Metric.isGromovHyperbolicWith_iff_four_point`) is `IsFourPointHyperbolic` here with constant
  `2δ`. PaperLib does not prove that injective spaces or absolute retracts are hyperconvex,
  geodesics, contractibility, the fixed-point theorem, minimality or uniqueness of the hull, or
  hyperbolicity of the hull: those are 2.1, 2.2, 3.1, 3.2, 4.2, 4.3 and 4.4 here. Its
  `PaperLib/Topology/MetricSpace/QuasiMetric/HyperconvexHull.lean` and the formalisation of
  Fujii's arXiv:2005.05311 in `google-deepmind/formal-papers-2020` treat `q`-hyperconvexity and
  injectivity of quasi-metric spaces, a different notion (`ℝ` with `|x − y|` is not injective
  there).
- *Prior formalization, atlas-lean.* The repository `facebookresearch/atlas-lean` (commit
  `f99a5a5dc`; its licence file restricts use for machine-learning development) defines
  `Metric.IsDeltaHyperbolic` in `MathlibExt/Topology/MetricSpace/GromovHyperbolic.lean`,
  `δ`-hyperbolicity in the Gromov-product form with `0 ≤ δ` built in, which is the four-point
  condition of 4.4 with constant `2δ`; proves Buneman's four-point theorem
  `isTreeMetric_iff_fourPointCondition` in `MathlibExt/Combinatorics/SimpleGraph/TreeMetric.lean`,
  the combinatorial side of the tree-metric Example of Layer 4; and states, without proof, the
  Bandelt–Dress split decomposition in
  `WantedExt/Biology/ComputationalBiology/SplitDecompositionWanted.lean`, whose coherence
  condition is phrased through injective hulls of finite metrics. It has no hyperconvex spaces or
  tight spans. The shared clones of cslib-frontier, LeanPool, math-proof/lemma,
  Math-Formalization, formal-conjectures, physlib, lean-CA, lean-CKMA and lean-NASC contain no
  hyperconvex spaces, injective metric spaces or tight spans.

## Exact supplier contracts

### From Mathlib

- `Minimal` (`Mathlib/Order/Defs/Unbundled.lean`): the definition of `IsExtremal`.
- `zorn_le_nonempty₀` (`Mathlib/Order/Zorn.lean`): 1.1, 3.2.
- `LipschitzWith`, `LipschitzWith.of_le_add`, `LipschitzWith.of_dist_le'`
  (`Mathlib/Topology/EMetricSpace/Lipschitz.lean`, `Mathlib/Topology/MetricSpace/Lipschitz.lean`):
  1.2, 2.1, 2.2.
- `LipschitzOnWith.extend_lp_infty` (`Mathlib/Topology/MetricSpace/Kuratowski.lean`;
  `[PseudoMetricSpace α]`, any index type, any constant): 2.2 and the Examples of Layer 2.
- `UniformFun` with its extended distance, `UniformFun.edist_def`, `UniformFun.edist_le`
  (`Mathlib/Topology/MetricSpace/UniformConvergence.lean`), `EMetricSpace.toMetricSpace`
  (`Mathlib/Topology/MetricSpace/Basic.lean`; finite extended distance), `ENNReal.toReal_iSup`:
  the definition of `TightSpan` and 4.1.
- `lp`, `memℓp_infty`, `lp.norm_eq_ciSup` (`Mathlib/Analysis/Normed/Lp/lpSpace.lean`): 2.2,
  3.1. `BoundedContinuousFunction.norm_eq_iSup_norm`
  (`Mathlib/Topology/ContinuousMap/Bounded/Normed.lean`): 2.2.
- The pseudometric and metric on `ULift` (`Mathlib/Topology/MetricSpace/Pseudo/Constructions.lean`,
  `Mathlib/Topology/MetricSpace/Basic.lean`): 2.1, 2.2.
- `cauchySeq_bdd` (`Mathlib/Topology/MetricSpace/Cauchy.lean`),
  `Metric.complete_of_cauchySeq_tendsto` (`Mathlib/Topology/MetricSpace/Cauchy.lean`): 3.1.
- `ContractibleSpace`, `contractible_iff_id_nullhomotopic`
  (`Mathlib/Topology/Homotopy/Contractible.lean`; nonempty space): 3.1.
- `Metric.diam`, `Metric.isClosed_closedBall`, `Bornology.IsBounded`, `Function.IsFixedPt`: 3.2.
- `Isometry`, `Isometry.injective`, `IsometryEquiv`: 2.2, 4.1, 4.2, 4.3.

### From Tau Ceti

- `TauCeti.IsGeodesicSpace`, `TauCeti.IsGeodesicSegment`,
  `TauCeti.IsGeodesicSegment.dist_source_apply`, `TauCeti.IsGeodesicSegment.dist_apply_target`
  (`TauCeti/Topology/MetricSpace/Length.lean`; pseudometric spaces; segments parametrised on
  `[0, 1]` proportionally to arc length): 3.1, 4.4.
- `TauCeti.kuratowskiEmbedding`, `TauCeti.isometry_kuratowskiEmbedding`
  (`TauCeti/Topology/MetricSpace/Kuratowski.lean`; pseudometric space, a base point): the
  isometry `x ↦ (y ↦ dist x y − dist x₀ y)` into `X →ᵇ ℝ`; 2.2, 3.1.

### From outside Lean libraries (cited, not dependencies)

- google-deepmind/formal-papers, commit `73c76b4ba`,
  `PaperLib/Topology/MetricSpace/IsbellHull.lean`:
  `Metric.IsHyperconvex.exists_lipschitzWith_extend`,
  `Metric.IsHyperconvex.exists_lipschitzWith_retraction`, `Metric.IsbellHull.dist_def`,
  `Metric.dist_isbellEmbedding_eq`, `Metric.isometry_isbellEmbedding`,
  `Metric.isHyperconvex_isbellHull`, `IsometryEquiv.isHyperconvex_iff`, and the lemma that
  functions satisfying `Metric.IsExtremal` are `1`-Lipschitz: Layer 2, 3.1, 4.1–4.4.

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
