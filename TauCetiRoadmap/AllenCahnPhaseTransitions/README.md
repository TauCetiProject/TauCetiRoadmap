# Roadmap: Allen–Cahn phase transitions

**Summary.** For a double-well potential `W`, a nonnegative function on the line vanishing
exactly at `±1`, the Allen–Cahn equation `Δu = W'(u)` is the Euler–Lagrange equation of the energy
`∫ (|∇u|²/2 + W(u))`. Its solutions with values in `[−1, 1]` model two phases, the regions where
`u` is close to `1` and to `−1`, separated by a transition layer. This roadmap develops the
theory of the equation and of its energy on Euclidean spaces: the one-dimensional heteroclinic
solution, the a priori bounds of Modica, local minimizers and stable solutions, the convergence
of the rescaled energies to the perimeter, the density estimates of Caffarelli and Córdoba, and
the one-dimensional symmetry of monotone solutions in dimensions two and three.

The headline theorems are these.

- *The heteroclinic solution.* There is a unique increasing solution `w₀` of `w'' = W'(w)` on the
  line with `w₀(0) = 0` and limits `±1`; every solution with these limits is a translate of it;
  it converges exponentially to its limits; and for `W(t) = (1 − t²)²/4` it is `tanh(t/√2)`.
- *Modica's inequality.* A bounded solution of `Δu = W'(u)` on the whole space, for `W ≥ 0` of
  class `C²`, satisfies `|∇u|² ≤ 2 W(u)`, and `r^{1−n} ∫_{B_r} (|∇u|²/2 + W(u))` is nondecreasing
  in `r`.
- *The Modica–Mortola theorem.* On a bounded Lipschitz domain the energies
  `∫ (ε|∇u|²/2 + W(u)/ε)` converge, in the sense of `Γ`-convergence in `L¹`, to the constant
  `c_W = ∫_{−1}^{1} √(2W)` times the perimeter of the set `{u = 1}`; and local minimizers of the
  rescaled energies converge to the difference of the indicators of a locally perimeter-minimizing
  set and of its complement.
- *Density estimates.* For a local minimizer `u` on a ball `B_R` with `u(0) ≥ α > −1`, the set
  `{u > β}` fills a fixed fraction of `B_R` for every `β < 1` and all large `R` (Caffarelli–Córdoba).
  Hence the level sets of minimizers converge uniformly to the limit interface.
- *Symmetry in dimensions two and three.* A bounded stable solution in the plane is a function
  of one linear coordinate (Ghoussoub–Gui; Berestycki–Caffarelli–Nirenberg), and so is a bounded
  solution in `ℝ³` that is monotone in one direction (Ambrosio–Cabré;
  Alberti–Ambrosio–Cabré). For `Δu = u³ − u` such a solution is
  `tanh((⟨a, x⟩ − c)/√2)`.

The roadmap builds on [PDE](../PDE/README.md) for maximum principles, Harnack inequalities and
elliptic regularity, on [GeometricMeasureTheory](../GeometricMeasureTheory/README.md) for
functions of bounded variation and perimeter, and on
[MinimalConesAndBernsteinProblem](../MinimalConesAndBernsteinProblem/README.md) for locally
perimeter-minimizing sets, which are the limits of minimizers. It feeds
FlatLevelSetsInPhaseTransitions, which proves that minimizers with asymptotically flat level sets
are one-dimensional and treats dimensions up to eight.

Layer 1 treats the potential and the ordinary differential equation. Layer 2 treats solutions on
open sets and on the whole space: regularity, the bound `|u| ≤ 1`, local minimizers, stability,
Modica's inequality and the monotonicity of the energy ratio. Layer 3 proves the convergence of
the rescaled energies to the perimeter. Layer 4 proves the density estimates and their
consequences for level sets. Layer 5 proves the symmetry theorems in dimensions two and three.

## Conventions

- **Spaces.** `E` is a finite-dimensional real inner product space with Lebesgue measure and
  `n = finrank ℝ E`, as in GeometricMeasureTheory and MinimalConesAndBernsteinProblem;
  `EuclideanSpace ℝ (Fin n)` is one instance. Balls are open, and `ω_k` is the volume of the unit
  ball of `ℝᵏ`.
- **The equation.** `W : ℝ → ℝ` is of class `C²` (`ContDiff ℝ 2 W`) and `W' = deriv W`. A
  *solution* on an open `Ω ⊆ E` is a function `u : E → ℝ` of class `C²` on `Ω` with
  `Δu x = W'(u x)` for `x ∈ Ω`, with Mathlib's Laplacian `Laplacian.laplacian` (notation `Δ`). An
  *entire* solution is one on `E`. A *weak solution* is `u ∈ H¹_loc(Ω)` with `W'(u) ∈ L¹_loc(Ω)` and
  `∫ ⟪∇u, ∇ξ⟫ + W'(u) ξ = 0` for every smooth `ξ` with compact support in `Ω`.
- **Energies.** For `u ∈ H¹_loc(Ω)` and a measurable `A ⊆ Ω`,
  `J(u; A) = ∫_A (‖∇u‖²/2 + W(u))`, the integral of the energy density `‖∇u‖²/2 + W(u)`
  (`energyDensity W u`), an extended nonnegative real when `W ≥ 0`, and for `ε > 0`,
  `J_ε(u; A) = ∫_A (ε ‖∇u‖²/2 + W(u)/ε)`. With `u_ε(x) = u(x/ε)`,
  `J_ε(u_ε; εA) = ε^{n−1} J(u; A)`. The Sobolev spaces are Tau Ceti's (`TauCeti.W1p`), with the
  weak gradient.
- **One-dimensional functions.** A function `u` on `E` is *one-dimensional*
  (`IsOneDimensional u`) when `u x = g ⟪a, x⟫` for a unit vector `a` and a function `g` on the
  line.
- **The model potential.** `W₀(t) = (1 − t²)²/4`, with `W₀'(t) = t³ − t`.
- **Constants.** A constant "depending on `W`" depends on `W` restricted to `[−1, 1]`, through a
  bound for `W''`, the values `W''(±1)` and a modulus of continuity of `W''` there, and a positive
  lower bound for `W` on each compact subinterval of `(−1, 1)`. Statements about functions with
  values in `[−1, 1]` use `W` on `[−1, 1]` only.

## Layer 1: the potential and the heteroclinic solution

### 1.1 Double-well potentials

`W : ℝ → ℝ` is a **double-well potential** (`IsDoubleWell W`) when `W` is of class `C²`, `W ≥ 0`,
`W t = 0` exactly for `t = 1` and `t = −1`, and `W''(1) > 0`, `W''(−1) > 0`. These are the
hypotheses of Savin (2009, §2) and of Caffarelli–Córdoba on the restriction to `[−1, 1]`. Prove:

- `W'(±1) = 0`; there are `δ, c, C > 0` with `c (1 − |t|)² ≤ W(t) ≤ C (1 − |t|)²` for
  `1 − δ ≤ |t| ≤ 1 + δ`, and `W'` is increasing on `[−1, −1 + δ]` and on `[1 − δ, 1]`.
