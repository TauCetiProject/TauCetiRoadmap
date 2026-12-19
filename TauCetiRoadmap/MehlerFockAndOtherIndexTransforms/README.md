# Roadmap: Integral Transforms: The Mehler–Fock Transform and Other Index Transforms

**Summary.** This roadmap develops the Mehler–Fock transform `𝓜f(τ) = ∫₁^∞ P_{−1/2+iτ}(x) f(x) dx`,
the index transform whose kernel is the conical function: a Legendre function of complex degree
`−1/2 + iτ`, integrated against `f` in its argument and inverted by an integral over `τ` with the
weight `τ tanh(πτ)`. For the kernel it proves Mehler's cosine integral at every complex degree and
every complex order `−μ` with `Re μ > −1/2`, Mehler's sine integral, the Abel pair and the cosine
inversion of Mehler's integral. For the transform it proves absolute convergence under
`∫₁^∞ P_{−1/2}(x) |f(x)| dx < ∞`, the factorization through the Abel integral of order `1/2` and the
Fourier cosine transform, and the classical pairs: the exponential, the Stieltjes kernel `(x + t)⁻¹`
and the expansion of `(x + cos β)^{−1/2}`. It proves the Mehler–Fock theorem, pointwise inversion at
points of bounded variation, inversion when the transform is integrable, and the agreement of the
unitary `L²` transform with `𝓜` on `L¹(P_{−1/2} dx)` with its truncated inverse. It then treats the
generalized transform with the associated Legendre function of order `μ` as kernel: its
factorization through a fractional integral of order `1/2 − μ`, an exponential pair, and its
inversion. It ends with two bridges: the Mehler–Fock transform as a composition of the Hankel and
Kontorovich–Lebedev transforms, through an index integral of a product of Bessel functions, and the
Olevskii transform as a Jacobi transform.

The roadmap is a synthesis of several sources: Lebedev for the Mehler–Fock theorem; Sneddon for
Mehler's integrals, Fock's operational rules and the pairs; Yakubovich for the composition with
the Kontorovich–Lebedev transform, the generalized transform and inversion under integrability;
Yakubovich–Luchko for the Olevskii transform; the DLMF for the generalized transform and its
weight. The nearest roadmaps are SpecialFunctionsLegendre, which owns the conical functions;
SpecialFunctionsSU11MatrixElements, which owns the transform on smooth and continuous compactly
supported functions, its unitary (in the group variable and in the variable `x`) and its integer
orders; SpecialFunctionsRankOneSymmetricSpaces, which owns the Jacobi
transform that contains the transforms of real order and the Olevskii transform;
KontorovichLebedevTransform, whose kernel and transform enter the bridge; and
FourierCosineSineAndHankelTransforms, whose cosine inversion and Hankel transform carry the
factorizations and the bridge.

## How to read the build

Layer 1 is the kernel on `(1, ∞)`: Mehler's integrals (1.1), and the Abel pair with the cosine
inversion of Mehler's integral (1.2). Layer 2 is the transform: convergence and the factorization
(2.1), and the classical pairs (2.2). Layer 3 is inversion: the Mehler–Fock theorem (3.1),
inversion under integrability of the transform (3.2) and the `L²` theory (3.3). Layer 4 is the
generalized transform of order `μ`: definition, factorization and a pair (4.1), and inversion
(4.2). Layer 5 is the bridge to the Kontorovich–Lebedev transform (5.1). Layer 6 is the bridge from
the Olevskii transform to the Jacobi transform (6.1).

The layers are in build order: each layer needs only earlier layers and the suppliers.

## Conventions

- **Legendre functions.** `associatedLegendreP ν μ z` is SpecialFunctionsLegendre's `P^μ_ν(z)`
  (DLMF 14.3.6), copied verbatim from its §1.1 together with the regularized Gauss function `𝐅` it
  is built on (`regularizedGaussHypergeometric`, with `eulerIntegral` and `IsEulerContinuation`,
  owned by SpecialFunctionsHypergeometric).
- **Conical function.** `conicalP τ x = P_{−1/2+iτ}(x)`, the case `ν = −1/2 + iτ`, `μ = 0`. At
  order `0` the definition is `𝐅(ν + 1, −ν; 1; (1 − x)/2)` for every real `x > −1`, so on `(−1, 1)`
  it is the Ferrers function `𝖯_{−1/2+iτ}(x)` of the same section; it is real and even in `τ` for
  real `τ` and `x > −1` (SpecialFunctionsLegendre §1.2: conjugation, reality on `(1, ∞)` and the
  degree symmetry `P_{−ν−1} = P_ν`; on `(−1, 1)` also §11.2). It is `ℂ`-valued in Lean so that it
  multiplies `ℂ`-valued data without coercions.
- **Transforms.** `mehlerFock f τ = ∫₁^∞ P_{−1/2+iτ}(x) f(x) dx` and
  `generalizedMehlerFock μ g τ = ∫₁^∞ P^μ_{−1/2+iτ}(x) g(x) dx`, for `f, g : ℝ → ℂ`. They are
  Bochner integrals, `0` where the integrand is not integrable, so every statement carries a
  hypothesis that makes them converge. Sneddon (7-6-1), p. 390, and Lebedev (8.9.3), p. 221, write
  the transform in the variable `x = cosh α`, with the measure `sinh α dα`; Sneddon (7-6-16),
  p. 391, uses the variable `x` as here. Yakubovich (3.1), p. 75, writes
  `(π/2) ∫₀^∞ P_{−1/2+iτ/2}(2y² + 1) f(y) dy`; it is converted in 5.1.
- **Weights.** `mehlerFockWeight` is the measure `τ tanh(πτ) dτ` on `(0, ∞)`, and
  `generalizedMehlerFockWeight μ τ = π⁻¹ τ sinh(πτ) Γ(1/2 − μ + iτ) Γ(1/2 − μ − iτ)` is the weight
  of DLMF 14.20.11. At `μ = 0` the latter is `τ tanh(πτ)`, by the reflection formula
  `Complex.Gamma_mul_Gamma_one_sub`.
- **Kernels of other roadmaps.** `besselKIndex τ x = K_{iτ}(x)` and `kontorovichLebedev` are
  copied verbatim from KontorovichLebedevTransform §§1.1 and 2.1, `hankelTransform ν φ R`, the
  integral `∫₀^∞ φ(r) J_ν(Rr) r dr`, from FourierCosineSineAndHankelTransforms §2.1 (its owner is
  SpecialFunctionsMotionGroupsBessel §5.2), and `weylIntegral α f x`, the
  integral `Γ(α)⁻¹ ∫₀^∞ t^{α−1} f(x + t) dt`, from FractionalIntegralsAndAbelIntegralEquations §4.1,
  specialized to `ℂ`-valued functions. `J_ν` is Mathlib's `Complex.besselJ`, and `K_{iτ}` rests on
  Tau Ceti's `Complex.positiveAxisBesselK`.
- **Powers.** Powers of positive reals with complex exponents are principal; `(x² − 1)^{μ/2}` for
  `x > 1` is `((x ^ 2 - 1 : ℝ) : ℂ) ^ (μ / 2)`.

## Layer 1: the conical function on `(1, ∞)`

### 1.1 Mehler's integrals

- **Mehler's integral of order `μ`** (`associatedLegendreP_cosh_eq_integral_cosh`): for complex
  `ν`, `Re μ > −1/2` and `a > 0`,
  `P^{−μ}_ν(cosh a) = (2/π)^{1/2} (sinh a)^{−μ} Γ(μ + 1/2)⁻¹ I(a)` with
  `I(a) = ∫₀^a cosh((ν + 1/2)t) (cosh a − cosh t)^{μ−1/2} dt`
  (Sneddon (7-4-1), p. 381, for `μ = m ∈ ℕ` and `ν = −1/2 + iτ`, and (7-4-3), p. 381, for `m = 0`;
  the general case is an adaptation with the route below).
- **Mehler's sine integral** (`conicalP_cosh_eq_integral_sin`): for real `τ ≠ 0` and `a > 0` the
  integral below converges absolutely and
  `P_{−1/2+iτ}(cosh a) = (√2/π) coth(πτ) ∫_a^∞ sin(τt) (cosh t − cosh a)^{−1/2} dt`
  (Sneddon (7-4-4), p. 381).
- **The bound** (prose): for `Re μ < 1/2`, real `τ` and `x > 1`,
  `|P^μ_{−1/2+iτ}(x)| ≤ Γ(1/2 − Re μ) |Γ(1/2 − μ)|⁻¹ P^{Re μ}_{−1/2}(x)`; in particular
  `|P_{−1/2+iτ}(x)| ≤ P_{−1/2}(x) ≤ 1`. It is the first bullet at order `−μ`, with
  `|cosh(iτt)| ≤ 1` and `|w^{−μ−1/2}| = w^{−Re μ−1/2}`; at `μ = 0` it is also the bound of
  SpecialFunctionsRankOneSymmetricSpaces §0.4 read through its §0.5.
- **The Jacobi form** (prose): for real `α > −1` (so that `Γ(α + 1) ≠ 0`), complex `λ` and real
  `t > 0`, `φ^{(α,−1/2)}_λ(t) = 2^α Γ(α + 1) (sinh t)^{−α} P^{−α}_{−1/2+iλ}(cosh t)`, where `φ` is
  the Jacobi function of SpecialFunctionsRankOneSymmetricSpaces §0.1.

