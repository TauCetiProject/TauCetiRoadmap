# Roadmap: circle homeomorphisms and Denjoy's theorem

**Summary.** An orientation-preserving homeomorphism of the circle `ℝ/ℤ` is given by a lift
`f : ℝ → ℝ`, a continuous increasing bijection with `f(x + 1) = f(x) + 1`; its rotation number
`α` is the limit of `(fⁿ(x) − x)/n`, which Mathlib constructs together with the facts that `α`
is rational exactly when the circle map has a periodic point and that two homeomorphisms with
the same rotation number are semiconjugate by a monotone degree-one map. This roadmap builds the
rest of Poincaré's theory and Denjoy's theorem on top of that.

The headline theorems are these.

- Poincaré: if `α` is irrational, there is a continuous nondecreasing `h` with
  `h(x + 1) = h(x) + 1` and `h(f(x)) = h(x) + α`, unique up to an additive constant; `h` can be
  chosen strictly increasing, so that `f` is conjugate to the rotation, exactly when every
  forward orbit of the circle map is dense.
- If `α` is irrational, the circle map has exactly one minimal set, which is the whole circle
  or a perfect set with empty interior, it is the ω-limit set of every point, and the circle map
  has exactly one invariant Borel probability, whose support is the minimal set. If `α = p/q` in
  lowest terms, every ω-limit set is a periodic orbit with exactly `q` points.
- Denjoy–Koksma: if `α` is irrational, `μ` is the invariant probability, `p/q` is in lowest
  terms with `|α − p/q| ≤ 1/q²` and `φ` is `1`-periodic of bounded variation `V` on a period,
  then `|Σ_{i<q} φ(fⁱ(x)) − q ∫ φ dμ| ≤ V` for every `x`.
- Denjoy: if `f` is `C¹` with `f' > 0`, `log f'` has bounded variation on a period and `α` is
  irrational, then `f` is conjugate to the rotation by `α`. For every irrational `α` there is a
  `C¹` diffeomorphism with rotation number `α`, with derivative Hölder of every exponent below
  `1`, that is not conjugate to the rotation.

A further theorem is mode locking: for a continuous lift `f`, the parameters `t` at which
`x ↦ t + f(x)` has rotation number `p/q` form a closed interval `[a, b]`, and `a < b` exactly
when the `q`-th iterate of `x ↦ a + f(x)` is not the translation by `p`.

The roadmap uses ClassicalErgodicTheory's invariant probabilities and complements the rotation
numbers of invariant curves in MathematicalBilliards. Layer 1 is Poincaré's topological theory,
Layer 2 the invariant measure and the Denjoy–Koksma inequality, Layer 3 mode locking, and
Layer 4 the Denjoy inequality, Denjoy's theorem and Denjoy's counterexamples.

## Conventions

- `UnitAddCircle = ℝ/ℤ` (Mathlib), with its quotient topology and Borel σ-algebra.
- A circle homeomorphism is a lift `f : CircleDeg1Liftˣ`: an invertible element of Mathlib's
  monoid `CircleDeg1Lift` of monotone maps with `f(x + 1) = f(x) + 1`, composition being the
  product. Invertible elements are exactly the bijective ones
  (`CircleDeg1Lift.isUnit_iff_bijective`), and these are continuous
  (`CircleDeg1Lift.continuous_iff_surjective`) and strictly increasing.
- `τ f` is `CircleDeg1Lift.translationNumber f`, written `α` when `f` is fixed; the rotation
  number of the circle map is `α` modulo `1`.
- `circleMapOfLift f : UnitAddCircle → UnitAddCircle` sends the class of `x` to the class of
  `f(x)`; it is defined with Mathlib's `Function.Periodic.lift`.
- `IsMinimalSet g M`: `M` is nonempty, closed, `g` maps `M` into `M`, and every nonempty closed
  `N ⊆ M` that `g` maps into itself equals `M`.
- `invariantProbabilities T` is the set of Borel probabilities `ν` with
  `MeasurePreserving T ν ν`, copied verbatim from ClassicalErgodicTheory 5.1.
- `translateComp f t` is the lift `x ↦ t + f(x)`, Mathlib's `translate (ofAdd t) * f`.
- A semiconjugacy from `f` to the translation by `α` is a lift `h : CircleDeg1Lift` with
  `Semiconj h f (· + α)`, that is `h(f(x)) = h(x) + α` for every `x`; it is a conjugacy when `h`
  is moreover continuous and strictly increasing, so that it descends to a homeomorphism of the
  circle carrying the circle map of `f` to the rotation by `α`.
- `|α − p/q| ≤ 1/q²` with `q > 0` and `p`, `q` coprime is the approximation hypothesis of
  Layers 2 and 4. For irrational `α` there are infinitely many such `p/q`, with unbounded
  denominators (Mathlib `Real.infinite_rat_abs_sub_lt_one_div_den_sq_of_irrational`, which gives
  them in lowest terms with strict inequality).
- The variation of a `1`-periodic `φ` over a period is `eVariationOn φ (Icc 0 1)`; by
  periodicity it equals `eVariationOn φ (Icc c (c + 1))` for every `c` (Mathlib
  `eVariationOn.Icc_add_Icc`), and it is the variation of `φ` around the circle.

## Layer 1: Poincaré's theory

Throughout the layer `f : CircleDeg1Liftˣ`, `α = τ f` and `g = circleMapOfLift f`.

### 1.1 Poincaré's semiconjugacy

