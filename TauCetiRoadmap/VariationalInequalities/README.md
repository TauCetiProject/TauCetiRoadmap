# Roadmap: variational inequalities and monotone operators

**Summary.** Let `K` be a subset of a real inner product space `E` and `F : E → E` an operator.
A point `x ∈ K` solves the variational inequality of `F` on `K` when `⟪F x, y - x⟫ ≥ 0` for every
`y ∈ K`. If `F` is the gradient of a convex function, these are its minimizers over a convex `K`;
on a cone they are the solutions of a complementarity problem; for a game with concave payoffs
they are its Nash equilibria. This roadmap develops the basic existence, uniqueness and
approximation theory.

The headline theorems are these.

- *Minty's lemma.* On a convex set, for a monotone operator that is continuous along segments,
  `x` solves the inequality exactly when `⟪F y, y - x⟫ ≥ 0` for every `y ∈ K`. Hence the solution
  set is closed and convex when `K` is closed.
- *The projection method.* Let `K` be nonempty, closed and convex in a Hilbert space, `F` strongly
  monotone with modulus `α` and `L`-Lipschitz on `K`, and `0 < γ` with `γ L² < 2α` (so `α > 0`).
  The map `x ↦ P_K (x - γ F x)` contracts `K` with factor `√(1 - 2γα + γ²L²)`; its unique fixed
  point is the unique solution, and the iterates converge to it geometrically.
- *Lions–Stampacchia.* For a bounded bilinear form `a` with `a(u, u) ≥ α ‖u‖²` for some `α > 0`
  and a nonempty closed convex `K` in a Hilbert space, each bounded linear functional `ℓ` gives
  exactly one `u ∈ K` with `a(u, v - u) ≥ ℓ(v - u)` for `v ∈ K`, and `α ‖u₁ - u₂‖ ≤ ‖ℓ₁ - ℓ₂‖`.
- *Existence.* If `F` is continuous on a closed convex `K` and some `x₀ ∈ K` makes the set
  `{y ∈ K | ⟪F y, y - x₀⟫ ≤ 0}` compact, a solution exists. For compact `K` this is the
  Hartman–Stampacchia theorem. In a Hilbert space a monotone hemicontinuous operator on a
  nonempty bounded closed convex set has a solution, and a hemicontinuous strongly monotone
  operator on a nonempty closed convex set has exactly one, with no Lipschitz hypothesis.
- *Rosen's theorems on concave games.* With payoffs concave and differentiable in each player's
  own strategy, the Nash equilibria are the solutions of a variational inequality for the
  weighted pseudogradient. On nonempty compact strategy sets in finite dimension, with continuous
  payoffs, concave and differentiable in each player's own strategy and diagonally strictly
  concave, there is exactly one equilibrium, and a negative definite Jacobian of the weighted
  pseudogradient gives diagonal strict concavity.

The roadmap builds on FirstOrderOptimization §3.1 (the projection onto a closed convex set and
its firm nonexpansiveness) and on KakutaniFixedPointAndContinuousGames (Fan's KKM lemma, §4.2, for
existence, and the existence of pure Nash equilibria, §5.2). Its monotonicity is the monotone-set
notion of ConvexAnalysisAndDuality §4.4, applied to the graph of `F` over `K`. Existence on
bounded sets uses Tau Ceti's weak compactness of bounded closed convex sets in reflexive spaces.

Layer 1 proves Minty's lemma and the uniqueness and stability estimates. Layer 2 proves the
projection method and the Lions–Stampacchia theorem in Hilbert spaces. Layer 3 proves existence.
Layer 4 turns variational inequalities on cones into complementarity problems. Layer 5 treats
concave games.

## Conventions

`E` is a real inner product space with inner product `⟪x, y⟫`; Layer 2 adds completeness. For
`K ⊆ E` and `F : E → E`, the solution set `viSolutionSet K F` consists of the `x ∈ K` with
`0 ≤ ⟪F x, y - x⟫` for all `y ∈ K`, and `mintySolutionSet K F` of the `x ∈ K` with
`0 ≤ ⟪F y, y - x⟫` for all `y ∈ K`; a point of the first set solves the inequality. Data
`f ∈ E` enter as the operator `x ↦ F x - f`.

`F` is monotone on `K` when its graph over `K`, Mathlib's `K.graphOn F`, is a monotone set for
the pairing `innerₗ E` in the sense of ConvexAnalysisAndDuality §4.4: `⟪x - y, F x - F y⟫ ≥ 0`
for `x, y ∈ K`. `IsMonotoneSet` is copied verbatim from there. `IsStrictlyMonotoneOn K F` asks
`⟪x - y, F x - F y⟫ > 0` for distinct `x, y ∈ K`, and `IsStronglyMonotoneOnWith α K F` asks
`α ‖x - y‖² ≤ ⟪x - y, F x - F y⟫` for `x, y ∈ K`; the modulus `α` is any real number. Modulus
`0` is monotonicity, a negative modulus is still a condition (`F x = -2 x` on `ℝ` is not strongly
monotone with modulus `-1`), and for `α ≤ 0` the bound of 1.3 holds trivially. `F` is
hemicontinuous on `K`, `IsHemicontinuousOn K F`, when for `x, y ∈ K` and every `w ∈ E` the
function `t ↦ ⟪F (x + t (y - x)), w⟫` is continuous on `[0, 1]`; an operator continuous on a
convex `K` is hemicontinuous on it. Lipschitz continuity on `K` is Mathlib's
`LipschitzOnWith L F K` with `L : ℝ≥0`.

`P_K` is `convexProjection K` of FirstOrderOptimization §3.1, copied verbatim: the unique nearest
point of `K` when it exists, and `x` otherwise. On a nonempty closed convex subset of a Hilbert
space the nearest point exists and is unique (Mathlib's `exists_norm_eq_iInf_of_complete_convex`
and `norm_eq_iInf_iff_real_inner_le_zero`), and
`P_K z = x ↔ x ∈ K ∧ ∀ y ∈ K, ⟪z - x, y - x⟫ ≤ 0`. Lean's `Real.sqrt` is `0`
on negative numbers; the radicand `1 - 2γα + γ²L²` of 2.1 is at least `(1 - γα)² ≥ 0` whenever
`K` has two points, since then `α ≤ L`.

A bilinear form is a continuous bilinear map `a : E →L[ℝ] E →L[ℝ] ℝ`, applied as `a u v`; the
bound `α ‖u‖ ‖u‖ ≤ a u u` with `α > 0` is Mathlib's `IsCoercive a` with an explicit constant.
A cone is a `PointedCone ℝ E`; its dual condition is written out (`⟪y, w⟫ ≥ 0` for `y ∈ K`)
rather than through Mathlib's `ProperCone.innerDual`, which needs completeness. For matrices,
`x ⬝ᵥ y` is the dot product, `M *ᵥ x` the matrix-vector product and `0 ≤ x` is coordinatewise.