*Proof route.* The Jacobi form: by definition
`P^{−α}_ν(cosh t) = tanh^α(t/2) 𝐅(ν + 1, −ν; α + 1; −sinh²(t/2))`, and
`φ^{(α,−1/2)}_λ(t) = F((α + 1/2 + iλ)/2, (α + 1/2 − iλ)/2; α + 1; −sinh² t)`. The quadratic
transformation `F(a, b; a + b + 1/2; 4z(1 − z)) = F(2a, 2b; a + b + 1/2; z)` at `z = −sinh²(t/2)`
(SpecialFunctionsHypergeometric §7.1) and Euler's transformation
`F(a, b; c; z) = (1 − z)^{c−a−b} F(c − a, c − b; c; z)` (DLMF 15.8.1, its §5.1) turn the second into
`cosh^{−2α}(t/2) F(1/2 − iλ, 1/2 + iλ; α + 1; −sinh²(t/2))`, which is the first with `ν = −1/2 − iλ`
(and `P_ν = P_{−ν−1}`), `2 sinh(t/2) cosh(t/2) = sinh t`. Mehler's integral: for real `μ > −1/2` and
`ν = −1/2 + iλ` with complex `λ`, that is for every complex `ν`, it is the kernel form of the Abel
transform at `β = −1/2` in SpecialFunctionsRankOneSymmetricSpaces §1.3, which holds for complex `λ`:
`φ^{(μ,−1/2)}_λ(a) = ∫_{−a}^{a} e^{iλs} k_a(s) ds` with
`k_a(s) = (C/2)(sinh a)^{−2μ}(cosh a − cosh s)^{μ−1/2}` and
`C = 2^{μ+1/2} Γ(μ + 1)/(√π Γ(μ + 1/2))`, rewritten by the Jacobi form. Both sides are holomorphic
in `μ` on `Re μ > −1/2` (the left side through the entire dependence of `𝐅` on its parameters,
SpecialFunctionsHypergeometric §1.4; the right side because the singularity
`(cosh a − cosh t)^{μ−1/2}` is integrable there, locally uniformly in `μ`), so the identity theorem
extends the identity from real `μ` to `Re μ > −1/2`. The owned content of the first bullet is this
extension to complex order, in the Legendre normalization. The sine integral: by the connection
formula DLMF 14.20.6 (SpecialFunctionsLegendre §11.2),
`P_{−1/2+iτ}(x) = (i coth(πτ)/π)(Q_{−1/2+iτ}(x) − Q_{−1/2−iτ}(x))` for `x > 1`, `τ ≠ 0`. DLMF
14.12.6 at `μ = 0`, in the form `Q_{s−1}(x) = ∫₀^∞ (x + (x² − 1)^{1/2} cosh u)^{−s} du` for
`Re s > 0` written out in SpecialFunctionsLegendre §8.3, and the substitution
`e^θ = cosh a + sinh a cosh u` (for which `sinh² a sinh² u = 2e^θ(cosh θ − cosh a)`) give
`Q_ν(cosh a) = ∫_a^∞ e^{−(ν+1/2)θ} (2(cosh θ − cosh a))^{−1/2} dθ` for `Re ν > −1`; at
`ν = −1/2 ± iτ` the difference of the two exponentials is `−2i sin(τθ)`. Absolute convergence: the
integrand is `O((t − a)^{−1/2})` at `a` and `O(e^{−t/2})` at infinity.

The Jacobi form differs from SpecialFunctionsLegendre §11.3 (DLMF 14.3.23, the Legendre function
as the Jacobi function with `(α, β) = (−μ, μ)` at half the argument), and Mehler's integral of
order `μ` on `(1, ∞)` is the counterpart of the Mehler–Dirichlet integral DLMF 14.12.1 of
SpecialFunctionsLegendre §8.2 for the Ferrers function on `(−1, 1)`; both stay with that roadmap.

*Needs:* SpecialFunctionsLegendre §§1.1–1.2, 8.3, 11.2; SpecialFunctionsRankOneSymmetricSpaces
§§0.1, 1.3; SpecialFunctionsHypergeometric §§1.4, 5.1, 7.1.

**Checks.**
- `conicalP`: `P_{−1/2+0.8i}(cosh 0.9) = 0.83316 90033`, the value of
  SpecialFunctionsSU11MatrixElements §1.3.
- `conicalP`: `P_{−1/2+i}(3) = 0.31549 98782` and `P_{−1/2}(3) = 0.83462 68417`, so the bound
  holds there.
- `conicalP`, negative control (the degree): `P_{i}(3) = 0.32669 30066 + 0.45631 90978 i` is
  neither real nor the conical value.
- `conicalP` at `x = 1`: `P_{−1/2+iτ}(1) = 1` for every `τ` (`𝐅(a, b; 1; 0) = 1`).
- Mehler's integral at `(ν, μ, a) = (0.3 + 0.7i, 0.2 − 0.1i, 1.1)`: both sides are
  `0.88168 37561 + 0.28625 18143 i`; at `(1.4, 0.6, 0.8)` both are `0.85752 19538`.
- Negative control (`cosh` against `cos`): with `cos((ν + 1/2)t)` the right side at
  `(1.4, 0.6, 0.8)` is `0.41328 21429`.
- The sine integral at `(τ, a) = (0.8, 0.9)`: `0.83316 90033`; at `(0.3, 0.4)`: `0.98653 54755`.
- Negative control (`coth` against `tanh`): with `tanh(πτ)` the right side at `(0.3, 0.4)` is
  `0.53492 31989`.
- The Jacobi form at `(α, λ, t) = (1.3, 0.7, 0.9)`: both sides are `0.72542 71660`; at
  `(2, 0.6 − 0.2i, 0.5)`: `0.87311 97917 + 0.00440 12317 i`.
- Negative control (the factor `2^α`): without it the right side at `(1.3, 0.7, 0.9)` is
  `0.29461 49770`.
- The bound at `μ = 0`: on the grid `τ ∈ {0, 0.1, …, 5.9}`, `x ∈ {1.0001, 1.5, 3, 10, 100, 1000}`
  the largest ratio `|P_{−1/2+iτ}(x)|/P_{−1/2}(x)` is `1`, attained at `τ = 0`.

### 1.2 The Abel pair and the cosine inversion of Mehler's integral

- **The Abel pair** (`integral_conicalP_div_sqrt_cosh_sub`): for real `τ ≠ 0` and `t > 0`,
  `∫₁^{cosh t} P_{−1/2+iτ}(x) (cosh t − x)^{−1/2} dx = √2 sin(tτ)/τ` (Sneddon (7-6-3), p. 390, in
  the variable `x = cosh α`).
- **Cosine inversion of Mehler's integral** (`tendsto_integral_conicalP_cosh_mul_cos`): for `a > 0`
  and `0 ≤ t ≠ a`, `∫₀^T P_{−1/2+iτ}(cosh a) cos(τt) dτ` tends, as `T → ∞`, to
  `(2(cosh a − cosh t))^{−1/2}` for `t < a` and to `0` for `t > a` (Sneddon (7-4-5), p. 381).

*Proof route.* The Abel pair: insert Mehler's integral (1.1, `μ = 0`) and exchange the order on
the triangle `0 < s < u < t` (in `x = cosh u`); the inner integral
`∫_s^t sinh u ((cosh t − cosh u)(cosh u − cosh s))^{−1/2} du = π` is a Beta integral, and
`(√2/π) π ∫₀^t cos(τs) ds = √2 sin(tτ)/τ`. Absolute convergence holds since both singular factors
have exponent `−1/2`. The cosine inversion: Mehler's integral says that `τ ↦ P_{−1/2+iτ}(cosh a)`
is the cosine transform of `h(s) = (√2/π)(cosh a − cosh s)^{−1/2}` on `[0, a)`, extended by `0`;
`h` is integrable, and monotone on `[0, a)` and zero beyond `a`, so it has bounded variation near
every `t ≠ a`. Cosine inversion (FourierCosineSineAndHankelTransforms §1.2, with `τ = 2πξ`) gives
the limit `(π/2) h(t)` for `t > 0`. At `t = 0`, which that section excludes, apply pointwise Fourier
inversion (FourierTransformPositivityInversionAndClassicalPairs §1.3) to the even extension of `h`,
which is continuous and of bounded variation near `0`.

*Needs:* 1.1; FourierCosineSineAndHankelTransforms §§1.1–1.2;
FourierTransformPositivityInversionAndClassicalPairs §1.3.

**Checks.**
- The Abel pair at `(τ, t) = (0.8, 1.1)`: both sides are `1.36248 67195`; at `(2.3, 0.6)`:
  `0.60371 76430`.
- The cosine inversion at `a = 1.2`: `0.78535 64545` at `t = 0`, `0.85558 90920` at `t = 0.5`,
  and `0` at `t = 2`, by oscillatory quadrature and by the formula.
- Negative control (the factor `2`): without it the value at `(a, t) = (1.2, 0)` would be
  `1.11066 17492`.

## Layer 2: the transform and its pairs

### 2.1 Convergence and factorization

- **Definition** (`mehlerFock`): as in the Conventions.
- **Absolute convergence, the bound and continuity** (`integrableOn_mehlerFock_integrand`): if `f`
  is measurable on `(1, ∞)` and `∫₁^∞ P_{−1/2}(x) |f(x)| dx < ∞`, then for every real `τ` the
  integrand of `𝓜f(τ)` is integrable, `|𝓜f(τ)| ≤ ∫₁^∞ P_{−1/2}(x) |f(x)| dx`, and `𝓜f` is
  continuous.
- **Factorization through the Abel integral** (`mehlerFock_eq_integral_cos_weylIntegral`): under
  the same hypothesis, `t ↦ I^{1/2}_- f(cosh t)` is integrable on `(0, ∞)` and
  `𝓜f(τ) = (2/π)^{1/2} ∫₀^∞ cos(τt) I^{1/2}_- f(cosh t) dt`, where
  `I^{1/2}_- f(c) = π^{−1/2} ∫_c^∞ f(x) (x − c)^{−1/2} dx` (Sneddon (7-6-20), p. 392, in Fock's
  operational notation).
- **The group form** (consumed, SpecialFunctionsSU11MatrixElements §5.2, its fourth bullet):
  `𝓜f(τ)` is the Mehler–Fock transform of that section applied to `t ↦ f(cosh t)`, at `ρ = τ`,
  by the substitution `x = cosh t` and the identification of the matrix element `𝔓^{−1/2+iτ}_{00}`
  with the conical function (SpecialFunctionsSU11MatrixElements §1.3).

For continuous `f` with compact support in `(1, ∞)` the factorization is the `n = 2` closed form of
the Abel transform in SpecialFunctionsRankOneSymmetricSpaces §4.2; 2.1 extends it to the
integrability class. Measurability is a separate hypothesis because the integrability of
`P_{−1/2} |f|` gives only the measurability of `|f|`. The integrability hypothesis holds when `f`
satisfies Lebedev's conditions of 3.1, since `P_{−1/2}` is bounded near `1` and `O(x^{−1/2} log x)`
at infinity (DLMF §14.8, SpecialFunctionsLegendre §4.5).

*Proof route.* Convergence and the bound: the bound of 1.1. Continuity: dominated convergence with
the dominating function `P_{−1/2} |f|`, since `τ ↦ P_{−1/2+iτ}(x)` is continuous (the
parameters of `𝐅` enter holomorphically). Factorization: insert Mehler's integral (1.1) and use
Tonelli on `{0 < t < arcosh x}`; the absolute integrand integrates to
`(π/√2) ∫₁^∞ P_{−1/2}(x) |f(x)| dx` by Mehler's integral at `τ = 0`. This also gives the
integrability of `I^{1/2}_- f ∘ cosh`, and `Γ(1/2) = √π` converts the constants.