`exists_semiconj_translate_of_irrational`: if `α` is irrational, there is a continuous
`h : CircleDeg1Lift` with `h(f(x)) = h(x) + α` for all `x`, and any two such `h₁`, `h₂` in
`CircleDeg1Lift` (continuity is not assumed) satisfy `h₂ = h₁ + c` for a constant `c`.

Route (Navas, Theorem 2.2.6, p. 34, for existence; uniqueness proved here). Existence: Mathlib
`CircleDeg1Lift.units_semiconj_of_translationNumber_eq`, applied to `f` and the translation by
`α` (whose translation number is `α`, `CircleDeg1Lift.translationNumber_translate`), gives a
monotone degree-one `h` with `h(f(x)) = h(x) + α`. Applying the relation to `f⁻¹(x)` gives
`h(f⁻¹(x)) = h(x) − α`, so the range of `h` contains `h(x₀) + nα + m` for all integers `n`, `m`.
For irrational `α` the group `ℤα + ℤ` is dense in `ℝ` (Mathlib `AddCircle.denseRange_zsmul_iff`
read on the lift), so `h` has dense range, and a monotone map with dense range is continuous
(Mathlib `Monotone.continuous_of_denseRange`). The argument applies to every `h : CircleDeg1Lift`
with `h(f(x)) = h(x) + α`, so every such `h` is continuous. Uniqueness: let `h₁`, `h₂` be two of
them, hence continuous, and `O = {fⁿ(x₀) + m : n, m ∈ ℤ}`.
On `O`, `hᵢ(fⁿ(x₀) + m) = hᵢ(x₀) + nα + m`, so `h₂ − h₁` equals the constant
`c = h₂(x₀) − h₁(x₀)` on `O`, hence on its closure by continuity. Let `(a, b)` be a bounded
component of the complement of the closure (the closure is invariant under `x ↦ x + 1`, so
every component is bounded). If `hᵢ(a) < hᵢ(b)`, the dense set `hᵢ(x₀) + ℤα + ℤ` has a point
`hᵢ(o)`, `o ∈ O`, strictly between them; `o ∉ (a, b)`, so `o ≤ a` or `o ≥ b`, and monotonicity
gives `hᵢ(o) ≤ hᵢ(a)` or `hᵢ(o) ≥ hᵢ(b)`, a contradiction. So both `hᵢ` are constant on `[a, b]`,
and `h₂ − h₁ = c` there too.

**Checks.**

- For the translation `f(x) = x + α` itself, `h(x) = x + c` are the semiconjugacies: a continuous
  `h` with `h(x + α) = h(x) + α` and `h(x + 1) = h(x) + 1` makes `h − id` continuous and
  periodic with periods `α` and `1`, hence constant.
- Without irrationality the uniqueness fails: for `f = id` (`α = 0`) every continuous
  `h : CircleDeg1Lift` is a semiconjugacy, for instance `h(x) = x` and
  `h(x) = x + sin(2πx)/(4π)`, which do not differ by a constant.

*Needs:* Mathlib `CircleDeg1Lift.units_semiconj_of_translationNumber_eq`,
`CircleDeg1Lift.translationNumber_translate`, `AddCircle.denseRange_zsmul_iff`,
`Monotone.continuous_of_denseRange`.

### 1.2 The conjugacy criterion

`exists_conj_translate_iff_dense_orbits`: if `α` is irrational, there is a continuous strictly
increasing `h : CircleDeg1Lift` with `h(f(x)) = h(x) + α` exactly when every forward orbit
`{gⁿ(x) : n ∈ ℕ}` is dense in the circle.

Route (Navas, Theorem 2.2.6, p. 34, with forward orbits in place of full orbits). Forward
orbits of the rotation by an irrational `α` are dense: for `ε > 0`, Mathlib
`Real.exists_int_int_abs_mul_sub_le` gives `k ≥ 1` and `j` with `0 < |kα − j| < ε` (nonzero by
irrationality), and the multiples `n(kα − j)`, `n ∈ ℕ`, form an `ε`-net of the circle. If `h`
is a conjugacy it descends to a homeomorphism of the circle carrying forward orbits of `g` to
forward orbits of the rotation, so they are dense. Conversely let `h` be the semiconjugacy of
1.1; if it is not injective, it is constant on some `[a, b]` with `a < b`, and `b − a < 1`
because `h(a + 1) = h(a) + 1`. Then `I = (a, b)` is wandering: `fⁿ(I) + m` is disjoint from `I`
for `(n, m) ≠ (0, 0)`. Indeed, for `n = 0` this is `b − a < 1`; for `n ≠ 0`, a point
`fⁿ(y) ∈ I + m` with `y ∈ I` would give `h(a) + nα = h(fⁿ(y)) = h(a) + m`, impossible for
irrational `α`. So the forward orbit of `f(y)`, `y ∈ I`, never meets the image of `I` in the
circle, and is not dense. Hence dense forward orbits make `h` injective, and a monotone
injective map is strictly increasing.

*Needs:* 1.1; Mathlib `Real.exists_int_int_abs_mul_sub_le`.

### 1.3 The minimal set

`existsUnique_isMinimalSet_of_irrational`: if `α` is irrational, `g` has exactly one minimal
set `M`, and `M` is the whole circle or a perfect set with empty interior.