For games, `ι` is a finite set of players and player `i` chooses `s i ∈ S i ⊆ E i`, with `E i` a
real Hilbert space; `u i` is player `i`'s payoff, which the player maximizes. Pure Nash
equilibria are Tau Ceti's `TauCeti.IsPureNashEquilibrium`, with real payoffs the notion of
KakutaniFixedPointAndContinuousGames §5.1. The
pseudogradient `g s` has `i`-th component the gradient (Mathlib's `gradient`) at `s i` of
`t ↦ u i (Function.update s i t)`. For weights `r : ι → ℝ` the payoffs are diagonally strictly
concave on the product `∏ S i` when `∑ i, r i ⟪g s i - g t i, t i - s i⟫ > 0` for distinct
profiles `s, t` of the product.

## Layer 1: Minty's lemma and the solution set

### 1.1 Minty's lemma

For a convex `K` and `F` monotone and hemicontinuous on `K`, the two solution sets agree,
`viSolutionSet K F = mintySolutionSet K F`: `viSolutionSet_eq_mintySolutionSet`. Source: [AN],
Lemma 1, for continuous `F` on a convex subset of `ℝ^m`; [L], Theorem 3.2, states the
hemicontinuous form in Banach spaces. The proof of [AN] uses continuity only along segments, so
it applies here.

Route. If `x` solves the inequality and `y ∈ K`, monotonicity gives
`⟪F y, y - x⟫ ≥ ⟪F x, y - x⟫ ≥ 0`. Conversely let `x` solve Minty's form and `y ∈ K`. For
`t ∈ (0, 1]` the point `x + t (y - x)` lies in `K`, so `t ⟪F (x + t (y - x)), y - x⟫ ≥ 0`; divide
by `t` and let `t → 0` using hemicontinuity with `w = y - x`.

**Checks.**

- `K = [0, 1] ⊆ ℝ`, `F x = -x` (not monotone): the solutions are `{0, 1}` and the Minty solutions
  are `{1}`; the solution set is not convex.
- `K = [0, 1]`, `F 0 = -1` and `F x = 1` for `x > 0` (monotone, not hemicontinuous): the Minty
  solutions are `{0}` and there is no solution.

*Needs:* nothing beyond the definitions.

### 1.2 The solution set is closed and convex

For a closed convex `K` and `F` monotone and hemicontinuous on `K`, the solution set is closed
and convex: `isClosed_viSolutionSet_and_convex`. (Proved here.)

Route. By 1.1 the solution set is the set of Minty solutions,
`K ∩ ⋂ y ∈ K, {x | ⟪F y, y - x⟫ ≥ 0}`, an intersection of a closed convex set with closed
half-spaces (or `E` when `F y = 0`).

**Checks.** The first Check of 1.1 shows that monotonicity cannot be dropped.

*Needs:* 1.1.

### 1.3 Uniqueness and Lipschitz dependence on the data

If `F` is strictly monotone on `K`, the inequality has at most one solution:
`subsingleton_viSolutionSet`. If `F` is strongly monotone on `K` with modulus `α`, and `x₁`,
`x₂` solve the inequalities of `F - f₁` and `F - f₂` on `K`, then `α ‖x₁ - x₂‖ ≤ ‖f₁ - f₂‖`:
`mul_norm_sub_le_of_mem_viSolutionSet`. (Proved here.)

Route. Test the inequality at `x₁` with `y = x₂` and the one at `x₂` with `y = x₁`, and add:
`⟪x₁ - x₂, F x₁ - F x₂⟫ ≤ ⟪x₁ - x₂, f₁ - f₂⟫`. With `f₁ = f₂` and `x₁ ≠ x₂` this contradicts strict
monotonicity. In general strong monotonicity and Cauchy–Schwarz give
`α ‖x₁ - x₂‖² ≤ ‖x₁ - x₂‖ ‖f₁ - f₂‖`; divide by `‖x₁ - x₂‖` when it is positive, and when it is
`0` the claim reads `0 ≤ ‖f₁ - f₂‖`.

**Checks.**

- `K = [0, ∞)`, `F x = 2 x` (modulus `2`): for `f₁ = 1` the solution is `1/2`, for `f₂ = -1` it
  is `0`, and `2 · 1/2 = 1 ≤ 2 = |f₁ - f₂|`.
- `F x = -x` on `[0, 1]` is not strictly monotone and has the two solutions `0` and `1`.

*Needs:* nothing beyond the definitions.

### Examples

- On `K = E` the inequality says `F x = 0` (test `y = x ± w`); for `F` the gradient of a convex
  differentiable function on a closed convex `K`, its solutions are the minimizers over `K`
  (VariationalMethods §2.1).

### Dependencies

ConvexAnalysisAndDuality §4.4 (`IsMonotoneSet`, copied); Mathlib `Set.graphOn`, `innerₗ`,
`real_inner_le_norm`.

## Layer 2: Hilbert spaces

Throughout, `E` is complete.

### 2.1 The projection method

Let `K` be nonempty, closed and convex, `F` strongly monotone on `K` with modulus `α` and
`L`-Lipschitz on `K`, and `0 < γ` with `γ L² < 2α`; these force `α > 0`, as `γ L² ≥ 0`. Put
`T x = P_K (x - γ F x)` and `q = √(1 - 2γα + γ²L²)`. Then `x` solves the inequality exactly when
`x ∈ K` and `T x = x`; `q < 1`; `‖T x - T y‖ ≤ q ‖x - y‖` for `x, y ∈ K`; there is exactly one
solution `x⋆`; and `‖Tⁿ x₀ - x⋆‖ ≤ qⁿ ‖x₀ - x⋆‖` for `x₀ ∈ K` and `n ≥ 0`: `projectionIteration`.
Source: [C], Theorem 2.2 and its proof, for `F` affine; the estimate uses only strong monotonicity
and the Lipschitz bound on differences, so it applies to nonlinear `F`. The fixed-point
characterization, the contraction at the step `α/L²` and unique solvability are also in the PaperLib
file named in Scope; the rate is not.

Route. By the characterization of `P_K` in Conventions with `z = x - γ F x`, `T x = x` with
`x ∈ K` says `⟪-γ F x, y - x⟫ ≤ 0` for `y ∈ K`, which is the inequality since `γ > 0`. `P_K` is
`1`-Lipschitz (FirstOrderOptimization §3.1, `convexProjection_firmlyNonexpansive`, with
Cauchy–Schwarz), so for `x, y ∈ K`
`‖T x - T y‖² ≤ ‖x - y - γ (F x - F y)‖² = ‖x - y‖² - 2γ ⟪x - y, F x - F y⟫ + γ² ‖F x - F y‖²`,
which is at most `(1 - 2γα + γ²L²) ‖x - y‖²`. If the radicand is negative this forces `x = y`
and both sides vanish. `q < 1` because `γ²L² < 2γα`. `T` maps `K` into `K` and `K` is complete,
so Mathlib's `ContractingWith.exists_fixedPoint'` gives a fixed point in `K`; uniqueness and the
rate follow from `‖Tⁿ x₀ - x⋆‖ = ‖T (Tⁿ⁻¹ x₀) - T x⋆‖` by induction.

**Checks.**

- `K = ℝ`, `F x = x` (`α = L = 1`): `T x = (1 - γ) x` and `q² = 1 - 2γ + γ² = (1 - γ)²`, so the
  factor `q = |1 - γ|` is attained; `γ L² < 2α` is `γ < 2`. At `γ = 1/2` and `γ = 3/2` both give
  `q² = 1/4`. At the excluded `γ = 2`, `T x = -x` and the iterates from `x₀ ≠ 0` do not
  converge.
- `K = [0, 1]²`, `F x = M x + q₀` with `M = [[2, 1], [-1, 2]]` and `q₀ = (-3, 1)`: the symmetric
  part of `M` is `2 I` and `Mᵀ M = 5 I`, so `α = 2`, `L = √5`, and `γ L² < 2α` is `γ < 4/5`;
  at `γ = 2/5`, `q² = 1 - 8/5 + 4/5 = 1/5`. The solution is `(1, 0)`: `F (1, 0) = (-1, 0)` and
  `⟪(-1, 0), y - (1, 0)⟫ = 1 - y₁ ≥ 0` on `K`.

*Needs:* FirstOrderOptimization §3.1 (`convexProjection_firmlyNonexpansive`).

### 2.2 The Lions–Stampacchia theorem

Let `K` be nonempty, closed and convex and `a` a bounded bilinear form with
`α ‖u‖ ‖u‖ ≤ a u u` for some `α > 0`. For every `ℓ ∈ E*` there is exactly one `u ∈ K` with
`ℓ (v - u) ≤ a u (v - u)` for all `v ∈ K` (in Lean `0 ≤ (a u - ℓ) (v - u)`), and solutions
`u₁`, `u₂` for `ℓ₁`, `ℓ₂` satisfy `α ‖u₁ - u₂‖ ≤ ‖ℓ₁ - ℓ₂‖`: `lionsStampacchia`. Source: [C],
Theorem 2.2 (existence and uniqueness); the Lipschitz bound is proved here.

Route. Let `A = InnerProductSpace.continuousLinearMapOfBilin a`, so `⟪A u, v⟫ = a u v`, and let
`f = (InnerProductSpace.toDual ℝ E).symm ℓ`, so `⟪f, v⟫ = ℓ v`. The problem is the variational
inequality of `F u = A u - f` on `K`. `F` is strongly monotone with modulus `α`, since
`⟪u - w, A u - A w⟫ = a (u - w) (u - w)`, and `‖A‖`-Lipschitz with `‖A‖ ≤ ‖a‖`. Apply 2.1 with
`L = ‖A‖` and `γ = α / (L² + 1)`, for which `γ L² < α < 2α`. For the bound apply 1.3 with
`f₁`, `f₂` the Riesz representatives of `ℓ₁`, `ℓ₂`; `toDual` is an isometry, so
`‖f₁ - f₂‖ = ‖ℓ₁ - ℓ₂‖`.

**Checks.**

- `E = ℝ²`, `a u v = ⟪A u, v⟫` with `A = [[2, 1], [-1, 1]]` (not symmetric; `uᵀ A u = 2u₁² + u₂²`,
  so `α = 1`), `K = {u | u₂ ≥ 1}`. For `ℓ = 0` the solution is `u = (-1/2, 1)`: `A u = (0, 3/2)` and
  `⟪A u, v - u⟫ = (3/2)(v₂ - 1) ≥ 0`. For `ℓ v = v₁` it is `u' = (0, 1)`: `A u' - (1, 0) = (0, 1)`.
  Then `‖u - u'‖ = 1/2 ≤ 1 = ‖ℓ - 0‖`.
- `K = E` gives Mathlib's Lax–Milgram theorem (`IsCoercive.continuousLinearEquivOfBilin`).

*Needs:* 1.3, 2.1.

### Examples

- For `a` symmetric the solution of 2.2 minimizes `v ↦ a v v / 2 - ℓ v` over `K`
  (VariationalMethods §2.1 for the convex energy). The obstacle problem of
  EigenvalueApproximationAndAdaptiveFiniteElements §7.1 is the case of the Dirichlet form on a
  convex set of functions above an obstacle.

### Dependencies

FirstOrderOptimization §3.1 (`convexProjection`, copied, and
`convexProjection_firmlyNonexpansive`); Mathlib `exists_norm_eq_iInf_of_complete_convex`,
`norm_eq_iInf_iff_real_inner_le_zero`, `ContractingWith.exists_fixedPoint'`,
`InnerProductSpace.continuousLinearMapOfBilin`, `InnerProductSpace.toDual`.

## Layer 3: existence

`E` is again any real inner product space; 3.2 and 3.3 assume it complete.

### 3.1 Existence under a compact sublevel condition

Let `K` be closed and convex and `F` continuous on `K`. If some `x₀ ∈ K` makes
`{y ∈ K | ⟪F y, y - x₀⟫ ≤ 0}` compact, the inequality has a solution:
`nonempty_viSolutionSet_of_isCompact_sublevel`. For compact `K` the set is a closed subset of
`K`, which is the Hartman–Stampacchia theorem ([G], Theorem 2.1, for compact convex subsets of
`ℝ^N`, with a proof through Brouwer's theorem in Remark 4.1). (Proved here.)

Route. For `y ∈ K` let `G y = {x ∈ K | ⟪F x, y - x⟫ ≥ 0}`. Each `G y` is closed, as the preimage
of a closed set under a function continuous on the closed set `K`
(`ContinuousOn.preimage_isClosed_of_isClosed`), and `G x₀` is the given compact set. KKM
covering: if `x` is a convex combination `∑ λⱼ yⱼ` of finitely many points of `K` and `x` lay in
no `G yⱼ`, then `x ∈ K` and `⟪F x, yⱼ - x⟫ < 0` for each `j`, and the convex combination gives
`⟪F x, x - x⟫ < 0`, which is false. Fan's lemma (KakutaniFixedPointAndContinuousGames §4.2,
`fan_kkm`, with `X = K`) gives a point in every `G y`; it lies in `K` and solves the inequality.

**Checks.**

- `K = ℝ`, `F ≡ 1`: no solution; for every `x₀` the set is `(-∞, x₀]`, not compact.
- The second Check of 1.1 is monotone and not continuous, and has no solution on the compact
  `[0, 1]`.

*Needs:* KakutaniFixedPointAndContinuousGames §4.2 (`fan_kkm`).

### 3.2 Monotone operators on bounded sets

Let `E` be complete, `K` nonempty, bounded, closed and convex, and `F` monotone and
hemicontinuous on `K`. Then the inequality has a solution: `nonempty_viSolutionSet_of_isBounded`.
(Proved here.)

Route. Step 1: for a finite `t ⊆ K` some `x ∈ K` has `⟪F y, y - x⟫ ≥ 0` for all `y ∈ t`. For
empty `t` take any point of `K`. Otherwise let `X` be the convex hull of `t`, compact
(`Set.Finite.isCompact_convexHull`) and contained in `K` (`convexHull_min`), and for `y ∈ X` let
`G y = {x ∈ X | ⟪F y, y - x⟫ ≥ 0}`, a closed subset of `X`, hence compact. KKM covering: if
`x = ∑ λⱼ yⱼ` is a convex combination of points `yⱼ` of `X` and `x` lay in no `G yⱼ`, then
`x ∈ K` and monotonicity gives `⟪F x, yⱼ - x⟫ ≤ ⟪F yⱼ, yⱼ - x⟫ < 0` for each `j`, and the
convex combination gives `⟪F x, x - x⟫ < 0`, which is false. Fan's lemma
(KakutaniFixedPointAndContinuousGames §4.2, `fan_kkm`) gives a point of `X` in every `G y`.

Step 2. An inner product space is uniformly convex (`InnerProductSpace.toUniformConvexSpace`), so
the complete `E` is reflexive (`TauCeti.surjective_inclusionInDoubleDual_of_uniformConvexSpace`)
and the image of `K` in the weak topology is compact
(`TauCeti.isCompact_toWeakSpace_of_isClosed_of_convex_of_isBounded`). For `y ∈ K` the set
`H y = {x | ⟪F y, y - x⟫ ≥ 0}` is closed and convex, so its image in the weak topology is closed
(`Convex.toWeakSpace_closure`). By step 1, `K` meets every finite intersection of the `H y`, so
`IsCompact.inter_iInter_nonempty` gives a point of `K` in every `H y`. It is a Minty solution,
and by 1.1 it solves the inequality.

**Checks.**

- Completeness is needed. Let `E` be the space of finitely supported real sequences with
  `⟪x, y⟫ = ∑ xᵢ yᵢ`, `φ x = ∑ 2⁻ⁱ⁻¹ xᵢ` (so `|φ x| ≤ ‖x‖`), `K = {x | φ x = 1, ‖x‖ ≤ 2}`,
  which is nonempty, bounded, closed and convex, and `F x = x`. A solution `x` has
  `‖x‖² ≤ ⟪x, z⟫` for `z = (4/3) (e₀ + e₁) ∈ K`, so `‖x‖ ≤ ‖z‖ = 4√2/3 < 2`. Then
  `y = x ± s v` with `v = 2⁻ʲ⁻¹ eᵢ - 2⁻ⁱ⁻¹ eⱼ` lies in `K` for small `s > 0`, so `⟪x, v⟫ = 0`
  and `2ⁱ⁺¹ xᵢ` does not depend on `i`; a finitely supported `x` then vanishes, against
  `φ x = 1`. `F` is continuous and strongly monotone with modulus `1`.
- `K = ℝ`, `F ≡ 1` (unbounded `K`): no solution. The second Check of 1.1 (`F` not
  hemicontinuous on the bounded `[0, 1]`): no solution.

*Needs:* 1.1; KakutaniFixedPointAndContinuousGames §4.2 (`fan_kkm`); Tau Ceti
`TauCeti.surjective_inclusionInDoubleDual_of_uniformConvexSpace`,
`TauCeti.isCompact_toWeakSpace_of_isClosed_of_convex_of_isBounded`.

### 3.3 Strongly monotone operators

Let `E` be complete, `K` nonempty, closed and convex, and `F` hemicontinuous and strongly
monotone on `K` with modulus `α > 0`. Then the inequality has exactly one solution:
`existsUnique_mem_viSolutionSet_of_stronglyMonotone`. (Proved here.) No Lipschitz bound is
assumed, so this is not a case of 2.1. A finite-dimensional space is complete
(`FiniteDimensional.completeSpace`) and an operator continuous on a convex `K` is hemicontinuous on
it, so every continuous operator strongly monotone with modulus `α > 0` on a nonempty closed
convex subset of a finite-dimensional space is a case.

Route. Fix `x₀ ∈ K` and `R > ‖F x₀‖ / α`, and let `K_R = K ∩ closedBall x₀ R`, which is
nonempty, bounded, closed and convex. `F` is monotone and hemicontinuous on `K_R`, so 3.2 gives a
solution `x` of the inequality on `K_R`. Its test at `y = x₀` gives `⟪F x, x - x₀⟫ ≤ 0`, so
`α ‖x - x₀‖² ≤ ⟪x - x₀, F x - F x₀⟫ ≤ -⟪F x₀, x - x₀⟫ ≤ ‖F x₀‖ ‖x - x₀‖` and
`‖x - x₀‖ ≤ ‖F x₀‖ / α < R`. For `y ∈ K` and `t ∈ (0, 1]` with
`t ‖y - x‖ ≤ R - ‖x - x₀‖`, the point `x + t (y - x)` lies in `K_R`, so `t ⟪F x, y - x⟫ ≥ 0`;
hence `x` solves the inequality on `K`. Uniqueness is 1.3: modulus `α > 0` makes `F` strictly
monotone.

**Checks.**

- `α = 0` fails: `F ≡ 1` on `ℝ` is monotone and has no solution.
- `K = [0, ∞)`, `F x = 2 x - 1`: the unique solution is `1/2`.
- `K = ℝ`, `F x = x³ + x - 2` (modulus `1`, not Lipschitz on `ℝ`): the unique solution is `1`.
- Completeness is needed: the first Check of 3.2 has no solution.

*Needs:* 1.3, 3.2.

### Examples

- `K = [0, 1]` and `F x = -x`: 3.1 applies; the solutions are `0` and `1`; there is no
  uniqueness without monotonicity.

### Dependencies

KakutaniFixedPointAndContinuousGames §4.2 (`fan_kkm`); Tau Ceti
`TauCeti.surjective_inclusionInDoubleDual_of_uniformConvexSpace`,
`TauCeti.isCompact_toWeakSpace_of_isClosed_of_convex_of_isBounded`; Mathlib
`ContinuousOn.preimage_isClosed_of_isClosed`, `Set.Finite.isCompact_convexHull`, `convexHull_min`,
`InnerProductSpace.toUniformConvexSpace`, `Convex.toWeakSpace_closure`,
`IsCompact.inter_iInter_nonempty`, `FiniteDimensional.completeSpace`.

## Layer 4: complementarity

### 4.1 Variational inequalities on cones

For a pointed convex cone `K` and any `F`, `x` solves the inequality exactly when `x ∈ K`,
`⟪y, F x⟫ ≥ 0` for all `y ∈ K`, and `⟪F x, x⟫ = 0`: `mem_viSolutionSet_iff_complementarity`.
(Proved here.)

Route. Testing `y = 0` and `y = 2x` gives `⟪F x, x⟫ ≤ 0` and `≥ 0`; testing `y = x + z` with
`z ∈ K` gives `⟪F x, z⟫ ≥ 0`. Conversely `⟪F x, y - x⟫ = ⟪F x, y⟫ - ⟪F x, x⟫ ≥ 0`.

**Checks.** For `K = [0, ∞)` and `F x = x - c` the solution is `max(0, c)`: if `c > 0`,
`F c = 0`; if `c ≤ 0`, `x = 0` and `F 0 = -c ≥ 0`.

*Needs:* nothing beyond the definitions.

### 4.2 Linear complementarity with a positive definite matrix

If `xᵀ M x > 0` for every `x ≠ 0` (`M` need not be symmetric), then for every `q` there is
exactly one `x` with `0 ≤ x`, `0 ≤ M x + q` and `xᵀ (M x + q) = 0`:
`existsUnique_linearComplementarity`. (Proved here.)

Route. Transport to `EuclideanSpace ℝ ι`, where `⟪x, y⟫ = x ⬝ᵥ y`. The map `x ↦ xᵀ M x` is
continuous and positive on the unit sphere, which is compact, so it has a minimum `α > 0` there
(`IsCompact.exists_isMinOn`; for empty `ι` take `α = 1`); by homogeneity `F x = M x + q` is
strongly monotone with modulus `α`. The orthant `{x | 0 ≤ x}` is a pointed convex cone, closed
and nonempty, and `0 ≤ w` exactly when `⟪y, w⟫ ≥ 0` for all `0 ≤ y` (test the basis vectors).
`EuclideanSpace ℝ ι` is complete and the continuous `F` is hemicontinuous on the orthant, so 3.3
gives exactly one solution of the inequality, and 4.1 identifies the solutions with those of the
complementarity problem.

**Checks.**

- `1 × 1`, `M = (2)`: `q = -3` gives `x = 3/2`; `q = 3` gives `x = 0`.
- `M = [[1, 2], [-2, 1]]` (`xᵀ M x = ‖x‖²`): `q = (-1, -1)` gives `x = (0, 1)`, `M x + q = (1, 0)`;
  `q = (-1, 3)` gives `x = (1, 0)`, `M x + q = (0, 1)`.
- Without the hypothesis: `M = [[1, 1], [1, 1]]`, `q = (-1, -1)` is solved by every `x ≥ 0`
  with `x₁ + x₂ = 1`, for which `M x + q = 0`, among them `(1, 0)` and `(0, 1)`; here
  `xᵀ M x = 0` at `x = (1, -1)`. `M = 0`, `q = 0` is solved by every `x ≥ 0`.

*Needs:* 3.3, 4.1.

### Examples

- For symmetric `M` the hypothesis says that `M` is positive definite, and the solution of 4.2
  minimizes `x ↦ xᵀ M x / 2 + qᵀ x` over `x ≥ 0`, whose gradient `M x + q` is the operator of
  the inequality (VariationalMethods §2.1).

### Dependencies

Mathlib `PointedCone`, `EuclideanSpace.inner_eq_star_dotProduct`, `IsCompact.exists_isMinOn`.

## Layer 5: concave games

`E i` are real Hilbert spaces and the strategy sets are `S i ⊆ E i`.

### 5.1 Equilibria as solutions of a variational inequality

Let each player's payoff be concave on `S i` and differentiable at `s i` as a function of the
player's own strategy, the others fixed at `s`, and let `r i > 0`. Then `s` is a pure Nash
equilibrium exactly when `s ∈ ∏ S i` and `∑ i, r i ⟪g s i, t i - s i⟫ ≤ 0` for all `t ∈ ∏ S i`:
`isPureNashEquilibrium_iff`. Concavity on `S i` includes the convexity of `S i` (Mathlib's
`ConcaveOn`). (Proved here; [O], slides 6–7, characterizes equilibria through the players'
concave maximization problems, with first-order conditions in Karush–Kuhn–Tucker form.)

Route. Write `φᵢ t = u i (Function.update s i t)`. If `s` is an equilibrium, `φᵢ` is maximized
over the convex `S i` at `s i`, so `⟪g s i, t i - s i⟫ ≤ 0` for `t i ∈ S i`
(`IsLocalMaxOn.hasFDerivWithinAt_nonpos` with `mem_posTangentConeAt_of_segment_subset`); multiply
by `r i ≥ 0` and add. Conversely, for a player `i` and `t i ∈ S i` test the sum at
`Function.update s i (t i)`: only term `i` survives, so `⟪g s i, t i - s i⟫ ≤ 0` since `r i > 0`.
Concavity of `φᵢ` on `S i` gives, for `τ ∈ (0, 1]`,
`(φᵢ (s i + τ (t i - s i)) - φᵢ (s i)) / τ ≥ φᵢ (t i) - φᵢ (s i)`; as `τ → 0⁺` the left side
tends to `⟪g s i, t i - s i⟫` by differentiability at `s i` (`HasFDerivAt.comp_hasDerivAt`), so
`φᵢ (t i) ≤ φᵢ (s i) + ⟪g s i, t i - s i⟫ ≤ φᵢ (s i)`.

**Checks.**

- One player, `S = [0, 1]`, `u x = -(x - 2)²`: the equilibrium is `1`, `g 1 = 2`, and
  `2 (t - 1) ≤ 0` on `[0, 1]`.
- Convexity is needed: on `S = {0, 1}` with `u x = -(x - 4/5)²`, `1` is an equilibrium
  (`-1/25 > -16/25`) but `g 1 (0 - 1) = (-2/5)(-1) = 2/5 > 0`.

*Needs:* nothing beyond the definitions.

### 5.2 Rosen's uniqueness theorem

Let the `E i` be finite-dimensional and the `S i` nonempty and compact, the payoffs continuous
on `∏ S i`, concave on `S i` and differentiable in the player's own strategy at every profile of
`∏ S i`, and diagonally strictly concave for weights `r ≥ 0`. Then there is exactly one pure Nash
equilibrium: `existsUnique_isPureNashEquilibrium`. Source: [O], slides 8–11 (Rosen's theorem,
with `r = 1` and strategy sets `{h i ≥ 0}` for concave `h i` with a Slater point);
here the weights are any `r ≥ 0` and the proof uses the first-order inequality in place of
Karush–Kuhn–Tucker multipliers.

Route. Existence: concave functions are quasiconcave (`ConcaveOn.quasiconcaveOn`), so
KakutaniFixedPointAndContinuousGames §5.2 (`exists_isPureNashEquilibrium`) applies. Uniqueness:
if `s ≠ t` are equilibria, the first half of the route of 5.1 gives `⟪g s i, t i - s i⟫ ≤ 0` and
`⟪g t i, s i - t i⟫ ≤ 0` for every `i`; multiply by `r i ≥ 0` and add, to get
`∑ i, r i ⟪g s i - g t i, t i - s i⟫ ≤ 0`, against diagonal strict concavity.

**Checks.** Two players on `[-1, 1]`, `u₁ x = -x₁²/2 + c x₁ x₂`, `u₂ x = -x₂²/2 + c x₁ x₂`, so
`g x = (-x₁ + c x₂, -x₂ + c x₁)`. With `r = (1, 1)`,
`⟪g s - g t, t - s⟫ = d₁² + d₂² - 2c d₁ d₂` for `d = t - s`, positive for `d ≠ 0` exactly when
`|c| < 1`. At `c = 1/2` the only equilibrium is `(0, 0)`. At `c = 1` every `(a, a)` with
`a ∈ [-1, 1]` is an equilibrium, and the form vanishes at `d = (1, 1)`. At `c = 2` the
equilibria are `(-1, -1)`, `(0, 0)` and `(1, 1)`.

*Needs:* 5.1 (its first half); KakutaniFixedPointAndContinuousGames §5.2
(`exists_isPureNashEquilibrium`).

### 5.3 Rosen's sufficient condition

Let each `S i` be convex and let the pseudogradient `g`, as a map `(∀ i, E i) → (∀ i, E i)`, have
derivative `G' s` at every `s ∈ ∏ S i`. If `∑ i, r i ⟪(G' s d) i, d i⟫ < 0` for all such `s` and
all `d ≠ 0`, the payoffs are diagonally strictly concave with weights `r`:
`isDiagonallyStrictlyConcaveOn_of_hasFDerivAt`. Source: [O], slides 12–14 (`r = 1`, the
symmetric part of the Jacobian negative definite, with proof through an integral along the
segment); the weights are carried along.

Route. For distinct `s, t ∈ ∏ S i` put `d = t - s` and `ψ τ = ∑ i, r i ⟪g (s + τ d) i, d i⟫`; the
points `s + τ d`, `τ ∈ [0, 1]`, lie in the convex `∏ S i`. By the chain rule
(`HasFDerivAt.comp_hasDerivAt`) `ψ' τ = ∑ i, r i ⟪(G' (s + τ d) d) i, d i⟫`, which is negative, so
`ψ` is strictly decreasing on `[0, 1]` (`strictAntiOn_of_deriv_neg`) and
`ψ 0 - ψ 1 = ∑ i, r i ⟪g s i - g t i, t i - s i⟫ > 0`.

**Checks.** For the game of 5.2, `G' = [[-1, c], [c, -1]]` at every point and
`dᵀ G' d = -d₁² - d₂² + 2c d₁ d₂`, negative for all `d ≠ 0` exactly when `|c| < 1`.

*Needs:* nothing beyond the definitions.

### Examples

- In the game of the Check of 5.2 with `|c| < 1`, 5.3 gives diagonal strict concavity and 5.2
  the unique equilibrium `(0, 0)`; for `c = 1/2` the best responses `x₁ = x₂ / 2` and
  `x₂ = x₁ / 2` meet only there.

### Dependencies

KakutaniFixedPointAndContinuousGames §5.2 (`exists_isPureNashEquilibrium`); Tau Ceti
`TauCeti.IsPureNashEquilibrium`; Mathlib `gradient`, `ConcaveOn.quasiconcaveOn`,
`IsLocalMaxOn.hasFDerivWithinAt_nonpos`, `mem_posTangentConeAt_of_segment_subset`,
`HasFDerivAt.comp_hasDerivAt`, `strictAntiOn_of_deriv_neg`.

## Scope and ownership

Owned here: Minty's lemma and the closedness and convexity of the solution set (1.1, 1.2),
uniqueness and the Lipschitz dependence on data (1.3), the projection method (2.1), the
Lions–Stampacchia theorem (2.2), existence under a compact sublevel condition (3.1), for monotone
hemicontinuous operators on bounded sets of a Hilbert space (3.2) and, with uniqueness, for
strongly monotone ones (3.3), complementarity on cones and positive definite linear
complementarity (4.1, 4.2), and Rosen's theorems on concave games (5.1–5.3).

The projection onto a closed convex set and its firm nonexpansiveness are
FirstOrderOptimization §3.1's; its characterization of the projection by an inequality is a
README item there and is proved inline in Conventions from Mathlib. The normal cone and the
optimality condition `-∇f(x) ∈ N_K(x)` for convex minimization are ConvexAnalysisAndDuality
§§3.7–3.8 and VariationalMethods §2.1, which also has minimizers of convex differentiable
energies as solutions of variational inequalities (a README item); they are not restated.
Maximal monotone operators, Minty's surjectivity theorem and resolvents are
DescentSplittingAndPathFollowingMethods Layer 5. Fan's lemma, Ky Fan's minimax inequality and the
existence of pure Nash equilibria are KakutaniFixedPointAndContinuousGames §§4.2, 4.3, 5.2. The
Wardrop equilibrium as a variational inequality is PotentialGamesAndPriceOfAnarchy §5.1, the
obstacle problem and Falk's estimate are EigenvalueApproximationAndAdaptiveFiniteElements §7.1,
and Mathlib has the Lax–Milgram theorem (the case `K = E` of 2.2). Robinson's implicit function
theorem for variational inequalities is on VariationalAnalysisAndMetricRegularity's list of
topics beyond that roadmap.

The Hartman–Stampacchia theorem for compact `K` is not a separate target: it is the compact case
of 3.1, and also follows in three steps from Ky Fan's minimax inequality
(KakutaniFixedPointAndContinuousGames §4.3) with `f x y = ⟪F y, y - x⟫`.

Not treated: equilibria of games with coupled constraints and Rosen's normalized equilibria;
the existence theorem for P-matrix linear complementarity problems; quasi-variational
inequalities; variational inequalities in reflexive Banach spaces and pseudomonotone operators;
error bounds and sensitivity of solutions.

**Prior formalization.** This roadmap restates for Tau Ceti results that the PaperLib library of
google-deepmind's `formal-papers` repository (commit `91adefe6461210c45db016e24d90cbff62062886`,
Apache-2.0) has in Lean; no declaration was copied from it. In
`PaperLib/Optimization/GameTheory/VariationalInequality.lean`: Minty's lemma for continuous
monotone operators (`isVariationalInequalitySol_iff_minty`, 1.1), the projection fixed-point
characterization (`isVariationalInequalitySol_iff_hilbertProjection_eq`), the contraction
estimate at `γ = α/L²` (`norm_hilbertProjection_sub_smul_le`) and unique solvability
(`existsUnique_isVariationalInequalitySol_of_stronglyMonotone`) (2.1, without the rate),
existence on compact convex sets in finite dimension
(`exists_isVariationalInequalitySol_of_compact_convex`, the compact case of 3.1 in finite
dimension) and uniqueness under strict monotonicity
(`eq_of_isVariationalInequalitySol_of_isStrictlyMonotoneOperatorOn`, 1.3). In
`PaperLib/Optimization/GameTheory/CoerciveInequality.lean`: an a priori bound
`‖x - u₀‖ ≤ ‖F u₀‖ / α` for solutions of strongly monotone problems
(`norm_sub_le_div_of_isVariationalInequalitySol_of_stronglyMonotone`, the bound used in the route
of 3.3) and unique solvability of continuous strongly monotone problems in finite dimension
(`existsUnique_isVariationalInequalitySol_of_continuousOn_stronglyMonotone`, the
finite-dimensional case of 3.3). In `PaperLib/Analysis/Variational/BrowderMinty.lean`, for
operators `A : E → StrongDual ℝ E` on reflexive spaces: existence for hemicontinuous monotone `A`
on bounded closed convex sets (`exists_isDualVariationalInequalitySol_of_isBounded`, which gives
3.2 through the Riesz map) and unique solvability under strict monotonicity and coercivity
(`existsUnique_isDualVariationalInequalitySol_of_isDualCoerciveOn`, which with
`IsStronglyMonotoneDualOn.isDualCoerciveOn` gives 3.3). In
`PaperLib/Analysis/Variational/BilinearVariationalInequality.lean`: the Lions–Stampacchia theorem
(`existsUnique_isBilinVISolution_of_isCoercive`, `norm_sub_le_of_isBilinVISolution`, 2.2). In
`PaperLib/Optimization/Complementarity/Basic.lean`: the nonlinear complementarity problem as a
variational inequality on the orthant (`isNCPSolution_iff_isVariationalInequalitySol`, the
orthant case of 4.1) and uniqueness for P-matrices (`eq_of_isLCPSolution_of_isPMatrix`); in
`PaperLib/Optimization/Complementarity/PositivelyBounded.lean`, existence and uniqueness for
P-matrices (`IsPMatrix.existsUnique_isLCPSolution`), which gives 4.2 since a matrix with
`xᵀ M x > 0` for `x ≠ 0` is a P-matrix. In `PaperLib/Optimization/GameTheory/ConcaveGame.lean`:
equilibria as solutions of the pseudogradient inequality
(`isNashEquilibriumOn_iff_isVariationalInequalitySol_pseudogradient`, 5.1) and Rosen's uniqueness
theorem (`existsUnique_isNashEquilibriumOn_of_isDiagonallyStrictlyConcaveOn`, 5.2, assuming the
weighted pseudogradient continuous). Rosen's sufficient condition (5.3) was not found there;
`PaperLib/Optimization/GameTheory/StrongEquilibrium.lean` has Goodman's different sufficient
condition for one-dimensional strategy sets. The defining condition of `viSolutionSet`
is the standard one and coincides with PaperLib's `IsVariationalInequalitySol`; the name
`IsDiagonallyStrictlyConcaveOn` is also PaperLib's, with other arguments.

