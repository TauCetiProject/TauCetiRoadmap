# Roadmap: real-variable harmonic analysis

**Summary.** Build the real-variable theory that lies beyond Calderón–Zygmund operators bounded on
`L²`: spaces of homogeneous type, the Hardy space `H¹` and its dual `BMO`, Muckenhoupt weights,
Carleson measures and tent spaces, the `T(1)` and `T(b)` theorems, compensated compactness, and the
operator theory of quadratic estimates, ending with the solution of Kato's square root problem on
`ℝⁿ`. The theory is set up on doubling metric measure spaces wherever the proofs allow, so that it
covers Ahlfors-regular sets with their Hausdorff measure, and on `ℝⁿ` and the upper half-space where
the Fourier transform or harmonic extensions are used.

The headline theorems are these.

- **Spaces of homogeneous type.** On a metric space with a doubling measure: the uncentred maximal
  function is of weak type `(1,1)` with constant `D²`, `D` the doubling constant; dyadic cubes
  exist, nested and comparable to balls, with small boundaries; the Calderón–Zygmund decomposition
  holds, and an `L²`-bounded operator with a Hölder-continuous standard kernel is of weak type
  `(1,1)` and bounded on `Lᵖ`, `1 < p < ∞`.
- **`H¹` and `BMO`.** The atomic Hardy space `H¹(X)` does not depend on the exponent of its atoms,
  Calderón–Zygmund operators map it to `L¹`, and its dual is `BMO(X)`, modulo constants when
  `μ(X) = ∞` (Coifman–Weiss); when `μ(X) = ∞`, a linear operator bounded from `H¹` to `L¹` and on
  `L^{p₁}` is bounded on every `Lᵖ`, `1 < p < p₁`. On `ℝⁿ` the atomic space is the space of `f ∈ L¹`
  whose grand maximal function, Poisson maximal function, or smooth maximal function for one
  Schwartz `φ` with `∫ φ ≠ 0`, is integrable, and the space of `f ∈ L¹` whose Riesz transforms are
  integrable (Fefferman–Stein); every `BMO` function is, up to a constant, `φ₀ + Σ_j R_jφ_j` with
  bounded `φ_j`.
- **Weights.** The maximal function is bounded on `Lᵖ(w)`, `1 < p < ∞`, exactly when `w ∈ A_p`
  (Muckenhoupt); `A_p` weights satisfy a reverse Hölder inequality, the usual descriptions of `A∞`
  agree for doubling weights, Calderón–Zygmund operators are bounded on `Lᵖ(w)` for `1 < p < ∞` and
  `w ∈ A_p`, and an inequality that holds in `L^{p₀}(w)` for every `w ∈ A_{p₀}` holds in `Lᵖ(w)` for
  every `1 < p < ∞` and `w ∈ A_p` (Rubio de Francia).
- **Carleson measures and tent spaces.** Carleson's embedding `∫|F| dν ≤ C‖ν‖_C ∫ NF`, for the
  Carleson norm `‖ν‖_C` and the nontangential maximal function `NF`; the Carleson measure
  `|ψ_t * b|² dy dt/t` of a `BMO` function `b`, for a Schwartz `ψ` with `∫ ψ = 0`; and the duality
  and atomic decomposition of the tent spaces of Coifman–Meyer–Stein, with the area-integral
  description of `H¹`.
- **`T(1)` and `T(b)`.** An operator with a standard kernel is bounded on `L²` exactly when `T1` and
  `T*1` lie in `BMO` and `T` has the weak boundedness property (David–Journé); the accretive form of
  the `T(b)` theorem (McIntosh–Meyer); the Cauchy integral on every Lipschitz graph is bounded on
  `L²` (Coifman–McIntosh–Meyer), and so are Calderón's commutators, the `k`-th with norm at most
  `C(1 + k)^M L^k` for a graph with Lipschitz constant `L`, with `C` and `M` absolute, and the
  operators on `ℝⁿ` with kernels `Ω(θ)F((h(x) − h(y))/|x − y|)|x − y|^{−n}`, `θ = (x − y)/|x − y|`,
  for `h` Lipschitz with constant `L`, `Ω` bounded on the sphere and `F` holomorphic near `[−L, L]`,
  one of `Ω` and `F` odd and the other even.
- **Compensated compactness.** If `n ≥ 2`, `1 < p < ∞`, `div E = 0` and `curl G = 0` with `E ∈ Lᵖ`
  and `G ∈ L^{p′}`, then `E·G ∈ H¹(ℝⁿ)`; for `n ≥ 2`, Jacobians of `W^{1,n}` maps lie in `H¹`
  (Coifman–Lions–Meyer–Semmes); Wente's inequality `‖φ‖_∞ + ‖∇φ‖₂ ≤ C‖∇a‖₂‖∇b‖₂` for real
  `a, b ∈ C_c^∞(ℝ²)` and the solution `φ` of `−Δφ = ∂₁a ∂₂b − ∂₂a ∂₁b` on `ℝ²` that tends to `0` at
  infinity.
- **Quadratic estimates.** An injective sectorial operator on a Hilbert space has a bounded `H∞`
  functional calculus exactly when it and its adjoint satisfy quadratic estimates (McIntosh);
  injective maximal accretive operators have one, with `‖f(T)‖` at most the supremum of `|f|` on the
  right half-plane, by von Neumann's inequality.
- **Kato's square root problem.** For `L = −div A∇` on `ℝⁿ` with bounded measurable complex
  coefficients, `Re A(x)ξ·ξ̄ ≥ λ|ξ|²` and `|A(x)| ≤ Λ`, the domain of `√L` is `W^{1,2}(ℝⁿ)` and
  `‖√L u‖₂ ≈ ‖∇u‖₂` with constants depending only on `n`, `λ` and `Λ`
  (Auscher–Hofmann–Lacey–McIntosh–Tchamitchian).

The roadmap rests on the [PDE](../PDE/README.md) roadmap, from which it takes the centred maximal
function on `ℝⁿ`, Calderón–Zygmund operators on `ℝⁿ` bounded on `L²` with the Riesz transforms and
the Mihlin–Hörmander theorem, `BMO(ℝⁿ)` with the John–Nirenberg inequality and the bound from `L^∞`
to `BMO`, and the Sobolev–Poincaré inequality on balls. It extends the maximal-function,
Calderón–Zygmund and `BMO` statements to spaces of homogeneous type, and uses the Euclidean ones on
`ℝⁿ` as they are. The almost-orthogonality lemma of Cotlar and Stein comes from
[PseudodifferentialOperators](../PseudodifferentialOperators/README.md).

Layer 1 sets up spaces of homogeneous type: doubling measures, the maximal function, dyadic cubes
and Calderón–Zygmund theory. Layers 2–4 treat `H¹`: atoms on spaces of homogeneous type, the real
Hardy space of `ℝⁿ`, and the duality with `BMO`. Layers 5 and 6 build Muckenhoupt weights, weighted
Calderón–Zygmund estimates and extrapolation. Layer 7 introduces Carleson measures and tent spaces
on the upper half-space. Layers 8 and 9 prove the `T(1)` and `T(b)` theorems and their applications
to the Cauchy integral and Calderón's commutators. Layer 10 is compensated compactness. Layer 11
builds McIntosh's functional calculus, and Layers 12 and 13 solve Kato's problem.

## Conventions

- **Spaces of homogeneous type.** `(X, d, μ)` is a metric space with a Borel measure such that every
  open ball `B(x, r)`, `r > 0`, has `0 < μ(B(x, r)) < ∞`, and `μ` is **doubling**:
  `μ(B(x, 2r)) ≤ D μ(B(x, r))` for all `x` and `r`, with a constant `D ≥ 1`. In Lean
  `[MetricSpace X] [MeasurableSpace X] [BorelSpace X]`, `μ : Measure X`, and the hypotheses are
  `IsDoubling μ D` and Mathlib's `IsLocallyFiniteMeasure μ` and `μ.IsOpenPosMeasure`, which together
  give `0 < μ(B) < ∞` for every ball. Quasi-metrics are not used. Balls are open; `λB = B(x, λr)`
  for `B = B(x, r)`. `V(x, y) = μ(B(x, d(x, y)))` for `x ≠ y`. On `ℝⁿ` the space is
  `EuclideanSpace ℝ (Fin n)` with Lebesgue measure `volume`, as in the PDE roadmap, and `D = 2ⁿ`.
- **Functions and averages.** Functions are complex-valued. `⨍_B f = μ(B)^{−1} ∫_B f`,
  `f_B = ⨍_B f`, and `w(E) = ∫_E w dμ`. Lebesgue spaces are Mathlib's `Lp`; extended-valued
  quantities (maximal functions, norms of not necessarily integrable functions) are taken in `ℝ≥0∞`.
  `p′` is the dual exponent, `1/p + 1/p′ = 1`.
- **Maximal functions.** `Mf(x) = sup_{B ∋ x} ⨍_B |f|` is the uncentred maximal function over open
  balls containing `x`, and `M_c f(x) = sup_{r > 0} ⨍_{B(x,r)} |f|` the centred one; on `ℝⁿ`, `M_c`
  is PDE §2.1's `TauCeti.maximalFunction`. The sharp maximal function is
  `f^#(x) = sup_{B ∋ x} ⨍_B |f − f_B|`.