Route (Navas, Theorem 2.1.1, p. 25, for the group generated by `f`; proved here for forward
invariance). Let `h` be as in 1.1. Call a fiber `h⁻¹(c)` with more than one point a plateau;
plateaus are closed intervals (monotone, continuous `h`), and their interiors are wandering, as
in 1.2. Let `K ⊆ ℝ` be the set of points not interior to any plateau and `M` its image in the
circle. `K` is closed, invariant under `x ↦ x + 1`, and `f(K) = K` because `f` maps the fiber
over `c` onto the fiber over `c + α`. `K` is nonempty, since otherwise `h` would be locally
constant, hence constant, against `h(x + 1) = h(x) + 1`. The key step, also used in 1.4: for
every `z` and every `y ∈ K`, `y` is a limit of points `fⁿ(z) + m` with `n ∈ ℕ`. Indeed the
fiber of `h(y)` is `{y}` or a plateau with endpoint `y`; say `y` is its left endpoint or the
fiber is `{y}` (for a right endpoint, approach from the right in the same way). The values
`h(fⁿ(z)) + m = h(z) + nα + m`, `n ∈ ℕ`, `m ∈ ℤ`, accumulate at `h(y)` from the
left (density of forward multiples, as in 1.2), and points `u` with `h(u) < h(y)`,
`h(u) → h(y)` tend to `y` because `y = sup {u : h(u) < h(y)}`. So the ω-limit
set of every point contains `M`. Minimality and uniqueness: a nonempty closed `N ⊆ M` mapped
into itself contains the ω-limit of any of its points, hence `M`, so `N = M`; any minimal set
`M'` contains the ω-limit of one of its points, hence `M`, and `M` is closed and mapped into
itself, so `M' = M`. Dichotomy: suppose `M` is not the circle, so a plateau `J` exists. If `K`
contained an open interval `U`, `h` would be strictly increasing on `U` (a non-injectivity
of `h` on `U` is a plateau meeting `U` in an interval, whose interior lies outside `K`), so
`h(U)` is an open interval and contains some `h(J) + nα + m`, the value on the plateau
`fⁿ(J) + m`; that plateau meets `U` at a point of `U` and, being a nondegenerate interval with
that point in its closure, has interior meeting `U`, a contradiction. So `M` has empty
interior. No point `y ∈ K` is isolated: otherwise both sides of `y` near `y` are covered by
plateau interiors, connectedness puts each side in one plateau, continuity gives both the value
`h(y)`, and `y` is interior to the fiber over `h(y)`, so `y ∉ K`.

**Checks.**

- For an irrational rotation `M` is the whole circle (all orbits dense).
- For rational `α = 0` and `f(x) = x + sin(2πx)/(4π)` the two fixed points `0` and `1/2` of `g`
  give two minimal sets `{0}` and `{1/2}`: irrationality is needed for uniqueness.
- The second alternative occurs: 4.3 gives, for every irrational `α`, a diffeomorphism that is
  not conjugate to the rotation, so its minimal set is not the whole circle (by 1.2 and 1.4).

*Needs:* 1.1, 1.2.

### 1.4 Limit sets at an irrational rotation number

`omegaLimit_eq_of_isMinimalSet`: if `α` is irrational and `M` is a minimal set of `g`, then
for every `x` the ω-limit set of `x` under `g` (Mathlib `omegaLimit atTop`) is `M`.

Route (proved here). By 1.3 `M` is the set built there, and its key step gives `M ⊆ ω(x)`.
Conversely a point outside `M` lies in the image of the interior `I` of a plateau, which is
wandering (1.2): if `gⁿ(x)` and `gᵏ(x)` with `n < k` both lay in the image of `I`, then
`fᵏ⁻ⁿ(I)` would meet `I + m` for some `m`, so the forward orbit visits the open image of `I` at
most once, and no point of it is an ω-limit point (Mathlib `mem_omegaLimit_iff_frequently`).

**Checks.**

- For the rotation by `α = 1/2` (rational) the ω-limit of `x` is `{x, x + 1/2}`, which depends
  on `x`: irrationality is needed.

*Needs:* 1.2, 1.3; Mathlib `mem_omegaLimit_iff_frequently`.

### 1.5 Limit sets at a rational rotation number

`omegaLimit_eq_periodicOrbit_of_eq_div`: if `α = p/q` with `q > 0` and `p`, `q` coprime, then
for every `x` there is a point `y` with `g^q(y) = y` and `gᵏ(y) ≠ y` for `0 < k < q` such that
the ω-limit set of `x` under `g` is `{y, g(y), …, g^{q−1}(y)}`.

Route (proved here). Let `F(x) = f^q(x) − p`, a continuous strictly increasing degree-one map.
By Mathlib `CircleDeg1Lift.translationNumber_eq_rat_iff` (applied to `f`, continuous) `F` has a
fixed point; its fixed points form a nonempty closed set invariant under `x ↦ x + 1`. If
`F(x) = x` put `L = x`. Otherwise `x` lies in a bounded component `(a, b)` of the complement of
the fixed set; `F` maps `(a, b)` into itself, `F − id` has constant sign there, so `Fⁿ(x)` is
monotone and converges to a fixed point `L ∈ {a, b}`. Since `f^{nq+r}(x) = f^r(Fⁿ(x)) + np`, the
subsequence of residue `r` converges in the circle to the class of `f^r(L)`, so the ω-limit set
is the set of classes of `f^r(L)`, `0 ≤ r < q`; put `y` the class of `L`. If `gᵏ(y) = y` with
`0 < k < q`, then `fᵏ(L) = L + m` for an integer `m`, so `α = m/k` (Mathlib
`CircleDeg1Lift.translationNumber_of_map_pow_eq_add_int`), and `p/q = m/k` in lowest terms
forces `q ∣ k`, a contradiction.

**Checks.**