*Needs:* 1.1; FractionalIntegralsAndAbelIntegralEquations §4.1 (the definition of the Weyl
integral); SpecialFunctionsLegendre §4.5.

**Checks.**
- `mehlerFock` of `e^{−x}` at `τ = 0.5`: `0.30642 19939`, by quadrature and by 2.2.
- `mehlerFock` of `(x + 0.4)⁻¹` at `τ = 0.7`: `0.88186 92103`, by quadrature and by 2.2.
- `mehlerFock`, negative control (the measure): in the variable `x = cosh α` without the factor
  `sinh α`, `∫₀^∞ P_{−1/2+0.5i}(cosh α) e^{−cosh α} dα = 0.38707 70999`, not `0.30642 19939`.
- The factorization for `f = e^{−x}`, where `I^{1/2}_- f(cosh t) = e^{−cosh t}`: at `τ = 0.5` both
  sides are `0.30642 19939`, at `τ = 1.7` both are `0.10680 53193`.
- Negative control (measurability): for `f = s e^{−x}` with `s = ±1` the sign pattern of a
  non-measurable set, `P_{−1/2} |f|` is integrable but `P_{−1/2+iτ} f` is not measurable, so the
  first conclusion fails; 3.2 without the hypothesis would give `f = 0` almost everywhere from the
  junk value `𝓜f = 0`.

### 2.2 Pairs

- **The exponential pair** (`mehlerFock_exp`): for `a > 0`,
  `𝓜[e^{−ax}](τ) = (2/(πa))^{1/2} K_{iτ}(a)` (Sneddon (7-6-22), p. 392, which allows
  `|arg a| < π/2`; real `a` is the case used here).
- **The Stieltjes pair** (`mehlerFock_inv_add`): for `t > −1`,
  `𝓜[(x + t)⁻¹](τ) = π sech(πτ) P_{−1/2+iτ}(t)`, which is the Ferrers function `𝖯_{−1/2+iτ}(t)`
  for `t < 1` (Sneddon (7-6-5), p. 390, at `t = cos β`, and (7-6-27), p. 392, for `|t| < 1`;
  DLMF 14.20.13 for `t > 1`).
- **The expansion of `(x + cos β)^{−1/2}`** (`inv_sqrt_add_cos_eq_integral`): for `x > 1` and
  `|β| < π`, `(x + cos β)^{−1/2} = √2 ∫₀^∞ cosh(βτ) sech(πτ) P_{−1/2+iτ}(x) dτ`, an absolutely
  convergent integral (Sneddon (7-6-9), p. 391, inverted by the theorem of 3.1).

*Proof route.* The exponential pair: by the factorization (2.1) with
`I^{1/2}_- [e^{−ax}](c) = a^{−1/2} e^{−ac}` (the exponential pair of
FractionalIntegralsAndAbelIntegralEquations §4.2),
`𝓜[e^{−ax}](τ) = (2/(πa))^{1/2} ∫₀^∞ cos(τt) e^{−a cosh t} dt`, and the last integral is the
cosine form of `K_{iτ}(a)` (KontorovichLebedevTransform §1.1, through Tau Ceti's
`Complex.positiveAxisBesselK_eq_integral_cosh`). The Stieltjes pair: by the factorization (2.1),
`I^{1/2}_- [(x + t)⁻¹](cosh s) = π^{1/2} (cosh s + t)^{−1/2}` (the power pair of
FractionalIntegralsAndAbelIntegralEquations §4.2 at `α = 1/2`, `μ = 1`,
after the translation `x ↦ x + t`), so
`𝓜[(x + t)⁻¹](τ) = √2 ∫₀^∞ cos(τs) (cosh s + t)^{−1/2} ds`. For `t > 1` this is DLMF 14.12.4 at
`μ = 0`, `ν = −1/2 + iτ` (SpecialFunctionsLegendre §8.3; its hypotheses `Re(μ − ν) = 1/2 > 0` and
`Re(μ + ν) = −1/2 > −1` hold), with `Γ(1/2 + iτ) Γ(1/2 − iτ) = π sech(πτ)`. Both sides are
holomorphic in `t` on `Re t > −1`: the left side by differentiation under the integral, the right
side because at order `0` it is `𝐅(1/2 + iτ, 1/2 − iτ; 1; (1 − t)/2)` (Conventions), holomorphic
for `(1 − t)/2 ∉ [1, ∞)`. The identity theorem extends the pair from `t > 1` to `t > −1`. The
expansion: insert Mehler's integral and use Fubini (absolute convergence from the bound of 1.1
and `cosh(βτ)/cosh(πτ) ≤ 2e^{−(π−|β|)τ}`); the inner integral
`∫₀^∞ cosh(βτ) cos(sτ) sech(πτ) dτ = cos(β/2) cosh(s/2)/(cosh s + cos β)` is DLMF 5.12.7 at
`a = 1/2` with `b = (β ± is)/(2π)`, `|Re b| < 1/2` (SpecialFunctionsGamma §2.1), and the
remaining elementary integral is evaluated by `u = sinh(s/2)`.

*Needs:* 1.1, 2.1; KontorovichLebedevTransform §1.1; FractionalIntegralsAndAbelIntegralEquations
§4.2; SpecialFunctionsLegendre §8.3; SpecialFunctionsHypergeometric §1.4 (holomorphy of `𝐅`);
SpecialFunctionsGamma §2.1.

**Checks.**
- The exponential pair at `(a, τ) = (1, 0.5)`: `0.30642 19939`; at `(1.3, 0.8)`:
  `0.16070 36201`; at `(0.4, 2.0)`: `−0.02153 55687`.
- Negative control (the order of the kernel): with `K_{0.8}(1.3)` of real order the right side at
  `(1.3, 0.8)` is `0.23495 60663`.
- The Stieltjes pair at `τ = 0.7`: `0.88186 92103` at `t = 0.4`, `1.73208 32235` at `t = −0.6`,
  `0.68834 72357 = π sech(0.7π)` at `t = 1`; at `(τ, t) = (1.2, 2.5)`: `0.03857 64255`.
- Negative control (`sech` against `cosh`): with `π cosh(πτ)` the right side at `(0.7, 0.4)` is
  `18.36913 81261`.
- The expansion at `(x, β) = (1.6, 1.1)`: both sides are `0.69781 85054`; at `(3, 0)`: `0.5`.
- Negative control (Sneddon's (7-6-8), p. 391, which prints `τ tanh(πτ)` where (7-6-9) requires
  `τ sinh(πτ)`): read literally at `β = 0` it says `∫₀^∞ P_{−1/2+iτ}(x) dτ = (2(x + 1))^{−1/2}`,
  `0.35355 33906` at `x = 3`, while 1.2 at `t = 0` gives `(2(x − 1))^{−1/2} = 0.5`.

## Layer 3: inversion and the `L²` theory

### 3.1 The Mehler–Fock theorem

- **Pointwise inversion** (`tendsto_mehlerFock_inversion`): let `f` be of bounded variation and
  piecewise continuous on every `[a, b] ⊂ (1, ∞)`, with `∫₁^a |f(x)| (x − 1)^{−3/4} dx < ∞` and
  `∫_a^∞ |f(x)| x^{−1/2} log x dx < ∞` for every `a > 1`. Then at every `x > 1`
  `∫₀^T τ tanh(πτ) P_{−1/2+iτ}(x) 𝓜f(τ) dτ → ½ (f(x−) + f(x+))` as `T → ∞` (Lebedev (8.9.2) and
  footnote 23, p. 221; Sneddon (7-6-17), p. 392, formally).
- **Mehler's form** (prose): the same in the variable `x = cosh α`, with
  `F(τ) = τ tanh(πτ) ∫₀^∞ f(α) P_{−1/2+iτ}(cosh α) sinh α dα` and
  `f(α) = ∫₀^∞ F(τ) P_{−1/2+iτ}(cosh α) dτ` (Lebedev (8.9.3), p. 221), by the substitution.
- **The index integral of `1/(x + t)`** (prose): for `x > 1` and `t > −1`,
  `π ∫₀^∞ τ sinh(πτ) cosh(πτ)⁻² P_{−1/2+iτ}(x) P_{−1/2+iτ}(t) dτ = (x + t)⁻¹`, with the Ferrers
  function at `t ≤ 1`, an absolutely convergent integral (Sneddon (7-6-28), p. 392, for `|t| < 1`;
  DLMF 14.20.14 for `t > 1`): the pointwise inversion applied to the Stieltjes pair (2.2).

Lebedev states the theorem without proof and refers to his dissertation and to Fock (1943); so does
Sneddon. The route below is a proof.

*Proof route.* Fix `x = cosh s > 1` and `δ > 0` with `[s − 2δ, s + 2δ] ⊂ (0, ∞)`; write
`y = cosh u`.
1. **Truncation.** By the bound of 1.1, the hypotheses and Fubini on `[0, T] × (1, ∞)`,
   `S_T f(x) = ∫₀^T τ tanh(πτ) P_{−1/2+iτ}(x) 𝓜f(τ) dτ = ∫₁^∞ f(y) D_T(x, y) dy` with
   `D_T(x, y) = ∫₀^T τ tanh(πτ) P_{−1/2+iτ}(x) P_{−1/2+iτ}(y) dτ`.