Other Lean developments. Harald Schilly's `math-convex-analysis` (commit `9b561c99`, Apache-2.0),
in `ConvexAnalysis/VariationalInequality.lean`, proves Minty's lemma for hemicontinuity along
`y - x` (`isVISolution_iff_isMintySolution`, 1.1), closedness and convexity of the solution set
(`isClosed_setOf_isVISolution`, `convex_setOf_isVISolution`, 1.2), uniqueness under strict
monotonicity (`subsingleton_setOf_isVISolution`, 1.3), Hartman–Stampacchia on compact convex
sets of any real inner product space (`exists_isVISolution_of_isCompact`, the compact case of
3.1), existence in finite dimension when `{x ∈ K | ⟪F x, x - x₀⟫ < 0}` is bounded
(`exists_isVISolution_of_continuousOn_of_coercive`), unique solvability for strongly monotone
hemicontinuous operators on closed convex sets of a Hilbert space
(`existsUnique_isVISolution_of_stronglyMonotoneOn`, which contains 3.3) and Stampacchia's
theorem (`existsUnique_le_of_isCoercive`, 2.2 without the bound); its `IsVISolution` and
`IsMintySolution` are our two solution sets written as predicates. Bridgekat's `numlib-auto`
(commit `87ffbfaf`, Apache-2.0), in `Numlib/Analysis/Variational/Inequality/`, proves Minty's
lemma (`IsVariationalInequalitySolution.iff_minty`, `Basic.lean`), unique solvability for
strongly monotone operators Lipschitz on `K` through the projection contraction
(`existsUnique_isVariationalInequalitySolution_on`, `Basic.lean`; 2.1 without the rate),
Lions–Stampacchia (`existsUnique_isVariationalInequalitySolution_of_isCoercive`, `Basic.lean`),
the stability bound (`IsVariationalInequalitySolution.norm_sub_le`, `Basic.lean`), the cone form
(`IsVariationalInequalitySolution.iff_of_isCone`, `Basic.lean`), closedness of the solution set
for continuous `F` (`isClosed_setOf_isVariationalInequalitySolution_zero_zero`, `Standard.lean`)
and its convexity for continuous pseudomonotone `F`
(`convex_setOf_isVariationalInequalitySolution_of_pseudoMonotone`, `Dual.lean`), uniqueness under
strict monotonicity (`subsingleton_setOf_isVariationalInequalitySolution_of_strictlyMonotoneOn`,
`Monotonicity.lean`), compact existence (`compact_nonempty_setOf_isVariationalInequalitySolution`,
`Existence.lean`), existence in finite dimension under a bounded sublevel condition
(`compact_nonempty_setOf_isVariationalInequalitySolution_of_isBounded_radial_nonpos`,
`Coercivity.lean`, 3.1 in finite dimension), unique solvability for continuous power-monotone
operators in finite dimension (`existsUnique_isVariationalInequalitySolution_of_isPowerMonotoneOn`,
`PowerMonotonicity.lean`, which contains the finite-dimensional case of 3.3), the P-matrix
characterization of unique solvability of linear complementarity problems
(`hasPositivePrincipalMinors_iff_existsUnique_linear`, `Complementarity/PMatrixSolvability.lean`,
which gives 4.2) and equilibria as solutions (`isEquilibrium_iff_isVariationalInequalitySolution`,
`NashEquilibrium.lean`); its
`IsStrictlyMonotoneOn` and `IsStronglyMonotoneOnWith` share our names, with other arguments.
facebookresearch's `atlas-lean` (commit `9b10bd32`), in
`MathlibExt/Analysis/InnerProductSpace/Stampacchia.lean`, has Stampacchia's theorem for a
coercive bilinear form (`exists_unique_stampacchia_bilinear`, 2.2 without the bound).
bjbraams's `lean-CKMA` (commit `830a6508`, Apache-2.0) proves existence for hemicontinuous
monotone maps on bounded closed convex sets of reflexive spaces
(`exists_solution_variationalInequality`, `CKMA/Analysis/Nonlinear/Monotone/Variational.lean`,
which gives 3.2), with Minty's lemma as a private lemma there. No declaration was copied from
any of them.