- For every nonnegative `W` of class `C²` and every bounded interval `I` there is `C_I` with
  `W'(t)² ≤ C_I W(t)` on `I` (Glaeser's inequality); hence `√(2W)` is locally Lipschitz.
- `φ_W(t) = ∫_0^t √(2W)` is `C¹` and strictly increasing, and the *surface tension*
  (`surfaceTension W`) is `c_W = φ_W(1) − φ_W(−1) = ∫_{−1}^{1} √(2W) > 0`.
- `W₀` is a double-well potential, `√(2W₀(t)) = (1 − t²)/√2` on `[−1, 1]`, and `c_{W₀} = 2√2/3`.

*Needs:* Mathlib `ContDiff`, `deriv`, `intervalIntegral`, the fundamental theorem of calculus.

**Checks.**
- `W(t) = (1 − t²)²` is a double-well potential with `c_W = 4√2/3`, twice that of `W₀`.
- `W(t) = (1 − t²)⁴` vanishes at `±1` with `W''(±1) = 0`: it is excluded, and for it the
  heteroclinic solution approaches `±1` at a polynomial rate, so the exponential statement of
  §1.2 would fail.
- `W(t) = 1 + cos(πt)` vanishes at every odd integer: it is excluded by the zero set.

### 1.2 The heteroclinic solution

Let `W` be `C²`. Prove:

- *First integral.* For a `C²` solution `g` of `g'' = W'(g)` on an interval, `g'²/2 − W(g)` is
  constant.
- *Existence and uniqueness* (`existsUnique_heteroclinic`). For a double-well potential `W` there
  is a unique `C¹` function `w₀ : ℝ → ℝ` with `w₀' = √(2 W(w₀))` and `w₀(0) = 0`. It is of class
  `C³`, strictly increasing, has values in `(−1, 1)`, tends to `±1` at `±∞`, and solves
  `w₀'' = W'(w₀)`. If `W` is even, `w₀` is odd. Route: `√(2W)` is Lipschitz on `[−1, 1]` (§1.1),
  vanishes at `±1` and is positive between, so `x' = √(2W(x))` has a strictly increasing solution
  on `ℝ` with values in `(−1, 1)` and limits `±1`, unique up to translation; translate it to
  vanish at `0`.
- *Classification* (`exists_eq_heteroclinic_comp_sub`). For a double-well potential `W`, every
  `C²` solution `g` of `g'' = W'(g)` on `ℝ` with `g(t) → 1` as `t → +∞` and `g(t) → −1` as
  `t → −∞` is `w₀(· − a)` for a unique `a`. Route: the first integral is a constant `c`,
  `g'² → 2c` at both ends, and boundedness of `g` forces `c = 0`; a zero of `g'` would be a point
  where `g = ±1` and `g' = 0`, so `g` constant by uniqueness for the second-order equation. Hence
  `g' = √(2W(g))`, and the uniqueness up to translation gives `a`.
- *Monotone solutions for the model potential* (`exists_eq_tanh_of_deriv_pos`). Every `C²`
  solution `g` of `g'' = g³ − g` on `ℝ` with `|g| ≤ 1` and `g' > 0` is `tanh((t − c)/√2)` for some
  `c`. Route: the limits `ℓ_±` exist, `g'` and `g''` tend to `0`, so `W₀'(ℓ_±) = 0` and
  `W₀(ℓ_−) = W₀(ℓ_+)`; among `−1, 0, 1` this leaves `ℓ_± = ±1`.
- *Exponential convergence* (`exists_one_sub_le_mul_exp_neg` for the bound on `1 − w₀`). For a
  double-well potential and every `μ < √(W''(1))` there is `C` with `1 − w₀(t) ≤ C e^{−μt}` and
  `w₀'(t) ≤ C e^{−μt}` for `t ≥ 0`; for every `μ > √(W''(1))` there is `c > 0` with
  `1 − w₀(t) ≥ c e^{−μt}` for `t ≥ 0`; and the same at `−∞` with `W''(−1)`.
- *Energy.* For `v` absolutely continuous on `[a, b]`,
  `∫_a^b (v'²/2 + W(v)) ≥ |φ_W(v(b)) − φ_W(v(a))|`, for every nonnegative `C²` potential; and
  `∫_ℝ (w₀'²/2 + W(w₀)) = c_W`.
- For `W₀`: `w₀(t) = tanh(t/√2)`.

*Needs:* §1.1; Mathlib's Picard–Lindelöf theorem and Grönwall's inequality, `Real.tanh`; Tau Ceti
`TauCeti.exists_isIntegralCurve_tendsto_of_pos`,
`TauCeti.exists_eq_comp_add_of_isIntegralCurve_of_tendsto`.

**Checks.**
- `tanh(t/√2)` has derivative `(1 − tanh²(t/√2))/√2 = √(2 W₀(tanh(t/√2)))`, and
  `1 − tanh(t/√2) ~ 2 e^{−√2 t}`, with `√(W₀''(1)) = √2`.
- Without the limits the classification fails for the model potential when monotonicity is
  dropped: `g ≡ 0` and the periodic solutions oscillating about `0` are solutions with `|g| < 1`.
- A double-well potential can have two further local minima, at `±1/2`, of the same height
  `h > 0`, with `W > h` between them. Then there is an increasing solution with limits `±1/2`,
  constructed as `w₀` was with `W − h` on `[−1/2, 1/2]`: for a general double-well potential a
  monotone solution with `|g| ≤ 1` need not be a translate of `w₀`, and the statement for the
  model potential uses its critical values.

### 1.3 The linearized operator

Let `W` be a double-well potential. Prove, for the quadratic form
`Q(ξ) = ∫_ℝ (ξ'² + W''(w₀) ξ²)` on `H¹(ℝ)`:

- `Q(ξ) = ∫_ℝ w₀'² (ψ')²` for smooth compactly supported `ξ = w₀' ψ`; hence `Q ≥ 0`, and
  `Q(ξ) = 0` only for multiples of `w₀'`, which belongs to `H¹(ℝ)` and satisfies
  `(w₀')'' = W''(w₀) w₀'`.
- *Spectral gap.* There is `λ > 0` with `Q(ξ) ≥ λ ∫ ξ²` for every `ξ ∈ H¹(ℝ)` with
  `∫ ξ w₀' = 0`. Route: `W''(w₀) ≥ κ > 0` outside a compact interval; a minimizing sequence on
  the unit sphere of the orthogonal complement either concentrates at infinity, where the form
  is at least `κ`, or has a nonzero weak limit that is a minimizer.
- For `W₀`: `W₀''(w₀(t)) = 2 − 3 sech²(t/√2)`, the best constant is `λ = 3/2`, attained by
  `sech(t/√2) tanh(t/√2)`.

*Needs:* §1.2; Mathlib `Real.cosh`, `Real.tanh`; Tau Ceti `TauCeti.W1p`.

**Checks.**
- `ξ = sech(s) tanh(s)`, `s = t/√2`, is odd and `w₀'` is even, so they are orthogonal, and
  `−ξ'' + (2 − 3 sech² s) ξ = (3/2) ξ`: in the variable `s` the operator is
  `(−∂_s² − 6 sech² s)/2 + 2`, and `−∂_s² − 6 sech² s` has eigenvalue `−1` on `sech s tanh s`.
- `w₀'` itself: `−∂_s² − 6 sech² s` has eigenvalue `−4` on `sech² s`, giving `−4/2 + 2 = 0`.

## Layer 2: solutions, minimizers and a priori bounds

### 2.1 Regularity and the bound by one

Let `W` be `C²`. Prove:

- *Regularity.* A bounded weak solution on `Ω` is a solution, of class `C^{2,α}` locally for
  every `α < 1`, and its first derivatives are in `W^{2,p}_loc` for every `p < ∞` and are weak
  solutions of the linearized equation `Δv = W''(u) v`.
- *Interior estimates.* For a solution on `B_2(x)` with `|u| ≤ M`,
  `|∇u| + |D²u| ≤ C` on `B_1(x)` and `[D²u]_{α; B_1(x)} ≤ C`, with `C` depending on `n`, `α`, `M`
  and bounds for `W'` and `W''` on `[−M, M]`. In particular a bounded entire solution has bounded
  first and second derivatives.
- *Compactness.* A sequence of solutions on balls `B_{R_k}(0)`, `R_k → ∞`, with a common bound has
  a subsequence converging in `C²` on compact sets to an entire solution.
- *The bound by one.* If `W' > 0` on `(1, ∞)` and `W' < 0` on `(−∞, −1)`, every bounded entire
  solution has `|u| ≤ 1`. Route: at a sequence where `u` approaches its supremum `M > 1`, a limit
  of translates has an interior maximum `M`, where `Δ ≤ 0 < W'(M)`.
- *Strong maximum principle.* If `W'(1) = W'(−1) = 0` and `u` is a solution with `|u| ≤ 1` on a
  connected open `Ω`, then `|u| < 1` in `Ω`, or `u ≡ 1`, or `u ≡ −1`. Route: `v = 1 − u ≥ 0`
  solves `Δv = c v` with `c = (W'(1) − W'(u))/(1 − u)` bounded.
- *Comparison of solutions.* If `u₁ ≤ u₂` are solutions on a connected open `Ω`, then `u₁ < u₂`
  in `Ω` or `u₁ ≡ u₂`.

*Needs:* PDE §3.2, §5.1, §5.6, §5.7.

**Checks.**
- For `W₀` the hypothesis of the bound by one holds, `t³ − t` being positive on `(1, ∞)`.
- For `W = 0` the equation is Laplace's, the bounded entire solutions are the constants, and the
  bound by one fails: the sign condition on `W'` is used.
- `u = tanh(x₁/√2)` has `|u| < 1` and approaches `±1` without attaining them.

### 2.2 Local minimizers and stable solutions

Let `W` be `C²` and nonnegative with `W(1) = W(−1) = 0`, and `Ω ⊆ E` open. A function
`u ∈ H¹_loc(Ω)` with `W(u) ∈ L¹_loc(Ω)` is a **local minimizer** in `Ω`
(`IsLocalMinimizer W Ω u`) when `J(u; A) ≤ J(u + v; A)` for every open `A` with compact closure in
`Ω` and every `v ∈ H¹₀(A)` (Savin 2009, §2). A solution `u` on `Ω` is **stable** (`IsStable W u`
for `Ω = E`) when
`∫ (‖∇ξ‖² + W''(u) ξ²) ≥ 0` for every smooth `ξ` with compact support in `Ω`. Prove:

- *Truncation.* `J(max(min(v, 1), −1); A) ≤ J(v; A)`; so for `|u| ≤ 1` it suffices to test
  competitors with `|u + v| ≤ 1`, and it suffices to test smooth `v` with compact support in `A`.
- *Existence.* For a ball `B`, and `g ∈ H¹(B)` with `|g| ≤ 1`, `J(·; B)` has a minimizer in
  `g + H¹₀(B)`, with values in `[−1, 1]`; it is a local minimizer in `B`.
- *Minimizers are solutions.* A local minimizer with `|u| ≤ 1` almost everywhere is, after
  modification on a null set, a solution on `Ω`, and it is stable.
- *Invariance.* Local minimality is preserved by isometries of `E`, by `u ↦ −u` when `W` is even,
  by restriction to smaller open sets, and by limits: if `u_k` are local minimizers in `Ω` with
  `|u_k| ≤ 1` converging in `L¹_loc(Ω)` to `u`, then `u` is a local minimizer and the convergence
  is in `C²` on compact sets. Rescaling: `u` is a local minimizer of `J` in `Ω` if and only if
  `x ↦ u(x/ε)` is a local minimizer of `J_ε` in `εΩ`.
- *Stability and positive solutions* (Alberti–Ambrosio–Cabré 2001, Proposition 4.2, for `Ω = E`).
  A solution `u` on `Ω` is stable if and only if there is a
  continuous positive `φ ∈ H¹_loc(Ω)` that is a weak solution of `Δφ = W''(u) φ` in `Ω`. Route:
  for the forward direction, first Dirichlet eigenfunctions of `−Δ + W''(u)` on an exhaustion,
  normalized at a point, with the Harnack inequality; for the converse, test with `ξ²/φ`.
- *Monotone solutions are stable* (Alberti–Ambrosio–Cabré 2001, Corollary 4.3). A solution with
  `∂_e u > 0` on `Ω` for some `e ∈ E` is stable, with `φ = ∂_e u`.

*Needs:* §2.1; PDE §4.4, §5.4; VariationalMethods §1.4.

**Checks.**
- `u ≡ 1` and `u ≡ −1` are local minimizers, with zero energy.
- For `W₀`, `u ≡ 0` is a solution that is not stable: `W₀''(0) = −1`, and a test function `ξ`
  spread over a large ball has `∫ ‖∇ξ‖² < ∫ ξ²`.
- For `W₀` in dimension one, the periodic solutions oscillating about `0` are not stable, their
  derivative being a sign-changing solution of the linearized equation on a line.

### 2.3 Modica's inequality

Prove Modica's theorem (`norm_gradient_sq_le_two_mul`; Modica 1985): for `W` of class `C²` with
`W ≥ 0` on `ℝ` and every bounded entire solution `u`,

`‖∇u x‖² ≤ 2 W(u x)` for all `x ∈ E`;

and if `W(u x₀) = 0` at one point `x₀`, then `u` is constant. Route: `P = ‖∇u‖² − 2W(u)` satisfies
`‖∇u‖² ΔP ≥ ‖∇P‖²/2 + 2 W'(u) ⟪∇u, ∇P⟫`; at a sequence approaching `sup P > 0` a limit of
translates (§2.1) attains an interior positive maximum where `∇u ≠ 0`, and the strong maximum
principle makes `P` constant there, against boundedness of `u` along a gradient line. For the
second statement, `W(u x₀) = 0` gives `∇u x₀ = 0`; along any line through `x₀`,
`|d/dt W(u)| ≤ |W'(u)| ‖∇u‖ ≤ C W(u)` by §1.1 and the first statement, and Grönwall's inequality
gives `W(u) ≡ 0`, so `∇u ≡ 0`.

*Needs:* §1.1, §2.1; PDE §3.2.

**Checks.**
- `u = w₀(⟪a, x⟫)` with `‖a‖ = 1`: equality, by `w₀' = √(2W(w₀))`.
- For `W(t) = −t²/2`, which is not nonnegative, `u = sin x₁` is a bounded entire solution of
  `Δu = −u` with `‖∇u‖² = cos² x₁ > −sin² x₁ = 2W(u)`: the sign of `W` is used.
- For `W₀` and `u ≡ 0`: `0 ≤ 2 W₀(0) = 1/2`, a strict inequality for a constant solution.

### 2.4 The monotonicity formula and energy bounds

Prove:

- *The Pohozaev identity.* For a solution on a neighbourhood of the closed ball of radius `r`
  about `x`, `W` of class `C²`,
  `∫_{B_r(x)} ((n − 2)‖∇u‖²/2 + n W(u)) = r ∫_{∂B_r(x)} (‖∇u‖²/2 + W(u) − (∂_ν u)²) dHⁿ⁻¹`.
- *Monotonicity* (`monotoneOn_zpow_mul_integral_energyDensity`; Modica 1989). For `W ≥ 0` of class
  `C²` and a bounded entire solution `u`, `r ↦ r^{1−n} J(u; B_r(x))` is nondecreasing on `(0, ∞)`:
  `d/dr (r^{1−n} J(u; B_r(x))) = r^{−n} (r ∫_{∂B_r(x)} (∂_ν u)² dHⁿ⁻¹ + ∫_{B_r(x)} (W(u) − ‖∇u‖²/2)) ≥ 0`,
  the sign by §2.3.
- *Upper bound for minimizers* (Savin survey, Proposition 4.3). Let `W` be as in §2.2. There is
  `C` depending on `n` and
  `sup_{[−1,1]} W` such that every local minimizer `u` with `|u| ≤ 1` in an open set containing
  the closed ball of radius `R + 1` about `x`, `R ≥ 1`, has `J(u; B_R(x)) ≤ C R^{n−1}`. Route:
  compare with `min(u, h)` for `h` equal to `−1` on `B_R(x)` and to `1` outside `B_{R+1}(x)`, with
  `‖∇h‖ ≤ 2`.
- *Lower bound* (Alberti–Ambrosio–Cabré 2001, Theorem 5.1). For a double-well potential and a
  nonconstant entire solution with `|u| ≤ 1` there are `c > 0` and `R₀` with
  `J(u; B_R(0)) ≥ c R^{n−1}` for `R ≥ R₀`. Route: by the monotonicity
  statement `J(u; B_R(0)) ≥ J(u; B_1(0)) R^{n−1}` for `R ≥ 1`, and `J(u; B_1(0)) > 0`: otherwise
  `u` would equal `1` or `−1` on `B_1(0)`, hence everywhere by the strong maximum principle of
  §2.1.

*Needs:* §2.1–§2.3; GeometricMeasureTheory §6.2.

**Checks.**
- `n = 1`, `u = w₀`: `J(u; (−r, r))` increases to `c_W`, and the identity reads
  `d/dr J = w₀'(r)² + w₀'(−r)²`, the interior term vanishing since `W(w₀) = w₀'²/2`.
- `u = w₀(x₁)` in `ℝⁿ`: `r^{1−n} J(u; B_r)` increases to `ω_{n−1} c_W`, between the two bounds.
- A constant solution `u ≡ t` with `W(t) > 0` has `J(u; B_R) = W(t) ω_n Rⁿ`: the upper bound is a
  property of minimizers.

## Layer 3: convergence of the energies to the perimeter

In this layer `W` is a double-well potential. For an open `Ω ⊆ E` and `ε > 0`, `F_ε`
(`rescaledEnergy W Ω ε`) is the functional on `L¹(Ω)` equal to `J_ε(u; Ω)` for `u ∈ H¹(Ω)` and to
`+∞` otherwise, and `F₀` (`interfaceEnergy W Ω`) is equal to `c_W P({u = 1}; Ω)` when `u` has values
in `{−1, 1}` almost everywhere, and to `+∞` otherwise;
both have values in `EReal`, and `P` is `TauCeti.perimeter volume`.

### 3.1 The lower bound

Prove (Modica–Mortola 1977; Modica 1987): for every open `Ω`,
`ε_k → 0` and `u_k ∈ H¹_loc(Ω)` converging in `L¹_loc(Ω)` to `u` with
`liminf J_{ε_k}(u_k; Ω) < ∞`, the limit has values in `{−1, 1}` almost everywhere and

`c_W P({u = 1}; Ω) ≤ liminf J_{ε_k}(u_k; Ω)`.

Route: `∫ W(u_k) ≤ ε_k J_{ε_k}` and Fatou's lemma give `W(u) = 0`; the truncations
`ū_k = max(min(u_k, 1), −1)` converge to `u` in `L¹_loc`; by the inequality of arithmetic and
geometric means and the chain rule, `|D(φ_W ∘ ū_k)|(Ω) ≤ J_{ε_k}(ū_k; Ω) ≤ J_{ε_k}(u_k; Ω)`;
`φ_W ∘ ū_k → φ_W ∘ u = φ_W(−1) + c_W χ_{{u = 1}}` in `L¹_loc`; and the total variation is lower
semicontinuous. No growth condition on `W` is needed.

*Needs:* §1.1, §2.2; GeometricMeasureTheory §3.1, §3.2; Tau Ceti `TauCeti.perimeter_le_liminf`,
`TauCeti.totalVariationOn`, `TauCeti.totalVariationOn_le_liminf`,
`TauCeti.HasWeakFDerivOn.contDiff_comp_of_lipschitzWith`.

**Checks.**
- `n = 1`, `Ω = ℝ`, `u_k(t) = w₀(t/ε_k)`: `J_{ε_k}(u_k; ℝ) = c_W` for every `k`, the limit is the
  sign function and `P({u = 1}; ℝ) = 1`: equality.
- `u_k ≡ 0`: `J_{ε_k} = W(0)|Ω|/ε_k → ∞`, consistent with the limit `0` not having values `±1`.

### 3.2 Compactness

Prove: let `Ω` be open with finite measure, `ε_k → 0` and `sup_k J_{ε_k}(u_k; Ω) < ∞`. If either
the `u_k` are uniformly bounded, or `liminf_{|t| → ∞} W(t)/|t| > 0`, then a subsequence converges
in `L¹(Ω)`, to a function with values in `{−1, 1}` almost everywhere and with
`P({u = 1}; Ω) < ∞` (Modica 1987, under polynomial growth). Route: for `M > 1` let `θ` be
continuous with `0 ≤ θ ≤ 1`, equal to `1` on `[−M, M]` and to `0` off `[−M − 1, M + 1]`, and
`ψ(t) = ∫_0^t θ √(2W)`; `ψ` is `C¹`, Lipschitz, bounded, nondecreasing and strictly increasing on
`[−M, M]`, and by the chain rule `‖∇(ψ ∘ u_k)‖ ≤ √(2W(u_k)) ‖∇u_k‖ ≤ ε_k ‖∇u_k‖²/2 + W(u_k)/ε_k`.
So the `ψ ∘ u_k` are bounded in `BV(Ω)` and in `L^∞`, hence compact in `L¹_loc`; the truncation
`max(min(u_k, M), −M)` is a continuous function of `ψ ∘ u_k`, which gives its convergence almost
everywhere along a subsequence; under the growth condition `∫_{{|u_k| > M}} |u_k| ≤ C ε_k` for
large `M`.

*Needs:* §3.1; GeometricMeasureTheory §3.2; Tau Ceti
`TauCeti.exists_subseq_tendsto_setLIntegral_enorm_sub_of_totalVariationOn_le`,
`TauCeti.HasWeakFDerivOn.contDiff_comp_of_lipschitzWith`.

**Checks.**
- The sequence `u_k = (−1)^k` has bounded energy `0` and no limit: the statement gives a
  subsequence.
- `u_k(t) = sin(kt)` on `(0, 2π)` has no subsequence converging in `L¹`; its energy is at least
  `ε_k⁻¹ ∫_0^{2π} W(sin t) dt`, unbounded: a sequence oscillating between the phases is excluded by
  the energy bound.

### 3.3 The Modica–Mortola theorem

Prove (Modica–Mortola 1977; Modica 1987; Sternberg 1988): for `Ω` bounded and open with
Lipschitz boundary (`Set.IsLipschitzDomain`) and `ε_k → 0` with `ε_k > 0`,

- the functionals `F_{ε_k}` `Γ`-converge to `F₀` in `L¹(Ω)`, in the sense of
  `TauCeti.TendstoGamma` (`tendstoGamma_energy`);
- *recovery sequences.* For `u = χ_F − χ_{Fᶜ}` with `P(F; Ω) < ∞` there are `u_k ∈ H¹(Ω)` with
  `|u_k| ≤ 1`, `u_k → u` in `L¹(Ω)` and `J_{ε_k}(u_k; Ω) → c_W P(F; Ω)`; and they can be chosen
  with `∫_Ω u_k = ∫_Ω u` for every `k`;
- *approximation by smooth sets.* For a measurable `F ⊆ E` with `P(F; Ω) < ∞` there are bounded
  open sets `F_j = {f_j > 0}`, `f_j` smooth on `E` with `0` a regular value and `∂F_j = {f_j = 0}`
  compact, such that `Hⁿ⁻¹(∂F_j ∩ ∂Ω) = 0`, `volume ((F_j ∆ F) ∩ Ω) → 0` and
  `P(F_j; Ω) → P(F; Ω)`;
- *level sets of the signed distance.* Let `G = {f > 0}` be bounded, with `f` smooth on `E`, `0`
  a regular value and `Σ = {f = 0}` nonempty, and let `d` be the signed distance to `Σ`, positive
  on `G`. There is `δ > 0` such that `d` is smooth on `{|d| < δ}` with `‖∇d‖ = 1`, and for every
  open `U` with `Hⁿ⁻¹(Σ ∩ ∂U) = 0` the function `t ↦ Hⁿ⁻¹({d = t} ∩ U)` is bounded on `(−δ, δ)`
  and tends to `Hⁿ⁻¹(Σ ∩ U) = P(G; U)` as `t → 0`;
- *the constrained theorem.* For `|m| < volume Ω`, the restrictions of `F_{ε_k}` to
  `{u | ∫_Ω u = m}` `Γ`-converge to the restriction of `F₀`; so if `u_k` minimizes `F_{ε_k}` under
  the constraint, every `L¹(Ω)` limit point of `u_k` is `χ_F − χ_{Fᶜ}` with `F` minimizing
  `P(·; Ω)` among sets with `volume (F ∩ Ω) = (volume Ω + m)/2`, and
  `F_{ε_k}(u_k) → c_W P(F; Ω)`.

Route for the approximation (Modica 1987; this is where the Lipschitz boundary is used): extend
`χ_F` from `Ω` to a function `ũ` of bounded variation on `E` whose variation does not charge `∂Ω`
(GeometricMeasureTheory §6.3). By the coarea formula on the neighbourhoods of `∂Ω`, for almost
every `t ∈ (0, 1)` the set `G = {ũ > t}` has finite volume and perimeter, agrees with `F` on `Ω`
up to a null set, and its perimeter measure does not charge `∂Ω`. Approximate `G` in volume and
perimeter by bounded open sets of the stated form; since their perimeters converge to `P(G)`,
lower semicontinuity of the perimeter in `Ω` and in the complement of the closure of `Ω` gives
`P(F_j; Ω) → P(G; Ω) = P(F; Ω)`. Finally translate each set by a small vector: `∂Ω` is
Lebesgue-null, since `Hⁿ⁻¹(∂Ω) < ∞` (GeometricMeasureTheory §6.2), so by Fubini's theorem almost
every translate of `∂F_j` meets `∂Ω` in an `Hⁿ⁻¹`-null set.

Route for the signed distance: `d` is the second coordinate of the inverse of the normal
exponential map `(q, r) ↦ q + r ν(q)` of `Σ`, `ν = ∇f/‖∇f‖`, on a tube about `Σ`. For `|t| < δ` the
map `q ↦ q + t ν(q)` is a diffeomorphism of `Σ` onto `{d = t}` whose Jacobian is `1 + O(t)`
uniformly on `Σ`; by the area formula `Hⁿ⁻¹({d = t} ∩ U)` is the integral over `Σ` of this
Jacobian times the indicator of `U` at the image point, which tends to the indicator of `U` off
`∂U`, and dominated convergence applies. The identity `Hⁿ⁻¹(Σ ∩ U) = P(G; U)` is the perimeter of
a regular superlevel set.

Route for the recovery sequence: by the approximation and a diagonal argument it suffices to treat
`F = F_j`. Take `u_ε = w₀(d/ε)` where `|d| < √ε`, `d` the signed distance to `∂F`, joined to `±1`
across `√ε ≤ |d| ≤ 2√ε`. Since `W(w₀) = w₀'²/2` and `‖∇d‖ = 1`, the coarea formula gives
`J_ε(u_ε; Ω) = ∫ w₀'(s)² Hⁿ⁻¹({d = εs} ∩ Ω) ds` over `|s| < ε^{−1/2}`, up to a term that tends to
`0` by the exponential convergence of §1.2; by the level-set statement it tends to
`c_W Hⁿ⁻¹(∂F ∩ Ω) = c_W P(F; Ω)`.

*Needs:* §1.2, §3.1, §3.2; GeometricMeasureTheory §2.3, §2.4, §4.2, §4.3, §6.2, §6.3;
RiemannianManifoldsWithConvexBoundary §4.3; Tau Ceti `TauCeti.TendstoGamma`,
`Set.IsLipschitzDomain`, `MeasureTheory.NullMeasurableSet.exists_smooth_perimeter_approximation`,
`TauCeti.totalVariationOn_eq_lintegral_perimeter`, `TauCeti.perimeter_le_liminf`; Mathlib
`MeasureTheory.lintegral_lintegral_swap`, `MeasureTheory.tendsto_integral_of_dominated_convergence`.

**Checks.**
- For `Ω = (−1, 1) ⊆ ℝ` and `F = (0, 1)`, the recovery sequence is `w₀(t/ε)` cut off, with energy
  tending to `c_W = c_W P(F; Ω)`.
- The limit ignores the part of the boundary of `F` on the boundary of `Ω`: for `F = Ω`,
  `F₀ = 0`, attained by `u_k ≡ 1`.
- Without the factor `c_W` the theorem is false for `W₀`, for which `c_W = 2√2/3 ≠ 1`.

### 3.4 Convergence of local minimizers

Let `n ≥ 2`. Prove (Modica 1979; Savin 2009,
Theorem 3.1; Savin survey, Theorem 2.1): let `Ω ⊆ E` be open, `ε_k → 0`, and `u_k` local minimizers
of `J_{ε_k}` in `Ω` with `|u_k| ≤ 1`. Then a subsequence converges in `L¹_loc(Ω)` to `χ_F − χ_{Fᶜ}`
for a set `F` that is locally perimeter minimizing in `Ω` (MinimalConesAndBernsteinProblem §1.1),
and along it

`J_{ε_k}(u_k; A) → c_W P(F; A)`

for every open `A` with compact closure in `Ω` whose frontier is null for the perimeter measure
of `F`. Route: the upper bound of §2.4, rescaled, gives `J_{ε_k}(u_k; B_r(x)) ≤ C r^{n−1}` for
`ε_k ≤ r` and closed balls of radius `2r` in `Ω`; §3.2 gives the subsequence and §3.1 the lower
bound; minimality of `F` and the upper bound for the energies come from inserting a recovery
sequence (§3.3) of a competitor for `F` into `u_k` across a thin shell, where the energy of the
interpolation tends to `0` for a suitable radius.

Prove the form for entire minimizers: if `u` is a local minimizer of `J` in `E` with `|u| ≤ 1`
and `R_k → ∞`, a subsequence of `x ↦ u(R_k x)` converges in `L¹_loc(E)` to `χ_F − χ_{Fᶜ}` with `F`
locally perimeter minimizing in `E`. The sets `F` so obtained are the *blow-down sets* of `u`.

*Needs:* §2.2, §2.4, §3.1–§3.3; MinimalConesAndBernsteinProblem §1.1.

**Checks.**
- `u = w₀(x₁)`, a local minimizer by §5.4: `u(R x) → sign(x₁)`, the blow-down set is the half-space
  `{x₁ > 0}`, and `J_{1/R}(u(R·); B₁) → c_W ω_{n−1} = c_W P(F; B₁)`.
- `u ≡ 1`: the blow-down set is `E`, which is trivial; the theorem allows trivial sets.

## Layer 4: density estimates and level sets

### 4.1 The density estimate

Prove the theorem of Caffarelli and Córdoba (`le_volume_superlevel_inter_ball`;
Caffarelli–Córdoba 1995; Savin 2009, Theorem 3.2; Savin survey, Theorem 4.4): let `W` be a
double-well potential and `n ≥ 1`. There is `c > 0` depending on `n` and `W`, and for all
`α > −1` and `β < 1` there is `R₀` depending on `n`, `W`, `α`, `β`, such that every local minimizer
`u` in `B_R(x)` with `|u| ≤ 1`, `u(x) ≥ α` and `R ≥ R₀` satisfies

`volume ({u > β} ∩ B_R(x)) ≥ c Rⁿ`.

Symmetrically, `u(x) ≤ α < 1` and `β > −1` give `volume ({u < β} ∩ B_R(x)) ≥ c Rⁿ`, by the same
statement for `−u` and the potential `t ↦ W(−t)`. Take `x = 0`. Route (Savin survey, proof of
Theorem 4.4), in two steps; fix `λ₀ ∈ (−1, 0)` with `W` increasing on `[−1, λ₀]` (§1.1).

1. *Levels near `−1`.* For `−1 < λ ≤ λ₀` there is `c(λ) > 0` with
   `volume ({u > λ} ∩ B_r) ≥ c(λ) rⁿ` whenever `u(0) ≥ 1 + 2λ`, `1 ≤ r` and `B_{r+2}` lies in the
   domain. Put `V(r) = volume ({u > λ} ∩ B_r)` and `a(r) = ∫_{B_r} W(u)`. Compare `u` on `B_r` with
   `v(y) = −1 + 2 e^{‖y‖ − r}`, which equals `1` on the sphere and satisfies
   `‖∇v‖² ≤ C (W(v) + χ_{{v > λ}})`; on the closure `K` of `{u > v}`, minimality gives
   `J(u; K) ≤ J(v; K)`. For `s ∈ (−1, 1)` the set `E_s = {v < s < u}` has boundary in
   `({u = s} ∪ {v = s}) ∩ K`; the isoperimetric inequality, multiplied by `√(2W(s))` and
   integrated in `s` with the coarea formula, gives
   `∫_{−1}^{1} volume(E_s)^{(n−1)/n} √(2W(s)) ds ≤ J(u; K) + J(v; K) ≤ 2 J(v; K)`. Take
   `T ≥ log(4/(1 + λ))`, so that `v ≤ (λ − 1)/2` on `B_{r−T}`. Off `K` there,
   `−1 ≤ u ≤ v < λ₀` and `W` is increasing on `[−1, λ₀]`, so `W(u) ≤ W(v)`, and
   `a(r − T) ≤ J(u; K) + J(v; B_{r−T})`; for `(λ − 1)/2 < s < λ`, `E_s` contains
   `{u > λ} ∩ B_{r−T}`. Together these give
   `c(λ) (a(r − T) + V(r − T)^{(n−1)/n}) ≤ J(v; K) + J(v; B_{r−T})`. Splitting `K` at the radius
   `r − T`, `J(v; B_{r−T}) ≤ C e^{−T} r^{n−1}`, and on `K ∖ B_{r−T}`, where `v ≤ u`,
   `J(v; ·) ≤ C (V(r) − V(r − T) + a(r) − a(r − T))`. The gradient bound of §2.1 and
   `u(0) ≥ 1 + 2λ` give `V(1) ≥ μ₀(λ) > 0`, and `d_k = a(kT) + V(kT)` satisfies
   `c(λ) d_k^{(n−1)/n} ≤ d_{k+1} − d_k + e^{−T} Tⁿ⁻¹ kⁿ⁻¹`, so `d_k ≥ μ₁ kⁿ` for `T` large depending
   on `λ`. Finally `a(r) ≤ C r^{n−1}` by the upper bound of §2.4.
2. *All levels.* Given `α`, choose `λ ≤ min(λ₀, (α − 1)/2)` and apply step 1. For `β ∈ (λ, 1)`,
   `W ≥ c(λ, β) > 0` on `[λ, β]`, so `volume ({λ < u ≤ β} ∩ B_r) ≤ C(λ, β) J(u; B_r) ≤ C r^{n−1}`
   (§2.4), and `volume ({u > β} ∩ B_r) ≥ c(α) rⁿ` for `r ≥ r₀(α, β)`. To make the constant
   independent of `α`: this gives a point `x₀` with `u(x₀) ≥ 0` and `‖x₀‖ ≤ C(α)`, and the same
   statement with `α = 0` at the centre `x₀` gives `c` depending on `n` and `W` only, after
   increasing `R₀`. All radii used are at most `R − 2 − C(α)`, so that the balls `B_{r+2}` lie in
   `B_R(x)`; the loss is absorbed into `c` for `R ≥ R₀`.

Prove the consequences, for a local minimizer `u` in `B_R(x)` with `|u| ≤ 1` and `|u(x)| ≤ 1 − δ`:
`J(u; B_R(x)) ≥ c(n, W, δ) R^{n−1}` for `R ≥ R₀(n, W, δ)`; and there is `L` depending on `n`, `W`,
`δ` such that `u` has a zero in `B_L(x)` when `R ≥ L`. Route: both `{u > 0}` and `{u < 0}` fill a
fixed fraction of `B_r(x)` for `r ≥ R₀`; a continuous function positive and negative on a ball
has a zero there, and for `n ≥ 2` the relative isoperimetric inequality in the ball, applied to
the level sets `{u > s}` for `|s| ≤ 1/2` and integrated with the coarea formula, bounds
`∫_{B_r(x)} √(2W(u)) ‖∇u‖ ≤ J(u; B_r(x))` from below by `c r^{n−1}`. For `n = 1` the interval
`B_r(x)` contains points where `u > 1/2` and where `u < −1/2`, and the energy inequality of §1.2
between them gives `J(u; B_r(x)) ≥ φ_W(1/2) − φ_W(−1/2) > 0`.

*Needs:* §1.1, §1.2, §2.1, §2.2, §2.4; GeometricMeasureTheory §3.2; Tau Ceti
`TauCeti.finrank_pow_mul_volume_ball_mul_volume_pow_le_perimeter_pow`,
`TauCeti.min_measure_inter_measure_sdiff_rpow_le_perimeter`,
`TauCeti.totalVariationOn_eq_lintegral_perimeter`.

**Checks.**
- `u = w₀(x₁)`, `x = 0`: `{u > β}` is a half-space translated by `w₀⁻¹(β)`, and its volume in `B_R`
  is `ω_n Rⁿ/2 − O(R^{n−1})`.
- `u ≡ −1` has `{u > β} = ∅`; the hypothesis `u(x) ≥ α > −1` fails for it.
- The estimate is for large `R` only: for `u = w₀(x₁)` and `x` with `u(x) = α` close to `−1`, the
  set `{u > β}` does not meet `B_R(x)` until `R > w₀⁻¹(β) − w₀⁻¹(α)`, which is unbounded as
  `α → −1`.

### 4.2 Uniform convergence of level sets

Let `W` be a double-well potential and `n ≥ 2`. Prove:

- *Transition layers.* In the setting of §3.4, with `u_k → χ_F − χ_{Fᶜ}` in `L¹_loc(Ω)`: for every
  `δ ∈ (0, 1)`, compact `K ⊆ Ω` and `η > 0`, for all large `k` every point of
  `{|u_k| ≤ 1 − δ} ∩ K` is within `η` of `∂F`, and every point of `∂F ∩ K` is within `η` of a
  zero of `u_k`. Moreover `u_k → 1` uniformly on compact subsets of the interior points of `F`
  (the set `F₁` of MinimalConesAndBernsteinProblem §1.2) and `u_k → −1` uniformly on compact
  subsets of `F₀` (Savin 2009, proof of Theorem 2.3).
- *Entire minimizers take every value.* A local minimizer `u` in `E` with `|u| ≤ 1` that is not
  identically `1` or `−1` has `|u| < 1` and takes every value in `(−1, 1)`; its blow-down sets
  have `0` in their boundary and are not trivial.
- *Distance to the zero set.* For every `δ ∈ (0, 1)` there is `L` depending on `n`, `W`, `δ`
  such that every local minimizer `u` in `E` with `|u| ≤ 1` has `|u(x)| > 1 − δ` at every `x`
  whose distance to `{u = 0}` is at least `L`.
- *Flat zero sets give uniform limits.* If moreover `{u = 0} ⊆ {|⟪x, a⟫| ≤ θ}` for a unit vector
  `a` and `u` is not constant, then, after replacing `a` by `−a` if necessary,
  `u(x) → 1` as `⟪x, a⟫ → +∞` and `u(x) → −1` as `⟪x, a⟫ → −∞`, uniformly in the component of `x`
  orthogonal to `a`.

*Needs:* §3.4, §4.1; MinimalConesAndBernsteinProblem §1.2, §1.3.

**Checks.**
- `u = w₀(x₁)`: `{|u| ≤ 1 − δ}` is the slab `{|x₁| ≤ w₀⁻¹(1 − δ)}`, which after scaling by `1/R`
  has width tending to `0` about the hyperplane `{x₁ = 0}`.
- The constants `±1` are minimizers with empty zero set; the third statement holds for them, and
  the second excludes them by hypothesis.

## Layer 5: symmetry in dimensions two and three

### 5.1 A Liouville theorem

Prove (Berestycki–Caffarelli–Nirenberg 1997, Theorem 1.8, p. 75; Ambrosio–Cabré 2000,
Proposition 2.1; Alberti–Ambrosio–Cabré 2001, Theorem 3.1): let `φ : E → ℝ` be measurable, positive and locally bounded, and
`σ ∈ H¹_loc(E)` with

`∫ φ² (‖∇σ‖² ζ + σ ⟪∇σ, ∇ζ⟫) ≤ 0` for every nonnegative Lipschitz `ζ` with compact support,

which is the weak form of `σ div(φ² ∇σ) ≥ 0`. If there is `C` with
`∫_{B_R(0)} (φσ)² ≤ C R²` for all `R > 1`, then `σ` is constant. Route: with `ζ = η²`, `η` a
cutoff equal to `1` on `B_R`, vanishing outside `B_{2R}`, with `‖∇η‖ ≤ 1/R`,
`∫ φ² ‖∇σ‖² η² ≤ 2 (∫_{B_{2R} ∖ B_R} φ² ‖∇σ‖² η²)^{1/2} (∫ φ² σ² ‖∇η‖²)^{1/2}`; the last factor is
bounded, so `∫ φ² ‖∇σ‖²` is finite, the first factor tends to `0`, and `∇σ = 0`.

*Needs:* Tau Ceti `TauCeti.W1p`; Mathlib's Cauchy–Schwarz inequality for integrals.

**Checks.**
- `φ ≡ 1`, `σ` harmonic: the hypothesis is `∫_{B_R} σ² ≤ C R²`, which bounded harmonic functions
  satisfy in dimension at most two only; in dimension two the theorem gives Liouville's theorem
  for bounded harmonic functions.
- `φ ≡ 1`, `σ = x₁` in the plane: `σ Δσ = 0`, and `∫_{B_R} σ² = π R⁴/4` violates the growth
  condition; `σ` is not constant.
- In `ℝ³`, `φ ≡ 1` and `σ = 1 − (1 + ‖x‖²)^{−1/2}`: `σ ≥ 0` and
  `Δσ = 3 (1 + ‖x‖²)^{−5/2} > 0`, so the differential inequality holds, and `σ` is bounded and not
  constant; `∫_{B_R} σ²` grows like `R³`. The exponent `2` in the growth condition is used.

### 5.2 Stable solutions with quadratic energy growth

Prove (Alberti–Ambrosio–Cabré 2001, §3): let `W` be `C²` and `u` a bounded stable entire
solution with
`∫_{B_R(0)} ‖∇u‖² ≤ C R²` for all `R > 1`. Then `u` is one-dimensional: `u x = g ⟪a, x⟫` with
`‖a‖ = 1` and `g` a `C²` solution of `g'' = W'(g)` on `ℝ` that is constant or has `g' > 0`.
Route: with `φ` the positive solution of §2.2, each `σ_i = ∂_i u/φ` is in `H¹_loc`, satisfies
`div(φ² ∇σ_i) = φ Δ∂_i u − ∂_i u Δφ = 0` weakly, and `∫_{B_R} (φ σ_i)² ≤ C R²`; by §5.1,
`∇u = φ c` for a constant vector `c`.

*Needs:* §2.1, §2.2, §5.1.

**Checks.**
- `u = w₀(x₁)` in `ℝ²` or `ℝ³`: `∫_{B_R} ‖∇u‖² ≤ ω_{n−1} R^{n−1} ∫ w₀'²`, within the bound for
  `n ≤ 3`.
- In `ℝ⁴` the same function has `∫_{B_R} ‖∇u‖²` of order `R³`: the hypothesis fails although the
  conclusion holds, so the energy condition is sufficient and not necessary.

### 5.3 Dimension two

Prove (`isOneDimensional_of_stable_of_finrank_eq_two`; for monotone solutions Ghoussoub–Gui
1998 and Berestycki–Caffarelli–Nirenberg 1997, Theorem 1.9, p. 75; for stable ones
Berestycki–Caffarelli–Nirenberg 1997, Theorem 1.7, p. 74, on Schrödinger operators, and
Ambrosio–Cabré 2000; Savin survey, Theorem 11.1; Alberti–Ambrosio–Cabré 2001, §3): for `n = 2`,
`W` of class `C²`, every bounded stable entire solution is one-dimensional in the sense of §5.2;
equivalently, it is one-dimensional, and constant or with `∂_e u > 0` for some `e`. The gradient
is bounded (§2.1), so `∫_{B_R} ‖∇u‖² ≤ C R²`. In particular every bounded entire solution
with `∂_e u > 0` for some `e` is one-dimensional with `g' > 0`.

*Needs:* §2.1, §2.2, §5.2.

**Checks.**
- For `W₀` there is a bounded entire solution in the plane that vanishes exactly on the two
  coordinate axes (Dang–Fife–Peletier 1992). It is not one-dimensional, so by the theorem it is
  not stable.
- `u ≡ 0` for `W₀` is one-dimensional and unstable: the conclusion does not imply the hypothesis.

### 5.4 Monotone solutions with limits are local minimizers

Let `W` be `C²`, `e` a unit vector, and `u` a bounded entire solution with `∂_e u > 0`. Put
`ū(y) = lim_{t → ∞} u(y + te)` and `u̲(y) = lim_{t → −∞} u(y + te)` for `y ∈ E`; both limits exist
by monotonicity, do not depend on the component of `y` along `e`, and `u̲ < u < ū`. Prove:

- *The limits* (Ambrosio–Cabré 2000, Lemma 3.1). `ū` and `u̲` are bounded entire solutions, and
  `u(· + te) → ū` as `t → ∞` and `u(· + te) → u̲` as `t → −∞` in `C²` on compact sets. Route: §2.1
  (compactness), the limit of a subsequence being identified by monotonicity.
- *Minimality between the limits* (`le_energy_of_monotone`; Alberti–Ambrosio–Cabré 2001,
  Theorem 4.4). For every bounded open `Ω ⊆ E` with smooth boundary and every `v` of class `C¹`
  on the closure of `Ω` with `v = u` on the boundary and `u̲ ≤ v ≤ ū` on `Ω`,
  `J(u; Ω) ≤ J(v; Ω)`. Route, by a calibration: on `U = {(x, s) | x ∈ Ω, u̲(x) < s < ū(x)}` let
  `t(x, s)` be the unique `t` with `u(x + te) = s` (implicit function theorem; `t` is `C¹`), put
  `u^t = u(· + te)` and define the vector field `φ(x, s) = (∇u^t(x), ‖∇u^t(x)‖²/2 − W(s))` with
  `t = t(x, s)`. Then `div φ = Δu^t − W'(u^t) = 0` on `U`. For `w` of class `C¹` with graph in `U`
  set `F(w) = ∫_Ω (⟪∇u^t, ∇w⟫ − ‖∇u^t‖²/2 + W(w))`, `t = t(x, w(x))`. Then `F(u) = J(u; Ω)`,
  `F(w) ≤ J(w; Ω)` by the Cauchy–Schwarz inequality, and `F(w)` depends only on the boundary values
  of `w`, since its derivative along `w + τζ` with `ζ = 0` on the boundary is `−∫ div φ ζ = 0`. So
  `J(u; Ω) ≤ J(w; Ω)` for such `w` with `w = u` on the boundary; `v` is the limit of
  `u + τ(v − u)`, `τ → 1`, whose graphs lie in `U` because `u̲ < u < ū`.
- *Limits `±1`* (`isLocalMinimizer_of_monotone_of_tendsto`; Savin 2009, proof of Theorem 2.4;
  Savin survey, Lemma 10.3; Alberti–Ambrosio–Cabré 2001, proof of Theorem 5.2). If moreover `W` is
  nonnegative with `W(1) = W(−1) = 0`, `|u| ≤ 1`, and `u(x + te) → ±1` as `t → ±∞` for every `x`,
  then `u` is a local minimizer in `E`; on every ball `B`, `u` is the unique minimizer of `J(·; B)`
  among functions with values in `[−1, 1]` equal to `u` on the sphere. Route: here `ū = 1` and
  `u̲ = −1`. For a ball `B` and `w ∈ u + H¹₀(B)` with `|w| ≤ 1` (§2.2, truncation), take
  `φ_k ∈ C_c^∞(B)` with `φ_k → w − u` in `H¹`, and `χ` a smooth nondecreasing function from `ℝ` to
  `[−1, 1]` with `0 ≤ χ' ≤ 1` and `χ(t) = t` on `[−1 + δ, 1 − δ]`, where `δ > 0` is so small that
  `|u| ≤ 1 − δ` on the closure of `B`. The functions `χ ∘ (u + φ_k)` are admissible in the second
  statement, so `J(u; B) ≤ J(χ ∘ (u + φ_k); B)`; let `k → ∞` and then `δ → 0`. Uniqueness: a second
  minimizer `v` is a solution on `B` with values in `[−1, 1]` (§2.2), and Savin's sliding argument
  compares it with the translates `u(· + te)`, which converge to `1` uniformly on the closure of
  `B` as `t → ∞` by Dini's theorem, and lie strictly above `u = v` on the sphere for `t > 0`; a
  first contact is interior and the comparison of solutions (§2.1) excludes it, so `v ≤ u`, and
  likewise `v ≥ u`.

Consequently, for a double-well potential, `x ↦ w₀(⟪a, x⟫ − c)` is a local minimizer in `E` for
every unit `a` and real `c`.

*Needs:* §1.2, §2.1, §2.2; Tau Ceti `TauCeti.W1p`.

**Checks.**
- The limits `±1` are used: for the potential of the last Check of §1.2, the increasing solution
  `g` with limits `±1/2` gives `u = g(x₁)`, monotone with `|u| ≤ 1`, whose energy in `B_R` is at
  least `h ω_n Rⁿ`; by the upper bound of §2.4 it is not a local minimizer. The second statement
  still holds for it, with `u̲ = −1/2` and `ū = 1/2`.
- Pointwise limits suffice: uniformity on compact sets comes from monotonicity.
- `u = w₀(x₁)` with `e = (1, 1, 0, …)/√2`: `ū = 1`, `u̲ = −1`, and the second statement allows every
  competitor with values in `[−1, 1]`.

### 5.5 Dimension three

Prove the theorem of Ambrosio and Cabré in the generality of Alberti, Ambrosio and Cabré
(`isOneDimensional_of_monotone_of_finrank_eq_three`; Ambrosio–Cabré 2000, Theorem 1.1;
Alberti–Ambrosio–Cabré 2001, Theorem 1.1 and Theorem 5.2; Savin survey, Theorem 11.2): for `n = 3`,
`W` of class `C²`, every bounded entire solution `u` with `∂_e u > 0` for some unit vector `e` is
one-dimensional, `u x = g ⟪a, x⟫` with `g' > 0`. With `ū`, `u̲` as in §5.4, `m = inf u`,
`M = sup u`, `m̃ = sup u̲` and `M̃ = inf ū`, the steps are targets.

1. *The limits are one-dimensional* (Ambrosio–Cabré 2000, Lemma 3.1). `ū` and `u̲`, as functions
   on the plane `eᗮ`, are bounded stable solutions, hence one-dimensional by §5.3: constant, or
   `h(⟪b, y⟫)` with `h' > 0`. Route for stability: `u` is stable (§2.2); test its stability
   inequality with `ξ(y) ψ((s − t)/T)` in the coordinates `x = y + se`, `y ∈ eᗮ`, for `ξ` smooth
   with compact support in `eᗮ` and `ψ` a fixed nonzero cutoff on `ℝ`; let `t → ±∞` with §5.4 and
   then `T → ∞`. After division by `T ∫ ψ²` the term with `ψ'` is `O(T⁻²)`, and what remains is the
   stability inequality of `ū` or `u̲` for `ξ`.
2. *One-dimensional solutions* (Ambrosio–Cabré 2000, Lemma 3.2 (i)). If `h` is a bounded `C²`
   solution of `h'' = W'(h)` on `ℝ` with `h' > 0`, `m₁ = inf h` and `m₂ = sup h`, then
   `W'(m₁) = W'(m₂) = 0`, `W > W(m₁) = W(m₂)` on `(m₁, m₂)`, and
   `∫_ℝ (h'²/2 + W(h) − W(m₂)) < ∞`. Route: the first integral of §1.2, with `h'` and `h''` tending
   to `0` at `±∞`.
3. *A comparison function between the limits* (Alberti–Ambrosio–Cabré 2001, proof of
   Theorem 5.2). Let `c_u = min_{[m, M]} W`. There is a bounded `C¹` function `σ` on `E` with
   bounded gradient, `u̲ ≤ σ ≤ ū`, and `∫_{B_R(0)} (‖∇σ‖²/2 + W(σ) − c_u) ≤ C R²` for `R > 1`.
   Route: `inf u̲ = m` and `sup ū = M`; by steps 1 and 2, `W > W(m) = W(m̃)` on `(m, m̃)` when
   `m < m̃`, and `W > W(M̃) = W(M)` on `(M̃, M)` when `M̃ < M`. If `m̃ ≤ M̃`, `min_{[m, M]} W` is
   attained at some `s ∈ [m̃, M̃]`, and `σ = s`. If `M̃ < m̃`, then `m ≤ M̃ < m̃ ≤ M`; `m < M̃`
   would give `W(M̃) > W(m̃)` and `W(m̃) ≥ W(M̃)`, and `m̃ < M` likewise, so `M̃ = m` and `m̃ = M`,
   `u̲` is one-dimensional from `m` to `M`, `c_u = W(m) = W(M)`, and `σ = u̲`, whose energy in `B_R(0)` is at most `π R²` times the integral of step 2.
4. *The energy estimate* (Alberti–Ambrosio–Cabré 2001, Theorem 5.2). There is `C` with
   `∫_{B_R(0)} (‖∇u‖²/2 + W(u) − c_u) ≤ C R²` for `R > 1`, hence `∫_{B_R(0)} ‖∇u‖² ≤ 2C R²`.
   Route: with `η_R` smooth, `0 ≤ η_R ≤ 1`, equal to `1` on `B_{R−1}`, `0` off `B_R` and
   `‖∇η_R‖ ≤ 2`, the function `v_R = (1 − η_R) u + η_R σ` equals `u` on the sphere and lies between
   `u̲` and `ū`, so `J(u; B_R) ≤ J(v_R; B_R)` by §5.4; on `B_{R−1}`, `v_R = σ`, and the remaining
   shell has volume `O(R²)`; `W(u) − c_u ≥ 0` because `u` takes values in `[m, M]`.
5. §5.2 applies, `u` being stable by §2.2.

*Needs:* §1.2, §2.1, §2.2, §5.2–§5.4.

**Checks.**
- `u = w₀(x₁)` with `e = (1, 1, 0)/√2`: the limits are the constants `±1`, `m̃ = −1 ≤ 1 = M̃`, and
  `σ` is the constant `1` or `−1`.
- `u = w₀(x₁)` with a direction `e` orthogonal to `x₁` is not covered, `∂_e u = 0`; the theorem
  needs strict monotonicity.
- In step 4 the exponent `2` is `n − 1` for `n = 3`; in `ℝ⁴` the same comparison gives `R³`, too
  large for §5.1.

### 5.6 Monotone solutions of the model equation in dimension at most three

Prove (`eq_tanh_of_monotone_of_le_three`): for `1 ≤ n ≤ 3` and
`u : EuclideanSpace ℝ (Fin n) → ℝ` of class `C²`, bounded, with `Δu x = u x ^ 3 − u x` for all `x`
and `0 < fderiv ℝ u x e` for all `x` and some vector `e`, there are a unit vector `a` and a real
`c` with

`u x = Real.tanh ((⟪a, x⟫ − c)/√2)` for all `x`.

Route: `|u| ≤ 1` by §2.1; `u` is one-dimensional with `g' > 0` by §5.3 and §5.5, and directly for
`n = 1`; §1.2 identifies `g`.

*Needs:* §1.2, §2.1, §5.3, §5.5.

**Checks.**
- The conclusion gives `⟪a, e⟫ > 0`, since `fderiv ℝ u x e = g'(⟪a, x⟫) ⟪a, e⟫`.
- `tanh((⟪a, x⟫ − c)/√2)` satisfies the hypotheses for every unit `a`, real `c` and `e = a`.
- No limits at infinity are assumed: for `n ≤ 3` they follow.

## Scope and ownership

This roadmap owns: double-well potentials and their surface tension; the heteroclinic solution,
its classification, decay and linearized operator; solutions of `Δu = W'(u)` on open subsets of a
Euclidean space with their regularity, compactness and comparison; local minimizers and stable
solutions; Modica's inequality, the Pohozaev identity and the monotonicity of the energy ratio;
the lower bound, compactness and `Γ`-convergence of the rescaled energies to the perimeter, with
and without a mass constraint, and the convergence of local minimizers; the density estimates
of Caffarelli and Córdoba and the uniform convergence of level sets; the Liouville theorem for
`σ div(φ²∇σ) ≥ 0`; one-dimensional symmetry of stable solutions in the plane and of monotone
solutions in `ℝ³`; and the minimality of monotone solutions between their limits, by
calibration, and among all competitors when the limits are `±1`.

Owned elsewhere:

- PDE owns maximum principles, Harnack inequalities, Schauder and Calderón–Zygmund estimates, and
  the Dirichlet spectrum.
- GeometricMeasureTheory owns `BV`, perimeter, the coarea formula and compactness in `BV`.
- MinimalConesAndBernsteinProblem owns locally perimeter-minimizing sets, their density estimates,
  compactness and classification in low dimensions.
- VariationalMethods owns the direct method.
- RiemannianManifoldsWithConvexBoundary owns the tube about a hypersurface and its signed
  distance.
- FlatLevelSetsInPhaseTransitions owns the Harnack inequality and improvement of flatness for
  level sets of minimizers, the one-dimensional symmetry of entire solutions with uniform limits,
  of minimizers through dimension seven, and of monotone solutions with limits through dimension
  eight.

Outside this roadmap: the parabolic Allen–Cahn equation and its convergence to mean curvature
flow, vector-valued and nonlocal phase transitions, the Cahn–Hilliard equation, anisotropic
energies, stable solutions in dimension at least four, the construction of solutions that are
not one-dimensional in dimension at least nine, and saddle-shaped and multiple-end solutions.

## Exact supplier contracts

### From Mathlib

- `ContDiff`, `ContDiffOn`, `deriv`, `fderiv`, `gradient`, `Laplacian.laplacian` with the instance
  `InnerProductSpace.instLaplacian`, `Real.tanh`, `Real.cosh`.
- `intervalIntegral` and the fundamental theorem of calculus; the Picard–Lindelöf theorem
  (`IsPicardLindelof`) and Grönwall's inequality (`Mathlib.Analysis.ODE.Gronwall`).
- `MeasureTheory.integral`, `MeasureTheory.lintegral`, Fatou's lemma, the Cauchy–Schwarz
  inequality for integrals, Tonelli's theorem (`MeasureTheory.lintegral_lintegral_swap`) and
  dominated convergence (`MeasureTheory.tendsto_integral_of_dominated_convergence`).

### From Tau Ceti

- `TauCeti.exists_isIntegralCurve_tendsto_of_pos` and
  `TauCeti.exists_eq_comp_add_of_isIntegralCurve_of_tendsto`: for a field `V` Lipschitz on
  `[a, b]`, vanishing at `a < b` and positive between, `x' = V(x)` has a strictly increasing
  solution on `ℝ` with values in `(a, b)` and limits `a` and `b`, and every solution with these
  limits is a time translate of it (`TauCeti/Analysis/ODE/Heteroclinic.lean`).
- `TauCeti.W1p` and the weak gradient (`TauCeti/Analysis/Sobolev`).
- `TauCeti.perimeter`, `TauCeti.totalVariationOn`, `TauCeti.perimeter_le_liminf`
  (`TauCeti/Analysis/BoundedVariation`); `TauCeti.totalVariationOn_le_liminf`, lower
  semicontinuity of the variation under `L¹_loc` convergence; and
  `TauCeti.exists_subseq_tendsto_setLIntegral_enorm_sub_of_totalVariationOn_le`, a subsequence
  converging in `L¹_loc(Ω)` for a sequence locally bounded in `L¹` and in variation on an open `Ω`.
- `TauCeti.totalVariationOn_eq_lintegral_perimeter`, the scalar coarea formula
  `|Du|(Ω) = ∫ P({u > t}; Ω) dt`, and
  `MeasureTheory.NullMeasurableSet.exists_smooth_perimeter_approximation`, the approximation of a
  set of finite volume in volume and in perimeter by bounded open sets `{u > t}` with `u` smooth
  and compactly supported and `t` a regular value (`TauCeti/Analysis/BoundedVariation`).
- `TauCeti.HasWeakFDerivOn.contDiff_comp_of_lipschitzWith`, the chain rule for a weakly
  differentiable function composed with a Lipschitz `C¹` function
  (`TauCeti/Analysis/Sobolev/WeakDeriv/ChainRule.lean`).
- `Set.IsLipschitzDomain`, sets with a Lipschitz boundary chart centred at every point of the
  frontier (`TauCeti/Analysis/Sobolev/LipschitzDomain/Basic.lean`).
- `TauCeti.TendstoGamma`, `TauCeti.Equicoercive`
  (`TauCeti/Topology/Semicontinuity/GammaConvergence.lean`).
- `TauCeti.finrank_pow_mul_volume_ball_mul_volume_pow_le_perimeter_pow` and
  `TauCeti.min_measure_inter_measure_sdiff_rpow_le_perimeter`, the isoperimetric inequality in
  the whole space and the relative isoperimetric inequality in a ball, the latter for `n ≥ 2`.

### From TauCetiRoadmap.PDE

- §3.2: the strong maximum principle for `Δv − cv` with bounded `c` and `v ≥ 0`. §4.4: the first
  Dirichlet eigenfunction. §5.1 and §5.7: interior `H²` and `W^{2,p}` estimates. §5.4: the Harnack
  inequality for weak solutions. §5.6: interior Schauder estimates.

### From TauCetiRoadmap.GeometricMeasureTheory

- §2.3: the tangential area formula. §2.4: the coarea formula. §3.1 and §3.2: the derivative
  measure, the variation measure of a Sobolev function and truncation in `BV`. §4.2: compactness
  on bounded Lipschitz domains. §4.3: the perimeter in `Ω` of a regular superlevel set is the
  `Hⁿ⁻¹` measure of the level set in `Ω`. §6.2: Lipschitz domains, with `Hⁿ⁻¹(∂Ω) < ∞`, and the
  divergence theorem on balls. §6.3: the extension from `BV(Ω)` to `BV` of the whole space that
  puts no variation on `∂Ω`, for a bounded Lipschitz domain `Ω`.

### From TauCetiRoadmap.MinimalConesAndBernsteinProblem

- §1.1: `IsLocalPerimeterMinimizer`. §1.2: the open representative and the density estimates.
  §1.3: compactness and the convergence of boundaries.

### From TauCetiRoadmap.RiemannianManifoldsWithConvexBoundary

- §4.3: for a smooth function with `0` as a regular value, the tube about its zero set by the normal
  exponential map, and the signed distance, smooth on the tube with unit gradient and equal in
  absolute value to the distance near the zero set; used for `N = EuclideanSpace ℝ (Fin n)` with
  its flat metric, transported to `E` by a linear isometry, where the normal exponential map is
  `(q, r) ↦ q + r ν(q)`.

### From TauCetiRoadmap.VariationalMethods

- §1.4: the direct method, for the existence of minimizers on balls.

## References

- L. Modica, S. Mortola, *Un esempio di Γ⁻-convergenza*, Boll. Un. Mat. Ital. B (5) 14 (1977),
  285–299.
- L. Modica, *Γ-convergence to minimal surfaces problem and global solutions of Δu = 2(u³ − u)*,
  Proceedings of the International Meeting on Recent Methods in Nonlinear Analysis (Rome, 1978),
  Pitagora, 1979, 223–244.
- L. Modica, *A gradient bound and a Liouville theorem for nonlinear Poisson equations*, Comm.
  Pure Appl. Math. 38 (1985), 679–684.
- L. Modica, *The gradient theory of phase transitions and the minimal interface criterion*,
  Arch. Rational Mech. Anal. 98 (1987), 123–142.
- L. Modica, *Monotonicity of the energy for entire solutions of semilinear elliptic equations*,
  in Partial Differential Equations and the Calculus of Variations, Vol. II, Birkhäuser, 1989,
  843–850.
- P. Sternberg, *The effect of a singular perturbation on nonconvex variational problems*, Arch.
  Rational Mech. Anal. 101 (1988), 209–260.
- L. Caffarelli, A. Córdoba, *Uniform convergence of a singular perturbation problem*, Comm. Pure
  Appl. Math. 48 (1995), 1–12.
- H. Berestycki, L. Caffarelli, L. Nirenberg, *Further qualitative properties for elliptic
  equations in unbounded domains*, Ann. Scuola Norm. Sup. Pisa Cl. Sci. (4) 25 (1997), 69–94.
  Theorems 1.7, 1.8 and 1.9.
- H. Dang, P. C. Fife, L. A. Peletier, *Saddle solutions of the bistable diffusion equation*,
  Z. Angew. Math. Phys. 43 (1992), 984–998.
- N. Ghoussoub, C. Gui, *On a conjecture of De Giorgi and some related problems*, Math. Ann. 311
  (1998), 481–491.
- L. Ambrosio, X. Cabré, *Entire solutions of semilinear elliptic equations in ℝ³ and a
  conjecture of De Giorgi*, J. Amer. Math. Soc. 13 (2000), 725–739. Theorem 1.1, Proposition 2.1,
  Lemmas 3.1 and 3.2.
- G. Alberti, L. Ambrosio, X. Cabré, *On a long-standing conjecture of E. De Giorgi: symmetry in
  3D for general nonlinearities and a local minimality property*, Acta Appl. Math. 65 (2001),
  9–33. Theorem 1.1, §3 (Theorem 3.1), Proposition 4.2, Corollary 4.3, Theorem 4.4, Theorems 5.1
  and 5.2.
- O. Savin, *Regularity of flat level sets in phase transitions*, Ann. of Math. 169 (2009),
  41–78. §2 (hypotheses on the potential, local minimizers), §3 (Theorems 3.1 and 3.2, proofs of
  Theorems 2.3 and 2.4).
- O. Savin, *Phase transitions, minimal surfaces and a conjecture of De Giorgi* (cited as
  "Savin survey"), in Current Developments in Mathematics 2009, International Press, 2010,
  59–113. Theorem 2.1, Proposition 4.3, Theorem 4.4, Lemma 10.3, Theorems 11.1 and 11.2.
- M. del Pino, M. Kowalczyk, J. Wei, *On De Giorgi's conjecture in dimension N ≥ 9*, Ann. of
  Math. 174 (2011), 1485–1569.