2. **Two-term expansions of the kernel.** With `A(u) = (2/(πτ sinh u))^{1/2}` and
   `θ = τu − π/4`, for `τ ≥ 1`:
   - for `u ≥ u₀ > 0`,
     `P_{−1/2+iτ}(cosh u) = A(u) [cos θ + coth(u) sin θ/(8τ)] + R₁` with
     `|R₁| ≤ C e^{−u/2} (1 + u) τ^{−5/2}`, from Mehler's integral (1.1) by two integrations by
     parts at the endpoint `t = u` (for large `u` from the sine integral of 1.1 in the same way);
   - for `0 < u ≤ u₁`, the Hilb-type form
     `P_{−1/2+iτ}(cosh u) = (u/sinh u)^{1/2} [J₀(τu) + u B(u) J₁(τu)/τ] + R₂` with
     `B(u) = (coth u − 1/u)/(8u)` and `|R₂| ≤ C u² (1 + τu)^{−2}`. Derivation: in Mehler's
     integral write `cosh u − cosh t = ½ (u² − t²) g(u, t)` with `g` analytic and positive,
     `g(u, u) = sinh u/u`, and expand
     `g^{−1/2} = (u/sinh u)^{1/2} [1 + B(u)(u² − t²) + (u² − t²)² k(u, t)]` with `k` smooth on
     `0 ≤ t ≤ u ≤ u₁`. The first two terms integrate to `J₀(τu)` and `u B(u) J₁(τu)/τ` by Bessel's
     integrals `J₀(τu) = (2/π) ∫₀^u cos(τt) (u² − t²)^{−1/2} dt` and
     `u J₁(τu)/τ = (2/π) ∫₀^u cos(τt) (u² − t²)^{1/2} dt`. The third is the cosine transform of
     `(u² − t²)^{3/2} k(u, t)` on `[0, u]`; it is `O(u⁴)` for `τu ≤ 1`, and for `τu ≥ 1` two
     integrations by parts in `t` (the endpoint `t = u` contributes `O(u^{5/2} τ^{−5/2})`) bound it
     by `C u² (τu)^{−2}`.

   For `τ ≤ 1` the bound `|P_{−1/2+iτ}(y)| ≤ P_{−1/2}(y) ≤ C y^{−1/2} (1 + log y)` of 1.1 and 2.1
   suffices. In the first expansion the remainder is one power of `τ` smaller than the second
   term, and in the Hilb-type form smaller by a factor `(τu)^{−1/2}` or better; that is what steps
   3 and 5 need: every product of terms in `D_T` is then either absolutely
   integrable in `τ` on `[1, ∞)` or oscillatory with a phase `τ(s ± u)`.
3. **A uniform bound off the diagonal.** Let `|u − s| ≥ δ`. Multiply the expansion of
   `P_{−1/2+iτ}(cosh s)` with that of `P_{−1/2+iτ}(cosh u)` (the first for `u ≥ u₀`, the second for
   `u ≤ u₀`, where `u₀ ≤ u₁` and `u₀ < s − δ`, with the large-argument forms of `J₀`, `J₁` for
   `τu ≥ 1`). The products of main terms give `∫₁^T cos(τ(s ± u) + c) dτ = O(1/δ)` and
   `∫₁^T τ^{−1} sin(τ(s ± u) + c) dτ = O(1)`; the products with a remainder are `O(τ^{−2})` times
   `e^{−u/2}(1 + u)`, or integrable in `τ` after the substitution `σ = τu` for small `u`; on
   `τ ≤ 1/u` one integration by parts in `τ` against the phase `τs` applies. Hence
   `|D_T(x, y)| ≤ C ω(y)` for all `T ≥ 1`, where `ω(y) = (y − 1)^{−1/4}` for `y < 2` and
   `ω(y) = y^{−1/2} (1 + log y)` for `y ≥ 2`. Lebedev's two integrability conditions make `f ω`
   integrable.
4. **Localization.** For `h` smooth with compact support in `(1, ∞)` and vanishing on
   `[cosh(s − δ), cosh(s + δ)]`, `S_T h(x) → h(x) = 0`: this is the inversion for smooth compactly
   supported functions of SpecialFunctionsSU11MatrixElements §5.2, read in the variable `x` (2.1).
   Such `h` are dense in `L¹(ω(y) dy)` on the complement of that interval, and step 3 bounds
   `|∫ (f − h) D_T(x, ·)|` by `C ∫ |f − h| ω` uniformly in `T`; so the part of `f` off the interval
   contributes `0` in the limit.
5. **Near the point.** On `|u − s| < 2δ`, the first expansion of step 2 for both factors and
   `τ tanh(πτ) = τ + O(τ e^{−2πτ})` give
   `D_T(cosh s, cosh u) sinh u = (sinh u/sinh s)^{1/2} sin(T(s − u))/(π(s − u)) + E_T(u) + O_T(u)`.
   Here `E_T` is bounded uniformly in `T` and converges pointwise as `T → ∞`: it collects the
   integrals over `[0, 1]`, the exponentially small `tanh` correction, the cross terms (a smooth
   factor times `(coth s − coth u) ∫₁^T τ^{−1} sin(τ(s − u)) dτ`) and the `O(τ^{−2})` remainders.
   And `O_T` is a finite sum of terms `c(u) cos(T(s + u) + c′)` and
   `c(u) ∫_T^∞ τ^{−1} sin(τ(s + u) + c′) dτ` with bounded `c`, whose integrals against integrable
   `g` tend to `0` (Riemann–Lebesgue). For `h` smooth with compact support in `(s − 2δ, s + 2δ)` (in
   the variable `u`), both the smooth inversion of SpecialFunctionsSU11MatrixElements §5.2 and the
   Dirichlet–Jordan theorem give the limit `h(s)`, so `∫ h E_∞ = 0` for all such `h` and `E_∞ = 0`
   almost everywhere on `|u − s| < 2δ`; by dominated convergence `∫ g E_T → 0` for every integrable
   `g`. The function `u ↦ f(cosh u)` has bounded variation near `s` with one-sided limits `f(x∓)`,
   and the Dirichlet–Jordan theorem for the kernel `sin(T(s − u))/(π(s − u))`
   (AnalyticNumberTheoryPartIII §7.3, in the form of
   FourierTransformPositivityInversionAndClassicalPairs §1.3) gives the limit `½ (f(x−) + f(x+))`.

Steps 2–3 are the analytic core: two-term estimates of the conical function derived from Mehler's
integrals; the full uniform asymptotic expansions of DLMF §14.20(viii) are in *Beyond*.
The weaker growth condition `∫₁^∞ |f(x)| (x + 1)^{−1/2} dx < ∞` stated by Sneddon, Theorem 3,
p. 390, is in *Beyond*.

*Needs:* 1.1, 2.1–2.2; SpecialFunctionsSU11MatrixElements §5.2; AnalyticNumberTheoryPartIII §7.3;
SpecialFunctionsBessel §§6.1–6.2 (large-argument forms of `J₀`, `J₁`);
FourierTransformPositivityInversionAndClassicalPairs §1.3; Mathlib `BoundedVariationOn`.

**Checks.**
- `f = e^{−x}` (2.2): the inversion integral returns `0.18268 35241 = e^{−1.7}` at `x = 1.7` and
  `0.34993 77491 = e^{−1.05}` at `x = 1.05`.
- Negative control (the weight `τ` without `tanh(πτ)`): the same integral at `x = 1.7` is
  `0.19431 35189`.
- A jump: for `f = 1_{(1,2)}`, `𝓜f(τ) = 3 P′_{−1/2+iτ}(2)/(−1/4 − τ²)` (the Legendre equation
  integrated over `(1, 2)`), and the truncated inverse at `x = 2` is `0.48677` at `T = 20` and
  `0.49841` at `T = 40`, tending to the mean `1/2`; at `x = 1.5` it is `1.00000 05` at `T = 40`.
- The first expansion of step 2 at `u = 1`: `τ^{5/2} R₁` is `−0.04101`, `−0.00355`, `0.03410`,
  `0.02286` at `τ = 20, 40, 80, 160`, bounded.
- Negative control (one term only): without the term `coth(u) sin θ/(8τ)`, `τ^{3/2}` times the
  remainder at `u = 1` is `0.04107`, `0.12053`, `−0.07504`, `0.10222` at the same `τ`, so that
  remainder is not `O(τ^{−5/2})`.
- The Hilb-type form of step 2: on the grid `u ∈ {0.05, 0.2, 0.5, 1}`,
  `τ ∈ {5, 20, 50, 200, 1000}` the quantity `|R₂| (1 + τu)²/u²` is at most `0.00076`.
- The index integral of `1/(x + t)`: `0.52631 57895 = 1/1.9` at `(x, t) = (1.6, 0.3)` and
  `0.26315 78947 = 1/3.8` at `(1.6, 2.2)`.

### 3.2 Inversion under integrability of the transform

- **Inversion** (`mehlerFock_inversion_ae_of_integrable`): if `f` is measurable on `(1, ∞)`,
  `∫₁^∞ P_{−1/2}(x) |f(x)| dx < ∞` and `τ 𝓜f(τ)` is integrable on `(0, ∞)`, then the integral
  `∫₀^∞ τ tanh(πτ) P_{−1/2+iτ}(x) 𝓜f(τ) dτ` converges absolutely for every `x > 1` and equals `f(x)`
  for almost every `x > 1` (adapted from Yakubovich, Theorem 3.8, pp. 95–96, which works in the
  variable `y` with `x = 2y² + 1` and in weighted `L¹`-spaces with exponential weights in `τ`).

*Proof route.* By duality with the smooth case.
1. Let `f̂(x) = ∫₀^∞ τ tanh(πτ) P_{−1/2+iτ}(x) 𝓜f(τ) dτ`. By the bound of 1.1 and `tanh ≤ 1`
   the integrand is bounded by `P_{−1/2}(x) τ |𝓜f(τ)|`, which gives the absolute convergence, and
   `|f̂(x)| ≤ P_{−1/2}(x) ∫₀^∞ τ |𝓜f(τ)| dτ`, so `f̂` is continuous on `(1, ∞)` (dominated
   convergence) and locally integrable.
2. For `φ` smooth with compact support in `(1, ∞)`, `𝓜φ` decays faster than every power of `τ`: by
   the factorization (2.1) it is the cosine transform of `t ↦ I^{1/2}_- φ(cosh t)`, which is smooth
   (differentiate `π^{−1/2} ∫₀^∞ r^{−1/2} φ(c + r) dr` under the integral), even, and compactly
   supported (Tau Ceti's `TauCeti.weylFractionalIntegral_eq_zero_of_le` and
   `TauCeti.continuousOn_weylFractionalIntegral` give the support and the continuity of
   `TauCeti.weylFractionalIntegral`, which agrees with the copied `weylIntegral` by
   FractionalIntegralsAndAbelIntegralEquations §4.1). The inversion for smooth compactly supported
   functions (SpecialFunctionsSU11MatrixElements §5.2, in the variable `x`) gives
   `φ(x) = ∫₀^∞ τ tanh(πτ) P_{−1/2+iτ}(x) 𝓜φ(τ) dτ`.
3. Fubini twice, with the bound `|P_{−1/2+iτ}(x)| ≤ P_{−1/2}(x)` and the two integrability
   hypotheses, gives `∫₁^∞ f φ dx = ∫₀^∞ τ tanh(πτ) 𝓜f(τ) 𝓜φ(τ) dτ = ∫₁^∞ f̂ φ dx`.