- **Dyadic cubes.** A dyadic system of parameter `δ ∈ (0, 1)` is the system of §1.3; the level `k`
  has scale `δ^k`, so cubes shrink as `k → +∞`. On `ℝⁿ` the standard dyadic cubes of side `2^k` (Tau
  Ceti's `TauCeti.dyadicCube`, indexed with the opposite sign) are used, and `ℓ(Q)` is the side
  length of a cube `Q`.
- **Atoms, `H¹` and `BMO`.** Atoms and the atomic norm are those of §2.1, `BMO(X)` and its seminorm
  those of §4.1; on `ℝⁿ` the `BMO` seminorm over Euclidean balls is PDE §2.4's. `H¹(ℝⁿ)` is the
  space `H¹` of §2.2 for Euclidean balls, which §3.1 identifies with the maximal spaces.
- **Weights.** A weight is a locally integrable `w ≥ 0` with `w > 0` almost everywhere; `A_p`
  constants are those of §5.1. `Lᵖ(w)` is `Lᵖ(w dμ)`.
- **Fourier transform.** Mathlib's `𝓕f(ξ) = ∫ e^{−2πi⟨x, ξ⟩} f(x) dx`. The Riesz transform `R_j` has
  multiplier `−iξ_j/|ξ|` (PDE §2.3). Dilates are `φ_t(x) = t^{−n} φ(x/t)`. The Poisson kernel is
  `P_t(x) = c_n t (t² + |x|²)^{−(n+1)/2}` with `∫ P_t = 1`.
  It is `TauCeti.halfSpacePoissonKernel (n + 1)` for the normal `e_{n+1}` at `(x, t)` and `(y, 0)`,
  as `2/((n + 1)ω_{n+1}) = c_n`; `∫ P_t = 1` is `TauCeti.integral_halfSpacePoissonKernel`.
- **Upper half-space.** `ℝⁿ⁺¹₊ = ℝⁿ × (0, ∞)` with points `(y, t)`. The cone at `x` is
  `Γ(x) = {(y, t) : |x − y| < t}`, the nontangential maximal function of `F` is
  `NF(x) = sup_{Γ(x)} |F|`, and the box over a ball `B = B(x, r)` is `S(B) = B × (0, r)`. In Lean a
  measure on `ℝⁿ⁺¹₊` is a measure on `EuclideanSpace ℝ (Fin n) × ℝ` that gives no mass to `t ≤ 0`.
- **Kernels.** A standard kernel is a function `K(x, y)` on `x ≠ y` with the size and Hölder bounds
  of §1.4 (on `X`) or §8.1 (on `ℝⁿ`); its constant is `C_K` and its exponent `ε ∈ (0, 1]`.
- **Sectors.** For `0 < θ < π`, `S⁰_θ = {z ≠ 0 : |arg z| < θ}` is an open sector and `S_θ` its
  closure; `S_0 = [0, ∞)`. `H∞(S⁰_θ)` is the space of bounded holomorphic functions on `S⁰_θ` with
  the supremum norm.
- **Elliptic coefficients.** In Layers 12 and 13, `A : ℝⁿ → ℂ^{n×n}` is measurable, with
  `λ|ξ|² ≤ Re A(x)ξ·ξ̄` and `|A(x)ξ·ζ̄| ≤ Λ|ξ||ζ|` for all `ξ, ζ ∈ ℂⁿ` and almost every `x`, where
  `0 < λ ≤ Λ`. "Constants depending on the ellipticity" means on `n`, `λ` and `Λ` only.
- **Reused letters.** `D` is the doubling constant and `D(T)` the domain of an operator; `δ` is the
  scale of dyadic cubes in Layer 1, Kolmogorov's exponent in §1.2, the kernel exponent of PDE §2.3
  in §1.4, an accretivity constant in Layer 9 and a small parameter elsewhere, and `δ₀`, `δ_1` are
  Dirac measures in the Checks of §1.2 and §7.1; `η` is a small number in the Checks of §1.2 and
  §1.3, the truncation radius in §6.2, a cutoff in §8.1, the variable on `Γ` in §9.2 and a small
  constant in Layer 13, and `η_Q`, `η₀` are cutoffs in §13.1; `λ` is a dilation factor in `λB`, a
  coefficient of an atomic decomposition in Layers 2–4, the level of the good-λ inequalities, a
  complex parameter in §9.3, the resolvent variable in §11.1 and the ellipticity constant in Layers
  12 and 13; `μ` is the measure of `X` and, in Layer 11, a sector angle, as is `ν` in Layer 11,
  while elsewhere `ν` is a measure on `ℝⁿ⁺¹₊`; `θ` is a direction in §9.4, a rotation angle in §9.3
  and a sector angle in Layer 11, and `θ_t` are the operators of Layers 12 and 13; `σ` is the dual
  weight in Layers 5 and 6, the cofactor row in §10.2 and the spectrum in §11.1; `Γ` is a cone, the
  curve of §9.2 and the fundamental solution of §10.3; `L` is a Lipschitz constant in Layer 9 and
  the operator `−div A∇` in Layers 12 and 13; `M` is a maximal function and, in §9.2 and §9.3, an
  absolute exponent; `A` is the coefficient matrix, the kernel constant of PDE §2.3 in §1.4, and
  `A(F)`, `C(F)` are the functions of §7.3; `S_θ` is a sector and `S_t` the dyadic average of §12.3;
  `V(x, y)` is a ball measure, `V` the contraction of §11.3 and `∂V` the contour of §9.3; `J` is the
  Jacobian in §10.3 and the form in Layer 12; `ρ` is a mollifier in §10.1, `z(1 + z)^{−2}` in §11.1
  and a radius in §9.3 and §11.3; `ω` is a sector type and `ω_n` the volume of the unit ball; `a` is
  an atom in Layers 2–4 and a datum in §10.3; `h` is the function of the 4 ⇒ 3 step of §3.1 and a
  Lipschitz function in Layer 9; `w` is a weight in Layers 5 and 6, a complex variable in §9.3, a
  difference quotient in §9.4 and a vector of `ℂⁿ` in Layers 12 and 13, of length `1` in Layer 13;
  `ε` is the kernel exponent, the reverse Hölder exponent in §5.2 and, in Layer 13, the parameter of
  the test functions, and a shift in §3.2, and `ε_k = ±1` are signs in §11.2; `φ` is a Schwartz or
  test function and, in §10.3, the solution of Wente's equation; `ψ` is a Schwartz function in
  Layers 3, 7 and 8, a test function in §10.3 and a decaying holomorphic function in Layer 11; `G`
  is a function on `ℝⁿ⁺¹₊` in §7.3 and the curl-free field of Layer 10; `P_t` is the Poisson kernel,
  `P^*` the Poisson maximal function and `P` a polynomial in §9.3, and `p` is an exponent and, in
  §11.3, a polynomial; `r` is a radius, an exponent in §3.2, and in §11.3 a number in `(0, 1)` and a
  rational function; `N` is the nontangential maximal function, an integer in §1.3, §2.1, §3.1, §4.1
  and §8.1, and a nondecreasing function in §6.3; `R` is a radius or scale, `R_j` a Riesz transform
  and `R_Q` a box of Layer 13; `S` is a set in §1.4, the operator of §8.3 and, as `S^{n−1}`, the
  sphere, and `S(B)` is a box; `Φ` is a radial majorant in §3.1 and a Lipschitz map in §4.1, `Φ₀`
  the kernel of the 4 ⇒ 3 step of §3.1, and `Φ_Q` the functions of §13.1; `γ` is the ratio of the
  good-λ inequality in §4.3, and `γ_t` the functions of Layers 12 and 13; `ℓ` is a side length and
  `Λ` the ellipticity constant, and both are functionals in §4.2; `η` is also the weight of the
  barrier in §3.2; `D_k` and `D_k^b` are the dyadic differences of §9.1, where `A` is a Carleson
  constant and `a_Q` are its coefficients; `ψ` is also the function `λe^{−λ}` in §12.3; and `K_r(θ)`
  and `W` are the operators of §11.3.
- **Constants** depend only on the data listed with them, and are quantified before the functions.

## Layer 1: spaces of homogeneous type

The setting of Coifman and Weiss: a metric space with a doubling measure. Layers 2, 5 and 6, §4.1,
§4.3, and the pairing and representation of §4.2 work in this generality; on `ℝⁿ`, §1.2, §1.4 and
§4.1 specialize to statements of PDE §2.1, §2.3 and §2.4.

### 1.1 Doubling measures

Prove, for `(X, d, μ)` as in the Conventions:

- **Growth.** For `0 < r ≤ R` and every `x`,
  `μ(B(x, R)) ≤ D (R/r)^{log₂ D} μ(B(x, r))`, and for `y ∈ B(x, R)`,
  `μ(B(x, R)) ≤ D² (R/r)^{log₂ D} μ(B(y, r))`: cover `[r, R]` by `k ≤ log₂(R/r) + 1` doublings, and
  use `B(x, R) ⊆ B(y, 2R)`.
- **Metric doubling.** A subset of `B(x, R)` whose points are at mutual distance at least `r ≤ R`
  has at most `D(1 + 4R/r)^{log₂ D}` points, since the balls `B(x_i, r/2)` are disjoint, lie in
  `B(x, R + r/2)`, and each has measure at least `μ(B(x, R + r/2))/(D(1 + 4R/r)^{log₂ D})` by the
  growth bound applied at `x_i`. Hence `X` is separable and `μ` is σ-finite.
- **Bounded and unbounded spaces.** `μ(X) < ∞` exactly when `X` is bounded: a bounded `X` is a ball,
  and in an unbounded `X` points `y_k` with `d(x, y_k) ≥ 4 d(x, y_{k−1}) + 1` give disjoint balls
  `B(y_k, d(x, y_k)/2)` of measure at least `D^{−2} μ(B(x, 1))`.
- **Local doubling and differentiation.** `μ` is an instance of Mathlib's `IsUnifLocDoublingMeasure`
  (closed balls: `μ(B̄(x, 2r)) ≤ μ(B(x, 4r)) ≤ D² μ(B̄(x, r))`), so Mathlib's Lebesgue
  differentiation theorem applies: for `f ∈ L¹_loc(μ)`, `⨍_{B(x,r)} |f − f(x)| → 0` as `r → 0` for
  almost every `x`.

*Needs:* for local doubling and differentiation: Mathlib `IsUnifLocDoublingMeasure` and
`IsUnifLocDoublingMeasure.ae_tendsto_average`.

**Checks.**

- Lebesgue measure on `ℝⁿ` has `μ(B(x, 2r)) = 2ⁿ μ(B(x, r))` exactly: `D = 2ⁿ` and `log₂ D = n`.
- On `ℝ`, `|x|^α dx` with `α > −1` gives `μ((−r, r)) = 2r^{α+1}/(α + 1)`, so the ratio at the origin
  is `2^{α+1}`; for `α ≤ −1` the balls around `0` have infinite measure.
- `eˣ dx` on `ℝ` is not doubling: `μ(B(x, r)) = eˣ(e^r − e^{−r})`, and the ratio
  `(e^{2r} − e^{−2r})/(e^r − e^{−r}) = e^r + e^{−r}` is unbounded in `r`.
- Counting measure on `ℤ` with `|·|`: the open ball `B(x, r)` has `2⌈r⌉ − 1` points, so the ratio is
  `1` for `r ≤ 1/2`, `3` for `1/2 < r ≤ 1`, and at most `(4m − 1)/(2m − 1) ≤ 7/3` for `⌈r⌉ = m ≥ 2`:
  `D = 3`. The growth exponent `log₂ 3 > 1` is a bound, not a dimension.
- An unbounded closed `E ⊆ ℝ^N` that is Ahlfors `d`-regular, with `c r^d ≤ 𝓗^d(E ∩ B(x, r)) ≤ C r^d`
  for `x ∈ E` and `r > 0`, is a space of homogeneous type with the restriction of `𝓗^d`:
  `𝓗^d(E ∩ B(x, 2r)) ≤ C(2r)^d ≤ 2^d(C/c) 𝓗^d(E ∩ B(x, r))`, so `D = 2^d C/c`.

### 1.2 Covering and the maximal function

Prove:

- **Weak type `(1, 1)`.** For `f ∈ L¹(μ)` and `t > 0`, `t μ({Mf > t}) ≤ D² ‖f‖₁`. Each point of the
  open set `{Mf > t}` lies in a ball `B` with `μ(B) < ‖f‖₁/t` and `⨍_B |f| > t`. Apply Mathlib's
  Vitali lemma `Vitali.exists_disjoint_subfamily_covering_enlargement` with `τ = 3/2` to the balls
  of radius at most `R` with `⨍_B |f| > t`, so that every ball of the family lies in `4B′` for a
  selected ball `B′` of a disjoint, hence countable, subfamily, and let `R → ∞`.
- **Strong type.** For `1 < p ≤ ∞`, `‖Mf‖_p ≤ C(D, p)‖f‖_p`, with `C(D, ∞) = 1`, by Tau Ceti's
  Marcinkiewicz engine between the weak `(1,1)` and the `L^∞` bounds.
- **Centred and uncentred.** `M_c f ≤ Mf ≤ D² M_c f`, since a ball `B(y, r)` containing `x` lies in
  `B(x, 2r) ⊆ B(y, 4r)`. On `ℝⁿ` the sharper comparison is PDE §2.1's.
- `Mf` is lower semicontinuous, so `{Mf > t}` is open, and `|f| ≤ Mf` almost everywhere by §1.1.
- **Kolmogorov's inequality.** For `0 < δ < 1`, a ball `B` and a measurable `g` with
  `t μ({|g| > t}) ≤ c` for all `t > 0`, `∫_B |g|^δ dμ ≤ (1 − δ)^{−1} c^δ μ(B)^{1−δ}`: split the
  layer-cake integral at `c/μ(B)`.

*Needs:* for the weak type bound: Mathlib `Vitali.exists_disjoint_subfamily_covering_enlargement`;
for the strong type bound: Tau Ceti
`TauCeti.lintegral_rpow_le_of_mul_meas_lt_le_of_le_eLpNormEssSup`; for `|f| ≤ Mf`: §1.1; for
Kolmogorov's inequality: Mathlib `MeasureTheory.lintegral_rpow_eq_lintegral_meas_lt_mul`.

**Checks.**

- On `ℤ` with counting measure, `Mδ₀(k) = 1/(|k| + 1)` for even `k` and `1/(|k| + 2)` for odd `k`:
  the smallest ball containing `0` and `k` has `|k| + 1` or `|k| + 2` points, since a ball centred
  at an integer has an odd number of points. So `Mδ₀ ∉ ℓ¹`, while `t · #{Mδ₀ > t} ≤ 2` for every
  `t > 0`, inside the bound `D² = 9`.
- On `ℝ`, `f = 1_{[0,1]}` has `Mf(x) = 1/x` for `x > 1` (the interval `(0, x + η)`, `η → 0`), twice
  the centred value `1/(2x)`, and `Mf ∉ L¹`.

### 1.3 Dyadic cubes

Prove the existence of a **dyadic system** (Christ (1990), Theorem 11; in the form with exact
partitions, Hytönen–Kairema (2012), Theorem 2.2): there are `δ ∈ (0, 1)` and `0 < c₀ ≤ C₀`,
depending only on `D`, and for every `k ∈ ℤ` a countable partition `𝒟_k` of `X` into Borel sets,
such that

- every `Q ∈ 𝒟_k` has a centre `z_Q` with `B(z_Q, c₀δ^k) ⊆ Q ⊆ B(z_Q, C₀δ^k)`;
- for `l ≥ k`, every `Q′ ∈ 𝒟_l` lies in exactly one `Q ∈ 𝒟_k` (nestedness), and every `Q ∈ 𝒟_k`
  is the union of the `Q′ ∈ 𝒟_{k+1}` it contains, which are at most `N(D)` in number;
- **small boundaries** (Christ (1990), Theorem 11): there are `κ > 0` and `C`, depending only on
  `D`, with `μ({x ∈ Q : d(x, X ∖ Q) ≤ tδ^k}) ≤ C t^κ μ(Q)` for `Q ∈ 𝒟_k` and `0 < t ≤ 1`.

Consequences: `μ(Q̂) ≤ C(D) μ(Q)` for the parent `Q̂` of `Q`; for each ball `B(x, r)` and the level
`k` with `δ^{k+1} < r ≤ δ^k`, at most `N(D)` cubes of `𝒟_k` meet `B(x, r)`, each of measure
comparable to `μ(B(x, r))`; the dyadic maximal function `M_𝒟 f(x) = sup_{Q ∋ x} ⨍_Q |f|` satisfies
`M_𝒟 f ≤ C(D) M f` and `t μ({M_𝒟 f > t}) ≤ ‖f‖₁` by the disjointness of maximal cubes; and Lebesgue
differentiation along cubes holds. If `X` is bounded, `𝒟_k = {X}` for all `k` with `δ^k` large
compared with the diameter.

*Needs:* for the existence of the system: §1.1; for the dyadic maximal function: §1.2.

**Checks.**

- On `ℝⁿ` with the Euclidean metric, the cubes `[m2^{−k}, (m + 1)2^{−k})` (`δ = 1/2`, Tau Ceti's
  `TauCeti.dyadicCube` with the level reversed) form a dyadic system with `c₀ = 1/2` and
  `C₀ = √n/2 + η` for any `η > 0`; the boundary layer `{x ∈ Q : d_∞(x, ℝⁿ ∖ Q) ≤ tℓ(Q)}` in the
  distance `d_∞(x, y) = max_i |x_i − y_i|`, which contains the Euclidean layer because `d_∞` is at
  most the Euclidean distance, has measure `|Q|(1 − (1 − 2t)ⁿ) ≤ 2nt|Q|` for `t ≤ 1/2`, so `κ = 1`.
- On `ℤ` with counting measure, every cube of a level `k` with `C₀δ^k ≤ 1` is a single point, since
  then `B(z_Q, C₀δ^k) = {z_Q}`.

### 1.4 The Calderón–Zygmund decomposition and singular integrals

Prove the **Calderón–Zygmund decomposition**: for `f ∈ L¹(μ)` and `t > 0`, with `t > ⨍_X |f|` when
`μ(X) < ∞`, there are disjoint cubes `Q_j` of §1.3 and functions `g, b_j` with `f = g + Σ_j b_j`
(convergent in `L¹` and almost everywhere), `|g| ≤ C(D) t` almost everywhere, `‖g‖₁ ≤ ‖f‖₁`,
`b_j = (f − f_{Q_j}) 1_{Q_j}`, `∫ b_j = 0`, `‖b_j‖₁ ≤ 2C(D) t μ(Q_j)` and `Σ_j μ(Q_j) ≤ ‖f‖₁/t`. The
`Q_j` are the maximal cubes with `⨍_Q |f| > t`; they exist because `⨍_Q |f|` tends to `0` (if
`μ(X) = ∞`) or to `⨍_X |f| < t` (if `X` is bounded) along the ancestors of a cube. On `ℝⁿ` this is
PDE §2.3's decomposition with constant `2ⁿ`.

A **Calderón–Zygmund operator on `X`** is a bounded linear operator `T` on `L²(μ)` with a kernel
`K : {x ≠ y} → ℂ` satisfying

- `|K(x, y)| ≤ C_K / V(x, y)`,
- `|K(x, y) − K(x, y′)| + |K(y, x) − K(y′, x)| ≤ C_K (d(y, y′)/d(x, y))^ε / V(x, y)` for
  `d(y, y′) ≤ d(x, y)/2`,

with `Tf(x) = ∫ K(x, y) f(y) dμ(y)` for almost every `x ∉ S` whenever `f ∈ L²(μ)` vanishes outside a
bounded closed set `S` (the integral converges absolutely there). Prove that such a `T` is of weak
type `(1, 1)` and bounded on `Lᵖ(μ)` for `1 < p < ∞`, with constants depending only on `D`, `C_K`,
`ε`, `p` and `‖T‖_{L²→L²}` (Coifman–Weiss (1971), Chapter III; Stein (1993), Chapter I): by the
decomposition, the Hörmander bound
`∫_{d(x, y₀) ≥ 2 d(y, y₀)} |K(x, y) − K(x, y₀)| dμ(x) ≤ C(D, C_K, ε)`, which the Hölder bound and
the growth bound of §1.1 give by summing over the annuli
`2^k d(y, y₀) ≤ d(x, y₀) < 2^{k+1} d(y, y₀)`, Tau Ceti's Marcinkiewicz engine between the weak types
`(1, 1)` and `(2, 2)` for `1 < p < 2`, and duality for `p > 2` (the adjoint has the kernel
`K(y, x)̄`, with the same Hölder bounds and the size bound with constant `D C_K`).

- **The Euclidean class.** On `EuclideanSpace ℝ (Fin n)` with `volume`, `V(x, y) = ω_n|x − y|ⁿ` with
  `ω_n` the volume of the unit ball, so every Calderón–Zygmund operator of PDE §2.3
  (`CalderonZygmundOperator`) is one on `X` with `C_K = ω_n A` and exponent `min(δ, 1)`, where `A`
  is the kernel constant and `δ` the exponent of PDE §2.3, since `(d(y, y′)/d(x, y))^δ` is at most
  `(d(y, y′)/d(x, y))^{min(δ, 1)}` when the ratio is at most `1/2`; its bounded closed sets are its
  compact sets. Conversely, a Calderón–Zygmund operator on `X = ℝⁿ` is one of PDE §2.3 with
  `A = C_K/ω_n` and `δ = ε`.

*Needs:* for the decomposition: §1.3 and Mathlib `IsUnifLocDoublingMeasure.ae_tendsto_average`; for
the weak type and `Lᵖ` bounds: §1.1 and Tau Ceti `TauCeti.lintegral_rpow_le_of_rpow_mul_meas_lt_le`;
for the Euclidean class: PDE §2.3.

**Checks.**

- The identity on `L²(μ)` with `K = 0` is a Calderón–Zygmund operator on every `X`, so the
  constants are at least `1`.
- The Hilbert transform on `ℝ`, kernel `1/(π(x − y))`, is an instance: `V(x, y) = 2|x − y|`, so
  the size bound holds with `C_K = 2/π`, and for `|y − y′| ≤ |x − y|/2`,
  `|1/(x − y) − 1/(x − y′)| = |y − y′|/(|x − y||x − y′|) ≤ 2|y − y′|/|x − y|²`, so each Hölder term
  is at most `(4/π)(|y − y′|/|x − y|)/V(x, y)`: `C_K = 8/π`, `ε = 1`.
- Multiplication by `d(x, x₀)` on an unbounded `X` has kernel `0`, which satisfies both bounds, and
  is unbounded on `L²(μ)`: the `L²` bound is part of the definition, as in PDE §2.3.

### Dependencies

PDE §2.3 (the Euclidean Calderón–Zygmund class); Tau Ceti's Marcinkiewicz engines; Mathlib's Vitali
covering lemma, layer-cake formula, `IsUnifLocDoublingMeasure` and Lebesgue differentiation theorem.

## Layer 2: the atomic Hardy space

The Hardy space of Coifman and Weiss (1977): sums of atoms with summable coefficients. It replaces
`L¹` at the endpoint of Calderón–Zygmund theory, and it makes sense on every space of homogeneous
type.

### 2.1 Atoms

For `1 < q ≤ ∞`, a **`(1, q)`-atom** is a function `a` that vanishes almost everywhere outside a
ball `B`, with `‖a‖_q ≤ μ(B)^{1/q − 1}` and `∫ a dμ = 0`. When `μ(X) < ∞` the constant function
`μ(X)^{−1}` is also a `(1, q)`-atom. The **atomic norm** of a measurable `f` is
`‖f‖_{H¹_q} = inf Σ_j |λ_j|`. The infimum is over all sequences of `(1, q)`-atoms `a_j` and
coefficients `λ_j` with `f = Σ_j λ_j a_j` almost everywhere, and it is `∞` if there is none.
`H¹_q(X)` is the space of `f` with `‖f‖_{H¹_q} < ∞`. Prove:

- Every `(1, q)`-atom has `‖a‖₁ ≤ 1`, by Hölder's inequality. So a series `Σ λ_j a_j` with
  `Σ |λ_j| < ∞` converges absolutely in `L¹` and almost everywhere, and `‖f‖₁ ≤ ‖f‖_{H¹_q}`.
- `H¹_q(X)` is a Banach space with the atomic norm, continuously embedded in `L¹(μ)`. It contains
  every `f ∈ L^q(μ)` that vanishes outside a ball `B` and has mean zero, with
  `‖f‖_{H¹_q} ≤ μ(B)^{1 − 1/q}‖f‖_q`.
- For `q₂ ≤ q₁`, every `(1, q₁)`-atom is a `(1, q₂)`-atom. So `H¹_∞ ⊆ H¹_{q₁} ⊆ H¹_{q₂}`, with
  `‖f‖_{H¹_{q₂}} ≤ ‖f‖_{H¹_{q₁}} ≤ ‖f‖_{H¹_∞}`.
- If `μ(X) = ∞`, every `f ∈ H¹_q(X)` has `∫ f dμ = 0`.

*Needs:* for the Banach space: Mathlib `MeasureTheory.Lp` and its completeness; for the norm
bounds: Mathlib `MeasureTheory.eLpNorm_le_eLpNorm_mul_rpow_measure_univ`.

**Checks.**

- On `ℝ`, `a = ½(1_{[0,1]} − 1_{[−1,0]})` is a `(1, ∞)`-atom for `B = (−1, 1)`:
  `‖a‖_∞ = 1/2 = |B|^{−1}`, and `∫ a = 0`.
- On `ℝ`, `‖1_{[0,1)} − 1_{[N,N+1)}‖_{H¹_∞} ≤ 2⌈log₂ N⌉ + 2` for `N ≥ 1`, while the `L¹` norm is
  `2`. Put `g_k = 2^{−k}1_{[0,2^k)}`. Each `g_k − g_{k+1}` is a `(1, ∞)`-atom for the interval
  `(0, 2^{k+1})`, so `1_{[0,1)} − g_K` is a sum of `K` atoms, and the same holds for the translates
  by `N`. For `K = ⌈log₂ N⌉`, `g_K − 2^{−K}1_{[N, N+2^K)}` is twice an atom for `(0, 2^{K+1})`. §4.2
  shows that the growth `log N` is attained.
- If `μ(X) < ∞`, the constant `1` has `‖1‖_{H¹_q} ≤ μ(X)` and `∫ 1 ≠ 0`. The constant atom is what
  lets `H¹_q(X)` contain functions with nonzero mean.

### 2.2 Independence of the exponent

Prove that `H¹_q(X) = H¹_∞(X)` for `1 < q < ∞`, with
`‖f‖_{H¹_q} ≤ ‖f‖_{H¹_∞} ≤ C(D, q)‖f‖_{H¹_q}` (Coifman–Weiss (1977)). It suffices to write a
`(1, q)`-atom `a` on a ball `B` as `Σ_k λ_k a_k`, with `(1, ∞)`-atoms `a_k` and `Σ |λ_k| ≤ C(D, q)`.

Let `g_k` be the good part of the decomposition of §1.4 for `a` at height `t_k = 2^k μ(B)^{−1}`, and
write `a = g_{k₀} + Σ_{k ≥ k₀} (g_{k+1} − g_k)`.

- For `k₀ = k₀(D)` the maximal cubes lie in a fixed enlargement `C(D)B` of `B`, and `g_{k₀}` is a
  bounded multiple of a `(1, ∞)`-atom on `C(D)B`.
- On each maximal cube `Q` at height `t_k`, `(g_{k+1} − g_k)1_Q` has mean zero, and it is at most
  `C(D) t_k μ(Q)` times a `(1, ∞)`-atom on a ball containing `Q`.
- The coefficients are summed by
  `Σ_k t_k μ({M_𝒟 a > t_k}) ≤ 2 ∫_{C(D)B} M_𝒟 a ≤ C(D, q)`. This uses Hölder's inequality, the
  `L^q` bound of §1.2 and `q > 1`.

From here on `H¹(X)` is `H¹_∞(X)` with its norm. The atoms of any finite exponent `q > 1` give an
equivalent norm.

*Needs:* §1.2, §1.4 and §2.1; for the dyadic maximal function: §1.3.

**Checks.**

- At `q = 1` the norms are not equivalent. A `(1, 1)`-atom would be any mean-zero `a` that vanishes
  outside a ball, with `‖a‖₁ ≤ 1`. On `ℝ`, `f = 1_{[0,1)} − 1_{[N,N+1)}` is twice such an atom for
  `(0, N + 1)`. Its `H¹` norm grows like `log N` (§4.2).

### 2.3 Singular integrals on `H¹`

Let `T` be a Calderón–Zygmund operator on `X` (§1.4), and let `T̃` be its extension of weak type
`(1, 1)` from `L¹ ∩ L²` to `L¹`, with values in the measurable functions. Prove that `T̃` maps
`H¹(X)` to `L¹(μ)`, with `‖T̃f‖₁ ≤ C‖f‖_{H¹}`, where `C` depends on `D`, `C_K`, `ε` and
`‖T‖_{L²→L²}` (Coifman–Weiss (1977)).

The atoms are handled one at a time. Let `a` be a `(1, ∞)`-atom on `B = B(x₀, r)`.

- On `2B`, `∫_{2B} |Ta| ≤ μ(2B)^{1/2}‖T‖‖a‖₂ ≤ D^{1/2}‖T‖`.
- Off `2B`, the cancellation of `a` gives
  `|Ta(x)| ≤ ∫_B |K(x, y) − K(x, x₀)||a(y)| dμ(y)`. Its integral over `X ∖ 2B` is at most the
  Hörmander constant of §1.4.
- When `μ(X) < ∞`, the constant atom has `‖T(μ(X)^{−1})‖₁ ≤ ‖T‖`.

For `f = Σ λ_j a_j`, the partial sums converge to `f` in `L¹`. So their images converge to `T̃f` in
measure, by the weak type bound, while `Σ λ_j Ta_j` converges absolutely in `L¹`. The two limits
agree almost everywhere.

- **Hilbert-space-valued kernels.** Let `𝓗` be a separable Hilbert space and `T` a bounded operator
  from `L²(μ)` to `L²(μ; 𝓗)` whose kernel `K : {x ≠ y} → 𝓗` satisfies the bounds and the
  representation of §1.4 with `|·|` the norm of `𝓗`. Then `T` is of weak type `(1, 1)` and maps
  `H¹(X)` to `L¹(μ; 𝓗)`, with constants depending on `D`, `C_K`, `ε` and `‖T‖`: the proofs of §1.4
  and of this section apply word for word.

No extension from finite sums of atoms is used, and such extensions need care. Bownik (2005) gives a
linear functional that is uniformly bounded on `(1, ∞)`-atoms but has no bounded extension to `H¹`.
Meda–Sjögren–Vallarino (2008) give conditions under which the extension works; on `ℝⁿ` this is §3.3.

*Needs:* for the bound on atoms: §1.4 (the Hörmander bound and the `L²` bound) and §2.1; for the
passage to `H¹`: §1.4 (the weak type bound), §2.2 and Mathlib `MeasureTheory.TendstoInMeasure`.

**Checks.**

- Take the atom `a = ½(1_{[0,1]} − 1_{[−1,0]})` of §2.1 and the Hilbert transform, the Riesz
  transform of `ℝ` (PDE §2.3), with `H1_{[α,β]}(x) = π^{−1} log|(x − α)/(x − β)|`. Then
  `Ha(x) = (2π)^{−1} log|x²/(x² − 1)|`. It has integrable logarithmic singularities at `0` and `±1`,
  and it is `O(x^{−2})` at infinity, so `Ha ∈ L¹`. By contrast `H1_{[0,1]}` decays like `1/(πx)` and
  is not integrable. The cancellation of the atom is what makes the image integrable.

### Dependencies

Layer 1; Mathlib's Lebesgue spaces, Hölder's inequality and convergence in measure.

## Layer 3: the real Hardy space of `ℝⁿ`

On `ℝⁿ` the atomic space of Layer 2, for Euclidean balls, is the real Hardy space of Fefferman and
Stein (1972). It has three further descriptions: by maximal functions, by the Poisson extension, and
by the Riesz transforms. This layer works on `EuclideanSpace ℝ (Fin n)` with Lebesgue measure.

### 3.1 Maximal characterizations

For `φ ∈ 𝒮(ℝⁿ)` and `f ∈ L¹(ℝⁿ)`, the **smooth maximal function** is
`M_φ f(x) = sup_{t > 0} |φ_t * f(x)|`. For `N ∈ ℕ`, let `𝔉_N` be the set of `φ ∈ 𝒮(ℝⁿ)` with
`sup_x (1 + |x|)^N |∂^β φ(x)| ≤ 1` for all `|β| ≤ N`. The **grand maximal function** is
`𝓜_N f(x) = sup_{φ ∈ 𝔉_N} sup_{|x − y| < t} |φ_t * f(y)|`, and the Poisson maximal function is
`P^* f(x) = sup_{t > 0} |P_t * f(x)|`.

Prove that for every `N ≥ N₀(n)` and `f ∈ L¹(ℝⁿ)` the following are equivalent, with comparable
norms (Fefferman–Stein (1972); Stein (1993), Chapter III):

1. `f ∈ H¹(ℝⁿ)`, the atomic space `H¹` of §2.2;
2. `𝓜_N f ∈ L¹`;
3. `M_φ f ∈ L¹` for one `φ ∈ 𝒮(ℝⁿ)` with `∫ φ ≠ 0`;
4. `P^* f ∈ L¹`.

The constants depend on `n`, `N` and, in item 3, on `φ`.

- **Approximate identities.** If `|φ(x)| ≤ Φ(|x|)` with `Φ` bounded, decreasing and
  `∫ Φ(|x|) dx < ∞`, then `sup_{t > 0} |φ_t * f(x)| ≤ (∫ Φ(|y|) dy) Mf(x)` and
  `sup_{|x − y| < t} |φ_t * f(y)| ≤ C(n, Φ) Mf(x)`, since `Φ(|y − z|/t) ≤ Φ(max(|x − z|/t − 1, 0))`
  for `|x − y| < t`. In particular `P_t * |g| ≤ Mg` and
  `sup_{|x − y| < t} |P_t * f(y)| ≤ C(n) Mf(x)`.
- **Whitney decomposition.** Every open `O ⊊ ℝⁿ` is the union of the maximal dyadic cubes `Q_j` with
  `2√n ℓ(Q_j) ≤ dist(Q_j, ℝⁿ ∖ O)`; they are disjoint, satisfy `dist(Q_j, ℝⁿ ∖ O) ≤ 6√n ℓ(Q_j)`, and
  at most `C(n)` of the cubes `(9/8)Q_j` meet at any point. There are smooth `φ_j ≥ 0` supported in
  `(9/8)Q_j` with `Σ_j φ_j = 1_O` and `|∂^βφ_j| ≤ C(n, β) ℓ(Q_j)^{−|β|}`.
- **1 ⇒ 2.** Let `a` be a `(1, ∞)`-atom on `B(x₀, r)`. On `B(x₀, 2r)`, `𝓜_N a ≤ C(n) ‖a‖_∞`. Off it,
  the mean zero and Taylor's theorem give `𝓜_N a(x) ≤ C(n) r |x − x₀|^{−n−1}`.
- **2 ⇒ 3 and 2 ⇒ 4.** These are pointwise: `M_φ f ≤ C(φ, N) 𝓜_N f`. The Poisson kernel is
  `Σ_{k ≥ 0} 2^{−k} (ψ^{(k)})_{2^k}` with `ψ^{(k)}` bounded in `𝔉_N`, so `P^* f ≤ C(n, N) 𝓜_N f`.
- **4 ⇒ 3.** Pointwise, for one Schwartz function built from Poisson kernels. The function
  `h(u) = e^{−u^{1/4}} sin(u^{1/4})` has `∫_0^∞ u^k h(u) du = 0` for every `k ≥ 0` (substitute
  `u = s⁴`; `(1 − i)⁴ = −4`), and `∫_0^∞ h(u)/(1 + u) du = π e^{−√2}` (substitute `u = s⁴`, which
  gives `4 Im ∫_0^∞ s³e^{−(1−i)s}(1 + s⁴)^{−1} ds`, and turn the contour to the ray `arg s = π/4`,
  on which the integrand is real; the imaginary part comes from the pole `s = e^{iπ/4}` on that ray,
  which contributes `πi` times its residue `e^{−√2}/4`). Put `ϑ(s) = e^{√2} h(s − 1)/(π s)` for
  `s > 1`, so that `∫_1^∞ ϑ = 1` and `∫_1^∞ s^k ϑ(s) ds = 0` for `k ≥ 1`. Then
  `Φ₀ = ∫_1^∞ ϑ(s) P_s ds` has `𝓕Φ₀(ξ) = ∫_1^∞ ϑ(s) e^{−2πs|ξ|} ds`, which is `1` plus a function of
  `|ξ|` vanishing to infinite order at `0` and decays exponentially, so `Φ₀ ∈ 𝒮`, `∫ Φ₀ = 1`, and
  `M_{Φ₀} f ≤ (∫_1^∞ |ϑ|) P^* f`.
- **3 ⇒ 2.** Fefferman and Stein's comparison of the grand maximal function with a nontangential
  maximal function of `φ_t * f`, which writes each element of `𝔉_N` through dilates of `φ` and uses
  `φ ∈ 𝒮`.
- **2 ⇒ 1.** The atomic decomposition. Decompose each open set `{𝓜_N f > 2^k}`, which has finite
  measure, by the Whitney decomposition with its partition of unity, and let `g_k` be `f` with each
  localized piece replaced by its average. Then `|g_k| ≤ C 2^k`, `f = Σ_k (g_{k+1} − g_k)`, and each
  difference is a sum of bounded multiples of `(1, ∞)`-atoms, with total coefficient at most
  `C Σ_k 2^k |{𝓜_N f > 2^k}| ≤ 2C ‖𝓜_N f‖₁`.

*Needs:* for the Whitney decomposition: Tau Ceti `TauCeti.dyadicCube` and Mathlib `ContDiffBump`;
for 1 ⇒ 2: §2.1 and §2.2; for the comparisons: PDE §2.1 (the maximal function on `ℝⁿ`) and Mathlib
`SchwartzMap`; for 2 ⇒ 1: §2.1.

**Checks.**

- `f = 1_{[0,1]}` on `ℝ` is not in `H¹`. For `x ≥ 1`,
  `P_x * f(x) = π^{−1} ∫_0^1 x/(x² + (x − y)²) dy ≥ 1/(2πx)`, since `(x − y)² ≤ x²` for `0 ≤ y ≤ 1`.
  So `P^* f ∉ L¹`, as item 4 requires, and this agrees with the mean-zero condition of §2.1.
- The descriptions are invariant under `L¹`-normalized dilation. Put `f_s(x) = s^{−n} f(x/s)`. Atoms
  on `B` go to atoms on `sB`, since `s^{−n}|B|^{−1} = |sB|^{−1}`, and
  `M_φ(f_s)(x) = s^{−n} M_φ f(x/s)`. So both `‖f_s‖_{H¹} = ‖f‖_{H¹}` and `‖M_φ f_s‖₁ = ‖M_φ f‖₁`.

### 3.2 The Riesz transform characterization

For `f ∈ L¹(ℝⁿ)`, say that `R_j f ∈ L¹` if there is `g_j ∈ L¹(ℝⁿ)` with
`𝓕g_j(ξ) = −iξ_j/|ξ| · 𝓕f(ξ)` for every `ξ ≠ 0`. Then put `R_j f = g_j`. Prove that `f ∈ H¹(ℝⁿ)`
exactly when `f ∈ L¹` and `R_j f ∈ L¹` for `j = 1, …, n`, with
`‖f‖_{H¹} ≈ ‖f‖₁ + Σ_j ‖R_j f‖₁` and constants depending on `n` (Fefferman–Stein (1972)).

- **⇒.** By §2.3 for the Calderón–Zygmund operators `R_j` (PDE §2.3). On `L¹ ∩ L²` the weak type
  extension has the Fourier-side symbol, by Plancherel's theorem. For `f ∈ H¹`, the partial sums of
  an atomic decomposition converge to `f` in `L¹` and their images converge in `L¹` (§2.3), so the
  Fourier transforms converge uniformly and the symbol identity passes to the limit.
- **Subharmonicity** (Stein–Weiss (1960)). If `F = (u₀, …, u_n)` is `C²` on `ℝⁿ⁺¹₊` with
  `∂_t u_j = ∂_j u₀`, `∂_j u_k = ∂_k u_j` and `∂_t u₀ + Σ_j ∂_j u_j = 0`, then `|F|^r` is
  subharmonic, in the sense of Tau Ceti's `TauCeti.SubharmonicOn` on
  `ℝⁿ⁺¹ = EuclideanSpace ℝ (Fin (n + 1))` (continuous, with the local sub-mean-value inequality),
  for `r ≥ (n − 1)/n` when `n ≥ 2`, and for every `r > 0` when `n = 1`. A continuous subharmonic
  `v ≥ 0` on `ℝⁿ⁺¹₊` that is bounded on `ℝⁿ × [ε, ∞)` satisfies `v(x, t + ε) ≤ P_t * v(·, ε)(x)`:
  apply Tau Ceti's comparison principle `TauCeti.SubharmonicOn.le_of_le_frontier` on the half-balls
  `{|(x, t)| < R, t > 0}` to `v(·, · + ε)` and the harmonic function
  `P_t * v(·, ε) + η(t + P_t * log(2 + |·|))`, extended to `t = 0` by `v(·, ε) + η log(2 + |·|)`
  (for the bounded continuous `v(·, ε) ≥ 0`, `P_t * v(·, ε)` is `TauCeti.halfSpacePoissonIntegral`,
  harmonic, `≥ 0` and continuous up to `t = 0` by `TauCeti.harmonicOnNhd_halfSpacePoissonIntegral`,
  `TauCeti.halfSpacePoissonIntegral_nonneg` and `TauCeti.tendsto_halfSpacePoissonIntegral`; for the
  unbounded `log(2 + |·|)` the same proofs run with the bound `log(2 + |y|)`),
  then let `R → ∞` and `η → 0`.
- **⇐.** The conjugate system `F = (P_t * f, P_t * R_1 f, …, P_t * R_n f)` satisfies these
  equations; take `r = (n − 1)/n` when `n ≥ 2` and `r = 1/2` when `n = 1`. By the previous bullet
  and the approximate identities of §3.1, `|F(x, t + ε)|^r ≤ P_t * |F(·, ε)|^r ≤ M(|F(·, ε)|^r)(x)`.
  Since `M` is bounded on `L^{1/r}`, `‖sup_t |F(·, t + ε)|‖₁ ≤ C‖F(·, ε)‖₁ ≤ C‖F(·, 0)‖₁`; let
  `ε → 0` and conclude by §3.1, item 4.

*Needs:* for ⇒: §2.3 and PDE §2.3 (the Riesz transforms); for the subharmonicity: Tau Ceti
`TauCeti.SubharmonicOn`, `TauCeti.SubharmonicOn.le_of_le_frontier` and
`TauCeti.halfSpacePoissonIntegral` with its lemmas above; for ⇐: §3.1 and PDE §2.1;
Mathlib's Fourier transform `𝓕` (`Real.fourier_eq`) and harmonic functions
(`InnerProductSpace.HarmonicOnNhd`).

**Checks.**

- If `f ∈ L¹` and every `R_j f ∈ L¹`, then `𝓕f(0) = 0`. `𝓕g_j` is continuous, and
  `−iξ_j/|ξ| · 𝓕f(ξ)` tends to `∓i𝓕f(0)` along `ξ = ±s e_j`, `s → 0⁺`. This agrees with §2.1, where
  `μ(X) = ∞` forces mean zero.
- On `ℝ`, the atom `a` of §2.1 has `Ha ∈ L¹` and `1_{[0,1]}` has `H1_{[0,1]} ∉ L¹` (§2.3). These
  agree with `a ∈ H¹` and with the first check of §3.1.

### 3.3 Consequences

Prove:

- **Riesz transforms on `H¹`.** `R_k` maps `H¹(ℝⁿ)` to itself boundedly. `R_j R_k` is a
  Calderón–Zygmund operator with symbol `−ξ_jξ_k/|ξ|²` (PDE §2.3), so it maps `H¹` to `L¹` by §2.3,
  and §3.2 applies to `R_k f`.
- **Lower semicontinuity.** If `f_k → f` in `L¹(ℝⁿ)`, then `‖f‖_{H¹} ≤ C(n) lim inf_k ‖f_k‖_{H¹}`.
  Here `φ_t * f_k → φ_t * f` pointwise, so `M_φ f ≤ lim inf_k M_φ f_k`; conclude by Fatou's lemma
  and §3.1.
- **Finite atomic decompositions** (Meda–Sjögren–Vallarino (2008), Theorem 3.1 (i) and (ii)).
  Fix `1 < q < ∞`. On the finite
  linear combinations of `(1, q)`-atoms, the norm `inf Σ |λ_j|` over finite decompositions is
  equivalent to `‖·‖_{H¹}`. The same holds for finite combinations of continuous `(1, ∞)`-atoms.
  Hence a linear map from finite combinations of `(1, q)`-atoms into a Banach space, uniformly
  bounded on `(1, q)`-atoms, extends to a bounded operator on `H¹(ℝⁿ)` (their Corollary 3.4).
  Bownik's example (§2.3)
  shows that continuity cannot be dropped at `q = ∞`.

*Needs:* for the transforms on `H¹`: §2.3, §3.2 and PDE §2.3 (the Mihlin–Hörmander theorem); for the
lower semicontinuity: §3.1 and Mathlib `MeasureTheory.lintegral_liminf_le`; for the finite
decompositions: §3.1.

**Checks.**

- On `ℝ`, `H² = −1` on functions with `𝓕f(0) = 0`, since `(−i sgn ξ)² = −1`. So
  `‖f‖₁ + ‖Hf‖₁ = ‖H(Hf)‖₁ + ‖Hf‖₁`: `H` is an isomorphism of `H¹(ℝ)` onto itself, as the first
  bullet requires.

### Dependencies

Layer 2; PDE §2.1 and §2.3 (the maximal function on `ℝⁿ`, Calderón–Zygmund operators on `ℝⁿ`, the
Riesz transforms and the Mihlin–Hörmander theorem); Tau Ceti's dyadic cubes and subharmonic
functions; Mathlib's Schwartz space, Fourier transform, harmonic functions, bump functions and
Fatou's lemma.

## Layer 4: `BMO` and the duality with `H¹`

Functions of bounded mean oscillation on a space of homogeneous type, the John–Nirenberg inequality
in that generality, the duality `H¹(X)* = BMO(X)`, and the two tools that follow from it: the sharp
maximal inequality and interpolation between `H¹ → L¹` and `Lᵖ` bounds.

### 4.1 `BMO(X)` and the John–Nirenberg inequality

For `f ∈ L¹_loc(μ)`, `‖f‖_{BMO} = sup_B ⨍_B |f − f_B| dμ`, the supremum over all balls. `BMO(X)` is
the space of `f` with `‖f‖_{BMO} < ∞`; modulo constants it is a Banach space. Prove:

- `sup_B inf_{c ∈ ℂ} ⨍_B |f − c| ≤ ‖f‖_{BMO} ≤ 2 sup_B inf_{c ∈ ℂ} ⨍_B |f − c|`. A Lipschitz map
  `Φ : ℂ → ℂ` with constant `1` has `‖Φ ∘ f‖_{BMO} ≤ 2‖f‖_{BMO}`; in particular the truncations of
  the real and imaginary parts of `f` at height `N` lie in `BMO` with norm at most `2‖f‖_{BMO}`.
- **John–Nirenberg on `X`.** There are `c, C > 0`, depending only on `D`, with
  `μ({x ∈ B : |f(x) − f_B| > s}) ≤ C exp(−c s/‖f‖_{BMO}) μ(B)` for every ball `B` and `s > 0`. Prove
  it first for the cubes of §1.3, where `‖f‖_{BMO,𝒟} = sup_Q ⨍_Q |f − f_Q|` over the cubes `Q` of
  §1.3, by the Calderón–Zygmund decomposition of `(f − f_Q)1_Q` at height `2‖f‖_{BMO,𝒟}` relative to
  the descendants of `Q`, iterated; a cube `Q` lies between two balls of comparable measure, so the
  oscillation over cubes is at most `C(D)‖f‖_{BMO}`. For a ball `B`, use the at most `N(D)` cubes of
  comparable measure that cover it (§1.3).
- **`BMO_q`.** For `1 ≤ q < ∞`, `sup_B (⨍_B |f − f_B|^q)^{1/q} ≤ C(D, q)‖f‖_{BMO}`.

On `ℝⁿ` with Euclidean balls, `BMO(X)` and the John–Nirenberg inequality are PDE §2.4's; this
section is their generalization and does not replace them.

*Needs:* for the inequality on `X`: §1.3 and §1.4.

**Checks.**

- `1_{(0,∞)}` on `ℝ` has `‖1_{(0,∞)}‖_{BMO} = 1/2`. On `I = (−s, t)` the mean is `t/(s + t)`, and
  `⨍_I |f − f_I| = 2st/(s + t)² ≤ 1/2`, with equality when `s = t`; intervals not containing `0`
  give `0`.
- `log|x|` on `ℝ`: on `(0, 1)` the mean is `−1` and `⨍_{(0,1)} |log x + 1| = 2/e`, because
  `∫_0^{1/e} (−1 − log x) dx = [−x log x]_0^{1/e} = 1/e`. On `(−1, 1)`,
  `|{x : |log|x| + 1| > s}| = 2e^{−1−s}` for `s ≥ 1`. So the decay in the John–Nirenberg inequality
  is exactly exponential for this function, and `BMO ⊄ L^∞`.

### 4.2 Duality

Prove the duality theorem (Fefferman (1971) and Fefferman–Stein (1972) on `ℝⁿ`; Coifman–Weiss (1977)
on `X`).

- **The pairing.** For `b ∈ BMO(X)` and `f ∈ L^∞(μ)` vanishing outside a ball, with `∫ f = 0` when
  `μ(X) = ∞`: `|∫ f b dμ| ≤ C‖f‖_{H¹}(‖b‖_{BMO} + |b_X|)`, where `b_X = ⨍_X b` is present only when
  `μ(X) < ∞`. For a `(1, ∞)`-atom `a` on `B`, `|∫ a b| = |∫ a (b − b_B)| ≤ ‖b‖_{BMO}`. For bounded
  `b` the bound passes to `f = Σ λ_j a_j` because the series converges in `L¹`. For general `b`,
  apply it to the truncations of §4.1 and let the height tend to `∞` by dominated convergence.
- **Representation.** If `μ(X) = ∞`, every bounded linear functional `ℓ` on `H¹(X)` is
  `ℓ(f) = ∫ f b` on the functions of the pairing, for a `b ∈ BMO(X)` that is unique up to a
  constant, with `‖b‖_{BMO} ≤ C(D)‖ℓ‖`. On a ball `B`, `‖f‖_{H¹} ≤ C(D)μ(B)^{1/2}‖f‖₂` for mean-zero
  `f ∈ L²(B)` (§2.1, §2.2), so `ℓ` is a bounded functional on that space and is given by some
  `b_B ∈ L²(B)`, unique up to a constant. The `b_B` for an increasing sequence of balls glue, and
  testing `ℓ` on `(1, 2)`-atoms bounds `⨍_B |b − b_B|²`. If `μ(X) < ∞`, the same holds with `b`
  unique and the norm `‖b‖_{BMO} + |b_X|`.
- **Calderón–Zygmund operators on `L^∞`.** For a Calderón–Zygmund operator `T` on `ℝⁿ` (§1.4) and
  `φ ∈ L^∞(ℝⁿ)`, define `Tφ`, modulo constants, as the limit in `L¹_loc` as `R → ∞` of
  `T(φ1_{B(0,R)}) − ∫_{1 ≤ |y| < R} K(0, y)φ(y) dy`; the limit exists by the Hölder bound of the
  kernel. Prove `‖Tφ‖_{BMO} ≤ C(n, C_K, ε, ‖T‖)‖φ‖_∞`, from PDE §2.4's bound for `φ1_{B(0,R)}`,
  uniformly in `R`, and `∫ f · Tφ = ∫ (T^t f) φ` for `f ∈ H¹(ℝⁿ)`, where `T^t` is the transpose,
  with kernel `K(y, x)`, and `T^t f ∈ L¹` by §2.3. The constant ambiguity is harmless because
  `∫ f = 0`.
- **The dual of `L¹(ℝⁿ)`.** Every bounded linear functional `Λ` on `L¹(ℝⁿ)` is `f ↦ ∫ f φ` for a
  unique `φ ∈ L^∞(ℝⁿ)`, with `‖φ‖_∞ = ‖Λ‖`. On each ball `B(0, k)`, Tau Ceti's
  `MeasureTheory.Lp.dualOneEquiv` represents the restriction of `Λ`, and the representatives agree
  almost everywhere on the smaller balls.
- **The Fefferman–Stein decomposition on `ℝⁿ`.** Every `b ∈ BMO(ℝⁿ)` differs by a constant from
  `φ₀ + Σ_j R_j φ_j`, with `φ_j ∈ L^∞(ℝⁿ)` and `Σ_j ‖φ_j‖_∞ ≤ C(n)‖b‖_{BMO}`, where `R_jφ_j` is
  defined by the bullet on operators on `L^∞`. The map `f ↦ (f, R_1 f, …, R_n f)` embeds `H¹(ℝⁿ)`
  isomorphically into a closed subspace of `L¹(ℝⁿ)^{n+1}` (§3.2). Extend the functional `∫ · b` from
  that subspace by the Hahn–Banach theorem, represent the extension by
  `(φ₀, −φ₁, …, −φ_n) ∈ (L^∞)^{n+1}` by the previous bullet, and use `∫ (R_j f) φ = −∫ f R_j φ`, the
  identity of the bullet on operators on `L^∞` with `R_j^t = −R_j`.

*Needs:* for the pairing: §2.1, §2.2 and §4.1; for the representation: Mathlib
`InnerProductSpace.toDual`; for the operators on `L^∞`: §1.4, §2.3 and PDE §2.4 (the bound from
`L^∞` to `BMO`); for the dual of `L¹`: Tau Ceti `MeasureTheory.Lp.dualOneEquiv`; for the
decomposition: §3.2 and Mathlib `exists_extension_norm_eq`.

**Checks.**

- The growth `log N` of §2.1 is attained. With `f_N = 1_{[0,1)} − 1_{[N,N+1)}` and `b = log|x|`,
  `∫ f_N b = −1 − ((N + 1) log(N + 1) − (N + 1) − N log N + N) = −((N + 1) log(N + 1) − N log N)`,
  and `(N + 1) log(N + 1) − N log N = log(N + 1) + N log(1 + 1/N) ≥ log N + 1/2`. So
  `‖f_N‖_{H¹} ≥ c (log N + 1/2)`, with `c` depending on the constant of the pairing and on
  `‖log|x|‖_{BMO}`.
- If `b` is constant, `∫ f b = 0` for every `f` of the pairing when `μ(X) = ∞`. So the
  representation can only be unique up to constants.

### 4.3 The sharp maximal function and interpolation

Prove:

- **The sharp maximal inequality on `X`** (Fefferman–Stein (1972) on `ℝⁿ`). Let `μ(X) = ∞`,
  `1 < p < ∞`, and `f ∈ L^{p₀}(μ)` for some `1 ≤ p₀ ≤ p`. Then `‖M_𝒟 f‖_p ≤ C(D, p)‖f^#‖_p`. The
  route is the good-λ inequality `μ({M_𝒟 f > 2λ, f^# ≤ γλ}) ≤ C(D) γ μ({M_𝒟 f > λ})`, proved on the
  maximal cubes of `{M_𝒟 f > λ}`. If `μ(X) < ∞`, the same holds for `f − f_X`.
- **Interpolation.** Let `μ(X) = ∞` and `1 < p₁ < ∞`. Suppose `T` is linear and bounded on
  `L^{p₁}(μ)`, and `‖Tf‖₁ ≤ C‖f‖_{H¹}` for finite combinations of atoms. Then `T` is bounded on
  `Lᵖ(μ)` for `1 < p < p₁`. Testing on `(1, ∞)`-atoms, as in §4.2, shows that the adjoint `T*` maps
  `L^∞ ∩ L^{p₁′}` into `BMO`. The sublinear map `g ↦ (T*g)^#` is bounded on `L^∞` and on `L^{p₁′}`
  (since `h^# ≤ 2Mh`), hence on `L^r` for `p₁′ < r < ∞` by Tau Ceti's Marcinkiewicz engine applied
  to `p₁′`-th powers. The sharp maximal inequality then bounds `T*` on `L^r`; conclude by duality.

*Needs:* for the sharp maximal inequality: §1.2 and §1.3; for the interpolation: §4.2 and Tau Ceti
`TauCeti.lintegral_rpow_le_of_mul_meas_ofReal_lt_le`.

**Checks.**

- The a priori condition `f ∈ L^{p₀}` cannot be dropped: the constant `1` has `1^# = 0` and
  `M_𝒟 1 = 1`.
- On `ℝⁿ`, the Calderón–Zygmund operators of PDE §2.3 satisfy both hypotheses of the interpolation
  with `p₁ = 2` (§2.3), and the conclusion agrees with PDE §2.3's `Lᵖ` bounds for `1 < p < 2`.

### Dependencies

Layers 1–3; PDE §2.4 (`BMO(ℝⁿ)`, the John–Nirenberg inequality and the bound from `L^∞` to `BMO`);
Tau Ceti's Marcinkiewicz engine and dual of `L¹` of a finite measure; Mathlib's Riesz representation
in Hilbert spaces and the Hahn–Banach theorem.

## Layer 5: Muckenhoupt weights

The weights for which the maximal function is bounded, on a space of homogeneous type. Write
`w(E) = ∫_E w dμ`, and `σ = w^{1−p′}` for the dual weight.

### 5.1 The classes `A_p`

For `1 < p < ∞`, `w ∈ A_p` if
`[w]_{A_p} = sup_B (⨍_B w dμ)(⨍_B w^{1−p′} dμ)^{p−1} < ∞`. `w ∈ A₁` if `Mw ≤ [w]_{A₁} w` almost
everywhere. Prove:

- `[w]_{A_p} ≥ 1`; `A₁ ⊆ A_p ⊆ A_q` for `p < q`, with `[w]_{A_q} ≤ [w]_{A_p}`; and `w ∈ A_p` exactly
  when `σ ∈ A_{p′}`, with `[σ]_{A_{p′}} = [w]_{A_p}^{p′−1}`.
- For `f ≥ 0`, `(⨍_B f dμ)^p ≤ [w]_{A_p} w(B)^{−1} ∫_B f^p w dμ`, by Hölder's inequality. With
  `f = 1_E`, `(μ(E)/μ(B))^p ≤ [w]_{A_p} w(E)/w(B)` for `E ⊆ B`. In particular `w dμ` is doubling:
  `w(2B) ≤ D^p [w]_{A_p} w(B)`.
- **Weak type.** For `1 ≤ p < ∞`, `M` is of weak type `(p, p)` on `Lᵖ(w dμ)`,
  `w({Mf > t}) ≤ C t^{−p} ∫ |f|^p w dμ`, exactly when `w ∈ A_p`. The constant is `C(D, p)[w]_{A_p}`.
  The covering argument of §1.2 works for the doubling measure `w dμ`.

*Needs:* for the weak type bound: §1.1, §1.2 and Mathlib
`Vitali.exists_disjoint_subfamily_covering_enlargement`.

**Checks.**

- On `ℝ`, `w = |x|^α` is in `A_p` exactly when `−1 < α < p − 1`. On `(−r, r)`, `⨍ w = r^α/(α + 1)`,
  and `σ = |x|^{−α/(p−1)}` has `⨍ σ = r^{−α/(p−1)}/(1 − α/(p − 1))`, finite exactly when
  `α < p − 1`. So the centred intervals give the constant `((α + 1)(1 − α/(p − 1))^{p−1})^{−1}`,
  independent of `r`. An interval `(x₀ − r, x₀ + r)` with `r < |x₀|/2` gives at most
  `max w/min w ≤ 3^{|α|}` there; the other intervals lie in a centred interval three times as long,
  and give at most `3^p` times the centred value. At `p = 2`, `α = 1/2` the centred value is `4/3`.
- `|x|^α ∈ A₁(ℝ)` exactly when `−1 < α ≤ 0`. For `α < 0`, `M(|x|^α) ≤ C|x|^α`. For `α > 0`,
  `Mw ≥ ⨍_{(−1,1)} w = 1/(α + 1)` on `(−1, 1)`, while `w(x) = |x|^α → 0` as `x → 0`.

### 5.2 Reverse Hölder and Muckenhoupt's theorem

Prove:

- **Reverse Hölder.** For `w ∈ A_p` there are `ε > 0` and `C`, depending only on `D`, `p` and
  `[w]_{A_p}`, with `(⨍_B w^{1+ε} dμ)^{1/(1+ε)} ≤ C ⨍_B w dμ` for every ball. Prove it first for the
  cubes of §1.3, by the Calderón–Zygmund decomposition of `w` on the descendants of a cube `Q` at
  the heights `c^k ⨍_Q w`, with `c = c(D, p, [w]_{A_p})` large. The bound `w(E) ≤ β w(Q)` when
  `μ(E) ≤ αμ(Q)` follows from §5.1 with `f = 1_{Q ∖ E}`, since cubes lie between balls of comparable
  measure. Pass to balls by the doubling of `μ` and `w dμ`. On `ℝⁿ`, compare PDE §2.4's Gehring
  lemma.
- **Openness.** `A_p ⊆ A_{p−δ}` for some `δ > 0` depending on `D`, `p` and `[w]_{A_p}`: apply the
  reverse Hölder inequality to `σ ∈ A_{p′}`.
- **Muckenhoupt's theorem** (Muckenhoupt (1972) on `ℝⁿ`). For `1 < p < ∞`, `M` is bounded on
  `Lᵖ(w dμ)` exactly when `w ∈ A_p`, with `‖M‖ ≤ C(D, p, [w]_{A_p})`. The bound comes from the weak
  type `(p − δ, p − δ)` and the `L^∞` bound by Tau Ceti's Marcinkiewicz engine applied to
  `(p − δ)`-th powers, for the measure `w dμ`; strong type implies weak type, which implies `A_p` by
  §5.1.

*Needs:* for the reverse inequality: §1.3, §1.4 and §5.1; for the bound of the maximal function:
§5.1 and Tau Ceti `TauCeti.lintegral_rpow_le_of_mul_meas_ofReal_lt_le`.

**Checks.**

- For `w = |x|^α` with `−1 < α < 0`, `w^{1+ε}` is locally integrable exactly when `ε < −(1 + α)/α`.
  The exponent tends to `0` as `α → −1`, while the centred constant of §5.1 blows up like
  `(α + 1)^{−1}`. So `ε` must depend on `[w]`.

### 5.3 The class `A∞`

`A∞ = ⋃_{p < ∞} A_p`. Prove that for a weight `w` such that `w dμ` is doubling, the following are
equivalent, with constants depending on each other and on `D`:

1. `w ∈ A_p` for some `p < ∞`;
2. there are `α, β ∈ (0, 1)` with `w(E) ≤ β w(B)` whenever `E ⊆ B` and `μ(E) ≤ α μ(B)`;
3. there are `C, δ > 0` with `w(E)/w(B) ≤ C (μ(E)/μ(B))^δ` for all `E ⊆ B`;
4. `w` satisfies a reverse Hölder inequality for some `ε > 0`;
5. `sup_B (⨍_B w dμ) exp(−⨍_B log w dμ) < ∞`.

Every `A_p` weight has `w dμ` doubling (§5.1), so this is a description of `A∞` among doubling
weights. On `X` the proof runs on the cubes of §1.3, and item 2 passes to them. For `Q ∈ 𝒟_k`, let
`B_Q = B(z_Q, c₀δ^k) ⊆ Q`, and let `C` and `C_w` bound `μ` and `w dμ` of `B(z_Q, C₀δ^k)` by those
of `B_Q`. If `E ⊆ Q` and `μ(E) ≤ αC^{−1}μ(Q)`, then `μ(E ∩ B_Q) ≤ αμ(B_Q)`, so item 2 on `B_Q` gives
`w(Q ∖ E) ≥ w(B_Q ∖ E) ≥ (1 − β)w(B_Q) ≥ (1 − β)C_w^{−1}w(Q)`: item 2 holds for cubes with
`α′ = αC^{−1}` and `β′ = 1 − (1 − β)C_w^{−1} < 1`. Then prove:

- `log w ∈ BMO(X)` for `w ∈ A_p`, with `‖log w‖_{BMO} ≤ C(D, p, [w]_{A_p})`. Conversely, for
  real-valued `b ∈ BMO(X)` and real `s` with `|s| ≤ s₀(D)/‖b‖_{BMO}`, `e^{sb} ∈ A₂`, by the
  John–Nirenberg inequality of §4.1.
- **Coifman–Rochberg** (Coifman–Rochberg (1980)). If `f ∈ L¹_loc(μ)`, `Mf < ∞` almost everywhere and
  `0 ≤ δ < 1`, then `(Mf)^δ ∈ A₁` with `[(Mf)^δ]_{A₁} ≤ C(D)/(1 − δ)`. Split `f` on a ball `B` into
  `f1_{3B}` and the rest; Kolmogorov's inequality bounds the first part, and the second is nearly
  constant on `B`.

*Needs:* for the equivalences: §1.3, §1.4, §5.1 and §5.2; for `log w ∈ BMO` and its converse: §4.1;
for the powers of maximal functions: §1.2.

**Checks.**

- On `ℝ`, `log|x|^α = α log|x| ∈ BMO` for every `α`, but `|x|^α ∈ A∞` only for `α > −1`. So
  `log w ∈ BMO` does not imply `w ∈ A∞`, and the converse needs small `s`:
  `e^{s log|x|} = |x|^s ∈ A₂` exactly when `|s| < 1`.
- The factor `(1 − δ)^{−1}` is needed. Take `f = 1_{[0,1]}` and `δ = 1`: `Mf ≤ 1`, `Mf = 1` on
  `[0, 1]`, and `Mf(x) = 1/x` for `x > 1` (§1.2). For `x > 1`, the average of `Mf` over `(0, x)` is
  at least `(1 + log x)/x`, so `M(Mf)(x)/Mf(x) ≥ 1 + log x` is unbounded. For `δ < 1` the same
  average gives `M((Mf)^δ)(x)/(Mf)^δ(x) ≥ x^{δ−1} + (1 − x^{δ−1})/(1 − δ)`, which tends to
  `(1 − δ)^{−1}` as `x → ∞`: the factor is sharp.

### Dependencies

Layers 1 and 4; Tau Ceti's Marcinkiewicz engine; Mathlib's Vitali covering lemma.

## Layer 6: weighted Calderón–Zygmund theory and extrapolation

Calderón–Zygmund operators on `X` are bounded on `Lᵖ(w)` for `w ∈ A_p`, and inequalities that hold
for one exponent and all weights extend to every exponent.

### 6.1 Weighted sharp function estimates

Prove:

- **The weighted sharp maximal inequality.** Let `w ∈ A∞`, `0 < p < ∞`, and suppose
  `‖M_𝒟 f‖_{Lᵖ(w)} < ∞`. If `μ(X) = ∞`, then `‖M_𝒟 f‖_{Lᵖ(w)} ≤ C‖f^#‖_{Lᵖ(w)}`; if `μ(X) < ∞`, then
  `‖M_𝒟 f‖_{Lᵖ(w)} ≤ C(‖f^#‖_{Lᵖ(w)} + w(X)^{1/p} ⨍_X |f|)`. `C` depends on `D`, `p` and the
  constants of §5.3. The route is the good-λ inequality of §4.3, with item 3 of §5.3 turning the
  bound on `μ` into one on `w`; when `μ(X) < ∞` it runs for `λ ≥ C(D)⨍_X |f|`, and the smaller
  levels contribute at most `C w(X)(⨍_X |f|)^p`.
- **The pointwise bound** (Álvarez–Pérez (1994)). For `0 < δ < 1` write
  `M^#_δ g = ((|g|^δ)^#)^{1/δ}` and `M_δ g = (M(|g|^δ))^{1/δ}`. For a Calderón–Zygmund operator `T`
  on `X` (§1.4) and `f ∈ L^∞(μ)` vanishing outside a ball, `M^#_δ(Tf) ≤ C(D, δ, C_K, ε, ‖T‖) Mf`. On
  a ball `B`, split `f = f1_{2B} + f1_{X∖2B}`. Kolmogorov's inequality and the weak type `(1, 1)`
  bound handle the first part, and the Hölder bound of the kernel shows that `T(f1_{X∖2B})`
  oscillates by at most `C Mf` on `B`.

*Needs:* for the weighted inequality: §4.3 and §5.3; for the pointwise bound: §1.2 (Kolmogorov's
inequality) and §1.4.

**Checks.**

- For `w = 1` and `p > 1` the first bullet is the sharp maximal inequality of §4.3, under a
  different a priori condition; the constant `1`, with `1^# = 0`, shows that some such condition is
  needed.
- `M^#_δ` is weaker than `·^#`. Since `||a|^δ − |b|^δ| ≤ |a − b|^δ` for `0 < δ ≤ 1`, and by Jensen's
  inequality, `(|g|^δ)^# ≤ 2 (g^#)^δ`, so `M^#_δ g ≤ 2^{1/δ} g^#` pointwise.

### 6.2 Weighted bounds for singular integrals

Prove (Coifman–Fefferman (1974) on `ℝⁿ`):

- **Strong type.** Let `T` be a Calderón–Zygmund operator on `X`, `1 < p < ∞` and `w ∈ A_p`. Then
  `‖Tf‖_{Lᵖ(w)} ≤ C‖f‖_{Lᵖ(w)}` for `f ∈ L^∞(μ)` vanishing outside a ball, with `C` depending on
  `D`, `p`, `[w]_{A_p}`, `C_K`, `ε` and `‖T‖`. So `T` extends to a bounded operator on `Lᵖ(w dμ)`.
  By §6.1 for `|Tf|^δ` with exponent `p/δ`,
  `‖Tf‖_{Lᵖ(w)} ≤ ‖(M_𝒟|Tf|^δ)^{1/δ}‖_{Lᵖ(w)} ≤ C‖M^#_δ(Tf)‖_{Lᵖ(w)} ≤ C‖Mf‖_{Lᵖ(w)}`, and §5.2
  bounds `Mf`. When `μ(X) < ∞`, the extra term of §6.1 is
  `w(X)^{1/p}(⨍_X |Tf|^δ)^{1/δ} ≤ C w(X)^{1/p}‖f‖₁/μ(X)`, by Kolmogorov's inequality (§1.2) and the
  weak type `(1, 1)` bound, and `w(X)^{1/p}‖f‖₁/μ(X) ≤ [w]_{A_p}^{1/p}‖f‖_{Lᵖ(w)}` by §5.1. The a
  priori finiteness of the middle term comes from the decay `|Tf(x)| ≤ C/V(x, x₀)` off the support
  and the openness of `A_p` (§5.2).
- **Weak type `(1, 1)`.** For `w ∈ A₁`, `w({|Tf| > t}) ≤ C t^{−1} ∫ |f| w dμ`, by the decomposition
  of §1.4 and `Mw ≤ [w]_{A₁} w`.
- **The maximal truncation** `T_* f(x) = sup_{η > 0} |∫_{d(x, y) > η} K(x, y) f(y) dμ(y)|` is
  bounded on `Lᵖ(w dμ)` for `w ∈ A_p`, by Cotlar's inequality
  `T_* f ≤ C(M_δ(Tf) + Mf)` for `0 < δ ≤ 1`.

*Needs:* for the strong type bound: §1.2, §1.4, §5.1, §5.2, §5.3 and §6.1; for the weak type bound:
§1.4 and §5.1; for the maximal truncation: §1.4 and §6.1.

**Checks.**

- On `ℝ`, the Hilbert transform is bounded on `L²(|x|^α)` for `−1 < α < 1` (§5.1). At `α = 1` it is
  not: `f = 1_{[0,1]}` lies in `L²(|x|)`, and `Hf(x) = π^{−1} log|x/(x − 1)| ∼ 1/(πx)` at infinity,
  so `∫ |Hf|² |x| dx = ∞`. The weight `|x|` is not in `A₂`, as the theorem requires.

### 6.3 Extrapolation

Prove:

- **Rubio de Francia's extrapolation theorem** (Rubio de Francia (1984); Cruz-Uribe–Martell–Pérez
  (2011), for pairs of functions). Let `𝓕` be a family of pairs `(f, g)` of nonnegative measurable
  functions and `1 ≤ p₀ < ∞`. Suppose that for every `w ∈ A_{p₀}`,
  `∫ f^{p₀} w dμ ≤ N([w]_{A_{p₀}}) ∫ g^{p₀} w dμ` for all `(f, g) ∈ 𝓕` with left side finite, where
  `N` is nondecreasing. Then for every `1 < p < ∞` and `w ∈ A_p`,
  `∫ f^p w dμ ≤ N_p([w]_{A_p}) ∫ g^p w dμ` for all `(f, g) ∈ 𝓕` with `∫ f^p w dμ < ∞`. The route is
  the Rubio de Francia algorithm `Rh = Σ_k M^k h/(2^k ‖M‖^k)`, with `‖M‖` the norm on `Lᵖ(w dμ)` or
  `L^{p′}(σ dμ)`, which gives `h ≤ Rh`, `‖Rh‖ ≤ 2‖h‖` and `Rh ∈ A₁`.
