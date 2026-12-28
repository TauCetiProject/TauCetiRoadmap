# Roadmap: linear flows on tori and small divisors

**Summary.** A constant vector `w` moves every point of the torus `ℝᵈ/ℤᵈ` along a straight line. The
question of this roadmap is when a function `g` on the torus is the derivative, along this motion,
of another function `f`. In Fourier coefficients the equation is a division: the coefficient of `f`
at `n ∈ ℤᵈ` is that of `g` divided by `2πi` times `n · w`. A divisor that is zero gives a condition
on `g`. Divisors that are small, but not zero, make `f` less regular than `g`, or prevent a solution
altogether. How small they are is a question of Diophantine approximation.

The main theorems concern a vector `w` that is Diophantine: there are `c > 0` and `τ` with
`|n · w| ≥ c ‖n‖^{−τ}` for all integer vectors `n ≠ 0`. For such `w` every smooth `g` with mean zero
is the derivative of a smooth `f`, and if `g` is bounded and analytic on a complex strip, so is `f`
on every narrower strip, with an explicit bound. The condition is necessary: if every smooth `g`
with mean zero has a smooth solution, then `w` is Diophantine. If `w` is not Diophantine and no
`n · w` with `n ≠ 0` is zero, there is a smooth `g` with mean zero whose integrals along every orbit
are unbounded. Almost all vectors are Diophantine, but for `d ≥ 2` the generic vector is not. When
`w(x)` and `g(x, ·)` depend smoothly on a real parameter `x`, and
`|n · w(x)| + |n · w'(x)| ≥ c ‖n‖^{−τ}` for all `n ≠ 0`, with `c > 0` and `τ` uniform on compact
intervals, there is a solution that is smooth in all variables as soon as the coefficient of
`g(x, ·)` at `n` vanishes whenever `n · w(x) = 0`. Some of the vectors `w(x)` may then be resonant
or not Diophantine. For a flow on a compact Hausdorff space with all orbits dense, a continuous real
function is a derivative along the flow if its integrals along one forward orbit are bounded; this
is the theorem of Gottschalk and Hedlund.

The equation is the linear step in the perturbation theory of integrable systems. It is also the
question of straightening a flow on a torus by a change of the time, and in plasma physics it is the
equation for a function with a given derivative along the magnetic field lines of a toroidal
surface.

The roadmap builds on the Fourier analysis of the torus in Tau Ceti, which supplies the coefficients
of a derivative along `w` and smooth functions from rapidly decreasing coefficients. From
PeriodicAveragingForODEs it takes the mean and the periodic primitive of a function of one variable,
which solve the equation on a closed orbit, and from DiophantineApproximationAndTranscendence the
exponent of a linear form, which for a vector without resonances is finite exactly when the vector
is Diophantine. ClassicalErgodicTheory treats the ergodic properties of the same flows.
NoncommutativeGeometry uses the small divisor condition for the cohomology of the noncommutative
torus.

Layer 1 describes the invariant functions and the time averages, for every `w`. Layer 2 has the
criteria that use no arithmetic: bounded integrals for minimal flows, closed orbits for periodic
flows, and square summability. Layer 3 defines Diophantine vectors and proves that almost all
vectors are Diophantine, that generic ones are not, and that vectors with independent algebraic
coordinates are. Layer 4 solves the equation for Diophantine `w`, with estimates for finitely
differentiable, smooth and analytic data, and shows that the Diophantine condition is necessary in
the smooth case. Layer 5 is the obstruction for the other vectors. Layer 6 transfers the results to
translations and to flows with variable speed. Layer 7 lets `w` depend on a parameter and solves
across the resonances.

## Conventions

- `d` is a finite type; in formulas `d` is also its number of elements. The torus `𝕋ᵈ` is Mathlib's
  `UnitAddTorus d`, with the Haar measure of mass one, and `toTorus x` is the point with the
  coordinates `x ∈ ℝᵈ`.
- A function on the torus is `C^k` when its lift `x ↦ f (toTorus x)` to `ℝᵈ` is `C^k`. For `k = ∞`
  these are Tau Ceti's smooth functions on the torus.
- `e_n(z)` is `mFourier n z`, which is `e^{2πi n·x}` at `z = toTorus x`, and `f̂(n)` is
  `mFourierCoeff f n`. The norm `‖n‖` of `n ∈ ℤᵈ` is the maximum of the `|nᵢ|`.
- The linear flow is Tau Ceti's `linearTorusFlow w t z`, the point `z + tw`.
- `divisor w n` is `n · w`. A vector `n ≠ 0` with `n · w = 0` is a resonance, and `w` is nonresonant
  when there is none. The mean of a function on the torus is its integral, `f̂(0)`.
- `IsFlowSolution w f g` says that for every `z` the function `t ↦ f(z + tw)` has the derivative
  `g(z)` at `t = 0`. For `f` of class `C¹` this is `∂_w f = g`. By Tau Ceti's
  `Flow.hasDerivAt_apply_flow_iff` it holds then at every `t`. The solution `f` need not be
  differentiable in other directions. For complex `f` of class `C¹` the statement is
  `UnitAddTorus.lineDeriv f w = g`, with Tau Ceti's derivative along a line, by
  `UnitAddTorus.hasDerivAt_lineDeriv`.
- For `d = 2` the vector is often `(ι, 1)`, with the coordinates `(θ, ζ)`. The equation is then
  `(∂_ζ + ι ∂_θ) f = g` and the divisors are `mι + k`.
- For real `g` the real part of a solution is a solution, so statements for complex functions also
  give real solutions.

## Layer 1: resonances and time averages

### 1.1 Resonances

- **Finite criterion** (`exists_trigPoly_isFlowSolution_iff`): for a trigonometric polynomial `g`
  the equation has a trigonometric polynomial as a solution if and only if `ĝ(n) = 0` for all `n`
  with `n · w = 0`.
- **Invariant functions** (`forall_linearTorusFlow_eq_iff`): a continuous function is constant along
  the flow if and only if `f̂(n) = 0` for all `n` with `n · w ≠ 0`.
- **Uniqueness** (prose): for nonresonant `w` a continuous function that is constant along the flow
  is constant, so continuous solutions are unique up to a constant.

The necessary condition for continuous functions is an input, not a target. If `f` and `g` are
continuous and `IsFlowSolution w f g`, then `ĝ(n) = 2πi (n · w) f̂(n)` for all `n`, by Tau Ceti's
`mFourierCoeff_eq_smul_of_hasDerivAt`. So `ĝ(n) = 0` whenever `n · w = 0`; in particular `g` has the
mean zero.