**Relation to PaperLib.** Solutions form the set `viSolutionSet K F`, where PaperLib has the
predicate `IsVariationalInequalitySol K F x`, and the Lions–Stampacchia inequality is written with
the functional `a u - ℓ`. Monotonicity here is ConvexAnalysisAndDuality's monotone-set notion on the
graph of `F` over `K`, so that it agrees with the monotone sets of that roadmap and of
DescentSplittingAndPathFollowingMethods; PaperLib has its own `IsMonotoneOperatorOn`. Minty's lemma
assumes hemicontinuity where PaperLib's inner-product file assumes `ContinuousOn`; 3.2 and 3.3 are
stated for operators `E → E` on a Hilbert space, where PaperLib's `BrowderMinty.lean` has operators
`E → StrongDual ℝ E` on reflexive spaces. The projection is the total function `convexProjection` of
FirstOrderOptimization; PaperLib's `hilbertProjection` takes the nonemptiness, completeness and
convexity proofs as arguments. Lipschitz bounds are Mathlib's `LipschitzOnWith` with `L : ℝ≥0`, and
2.1 allows every step `γ` with `γ L² < 2α` instead of the single step `α/L²`. Strategy profiles are
plain dependent functions `∀ i, E i`, as in KakutaniFixedPointAndContinuousGames, with the weights
written into the sum; PaperLib works on `PiLp 2 E` and folds the weights into a weighted
pseudogradient. The bilinear form is a bare continuous bilinear map with an explicit coercivity
constant, not a packaged structure.