- **Jones's factorization** (Jones (1980)). `w ∈ A_p` exactly when `w = w₀ w₁^{1−p}` with
  `w₀, w₁ ∈ A₁`. One direction is Hölder's inequality, with `[w]_{A_p} ≤ [w₀]_{A₁}[w₁]_{A₁}^{p−1}`;
  the other is the Rubio de Francia algorithm.
- **Vector-valued inequalities.** For `1 < p, q < ∞` and `w ∈ A_p`,
  `‖(Σ_k |Tf_k|^q)^{1/q}‖_{Lᵖ(w)} ≤ C‖(Σ_k |f_k|^q)^{1/q}‖_{Lᵖ(w)}` for a Calderón–Zygmund operator
  `T` on `X`, and the same for `M` (the Fefferman–Stein inequality on `X`). At `p = q` the
  inequality is §6.2 or §5.2 term by term; extrapolate from `p₀ = q`.

*Needs:* for extrapolation and the factorization: §5.1 and §5.2; for the vector-valued inequalities:
§5.2 and §6.2.

**Checks.**

- The factorization bound by Hölder's inequality:
  `⨍_B w₀w₁^{1−p} ≤ [w₀]_{A₁} (inf_B w₀)(inf_B w₁)^{1−p}` and
  `⨍_B w₀^{1−p′}w₁ ≤ [w₁]_{A₁} (inf_B w₀)^{1−p′}(inf_B w₁)`, with essential infima. Since
  `(1 − p′)(p − 1) = −1`, the product of the first with the `(p − 1)`-th power of the second is
  `[w₀]_{A₁}[w₁]_{A₁}^{p−1}`.