- `f(x) = x + sin(2πx)/(4π)` has derivative `1 + cos(2πx)/2 > 0` and fixed points `0` and `1/2`
  modulo `1`, so `α = 0 = 0/1`. Points of `(0, 1/2)` move right and points of `(1/2, 1)` move
  left: the ω-limit set of every point other than `0` is `{1/2}`, and that of `0` is `{0}`.
- Lowest terms are needed: the rotation by `1/2 = 2/4` has ω-limit sets with `2` points, not `4`.

*Needs:* Mathlib `CircleDeg1Lift.translationNumber_eq_rat_iff`,
`CircleDeg1Lift.translationNumber_of_map_pow_eq_add_int`.

### Examples

Irrational rotations (minimal, `M` the circle); the circle map of `x + sin(2πx)/(4π)`
(rotation number `0`, two fixed points); Denjoy's examples of 4.3 (a perfect minimal set with
empty interior).

### Dependencies

Mathlib's `CircleDeg1Lift` and translation number, `omegaLimit`, and the density of `ℤα + ℤ`.

## Layer 2: the invariant measure and the Denjoy–Koksma inequality

### 2.1 Unique ergodicity

`existsUnique_invariantProbability_of_irrational`: if `α` is irrational, there is a Borel
probability `ν` on the circle with `invariantProbabilities g = {ν}`, and the support of `ν`
(Mathlib `Measure.support`) is the minimal set of `g`.

Route (Navas, p. 36, the paragraph after Theorem 2.2.10, and Exercise 2.2.12, p. 37; proof
written here). Existence: the continuous nondecreasing `h` of 1.1 is a Stieltjes function; its
measure `ν̃` on `ℝ` has `ν̃([u, v)) = h(v) − h(u)`, is invariant under `x ↦ x + 1` (as
`h(x + 1) = h(x) + 1`) and under `f` (as `h(f(x)) = h(x) + α`), and its restriction to `[0, 1)`
projects to an invariant probability `ν` on the circle. Uniqueness: let `ν'` be invariant. `h`
descends to a continuous `H` of the circle with `H ∘ g = R_α ∘ H`, `R_α` the rotation, so
`H_* ν'` is `R_α`-invariant. Its Fourier coefficients satisfy `c_n = e^{−2πinα} c_n`, so
`c_n = 0` for `n ≠ 0`; trigonometric polynomials are dense in the continuous functions (Mathlib
`span_fourier_closure_eq_top`) and finite measures that agree on continuous functions are equal
(Mathlib `MeasureTheory.ext_of_forall_integral_eq_of_IsFiniteMeasure`), so `H_* ν'` is Haar
measure. Plateaus of `h` (1.3) are wandering, so their interiors are `ν'`-null (disjoint images
of equal measure in a probability space); points are `ν'`-null (an atom would have infinitely
many atoms of equal mass along its orbit, which is infinite because `g` has no periodic point,
Mathlib `CircleDeg1Lift.translationNumber_eq_rat_iff`). Hence `ν'` of the arc from `u` to `v`
equals the length `h(v) − h(u)` of its image, for `u ≤ v ≤ u + 1`, and arcs generate the Borel
σ-algebra, so `ν' = ν`. Support: plateau interiors have `ν`-measure `0`, and every open
interval around a point of `K` (1.3) meets two points with different `h`-values, so it has
positive measure; the support is the image of `K`, the minimal set.

**Checks.**

- The rotation by `1/3` has the uniform probability on each orbit `{x, x + 1/3, x + 2/3}` as an
  invariant probability, so irrationality is needed (ClassicalErgodicTheory 5.1 records the
  same example).
- For an irrational rotation `ν` is Haar measure and its support is the whole circle.

*Needs:* 1.1, 1.3; Mathlib `CircleDeg1Lift.translationNumber_eq_rat_iff`,
`span_fourier_closure_eq_top`, `MeasureTheory.ext_of_forall_integral_eq_of_IsFiniteMeasure`.

### 2.2 The Denjoy–Koksma inequality

`abs_birkhoffSum_sub_le_eVariationOn`: let `α` be irrational, `μ ∈ invariantProbabilities g`,
`q > 0`, `p`, `q` coprime with `|α − p/q| ≤ 1/q²`, and `φ : ℝ → ℝ` `1`-periodic with
`BoundedVariationOn φ (Icc 0 1)`. Then for every `x`,
`|(Σ_{i<q} φ(fⁱ(x))) − q ∫ φ dμ| ≤ V`, where `V = eVariationOn φ (Icc 0 1)` (as a real number)
and `φ` is read on the circle through `Function.Periodic.lift`.