## Exact supplier contracts

Pins: Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`, Tau Ceti
`f98bd9c3c208db35fc8f57a4d28b8c152fb83008`.

### From Mathlib

- `exists_norm_eq_iInf_of_complete_convex`, `norm_eq_iInf_iff_real_inner_le_zero`
  (`Mathlib/Analysis/InnerProductSpace/Projection/Minimal.lean`): nearest points in complete
  convex sets and their characterization (Conventions, 2.1).
- `ContractingWith.exists_fixedPoint'` (`Mathlib/Topology/MetricSpace/Contracting.lean`): a
  contraction of a complete set has a fixed point there, with the iteration bound (2.1).
- `InnerProductSpace.continuousLinearMapOfBilin`, `continuousLinearMapOfBilin_apply`,
  `InnerProductSpace.toDual` (`Mathlib/Analysis/InnerProductSpace/Dual.lean`) (2.2);
  `IsCoercive.continuousLinearEquivOfBilin`
  (`Mathlib/Analysis/InnerProductSpace/LaxMilgram.lean`) (2.2, Check).
- `ContinuousOn.preimage_isClosed_of_isClosed` (3.1), `IsCompact.exists_isMinOn` (4.2).
- `Set.Finite.isCompact_convexHull`, `convexHull_min`, `IsCompact.inter_iInter_nonempty`
  (`Mathlib/Topology/Compactness/Compact.lean`), `InnerProductSpace.toUniformConvexSpace`
  (`Mathlib/Analysis/InnerProductSpace/Convex.lean`), `Convex.toWeakSpace_closure`
  (`Mathlib/Analysis/LocallyConvex/WeakSpace.lean`) (3.2); `FiniteDimensional.completeSpace` (3.3).