- On `ℝ`, `|x|^a (|x|^b)^{1−p}` with `a, b ∈ (−1, 0]` gives every exponent `a + b(1 − p)` in
  `(−1, p − 1)`. This is exactly the `A_p` range of §5.1.

### Dependencies

Layers 1, 4 and 5.

## Layer 7: Carleson measures and tent spaces

The upper half-space `ℝⁿ⁺¹₊` carries the harmonic and smooth extensions of functions on `ℝⁿ`.
Carleson measures control them by the nontangential maximal function, and the tent spaces of
Coifman, Meyer and Stein turn square functions into a duality theory.

### 7.1 Carleson measures

A positive Borel measure `ν` on `ℝⁿ⁺¹₊` is a **Carleson measure** if
`‖ν‖_C = sup_B ν(S(B))/|B| < ∞`, the supremum over all Euclidean balls. For `O ⊆ ℝⁿ` open, the tent
over `O` is `T(O) = {(y, t) : B(y, t) ⊆ O}`. Prove:

- **Tents.** For `O` open with `|O| < ∞`, `ν(T(O)) ≤ C(n)‖ν‖_C |O|`. The balls `B(y, t) ⊆ O` have
  bounded radii. Mathlib's Vitali lemma selects disjoint ones `B_j` such that every `(y, t) ∈ T(O)`
  lies in `S(5B_j)` for some `j`.
- **Carleson's embedding** (Carleson (1962)). For Borel `F` on `ℝⁿ⁺¹₊`,
  `∫ |F| dν ≤ C(n)‖ν‖_C ∫_{ℝⁿ} NF dx`. If `|F(y, t)| > s`, then `B(y, t) ⊆ {NF > s}`. So
  `{|F| > s} ⊆ T({NF > s})`; integrate the tent bound in `s`.
- **The Poisson test.** For `1 < p < ∞`, `ν` is a Carleson measure exactly when
  `∫ |P_t * f(y)|^p dν(y, t) ≤ C ∫ |f|^p dx` for all `f ∈ Lᵖ(ℝⁿ)`. One direction is the embedding,
  since `N(P_t * f) ≤ C(n) Mf` (§3.1). For the other, test `f = 1_{2B}`, for which `P_t * f ≥ c(n)`
  on `S(B)`.

*Needs:* for the tent bound: Mathlib `Vitali.exists_disjoint_subfamily_covering_enlargement`; for
the Poisson test: §3.1 and PDE §2.1.

**Checks.**

- `ν = dy ⊗ δ_1`, Lebesgue measure on the hyperplane `t = 1`, has `ν(S(B)) = |B|` for `r > 1` and
  `0` otherwise, so `‖ν‖_C = 1`. The embedding reads `∫ |F(y, 1)| dy ≤ C ∫ NF`, and it holds with
  constant `1`: `|F(y, 1)| ≤ NF(x)` for `x ∈ B(y, 1)`, so
  `∫ |F(y, 1)| dy ≤ ∫ ⨍_{B(y,1)} NF(x) dx dy = ∫ NF`.
- Lebesgue measure on `ℝⁿ × (0, 1)` is a Carleson measure: `ν(S(B)) = |B| min(r, 1)`. Lebesgue
  measure on all of `ℝⁿ⁺¹₊` is not, since `ν(S(B))/|B| = r`. The measure `dy dt/t` gives
  `ν(S(B)) = ∞` for every ball.

### 7.2 `BMO` and Carleson measures

Prove (Fefferman–Stein (1972)):

- For `b ∈ BMO(ℝⁿ)` and `ψ ∈ 𝒮(ℝⁿ)` with `∫ ψ = 0`, the measure `|ψ_t * b(y)|² dy dt/t` is a
  Carleson measure with norm at most `C(n, ψ)‖b‖²_{BMO}`. On `S(B)`, split
  `b = b_{2B} + (b − b_{2B})1_{2B} + (b − b_{2B})1_{ℝⁿ∖2B}`. The constant is killed by `∫ ψ = 0`.
  The second part is bounded by Plancherel's theorem,
  `∫_0^∞ ‖ψ_t * g‖²₂ dt/t ≤ (sup_{ξ ≠ 0} ∫_0^∞ |𝓕ψ(tξ)|² dt/t)‖g‖²₂`, and the John–Nirenberg
  inequality. The third is bounded by the decay of `ψ` and `|b_{2^kB} − b_B| ≤ C(n) k ‖b‖_{BMO}`.
- The same holds for the Poisson extension `u(y, t) = P_t * b(y)`, defined for
  `b ∈ L¹((1 + |x|)^{−n−1} dx)`, which contains `BMO`: the measure `t|∇_{y,t} u|² dy dt` is a
  Carleson measure with norm at most `C(n)‖b‖²_{BMO}`.

The converse is in §7.3.

*Needs:* for the bound: §4.1, PDE §2.4 (the John–Nirenberg inequality) and Mathlib's Plancherel
theorem (`MeasureTheory.Lp.fourierTransformₗᵢ`).

**Checks.**

- `b = 1_{(0,∞)}` on `ℝ`: `u(y, t) = 1/2 + π^{−1} arctan(y/t)` and `|∇u|² = π^{−2}(y² + t²)^{−1}`.
  The measure `t|∇u|² dy dt` is homogeneous of degree `1`, so `ν(S(B))/|B|` is the same for all
  intervals centred at `0`. For `B = (−1, 1)`,
  `∫_0^1 ∫_{−1}^1 t/(y² + t²) dy dt = ∫_0^1 2 arctan(1/t) dt = π/2 + log 2`, using the primitive
  `t arctan(1/t) + ½ log(1 + t²)`. So the ratio is `(π/2 + log 2)/(2π²)`, finite as `b ∈ BMO`
  requires.
- `b(x) = x` on `ℝ`, which is not in `BMO`: `ψ_t * b(y) = −t ∫ zψ(z) dz`, so for `ψ` with
  `∫ zψ ≠ 0` the measure `|ψ_t * b|² dy dt/t` gives `ν(S(B)) = c|B| r²`, which is not a Carleson
  measure.