*Proof route.* `e_n(z + tw) = e^{2πi t (n·w)} e_n(z)`. For invariant functions use the coefficients
of a translate, Tau Ceti's `mFourierCoeff_comp_add`, and the uniqueness of the Fourier coefficients
of a continuous function, `Continuous.eq_of_mFourierCoeff_eq`.

*Needs:* Mathlib `UnitAddTorus.mFourierCoeff`; Tau Ceti `Analysis/Fourier/Torus/Decay`,
`Analysis/Fourier/Torus/Uniqueness`, `Dynamics/Ergodic/LinearTorusFlow`, `Dynamics/Flow/Deriv`.

**Checks.**
- `w = (1, 1)` and `g = sin 2π(θ − ζ)`: the mean is zero, but `n = (1, −1)` is a resonance with
  `ĝ(n) ≠ 0`, so there is no solution. The condition on the mean does not suffice.
- `w = (1, 1)` and `g = sin 2π(2θ − ζ)`: a solution is `−cos 2π(2θ − ζ)/(2π)`.
- `w = 0`: every `n` is resonant, all functions are invariant, and only `g = 0` is solvable.
- `d = 0`: the torus is a point, and the condition at `n = 0` says `g = 0`.

### 1.2 Time averages

- **Uniform averages** (`exists_tendstoUniformly_timeAverage`): for continuous `f` the averages
  `T⁻¹ ∫₀ᵀ f(z + tw) dt` converge as `T → ∞`, uniformly in `z`, to a continuous function `Pf`, whose
  coefficient at `n` is `f̂(n)` if `n · w = 0` and `0` otherwise.
- **Projection** (prose): `Pf` is constant along the flow, `P(Pf) = Pf`, and `sup |Pf| ≤ sup |f|`.

For nonresonant `w` and one orbit the limit is the mean of `f`, which is Tau Ceti's
`tendsto_inv_smul_intervalIntegral`. The present target has no condition on `w`, identifies the
limit as the projection on all resonant modes, and is uniform in `z` (Siegel–Moser, §36, p. 259, for
the mean value of quasi-periodic functions).

*Proof route.* For a trigonometric polynomial the average of `e_n` with `n · w ≠ 0` is at most
`1/(π T |n · w|)`. The averages are contractions for the supremum norm, and trigonometric
polynomials are dense.

*Needs:* §1.1; Mathlib `UnitAddTorus.span_mFourier_closure_eq_top`.

**Checks.**
- `w = (1, 1)`, `f = cos 2π(θ − ζ) + cos 2πθ`: `Pf = cos 2π(θ − ζ)`. At `θ = 0.2`, `ζ = 0.7`,
  `T = 50.3` the average is `−1.0030` and `Pf = −1`.
- `w = 0`: `Pf = f`.
- Negative control for continuity: for the indicator function of one closed orbit, `w = (1, 1)`, the
  averages are the function itself, but all its Fourier coefficients are zero.

## Layer 2: criteria without arithmetic

### 2.1 Bounded integrals

Let `X` be a compact Hausdorff space. The two targets of this section do not involve the torus, and
belong in a module that does not import it.

- **Homeomorphisms** (`exists_continuous_sub_eq_of_bounded`): let every orbit of the homeomorphism
  `φ` be dense, let `g` be continuous and real, and let the sums `Σ_{i<n} g(φⁱ x₀)` be bounded for
  one point `x₀` and all `n ≥ 0`. Then there is a continuous `u` with `u ∘ φ − u = g`. This is the
  theorem of Gottschalk and Hedlund (Katok–Hasselblatt, Theorem 2.9.4, p. 102, for metric spaces).
- **Flows** (`exists_continuous_hasDerivAt_of_bounded`): let every orbit of the flow `φ` be dense,
  `g` continuous and real, and `∫₀ᵗ g(φ_s x₀) ds` bounded for one `x₀` and all `t ≥ 0`. Then there
  is a continuous `u` whose derivative along the flow is `g`.

For the linear flow of a nonresonant `w` all orbits are dense, by Tau Ceti's
`denseRange_coe_add_mul_iff`. So for continuous real `g` a continuous solution exists if and only if
the integrals of `g` along one orbit are bounded.

*Proof route.* For flows: the limit points of `φ_s x₀` for `s → ∞` form a closed invariant set that
is not empty (`omegaLimit`), hence it is `X`. An integral over `[0, t]` from a limit point `x` is a
limit of integrals along the forward orbit of `x₀` over intervals of length `|t|`, and so
`|∫₀ᵗ g(φ_s x) ds| ≤ 2C` for all `x` and all real `t`. Put `u(x) = sup_t (−∫₀ᵗ g(φ_s x) ds)`, with
`t` over the real line; then `u(φ_h x) − u(x) = ∫₀ʰ g(φ_s x) ds`. The function `u` is a supremum of
countably many continuous functions, those with rational `t`. By Baire's theorem it has a point of
continuity. The set of points with oscillation at least `ε` is closed and invariant, so it is empty.
The proof for homeomorphisms is the same with sums.

*Needs:* Mathlib `nonempty_omegaLimit`, `Flow.isInvariant_omegaLimit`, `dense_iInter_of_isOpen`,
`lowerSemicontinuous_ciSup`.

**Checks.**
- The flow `z + t` on the circle and `g = cos 2πz`: the integrals are bounded by `1/π`, and
  `u = sin(2πz)/(2π)`.
- `g = 1`: the integrals are `t`, and there is no solution on a compact space.
- Negative control for dense orbits: for the flow that fixes every point of `[0, 1]`, `g(x) = x` and
  `x₀ = 0`, the integrals at `x₀` are zero, but only `g = 0` has a solution.

### 2.2 Periodic flows

- **The weighted integral over a period** (`inv_smul_integral_smul_add_eq_centeredPrimitive`): let
  `T > 0`, and let `h : ℝ → E` be continuous with period `T` and values in a real Banach space. For
  every `t`, `T⁻¹ ∫₀ᵀ s h(s + t) ds` is the sum of Tau Ceti's `centeredPrimitive T h t` and `T/2`
  times the mean of `h`.
- **Derivative along the orbit** (prose): so the derivative of `T⁻¹ ∫₀ᵀ s h(s + t) ds` in `t` is
  `h(t)` minus the mean of `h`, and when the mean is zero the weighted integral is the periodic
  primitive of `h` with mean zero.
- **Continuous solutions** (`exists_continuous_hasDerivAt_iff_of_periodic`): let `φ` be a flow on
  any topological space with `φ_T = id`, `T > 0`, and `g` continuous with values in a real Banach
  space. A continuous `u` with the derivative `g` along the flow exists if and only if
  `∫₀ᵀ g(φ_s x) ds = 0` for every `x`.