Route (Navas, Proposition 3.1.8 and Lemma 3.1.9, pp. 72–73). Replace `x` by `x' = f⁻¹(x)`, so
the sum is `Σ_{j=1}^{q} φ(fʲ(x'))`, and by 1.1 choose `h` with `h(x') = 0`. By 2.1, `μ` is the
measure `ν` with `ν(arc from u to v) = h(v) − h(u)`. Put `δ = α − p/q`; `δ ≠ 0` and
`|δ| < 1/q²` because `α` is irrational. If `δ > 0`, then `0 < jα − jp/q = jδ < j/q² ≤ 1/q`
for `1 ≤ j ≤ q`, so `h(fʲ(x')) = jα` lies, modulo `1`, in the open cell
`(jp/q, (jp + 1)/q)`; as `p` and `q` are coprime, the residues `jp mod q`, `1 ≤ j ≤ q`, are
distinct, so each of the `q` cells holds exactly one of these points. If `δ < 0`, the cells are
`((jp − 1)/q, jp/q)`. Choose points `t₀ < t₁ < … < t_q = t₀ + 1` with `h(tᵢ)` the cell
endpoints `h(t₀) + i/q`, and let `Jⱼ = [tᵢ, tᵢ₊₁]` for the cell holding `h(fʲ(x'))` modulo `1`
(after an integer shift of `fʲ(x')`, which does not change `φ(fʲ(x'))`). These are adjacent
closed intervals covering a period, `fʲ(x')` lies in its `Jⱼ` (its `h`-value is interior to the
cell), and each has `ν`-measure `h(tᵢ₊₁) − h(tᵢ) = 1/q`; they overlap only at endpoints, which
are `ν`-null (2.1). Then
`Σⱼ φ(fʲ(x')) − q ∫ φ dν = Σⱼ q ∫_{Jⱼ} (φ(fʲ(x')) − φ(y)) dν(y)`, whose absolute value is at
most `Σⱼ sup_{y ∈ Jⱼ} |φ(fʲ(x')) − φ(y)| ≤ Σⱼ eVariationOn φ Jⱼ ≤ V`, the last step by
additivity of the variation over adjacent intervals and periodicity (Mathlib
`eVariationOn.Icc_add_Icc`). The integral is that of a bounded Borel function: a function of
bounded variation on a period is a difference of monotone functions there.

**Checks.**

- The combinatorial step, verified exactly for `α = √2` and `α = (1 + √5)/2` and every coprime
  `p/q` with `q < 60` and `|α − p/q| ≤ 1/q²`: the points `jα mod 1`, `1 ≤ j ≤ q`, fall one in
  each cell `(i/q, (i + 1)/q)` (ten pairs for each `α`).
- Coprimality is needed. Take the rotation by `α = ε = √2/100`, `q = 3`, `p = 0` (so
  `|α − p/q| = ε ≤ 1/9` but `gcd(0, 3) = 3`), `μ` Haar measure, `x = 0` and `φ` the `1`-periodic
  indicator of `[0, 3ε)`, whose variation over a period is `2`. The sum is `3` and `q ∫ φ dμ = 9ε`,
  so the left side is `3 − 9√2/100 > 2`.
- For `q = 1` the statement reads `|φ(x) − ∫ φ dμ| ≤ V`, the oscillation bound.

*Needs:* 1.1, 2.1; Mathlib `eVariationOn.Icc_add_Icc`.

### Examples

Haar measure for irrational rotations; the Stieltjes measure of the semiconjugacy for Denjoy's
examples, supported on their minimal Cantor sets.

### Dependencies

Layer 1; ClassicalErgodicTheory 5.1 (the definition of invariant probabilities); Mathlib
Fourier series on the circle and functions of bounded variation.

## Layer 3: mode locking

### 3.1 Plateaus of the rotation number

`translationNumber_translateComp_eq_div_iff`: let `f : CircleDeg1Lift` be continuous, `p` an
integer and `q > 0`, and write `f_t(x) = t + f(x)`. There are `a ≤ b` with
`{t : τ f_t = p/q} = [a, b]`, and `a < b` exactly when `(f_a)^q(x) ≠ x + p` for some `x`.

Route (proved here). Write `F_t(x) = (f_t)^q(x) − x − p`. (i) `t ↦ τ f_t` is nondecreasing
(Mathlib `CircleDeg1Lift.translationNumber_mono`, as `f_s ≤ f_t` for `s ≤ t`). (ii) It is
continuous: Mathlib `CircleDeg1Lift.dist_pow_map_zero_mul_translationNumber_le` gives
`|τ f_t − (f_t)ⁿ(0)/n| ≤ 1/n` for all `t`, and `t ↦ (f_t)ⁿ(0)` is continuous, so `τ f_t` is a
uniform limit of continuous functions. (iii) It is unbounded both ways: with
`m₀ ≤ f(x) − x ≤ m₁` (a continuous periodic function), `t + m₀ ≤ τ f_t ≤ t + m₁` (Mathlib
`CircleDeg1Lift.le_translationNumber_of_add_le`, `CircleDeg1Lift.translationNumber_le_of_le_add`).
So the level set is a nonempty closed bounded interval `[a, b]`. (iv) If `F_a = 0`, then for
`t > a` and every `x`, with `u = (f_t)^{q−1}(x) ≥ v = (f_a)^{q−1}(x)` (iterates are monotone in
the parameter), `(f_t)^q(x) = t + f(u) ≥ t + f(v) > a + f(v) = (f_a)^q(x) = x + p`, so
`q τ f_t = τ ((f_t)^q) > p` (Mathlib
`CircleDeg1Lift.translationNumber_pow`, `CircleDeg1Lift.lt_translationNumber_of_forall_add_lt`),
and `b = a`. (v) If `F_a(x₁) ≠ 0` for some `x₁`: `F_a` has a zero `z` (Mathlib
`CircleDeg1Lift.translationNumber_eq_rat_iff`). If `F_a(x₁) > 0`, then for `t < a` close to `a`,
`F_t(x₁) > 0 ≥ F_t(z)` (`F_t ≤ F_a` and continuity in `t`), so `F_t` has a zero and
`τ f_t = p/q`, contradicting `t < a`. So `F_a(x₁) < 0`, and for `t > a` close to `a`,
`F_t(x₁) < 0 ≤ F_t(z)`, so `τ f_t = p/q` and `b > a`.

**Checks.**