### 7.3 Tent spaces

For measurable `F` on `ℝⁿ⁺¹₊`, put `A(F)(x) = (∫∫_{Γ(x)} |F(y, t)|² dy dt/t^{n+1})^{1/2}` and
`C(F)(x) = sup_{B ∋ x} (|B|^{−1} ∫∫_{S(B)} |F(y, t)|² dy dt/t)^{1/2}`. The tent spaces are
`T¹₂ = {F : A(F) ∈ L¹}` and `T^∞₂ = {F : C(F) ∈ L^∞}` (Coifman–Meyer–Stein (1985)). A **`T¹₂`-atom**
is an `F` that vanishes outside `S(B)` for a ball `B`, with `∫∫ |F|² dy dt/t ≤ |B|^{−1}`. Prove:

- **Duality.** `∫∫ |F G| dy dt/t ≤ C(n) ∫ A(F) C(G) dx`, and `T^∞₂` is the dual of `T¹₂` under this
  pairing.
- **Atomic decomposition.** Every `F ∈ T¹₂` is `Σ_j λ_j α_j` with `T¹₂`-atoms `α_j` and
  `Σ_j |λ_j| ≤ C(n)‖A(F)‖₁`.
- **Back to `ℝⁿ`.** For `ψ ∈ C_c^∞(B(0, 1))` with `∫ ψ = 0`, the map
  `π_ψ F = ∫_0^∞ ψ_t * F(·, t) dt/t` takes `T¹₂`-atoms to bounded multiples of `(1, 2)`-atoms, so it
  is bounded from `T¹₂` to `H¹(ℝⁿ)`. It is also bounded from `T²₂ = L²(dy dt/t)` to `L²`.
- **The area integral.** Let `ψ ∈ C_c^∞(B(0, 1))` be real, radial and not `0`, with `∫ ψ = 0`,
  normalized so that `∫_0^∞ 𝓕ψ(tξ)² dt/t = 1` for `ξ ≠ 0`. For `f ∈ L¹(ℝⁿ)`, `f ∈ H¹` exactly when
  `A(ψ_t * f) ∈ L¹`, with `‖f‖_{H¹} ≈ ‖A(ψ_t * f)‖₁`. The map `f ↦ ψ_t * f` is a Calderón–Zygmund
  operator with values in `L²(Γ(0), dy dt/t^{n+1})`, and the `𝓗`-valued form of §2.3 gives one
  direction. The same argument gives `‖A(ψ̃_t * f)‖₁ ≤ C(n, ψ)‖f‖_{H¹}` for every
  `ψ ∈ C_c^∞(B(0, 1))` with `∫ ψ = 0`, where `ψ̃(x) = ψ(−x)`; with the duality bullet and §4.2 it
  shows that the `π_ψ` of the previous bullet is bounded from `T^∞₂` to `BMO(ℝⁿ)`. The Calderón
  reproducing formula `f = π_ψ(ψ_t * f)` and the previous bullet give the other.
- **The converse of §7.2.** If `b ∈ L¹((1 + |x|)^{−n−1} dx)` and `ν = t|∇u|² dy dt` is a Carleson
  measure for `u = P_t * b`, then `b ∈ BMO(ℝⁿ)` with `‖b‖²_{BMO} ≤ C(n)‖ν‖_C`. Use the identity
  `∫ f b̄ = 2 ∫∫ ∇u_f · ∇ū t dy dt` for nice `f` with `u_f = P_t * f`, the duality bullet, the bound
  `‖A(t∇u_f)‖₁ ≤ C(n)‖f‖_{H¹}` (the Calderón–Zygmund argument of the area integral, for the kernel
  `t∇_{y,t}P_t`), and §4.2.

*Needs:* for the duality and the atoms: §7.1; for the maps to `ℝⁿ`: §2.1, §4.2 and Mathlib
`SchwartzMap`; for the area integral: §2.3, §3.1 and Mathlib's Plancherel theorem; for the converse:
§4.2 and §7.2.

**Checks.**

- The pairing identity: with `𝓕(P_t * f)(ξ) = e^{−2πt|ξ|}𝓕f(ξ)`, the `t`-derivative and the
  `y`-gradient each contribute `4π²|ξ|²e^{−4πt|ξ|}|𝓕f(ξ)|²`, and
  `∫_0^∞ t e^{−4πt|ξ|} dt = (16π²|ξ|²)^{−1}`. So `∫∫ |∇u_f|² t dy dt = ½‖f‖²₂`, which is the
  identity with `b = f`.
- A `T¹₂`-atom `α` on `B` has `‖A(α)‖₁ ≤ (2ⁿω_n)^{1/2}`. `A(α)` vanishes outside `2B`, since
  `|x − y| < t < r` and `y ∈ B` force `x ∈ 2B`. And `∫ A(α)² = ω_n ∫∫ |α|² dy dt/t ≤ ω_n |B|^{−1}`,
  since `|B(y, t)| = ω_n tⁿ`. Then use Cauchy–Schwarz on `2B`.

### Dependencies

Layers 2–4; PDE §2.1 and §2.4; Mathlib's Vitali covering lemma, Schwartz space and Plancherel
theorem.

## Layer 8: the `T(1)` theorem

When is an operator with a standard kernel bounded on `L²(ℝⁿ)`? The answer of David and Journé
(1984) is three conditions that can be checked on simple functions. This layer works on `ℝⁿ`.

### 8.1 Operators with standard kernels

Let `T : C_c^∞(ℝⁿ) → 𝒟′(ℝⁿ)` be linear and continuous, and `K` a **standard kernel** on `x ≠ y`:
`|K(x, y)| ≤ C_K |x − y|^{−n}`, and
`|K(x, y) − K(x, y′)| + |K(y, x) − K(y′, x)| ≤ C_K |y − y′|^ε |x − y|^{−n−ε}` for
`|y − y′| ≤ |x − y|/2`. Say that `T` has kernel `K` if
`⟨Tf, g⟩ = ∫∫ K(x, y) f(y) g(x) dy dx` for `f, g ∈ C_c^∞` with disjoint supports.

- **Weak boundedness property.** Fix `N = N(n)`. A **normalized bump** at `x₀ ∈ ℝⁿ` of scale `R > 0`
  is `φ((· − x₀)/R)` for `φ ∈ C_c^∞(B(0, 1))` with `‖∂^β φ‖_∞ ≤ 1` for `|β| ≤ N`. `T` has the weak
  boundedness property if `|⟨Tφ, ψ⟩| ≤ C_W Rⁿ` for all normalized bumps `φ, ψ` at the same point
  and of the same scale.
- **`T1` in `BMO`.** For `g ∈ C_c^∞` with `∫ g = 0`, supported in `B(x₀, r)`, and `η ∈ C_c^∞` equal
  to `1` on `B(x₀, 2r)`, put `⟨T1, g⟩ = ⟨Tη, g⟩ + ∫∫ (K(x, y) − K(x₀, y))(1 − η(y)) g(x) dy dx`.
  This does not depend on `η`. Say `T1 ∈ BMO` if `|⟨T1, g⟩| ≤ C‖g‖_{H¹}` for all such `g`; by §4.2
  there is then a `b ∈ BMO(ℝⁿ)` with `⟨T1, g⟩ = ∫ b g`. `T*1` is defined in the same way from the
  transpose `T*`, with `⟨T*g, f⟩ = ⟨Tf, g⟩`.

Prove:

- If `T` extends to a bounded operator on `L²`, it has the weak boundedness property with
  `C_W ≤ ‖T‖ |B(0, 1)|`, and `T1, T*1 ∈ BMO`. `T` is then a Calderón–Zygmund operator on `ℝⁿ`
  (§1.4), and `T1`, as defined above, is the `Tφ` of §4.2 for `φ = 1`, with
  `‖T1‖_{BMO} ≤ C(n, ε)(C_K + ‖T‖)`.
- **Cotlar's inequality.** For such `T`, the maximal truncation satisfies `T_* f ≤ C(M_δ(Tf) + Mf)`
  for `0 < δ ≤ 1` (§6.2). So `T_*` is bounded on `Lᵖ`, `1 < p < ∞`, and if the truncations converge
  almost everywhere for `f` in a dense class, they converge almost everywhere for every `f ∈ Lᵖ`.

*Needs:* for `L²`-bounded operators: §1.4 and §4.2; for the maximal truncations: §6.2.

**Checks.**

- Multiplication by `b ∈ L^∞(ℝⁿ)` has kernel `0`, the weak boundedness property with
  `C_W = ‖b‖_∞ |B(0, 1)|`, and `T1 = b`, `T*1 = b`; it is bounded on `L²`.
- Multiplication by `log|x|` has kernel `0` and `T1 = T*1 = log|x| ∈ BMO`, but no weak boundedness:
  for bumps at `0` of scale `R`, `⟨Tφ, ψ⟩ = Rⁿ ∫ (log R + log|z|) φ(z) ψ(z) dz`, which is
  `Rⁿ log R ∫ φψ + O(Rⁿ)`. It is unbounded on `L²`.
- On `ℝ`, multiplication by `x` has kernel `0`, `T1 = x ∉ BMO`, and no weak boundedness: bumps at
  `x₀` of scale `1` give `x₀ ∫ φψ + ∫ zφψ`, unbounded in `x₀`.

### 8.2 Paraproducts

Fix a real radial `ψ ∈ 𝒮(ℝⁿ)` with `𝓕ψ` supported in `{1/2 ≤ |ξ| ≤ 2}` and
`∫_0^∞ 𝓕ψ(tξ)² dt/t = 1` for `ξ ≠ 0`, and `φ ∈ 𝒮(ℝⁿ)` with `∫ φ = 1`. For `b ∈ BMO(ℝⁿ)` the
**paraproduct** is `Π_b f = ∫_0^∞ ψ_t * ((ψ_t * b)(φ_t * f)) dt/t`. Prove:

- `Π_b` is bounded on `L²` with `‖Π_b‖ ≤ C(n, ψ, φ)‖b‖_{BMO}`. Pair with `g` and use Cauchy–Schwarz:
  `∫_0^∞ ‖ψ_t * g‖²₂ dt/t = ‖g‖²₂`, while
  `∫∫ |ψ_t * b|² |φ_t * f|² dy dt/t ≤ C‖b‖²_{BMO} ∫ N(φ_t * f)² ≤ C‖b‖²_{BMO}‖f‖²₂` by §7.1 (applied
  to `|φ_t * f|²`), §7.2, the bound `N(φ_t * f) ≤ C(n, φ) Mf` of §3.1 and PDE §2.1.
- `Π_b` has a standard kernel with `ε = 1` and `C_K ≤ C‖b‖_{BMO}`; it has the weak boundedness
  property; `Π_b 1 = b` and `Π_b* 1 = 0` in the sense of §8.1.

*Needs:* for the `L²` bound: §3.1, §7.1, §7.2 and PDE §2.1; for the kernel: Mathlib `SchwartzMap`;
for the conditions: §8.1.

**Checks.**

- `Π_b 1 = ∫_0^∞ ψ_t * ψ_t * b dt/t = b` by the normalization of `ψ`; the normalization is possible
  because `∫_0^∞ 𝓕ψ(tξ)² dt/t = ∫_0^∞ 𝓕ψ(s ξ/|ξ|)² ds/s` does not depend on `|ξ|`, and not on the
  direction since `ψ` is radial.
- `⟨Π_b* 1, g⟩ = ∫ Π_b g = 0`, since every `ψ_t * h` has integral `𝓕ψ(0) ∫ h = 0`.
- For constant `b`, `ψ_t * b = 0`, so `Π_b = 0`, consistent with `‖b‖_{BMO} = 0`.

### 8.3 The theorem

Prove the **`T(1)` theorem** (David–Journé (1984)). Let `T` have a standard kernel (§8.1). Then `T`
extends to a bounded operator on `L²(ℝⁿ)` exactly when it has the weak boundedness property and
`T1, T*1 ∈ BMO`. Then `‖T‖ ≤ C(n, ε)(C_K + C_W + ‖T1‖_{BMO} + ‖T*1‖_{BMO})`, and `T` is a
Calderón–Zygmund operator on `ℝⁿ` (§1.4, PDE §2.3), bounded on `Lᵖ` for `1 < p < ∞`, from `H¹` to
`L¹` (§2.3), and on `Lᵖ(w)` for `w ∈ A_p` (§6.2).
The Lean statement is the tempered case: `T` maps `𝒮(ℝⁿ)` to `𝒮′(ℝⁿ)`, as a separately
continuous bilinear form on `𝒮(ℝⁿ) × 𝒮(ℝⁿ)`.

The route: subtract the paraproducts. `S = T − Π_{T1} − (Π_{T*1})*` has a standard kernel, the weak
boundedness property, and `S1 = S*1 = 0`. With the pieces
`Δ_j f = ∫_{2^{−j}}^{2^{1−j}} ψ_t * ψ_t * f dt/t`, `j ∈ ℤ`, for the `ψ` of §8.2, so that
`Σ_j Δ_j = I` strongly on `L²`, the operators `Δ_j S Δ_k` have norms at most `C 2^{−ε′|j−k|}` for
some `ε′ > 0` depending on `n` and `ε`, by the kernel bounds, the cancellation and the weak
boundedness property; the almost-orthogonality lemma of Cotlar and Stein
(PseudodifferentialOperators §5.1) sums them.

*Needs:* for the reduction: §8.1 and §8.2; for the almost orthogonality: PseudodifferentialOperators
§5.1; for the consequences: §1.4, §2.3, §6.2 and PDE §2.3.

**Checks.**

- The Hilbert transform on `ℝ`: its kernel `1/(π(x − y))` is standard (§1.4). It is antisymmetric,
  so `⟨Hφ, ψ⟩ = ½ ∫∫ K(x, y)(φ(y)ψ(x) − φ(x)ψ(y)) dy dx`, where the bracket is `O(|x − y|/R)` for
  bumps of scale `R`; this gives the weak boundedness property. And `⟨H1, g⟩ = −∫ Hg = 0` for
  `g ∈ C_c^∞` with `∫ g = 0`, since `Hg ∈ L¹` (§2.3) and `∫ Hg = lim_{ξ → 0} (−i sgn ξ) 𝓕g(ξ) = 0`.
  So `T(1)` gives the `L²` bound, which Plancherel's theorem also gives with norm `1`.
- The three operators of §8.1: the bounded multiplier satisfies all three conditions; multiplication
  by `log|x|` fails only the weak boundedness property, and multiplication by `x` fails all three;
  both are unbounded.

### Dependencies

Layers 1, 2, 3, 4, 6 and 7; PDE §2.1 and §2.3; PseudodifferentialOperators §5.1 (the Cotlar–Stein
lemma); Mathlib's Schwartz space.

## Layer 9: `T(b)`, the Cauchy integral and Calderón's commutators

The `T(1)` theorem with `1` replaced by accretive functions, and its classical application: the
Cauchy integral on a Lipschitz curve is bounded on `L²` (Coifman–McIntosh–Meyer (1982)).

### 9.1 The accretive `T(b)` theorem

A function `b ∈ L^∞(ℝⁿ)` is **accretive** if `Re b ≥ δ > 0` almost everywhere. Let `b₁, b₂` be
accretive with constants `δ₁, δ₂`. Let `T : b₁C_c^∞ → (b₂C_c^∞)′` be linear and continuous, with a
standard kernel in the sense that `⟨T(b₁f), b₂g⟩ = ∫∫ K(x, y) b₁(y) f(y) b₂(x) g(x) dy dx` for
`f, g` with disjoint supports. Define the weak boundedness property with `b₁φ` and `b₂ψ` in place of
`φ` and `ψ`, and `Tb₁, T*b₂ ∈ BMO` as in §8.1.

Prove (McIntosh–Meyer (1985)): if `T` has the weak boundedness property and `Tb₁, T*b₂ ∈ BMO`, then
`T` extends to a bounded operator on `L²(ℝⁿ)`. The bound is linear in
`C_K + C_W + ‖Tb₁‖_{BMO} + ‖T*b₂‖_{BMO}` and polynomial in `‖b₁‖_∞`, `‖b₂‖_∞`, `δ₁^{−1}` and
`δ₂^{−1}`. The Lean statement is the tempered case, for a form on `𝒮(ℝⁿ) × 𝒮(ℝⁿ)` as in §8.3.
The route is the proof of §8.3, with the pieces `Δ_j` replaced by the adapted differences
below for `b₁` and `b₂` and the paraproducts adapted in the same way, as in McIntosh–Meyer (1985)
and David–Journé–Semmes (1985).

- **Adapted averages.** Let `E_k f` be the average of `f` over the dyadic cube of side `2^{−k}`
  containing `x`, and `D_k = E_{k+1} − E_k`. For an accretive `b`, `|E_k b| ≥ Re E_k b ≥ δ`; put
  `E_k^b f = E_k(bf)/E_k b` and `D_k^b = E_{k+1}^b − E_k^b`. Prove that `f = Σ_{k ∈ ℤ} D_k^b f` in
  `L²(ℝⁿ)` and `Σ_k ‖D_k^b f‖²₂ ≤ C(‖b‖²_∞δ^{−2} + ‖b‖⁴_∞δ^{−4})‖f‖²₂` with `C` absolute. The route
  is the identity `D_k^b f = D_k(bf)/E_{k+1}b − E_k(bf) D_k b/(E_k b E_{k+1}b)`: the first part is
  at most `δ^{−1}|D_k(bf)|`, and the `D_k(bf)` are orthogonal in `k`; the second is bounded by the
  dyadic Carleson embedding `Σ_Q a_Q |g_Q|² ≤ 4A‖g‖²₂` for `a_Q ≥ 0` with
  `Σ_{Q′ ⊆ Q} a_{Q′} ≤ A|Q|`, since the cubes with `|g_Q| > s` lie in the maximal cubes of
  `{M_𝒟 g > s}` and `‖M_𝒟 g‖₂ ≤ 2‖g‖₂`, which follows from `s|{M_𝒟 g > s}| ≤ ∫_{{M_𝒟 g > s}} |g|`
  for the maximal cubes of §1.3; apply it to `a_Q = ∫_Q |D_k b|²` for the cubes `Q` of side
  `2^{−k}`, which have `A = ‖b‖²_∞` by orthogonality.

The para-accretive form of David, Journé and Semmes and the general local `T(b)` theorems of Christ
(1990) are not part of this roadmap; Layer 13 proves the instance it needs.

*Needs:* for the adapted averages: §1.3 and Tau Ceti `TauCeti.dyadicCube`; for the route: §8.1,
§8.2, §8.3 and PseudodifferentialOperators §5.1.

**Checks.**

- With `b₁ = b₂ = 1` the statement is §8.3.
- For a real Lipschitz `h` on `ℝ`, `b = 1 + ih′` has `Re b = 1` and `|b| ≤ (1 + ‖h′‖²_∞)^{1/2}`: it
  is accretive, the case used in §9.2.

### 9.2 The Cauchy integral on Lipschitz graphs

Let `h : ℝ → ℝ` be Lipschitz with `‖h′‖_∞ = L`, and `z(x) = x + ih(x)`. Prove
(Coifman–McIntosh–Meyer (1982)) that the operator `C_h f(x) = p.v. ∫ f(y)/(z(x) − z(y)) dy` is
bounded on `L²(ℝ)` with norm at most `C(1 + L)^M`, `C` and `M` absolute. Its truncations
`∫_{|x−y|>η} f(y)/(z(x) − z(y)) dy` are bounded on `L²` uniformly in `η`, with the same form of
bound, by Cotlar's inequality (§8.1), and they converge almost everywhere and in `L²`. For
`f = z′ · (φ ∘ z)` with `φ ∈ C_c^∞(ℂ)`, which form a dense class, `f(y) dy = φ(ζ) dζ` on `Γ`, and
the logarithmic primitive below gives the limit at every point where `h` is differentiable; Cotlar's
inequality passes to all `f ∈ L²`. More generally, for `z : ℝ → ℂ` with `z′ ∈ L^∞` and
`Re z′ ≥ δ > 0`, the operator with kernel `1/(z(x) − z(y))` is bounded on `L²(ℝ)`, with norm at most
`δ^{−1}` times a polynomial in `‖z′‖_∞/δ`; replacing `z` by `cz` divides the operator by `c` and
leaves `‖z′‖_∞/δ` unchanged. Equivalently, in the case of a graph, the Cauchy integral
`C_Γ g(ζ) = (πi)^{−1} p.v. ∫_Γ g(η) dη/(η − ζ)` on `Γ = z(ℝ)` is bounded on `L²(Γ)` with arc length.

The route is §9.1 with `b₁ = b₂ = z′`. The kernel `1/(z(x) − z(y))` is standard with
`C_K ≤ C‖z′‖_∞/δ²`, since `|z(x) − z(y)| ≥ δ|x − y|`. It is antisymmetric, and
`z′(y)/(z(x) − z(y)) = −∂_y log(z(x) − z(y))`, with the branch continuous on `y ≠ x`. So `T(z′)` and
`T*(z′)` are constants, and the weak boundedness property follows from the same primitive.

*Needs:* for the bound: §9.1; for the truncations: §8.1.

**Checks.**

- For `h = 0`, `C_h = πH`, with norm `π`.
- For `h(x) = Lx`, `z(x) − z(y) = (1 + iL)(x − y)`, so `C_h = πH/(1 + iL)`, with norm
  `π/(1 + L²)^{1/2}`.

### 9.3 Holomorphic functions of difference quotients

For `F` holomorphic on a neighbourhood `U` of `[−L, L]` in `ℂ`, let
`T_F f(x) = p.v. ∫ F((h(x) − h(y))/(x − y)) f(y)/(x − y) dy`. Prove:

- `T_F` is bounded on `L²(ℝ)`, with `‖T_F‖ ≤ C(U, L) sup_{∂V} |F|` for a contour `∂V` in `U` around
  `[−L, L]`. Write `F(w) = (2πi)^{−1} ∮_{∂V} F(ζ)/(ζ − w) dζ`. For `ζ ∉ [−L, L]`,
  `(ζ − (h(x) − h(y))/(x − y))^{−1}/(x − y) = 1/(g_ζ(x) − g_ζ(y))` with `g_ζ(s) = ζs − h(s)`. Since
  `g_ζ′ = ζ − h′` takes values in the segment `ζ − [−L, L]`, which avoids `0`, a rotation
  `e^{iθ}g_ζ′` is accretive, and the general form of §9.2 bounds the kernel `1/(g_ζ(x) − g_ζ(y))`
  uniformly on `∂V`.