- **Differentiable solutions on the torus** (`exists_contDiff_isFlowSolution_iff_of_periodic`): if
  `Tw ∈ ℤᵈ`, `T > 0`, and `g` is `C^k` with values in a real Banach space, `0 ≤ k ≤ ∞`, then a `C^k`
  solution exists if and only if the integrals of `g` over all closed orbits, `∫₀ᵀ g(z + sw) ds`,
  are zero. There is no loss of derivatives.

For `w = (p/q, 1)` one can take `T = q`. In the theory of magnetic fields the condition is known as
Newcomb's (D'haeseleer et al., (4.10.4), p. 94, and p. 95).

The weighted integral is a formula on the points of the space: with `h(s) = g(φ_s x)` it gives a
function of `x` without the choice of a starting point on each orbit. This is why the solution
inherits continuity and smoothness from `g` and `φ`, also at fixed points of the flow. For a
homeomorphism with `φᵐ = id` the corresponding weighted sum is in Tau Ceti,
`Dynamics/BirkhoffSum/Cyclic`.

*Proof route.* For the first target, `T⁻¹ ∫₀ᵀ s h(s + t) ds = T⁻¹ ∫_t^{t+T} (r − t) h(r) dr`, whose
derivative is `h(t + T) − T⁻¹ ∫_t^{t+T} h(r) dr`, that is `h(t)` minus the mean. By Fubini's theorem
its mean over a period is `T/2` times the mean of `h`. Conclude with Tau Ceti's
`eq_centeredPrimitive_of_hasDerivAt`. A solution for a flow is `u(x) = T⁻¹ ∫₀ᵀ s g(φ_s x) ds`, since
`u(φ_t x)` is the weighted integral of `h(s) = g(φ_s x)` at `t`. It is continuous on every
topological space by Mathlib's
`intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'`. Conversely,
`∫₀ᵀ g(φ_s x) ds = u(φ_T x) − u(x) = 0`. On the torus differentiate under the integral.

*Needs:* Mathlib `intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'`,
`ContDiff.parametric_integral`; Tau Ceti `Analysis/ODE/PeriodicAveraging/Primitive`,
`Dynamics/Ergodic/LinearTorusFlow`.

**Checks.**
- `h = 1`: the weighted integral is `T/2` for every `t`, and the centered primitive is zero. The
  term with the mean cannot be left out.
- `w = (1, 1)`, `T = 1`, `g = sin 2π(2θ − ζ)`: the formula gives `−cos 2π(2θ − ζ)/(2π)`; at
  `(0.13, 0.41)` both are `−0.0935489`.
- `w = (1, 1)`, `g = sin 2π(θ − ζ)`: the integral over the orbit of `(θ, ζ)` is `sin 2π(θ − ζ)`, not
  zero.
- The number `T` need not be the least period: for `T = 2` in the second check the formula gives the
  same solution.

### 2.3 Square integrable solutions

- **Criterion** (`exists_memLp_two_solution_iff`): for `g ∈ L²(𝕋ᵈ)` there is an `f ∈ L²` whose
  difference quotients along the flow converge to `g` in `L²` if and only if `ĝ(n) = 0` for all `n`
  with `n · w = 0`, and the sum of `|ĝ(n)|²/(n · w)²` over the other `n` is finite.

*Proof route.* The coefficient of the difference quotient at `n` is `f̂(n)(e^{2πi t(n·w)} − 1)/t`,
with absolute value at most `2π |n · w| |f̂(n)|`. Use Parseval's identity and dominated convergence.
In the other direction define `f` by its coefficients.

*Needs:* §1.1; Mathlib `UnitAddTorus.hasSum_sq_mFourierCoeff`, `UnitAddTorus.mFourierBasis`.

**Checks.**
- `w = 0`: the criterion says `ĝ = 0`, and the difference quotients are zero.
- `d = 1`, `w = 1`: the criterion is that the mean is zero, since then `|ĝ(n)|²/n² ≤ |ĝ(n)|²`.
- Negative control: §5.1 has smooth functions `g` with mean zero, for nonresonant `w`, for which the
  sum is infinite.

## Layer 3: Diophantine vectors

### 3.1 The exponent

A vector `w` satisfies `IsDiophantine c τ w` when `|n · w| ≥ c ‖n‖^{−τ}` for all `n ≠ 0`
(Broer–Takens, Definition 5.4, p. 193; Siegel–Moser, §36, (3), p. 260). It is called Diophantine
when this holds for some `c > 0` and some `τ`.

- **Lower bound** (`card_sub_one_le_of_isDiophantine`): if `d ≥ 2`, `c > 0` and
  `IsDiophantine c τ w`, then `τ ≥ d − 1`.
- **Exponent of a linear form** (`exists_isDiophantine_option_iff_linearFormExponent_ne_top`): if
  `(1, θ)` is nonresonant, it is Diophantine if and only if Tau Ceti's `linearFormExponent θ`, an
  element of `[0, ∞]`, is finite.
- **Two dimensions** (prose): for irrational `ι` the vector `(ι, 1)` is Diophantine if and only if
  `ι` is not a Liouville number. This is the preceding target with Tau Ceti's
  `linearFormExponent_eq_top_iff`.
- **Invariance** (prose): `sw` is Diophantine for `s ≠ 0`, with the constant `|s| c`, and so is `Aw`
  for an integer matrix `A` with nonzero determinant, with the same exponent and another constant.
  The second statement holds because `n · Aw = Aᵀn · w`.

*Proof route.* A Diophantine vector is nonresonant. For the first target divide by a coordinate of
`w` that is not zero; the lower bound `d − 1` for the exponent of a linear form in `d − 1` variables
is Tau Ceti's `card_le_linearFormExponent`, and with `|n · w| ≥ c ‖n‖^{−τ}` no exponent above
`max(τ, 0)` has infinitely many solutions. This is also one half of the second target. For the other
half let the exponent be less than a real number `σ`. Then `0 < |n · (1, θ)| ≤ ‖n‖^{−σ}` has
finitely many solutions, and on these the divisor is not zero, so a small `c` serves for all `n`.

*Needs:* Mathlib `Liouville`; Tau Ceti `NumberTheory/DiophantineApproximation/LinearFormExponent`.

**Checks.**
- `(√2, 1)` satisfies the condition with `τ = 1` and `c = √2 − 1`, because `|k² − 2m²| ≥ 1` and
  `|k| + √2 |m| ≤ (1 + √2) ‖(m, k)‖`. Equality holds at `(1, −1)`.
- `(1/2, 1)` has the resonance `(2, −1)` and satisfies the condition for no `c > 0`.
- For `ι = Σ 10^{−j!}` and `m = 10^{j!}` the least `|mι + k|` is about `m^{−j}`: the exponents are
  `2`, `3`, `4` for `j = 2, 3, 4`.