- `PointedCone`, `EuclideanSpace.inner_eq_star_dotProduct`, `Matrix.mulVec`,
  `dotProduct` (4.1, 4.2).
- `gradient`, `ConcaveOn.quasiconcaveOn`, `IsLocalMaxOn.hasFDerivWithinAt_nonpos`,
  `mem_posTangentConeAt_of_segment_subset`, `HasFDerivAt.comp_hasDerivAt`,
  `strictAntiOn_of_deriv_neg` (5.1–5.3); `Set.graphOn`, `innerₗ`, `LipschitzOnWith`.

### From Tau Ceti

- `TauCeti.surjective_inclusionInDoubleDual_of_uniformConvexSpace`
  (`TauCeti/Analysis/Convex/Uniform/Basic.lean`): a complete uniformly convex normed space is
  reflexive (3.2).
- `TauCeti.isCompact_toWeakSpace_of_isClosed_of_convex_of_isBounded`
  (`TauCeti/Analysis/Normed/Module/Dual/Reflexive/WeakCompact.lean`): in a reflexive space a
  closed, convex, bounded set is compact in the weak topology (3.2).
- `TauCeti.IsPureNashEquilibrium` (`TauCeti/GameTheory/PureNash.lean`): `s` lies in the product
  of the strategy sets and no unilateral deviation within `S i` raises `u i` (5.1, 5.2).