- **Calderón's commutators.** `C_k f(x) = p.v. ∫ ((h(x) − h(y))/(x − y))^k f(y)/(x − y) dy` has
  `‖C_k‖ ≤ C(1 + k)^M L^k`, `C` and `M` absolute (Calderón (1977), Coifman–McIntosh–Meyer (1982)).
  For complex `λ` with `|λ| L < 1`, the operator `T_λ` with kernel `1/(x − y + λ(h(x) − h(y)))` is
  the operator of §9.2 for the curve `x + λh(x)`, with `Re(1 + λh′) ≥ 1 − |λ|L`, and
  `T_λ = Σ_k (−λ)^k C_k`. For `k ≥ 1` and `L > 0`, Cauchy's estimate on `|λ| = ρ/L` with
  `ρ = 1 − 1/(k + 1)` and the general form of §9.2, with `δ = 1/(k + 1)` and `‖z′‖_∞ ≤ 2`, give
  `‖C_k‖ ≤ (1 + 1/k)^k L^k sup_{|λ| = ρ/L} ‖T_λ‖ ≤ e L^k (k + 1) P(2(k + 1))`, with `P` the
  polynomial of §9.2; `C_0 = πH`, and `C_k = 0` for `k ≥ 1` when `L = 0`. The truncations of `C_k`
  are bounded on `L²` uniformly in the truncation radius, with the same form of bound, by Cotlar's
  inequality (§8.1).

*Needs:* for the bounds: §9.1 and §9.2; for the truncations: §8.1; for the contour integrals:
Mathlib's Cauchy integral theorem on rectangles
(`Complex.integral_boundary_rect_eq_zero_of_differentiableOn`); for Cauchy's estimate: Mathlib
`norm_cauchyPowerSeries_le`.

**Checks.**

- For `h(x) = Lx`, `C_k = πL^k H` with norm `πL^k`: the power `L^k` cannot be improved. And
  `T_F = πF(L)H`, matching `(2πi)^{−1} ∮ F(ζ)/(ζ − L) dζ = F(L)`.
- `C_0 = πH`.

### 9.4 Higher dimensions by the method of rotations

Let `h : ℝⁿ → ℝ` be Lipschitz with constant `L`, `Ω ∈ L^∞(S^{n−1})`, and `F` holomorphic on a
neighbourhood of `[−L, L]`, with `Ω` odd and `F` even, or `Ω` even and `F` odd. Prove that the
kernel `K(x, y) = Ω((x − y)/|x − y|) F((h(x) − h(y))/|x − y|) |x − y|^{−n}` defines a bounded
operator on `L²(ℝⁿ)` (principal value), with norm at most `C(n, L, F)‖Ω‖_∞`. In polar coordinates
around `x`, and by the parity, the operator is `½ ∫_{S^{n−1}} Ω(θ) T_θ dθ`, where `T_θ` acts on each
line `x + ℝθ` as the operator `T_F` of §9.3 for `s ↦ h(x + sθ)`, whose Lipschitz constant is at most
`L`.

*Needs:* §9.3; Mathlib's polar coordinates on `ℝⁿ` (`Measure.toSphere` and
`Measure.measurePreserving_homeomorphUnitSphereProd`).

**Checks.**

- The parity is what makes the line operators of the form of §9.3. On the line through `x` in the
  direction `θ`, `y = x − sθ` gives `(x − y)/|x − y| = sgn(s)θ` and
  `(h(x) − h(y))/|x − y| = sgn(s)w`, with `w = (h(x) − h(x − sθ))/s`. For `Ω` odd and `F` even,
  `K(x, y) = Ω(θ)F(w) sgn(s)|s|^{−n}`. With `dy = |s|^{n−1} ds dθ/2`, the line operator is
  `p.v. ∫ F(w) f(x − sθ) ds/s`, which is `T_F` of §9.3 for `s ↦ h(x + sθ)`.
- `Ω(θ) = θ_j` and `F(q) = (1 + q²)^{−(n+1)/2}`, which is even and holomorphic on `|Im q| < 1`, give
  the kernel `(x_j − y_j)/(|x − y|² + (h(x) − h(y))²)^{(n+1)/2}`: the `j`-th component of
  `(X − Y)/|X − Y|^{n+1}` for `X = (x, h(x))`, `Y = (y, h(y))` on the graph. For `h = 0` it is a
  multiple of the kernel of the Riesz transform `R_j` (PDE §2.3).

### Dependencies

Layers 1 and 8; PseudodifferentialOperators §5.1; Tau Ceti's dyadic cubes; Mathlib's Cauchy theorem
on rectangles, Cauchy's estimate and polar coordinates.

## Layer 10: compensated compactness in `H¹`

Products of divergence-free and curl-free fields gain the cancellation of `H¹`
(Coifman–Lions–Meyer–Semmes (1993)). This layer works on `ℝⁿ` with `n ≥ 2` and real vector fields.

### 10.1 The div–curl lemma

Prove: let `1 < p < ∞`, `E ∈ Lᵖ(ℝⁿ; ℝⁿ)` with `div E = 0`, and `G ∈ L^{p′}(ℝⁿ; ℝⁿ)` with
`curl G = 0` (`∂_iG_j = ∂_jG_i`), both in the sense of distributions. Then `E·G ∈ H¹(ℝⁿ)`, with
`‖E·G‖_{H¹} ≤ C(n, p)‖E‖_p‖G‖_{p′}`.

The route is the smooth maximal function of §3.1, item 3.

- **Smooth fields first.** Mollify: `E * ρ_k` stays divergence-free and `G * ρ_k` curl-free, and
  `G * ρ_k = ∇π_k` with `π_k(x) = ∫_0^1 (G * ρ_k)(sx)·x ds`. The products converge in `L¹`, so the
  lower semicontinuity of §3.3 reduces to smooth fields.
- **The pointwise bound.** Take `φ ∈ C_c^∞(B(0, 1))` with `∫ φ = 1` and `G = ∇π`. On the ball
  `B(x, t)`, since `div E = 0`,
  `φ_t * (E·∇π)(x) = −∫ ∇_y[φ_t(x − y)]·E(y)(π(y) − π_{B(x,t)}) dy`. So
  `|φ_t * (E·G)(x)| ≤ C t^{−1} ⨍_{B(x,t)} |E||π − π_{B(x,t)}|`.
- **Exponents.** Choose `1 < α < p` and `1 ≤ β < min(n, p′)` with `1/α + 1/β = 1 + 1/n`; any
  `1/α ∈ (1/p, min(1, 1/p + 1/n))` with `1/α ≥ 1/n` works. Hölder's inequality with `α` and
  `β* = nβ/(n − β)`, and the Sobolev–Poincaré inequality on balls (PDE §1.5), give
  `M_φ(E·G) ≤ C (M(|E|^α))^{1/α} (M(|G|^β))^{1/β}`. This is integrable, since `M` is bounded on
  `L^{p/α}` and `L^{p′/β}`.

*Needs:* for the reduction: §3.3; for the pointwise bound: §3.1 and PDE §1.5 (the Sobolev–Poincaré
inequality on balls); for the integrability: PDE §2.1.

**Checks.**

- Without the constraints the conclusion fails: `E = G = (g, 0, …, 0)` with `g ∈ C_c^∞` not `0`
  gives `∫ E·G = ‖g‖²₂ > 0`, while every element of `H¹` has integral `0` (§2.1). Under the
  constraints, `∫ E·∇π = −∫ (div E) π = 0` for smooth compactly supported fields.
- The exponent window for `n = 2`, `p = 2`: `1/α = 3/4` gives `1/β = 3/2 − 3/4 = 3/4`, so
  `α = β = 4/3`, which is less than `p = p′ = 2` and less than `n = 2`.

### 10.2 Jacobians

Prove: for `n ≥ 2` and `u ∈ W^{1,1}_loc(ℝⁿ; ℝⁿ)` (locally integrable, with locally integrable weak
derivatives) with `∇u ∈ Lⁿ`, `det ∇u ∈ H¹(ℝⁿ)` with `‖det ∇u‖_{H¹} ≤ C(n)‖∇u‖ₙⁿ`. Expand along the
first row: `det ∇u = ∇u¹·σ`, where `σ` is the row of cofactors. It is divergence-free by the Piola
identity, first for smooth `u` and then for mollifications, whose gradients converge in `Lⁿ`;
`|σ| ≤ Π_{i ≥ 2} |∇u^i|`, so `‖σ‖_{n/(n−1)} ≤ ‖∇u‖ₙ^{n−1}`. Apply §10.1 with `p = n/(n − 1)`,
`E = σ` and `G = ∇u¹`.

*Needs:* §10.1; Mathlib's Laplace expansion (`Matrix.det_succ_row_zero`) and mollifiers
(`ContDiffBump`).

**Checks.**

- On `ℝ²`, `u(x) = x g(|x|)` with `g ∈ C_c^∞([0, ∞))` has
  `det ∇u = g(g + rg′) = (2r)^{−1} d(r²g²)/dr`, so
  `∫ det ∇u = 2π ∫_0^∞ (2r)^{−1}(r²g²)′ r dr = π[r²g²]_0^∞ = 0`, as `det ∇u ∈ H¹` requires.

### 10.3 Wente's inequality

Prove Wente's inequality on `ℝ²` (Wente (1969); the proof through `H¹` is
Coifman–Lions–Meyer–Semmes (1993)): for real `a, b ∈ C_c^∞(ℝ²)`, let
`φ = Γ * (∂₁a ∂₂b − ∂₂a ∂₁b)` with `Γ(x) = −(2π)^{−1} log|x|`, the solution of
`−Δφ = ∂₁a ∂₂b − ∂₂a ∂₁b` that tends to `0` at infinity. Then `φ` is continuous and
`‖φ‖_∞ + ‖∇φ‖₂ ≤ C‖∇a‖₂‖∇b‖₂`, `C` absolute.

- The datum `J = det ∇(a, b)` lies in `H¹(ℝ²)` with `‖J‖_{H¹} ≤ C‖∇a‖₂‖∇b‖₂`, by §10.1 with `p = 2`,
  `E = (∂₂b, −∂₁b)` and `G = ∇a`.
- `∂_i∂_jφ = R_iR_jJ` lies in `H¹ ⊆ L¹`, by §3.3. Both sides have the symbol `−ξ_iξ_j/|ξ|²` times
  `𝓕J`, and summing over `i = j` gives `Δφ = −J`.
- For `ψ ∈ C_c^∞(ℝ²)`, `ψ(x) = ∫_{−∞}^{x₁} ∫_{−∞}^{x₂} ∂₁∂₂ψ`, so `‖ψ‖_∞ ≤ ‖∂₁∂₂ψ‖₁`, and
  `‖∇ψ‖₂ ≤ C‖∇²ψ‖₁` by the Gagliardo–Nirenberg inequality `‖g‖₂ ≤ C‖∇g‖₁` on `ℝ²`. Apply these to
  `φ`, which decays like `|x|^{−1}` because `∫ J = 0`, after a cutoff.

Bounded domains and the sharp constants are not part of this roadmap.

*Needs:* for the datum: §10.1; for the second derivatives: §3.3, PDE §2.3 (the Riesz transforms) and
Mathlib's Fourier transform (`Real.fourier_eq`); for the embedding: Mathlib's
Gagliardo–Nirenberg–Sobolev inequality (`MeasureTheory.eLpNorm_le_eLpNorm_fderiv_of_eq`).

**Checks.**

- The structure of the datum is needed. `f(x) = |x|^{−2}(log(1/|x|))^{−2}` on `|x| < 1/2` is
  integrable, since `∫_0^{1/2} dr/(r log²(1/r)) < ∞`. But
  `(Γ * f)(0) = ∫ (2π)^{−1} log(1/|y|) f(y) dy = ∫_0^{1/2} dr/(r log(1/r)) = ∞`. By Fatou's lemma
  `Γ * f` is unbounded near `0`, also after subtracting a smooth bump of the same integral.
- Scaling: `a_s(x) = a(x/s)` has `‖∇a_s‖₂ = ‖∇a‖₂` on `ℝ²`, and the solution for `a_s, b_s` is
  `φ(x/s)`. Both sides are invariant, as the inequality requires.

### Dependencies

Layers 2 and 3; PDE §1.5, §2.1 and §2.3 (the Sobolev–Poincaré inequality on balls, the maximal
function and the Riesz transforms); Mathlib's determinants, mollifiers and
Gagliardo–Nirenberg–Sobolev inequality.

## Layer 11: quadratic estimates and the `H∞` functional calculus