4. Since this holds for every such `φ`, `f − f̂` vanishes almost everywhere on `(1, ∞)` (Mathlib
   `IsOpen.ae_eq_zero_of_integral_contDiff_smul_eq_zero`).

*Needs:* 1.1, 2.1; SpecialFunctionsSU11MatrixElements §5.2;
FractionalIntegralsAndAbelIntegralEquations §4.1; Mathlib
`IsOpen.ae_eq_zero_of_integral_contDiff_smul_eq_zero`.

**Checks.**
- `f = e^{−x}` satisfies both hypotheses (`𝓜f(τ) = (2/π)^{1/2} K_{iτ}(1) = O(e^{−πτ/2})`), and the
  inversion at `x = 1.7` is the value `0.18268 35241` of 3.1.
- `f = 1_{(1,2)}`: `𝓜f(τ) = 3 P′_{−1/2+iτ}(2)/(−1/4 − τ²)` decays only like `τ^{−3/2}`, so
  `τ 𝓜f(τ)` is not integrable and the hypothesis fails; 3.1 still applies at `x ≠ 2`.

### 3.3 The `L²` theory in the variable `x`

- **The Plancherel measure** (`mehlerFockWeight`): `τ tanh(πτ) dτ` on `(0, ∞)`.
- **The unitary transform** (consumed, SpecialFunctionsSU11MatrixElements §5.2, its third and fourth
  bullets): there is a linear isometry `T` of `L²((1, ∞), dx)` onto `L²((0, ∞), τ tanh(πτ) dτ)` that
  agrees with `𝓜` on continuous functions with compact support in `(1, ∞)`; it is SU11's unitary
  read through `x = cosh t`, `dx = sinh t dt` (Yakubovich–Luchko, Corollary 7.4, p. 136, at
  `a = 1/2`, via 6.1; Lebedev's `L²` theorem of 1949, cited there).
- **Agreement and the truncated inverse** (`ae_eq_mehlerFock_of_linearIsometryEquiv`): for every
  such `T`, `T f = 𝓜f` almost everywhere whenever `f ∈ L²((1, ∞), dx)` and
  `∫₁^∞ P_{−1/2}(x) |f(x)| dx < ∞`, and `T⁻¹ h` is the limit in `L²((1, ∞), dx)` of
  `∫_{(0, N]} τ tanh(πτ) P_{−1/2+iτ}(x) h(τ) dτ` as `N → ∞`.
- **The Parseval relation** (prose): for `f, g ∈ L²((1, ∞), dx)` with `P_{−1/2} f` and `P_{−1/2} g`
  integrable, `∫₁^∞ f(x) conj(g(x)) dx = ∫₀^∞ τ tanh(πτ) 𝓜f(τ) conj(𝓜g(τ)) dτ`, by polarization
  and the agreement (Sneddon (7-7-1), p. 394, formally).
- **The index integral with `cosh³`** (prose): for `−1 < s, t ≤ 1`,
  `∫₀^∞ τ sinh(πτ) cosh(πτ)⁻³ 𝖯_{−1/2+iτ}(s) 𝖯_{−1/2+iτ}(t) dτ = log((1 + t)/(1 + s))/(π²(t − s))`,
  with the value `1/(π²(1 + s))` at `s = t` (Sneddon, p. 394): the Parseval relation for
  `f = (x + s)⁻¹`, `g = (x + t)⁻¹` with the Stieltjes pair (2.2).

*Proof route.* Agreement: an `f ∈ L²` with `P_{−1/2} f` integrable is the limit of continuous
`φₙ` with compact support in `(1, ∞)` in `L²(dx)` and in `L¹(P_{−1/2} dx)` at once (truncate, then
mollify); then `T φₙ → T f` in `L²` and `𝓜φₙ → 𝓜f` uniformly by the bound of 2.1, so a subsequence
gives `T f = 𝓜f` almost everywhere. The inverse: `T⁻¹ = T*`, and for `h` supported in `(0, N]`
Fubini (with the bound of 1.1 and Cauchy–Schwarz against the weight) identifies `T* h` with the
truncated integral; `h 1_{(0, N]} → h` in `L²` gives the limit.

*Needs:* 1.1, 2.1; SpecialFunctionsSU11MatrixElements §5.2.

**Checks.**
- `mehlerFockWeight`: its density at `τ = 1` is `tanh π = 0.99627 20762`.
- The Parseval relation for `f = e^{−x}`, `g = e^{−2x}`: both sides are
  `∫₁^∞ e^{−3x} dx = e^{−3}/3 = 0.01659 56895`, the right side being
  `(2/π) 2^{−1/2} ∫₀^∞ τ tanh(πτ) K_{iτ}(1) K_{iτ}(2) dτ`; for `f = g = e^{−x}` both are
  `e^{−2}/2 = 0.06766 76416`.
- The index integral with `cosh³`: `0.12671 93267` at `(s, t) = (0.2, −0.5)` and
  `0.07793 93720 = 1/(1.3π²)` at `s = t = 0.3`.
- Negative control (the weight): with `τ` in place of `τ tanh(πτ)` the right side of the
  Parseval relation for `(e^{−x}, e^{−2x})` is `0.01741 57762`.

## Layer 4: the generalized transform of order `μ`

### 4.1 Definition, the Jacobi form, factorization and a pair

- **Definition** (`generalizedMehlerFock`): `𝓜_μ g(τ) = ∫₁^∞ P^μ_{−1/2+iτ}(x) g(x) dx`
  (DLMF 14.20.11 without its weight; Sneddon, the display before (7-6-1), p. 390, has `P^m` with
  `m ∈ ℕ`, in the variable `x = cosh α`). At `μ = 0` it is `mehlerFock`.
- **The weight** (`generalizedMehlerFockWeight`): as in the Conventions.
- **The `L²` theory of real order** (prose, consumed): for real `μ < 1` the Jacobi form turns
  `𝓜_μ` into the Jacobi transform with `(α, β) = (−μ, −1/2)`:
  `𝓜_μ g(λ) = f̃(λ)` with `f(t) = 2^{3μ−1} Γ(1 − μ)⁻¹ (sinh t)^{μ} g(cosh t)`; for `μ ≤ 1/2`
  (`|β| ≤ α + 1`) its inversion for smooth compactly supported functions, Plancherel theorem and
  unitary extension are SpecialFunctionsRankOneSymmetricSpaces §1.2.
- **Factorization of order `μ`** (`generalizedMehlerFock_eq_integral_cos_weylIntegral`): for
  `Re μ < 1/2`, `g` measurable on `(1, ∞)` and `∫₁^∞ P^{Re μ}_{−1/2}(x) |g(x)| dx < ∞`, with
  `h(x) = (x² − 1)^{μ/2} g(x)`, `t ↦ I^{1/2−μ}_- h(cosh t)` is integrable on `(0, ∞)` and
  `𝓜_μ g(τ) = (2/π)^{1/2} ∫₀^∞ cos(τt) I^{1/2−μ}_- h(cosh t) dt` (Sneddon (7-6-20)–(7-6-21), p. 392,
  at `μ = 0`).
- **The exponential pair of order `μ`** (`generalizedMehlerFock_exp`): for `Re μ < 1/2` and
  `p > 0`, `𝓜_μ[e^{−px} (x² − 1)^{−μ/2}](τ) = (2/π)^{1/2} p^{μ−1/2} K_{iτ}(p)` (at `μ = 0` this is
  2.2).

*Proof route.* The `L²` statement: the Jacobi form of 1.1 and the substitution `x = cosh t`, with
the measure `Δ(t) = (2 sinh t)^{2α+1}` at `β = −1/2`. The factorization: Mehler's integral (1.1) at
order `−μ` and Tonelli on `{0 < t < arcosh x}`; the absolute integrand integrates to
`Γ(1/2 − Re μ)|Γ(1/2 − μ)|⁻¹ (π/2)^{1/2}` times `∫₁^∞ P^{Re μ}_{−1/2}(x) |g(x)| dx`, by Mehler's
integral of order `−Re μ` at `τ = 0`. The pair: for `h = e^{−px}`,
`I^{1/2−μ}_- h(c) = p^{μ−1/2} e^{−pc}` (FractionalIntegralsAndAbelIntegralEquations §4.2), and the
factorization with the cosine form of `K_{iτ}` (KontorovichLebedevTransform §1.1) gives the value.

*Needs:* 1.1, 2.1; SpecialFunctionsHypergeometric §§5.1, 7.1; SpecialFunctionsRankOneSymmetricSpaces
§§0.1, 1.2; FractionalIntegralsAndAbelIntegralEquations §§4.1–4.2; KontorovichLebedevTransform
§1.1.

**Checks.**
- `generalizedMehlerFock`: the pair at `(μ, p, τ) = (0.3, 1.2, 0.8)` is `0.19961 08410`, by
  quadrature and by the formula; at `(−0.6, 0.9, 1.5)`: `0.16740 09061`.
- `generalizedMehlerFock` at complex order: at `(μ, p, τ) = (0.2 + 0.4i, 1, 0.7)` both sides are
  `0.28023 77719`.
- `generalizedMehlerFock`, negative control (the sign of the power): with `(x² − 1)^{+μ/2}` the
  transform at `(0.3, 1.2, 0.8)` is `0.17047 54058`.
- `generalizedMehlerFock` at complex order with `p ≠ 1`: the pair at
  `(μ, p, τ) = (0.2 + 0.4i, 1.7, 0.9)` is `0.09062 62974 + 0.01952 97092 i`, and at
  `(−0.7 + 0.5i, 0.8, 1.3)` it is `0.26908 45754 − 0.03014 74422 i`, by quadrature and by the
  formula.
- The factorization at `(μ, p, τ) = (−0.6, 0.9, 1.5)`: both sides are `0.16740 09061`.
- The factorization at complex order, for `g = (x + 1)^{−3}` at `μ = −0.7 + 0.5i`, `τ = 1.3`: both
  sides are `0.04299 2310 + 0.01554 7680 i` (nested quadrature, nine digits).
- `generalizedMehlerFockWeight`: `w_0(1.3) = 1.3 tanh(1.3π) = 1.29926 29928`.
- `generalizedMehlerFockWeight`: `w_{−1/2}(τ) = τ²` (from `Γ(1 + iτ) Γ(1 − iτ) = πτ/sinh(πτ)`),
  `1.69` at `τ = 1.3`; and `w_{0.3}(0.8) = 0.93929 86233`.
- `generalizedMehlerFockWeight`, negative control (the sign of `μ`): with `Γ(1/2 + μ ± iτ)` the
  value at `(μ, τ) = (0.3, 0.8)` is `0.67515 62335`.
- The Plancherel density of SpecialFunctionsRankOneSymmetricSpaces at `(α, β) = (0.7, −1/2)` and
  `λ = 0.9`, `(2π)⁻¹ |c(λ)|⁻² = 0.07242 96729`, equals
  `λ sinh(πλ) |Γ(1/2 + α + iλ)|²/(2π 2^{4α} Γ(α + 1)²)`.

### 4.2 Inversion of order `μ`

- **Inversion under integrability** (`generalizedMehlerFock_inversion_ae_of_integrable`): for real
  `μ < 1/2`, `g` measurable on `(1, ∞)`, `∫₁^∞ P^μ_{−1/2}(x) |g(x)| dx < ∞` and `w_μ(τ) 𝓜_μ g(τ)`
  integrable on `(0, ∞)`, `g(x) = ∫₀^∞ w_μ(τ) P^μ_{−1/2+iτ}(x) 𝓜_μ g(τ) dτ` for almost every `x > 1`
  (DLMF 14.20.12; Sneddon (7-6-2), p. 390, at `μ = 0`).

*Proof route.* As in 3.2, by duality. For real `μ < 1/2` the bound of 1.1 is
`|P^μ_{−1/2+iτ}(x)| ≤ P^μ_{−1/2}(x)`, which makes `ĝ(x) = ∫₀^∞ w_μ P^μ_{−1/2+iτ}(x) 𝓜_μ g dτ`
locally integrable. For `φ` smooth with compact support in `(1, ∞)`, `𝓜_μ φ` decays faster than
every power (the factorization of 4.1 with `h = (x² − 1)^{μ/2} φ` smooth and compactly supported),
`w_μ` grows at most polynomially (the growth of the Plancherel density in
SpecialFunctionsRankOneSymmetricSpaces §0.3, through the weight identity below), and
`φ(x) = ∫₀^∞ w_μ(τ) P^μ_{−1/2+iτ}(x) 𝓜_μ φ(τ) dτ` is the inversion of
SpecialFunctionsRankOneSymmetricSpaces §1.2 at `(−μ, −1/2)` read through the Jacobi form. Fubini
twice gives `∫ g φ = ∫ w_μ 𝓜_μ g 𝓜_μ φ = ∫ ĝ φ`, and `g = ĝ` almost everywhere.

The weight identity: at `(α, β) = (−μ, −1/2)`, `ρ = 1/2 − μ`, the `c`-function of
SpecialFunctionsRankOneSymmetricSpaces §0.1 is
`c(λ) = 2^{ρ−iλ} Γ(1 − μ) Γ(iλ)/(Γ((iλ + ρ)/2) Γ((iλ + ρ + 1)/2))`, and the duplication formula
`Γ(z) Γ(z + 1/2) = 2^{1−2z} √π Γ(2z)` at `z = (iλ + ρ)/2` turns it into
`c(λ) = 2^{−2μ} Γ(1 − μ) Γ(iλ)/(√π Γ(1/2 − μ + iλ))`. With `|Γ(iλ)|² = π/(λ sinh(πλ))` (the
reflection formula) this gives `w_μ(λ) = 2^{1−4μ} Γ(1 − μ)² (2π)⁻¹ |c(λ)|⁻²` for real `μ < 1/2`
and real `λ` (checked at four points below).

*Needs:* 1.1, 4.1, 3.2; SpecialFunctionsRankOneSymmetricSpaces §§0.3, 1.2; Mathlib
`IsOpen.ae_eq_zero_of_integral_contDiff_smul_eq_zero`.

**Checks.**
- The pair of 4.1 inverted: at `(μ, p, x) = (0.3, 1.2, 1.7)` the inversion integral is
  `0.11818 70755 = e^{−2.04} (1.89)^{−0.15}`; at `(−0.6, 0.9, 2.5)` it is
  `0.17333 45777 = e^{−2.25} (5.25)^{0.3}`.
- Negative control (the weight): with `τ tanh(πτ)` in place of `w_{0.3}` the integral at
  `(0.3, 1.2, 1.7)` is `0.07317 44897`.
- The weight identity: at `(μ, λ) = (0.3, 0.8), (−0.6, 1.7), (0, 1.3), (−2.2, 0.4)` both sides are
  `0.93929 86233`, `3.23883 93724`, `1.29926 29928`, `0.45677 94798`.
- Complex order, beyond the stated range: at `(μ, p, x) = (0.2 + 0.4i, 1, 1.4)` the inversion
  integral is `0.24759 74271 + 0.00202 15291 i`, the value of `e^{−x} (x² − 1)^{−μ/2}`; the
  restriction to real `μ` comes from the route through the Jacobi transform.

## Layer 5: the bridge to the Kontorovich–Lebedev transform

### 5.1 The index integral of `J_μ K_{iτ}` and the composition

- **The Weber–Macdonald integral** (`integral_cpow_mul_besselJ_mul_besselKIndex`): for `x > 0`, real
  `τ` and `Re(α + μ) > 0`,
  `∫₀^∞ y^{α−1} J_μ(xy) K_{iτ}(y) dy = 2^{α−2} x^μ Γ(A) Γ(B) 𝐅(A, B; μ + 1; −x²)` with
  `A = (α + μ + iτ)/2`, `B = (α + μ − iτ)/2` (DLMF 10.43.26 with `K` of order `iτ`, `λ = 1 − α`,
  `a = 1` and `b = x`; Yakubovich (1.101), p. 15, with `𝐅 = ₂F₁/Γ(μ + 1)`).
- **The conical function as an index integral**
  (`associatedLegendreP_eq_integral_besselJ_mul_besselKIndex`): for `x > 0`, real `τ` and every
  complex `μ`, `∫₀^∞ y^{−μ} J_μ(xy) K_{iτ}(y) dy` equals
  `2^{−μ−1} π sech(πτ/2) (x² + 1)^{μ/2} P^{−μ}_{−1/2+iτ/2}(2x² + 1)`
  (Yakubovich (3.2), p. 76, at `μ = 0`, and (3.92), p. 93, whose second line prints
  `x^{2μ}(x² + 1)^{−μ/2}` in place of `(x² + 1)^{μ/2}`).
- **The composition** (`mehlerFock_eq_kontorovichLebedev_hankelTransform`): if `g` is integrable on
  `(1, ∞)`, then for every real `τ`, `𝓜g(τ/2) = 8π⁻¹ cosh(πτ/2) 𝓚[H₀ψ](τ)` with
  `ψ(y) = g(2y² + 1)` (Yakubovich (3.1)–(3.2), pp. 75–76, and Theorem 3.4 with (3.87), p. 91).
- **Yakubovich's form** (prose): with `x = 2y² + 1`,
  `(π/2) ∫₀^∞ P_{−1/2+iτ/2}(2y² + 1) f(y) dy = (π/8) 𝓜[g](τ/2)` for `g(x) = f(y)/y`, and the
  composition reads `𝓚[H₀[f/·]]` in his notation (Yakubovich (3.1), p. 75).
- **The composition of order `μ`** (prose): when the double integral below converges absolutely,
  `𝓜_{−μ} g(τ/2) = 2^{μ+3} π⁻¹ cosh(πτ/2) 𝓚[u ↦ u^{−μ} H_μ ψ_μ(u)](τ)` with
  `ψ_μ(y) = (y² + 1)^{−μ/2} g(2y² + 1)`, by the substitution `x = 2y² + 1` and the second bullet
  (Yakubovich (3.93) and Theorem 3.6, p. 94, after the correction of (3.92)).

*Proof route.* The Weber–Macdonald integral: insert the cosine form
`K_{iτ}(y) = ∫₀^∞ e^{−y cosh u} cos(τu) du` (KontorovichLebedevTransform §1.1) and exchange, which
is legitimate for `Re(α + μ) > 0` since `|J_μ(xy)| ≤ C (xy)^{Re μ}` near `0` and the exponential
decays. The inner integral `∫₀^∞ y^{α−1} J_μ(xy) e^{−y cosh u} dy` is DLMF 10.22.49
(SpecialFunctionsBessel §11.2, `Re(α + μ) > 0`), the product of `(x/2)^μ (cosh u)^{−α−μ} Γ(α + μ)`
and `𝐅((α + μ)/2, (α + μ + 1)/2; μ + 1; −x²/cosh² u)`. Expand `𝐅` in its power series for `x < 1`
and integrate term by term with `∫₀^∞ cos(τu) (cosh u)^{−2c} du`, which is
`4^{c−1} Γ(c + iτ/2) Γ(c − iτ/2)/Γ(2c)` (DLMF 5.12.7, SpecialFunctionsGamma §2.1); with the
duplication formula the series is that of the right side, and both sides are holomorphic in `x` on
a neighbourhood of `(0, ∞)`, which extends the identity to all `x > 0`. The conical form: the first
bullet at `α = 1 − μ` (`Re(α + μ) = 1`), with
`Γ((1 + iτ)/2) Γ((1 − iτ)/2) = π sech(πτ/2)` and
`𝐅((1 + iτ)/2, (1 − iτ)/2; μ + 1; −x²) = x^{−μ}(x² + 1)^{μ/2} P^{−μ}_{−1/2+iτ/2}(2x² + 1)` from the
definition of `P^{−μ}_ν` at `z = 2x² + 1`, where `(z − 1)/(z + 1) = x²/(x² + 1)` and
`(1 − z)/2 = −x²`. The composition: in `𝓜g(τ/2)` substitute `x = 2y² + 1` (`dx = 4y dy`), insert
the conical form at `μ = 0`, and exchange; absolute convergence holds since
`|J_0| ≤ 1`, `|K_{iτ}(u)| ≤ K_0(u)` (KontorovichLebedevTransform §1.2), `∫₀^∞ K_0 = π/2` and
`∫₀^∞ |g(2y² + 1)| y dy = (1/4) ∫₁^∞ |g|`.

*Needs:* 4.1; KontorovichLebedevTransform §§1.1–1.2, 2.1; FourierCosineSineAndHankelTransforms §2.1;
SpecialFunctionsLegendre §1.1; SpecialFunctionsBessel §11.2; SpecialFunctionsGamma §2.1;
SpecialFunctionsHypergeometric §1.4.

**Checks.**
- The Weber–Macdonald integral at `(α, μ, x, τ) = (1.4, 0.6, 0.9, 1.1)`: both sides are
  `0.26468 27288`; at `(0.8 + 0.3i, 0.5 − 0.2i, 1.3, 0.7)`: `0.51804 73783 − 0.01152 95670 i`.
- The conical form at `(μ, x, τ) = (0.3, 0.8, 1.1)`: both sides are `0.36478 57424`; at
  `(0.2 + 0.3i, 1.5, 0.6)`: `0.80418 25940 + 0.05540 24935 i`.
- Negative control (Yakubovich's printed (3.92)): its second line gives `0.27506 71283` at
  `(0.3, 0.8, 1.1)`.
- The conical form at `μ = 0`, `(x, τ) = (0.7, 1.3)`: `P_{−1/2+0.65i}(1.98) = 0.75001 77503`.
- Negative control (the half index): `P_{−1/2+1.3i}(1.98) = 0.36913 86099`.
- The composition for `g = e^{−x}`, where `H₀ψ(u) = e^{−1} e^{−u²/8}/4`: at `τ = 0.8` both sides are
  `0.31677 38226 = (2/π)^{1/2} K_{0.4i}(1)`; at `τ = 2`: `0.23093 01622`.
- The composition of order `μ = 0.3` for `g = e^{−x}` at `τ = 0.8`: both sides are
  `0.28507 61466`.

## Layer 6: the Olevskii transform as a Jacobi transform

### 6.1 The bridge

- **The Olevskii transform** (prose): for `a > 0` and continuous `f` with compact support in
  `(0, ∞)`, `g(τ) = ∫₀^∞ F(a + iτ, a − iτ; 2a; −y) f(y) dy` is inverted by
  `f(y) = (π² Γ(2a)²)⁻¹ y^{2a−1} ∫₀^∞ τ sinh(2πτ) |Γ(a + iτ)|⁴ F(a + iτ, a − iτ; 2a; −y) g(τ) dτ`
  for smooth such `f`, and satisfies the Parseval relation
  `∫₀^∞ y^{1−2a} |f(y)|² dy = (π² Γ(2a)²)⁻¹ ∫₀^∞ τ sinh(2πτ) |Γ(a + iτ)|⁴ |g(τ)|² dτ`,
  which extends the transform to a unitary from `L²(y^{1−2a} dy)` onto `L²` with that weight
  (Yakubovich–Luchko, Corollary 7.4, (7.139)–(7.141), p. 136, stated there on their own function
  spaces; the class here is the one the bridge delivers).
- **The bridge** (prose): with `y = sinh² t`, `F(a + iτ, a − iτ; 2a; −y) = φ^{(2a−1,0)}_{2τ}(t)`,
  and `g(τ) = ũ(2τ)` for the Jacobi transform with `(α, β) = (2a − 1, 0)` of
  `u(t) = 2^{1−4a} (sinh t)^{2−4a} f(sinh² t)`. The Olevskii inversion, Parseval relation and
  unitary extension are those of SpecialFunctionsRankOneSymmetricSpaces §1.2 (`α = 2a − 1 > −1`,
  `|β| = 0 ≤ α + 1`), with `(π² Γ(2a)²)⁻¹ τ sinh(2πτ)|Γ(a + iτ)|⁴ = 2^{4a}` times its Plancherel
  density at `λ = 2τ`.
- **The case `a = 1/2`** (prose): `F(1/2 + iτ, 1/2 − iτ; 1; −y) = P_{−1/2+iτ}(1 + 2y)`, the weight
  is `2τ tanh(πτ)`, and the Olevskii transform is `𝓜` in the variable `x = 1 + 2y`, which is how
  Yakubovich–Luchko obtain Lebedev's `L²` theorem.

*Proof route.* The kernel identity is the definition of `φ^{(α,β)}_λ` with `ρ = 2a`. The measure:
`Δ(t) = (2 sinh t)^{4a−1}(2 cosh t)`, `dy = 2 sinh t cosh t dt`, so `f(y) dy = u(t) Δ(t) dt` and
`∫ |u|² Δ dt = 2^{1−4a} ∫ y^{1−2a} |f(y)|² dy`. The constant: at `(α, β) = (2a − 1, 0)` and
`λ = 2τ`, `c(2τ) = 2^{2a−2iτ} Γ(2a) Γ(2iτ)/Γ(a + iτ)²`, and `|Γ(2iτ)|² = π/(2τ sinh(2πτ))` by the
reflection formula, so `(2π)⁻¹ |c(2τ)|⁻² = 2^{−4a} (π² Γ(2a)²)⁻¹ τ sinh(2πτ) |Γ(a + iτ)|⁴`; with
`dλ = 2 dτ` the Jacobi Plancherel theorem is (7.141), and the Jacobi inversion
`u(t) = ∫₀^∞ ũ(λ) φ_λ(t) (2π)⁻¹ |c(λ)|⁻² dλ`, multiplied by `2^{4a−1} (sinh t)^{4a−2}`, is the
inversion formula of the first bullet. The class: `f` continuous (smooth) with compact support in
`(0, ∞)` makes `u` continuous (smooth) with compact support in `(0, ∞)`, the class of §1.2. The case
`a = 1/2` is the definition of `P_ν` with `z = 1 + 2y`.

*Needs:* SpecialFunctionsRankOneSymmetricSpaces §§0.1, 1.2; Mathlib
`Complex.Gamma_mul_Gamma_one_sub`.

**Checks.**
- The weight ratio at `(a, τ) = (0.5, 0.7)`: Olevskii's density `1.36598 09417`, the Jacobi density
  at `λ = 1.4` `0.34149 52354`, ratio `4 = 2^{4a}`.
- At `(a, τ) = (1.3, 0.4)` the ratio is `36.75834 736 = 2^{5.2}`, and at `(0.8, 1.1)` it is
  `9.18958 684 = 2^{3.2}`.
- Negative control (the index): with the Jacobi density at `λ = τ` in place of `2τ` the ratio at
  `a = 0.5` is `9.75286 184` at `τ = 0.7` and `8.19675 573` at `τ = 1.4`, not constant.
- At `a = 1/2`: `τ sinh(2πτ) |Γ(1/2 + iτ)|⁴/π² = 2τ tanh(πτ)`, `1.99254 41524` at `τ = 1`.

## Downstream consumers

- No roadmap of the family consumes this one. Roadmaps on harmonic analysis on the hyperbolic plane
  in coordinates `x = cosh d` and on boundary-value problems in toroidal and conical coordinates
  (Lebedev §§8.10–8.12) would use Layers 2–3.

## Scope and ownership

The roadmap is complete when every target is a theorem of the `TauCeti` namespace with the
hypotheses stated here and every statement of `Suggested.lean` is proved. `Suggested.lean` states
the headlines that carry a Lean name, each with every conclusion the README attaches to it; it is
not an exhaustive acceptance test, and the prose headlines are targets of the same standing. The
bullets marked *consumed* restate results of other roadmaps in the form used here; they are not
targets.

Owned here: the conical function as a name for the Legendre function at `ν = −1/2 + iτ`; Mehler's
integral at complex order (its real-order case is the kernel form of
SpecialFunctionsRankOneSymmetricSpaces §1.3 read through the Jacobi form), the sine integral, the
bound and the Jacobi form (1.1); the Abel pair and the cosine inversion of Mehler's integral (1.2);
the convergence and factorization of the transform in the variable `x` under the integrability
condition (2.1); the pairs (2.2), including DLMF 14.20.13 and 14.20.14; the Mehler–Fock theorem and
its corollaries (3.1); inversion under integrability (3.2); the agreement of the `L²` transform with
`𝓜` on `L¹(P_{−1/2} dx)`, its truncated inverse and the Parseval relations (3.3); the generalized
transform, its factorization, pair and inversion (4.1–4.2, including DLMF 14.20.11–14.20.12); the
index integrals of `J_μ K_{iτ}` and the compositions (5.1); the Olevskii bridge (6.1).

**Not owned here.**
- The Legendre and Ferrers functions, their integrals DLMF 14.12.*, the connection formulas and the
  conical functions DLMF 14.20.1–14.20.10 are SpecialFunctionsLegendre's (§§1.1, 4.5, 8.2–8.3,
  11.2); it lists the generalized Mehler–Fock transformation (DLMF §14.20(vi)) under its *Beyond*,
  and this roadmap owns it.
- The Mehler–Fock transform of continuous compactly supported functions, its Parseval relation,
  its inversion for smooth compactly supported functions and its unitary, both in the group
  variable and, through `x = cosh t`, on `L²((1, ∞), dx)`, and the transforms of integer order with
  their density identity are SpecialFunctionsSU11MatrixElements's (§§5.2–5.3); the group form of
  2.1 and the unitary of 3.3 are consumed from it.
- The Jacobi function, the Jacobi transform with its inversion, Plancherel theorem and unitary
  extension, the Abel transform of the Jacobi analysis with its kernel form, and the bound
  `|φ_λ| ≤ φ_{i Im λ}` are SpecialFunctionsRankOneSymmetricSpaces's (§§0.1, 0.4–0.5, 1.2–1.3); the
  generalized transforms of real order and the Olevskii transform are read as its instances, not
  reproved; the relations of DLMF 15.9.11–15.9.14 between Jacobi and Gauss functions are its own,
  and the Jacobi form of 1.1 is the Legendre-function form it does not state. Its §§4.2 and 4.4 own
  the factorization of the spherical transform of `ℍ²` through the Abel transform for continuous
  compactly supported functions; 2.1 owns the factorization under the integrability condition.
- SpecialFunctionsLegendre §8.2 owns the Mehler–Dirichlet integral DLMF 14.12.1 of the Ferrers
  function and §11.3 the Jacobi-function form DLMF 14.3.23 with `(α, β) = (−μ, μ)`; Mehler's
  integral on `(1, ∞)` and the Jacobi form with `(α, β) = (−μ, −1/2)` in 1.1 are different
  statements.
- DLMF 10.43.26, the integral of `t^{−λ} K_μ(at) J_ν(bt)` through the Gauss function, is left out by
  SpecialFunctionsBessel, whose *Beyond* section assigns it to a later hypergeometric roadmap. 5.1
  owns the case `K_{iτ}` with real `τ`, which the index transforms need; the general order is not
  claimed here.
- The kernel `K_{iτ}`, the Kontorovich–Lebedev transform and its theory are
  KontorovichLebedevTransform's; the Hankel transform and the cosine inversion are
  FourierCosineSineAndHankelTransforms's (§§1.2, 2.1), whose owner of the Hankel transform is
  SpecialFunctionsMotionGroupsBessel (§5.2); the Weyl integral, its semigroup law and its
  exponential and power pairs are FractionalIntegralsAndAbelIntegralEquations's (§§4.1–4.2).
- Apart from SpecialFunctionsSU11MatrixElements and SpecialFunctionsRankOneSymmetricSpaces, no
  roadmap on main states a Mehler–Fock result; SpecialFunctionsMotionGroupsBessel and
  SpecialFunctionsGroupModels, checked for overlap, contain none (the Mehler–Heine limit of the
  former is a different statement).

## Exact supplier contracts

### From Mathlib

- `Complex.besselJ`: `J_ν` (5.1).
- `BoundedVariationOn`: bounded variation (3.1).
- `Complex.Gamma_mul_Gamma_one_sub`: the reflection formula (Conventions, 4.1, 6.1).
- `IsOpen.ae_eq_zero_of_integral_contDiff_smul_eq_zero`: the fundamental lemma of the calculus of
  variations (3.2, 4.2).

### From Tau Ceti

- `Complex.positiveAxisBesselK` in `TauCeti/Analysis/SpecialFunctions/Bessel/PositiveAxisK.lean`:
  the kernel `K_{iτ}`, through the copied `besselKIndex` (2.2, 4.1, 5.1), with
  `Complex.positiveAxisBesselK_eq_integral_cosh` of the same module for its cosine form (2.2).
- `TauCeti.weylFractionalIntegral_eq_zero_of_le` and `TauCeti.continuousOn_weylFractionalIntegral`
  in `TauCeti/Analysis/Calculus/WeylFractionalIntegral.lean`, not imported: the support and the
  continuity of the Weyl integral of a smooth compactly supported function (3.2).

### From [SpecialFunctionsLegendre](../SpecialFunctionsLegendre/README.md)

- §1.1: `P^μ_ν`, copied, and the Ferrers function `𝖯^μ_ν` (Conventions).
- §1.2: conjugation, reality on `(1, ∞)` and the degree symmetry `P_{−ν−1} = P_ν`, which give
  realness and evenness of the conical function (Conventions, 1.1).
- §4.5: the behaviour of `P_{−1/2}` at infinity (2.1).
- §8.3: DLMF 14.12.4 at `μ = 0` (2.2) and DLMF 14.12.6 at `μ = 0` in its written-out form (1.1).
- §11.2: the conical functions, their realness on `(−1, 1)`, and the connection formula
  DLMF 14.20.6 (1.1).

### From [SpecialFunctionsSU11MatrixElements](../SpecialFunctionsSU11MatrixElements/README.md)

- §5.2: the Mehler–Fock transform in the group variable and, through `x = cosh t`, in the
  variable `x` (2.1, consumed); its inversion for smooth compactly supported functions (3.1, 3.2);
  its unitary on `L²((1, ∞), dx)`, agreeing with the transform on continuous compactly supported
  functions (3.3, consumed).
- §1.3: `𝔓^{−1/2+iρ}_{00}(cosh t) = P_{−1/2+iρ}(cosh t)` (2.1) and the conical value used in the
  Checks of 1.1.

### From [SpecialFunctionsRankOneSymmetricSpaces][rank-one]

- §0.1: the Jacobi function `φ^{(α,β)}_λ` and the `c`-function (4.1, 6.1).
- §0.3: the polynomial growth of the Plancherel density (4.2).
- §0.4: the bound `|φ_λ| ≤ φ_{i Im λ}` for `α ≥ β ≥ −1/2` (compared in 1.1).
- §1.2: inversion, Plancherel theorem and unitary extension of the Jacobi transform for real
  `α > −1`, `|β| ≤ α + 1` (4.1, consumed; 4.2; 6.1).
- §1.3: the kernel form of the Abel transform at `β = −1/2`, for complex `λ` (1.1).
- §4.2: the factorization of the spherical transform of `ℍ²` through the Abel transform for
  continuous compactly supported functions, whose `n = 2` closed form is that of 2.1 (compared in
  2.1).

### From [SpecialFunctionsHypergeometric](../SpecialFunctionsHypergeometric/README.md)

- The regularized Gauss function `𝐅`, copied (§1.2), with its holomorphy in the parameters (§1.4)
  (1.1, 2.1, 2.2, 5.1); Euler's transformation DLMF 15.8.1 (§5.1) and the quadratic transformation
  (§7.1) (1.1, 4.1).

### From [SpecialFunctionsGamma](../SpecialFunctionsGamma/README.md)

- §2.1: DLMF 5.12.7 (2.2, 5.1).

### From [SpecialFunctionsBessel](../SpecialFunctionsBessel/README.md)

- §§6.1–6.2: the large-argument forms of `J₀` and `J₁` (3.1).
- §11.2: DLMF 10.22.49, the Laplace transform of `y^{α−1} J_μ(xy)` (5.1).

### From [AnalyticNumberTheoryPartIII](../AnalyticNumberTheoryPartIII/README.md)

- §7.3: the Dirichlet–Jordan form of pointwise inversion at points of bounded variation (3.1).

### From KontorovichLebedevTransform

- §1.1: `besselKIndex`, copied, and the cosine form of `K_{iτ}` (2.2, 4.1, 5.1).
- §1.2: the bound `|K_{iτ}(x)| ≤ K_0(x)` (5.1).
- §2.1: `kontorovichLebedev`, copied (5.1).

### From FourierCosineSineAndHankelTransforms

- §§1.1–1.2: the cosine transform and its pointwise inversion at points of bounded variation
  (1.2).
- §2.1: `hankelTransform`, copied (5.1).

### From FourierTransformPositivityInversionAndClassicalPairs

- §1.3: pointwise Fourier inversion at points of bounded variation (1.2 at `t = 0`, 3.1).

### From FractionalIntegralsAndAbelIntegralEquations

- §4.1: `weylIntegral`, copied, its convergence and its agreement with Tau Ceti's
  `TauCeti.weylFractionalIntegral` (2.1, 3.2, 4.1).
- §4.2: the exponential pair and the power pair (2.2, 4.1).

## Beyond this roadmap

- The Mehler–Fock theorem under Sneddon's growth condition `∫₁^∞ |f(x)| (x + 1)^{−1/2} dx < ∞`
  with bounded variation near the point (Sneddon, Theorem 3, p. 390, stated without proof, with a
  reference to Lebedev (1950)), which is weaker at infinity than Lebedev's `x^{−1/2} log x`.
- The generalized transform on the spaces `L_{ν,p}`: boundedness into `L^r` for
  `1 < ν < 1 + Re μ`, `0 < Re μ < 1/2`, and inversion by a regularized inverse for `1 < p ≤ 2`
  (Yakubovich, Theorems 3.6–3.7, p. 94); they need the `L_{ν,p}` theory of the Hankel transform
  (Yakubovich, Theorem 1.21), which no roadmap supplies.
- Pointwise inversion of the generalized transform at points of bounded variation, and the
  inversion of 4.2 at complex order `μ`.
- The Olevskii transform as a theorem with its own name and the general index hypergeometric
  transforms with `₂F₁` and Whittaker kernels (Yakubovich–Luchko, Chapter 7; Yakubovich,
  Chapter 3), beyond the Jacobi bridge of 6.1.
- The explicit inversion formulas of the conical-function expansions on finite intervals and the
  Wimp transform (Wimp's index transform with Whittaker kernel).
- Uniform asymptotics of `P^μ_{−1/2+iτ}(x)` for large `τ` (DLMF §14.20(viii)–(x)); 3.1 uses only a
  fixed-`x` two-term expansion and a two-term Hilb-type form near `x = 1`, both derived from
  Mehler's integral.
- Boundary-value problems in toroidal and conical coordinates (Lebedev §§8.9–8.12, Sneddon
  §§7.8–7.13).

## Prior formalization

The Lean project [lean-SFIT](https://github.com/bjbraams/lean-SFIT) (Apache 2.0), commit `33d8c89`,
builds the conical function on lean-DLMF's Legendre function and proves without `sorry`, in its
`IndexTransforms` namespace (checked with `#print axioms`):

- 5.1 at `μ = 0`: the conical function as the index integral of `J_0 K_{iτ}`, Yakubovich (3.2)
  (`SFIT/IndexTransforms/ConicalBesselIntegral.lean`, `SFIT/IndexTransforms/Composition.lean`).
- 5.1: the composition with the Hankel and Kontorovich–Lebedev transforms, under absolute
  convergence of the double integral, which the hypothesis of 5.1 implies
  (`SFIT/IndexTransforms/Composition.lean`).
- Conventions: realness and evenness of `P_{−1/2+iτ}(x)` for `x > −1`
  (`SFIT/IndexTransforms/Basic/Conical.lean`).

The other targets, among them the Weber–Macdonald integral of 5.1, Mehler's integrals, the pairs
and the inversion theorems, are stated there with `sorry` and are not credited.

The project [lean-DLMF](https://github.com/bjbraams/lean-DLMF) (Apache 2.0), commit `6f46232b`,
proves without `sorry` DLMF 14.20.13 and 14.20.14 as improper integrals, which are the Stieltjes
pair of 2.2 at `t > 1` and the index integral of 3.1 at `t > 1`, and the connection formula
DLMF 14.20.6 used in 1.1 (`DLMF/Legendre/Conical.lean`, `DLMF/Legendre/Conical/Stieltjes.lean`);
all checked with `#print axioms`. It defines the transforms DLMF 14.20.11–14.20.12 without
theorems about them.

## References

The locators refer to these editions; page numbers are printed page numbers.

- N. N. Lebedev, *Special Functions and Their Applications*, Prentice-Hall, 1965.
- I. N. Sneddon, *The Use of Integral Transforms*, McGraw-Hill, 1972.
- S. B. Yakubovich, *Index Transforms*, World Scientific, 1996.
- S. B. Yakubovich, Yu. F. Luchko, *The Hypergeometric Approach to Integral Transforms and
  Convolutions*, Kluwer, 1994.
- F. W. J. Olver et al. (eds.), *NIST Digital Library of Mathematical Functions*,
  https://dlmf.nist.gov, §§14.3, 14.12, 14.20.

[rank-one]: ../SpecialFunctionsRankOneSymmetricSpaces/README.md