- The Arnold family `f_t(x) = t + x + (K/(2π)) sin(2πx)`, `0 < K ≤ 1` (a homeomorphism; a
  diffeomorphism for `K < 1`), with `p/q = 0/1`: `f_t` has a fixed point exactly when
  `|t| ≤ K/(2π)` (Mathlib `CircleDeg1Lift.translationNumber_eq_int_iff`), so the plateau is
  `[−K/(2π), K/(2π)]`, nondegenerate, and `f_a(x) − x = (K/(2π))(sin(2πx) − 1)` is not `0`.
- For `K = 0` (`f = id`) the plateau of `0` is `{0}` and `f_0` is the identity, matching the
  degenerate case.

*Needs:* Mathlib `CircleDeg1Lift.translationNumber_mono`,
`CircleDeg1Lift.dist_pow_map_zero_mul_translationNumber_le`,
`CircleDeg1Lift.le_translationNumber_of_add_le`, `CircleDeg1Lift.translationNumber_le_of_le_add`,
`CircleDeg1Lift.translationNumber_pow`, `CircleDeg1Lift.lt_translationNumber_of_forall_add_lt`,
`CircleDeg1Lift.translationNumber_eq_rat_iff`.

### Examples

The Arnold family; the translations `x ↦ t + x`, whose every plateau is a point.

### Dependencies

Mathlib's translation number only.

## Layer 4: Denjoy's theorem

Throughout the layer `f : CircleDeg1Liftˣ` is `C¹` with `f' > 0`, `log f'` has bounded variation
on `[0, 1]` with variation `V`, and `α = τ f`. Since `f(x + 1) = f(x) + 1`, `f'` and `log f'`
are `1`-periodic.

### 4.1 The Denjoy inequality

`abs_log_deriv_iterate_le`: if moreover `α` is irrational and `p/q` is as in 2.2, then
`|log (f^q)'(x)| ≤ V` for every `x`.

Route (Navas, Proposition 3.1.8, second part, with the proof of (3.10), p. 73). By the chain
rule `log (f^q)'(x) = Σ_{i<q} log f'(fⁱ(x))`. Let `μ` be the invariant probability (2.1) and
`c = ∫ log f' dμ`. By 2.2 with `φ = log f'`, `|log (f^q)'(x) − qc| ≤ V`, so
`e^{qc − V} ≤ (f^q)'(x) ≤ e^{qc + V}` for every admissible `q`. Integrating over `[0, 1]`,
`∫₀¹ (f^q)' = f^q(1) − f^q(0) = 1` (Mathlib `intervalIntegral.integral_deriv_eq_sub`), so
`|qc| ≤ V` for every admissible `q`. Admissible denominators are unbounded (Mathlib
`Real.infinite_rat_abs_sub_lt_one_div_den_sq_of_irrational`: infinitely many rationals in
lowest terms with `|α − p/q| < 1/q²`, and only finitely many with a bounded denominator near
`α`), so `c = 0`, and the bound reads `|log (f^q)'(x)| ≤ V`.

**Checks.**

- For a translation `f(x) = x + α`, `f' = 1`, `V = 0` and `(f^q)' = 1`.

*Needs:* 2.1, 2.2; Mathlib `intervalIntegral.integral_deriv_eq_sub`,
`Real.infinite_rat_abs_sub_lt_one_div_den_sq_of_irrational`.

### 4.2 Denjoy's theorem

`exists_conj_translate_of_boundedVariation`: if moreover `α` is irrational, there is a continuous
strictly increasing `h : CircleDeg1Lift` with `h(f(x)) = h(x) + α` for every `x`.

Route (Navas, Theorem 3.1.1, p. 67; through Proposition 3.1.8 as indicated on p. 72). Suppose
not. By 1.2 some forward orbit is not dense, and its route gives a nondegenerate interval `I` on
which the semiconjugacy of 1.1 is constant, with `fⁿ(I) + m` disjoint from `I` for
`(n, m) ≠ (0, 0)`. The images of `fⁿ(I)`, `n ∈ ℕ`, in the circle are pairwise disjoint, so their
lengths are summable and `|fⁿ(I)| → 0`. By 4.1 and the mean value theorem,
`|f^q(I)| ≥ e^{−V} |I|` for every admissible `q`, and admissible `q` are unbounded (4.1), a
contradiction.

**Checks.**

- The bounded-variation hypothesis cannot be dropped: 4.3 gives `C¹` diffeomorphisms with
  irrational rotation number that are not conjugate to a rotation.
- Every `C²` lift with `f' > 0` satisfies the hypothesis, with `V = ∫₀¹ |f''/f'|` (Navas (3.1),
  p. 67); for the Arnold map with `K < 1`, `f'(x) = 1 + K cos(2πx) ≥ 1 − K > 0`.

*Needs:* 1.1, 1.2, 4.1.

### 4.3 Denjoy counterexamples

`exists_not_conj_translate_of_irrational`: for every irrational `α` there is `f : CircleDeg1Liftˣ`,
`C¹` with `f' > 0` and `f'` Hölder of every exponent `r < 1` (`HolderWith C r (deriv f)` for
some `C`), with `τ f = α`, and with no continuous strictly increasing `h : CircleDeg1Lift`
satisfying `h(f(x)) = h(x) + α`.