McIntosh's theory: for a sectorial operator on a Hilbert space, a bounded holomorphic functional
calculus is the same as square function estimates. `𝓗` is a complex Hilbert space, and operators
are closed and densely defined (Mathlib's `LinearPMap`).

### 11.1 Sectorial operators and the holomorphic calculus

For `0 ≤ ω < π`, an operator `T` on `𝓗` is **sectorial of type `ω`** if `σ(T) ⊆ S_ω` and, for every
`θ ∈ (ω, π)`, `‖(λ − T)^{−1}‖ ≤ C_θ/|λ|` for `λ ∉ S_θ`. For `μ ∈ (ω, π)`, `Ψ(S⁰_μ)` is the space of
holomorphic `ψ` on `S⁰_μ` with `|ψ(z)| ≤ C min(|z|^s, |z|^{−s})` for some `s > 0`. Prove:

- For `ψ ∈ Ψ(S⁰_μ)` and `ω < θ < μ`, `ψ(T) = (2πi)^{−1} ∫_{∂S_θ} ψ(λ)(λ − T)^{−1} dλ`, with `∂S_θ`
  winding once positively around `S_ω`, converges absolutely, does not depend on `θ`, and
  `(ψφ)(T) = ψ(T)φ(T)`.
- An injective sectorial `T` on `𝓗` has dense range. For `f ∈ H∞(S⁰_μ)`, define
  `f(T) = ρ(T)^{−1}(fρ)(T)` with `ρ(z) = z(1 + z)^{−2}`, a closed operator. `T` has a **bounded
  `H∞(S⁰_μ)` calculus** if `‖f(T)‖ ≤ C‖f‖_∞` for all `f ∈ H∞(S⁰_μ)`.
- **Fractional powers.** For `0 < α < 1`, `T^α` is the closure of
  `u ↦ (sin(απ)/π) ∫_0^∞ t^{α−1} T(t + T)^{−1}u dt` on `D(T)` (Balakrishnan's formula).
  For injective `T` and `λ > 0`, `(z^α(λ + z)^{−1})(T) = T^α(λ + T)^{−1}`, where the left side is
  the calculus of the first bullet, since `z^α(λ + z)^{−1} ∈ Ψ(S⁰_μ)` with `s = min(α, 1 − α)`;
  `(λ + T)^{−1}` commutes with `T^α`, and `(T^{1/2})² = T`.
- **Rational functions.** For a rational `f` bounded on `S_ν` with poles outside `S_ν`, `ω < ν < π`,
  `f(T)` is the corresponding rational expression in `T` and its resolvents.
- **Convergence lemma** (McIntosh (1986)). Let `T` be injective and sectorial of type `ω`,
  `ω < ν < π`, and `f_k ∈ H∞(S⁰_ν)` with `sup_k ‖f_k‖_∞ < ∞`, `sup_k ‖f_k(T)‖ < ∞` and `f_k → f`
  pointwise on `S⁰_ν`. Then `f(T)` is bounded, `f_k(T)u → f(T)u` for every `u`, and
  `‖f(T)‖ ≤ lim inf_k ‖f_k(T)‖`.

*Needs:* Mathlib `LinearPMap` and the Bochner integral.

**Checks.**

- For `T = diag(λ_k)` on `ℓ²` with `λ_k > 0`, `(2πi)^{−1} ∫_{∂S_θ} ψ(λ)(λ − λ_k)^{−1} dλ = ψ(λ_k)`
  by Cauchy's formula, so `f(T) = diag(f(λ_k))` and `‖f(T)‖ ≤ ‖f‖_∞`, for every `μ > 0`.
- `ρ(z) = z(1 + z)^{−2}` lies in `Ψ(S⁰_μ)` with `s = 1` for every `μ < π`.

### 11.2 McIntosh's theorem

Prove (McIntosh (1986)): let `T` be injective and sectorial of type `ω` on `𝓗`, `μ ∈ (ω, π)`, and
`ψ ∈ Ψ(S⁰_μ)` not `0`. The following are equivalent:

1. `T` has a bounded `H∞(S⁰_ν)` calculus for some, equivalently every, `ν ∈ (ω, π)`;
2. `∫_0^∞ ‖ψ(tT)u‖² dt/t ≤ C‖u‖²` for all `u`, and the same for `T*` and `ψ*(z) = conj(ψ(z̄))`;
3. `∫_0^∞ ‖ψ(tT)u‖² dt/t ≈ ‖u‖²`.

For 2 ⇒ 1, use the reproducing formula `c u = ∫_0^∞ ψ(tT)φ(tT)u dt/t` with
`c = ∫_0^∞ ψ(t)φ(t) dt/t ≠ 0`, the uniform bound `‖f(T)ψ(tT)‖ ≤ C‖f‖_∞`, and the Cauchy–Schwarz
inequality. For 1 ⇒ 2, apply the calculus to `f_ε(z) = Σ_k ε_k ψ(2^k s z)` with signs `ε_k = ±1`,
which are bounded uniformly, average over the signs, and integrate in `s ∈ [1, 2]`.

*Needs:* §11.1; Mathlib's adjoint of an unbounded operator (`LinearPMap.adjoint`).

**Checks.**

- For a positive self-adjoint `T`, `∫_0^∞ |ψ(tλ)|² dt/t = ∫_0^∞ |ψ(s)|² ds/s` for every `λ > 0`, so
  the quadratic estimate is an identity. For `ψ(z) = z(1 + z)^{−2}` the constant is
  `∫_0^∞ s(1 + s)^{−4} ds = B(2, 2) = 1/6`.

### 11.3 Von Neumann's inequality and accretive operators

Prove:

- **Von Neumann's inequality** (von Neumann (1951)). For a contraction `V` on `𝓗` and a polynomial
  `p`, `‖p(V)‖ ≤ sup_{|z| ≤ 1} |p(z)|`. The route is positivity. For `0 < r < 1` and
  `W = re^{−iθ}V`, the operator `K_r(θ) = Re((1 + W)(1 − W)^{−1})`, with `Re Y = (Y + Y*)/2`, is
  positive, since `⟨K_r(θ)y, y⟩ = ‖x‖² − ‖Wx‖²` for `y = (1 − W)x`. By the Neumann series
  `K_r(θ) = I + Σ_{k ≥ 1} r^k (e^{−ikθ}V^k + e^{ikθ}(V*)^k)`, so `(2π)^{−1}∫_0^{2π} K_r(θ) dθ = I`
  and `p(rV) = (2π)^{−1}∫_0^{2π} p(e^{iθ}) K_r(θ) dθ`. The Cauchy–Schwarz inequality for
  `⟨K_r(θ)·, ·⟩` and then in `θ` gives `|⟨p(rV)x, y⟩| ≤ sup_{|z| = 1} |p(z)| ‖x‖‖y‖`; let `r → 1`.
  The inequality extends to the disc algebra.
- **Maximal accretive operators.** Let `T` be maximal accretive (`Re⟨Tu, u⟩ ≥ 0` and
  `ran(1 + T) = 𝓗`) and injective. Then `T` is sectorial of type `π/2`, and for `f ∈ H∞(S⁰_μ)`,
  `μ > π/2`, `‖f(T)‖ ≤ sup_{S⁰_{π/2}} |f|`. The Cayley transform `V = c(T)`,
  `c(z) = (z − 1)/(z + 1)`, is a contraction, and `f = g ∘ c` with `g` bounded and holomorphic on
  `c(S⁰_μ)`, which contains the open unit disc and is star-shaped about `0`. For `0 < r < 1` put
  `f_r(z) = g(r c(z))`. The Taylor polynomials `p_m` of `g(r·)` converge uniformly on a disc
  `|ζ| ≤ ρ` with `ρ > 1`, which contains `c(S⁰_ν)` for some `ν ∈ (π/2, μ)`, and
  `(p_m ∘ c)(T) = p_m(V)` by the rational functions bullet of §11.1; so `f_r(T) = g(rV)` by the
  convergence lemma of §11.1, and `‖g(rV)‖ ≤ sup_{S⁰_{π/2}} |f|` by von Neumann's inequality. Let
  `r → 1`, again by the convergence lemma. So `T` and `T*` satisfy the quadratic estimates of §11.2.
- **Square roots.** For `T` maximal accretive and injective, `T^{1/2}` is maximal accretive,
  `(T^{1/2})* = (T*)^{1/2}`, `⟨Tu, v⟩ = ⟨T^{1/2}u, (T*)^{1/2}v⟩` for `u ∈ D(T)`,
  `v ∈ D((T*)^{1/2})`, and `‖T^{1/2}u‖² ≈ ∫_0^∞ ‖tT(1 + t²T)^{−1}u‖² dt/t` for `u ∈ D(T^{1/2})`,
  with absolute constants (Kato (1961)). The last is §11.2 with `ψ(z) = z^{1/2}(1 + z)^{−1}`, since
  `tT(1 + t²T)^{−1}u = ψ(t²T)T^{1/2}u`.
- **Rational functions of operators with nonpositive numerical range.** For a bounded `A` on `𝓗`
  with `Re⟨Au, u⟩ ≤ 0` and a rational `r` bounded on `{Re z ≤ 0}`, `‖r(A)‖ ≤ sup_{Re z ≤ 0} |r(z)|`:
  `1 − A` is invertible, since `‖(1 − A)x‖ ≥ ‖x‖` and the same holds for `1 − A*`, and
  `V = (1 + A)(1 − A)^{−1}` is a contraction, since `‖(1 + A)x‖² − ‖(1 − A)x‖² = 4 Re⟨Ax, x⟩ ≤ 0`,
  with `V + 1 = 2(1 − A)^{−1}` invertible and `A = (V − 1)(V + 1)^{−1}`, and
  `ζ ↦ r((ζ − 1)/(ζ + 1))` lies in the disc algebra.

*Needs:* for von Neumann's inequality: Mathlib's Neumann series (`geom_series_eq_inverse`); for the
accretive case: §11.1 and §11.2.

**Checks.**

- For `V = [[0, 1], [0, 0]]`, `‖I + V‖ = (1 + √5)/2`, the square root of the largest eigenvalue
  `(3 + √5)/2` of `[[1, 1], [1, 2]]`. This is below `sup_{|z| ≤ 1} |1 + z| = 2`.
- `T = d/dx` on `L²(ℝ)` is maximal accretive with `Re⟨Tu, u⟩ = 0` and injective. `f(T)` is the
  Fourier multiplier `f(2πiξ)`, with norm `sup_ξ |f(2πiξ)|`: the constant `1` is attained.
- `ψ(z) = z^{1/2}(1 + z)^{−1}` lies in `Ψ` with `s = 1/2`.

### Dependencies

Mathlib's unbounded operators (`LinearPMap`), adjoints, Bochner integral and Neumann series.

## Layer 12: Kato's problem, the reduction

The square root of `L = −div A∇` on `ℝⁿ`, for bounded measurable complex coefficients as in the
Conventions. This layer builds `L`, proves its off-diagonal estimates, and reduces Kato's estimate
to a Carleson measure estimate (Auscher–Hofmann–Lacey–McIntosh–Tchamitchian (2002), following
Auscher–Tchamitchian (1998)). `W^{1,2}(ℝⁿ)` is the Sobolev space, not the Hardy space of Layer 3.

### 12.1 The operator

Let `J(u, v) = ∫ A∇u·∇v̄ dx` on `W^{1,2}(ℝⁿ)`. Prove:

- **The space.** `W^{1,2}(ℝⁿ)` is the space of `u ∈ L²(ℝⁿ)` whose weak gradient lies in
  `L²(ℝⁿ; ℂⁿ)`, with `‖u‖²_{W^{1,2}} = ‖u‖²₂ + ‖∇u‖²₂`. It is a Hilbert space, the real and
  imaginary parts of its elements lie in Tau Ceti's real space `TauCeti.W1p` for `p = 2`, and
  `C_c^∞` is dense in it, by Tau Ceti's `TauCeti.wkp0Submodule_top_eq_top`
  (`W^{k,p}_0(ℝⁿ) = W^{k,p}(ℝⁿ)` for its real spaces `TauCeti.Wkp`) applied to the real and
  imaginary parts.
- **Kato's first representation theorem**, for this form (Kato (1966), Chapter VI). There is a
  unique maximal accretive operator `L` on `L²(ℝⁿ)` with `D(L) ⊆ W^{1,2}` and `⟨Lu, v⟩ = J(u, v)`
  for `u ∈ D(L)`, `v ∈ W^{1,2}`; explicitly
  `D(L) = {u ∈ W^{1,2} : |J(u, v)| ≤ C_u‖v‖₂ for all v ∈ W^{1,2}}`, and `D(L)` is dense in
  `W^{1,2}`. For `f ∈ L²` and `s > 0`, `(s + L)u = f` is solved by the Lax–Milgram theorem for
  `J + s⟨·,·⟩`, which is bounded and coercive on `W^{1,2}`. Mathlib's Lax–Milgram theorem is for
  real spaces; apply it to `Re(J + s⟨·,·⟩)` on the realification, and recover the complex equation
  from `Re J(u, iv) = Im J(u, v)`.
- `L` is maximal accretive, its numerical range lies in `S_ω` with `ω = arccos(λ/Λ) < π/2`, `L` is
  injective, and `L*` is the operator of `A*`.
- **Off-diagonal estimates.** For closed `E, F ⊆ ℝⁿ` at distance `d` and `t > 0`,
  `‖1_E (1 + t²L)^{−1} 1_F f‖₂ + ‖1_E t∇(1 + t²L)^{−1} 1_F f‖₂ ≤ C e^{−cd/t}‖1_F f‖₂`, and the same
  for `(1 + t²L)^{−1} t div` and `t∇(1 + t²L)^{−1} t div` on vector fields, with `c, C` depending on
  the ellipticity. The route is to conjugate by `e^{αφ}` for a Lipschitz `φ` and optimize in `α`.

*Needs:* for the space: Tau Ceti `TauCeti.W1p` and `TauCeti.wkp0Submodule_top_eq_top`; for the
representation: §11.3, Mathlib `IsCoercive` and `IsCoercive.continuousLinearEquivOfBilin`
(Lax–Milgram), and Tau Ceti `IsCoercive.solutionOfFunctional`; for the off-diagonal estimates:
Mathlib's Lipschitz functions (`LipschitzWith`).

**Checks.**

- For `A = I`, `L = −Δ`, and on `ℝ`, `(1 + t²L)^{−1}` has kernel `(2t)^{−1}e^{−|x−y|/t}`: the
  Fourier transform of `½e^{−|x|}` is `(1 + 4π²ξ²)^{−1}`. The off-diagonal decay `e^{−d/t}` is
  exact.
- The numerical range: `|J(u, u)| ≤ Λ‖∇u‖²` and `Re J(u, u) ≥ λ‖∇u‖²`, so
  `cos(arg J(u, u)) ≥ λ/Λ`.

### 12.2 Reduction to a quadratic estimate

Prove:

- **The lower bound from the upper bound.** If `W^{1,2} ⊆ D(√L*)` with `‖√L* u‖₂ ≤ C‖∇u‖₂`, then
  `‖∇u‖₂ ≤ Cλ^{−1}‖√L u‖₂` for `u ∈ D(L)`. Indeed
  `λ‖∇u‖² ≤ Re J(u, u) = Re⟨√L u, √L* u⟩ ≤ ‖√L u‖ C‖∇u‖`, by §11.3.
- **The upper bound as a square function.** By §11.3, `‖√L u‖² ≈ ∫_0^∞ ‖tL(1 + t²L)^{−1}u‖² dt/t`.
  For `u ∈ D(L)`, `tL(1 + t²L)^{−1}u = θ_t(∇u)` with `θ_t = −(1 + t²L)^{−1} t div A`. So Kato's
  estimate on `ℝⁿ` follows from `∫_0^∞ ‖θ_t ∇u‖²₂ dt/t ≤ C‖∇u‖²₂` for `u ∈ W^{1,2}`, with `C`
  depending on the ellipticity, for `L` and for `L*`.

*Needs:* for both bullets: §11.3 and §12.1.

**Checks.**

- For constant `A`, `√L` is the Fourier multiplier `2π(Aξ·ξ)^{1/2}` (principal branch, since
  `Re Aξ·ξ > 0` for real `ξ ≠ 0`), and `λ|ξ|² ≤ |Aξ·ξ| ≤ Λ|ξ|²`. With `‖∇u‖² = ∫ 4π²|ξ|²|𝓕u|²`, this
  gives `√λ‖∇u‖ ≤ ‖√L u‖ ≤ √Λ‖∇u‖`.

### 12.3 Principal part approximation and the Carleson reduction

Let `γ_t(x) ∈ ℂⁿ` be given by `γ_t(x)·w = θ_t(w)(x)` for `w ∈ ℂⁿ`, where `θ_t` acts on the constant
vector field `w` through the off-diagonal estimates (`θ_t(w) = Σ_k θ_t(w1_{Q_k})` over the dyadic
cubes `Q_k` with `ℓ(Q_k)/2 < t ≤ ℓ(Q_k)`, with convergence in `L²_loc`). Let `S_t` be the average
over the dyadic cube `Q_t` containing `x` with `ℓ(Q_t)/2 < t ≤ ℓ(Q_t)`. Prove:

- `⨍_Q |γ_t|² ≤ C` for every cube `Q` of side length `t`, by the off-diagonal estimates.
- **Dyadic averages.** `∫_0^∞ ‖S_t(I − (1 − t²Δ)^{−1})f‖²₂ dt/t ≤ C(n)‖f‖²₂` for `f ∈ L²(ℝⁿ; ℂⁿ)`.
  The route is Schur's test with the pieces `ψ(s²(−Δ))`, `ψ(λ) = λe^{−λ}`, of a Calderón reproducing
  formula, and the bounds `‖S_tψ(s²(−Δ))‖ + ‖(1 − t²Δ)^{−1}ψ(s²(−Δ))‖ ≤ C(n)(s/t)^{1/2}` for `s ≤ t`
  and `‖(I − (1 − t²Δ)^{−1})ψ(s²(−Δ))‖ ≤ (t/s)²` for `t ≤ s`. The bound on `S_t` holds because the
  kernel of `ψ(s²(−Δ))` has mean zero and lives at scale `s`, while the points of a cube `Q` within
  distance `s` of its boundary have measure at most `2n(s/ℓ(Q))|Q|`; the others are Plancherel's
  theorem.
- **Principal part approximation.** `∫_0^∞ ‖θ_t∇u − γ_t · S_t∇u‖²₂ dt/t ≤ C‖∇u‖²₂` for
  `u ∈ W^{1,2}`. The route splits `∇u` into `(1 − t²Δ)^{−1}∇u` and `(I − (1 − t²Δ)^{−1})∇u`. On the
  first part, the off-diagonal estimates and the Poincaré inequality on cubes, applied to the real
  and imaginary parts, bound `θ_t − γ_t · S_t` by `t∇`. On the second,
  `θ_t∇v = t^{−1}(I − (1 + t²L)^{−1})v` (§12.2, for `v ∈ W^{1,2}` by the density of `D(L)`) handles
  `θ_t`, and `⨍_Q |γ_t|² ≤ C` with the dyadic averages above handles `γ_t · S_t`. The quadratic
  estimates `∫_0^∞ ‖ψ(t²(−Δ))g‖²₂ dt/t ≤ C_ψ‖g‖²₂` for `ψ` as in §11.1, which Plancherel's theorem
  gives, finish.
- **Carleson reduction.** If `ν = |γ_t(x)|² dx dt/t` is a Carleson measure, then
  `∫_0^∞ ‖γ_t · S_t∇u‖²₂ dt/t ≤ C‖ν‖_C ‖∇u‖²₂`. By §7.1 with `F = |S_t∇u|²`, and
  `N(S_t∇u) ≤ C M(∇u)`.

So Kato's estimate follows once `|γ_t(x)|² dx dt/t` is a Carleson measure, which is Layer 13. On `ℝ`
the problem was solved by Coifman, McIntosh and Meyer (1982), through the Cauchy integral on
Lipschitz graphs (Layer 9).

*Needs:* for the bound on `γ_t`: §12.1 and §12.2; for the principal part approximation: §11.1,
§12.1, §12.2, Tau Ceti `TauCeti.dyadicCube` and
`TauCeti.W1p.eLpNorm_value_sub_setAverage_le_of_convex` (the Poincaré inequality on convex sets) and
Mathlib's Plancherel theorem (`MeasureTheory.Lp.fourierTransformₗᵢ`); for the reduction to a
measure: §7.1 and PDE §2.1.

**Checks.**

- For constant `A`, `θ_t(w) = −(1 + t²L)^{−1} t div(Aw) = 0`, so `γ_t = 0`, and the theorem reduces
  to the principal part approximation, consistent with §12.2's Fourier computation.

### Dependencies

Layers 7 and 11; PDE §2.1; Tau Ceti's dyadic cubes, real Sobolev spaces with the density of test
functions, Poincaré inequality on convex sets and Lax–Milgram theorem; Mathlib's Lax–Milgram
theorem, Lipschitz functions and Plancherel theorem.

## Layer 13: Kato's problem, the local `T(b)` argument

The Carleson estimate for `γ_t`, by a local `T(b)` argument with test functions built from `L`
(Auscher–Hofmann–Lacey–McIntosh–Tchamitchian (2002)). `Q` is a dyadic cube with side length `ℓ`
and centre `x_Q`, `R_Q = Q × (0, ℓ]`, `w ∈ ℂⁿ` is a unit vector, and `ε ∈ (0, 1)`.

### 13.1 Test functions

Fix `η₀ ∈ C_c^∞(4Q₀)` equal to `1` on `2Q₀`, where `Q₀` is the unit cube centred at `0`, put
`η_Q(x) = η₀((x − x_Q)/ℓ)`, so that `‖∇^kη_Q‖_∞ ≤ C(n, k) ℓ^{−k}`, and let
`Φ_Q(x) = η_Q(x)(x − x_Q)·w̄`. The test function is `f_{Q,ε}^w = (1 + (εℓ)²L)^{−1}Φ_Q`. Prove, with
`C` depending on the ellipticity:

- `∫_{ℝⁿ} |f^w_{Q,ε} − Φ_Q|² ≤ Cε²ℓ²|Q|` and `∫_{ℝⁿ} |∇f^w_{Q,ε}|² ≤ C|Q|`. With `s = εℓ`,
  `f^w_{Q,ε} − Φ_Q = s(1 + s²L)^{−1}(s div(A∇Φ_Q))` and
  `∇f^w_{Q,ε} = ∇Φ_Q + s∇(1 + s²L)^{−1}(s div(A∇Φ_Q))`; the operators `(1 + s²L)^{−1}s div` and
  `s∇(1 + s²L)^{−1}s div` are bounded uniformly in `s` (§12.1 with `d = 0`), and `‖∇Φ_Q‖²₂ ≤ C|Q|`;
- `|⨍_Q ∇f^w_{Q,ε} − w̄| ≤ Cε^{1/2}`. Put `g = f^w_{Q,ε} − Φ_Q`, so `∇g = ∇f^w_{Q,ε} − w̄` on `Q`.
  Take `χ ∈ C_c^∞(Q)` equal to `1` off a boundary layer of width `εℓ`, with `|∇χ| ≤ C/(εℓ)`; the
  layer has measure at most `Cε|Q|`. Then
  `|∫ χ∇g| = |∫ g∇χ| ≤ C(εℓ)^{−1}(Cε|Q|)^{1/2} · Cεℓ|Q|^{1/2}` by the first bullet, and the layer
  contributes at most `(Cε|Q|)^{1/2}(C|Q|)^{1/2}`; both are `Cε^{1/2}|Q|`;
- `∫∫_{R_Q} |θ_t∇f^w_{Q,ε}|² dx dt/t ≤ C|Q|/ε²`. Use `Lf^w_{Q,ε} = (εℓ)^{−2}(Φ_Q − f^w_{Q,ε})`, so
  that `θ_t∇f^w_{Q,ε} = t(1 + t²L)^{−1}Lf^w_{Q,ε} = t(εℓ)^{−2}(1 + t²L)^{−1}(Φ_Q − f^w_{Q,ε})`, and
  the first bullet.

*Needs:* §12.1 and §12.2; Mathlib `ContDiffBump`.

**Checks.**

- For constant `A`, `L((x − x_Q)·w̄) = −div(A w̄) = 0`. So
  `f^w_{Q,ε} − Φ_Q = −(1 + (εℓ)²L)^{−1}(εℓ)²LΦ_Q`, and `LΦ_Q` vanishes on `2Q`, with `|LΦ_Q| ≤ C/ℓ`.
  By the off-diagonal estimates of §12.1 at distance `ℓ/2`,
  `‖∇f^w_{Q,ε} − w̄‖_{L²(Q)} ≤ Cε e^{−c/ε}|Q|^{1/2}`: the error terms come only from the cutoff, and
  they are far smaller than the bounds above.

### 13.2 The stopping time

Prove: there are `η, ε ∈ (0, 1)`, depending on the ellipticity, such that for every dyadic `Q` and
unit `w ∈ ℂⁿ` there is a family of disjoint dyadic subcubes `Q′` of `Q` with `|Q ∖ ⋃ Q′| ≥ η|Q|`,
and, for `(x, t)` in the sawtooth `R_Q ∖ ⋃ R_{Q′}` with `|γ_t(x)/|γ_t(x)| − w| ≤ η`,
`|γ_t(x)| ≤ C|γ_t(x) · S_t∇f^w_{Q,ε}(x)|`. The cubes `Q′` are the maximal dyadic subcubes on which
`Re(w · ⨍_{Q′} ∇f^w_{Q,ε}) ≤ 3/4` or `⨍_{Q′} |∇f^w_{Q,ε}| ≥ (4η)^{−1}`. The bounds of §13.1 control
their total measure.

*Needs:* §12.3 and §13.1; Tau Ceti `TauCeti.dyadicCube`.

**Checks.**

- The constant `C = 2` works. Off the stopping cubes: for `(x, t)` in the sawtooth, `Q_t ⊆ Q` and
  `Q_t` lies in no stopping cube, so `Re(w · S_t∇f) > 3/4` and `|S_t∇f| < (4η)^{−1}`. If
  `γ/|γ| = w + e` with `|e| ≤ η`, then `Re(γ · S_t∇f) ≥ |γ|(3/4 − η(4η)^{−1}) = |γ|/2`. Here
  `w · w̄ = |w|² = 1` is what makes the top cube start above `3/4`, by the second bullet of §13.1.

### 13.3 A John–Nirenberg lemma for Carleson measures

Prove: let `ν` be a positive measure on `ℝⁿ⁺¹₊` whose restriction `ν_δ` to `{δ ≤ t ≤ 1/δ}` has
finite dyadic Carleson norm for every `δ ∈ (0, 1)`. Suppose there are `η ∈ (0, 1)` and `C₁` such
that for every dyadic `Q` there is a family of disjoint dyadic subcubes `Q′` of `Q` with
`|Q ∖ ⋃ Q′| ≥ η|Q|` and `ν(R_Q ∖ ⋃ R_{Q′}) ≤ C₁|Q|`. Then `‖ν‖_{C,𝒟} ≤ C₁/η`, where `‖ν‖_{C,𝒟}` is
the supremum of `ν(R_Q)/|Q|` over dyadic cubes. Indeed
`ν_δ(R_Q) ≤ C₁|Q| + Σ_{Q′} ν_δ(R_{Q′}) ≤ C₁|Q| + ‖ν_δ‖_{C,𝒟}(1 − η)|Q|`, since the hypothesis passes
to `ν_δ`. So `‖ν_δ‖_{C,𝒟} ≤ C₁/η` for every `δ`; let `δ → 0`.

*Needs:* §7.1 and Tau Ceti `TauCeti.dyadicCube`.

**Checks.**

- The a priori finiteness matters: the inequality `X ≤ C₁ + (1 − η)X` gives `X ≤ C₁/η` only for
  `X < ∞`.
- Dyadic and Euclidean Carleson norms are comparable. A ball `B` of radius `r` meets at most `2ⁿ`
  dyadic cubes of side length `s ∈ [2r, 4r)`, since an interval of length `2r ≤ s` meets at most two
  dyadic intervals of length `s`. `S(B)` lies in the union of their boxes `R_Q`, so
  `ν(S(B)) ≤ 2ⁿ(4r)ⁿ‖ν‖_{C,𝒟}`.

### 13.4 The theorem

Prove **Kato's square root estimate** (Auscher–Hofmann–Lacey–McIntosh–Tchamitchian (2002)): for `A`
as in the Conventions, `D(√L) = W^{1,2}(ℝⁿ)` and `C^{−1}‖∇u‖₂ ≤ ‖√L u‖₂ ≤ C‖∇u‖₂`, with `C`
depending only on `n`, `λ` and `Λ`.

Cover the unit sphere of `ℂⁿ` by finitely many cones `{ζ ∈ ℂⁿ : |ζ/|ζ| − w| ≤ η}`, their number
depending on `n` and `η`. For each cone, the measure `1_{cone}(γ_t(x))|γ_t(x)|² dx dt/t` satisfies
the hypothesis of §13.3 by §13.2, the third bullet of §13.1, and the principal part approximation of
§12.3 applied to `u = f^w_{Q,ε}`, whose right side is at most `C|Q|` by the first bullet of §13.1;
its restrictions `ν_δ` have finite dyadic Carleson norm by the first bullet of §12.3. So
`|γ_t(x)|² dx dt/t` is a Carleson measure, and §12.2 and §12.3 conclude.

*Needs:* §12.2, §12.3, §13.1, §13.2 and §13.3.

**Checks.**

- For `A = I`, the estimate reads `‖∇u‖ = ‖√(−Δ) u‖`, and §12.2's Fourier computation gives it with
  `C = 1`.

### Dependencies

Layers 7 and 12; Tau Ceti's dyadic cubes; Mathlib's bump functions.

## Scope and ownership

This roadmap owns: spaces of homogeneous type with a metric and a doubling measure, their growth and
covering properties, the uncentred maximal function with its weak type `(1, 1)` bound and
Kolmogorov's inequality, dyadic cubes, the Calderón–Zygmund decomposition, and Calderón–Zygmund
operators with their weak type and `Lᵖ` bounds on such spaces; the atomic Hardy space `H¹(X)`, the
independence of the exponent of its atoms, and the bound of Calderón–Zygmund operators from `H¹` to
`L¹`; the maximal, Poisson and Riesz-transform characterizations of `H¹(ℝⁿ)`, the lower
semicontinuity of its norm and its finite atomic decompositions, with the Whitney decomposition of
open subsets of `ℝⁿ`, approximate identities and the subharmonicity of conjugate systems; `BMO(X)`,
the John–Nirenberg inequality on `X`, the duality `H¹(X)* = BMO(X)`, Calderón–Zygmund operators on
`L^∞(ℝⁿ)` with values in `BMO` modulo constants, the Fefferman–Stein decomposition of `BMO(ℝⁿ)`, the
sharp maximal inequality on `X` and interpolation between `H¹ → L¹` and `Lᵖ`; Muckenhoupt weights
`A_p` and `A∞` on `X`, the reverse Hölder inequality, Muckenhoupt's theorem, the Coifman–Rochberg
theorem, weighted Calderón–Zygmund bounds, Rubio de Francia extrapolation, Jones's factorization and
vector-valued inequalities; Carleson measures, Carleson's embedding, the Carleson measure of a `BMO`
function and its converse, the tent spaces `T¹₂` and `T^∞₂` with their duality and atoms, and the
area integral description of `H¹`; the weak boundedness property, paraproducts and the `T(1)`
theorem; the accretive `T(b)` theorem, the Cauchy integral on Lipschitz graphs, Calderón's
commutators and the kernels of §9.3 and §9.4; the div–curl lemma in `H¹`, Jacobians in `H¹` and
Wente's inequality on `ℝ²`; sectorial operators, McIntosh's convergence lemma and theorem, von
Neumann's inequality and its form for rational functions of operators with nonpositive numerical
range, the `H∞` calculus of maximal accretive operators and their square roots; the complex Sobolev
space `W^{1,2}(ℝⁿ)`, the operator of a bounded accretive form in divergence form on `ℝⁿ`, its
off-diagonal estimates, and the solution of Kato's square root problem on `ℝⁿ`.

- **[PDE](../PDE/README.md)** owns the Euclidean theory that this roadmap generalizes or builds on:
  the centred maximal function on `ℝⁿ` (§2.1), interpolation (§2.2), Calderón–Zygmund operators on
  `ℝⁿ` with the `L²` bound as a hypothesis, the Riesz transforms and the Mihlin–Hörmander theorem
  (§2.3), Gehring's lemma, `BMO(ℝⁿ)` with the John–Nirenberg inequality, the bound from `L^∞` to
  `BMO` and the Coifman–Rochberg–Weiss theorem (§2.4), and the Sobolev–Poincaré inequality on balls
  (§1.5). Layer 1 proves the maximal-function and Calderón–Zygmund statements of §2.1 and §2.3, §4.1
  the `BMO` and John–Nirenberg statements of §2.4, and §6.3 the vector-valued Fefferman–Stein
  inequality of §2.1, on spaces of homogeneous type; on `ℝⁿ` this roadmap consumes the Euclidean
  statements without reproving them. Its dyadic Littlewood–Paley theory (§7.1), with the
  vector-valued extension of its §2.3 behind it, is a discrete relative of the square functions of
  Layers 7 and 11 and of the pieces `Δ_j` of §8.3, which are built from the `ψ` of §8.2; neither
  consumes the other, and §2.3's Hilbert-space-valued kernels here are that extension on `X`. Its
  §7.3 owns Bony's paraproducts and their estimates; the paraproducts `Π_b` of Layer 8 here have a
  `BMO` symbol and serve the `T(1)` theorem.
- **[PseudodifferentialOperators](../PseudodifferentialOperators/README.md)** owns the
  almost-orthogonality lemma of Cotlar and Stein (§5.1), which §8.3 and §9.1 consume.
- **[HardyHilbertAndCarlemanInequalities](../HardyHilbertAndCarlemanInequalities/README.md)** owns
  Muckenhoupt's criterion for the weighted Hardy operator (§5.1). It is a two-weight condition for
  one positive operator, not the class `A_p` of Layer 5.
- **[NoncommutativeIntegration](../NoncommutativeIntegration/README.md)** owns weak `Lᵖ` and Lorentz
  gauges, martingale Hardy spaces and the `H¹`–`BMO` duality for finite traces. Its spaces are
  noncommutative or martingale spaces, and Lorentz spaces stay there.
- **[DispersiveHarmonicAnalysis](../DispersiveHarmonicAnalysis/README.md)** owns bilinear
  Calderón–Zygmund operators and the Coifman–Meyer theorem (§§2.1–2.2). The paraproducts of §8.2 are
  linear in `f` for a fixed symbol `b ∈ BMO`, and the `T(1)` theorem is not part of that roadmap.
- **[UnboundedOperators](../OperatorTheory/UnboundedOperators/README.md)** owns closed Hermitian
  forms and the Friedrichs extension (§4.7). §12.1 builds the operator of a non-Hermitian accretive
  form, which is not part of that roadmap.
- **[OneParameterSemigroups](../../Completed/OneParameterSemigroups/README.md)** owns contraction
  semigroups, dissipative operators and the Lumer–Phillips theorem (Part A). Layer 11 uses no
  semigroup theory; its maximal accretive operators are the negatives of the generators there.
- **[FiniteDifferenceStabilityAndMethodOfLines](../FiniteDifferenceStabilityAndMethodOfLines/README.md)**
  leaves von Neumann's inequality for rational functions of operators with nonpositive numerical
  range outside its scope. §11.3 owns von Neumann's inequality and proves that form of it, for
  bounded operators `A` with `Re⟨Au, u⟩ ≤ 0`.
- **[StiffStabilityDAEsAndGeometricIntegration](../StiffStabilityDAEsAndGeometricIntegration/README.md)**
  owns negative fractional powers of exponentially stable generators (§6.1), under hypotheses
  different from those of §11.1.
- **[YangMillsConnectionsAndCaloricGauge](../YangMillsConnectionsAndCaloricGauge/README.md)** owns
  the whole-space `Lᵖ` div–curl estimate and the interior regularity of the nonlinear div–curl
  system on balls (§4.3), and
  **GeometricWaveEquations** owns
  `L²`-based estimates for the Neumann problem and the div–curl system on balls of `ℝ³` (§11.1).
  Layer 10 is about products of such fields in `H¹`, not about solving the systems.
- **[SchattenClassesAndSchurMultipliers](../SchattenClassesAndSchurMultipliers/README.md)** owns
  operator-valued and matrix `BMO` (Layer 10), and **[BanachAlgebras](../BanachAlgebras/README.md)**
  owns the holomorphic functional calculus of bounded elements (Layer 2). Layer 11 is for unbounded
  sectorial operators.
- **FunctionSpacesOnDomainsAndBoundaries** states a Whitney decomposition in its §6.1, with closed
  cubes, `diam Q_j ≤ dist(Q_j, ℝⁿ ∖ O) ≤ 4 diam Q_j` and `(1 + ε₀)Q_j`, `0 < ε₀ < 1/4`. §3.1 owns
  it: its closed cubes have `2 diam Q_j ≤ dist(Q_j, ℝⁿ ∖ O) ≤ 6 diam Q_j` and `ε₀ = 1/8`, and §6.1
  there can cite it. With `ω = e^{−iπ/4}`, `ϑ(s) = e^{√2}(πs)^{−1} Im exp(−√2ω(s − 1)^{1/4})`, and
  Stein's `ψ` of its §6.2 is `ϑ` with `ω` and `e` in place of `√2ω` and `e^{√2}`.
- **Prior formalization.** The [Carleson project](https://github.com/fpvandoorn/carleson)
  (van Doorn–Thiele) formalizes doubling metric measure spaces, maximal functions, dyadic grids and
  Calderón–Zygmund theory on them, for the Carleson–Hunt theorem; PDE's references cite it.
  Layer 1 is developed independently and consumes nothing from it.
- Not part of this roadmap: quasi-metric spaces of homogeneous type; spaces with non-doubling
  measures; `Hᵖ` for `p < 1`, Triebel–Lizorkin and Besov spaces; Lorentz spaces; sharp constants in
  the inequalities of Layers 1–6 and sharp weighted bounds such as the `A₂` theorem; the
  para-accretive and local `T(b)` theorems in their general forms; analytic capacity; Wente's
  inequality on bounded domains and its sharp constants; harmonic measure; layer potentials as
  operators on the boundary of a domain, their jump relations and invertibility, of which §9.4
  proves only the `L²` bounds of the kernels on Lipschitz graphs, in parameter coordinates; boundary
  value problems on Lipschitz domains; Kato's problem on domains, for higher-order operators and for
  systems; and the pointwise convergence of Fourier series.

## Exact supplier contracts

### From Mathlib

At the revision `1b1ccf4` pinned by the content repository's `lake-manifest.json`:

- `IsUnifLocDoublingMeasure` (`Mathlib/MeasureTheory/Measure/Doubling.lean`) and
  `IsUnifLocDoublingMeasure.ae_tendsto_average`
  (`Mathlib/MeasureTheory/Covering/DensityTheorem.lean`): the only doubling notion at this revision,
  and Lebesgue's differentiation theorem for it, used in §1.1 and §1.4. It needs a second countable
  space, which §1.1 provides.
- `MeasureTheory.lintegral_rpow_eq_lintegral_meas_lt_mul`
  (`Mathlib/Analysis/SpecialFunctions/Pow/Integral.lean`): the layer-cake formula, used in §1.2.
- `MeasureTheory.IsLocallyFiniteMeasure` (`Mathlib/MeasureTheory/Measure/Typeclasses/Finite.lean`)
  and `MeasureTheory.Measure.IsOpenPosMeasure` (`Mathlib/MeasureTheory/Measure/OpenPos.lean`): with
  doubling, they make every ball of positive finite measure; used throughout.
- `Vitali.exists_disjoint_subfamily_covering_enlargement`
  (`Mathlib/MeasureTheory/Covering/Vitali.lean`): the Vitali covering lemma, used in §1.2, §5.1 and
  §7.1.
- `MeasureTheory.Lp`, `MeasureTheory.eLpNorm`,
  `MeasureTheory.eLpNorm_le_eLpNorm_mul_rpow_measure_univ`
  (`Mathlib/MeasureTheory/Function/LpSeminorm/CompareExp.lean`) and `MeasureTheory.TendstoInMeasure`
  (`Mathlib/MeasureTheory/Function/ConvergenceInMeasure.lean`): Lebesgue spaces, Hölder's inequality
  on finite measure and convergence in measure, used in Layer 2.
- `MeasureTheory.lintegral_liminf_le` (`Mathlib/MeasureTheory/Integral/Lebesgue/Add.lean`): Fatou's
  lemma, used in §3.3.
- `SchwartzMap` (`Mathlib/Analysis/Distribution/SchwartzSpace/Basic.lean`), the Fourier transform
  `𝓕` with `Real.fourier_eq` (`Mathlib/Analysis/Fourier/FourierTransform.lean`) and
  `MeasureTheory.Lp.fourierTransformₗᵢ` (`Mathlib/Analysis/Fourier/LpSpace.lean`): Schwartz
  functions, the Fourier transform and Plancherel's theorem, used in Layers 3, 7 and 8 and in §10.3
  and §12.3.
- `InnerProductSpace.HarmonicOnNhd` (`Mathlib/Analysis/InnerProductSpace/Harmonic/Basic.lean`):
  harmonic functions, for the Poisson extension in §3.2.
- `InnerProductSpace.toDual` (`Mathlib/Analysis/InnerProductSpace/Dual.lean`) and
  `exists_extension_norm_eq` (`Mathlib/Analysis/Normed/Module/HahnBanach.lean`): the Riesz
  representation in Hilbert spaces and the Hahn–Banach theorem, used in §4.2.
- `Complex.integral_boundary_rect_eq_zero_of_differentiableOn`
  (`Mathlib/Analysis/Complex/CauchyIntegral.lean`) and `norm_cauchyPowerSeries_le`
  (`Mathlib/MeasureTheory/Integral/CircleIntegral.lean`): Cauchy's theorem on rectangles and
  Cauchy's estimate, used in §9.3.
- `Measure.toSphere` and `Measure.measurePreserving_homeomorphUnitSphereProd`
  (`Mathlib/MeasureTheory/Constructions/HaarToSphere.lean`): polar coordinates, used in §9.4.
- `ContDiffBump` (`Mathlib/Analysis/Calculus/BumpFunction/Basic.lean`): bump functions, for
  mollifiers, partitions of unity and cutoffs, used in §3.1, Layer 10 and §13.1.
- `Matrix.det_succ_row_zero` (`Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean`) and
  `MeasureTheory.eLpNorm_le_eLpNorm_fderiv_of_eq`
  (`Mathlib/Analysis/FunctionalSpaces/SobolevInequality.lean`): the Laplace expansion and the
  Gagliardo–Nirenberg–Sobolev inequality, used in Layer 10.
- `IsCoercive` (`Mathlib/Analysis/Normed/Operator/NormedSpace.lean`) and
  `IsCoercive.continuousLinearEquivOfBilin` (`Mathlib/Analysis/InnerProductSpace/LaxMilgram.lean`):
  the Lax–Milgram theorem on real Hilbert spaces, used through the realification in §12.1.
- `LipschitzWith` (`Mathlib/Topology/EMetricSpace/Lipschitz.lean`): Lipschitz functions, for the
  exponential weights of §12.1.
- `LinearPMap` (`Mathlib/LinearAlgebra/LinearPMap.lean`), `LinearPMap.adjoint`
  (`Mathlib/Analysis/InnerProductSpace/LinearPMap.lean`): unbounded operators and their adjoints,
  used in Layers 11 and 12.
- `geom_series_eq_inverse` (`Mathlib/Analysis/SpecificLimits/Normed.lean`): the Neumann series, used
  in §11.3.
- Mathlib has no doubling measures beyond `IsUnifLocDoublingMeasure`, no Hardy spaces, `BMO`,
  Muckenhoupt weights, Carleson measures or tent spaces, no representation of the dual of `L¹`, and
  no functional calculus for unbounded sectorial operators.

### From Tau Ceti

At the revision `2fd255d` pinned by the content repository's `lake-manifest.json` (file paths under
`TauCeti/`):

- `TauCeti.maximalFunction` (`MeasureTheory/Integral/MaximalFunction.lean`): the centred maximal
  function `M_c`, defined on every metric measure space; its bounds there are for Haar measures and
  are PDE §2.1's. Layer 1 uses the definition on `X` and proves its own bounds.
- `TauCeti.lintegral_rpow_le_of_mul_meas_lt_le_of_le_eLpNormEssSup`
  (`MeasureTheory/Integral/Marcinkiewicz/Basic.lean`): the Marcinkiewicz interpolation engine for a
  sublinear operator between a weak type `(1, 1)` and an `L^∞` bound, used in §1.2.
- `TauCeti.lintegral_rpow_le_of_rpow_mul_meas_lt_le`
  (`MeasureTheory/Integral/Marcinkiewicz/General.lean`): the engine for a sublinear operator between
  weak types `(p₀, p₀)` and `(p₁, p₁)`, used in §1.4 with `p₀ = 1` and `p₁ = 2`.
- `TauCeti.lintegral_rpow_le_of_mul_meas_ofReal_lt_le`
  (`MeasureTheory/Integral/Marcinkiewicz/Basic.lean`): the diagonal form, from
  `t ν({u > t}) ≤ A ∫_{f > ct} f dμ` for all `t > 0` to `∫ u^p dν ≤ C ∫ f^p dμ`; applied to `p₀`-th
  powers it interpolates between a weak type `(p₀, p₀)` bound and an `L^∞` bound, used in §4.3 with
  `p₀ = p₁′` and in §5.2 with `p₀ = p − δ` for the measure `w dμ`.
- `TauCeti.dyadicCube` (`MeasureTheory/Measure/Lebesgue/DyadicCube.lean`): the standard dyadic cubes
  of `ℝⁿ`, the Euclidean case of §1.3, used in §3.1, §9.1, §12.3, §13.2 and §13.3.
- `MeasureTheory.Lp.dualOneEquiv` (`MeasureTheory/Function/L1Space/Dual.lean`): the isometric
  equivalence `L^∞(μ) ≃ L¹(μ)*` of a finite measure, used in §4.2.
- `TauCeti.W1p` (`Analysis/Sobolev/W1p/Basic.lean`) and
  `TauCeti.W1p.eLpNorm_value_sub_setAverage_le_of_convex`
  (`Analysis/Sobolev/Poincare/Wirtinger/W1p.lean`): the real Sobolev space `W^{1,p}(Ω)` and the
  Poincaré–Wirtinger inequality on bounded convex open sets, used in §12.1 and §12.3.
- `TauCeti.wkp0Submodule_top_eq_top` (`Analysis/Sobolev/Wkp/Density.lean`):
  `W^{k,p}_0(ℝⁿ) = W^{k,p}(ℝⁿ)` for the real spaces `TauCeti.Wkp`, `1 ≤ p < ∞`, used in §12.1.
- `TauCeti.SubharmonicOn` and `TauCeti.SubharmonicOn.le_of_le_frontier`
  (`Analysis/InnerProductSpace/Harmonic/Subharmonic.lean`): continuous subharmonic functions, by the
  local sub-mean-value inequality, and their comparison principle with harmonic functions on bounded
  open sets, used in §3.2.
- `TauCeti.halfSpacePoissonKernel` (`Analysis/PDE/GreenFunction/HalfSpace.lean`), the `P_t` of the
  Conventions; `TauCeti.integral_halfSpacePoissonKernel`, `TauCeti.halfSpacePoissonIntegral`,
  `TauCeti.harmonicOnNhd_halfSpacePoissonIntegral`, `TauCeti.halfSpacePoissonIntegral_nonneg` and
  `TauCeti.tendsto_halfSpacePoissonIntegral` (`Analysis/PDE/PoissonIntegral/HalfSpace.lean`): its
  mass one and the Poisson integral of bounded data, used in the Conventions and §3.2.
- `IsCoercive.solutionOfFunctional` (`Analysis/InnerProductSpace/LaxMilgram.lean`): the Lax–Milgram
  solution map, used in §12.1.

### From TauCetiRoadmap.PDE

`Suggested.lean` imports `TauCetiRoadmap.PDE.Suggested` for
`TauCetiRoadmap.PDE.CalderonZygmundOperator`.

- §1.5 (A5): the Sobolev–Poincaré inequality on balls, consumed in §10.1.
- §2.1 (B8): the maximal function on `ℝⁿ` and its strong type bound, consumed in §3.1, §3.2, §7.1,
  §8.2, §10.1 and §12.3.
- §2.3 (B10): Calderón–Zygmund operators on `ℝⁿ` (`CalderonZygmundOperator`, with
  `CalderonZygmundOperator.eLpNorm_le`), the Riesz transforms and the Mihlin–Hörmander theorem,
  consumed in §1.4, §3.2, §3.3, §8.3 and §10.3.
- §2.4 (B11): `BMO(ℝⁿ)`, the John–Nirenberg inequality and the bound of Calderón–Zygmund operators
  from `L^∞` to `BMO`, consumed in §4.2 and §7.2.

### From TauCetiRoadmap.PseudodifferentialOperators

- §5.1 (P5): the almost-orthogonality lemma of Cotlar and Stein, which that section supplies,
  consumed in §8.3 and §9.1.

## References

- J. Álvarez, C. Pérez, *Estimates with `A∞` weights for various singular integral operators*, Boll.
  Un. Mat. Ital. A (7) 8 (1994), 123–133 (§6.1).
- P. Auscher, S. Hofmann, M. Lacey, A. McIntosh, Ph. Tchamitchian, *The solution of the Kato square
  root problem for second order elliptic operators on `ℝⁿ`*, Ann. of Math. (2) 156 (2002), 633–654
  (Layers 12 and 13).
- P. Auscher, Ph. Tchamitchian, *Square root problem for divergence operators and related topics*,
  Astérisque 249 (1998) (Layer 12).
- M. Bownik, *Boundedness of operators on Hardy spaces via atomic decompositions*, Proc. Amer. Math.
  Soc. 133 (2005), 3535–3542 (§2.3, §3.3).
- A. P. Calderón, *Cauchy integrals on Lipschitz curves and related operators*, Proc. Nat. Acad.
  Sci. U.S.A. 74 (1977), 1324–1327 (§9.3).
- L. Carleson, *Interpolations by bounded analytic functions and the corona problem*, Ann. of Math.
  (2) 76 (1962), 547–559 (§7.1).
- M. Christ, *A `T(b)` theorem with remarks on analytic capacity and the Cauchy integral*, Colloq.
  Math. 60/61 (1990), 601–628 (§1.3, §9.1).
- R. R. Coifman, C. Fefferman, *Weighted norm inequalities for maximal functions and singular
  integrals*, Studia Math. 51 (1974), 241–250 (§6.2).
- R. R. Coifman, P.-L. Lions, Y. Meyer, S. Semmes, *Compensated compactness and Hardy spaces*, J.
  Math. Pures Appl. (9) 72 (1993), 247–286 (Layer 10).
- R. R. Coifman, A. McIntosh, Y. Meyer, *L'intégrale de Cauchy définit un opérateur borné sur `L²`
  pour les courbes lipschitziennes*, Ann. of Math. (2) 116 (1982), 361–387 (§9.2, §9.3, §12.3).
- R. R. Coifman, Y. Meyer, E. M. Stein, *Some new function spaces and their applications to harmonic
  analysis*, J. Funct. Anal. 62 (1985), 304–335 (§7.3).
- R. R. Coifman, R. Rochberg, *Another characterization of `BMO`*, Proc. Amer. Math. Soc. 79 (1980),
  249–254 (§5.3).
- R. R. Coifman, G. Weiss, *Analyse harmonique non-commutative sur certains espaces homogènes*,
  Lecture Notes in Mathematics 242, Springer, 1971: Chapter III (§1.4).
- R. R. Coifman, G. Weiss, *Extensions of Hardy spaces and their use in analysis*, Bull. Amer. Math.
  Soc. 83 (1977), 569–645 (Layer 2, §4.2).
- D. Cruz-Uribe, J. M. Martell, C. Pérez, *Weights, Extrapolation and the Theory of Rubio de
  Francia*, Operator Theory: Advances and Applications 215, Birkhäuser, 2011 (§6.3).
- G. David, J.-L. Journé, *A boundedness criterion for generalized Calderón–Zygmund operators*, Ann.
  of Math. (2) 120 (1984), 371–397 (Layer 8).
- G. David, J.-L. Journé, S. Semmes, *Opérateurs de Calderón–Zygmund, fonctions para-accrétives et
  interpolation*, Rev. Mat. Iberoamericana 1 (1985), no. 4, 1–56 (§9.1).
- C. Fefferman, *Characterizations of bounded mean oscillation*, Bull. Amer. Math. Soc. 77 (1971),
  587–588 (§4.2).
- C. Fefferman, E. M. Stein, *`Hᵖ` spaces of several variables*, Acta Math. 129 (1972), 137–193
  (Layer 3, §4.2, §4.3, §7.2).
- T. Hytönen, A. Kairema, *Systems of dyadic cubes in a doubling metric space*, Colloq. Math. 126
  (2012), 1–33 (§1.3).
- P. W. Jones, *Factorization of `A_p` weights*, Ann. of Math. (2) 111 (1980), 511–530 (§6.3).
- T. Kato, *Fractional powers of dissipative operators*, J. Math. Soc. Japan 13 (1961), 246–274
  (§11.3).
- T. Kato, *Perturbation Theory for Linear Operators*, Grundlehren der mathematischen Wissenschaften
  132, Springer, 1966: Chapter VI (§12.1).
- A. McIntosh, *Operators which have an `H∞` functional calculus*, in: Miniconference on Operator
  Theory and Partial Differential Equations (North Ryde, 1986), Proc. Centre Math. Anal. Austral.
  Nat. Univ. 14, 1986, 210–231 (§11.1, §11.2).
- A. McIntosh, Y. Meyer, *Algèbres d'opérateurs définis par des intégrales singulières*, C. R. Acad.
  Sci. Paris Sér. I Math. 301 (1985), 395–397 (§9.1).
- S. Meda, P. Sjögren, M. Vallarino, *On the `H¹`–`L¹` boundedness of operators*, Proc. Amer. Math.
  Soc. 136 (2008), 2921–2931 (§2.3, §3.3).
- B. Muckenhoupt, *Weighted norm inequalities for the Hardy maximal function*, Trans. Amer. Math.
  Soc. 165 (1972), 207–226 (§5.2).
- J. L. Rubio de Francia, *Factorization theory and `A_p` weights*, Amer. J. Math. 106 (1984),
  533–547 (§6.3).
- E. M. Stein, *Harmonic Analysis: Real-Variable Methods, Orthogonality, and Oscillatory Integrals*,
  Princeton Mathematical Series 43, Princeton University Press, 1993: Chapters I and III (§1.4,
  §3.1).
- E. M. Stein, G. Weiss, *On the theory of harmonic functions of several variables. I. The theory of
  `Hᵖ`-spaces*, Acta Math. 103 (1960), 25–62 (§3.2).
- J. von Neumann, *Eine Spektraltheorie für allgemeine Operatoren eines unitären Raumes*, Math.
  Nachr. 4 (1951), 258–281 (§11.3).
- H. C. Wente, *An existence theorem for surfaces of constant mean curvature*, J. Math. Anal. Appl.
  26 (1969), 318–344 (§10.3).