### From TauCetiRoadmap.FirstOrderOptimization

- §3.1 `convexProjection` (copied verbatim).
- §3.1 `convexProjection_firmlyNonexpansive`: for `C` nonempty, closed and convex in a Hilbert
  space, `‖P x - P y‖² ≤ ⟪P x - P y, x - y⟫` with `P = convexProjection C` (2.1).

### From TauCetiRoadmap.ConvexAnalysisAndDuality

- §4.4 `IsMonotoneSet` (copied verbatim).

### From TauCetiRoadmap.KakutaniFixedPointAndContinuousGames

- §4.2 `fan_kkm`: in a real normed space, if `F x` is closed for `x ∈ X`, some `F x` with
  `x ∈ X` is compact, and the convex hull of every finite `t ⊆ X` is covered by the `F x` with
  `x ∈ t`, then `⋂ x ∈ X, F x` is nonempty (3.1).
- §5.2 `exists_isPureNashEquilibrium`: finite-dimensional spaces, nonempty compact convex `S i`,
  payoffs continuous on `∏ S i` and quasiconcave in the player's own strategy at every profile of
  `∏ S i`; then a pure Nash equilibrium exists (5.2).

## References

- [C] M. Choulli, *Boundary value problems for elliptic partial differential equations*,
  arXiv:1912.05497v2, §2.1, Theorems 2.1 and 2.2, https://arxiv.org/abs/1912.05497v2.