Route (Navas, Theorem 3.1.2, p. 68, proved in §4.1.4, pp. 139–140, with Lemma 4.1.22, p. 137,
and Example 4.1.20, p. 136). Fix `ε > 0` and an integer `k ≥ 3`, a point `x₀`, and replace each
point `x₀ + nα` of its orbit under the rotation by an interval `Iₙ` of length
`ℓₙ = 1/((|n| + k) log(|n| + k)^{1+ε/2})`; the rotation induces a homeomorphism of the longer
circle that maps `Iₙ` onto `I_{n+1}` by the interval maps of §4.1.4, `C¹`-tangent to the
identity at the endpoints, and is the rotation elsewhere. Navas estimates the modulus of
continuity of the derivative of the glued map by `ω_ε(s) = s log(1/s)^{1+ε}` (Lemma 4.1.22 and
(4.12)), and an affine renormalization brings it back to `ℝ/ℤ`; a lift is a `C¹` circle
diffeomorphism with `f' > 0`. An `ω_ε`-continuous function is `r`-Hölder for every `r < 1`
(Example 4.1.20), locally; periodicity and boundedness of `f'` make it `HolderWith` on all of `ℝ`.
Collapsing the inserted intervals is a monotone degree-one semiconjugacy to the rotation by `α`,
so `τ f = α` (Mathlib `CircleDeg1Lift.translationNumber_eq_of_semiconj`). A continuous strictly
increasing conjugacy `h` would carry the pairwise disjoint intervals `fⁿ(I₀)` to the pairwise
disjoint intervals `h(I₀) + nα` of equal positive length modulo `1`, infinitely many of them,
which is impossible in the circle.

**Checks.**

- The lengths are summable, so the longer circle has finite length: `Σ 1/(n log(n)^{1+ε/2})`
  converges (integral test).
- `r = 1` is excluded: a lift with Lipschitz `f'` has `log f'` of bounded variation, and 4.2
  then gives a conjugacy.

*Needs:* Mathlib `CircleDeg1Lift.translationNumber_eq_of_semiconj`.

### Examples

Translations and the Arnold maps with `K < 1` and irrational rotation number (conjugate to the
rotation by 4.2); Denjoy's examples (not conjugate).

### Dependencies

Layers 1 and 2; Mathlib's Diophantine approximation and the fundamental theorem of calculus.

## Scope and ownership

Mathlib owns the translation number and its basic theory: existence of the limit, monotonicity,
the value on translations, conjugation and semiconjugation invariance, the characterization of
rational values by periodic points, and the semiconjugacy by a monotone degree-one map of two
homeomorphisms (or group actions) with equal translation numbers, after Ghys. Mathlib's file
lists the continuous semiconjugacy to the irrational rotation as a goal; 1.1 states it.

On main, ClassicalErgodicTheory 5.1 owns invariant probabilities (copied here verbatim) and the
unique ergodicity of minimal rotations of compact abelian groups, of which the irrational
rotation is the special case used in 2.1. MathematicalBilliards §5.4 and §5.5 define rotation
numbers of invariant curves of twist maps and prove the periodicity of every orbit on a curve
with rational rotation number and an invariant measure of full support; this roadmap does not
restate them. Koksma's inequality for point sets is owned by ProbabilisticAndMetricNumberTheory
and Equidistribution; 2.2 is the dynamical inequality for circle homeomorphisms and uses neither.
For a translation `f(x) = x + α` with `α` irrational, 2.2 reads as the Denjoy–Koksma inequality
of the irrational rotation with Haar measure; that case is not a separate target here, and the
same inequality for rotations by an arbitrary real `α`, together with the discrepancy of
irrational rotations (Ostrowski expansions, discrepancy bounds), is not treated here.

Not treated: the strict increase of `t ↦ τ f_t` at irrational values (proved in the Tau Ceti
repository, *Prior formalization* below), Herman's and Yoccoz's smooth and analytic
linearization theorems, KAM theory, Arnold tongues in two-parameter families, and the
Lebesgue measure of exceptional minimal sets.

**Prior formalization.** Besides Mathlib's translation number, by Y. Kudryashov, two public
Lean developments touch this material.

- The Tau Ceti library, [TauCeti](https://github.com/TauCetiProject/TauCeti) (Apache-2.0; read
  at commit 0071c048 of `main`, past the version pinned for roadmaps), in
  `TauCeti/Dynamics/Circle/RotationNumber/`. `Comparison.lean` proves that two continuous lifts
  with `f < g` pointwise have `τ f < τ g` when one of the two is irrational
  (`CircleDeg1Lift.translationNumber_lt_of_forall_lt_of_irrational_left` and `_right`), which
  gives the strict increase of `t ↦ τ f_t` at irrational values that 3.1 omits.
  `Displacement.lean` compares the sign of `f(x) − x` with the sign of `τ f` and builds a lift
  from a continuous injective map (`CircleDeg1Lift.ofInjective`). `InvariantMeasure.lean` proves
  that a continuous strictly increasing lift with rotation number `p/q` that preserves a
  locally finite measure of full support satisfies `f^q(x) = x + p` for every `x`
  (`CircleDeg1Lift.iterate_eq_add_of_measurePreserving`). In `TauCeti/Dynamics/Ergodic/`,
  `InvariantProbabilities.lean` defines `invariantProbabilities` (the same set as the copy
  here) and `UniquelyErgodic`, and `RotationUniquelyErgodic.lean` proves that a rotation of a
  compact metrizable group with dense integer powers is uniquely ergodic
  (`TauCeti.uniquelyErgodic_mul_left_of_denseRange_zpow`, additive form
  `TauCeti.uniquelyErgodic_add_left_of_denseRange_zsmul`), which covers
  the irrational rotation used in the route of 2.1. These files contain no `sorry`. For circle
  homeomorphisms the library has no semiconjugacy to the rotation, minimal set, limit set,
  unique ergodicity, Denjoy–Koksma inequality or Denjoy theorem. An implementer can
  reuse these files once they reach the pinned version.