- Negative control for `d ≥ 2`: for `d = 1` and `w = 1` the condition holds with `τ = −1` and
  `c = 1`.

### 3.2 Measure and category

- **Almost all vectors** (`ae_exists_isDiophantine`): if `τ > d − 1`, then for almost every `w ∈ ℝᵈ`
  there is a `c > 0` with `IsDiophantine c τ w` (Arnold, §12, Lemma 3, p. 116, for one number;
  Broer–Takens, Lemma 5.5, p. 193; Siegel–Moser, p. 261).
- **Generic vectors** (`eventually_residual_not_isDiophantine`): if `d ≥ 2`, the vectors that are
  nonresonant and not Diophantine form a residual set (compare Broer–Takens, Exercise 5.15, p. 204).

*Proof route.* In a ball of radius `R` the set where `|n · w| < c ‖n‖^{−τ}` has measure at most
`C R^{d−1} c ‖n‖^{−τ−1}`. The sum over `n ≠ 0` is finite for `τ + 1 > d`, and it tends to zero with
`c`. For the second target, the set of `w` with `0 < |n · w| < ‖n‖^{−j}/j` for some `n` is open. It
is dense, since it has points near every vector with a resonance, and these vectors are dense for
`d ≥ 2`. A vector in all these sets, `j ≥ 1`, is not Diophantine, but it may still have a resonance
`n'` other than the vectors `n` that were used. So intersect also with the complements of the
countably many hyperplanes `n · w = 0`, `n ≠ 0`, which are open and dense.

*Needs:* §3.1; Mathlib `residual`, `dense_iInter_of_isOpen`; Tau Ceti
`Algebra/Module/ZLattice/Summable`.

**Checks.**
- `d = 1`: every `w ≠ 0` is Diophantine with `τ = 0`, `c = |w|`, and the second target fails, which
  is the reason for `d ≥ 2`.
- `d = 2`: with §3.1 the two targets say that the Liouville numbers are a null set and residual, as
  in Mathlib.
- Negative control for `τ > d − 1`: for `τ < d − 1` and `d ≥ 2` no vector qualifies, by §3.1.
- Negative control for the hyperplanes: with `ι = Σ 10^{−j!}` the vector `(ι, 1, 1)` has arbitrarily
  small nonzero divisors of every order, and the resonance `(0, 1, −1)`.

### 3.3 Algebraic vectors

- **Number fields** (`exists_isDiophantine_of_mem_intermediateField`): let `F ⊆ ℝ` be a field of
  finite degree `D` over `ℚ`, and let the coordinates of `w` be elements of `F` that are linearly
  independent over `ℚ`. Then `w` is Diophantine with `τ = D − 1`.

If `d ≥ 2` and the coordinates are a basis of `F`, then `D = d` and the exponent is the least
possible one. The Subspace theorem of DiophantineApproximationAndTranscendence gives every exponent
above `d − 1`, without an effective constant; the present target is elementary. For
`w = (1, α, …, α^{d−1})` it is Liouville's inequality for integer polynomials, in Tau Ceti
`NumberTheory/DiophantineApproximation/Mahler/Exponent`.

*Proof route.* Let `M` be a common denominator, so that `γ = M (n · w)` is an algebraic integer, not
zero for `n ≠ 0`. The product of its `D` conjugates is a nonzero integer, and each of the other
`D − 1` conjugates is at most `C ‖n‖`.

*Needs:* §3.1; Mathlib `Algebra.norm_eq_prod_embeddings`, `Algebra.isIntegral_norm`.

**Checks.**
- `(1, ∛2, ∛4)`: `D = 3` and `τ = 2`. For coefficients up to `150` the least value of `|n · w| ‖n‖²`
  is about `0.158`.
- `(1, √2, √3)`: `D = 4`, so the target gives `τ = 3`, although `d − 1 = 2`. For coefficients up to
  `60` the least value of `|n · w| ‖n‖³` is about `0.318`.
- Negative control for linear independence: `(1, √2, 1 + √2)` has the resonance `(1, 1, −1)`.

## Layer 4: Diophantine directions

### 4.1 Differentiable data

Let `IsDiophantine c τ w` with `c > 0`.

- **Finitely many derivatives** (`exists_contDiff_isFlowSolution`): let `0 ≤ k < K` be integers with
  `K > k + τ + d/2`. Every `g ∈ C^K` with mean zero has a solution `f ∈ C^k` with mean zero, and the
  derivatives of `f` of order at most `k` are bounded by `C` times the supremum of the `K`-th
  derivative of `g`. The constant `C` depends on `c`, `τ`, `d`, `k` and `K` only.
- **Smooth data** (`exists_smooth_isFlowSolution_iff`): a smooth `g` has a smooth solution if and
  only if its mean is zero (Katok–Hasselblatt, proof of Proposition 2.9.5, pp. 103–104, for
  translations of the circle).
- **Sobolev norms** (prose): let `τ ≥ 0`, let `g` be smooth with mean zero, and let `f` be the
  smooth solution with mean zero. For every real `s`, with `|n|` the Euclidean norm,
  `Σ (1 + |n|²)^s |f̂(n)|² ≤ (2πc)⁻² Σ (1 + |n|²)^{s+τ} |ĝ(n)|²`. In this scale the loss is `τ`
  derivatives.

*Proof route.* Define `f` by `f̂(n) = ĝ(n)/(2πi n·w)` for `n ≠ 0`. By Parseval's identity for the
derivatives of order `K`, the sum of `‖n‖^{2K} |ĝ(n)|²` is at most a constant times the square of
the supremum of the `K`-th derivative. The terms of the series for a derivative of order `j ≤ k` are
at most a constant times `‖n‖^{k+τ} |ĝ(n)|`. By the Cauchy–Schwarz inequality their sum is finite,
since `‖n‖^{2(k+τ−K)}` is summable over `ℤᵈ`, `n ≠ 0`.

For `k = 0` the function `f` is only continuous, and its derivative along `w` is found on the
orbits. The sum of `|ĝ(n)|` is finite, since `K > d/2`: for `d ≥ 2` one has `τ ≥ d − 1` by §3.1, and
for `d ≤ 1` one has `K ≥ 1`. So the Fourier series of `g` converges to `g` absolutely and uniformly,
by `UnitAddTorus.hasSum_mFourier_series_of_summable`. For fixed `z` the terms `f̂(n) e_n(z + tw)`
have the derivatives `ĝ(n) e_n(z + tw)` in `t`, with absolute values at most `|ĝ(n)|`, and Mathlib's
`hasDerivAt_tsum` gives the derivative `g(z)` of `t ↦ f(z + tw)` at `t = 0`.