- [AN] S. Arefizadeh and A. Nedić, *On non-monotone variational inequalities*,
  arXiv:2510.02724v1, Lemma 1, https://arxiv.org/abs/2510.02724v1.
- [L] S. László, *Existence of solutions of inverted variational inequalities*,
  arXiv:1311.0497v1, Theorem 3.2, https://arxiv.org/abs/1311.0497v1.
- [G] P. Gourdel, C. Le Van, N.-S. Pham and C. Tran Viet, *Hartman–Stampacchia theorems,
  Gale–Nikaidô–Debreu lemma, and Brouwer and Kakutani fixed-point theorems*,
  arXiv:2604.05603v1, Theorem 2.1 and Remark 4.1, https://arxiv.org/abs/2604.05603v1.
- [O] A. Ozdaglar, *Game Theory with Engineering Applications*, MIT 6.254, Spring 2010,
  Lecture 7, slides 3–14, lecture notes at
  https://ocw.mit.edu/courses/6-254-game-theory-with-engineering-applications-spring-2010/.
- J. B. Rosen, *Existence and uniqueness of equilibrium points for concave n-person games*,
  Econometrica 33 (1965), 520–534: the original paper of 5.2 and 5.3.
- D. Kinderlehrer and G. Stampacchia, *An Introduction to Variational Inequalities and Their
  Applications*, Academic Press, 1980: the standard monograph on Layers 1–3.