- [atlas-lean](https://github.com/facebookresearch/atlas-lean) (Meta, Apache-2.0; read at commit
  cdbb4b9ef) states without proof, in `WantedExt/Analysis/HermanProblem290Wanted.lean`, the
  analytic linearization of analytic circle diffeomorphisms with Diophantine rotation number
  (with its own `HasRotationNumber` predicate), and in `WantedExt/Dynamics/KAMWanted.lean` the
  KAM theorem for twist maps; neither concerns Layers 1–4.

## Exact supplier contracts

### From Mathlib

- `CircleDeg1Lift` and `CircleDeg1Lift.translationNumber`
  (`Mathlib/Dynamics/Circle/RotationNumber/TranslationNumber.lean`), with, in the same file:
  `CircleDeg1Lift.units_semiconj_of_translationNumber_eq` (units `f₁`, `f₂` with equal
  translation numbers: some `F : CircleDeg1Lift` with `Semiconj F f₁ f₂`);
  `CircleDeg1Lift.translationNumber_translate` (`τ (translate (ofAdd x)) = x`);
  `CircleDeg1Lift.translationNumber_eq_of_semiconj` (semiconjugate lifts have equal `τ`);
  `CircleDeg1Lift.translationNumber_eq_rat_iff` (continuous `f`, `0 < n`:
  `τ f = m/n ↔ ∃ x, (f ^ n) x = x + m`); `CircleDeg1Lift.translationNumber_eq_int_iff`
  (continuous `f`: `τ f = m ↔ ∃ x, f x = x + m`);
  `CircleDeg1Lift.translationNumber_of_map_pow_eq_add_int` (`(f ^ n) x = x + m`, `0 < n`:
  `τ f = m/n`); `CircleDeg1Lift.translationNumber_pow` (`τ (f ^ n) = n τ f`);
  `CircleDeg1Lift.translationNumber_mono`; `CircleDeg1Lift.le_translationNumber_of_add_le` and
  `CircleDeg1Lift.translationNumber_le_of_le_add` (uniform displacement bounds);
  `CircleDeg1Lift.lt_translationNumber_of_forall_add_lt` (continuous `f`, `x + z < f x` for all
  `x`: `z < τ f`); `CircleDeg1Lift.dist_pow_map_zero_mul_translationNumber_le`
  (`dist ((f ^ n) 0) (n τ f) ≤ 1`); `CircleDeg1Lift.isUnit_iff_bijective`,
  `CircleDeg1Lift.continuous_iff_surjective`.
- `Monotone.continuous_of_denseRange` (`Mathlib/Topology/Order/MonotoneContinuity.lean`): a
  monotone map with dense range into a densely ordered order topology is continuous.
- `AddCircle.denseRange_zsmul_iff` (`Mathlib/Topology/Instances/AddCircle/DenseSubgroup.lean`):
  the multiples of `a` are dense in `AddCircle p` exactly when `a` has infinite order.
- `Real.exists_int_int_abs_mul_sub_le` and
  `Real.infinite_rat_abs_sub_lt_one_div_den_sq_of_irrational`
  (`Mathlib/NumberTheory/DiophantineApproximation/Basic.lean`): Dirichlet's approximation, and
  infinitely many `q` with `|ξ − q| < 1/q.den²` for irrational `ξ`.
- `omegaLimit` and `mem_omegaLimit_iff_frequently` (`Mathlib/Dynamics/OmegaLimit.lean`).
- `Function.Periodic.lift` (`Mathlib/Algebra/Ring/Periodic.lean`).
- `MeasureTheory.Measure.support` (`Mathlib/MeasureTheory/Measure/Support.lean`).
- `span_fourier_closure_eq_top` (`Mathlib/Analysis/Fourier/AddCircle.lean`) and
  `MeasureTheory.ext_of_forall_integral_eq_of_IsFiniteMeasure`
  (`Mathlib/MeasureTheory/Measure/HasOuterApproxClosed.lean`): finite measures on a metric space
  agreeing on bounded continuous functions are equal.
- `eVariationOn.Icc_add_Icc` (`Mathlib/Topology/EMetricSpace/BoundedVariation.lean`):
  additivity of the variation over adjacent closed intervals.
- `intervalIntegral.integral_deriv_eq_sub`
  (`Mathlib/MeasureTheory/Integral/IntervalIntegral/FundThmCalculus.lean`).

### From TauCetiRoadmap.ClassicalErgodicTheory

- `invariantProbabilities` (§5.1), copied verbatim in `Suggested.lean`.

## References

- Andrés Navas, *Groups of Circle Diffeomorphisms*, arXiv:math/0607481v3 (2009); Chicago
  Lectures in Mathematics, University of Chicago Press, 2011. Theorem 2.1.1 (p. 25), Theorem
  2.2.6 (p. 34), Theorem 2.2.10 and the paragraph after it (p. 36), Exercise 2.2.12 (p. 37),
  Theorem 3.1.1 and formula (3.1) (p. 67), Theorem 3.1.2 (p. 68), Proposition 3.1.8 and
  Lemma 3.1.9 (p. 72), their proofs and the proof of (3.10) (pp. 72–73), §4.1.4 with Example
  4.1.20 (p. 136), Lemma 4.1.22 (p. 137) and the proof of Theorem 3.1.2 (pp. 139–140).
- Arnaud Denjoy, Sur les courbes définies par les équations différentielles à la surface du
  tore, *J. Math. Pures Appl.* (9) 11 (1932), 333–375 (as cited by Navas).