*Needs:* §§1.1, 3.1; Mathlib `contDiff_tsum`, `hasDerivAt_tsum`,
`UnitAddTorus.hasSum_sq_mFourierCoeff`, `UnitAddTorus.hasSum_mFourier_series_of_summable`; Tau Ceti
`Analysis/Fourier/Torus/Smooth`, `Analysis/Fourier/Torus/Decay`, `Algebra/Module/ZLattice/Summable`.

**Checks.**
- `d = 1`, `w = 1`: the solution is the periodic primitive with mean zero.
- For `w = ((1 + √5)/2, 1)` and the mode `n = (610, −987)` the amplitude of `f` is `217.1` times
  that of `g`; for `(8, −13)` it is `2.86` times. The ratio grows like `‖n‖`, so the loss of one
  derivative in the Sobolev scale is attained.
- Negative control for the mean of `g`: `g = 1` satisfies all other hypotheses and has no solution.
- Negative control for the mean of `f`: for `g = 0` every constant is a solution, and a constant
  that is not zero violates the bounds for `f`.

### 4.2 Analytic data

- **Strips** (`exists_differentiableOn_strip_solution`): let `IsDiophantine c τ w` with `c > 0`,
  `τ ≥ 0`, and let `G` be holomorphic on the strip `|Im zᵢ| < ρ` of `ℂᵈ`, with period one in each
  variable, `|G| ≤ M` and mean zero. For `0 < δ < ρ` there is a periodic holomorphic `F` on the
  strip of width `ρ − δ` with `∂_w F = G` there and `|F| ≤ C M δ^{−(τ+d/2)}`. The constant depends
  on `c`, `τ` and `d` only (compare Arnold, §12, Lemma 4, p. 117, for rotations of the circle;
  Broer–Takens, Theorem 5.7, p. 195, without the bound).

The bound is a fixed power of `δ`. This is what the iterations of perturbation theory use. The
exponent `τ + d/2` is not claimed to be the best one.

*Proof route.* Moving the domain of integration by Cauchy's theorem gives the Fourier coefficients
of `x ↦ G(x + iy)`. Parseval's identity for `yᵢ = ±ρ'`, `ρ' < ρ`, and the sum over the `2ᵈ` choices
of the signs give `Σ |Ĝ(n)|² e^{4πρ|n|₁} ≤ 2ᵈ M²`, with `|n|₁` the sum of the `|nᵢ|`. On the smaller
strip the terms of the series for `F` are at most `|Ĝ(n)| e^{2π(ρ−δ)|n|₁} ‖n‖^τ/(2πc)`. By the
Cauchy–Schwarz inequality it remains that the sum of `‖n‖^{2τ} e^{−4πδ|n|₁}` over `n ≠ 0` is at most
`C δ^{−(2τ+d)}`, for every `δ > 0`. For fixed `y` in the smaller strip the coefficients
`Ĝ(n) e^{−2πn·y}` of `x ↦ G(x + iy)` are summable by the same estimate. So the Fourier series of `G`
converges to `G` there, and the series of `F` may be differentiated term by term.

*Needs:* §4.1; Mathlib `UnitAddTorus.hasSum_sq_mFourierCoeff`,
`UnitAddTorus.hasSum_mFourier_series_of_summable`,
`Complex.integral_boundary_rect_eq_zero_of_differentiableOn`.

**Checks.**
- For `d = 1` and `τ = 1` the sum of `n² e^{−4πδ|n|}` over `n ≠ 0`, times `δ³`, is `0.002014` at
  `δ = 0.05` and `0.002016` at `δ = 0.01`; the limit is `1/(16π³)`.
- For large `δ` the sum decreases like `e^{−4πδ}`, so the bound holds with one constant for all `δ`.
  The term `n = 0`, which would spoil this, is absent since the mean of `G` is zero.
- Negative control for `δ = 0`: for `w = (√2, 1)` and `G = M e^{−2πρ|n|₁} e_n` the bound of `F` on
  the strip of width `ρ − δ` is `M e^{−2πδ|n|₁}/(2π|n · w|)`. With `n` from the convergents of `√2`
  and `δ = 1/|n|₁` this grows like `M/δ`.

### 4.3 The condition is necessary

- **Characterization** (`exists_isDiophantine_iff_forall_exists_smooth`): `w` is Diophantine if and
  only if every smooth `g` with mean zero has a smooth solution (Katok–Nitica, p. 135, states this
  alternative for rotations of the circle).

*Proof route.* One direction is §4.1. If `w` has a resonance `n`, then `e_n` has no solution. If `w`
is nonresonant and not Diophantine, use §5.1.

*Needs:* §§1.1, 4.1, 5.1.

**Checks.**
- `d = 1`: both sides hold exactly for `w ≠ 0`.
- `w = (1, 1)`: both sides fail, the right side for `g = sin 2π(θ − ζ)`.
- `d = 0`: both sides hold; the only `g` with mean zero is `0`.

## Layer 5: the obstruction for other directions

In this layer `w` is nonresonant and not Diophantine. By §3.2 this is the generic case for `d ≥ 2`.

### 5.1 Smooth data without a solution

- **Obstruction** (`exists_smooth_forall_not_bounded`): there is a real smooth `g` with mean zero
  such that no integrable `f` satisfies `ĝ(n) = 2πi (n · w) f̂(n)` for all `n`, and such that for
  every `z` the integrals `∫₀ᵗ g(z + sw) ds`, `t > 0`, are unbounded.

So there is no continuous solution, and no solution in `L¹` in the sense of distributions.
Siegel–Moser, §36, pp. 260–261, construct an analytic function for a special `w` with unbounded
integrals along the orbit of `0`.

*Proof route.* Choose distinct `n_j`, no two of them opposite, with `0 < |n_j · w| < ‖n_j‖^{−j}`,
and put `g = Σ 2 (n_j · w) cos 2π(n_j · x)`. The coefficients decrease faster than every power. For
a solution `f` the numbers `|f̂(n_j)|` are all `1/(2π)`, against the Riemann–Lebesgue lemma. If the
integrals at one `z` were bounded, §2.1 would give a continuous solution. The Riemann–Lebesgue lemma
on the torus follows from the density of the trigonometric polynomials in `L¹`, Mathlib's
`UnitAddTorus.span_mFourierLp_closure_eq_top`, and `|f̂(n)| ≤ ‖f‖₁`.

*Needs:* §§1.1, 2.1, 3.1; Mathlib `UnitAddTorus.span_mFourierLp_closure_eq_top`; Tau Ceti
`Analysis/Fourier/Torus/Smooth`, `Analysis/Fourier/Kronecker`.

**Checks.**
- `ι = Σ 10^{−j!}`, `w = (ι, 1)`: the pairs `(10^{j!}, −k_j)` with `k_j` the integer nearest to
  `10^{j!} ι` have divisors of about `10^{−j·j!}`.
- Along an orbit a single term contributes `2 (n_j · w) t cos 2π(n_j · x)` for small `t`, and its
  integral is bounded by `2/π` for all `t`; the sum over `j` is unbounded.
- Negative control: for Diophantine `w` no such `n_j` exist, and §4.1 gives a solution for every
  smooth `g`.

### 5.2 The size of the obstruction

- **Many obstructions** (`exists_sequence_forall_combination`): there are real smooth functions
  `G_0, G_1, …` with mean zero such that no finite linear combination of them, except the trivial
  one, has a continuous solution.

So the quotient of the smooth functions by the derivatives along `w` of smooth functions has
infinite dimension. For Diophantine `w` it has dimension one, by §4.1.

*Proof route.* Divide the sequence `n_j` of §5.1 into infinitely many infinite subsequences and take
one series for each.

*Needs:* §5.1.

**Checks.**
- Every trigonometric polynomial with mean zero has a solution, by §1.1, so each `G_k` has
  infinitely many coefficients that are not zero.
- The derivatives along `w` are dense in the smooth functions with mean zero, by truncation of the
  Fourier series. The obstruction is therefore not given by continuous linear functionals.
- Negative control: for `w = (1, 1)`, a resonant vector, the quotient is also infinite dimensional,
  but there the obstructions are the functionals `g ↦ ĝ(n)`, `n · w = 0`.

## Layer 6: translations and time changes

### 6.1 Translations of the torus

The translation by `α ∈ ℝᵈ` satisfies `IsDiophantineMod c τ α` when `|n · α − k| ≥ c ‖n‖^{−τ}` for
all `n ≠ 0` and all integers `k`.

- **Suspension** (`exists_isDiophantine_option_iff`): the translation by `α` is Diophantine, for
  some `c > 0` and `τ`, if and only if the vector `(1, α)` with `d + 1` coordinates is Diophantine.
- **Smooth solutions** (`exists_smooth_sub_eq_iff`): if `IsDiophantineMod c τ α` with `c > 0` and
  `g` is smooth, then a smooth `f` with `f(z + α) − f(z) = g(z)` exists if and only if the mean of
  `g` is zero (Katok–Hasselblatt, (2.9.7), p. 103; Broer–Takens, Exercises 5.12 to 5.14, pp.
  202–204).
- **Analytic data** (prose): if `IsDiophantineMod c τ α` with `c > 0` and `τ ≥ 0`, the target of
  §4.2 holds with the equation `F(z + α) − F(z) = G(z)` in place of `∂_w F = G`.
- **Obstruction** (prose): let `n · α` be an integer for `n = 0` only, and let `α` satisfy
  `IsDiophantineMod c τ α` for no `c > 0` and `τ`. There is a real smooth `g` with mean zero such
  that no integrable `f` satisfies `ĝ(n) = (e^{2πi n·α} − 1) f̂(n)` for all `n`, and such that for
  every `z` the sums `Σ_{i<m} g(z + iα)`, `m ≥ 0`, are unbounded.

*Proof route.* For the suspension, a divisor `n · α − k` with `|k|` large against `‖n‖` is at least
one, and otherwise the norms of `(k, n)` and `n` are comparable. For the solutions,
`|e^{2πi x} − 1| ≥ 4 |x − k|` for the integer `k` nearest to `x`; continue as in §§4.1 and 4.2. For
the obstruction put `g = Σ_j (e^{2πi n_j·α} − 1) e_{n_j}` plus its complex conjugate, where the
`n_j` are distinct, no two opposite, and `0 < |e^{2πi n_j·α} − 1| < ‖n_j‖^{−j}`, and use the target
for homeomorphisms in §2.1. The condition on `n · α` is the irrationality of the point `toTorus α`
in ProbabilisticAndMetricNumberTheory §2.3. The orbits of the translation are dense by Tau Ceti's
`denseRange_mul_sub_intCast_iff`.

*Needs:* §§2.1, 3.1, 4.1, 4.2, 5.1; Tau Ceti `NumberTheory/DiophantineApproximation/Kronecker`.

**Checks.**
- The constant `4` is attained at `x = 1/2`.
- `d = 1`, `α = 1/2`: the translation is not Diophantine. For `g = cos 2πz` there is a solution
  `−g/2`; for `g = cos 4πz` there is none, although the mean is zero.
- Negative control for the integers `k`: the number `1`, as a vector with one coordinate, satisfies
  `IsDiophantine 1 0`, but the translation by `1` is the identity.

### 6.2 Flows with variable speed

- **Straightening the speed** (`exists_smooth_conjugation_of_timeChange`): let `w` be Diophantine,
  `u` a smooth positive function on the torus, and `κ` the inverse of the mean of `1/u`. There is a
  smooth real `h` such that `Φ(z) = z + h(z) w` is a bijection of the torus with `1 + ∂_w h > 0`,
  and `Φ` carries every solution of `x' = u(x) w` to an orbit of the linear flow of `κ w`.

The inverse function theorem gives that `Φ` is a diffeomorphism, since the Jacobian determinant of
`Φ` is `1 + ∂_w h`. For `d = 2` this is Proposition 2.9.5 of Katok–Hasselblatt, p. 103, for the flow
under a function. In the coordinates `Φ` the orbits stay straight and the speed is constant. The
target can be read as a choice of coordinates on the torus in which the orbits are straight and an
invariant density is constant.

*Proof route.* Solve `∂_w h = κ/u − 1`, whose mean is zero, by §4.1. Along a solution `x(t)` the
derivative of `x + h(x) w` is `u (1 + ∂_w h) w = κ w`. On each orbit `s ↦ s + h(z + sw)` is an
increasing bijection of the line, so `Φ` is surjective. It is injective: for `d ≥ 2` the vector `w`
has no period, so the parameter on an orbit is unique, and for `d = 1` the map commutes with the
shift of `s` by the period `1/|w|`.

*Needs:* §4.1; Tau Ceti `Dynamics/Ergodic/LinearTorusFlow`.

**Checks.**
- `w = ((1 + √5)/2, 1)` and `1/u = 1 + cos(2π(x₁ − x₂))/2`: `κ = 1` and
  `h = sin(2π(x₁ − x₂))/(4π(w₁ − 1))`. Numerical integration from `(0.1, 0.3)` to `t = 5` gives
  `Φ(x(t)) − Φ(x(0)) − tw` of size `10⁻¹³`, while `x(t) − x(0) − tw` is `(−0.048, −0.030)`.
- `u` constant: `h` is constant and `κ = u`.
- Negative control for the Diophantine condition: for `w = (1, 1)` and the same `u` the orbits are
  closed with the periods `1 + cos(2π(x₁ − x₂))/2`. They differ, so the flow is not conjugate to a
  linear flow of a multiple of `w`.

## Layer 7: families of directions

### 7.1 Solutions across resonances

Let `w(x)` and `g(x, ·)` depend on a parameter `x` in an open interval `I`, with `w` smooth and `g`
smooth in all variables.

- **Division by a function with a simple zero** (`exists_quotient_bound`): let `λ(x₀) = q(x₀) = 0`
  and `|λ'| ≥ β > 0` on an open interval, with `λ` and `q` of class `C^{j+1}`. Then `q = λh` with
  `h` of class `C^j`, and `|h^{(j)}| ≤ C Λ^j β^{−(j+1)} Q`, where `Λ` and `Q` bound the derivatives
  of `λ` and of `q` up to the order `j + 1`, and `C` depends on `j` only.
- **Transversal families** (`exists_contDiffOn_family_solution`): suppose that for every compact
  interval in `I` there are `c > 0` and `τ` with `|n · w(x)| + |n · w'(x)| ≥ c ‖n‖^{−τ}` for all `x`
  in it and all `n ≠ 0`. If `ĝ(x, n) = 0` whenever `n · w(x) = 0`, also for `n = 0`, then there is a
  solution `f(x, ·)` for every `x`, with mean zero, that is smooth in all variables on `I × 𝕋ᵈ`.
- **Two dimensions** (`exists_contDiffOn_solution_of_deriv_ne_zero`): let `w(x) = (ι(x), 1)` with
  `ι' ≠ 0` on `I`. A solution that is smooth in all variables exists if and only if for every `x`
  with `ι(x) = p/q` rational the integrals of `g(x, ·)` over all closed orbits are zero.

No condition is stated for irrational `ι(x)`: the mean of `g(x, ·)` is zero there by continuity,
because the `x` with rational `ι(x)` are dense (D'haeseleer et al., p. 94). The solution also exists
where `ι(x)` is a Liouville number.

*Proof route.* For the first target write `q(x) = (x − x₀) ∫₀¹ q'(x₀ + s(x − x₀)) ds`, and `λ` in
the same way, and differentiate the quotient of the two integrals; the second has the absolute value
at least `β`.

For the second target write `λₙ(x) = n · w(x)`, and use the hypothesis on a compact interval that is
slightly larger than the one on which `f` is estimated. One may take `τ ≥ 0`. Let `ε = c ‖n‖^{−τ}`,
and let `B ‖n‖`, with `B > 0`, bound `|λₙ''|` on the larger interval. If `|λₙ(x)| < ε/2`, then
`|λₙ'| ≥ ε/4` at all points of the larger interval at distance less than `r = ε/(4B‖n‖)` from `x`.
Decrease `r` by a constant factor, the same for all `n`, so that `r` is less than the distance
between the end points of the two intervals. If also `|λₙ(x)| < εr/8`, there is a zero of `λₙ` at
distance less than `r` from `x`, and the first target applies to `ĝ(·, n)/λₙ` on the interval of
radius `r` about `x`, with `β = ε/4`. Elsewhere `|λₙ| ≥ εr/8`, a lower bound by a power of `1/‖n‖`.
Each derivative of the quotient is bounded by finitely many derivatives of `ĝ(·, n)` times a power
of `‖n‖`. Since the coefficients of `g` and all their derivatives in `x` decrease faster than every
power, so do those of `f`. To apply `contDiff_tsum`, which is for the whole space, multiply by a
cutoff function of `x`. In two dimensions `|m ι'|` is bounded below for `m ≠ 0`, and for `m = 0` the
divisor is a nonzero integer.

*Needs:* §§1.1, 2.2, 4.1; Mathlib `contDiff_tsum`,
`hasDerivAt_integral_of_dominated_loc_of_deriv_le`.

**Checks.**
- `ι(x) = x`, `g = x cos 2πθ`: the divisor of the mode is `x`, and `f = sin(2πθ)/(2π)` for all `x`.
- `w` constant and Diophantine: the hypothesis holds with `w' = 0`, and the target is §4.1 with a
  parameter.
- Negative control for the transversality: `w(x) = (x, x², 1)` and `n = (−2, 1, 1)`. At `x = 1` both
  `n · w` and `n · w'` are zero.

### 7.2 Families with a critical point

- **Counterexample** (`not_exists_continuous_solution_of_critical_point`): for `w(x) = (x², 1)` and
  `g = x cos 2πθ` no family of solutions is continuous in all variables.
- **Single parameters** (prose): for every single `x` the same equation has a smooth solution.

*Proof route.* For `x ≠ 0` the solution is `sin(2πθ)/(2πx)` plus a function constant along the flow.
The mode `(1, 0)` has the coefficient `1/(4πi x)`, which is unbounded as `x → 0`. For `x = 0` one
has `g = 0`.

*Needs:* §1.1.

**Checks.**
- The derivative of `x²` vanishes at `x = 0`, where the mode `(1, 0)` is resonant, so the hypothesis
  of §7.1 fails there and nowhere else.
- With `g = x² cos 2πθ` instead, `f = sin(2πθ)/(2π)` is a smooth family: the condition on `g` that
  is needed depends on the order of the zero of the divisor.
- For `ι(x) = x³` and `g = x cos 2πθ` the coefficient of the solution is unbounded as `1/x²`.

## Downstream consumers

- The perturbation theory of integrable Hamiltonian systems and of maps close to a rotation: §§4.2
  and 6.1 are its linear step.
- Averaging along the orbits of a circle action: the weighted integral of §2.2 is the corrector, and
  it is smooth in the starting point, also at fixed points of the action.
- NoncommutativeGeometry, whose Hochschild cohomology of the smooth noncommutative torus uses the
  same condition on `|1 − λⁿ|`: §§3.1 and 6.1.
- Toroidal magnetic fields: the equation for a function with a given derivative along the field on a
  surface with rotational transform `ι` is §§1.1, 2.2, 4.1 and 5.1, on a family of nested surfaces
  §§7.1 and 7.2, and the choice of straight field line coordinates is §6.2.

## Scope and ownership

This roadmap owns the equation `∂_w f = g` on the torus with its solvability and regularity,
Diophantine vectors as a condition on `w`, the theorem of Gottschalk and Hedlund, the formula of
§2.2 for the periodic primitive as a weighted integral over a period, and the applications of these
in Layers 6 and 7. It does not own the following.

- Fourier series of smooth functions, the coefficients of a derivative along `w`, the linear flow,
  its dense orbits and the time average of a nonresonant orbit are in Tau Ceti.
- Ergodicity, mixing and unique ergodicity of flows are ClassicalErgodicTheory §§0.3 and 3.1–3.4.
  Flow coboundaries as perturbations of potentials are ClassicalErgodicTheory §8.5 and
  HyperbolicDynamicsAndThermodynamicFormalism §4.1.
- Dirichlet's theorem, exponents of approximation and badly approximable numbers are
  DiophantineApproximationAndTranscendence §§0.4–0.6, and Liouville's inequality for polynomials is
  SubspaceTheorem §1.2. Irrational points of the torus and Weyl's theorem are
  ProbabilisticAndMetricNumberTheory §§2.3–2.6, and discrepancy is RotationDiscrepancy.
- The mean over a period, the periodic primitives of a function of one variable, and the averaging
  of differential equations with a periodic dependence on a fast time are PeriodicAveragingForODEs.
- Nonlinear problems, such as the linearization of diffeomorphisms of the circle and the persistence
  of invariant tori, are not treated.

## Exact supplier contracts

### From Mathlib

- `UnitAddTorus.mFourierCoeff`, `UnitAddTorus.mFourierBasis`,
  `UnitAddTorus.hasSum_sq_mFourierCoeff`, `UnitAddTorus.hasSum_mFourier_series_of_summable`,
  `UnitAddTorus.span_mFourier_closure_eq_top` and `UnitAddTorus.span_mFourierLp_closure_eq_top`:
  Fourier series and their convergence, Parseval's identity, and the density of the trigonometric
  polynomials (§§1.1, 1.2, 2.3, 4.1, 4.2, 5.1).
- `nonempty_omegaLimit`, `Flow.isInvariant_omegaLimit`, `lowerSemicontinuous_ciSup`, `residual` and
  `dense_iInter_of_isOpen`: limit sets and Baire category (§§2.1, 3.2).
- `Liouville` (§3.1).
- `Algebra.norm_eq_prod_embeddings` and `Algebra.isIntegral_norm`: the norm of an algebraic integer
  (§3.3).
- `Complex.integral_boundary_rect_eq_zero_of_differentiableOn`: Cauchy's theorem on rectangles
  (§4.2).
- `intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'`,
  `ContDiff.parametric_integral`, `hasDerivAt_integral_of_dominated_loc_of_deriv_le`,
  `contDiff_tsum` and `hasDerivAt_tsum`: integrals and series with a parameter (§§2.2, 4.1, 7.1).

### From Tau Ceti

- `Analysis/Fourier/Torus/Decay`: `mFourierCoeff_eq_smul_of_hasDerivAt`, the coefficients of a
  derivative along `w`; `mFourierCoeff_comp_add`, those of a translate; and the bounds of the
  coefficients of a `C^K` function (§§1.1, 4.1).
- `Analysis/Fourier/Torus/Smooth`: smooth functions on the torus, their derivative `lineDeriv` along
  a line, and `tsum_smul_mFourier_mem_smoothFunctions`, series with rapidly decreasing coefficients
  (§§4.1, 5.1).
- `Analysis/Fourier/Torus/Uniqueness`: a continuous function is determined by its coefficients
  (§1.1).
- `Analysis/Fourier/Kronecker`: `denseRange_coe_add_mul_iff`, dense orbits of the linear flow, and
  `tendsto_inv_smul_intervalIntegral`, the time average along one orbit (§5.1).
- `Analysis/ODE/PeriodicAveraging/Primitive`: `PeriodicAveraging.mean`, `centeredPrimitive` and
  `eq_centeredPrimitive_of_hasDerivAt`, the mean and the periodic primitive with mean zero, which
  are PeriodicAveragingForODEs, Layer 1 (§2.2).
- `Dynamics/Ergodic/LinearTorusFlow`: `linearTorusFlow`, the flow itself (§§1.1, 2.2, 6.2).
- `Dynamics/Flow/Deriv`: `Flow.hasDerivAt_apply_flow_iff`, derivatives along an orbit at every time
  (§1.1).
- `Algebra/Module/ZLattice/Summable`: `summable_pi_int_norm_rpow`, sums of negative powers of `‖n‖`
  (§§3.2, 4.1).
- `NumberTheory/DiophantineApproximation/LinearFormExponent`: `linearFormExponent`,
  `card_le_linearFormExponent` and `linearFormExponent_eq_top_iff`, the exponent of
  DiophantineApproximationAndTranscendence §0.5 (§3.1).
- `NumberTheory/DiophantineApproximation/Kronecker`: `denseRange_mul_sub_intCast_iff`, dense orbits
  of translations (§6.1).

## Beyond this roadmap

- The best exponent of `δ` in §4.2, and weaker arithmetic conditions for analytic data.
- The nonlinear iterations of perturbation theory, with the estimate of §4.2 in each step.
- The equation on quotients of other Lie groups by lattices.
- Families `w(x)` with `x` in an open subset of a finite-dimensional space.
- Dependence of the solution on `w` in the sense of Whitney, on the closed set of vectors with fixed
  `c` and `τ`.

## Prior formalization

The Lean project lean-plasma (Braams, Apache 2.0), at commit `800389f`, proves the following for
`d = 2` and `w = (ι, 1)`, with functions on the plane of period `2π`, without `sorry`. Module names
are relative to `Alpha/Mathematics/ForMathlib/`.

- `TorusTransport`: the finite criterion of §1.1, and uniqueness of continuous solutions for
  irrational `ι`.
- `RationalTransport`: the target of §2.2 for differentiable solutions on the torus, for a real `g`.
- `TorusSmallDivisor`: for a real `g` and a natural number `τ`, the smooth case of §4.1, and a
  solution of class `C^k` for `g` of class `C^{k+τ+3}`, without the bound.
- `LiouvilleTransport`: for a Liouville number `ι` a smooth `g` without a bounded solution.
- `TorusShear`: the second target of §7.1 for `w(x) = (x, 1)`, for data given by their Fourier
  coefficients, and §7.2.

## References

- V. I. Arnold, *Geometrical Methods in the Theory of Ordinary Differential Equations*, second
  edition, Springer, 1988; §12.
- H. Broer and F. Takens, *Dynamical Systems and Chaos*, Springer, 2011; §§5.2, 5.5, 5.6.
- W. D. D'haeseleer, W. N. G. Hitchon, J. D. Callen and J. L. Shohet, *Flux Coordinates and Magnetic
  Field Structure*, Springer, 1991; §4.10.
- A. Katok and B. Hasselblatt, *Introduction to the Modern Theory of Dynamical Systems*, Cambridge
  University Press, 1995; §§2.2, 2.9.
- A. Katok and V. Niţică, *Rigidity in Higher Rank Abelian Group Actions*, volume 1, Cambridge
  University Press, 2011; §4.1.
- C. L. Siegel and J. K. Moser, *Lectures on Celestial Mechanics*, Springer, 1995; §36.
