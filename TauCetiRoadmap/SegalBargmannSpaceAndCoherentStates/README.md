# Roadmap: the Segal–Bargmann space and coherent states

**Summary.** The Segal–Bargmann (Fock) space consists of the entire functions `G` on `ℂ` with
`∫ |G|² dγ < ∞` for the Gaussian probability measure `dγ = π⁻¹ e^{−|ζ|²} dζ`, the standard
complex Gaussian law. SpecialFunctionsAffineHeisenbergGroups states that the monomials `ζⁿ/√(n!)`
are orthonormal and that their closed span is the space of square-integrable entire functions, and
gives the Bargmann transform as an isometry of `L²(ℝ)` onto it that sends the `n`-th Hermite
function `hₙ` to `ζⁿ/√(n!)`. This roadmap develops the analysis of the space and the
coherent states on top of that. Its headline results are these.

- **Taylor coefficients and point evaluations.** An entire `G = Σ aₙ ζⁿ` is square integrable
  exactly when `Σ n! |aₙ|²` converges, and the sum is then `∫ |G|² dγ`. For every function in
  `L²(γ)` that agrees almost everywhere with an entire `G`, and every `w`, `G(w) = ⟨K_w, G⟩` with
  `K_w(ζ) = e^{ζ w̄}` and `‖K_w‖ = e^{|w|²/2}`; so `|G(w)| ≤ e^{|w|²/2} ‖G‖` (the norm of
  `L²(γ)`), with equality exactly for the multiples of `K_w`.
- **Creation and annihilation.** For entire `G`, `ζG` is square integrable exactly when `G′` is,
  and then `‖ζG‖² = ‖G′‖² + ‖G‖²`. For entire `G`, `H` with `ζG` and `H′` square integrable,
  `⟨ζG, H⟩ = ⟨G, H′⟩`. Conversely, if `H` and `K` are entire and square integrable and
  `⟨ζⁿ⁺¹, H⟩ = ⟨ζⁿ, K⟩` for every `n`, then `K = H′`.
- **The Bargmann transform at every point.** For `f ∈ L²(ℝ)` the integral
  `Bf(ζ) = π^{−1/4} ∫ e^{−ζ²/2 + √2 ζu − u²/2} f(u) du` converges at every `ζ`, is entire, satisfies
  `|Bf(ζ)| ≤ e^{|ζ|²/2} ‖f‖₂`, and equals `e^{|ζ|²/2} ⟨ψ_ζ̄, f⟩`, where
  `ψ_α(u) = π^{−1/4} e^{−u²/2 + √2 αu − α²/2 − |α|²/2}` is the coherent state. On Schwartz functions
  `B` carries `(u + d/du)/√2` to `d/dζ` and `(u − d/du)/√2` to multiplication by `ζ`.
- **Coherent states.** `ψ_α = Σ e^{−|α|²/2} αⁿ/√(n!) hₙ` is a unit vector whose number
  distribution `|⟨hₙ, ψ_α⟩|²` is Poisson with mean `|α|²`, and
  `⟨ψ_α, ψ_β⟩ = e^{−|α|²/2 − |β|²/2 + ᾱβ}`. For `f, g ∈ L²(ℝ)`,
  `⟨f, g⟩ = π⁻¹ ∫_ℂ ⟨f, ψ_α⟩⟨ψ_α, g⟩ dα`, the integrand being integrable. For real `t`, the
  bounded operator `U` with `U hₙ = e^{−it(n+½)} hₙ` for all `n` (the oscillator evolution)
  satisfies `B(Uf)(ζ) = e^{−it/2} Bf(e^{−it} ζ)` and `U ψ_α = e^{−it/2} ψ_{e^{−it}α}`.

The roadmap builds on SpecialFunctionsAffineHeisenbergGroups, whose Bargmann isometry it uses; on
Tau Ceti's standard complex Gaussian law, which is the measure `γ`; on Tau Ceti's Hermite functions
and their generating function, which is the Bargmann kernel and which Tau Ceti expands in the
Hermite functions at every point; and on QuantumHarmonicOscillator, whose abstract ladder theorem
the creation and annihilation operators here instantiate and whose description of `e^{−itH}` by its
action on the Hermite functions is the hypothesis of the last theorem. Tau Ceti's Fock model of the
Weil representation of the unitary groups `U(p, q)`, a space of integrable functions in any number
of variables, has the Fischer pairing of polynomials and their density;
ThetaKernelsForUnitaryDualPairs treats the Fock model of a real symplectic space of any dimension.

Layer 1 treats the Gaussian space of entire functions: Taylor coefficients and the reproducing
kernel. Layer 2 treats multiplication by `ζ` and differentiation on their natural domains. Layer 3
treats the Bargmann transform pointwise and the coherent states on the line.

## Conventions

- **Measure and inner products.** `γ` is Tau Ceti's standard proper complex Gaussian law
  `TauCeti.Probability.properComplexGaussianScalar`, which is Lebesgue measure on `ℂ` with density
  `π⁻¹ e^{−|ζ|²}` (`TauCeti.Probability.properComplexGaussianScalar_eq_withDensity`). It is the
  measure `fockMeasure` of SpecialFunctionsAffineHeisenbergGroups 3.4, defined there by that
  density, and `µ_t` of Hall, Definition 3.3, at `t = 1`. Inner products are conjugate-linear in the
  first slot, `⟨F, G⟩ = ∫ conj(F) G dγ`. The Segal–Bargmann space is not given a name here: a
  statement about it is a statement about an entire `G` with `MemLp G 2 γ`, or about an element of
  `L²(γ)` with an entire representative.
- **Taylor coefficients.** For entire `G`, `aₙ(G) = G⁽ⁿ⁾(0)/n!`, Mathlib's
  `iteratedDeriv n G 0 / n!`, so `G(ζ) = Σ aₙ(G) ζⁿ` for every `ζ`
  (`Complex.hasSum_taylorSeries_of_entire`).
- **Hermite functions.** `hₙ = TauCeti.hermiteFunction n`,
  `hₙ(u) = Heₙ(√2 u) e^{−u²/2}/√(n! √π)` with Mathlib's probabilists' `Polynomial.hermite`, and
  `TauCeti.hermiteFunctionLp ℂ n` its class in complex `L²(ℝ)`.
- **Bargmann kernel and transform.** The Bargmann kernel is Tau Ceti's generating function of the
  Hermite functions, `G_ζ(u) = TauCeti.coherentState ζ u = π^{−1/4} exp(−ζ²/2 + √2 ζu − u²/2)`
  (written there with the factor `1/√√π = π^{−1/4}`). It is the Bargmann kernel of
  SpecialFunctionsAffineHeisenbergGroups 3.4 and the kernel of Hall, Theorem 6.2, at `ħ = 1`. For a
  function `f` on `ℝ`, `bargmannTransform f ζ` is the integral `∫ G_ζ(u) f(u) du` (Mathlib's
  Bochner integral, `0` where it does not converge).
- **Coherent states.** `coherentState α` is the class in `L²(ℝ)` of
  `u ↦ e^{−|α|²/2} G_α(u) = π^{−1/4} exp(−u²/2 + √2 αu − α²/2 − |α|²/2)`, square integrable
  because `G_α` is (`TauCeti.memLp_two_coherentState`). Tau Ceti's `TauCeti.coherentState α` is
  the unnormalised function `G_α`; `coherentState α` is the unit vector `ψ_α`. It is labelled so
  that `B ψ_α = e^{−|α|²/2} e^{αζ}` (Layer 3 Examples) and the annihilation operator has
  eigenvalue `α` on it. `fockKernel w` is the class in `L²(γ)` of `ζ ↦ e^{ζ w̄}`; the two are
  related by `ψ_α ↦ e^{−|α|²/2} K_ᾱ` under `B`.
- **Ladder operators.** On the line `a = (u + d/du)/√2` and `a† = (u − d/du)/√2`, as Tau Ceti's
  `TauCeti.hermiteAnnihilationCLM` and `TauCeti.hermiteCreationCLM` on real Schwartz space and as
  QuantumHarmonicOscillator's Conventions (`a = (Q + iP)/√2`, `Q = x`, `P = −i d/dx`). On the Fock
  side creation is multiplication by `ζ` and annihilation is `d/dζ`.
- **The oscillator evolution.** As in QuantumHarmonicOscillator's Conventions, `H = ½(P² + Q²)`
  and `e^{−itH}` enters as a bounded operator `U` on `L²(ℝ)` with `U hₙ = e^{−it(n+½)} hₙ` for every
  `n`; such a `U` exists and is unique.

## Layer 1: Taylor coefficients and the reproducing kernel

This layer is the analysis of the Gaussian space of entire functions that Layer 2 uses: square
integrability read off the Taylor coefficients, and evaluation at a point as an inner product. Its
two theorems are the one-variable, Gaussian case of the reproducing-kernel theory of holomorphic
`L²` spaces (Hall, §2) and are meant for any consumer that needs pointwise control of Fock-space
functions.

### 1.1 Taylor coefficients and the norm

Prove `memLp_two_fockMeasure_iff`: for entire `G`,
- `G` is square integrable for `γ` exactly when `Σ n! |aₙ(G)|²` converges, and
- if `G` is square integrable, `Σ n! |aₙ(G)|² = ∫ |G|² dγ` (as a `HasSum`).

(Proved here; Hall, §3.2, Step 2, computes `‖ζⁿ‖² = n!`.)

*Needs:* Mathlib `Complex.hasSum_taylorSeries_of_entire`, `integral_comp_polarCoord_symm`,
`Complex.volume_preserving_equiv_real_prod`, `integral_withDensity_eq_integral_toReal_smul`;
Tau Ceti `TauCeti.Probability.properComplexGaussianScalar_eq_withDensity`,
`TauCeti.Probability.integral_norm_rpow_properComplexGaussianScalar`.

**Checks.**
- `‖ζⁿ‖² = n!` for `n ≤ 5`, and `⟨ζ³, ζ²⟩ = 0`, by the polar-coordinate integrals.
- `G(ζ) = e^{ζ²/4}`: `aₙ` vanishes for odd `n` and `a_{2k} = 4^{−k}/k!`, so
  `Σ n! |aₙ|² = Σ_k (2k)!/(16^k (k!)²) = (1 − 1/4)^{−1/2} = 2/√3`; directly,
  `∫ |e^{ζ²/4}|² dγ = π⁻¹ ∫ e^{−x²/2} dx ∫ e^{−3y²/2} dy = 2/√3`.
- `G(ζ) = e^{ζ²/2}` is not square integrable: `|G|² e^{−|ζ|²} = e^{−2y²}` for `ζ = x + iy` does
  not depend on `x`, and the series has terms `(2k)!/(4^k (k!)²) ~ (πk)^{−1/2}`.

Route. Write `aₙ = aₙ(G)`. In polar coordinates (`integral_comp_polarCoord_symm`, with
`Complex.volume_preserving_equiv_real_prod`, the density of `γ` from
`TauCeti.Probability.properComplexGaussianScalar_eq_withDensity`, and
`integral_withDensity_eq_integral_toReal_smul`), `∫_{|ζ|<R} |G|² dγ` is
`π⁻¹ ∫_0^R r e^{−r²} ∫_0^{2π} |G(re^{iθ})|² dθ dr`. On the circle of radius `r` the Taylor series
`Σ aₙ rⁿ e^{inθ}` converges absolutely and uniformly, so the inner integral is `2π Σ |aₙ|² r^{2n}`
(orthogonality of `e^{inθ}` on `[0, 2π]`). All terms are nonnegative, so by monotone convergence in
`r` and then in `R`, `∫ |G|² dγ = Σ |aₙ|² · 2 ∫_0^∞ r^{2n+1} e^{−r²} dr` in `[0, ∞]`. The same polar
computation for `|ζ|^{2n}` shows `2 ∫_0^∞ r^{2n+1} e^{−r²} dr = ∫ |ζ|^{2n} dγ`, which is
`Γ(n + 1) = n!` (`TauCeti.Probability.integral_norm_rpow_properComplexGaussianScalar` at `r = 2n`).
`G` is continuous, so it is square integrable exactly when this extended sum is finite, which gives
both clauses.

Polarization. For entire square-integrable `F₁`, `F₂`, apply the second clause to the entire
square-integrable `F₁ + iᵏ F₂` (`k = 0, 1, 2, 3`) and use the polarization identity on both sides:
`⟨F₁, F₂⟩ = Σ n! conj(aₙ(F₁)) aₙ(F₂)`, an absolutely convergent series. In particular
`⟨ζᵐ, F⟩ = m! a_m(F)`. Layers 1–2 use this consequence of 1.1 under the name "polarization of 1.1".

### 1.2 The reproducing kernel and the sharp bound

Define `fockKernel w`, the class in `L²(γ)` of `K_w(ζ) = e^{ζ w̄}`. Prove `fockKernel_spec`: let
`F ∈ L²(γ)` agree almost everywhere with an entire function `G`. Then for every `w`,
- `⟨K_w, F⟩ = G(w)`;
- `‖K_w‖ = e^{|w|²/2}`;
- `|G(w)| ≤ e^{|w|²/2} ‖F‖`;
- equality holds in the bound exactly when `F = c K_w` for some `c ∈ ℂ`.

(Hall, Theorem 3.4 at `d = 1`, `t = 1`, for the kernel and the bound, and Theorem 2.3, Point 5,
for optimality; the route is proved here.)

*Needs:* 1.1; Mathlib `norm_inner_le_norm`, `norm_inner_eq_norm_iff`.

**Checks.**
- `w = 0`: `K_0 = 1` and `⟨1, G⟩ = G(0)`; for `G(ζ) = ζ² + 3` the integral is `3`.
- The conjugate is in the right place: for `G(ζ) = ζ` and `w = i`, `⟨K_w, G⟩ = i = G(i)`, while
  `ζ ↦ e^{ζw}` in place of `K_w` gives `−i`.
- Holomorphy cannot be dropped: `G(ζ) = ζ̄` is square integrable, `⟨K_w, G⟩ = 0` for every `w`
  (every term `∫ ζ̄ⁿ⁺¹ dγ` vanishes), but `G(w) = w̄`.
- `G(ζ) = ζ` and `|w| = 1`: `|G(w)| = 1 < e^{1/2} = e^{|w|²/2} ‖G‖`, strict because `ζ` is not a
  multiple of `K_w`.

Route. `G` is square integrable because `F` is. The partial sums `Σ_{n≤N} (w̄ⁿ/n!) ζⁿ` are
orthogonal sums with `‖w̄ⁿ ζⁿ/n!‖² = |w|^{2n}/n!` (1.1 at `G = ζⁿ` and polarization of 1.1), so they
form a Cauchy sequence in `L²(γ)`; a subsequence converges almost everywhere, and pointwise they
converge to `e^{ζ w̄}`. Hence `K_w` is square integrable (so `fockKernel w` is its class),
`‖K_w‖² = Σ |w|^{2n}/n! = e^{|w|²}`, and by continuity of the inner product and polarization of
1.1, `⟨K_w, F⟩ = Σ (wⁿ/n!) ⟨ζⁿ, G⟩ = Σ wⁿ aₙ(G) = G(w)`. The bound is Cauchy–Schwarz
(`norm_inner_le_norm`). For the equality case: if `F = 0` both sides are `0` and `F = 0 · K_w`;
otherwise `K_w ≠ 0` and `norm_inner_eq_norm_iff` says equality holds exactly when `F` is a nonzero
multiple of `K_w`; conversely `F = c K_w` gives `|G(w)| = |c| e^{|w|²} = e^{|w|²/2} ‖F‖`.

### Examples

- `⟨K_z, K_w⟩ = K_w(z) = e^{z w̄}` by 1.2 applied to `G = K_w`: the kernel `e^{z w̄}` of Hall,
  Theorem 3.4.
- Locally uniform convergence: if `Gₖ → G` in `L²(γ)` with all `Gₖ`, `G` entire, then 1.2 applied
  to `Gₖ − G` gives `sup_{|w| ≤ R} |Gₖ(w) − G(w)| ≤ e^{R²/2} ‖Gₖ − G‖ → 0`.

### Dependencies

1.1 needs Mathlib and Tau Ceti's complex Gaussian law; 1.2 needs 1.1.

## Layer 2: creation and annihilation

This layer shows that multiplication by `ζ` and `d/dζ`, on the entire functions where they stay
square integrable, are adjoint to each other and share one domain, which is the content of
Bargmann's choice of the Gaussian inner product (Hall, §6.1). It is meant for consumers that need
the Fock picture of the oscillator's ladder operators with exact domains.

### 2.1 The common domain

Prove `memLp_mul_iff_memLp_deriv`: for entire `G`,
- `ζG` is square integrable exactly when `G′` is;
- if `G′` is square integrable, then `G` is square integrable and `‖ζG‖² = ‖G′‖² + ‖G‖²`.

(Proved here.)

*Needs:* 1.1.

**Checks.**
- `G = ζⁿ`, `n ≥ 1`: `‖ζⁿ⁺¹‖² = (n+1)! = n · n! + n! = ‖n ζⁿ⁻¹‖² + ‖ζⁿ‖²`.
- Holomorphy cannot be dropped: `G(ζ) = ζ̄` is antiholomorphic, so its derivative
  `∂G/∂ζ = ½(∂_x − i∂_y)G` is `0`, and `‖ζ ζ̄‖² = ∫ |ζ|⁴ dγ = 2` while `‖∂G/∂ζ‖² + ‖ζ̄‖² = 1`.

Route. The Taylor coefficients are `a₀(ζG) = 0`, `aₙ₊₁(ζG) = aₙ(G)` and `aₙ(G′) = (n+1) aₙ₊₁(G)`.
By 1.1, `ζG` is square integrable exactly when `Σ_m (m+1)! |a_m|²` converges, and `G′` exactly
when `Σ_n n! (n+1)² |aₙ₊₁|² = Σ_{m≥1} m · m! |a_m|²` converges (`a_m = a_m(G)`). For `m ≥ 1`,
`m · m! ≤ (m+1)! ≤ 2 m · m!`, and the `m = 0` terms are finite, so the two series converge
together. If they do, `Σ m! |a_m|² ≤ |a₀|² + Σ m · m! |a_m|²` converges, so `G` is square
integrable, and `(m+1)! = m · m! + m!` together with the sums of 1.1 gives the identity.

### 2.2 Adjointness

Prove `integral_conj_mul_mul_eq_integral_conj_mul_deriv`: for entire `G`, `H` with `ζG` and `H′`
square integrable, `∫ conj(ζG) H dγ = ∫ conj(G) H′ dγ`. (Hall, Theorem 6.1, at `ħ = 1` and `d = 1`,
stated there without domains; Hall, Exercise 6.1, outlines the route below. Proved here.)

*Needs:* 1.1, 2.1; Mathlib `MemLp.integrable_mul`.

**Checks.**
- `G = 1`, `H = ζ`: both sides are `1`.
- The weight matters: for the probability measure `2π⁻¹ e^{−2|ζ|²} dζ`, `⟨ζ, ζ⟩ = ½`
  while `⟨1, 1⟩ = 1`, so `G = 1`, `H = ζ` violates the identity.

Route. By 2.1 `G` and `H` are square integrable, so both integrands are integrable (Hölder,
`MemLp.integrable_mul`). By polarization of 1.1 and the coefficients in the route of 2.1,
`⟨ζG, H⟩ = Σ_n (n+1)! conj(aₙ(G)) aₙ₊₁(H)` and
`⟨G, H′⟩ = Σ_n n! conj(aₙ(G)) (n+1) aₙ₊₁(H)`, the same series.

### 2.3 The adjoint of creation

Prove `deriv_eq_of_forall_integral_conj_pow_mul`: if `H` and `K` are entire and square integrable
and `∫ conj(ζⁿ⁺¹) H dγ = ∫ conj(ζⁿ) K dγ` for every `n`, then `K = H′`; in particular `H′` is
square integrable. So the adjoint of multiplication by `ζ`, restricted to the polynomials, is
`d/dζ` on the largest domain within the Segal–Bargmann space (2.2 gives the converse inclusion).
(Proved here.)

*Needs:* 1.1.

**Checks.**
- Holomorphy of `K` cannot be dropped: `H = 0` and `K(ζ) = ζ̄²` satisfy the hypothesis (every
  `∫ ζ̄ⁿ⁺² dγ` vanishes) while `K ≠ 0 = H′`.

Route. By polarization of 1.1, the left side is `(n+1)! aₙ₊₁(H)` and the right side `n! aₙ(K)`, so
`aₙ(K) = (n+1) aₙ₊₁(H) = aₙ(H′)` for every `n`, and two entire functions with the same Taylor
coefficients at `0` are equal (`Complex.hasSum_taylorSeries_of_entire`).

### Examples

- QuantumHarmonicOscillator 1.1–1.2 apply to the polynomials `V = ℂ[ζ]` with the inner product of
  `L²(γ)`, `a = d/dζ` and `b = ζ`: `⟨a P, Q⟩ = ⟨P, b Q⟩` by 2.2 (with the roles of the two slots
  exchanged by conjugation), and `ab − ba = 1` by the product rule. There `ker a` is the constants,
  so the vacuum towers give `‖ζⁿ‖² = n! ‖1‖² = n!`, as in 1.1, and the eigenspaces of `ζ d/dζ` are
  the lines `ℂ ζⁿ`.
- Coherent states are the eigenvectors of annihilation: for entire square-integrable `G` with
  `G′ = αG`, `G = G(0) e^{αζ}`, the multiple `G(0) K_ᾱ` of a kernel function; multiplication by `ζ`
  has no eigenvector (`(ζ − λ) G = 0` forces `G = 0`).

### Dependencies

2.1 and 2.3 need 1.1; 2.2 needs 1.1 and 2.1. The first Example uses QuantumHarmonicOscillator
1.1–1.2.

## Layer 3: the Bargmann transform and coherent states

This layer reads the Bargmann transform of SpecialFunctionsAffineHeisenbergGroups 3.4 pointwise,
as an explicit entire function, and develops the coherent states on the line. It is meant for
consumers of coherent states in quantum optics and phase-space analysis (Husimi functions,
anti-Wick quantization) and for transferring statements between `L²(ℝ)` and the Fock picture.

### 3.1 The transform at every point

Define `bargmannTransform` and `coherentState` as in the Conventions. Prove
`bargmannTransform_spec`: for every `f ∈ L²(ℝ)`,
- for every `ζ`, `u ↦ G_ζ(u) f(u)` is integrable;
- `Bf(ζ) = e^{|ζ|²/2} ⟨ψ_ζ̄, f⟩` for every `ζ`;
- `|Bf(ζ)| ≤ e^{|ζ|²/2} ‖f‖₂` for every `ζ`;
- `Bf` is entire.

(Hall, Theorem 6.2, Point 1, at `ħ = 1`, for convergence and holomorphy; Hall, §10.2, (10.7),
gives the coherent-state form for the invariant form of the transform, and the form for `B` is
proved here.)

*Needs:* Tau Ceti `TauCeti.coherentState`, `TauCeti.memLp_two_coherentState`; Mathlib
`integral_cexp_quadratic`, `MemLp.integrable_mul`, `Complex.exp_conj`,
`hasDerivAt_integral_of_dominated_loc_of_deriv_le`.

**Checks.**
- `B h₀ = 1`, `B h₁ = ζ`, `B h₂ = ζ²/√2` (Gaussian integrals, for real `ζ` and then for all `ζ`
  since both sides are entire).
- The sign of `ζ²/2` in the kernel: with `+ζ²/2` the transform of `h₀` would be `e^{ζ²}`, which is
  not square integrable for `γ`: `|e^{ζ²}|² e^{−|ζ|²} = e^{x² − 3y²}` for `ζ = x + iy`.
- The bound at `f = h₀`: `|B h₀(ζ)| = 1 ≤ e^{|ζ|²/2}`, with equality only at `ζ = 0`, where `h₀` is
  `ψ_0`.

Route. The kernel `G_ζ` is square integrable (`TauCeti.memLp_two_coherentState`). For
`ζ = x + iy`, `|G_ζ(u)|² = π^{−1/2} exp(−u² + 2√2 x u − (x² − y²))`, so by
`integral_cexp_quadratic`, `∫ |G_ζ(u)|² du = e^{2x² − (x² − y²)} = e^{|ζ|²}`: the kernel has norm
`e^{|ζ|²/2}` in `L²(du)`. Hölder (`MemLp.integrable_mul`) gives integrability and the bound. For
real `u`, `conj(G_ζ̄(u)) = G_ζ(u)` (`Complex.exp_conj`), so
`⟨ψ_ζ̄, f⟩ = e^{−|ζ|²/2} ∫ G_ζ(u) f(u) du`. For holomorphy at `ζ₀`, differentiate under
the integral (`hasDerivAt_integral_of_dominated_loc_of_deriv_le` on the ball `|ζ − ζ₀| < 1`): the
`ζ`-derivative of the integrand is `(√2 u − ζ) G_ζ(u) f(u)`, bounded there by
`C (1 + |u|) e^{−u²/2 + √2 (|ζ₀| + 1)|u|} |f(u)|`, the product of two `L²` functions.

### 3.2 Coherent states in the Hermite basis

Prove `hasSum_coherentState`: for every `α ∈ ℂ`,
- `ψ_α = Σ e^{−|α|²/2} (αⁿ/√(n!)) hₙ` in `L²(ℝ)`;
- `‖ψ_α‖ = 1`;
- `|⟨hₙ, ψ_α⟩|² = e^{−|α|²} |α|^{2n}/n!` for every `n`;
- `⟨ψ_α, ψ_β⟩ = exp(−|α|²/2 − |β|²/2 + ᾱβ)` for every `β`.

(Proved here. Tau Ceti has the expansion of `G_α` at every point, which the route uses; the
first clause is its form in `L²(ℝ)` for the normalised state.)

*Needs:* Tau Ceti `TauCeti.hasSum_hermiteFunction_mul_pow`, `TauCeti.memLp_two_coherentState`,
`TauCeti.hermiteFunction`, `TauCeti.hermiteFunctionLp`, `TauCeti.coeFn_hermiteFunctionLp`,
`TauCeti.hermiteHilbertBasis`, `TauCeti.coe_hermiteHilbertBasis`; Mathlib
`HilbertBasis.tsum_inner_mul_inner`, `NormedSpace.expSeries_div_hasSum_exp`, `Complex.exp_eq_exp_ℂ`.

**Checks.**
- `α = 0`: `ψ_0 = h₀ = π^{−1/4} e^{−u²/2}`, and the distribution is the point mass at `n = 0`.
- The Poisson law: `Σ e^{−s} sⁿ/n! = 1` and `Σ n e^{−s} sⁿ/n! = s` with `s = |α|²`.
- `|⟨ψ_α, ψ_β⟩|² = e^{−|α − β|²}`, since `2 Re(−|α|²/2 − |β|²/2 + ᾱβ) = −|α − β|²`.
- `ψ_α` is a Gaussian, hence a Schwartz function, and `(u + d/du) ψ_α = √2 α ψ_α`: it is an
  eigenvector of `a = (u + d/du)/√2` with eigenvalue `α`.

Route. Tau Ceti's `TauCeti.hasSum_hermiteFunction_mul_pow` gives `Σ hₙ(u) αⁿ/√(n!) = G_α(u)` for
every real `u`. The coefficients `αⁿ/√(n!)` are square summable (`Σ |α|^{2n}/n! = e^{|α|²}`) and the
`hₙ` are orthonormal (`TauCeti.hermiteHilbertBasis`, `TauCeti.coe_hermiteHilbertBasis`), so
`Σ (αⁿ/√(n!)) hₙ` converges in `L²(ℝ)`; a subsequence of the partial sums converges almost
everywhere (`TauCeti.coeFn_hermiteFunctionLp`), so the `L²` sum is the class of `G_α`. Multiplying
by `e^{−|α|²/2}` gives the first clause, the orthonormal expansion gives
`‖ψ_α‖² = e^{−|α|²} e^{|α|²} = 1` and `⟨hₙ, ψ_α⟩ = e^{−|α|²/2} αⁿ/√(n!)`, and Parseval
(`HilbertBasis.tsum_inner_mul_inner`) gives `⟨ψ_α, ψ_β⟩ = e^{−|α|²/2 − |β|²/2} Σ (ᾱβ)ⁿ/n!`, an
exponential series (`NormedSpace.expSeries_div_hasSum_exp`, `Complex.exp_eq_exp_ℂ`).

### 3.3 The resolution of the identity

Prove `inner_eq_integral_coherentState`: for `f, g ∈ L²(ℝ)`, `α ↦ ⟨f, ψ_α⟩⟨ψ_α, g⟩` is integrable
for Lebesgue measure on `ℂ` and `⟨f, g⟩ = π⁻¹ ∫ ⟨f, ψ_α⟩⟨ψ_α, g⟩ dα`. (Hall, §10.2, (10.10), for the
invariant form of the transform, attributed in Hall, §6.4, to Klauder (1960); proved here for `B`
by the same argument.)

*Needs:* 3.1; SpecialFunctionsAffineHeisenbergGroups 3.4 (`bargmann_spec`); Tau Ceti
`TauCeti.Probability.properComplexGaussianScalar_eq_withDensity`; Mathlib
`LinearIsometryEquiv.measurePreserving`, `Complex.conjLIE`,
`integral_withDensity_eq_integral_toReal_smul`, `LinearIsometry.inner_map_map`.

**Checks.**
- `f = g = h₀`: `⟨h₀, ψ_α⟩ = e^{−|α|²/2}`, and `π⁻¹ ∫ e^{−|α|²} dα = 1`; the normalisation
  `(2π)⁻¹` instead of `π⁻¹` would give `½`.
- `f = h₀ + h₁`, `g = h₁ + i h₂`: with the coefficients of 3.2 the integrand is
  `e^{−|α|²}(1 + α)(ᾱ + i ᾱ²/√2)`, whose integral over `ℂ` is `π`, and `⟨f, g⟩ = 1`.

Route. By 3.1, `⟨ψ_α, g⟩ = e^{−|α|²/2} Bg(ᾱ)` and `⟨f, ψ_α⟩ = e^{−|α|²/2} conj(Bf(ᾱ))`, so the
integrand is `e^{−|α|²} conj(Bf(ᾱ)) Bg(ᾱ)`. Conjugation preserves Lebesgue measure on `ℂ`
(`LinearIsometryEquiv.measurePreserving` for `Complex.conjLIE`), and
`π⁻¹ e^{−|ζ|²} dζ = dγ` (`TauCeti.Probability.properComplexGaussianScalar_eq_withDensity`,
`integral_withDensity_eq_integral_toReal_smul`), so the claim is that
`conj(Bf) Bg` is `γ`-integrable with `∫ conj(Bf) Bg dγ = ⟨f, g⟩`.
SpecialFunctionsAffineHeisenbergGroups 3.4 (`bargmann_spec`) gives a linear isometry
`B̃ : L²(ℝ) → L²(γ)` with `B̃ f = Bf` almost everywhere for every `f` (its Fock measure is
Lebesgue measure with density `π⁻¹ e^{−|ζ|²}`, so it is `γ`, and its Bargmann kernel
`π^{−1/4} exp(−ζ²/2 + √2 ζu − u²/2)` is `G_ζ(u)`, since `π^{−1/4} = 1/√√π`); so `Bf`, `Bg` are
square integrable, the product is integrable, and the integral is
`⟨B̃ f, B̃ g⟩ = ⟨f, g⟩` (`LinearIsometry.inner_map_map`).

### 3.4 The ladder operators

Prove `bargmannTransform_ladder`: for a complex Schwartz function `ψ`,
`B((uψ + ψ′)/√2) = (Bψ)′` and `B((uψ − ψ′)/√2) = ζ Bψ`, as functions on `ℂ`. (Hall, Theorem 6.2,
Point 3, at `ħ = 1`, in the form (6.4) for smooth rapidly decreasing functions; proved here.)

*Needs:* 3.1; Mathlib `integral_mul_deriv_eq_deriv_mul`,
`hasDerivAt_integral_of_dominated_loc_of_deriv_le`, `SchwartzMap`.

**Checks.**
- `ψ = h₀`: `a h₀ = 0` and `(B h₀)′ = 1′ = 0`; `a† h₀ = h₁` and `B h₁ = ζ = ζ · B h₀`.
- On the Hermite functions, Tau Ceti's `TauCeti.hermiteAnnihilationCLM_apply_hermiteSchwartzMap`
  (`a hₙ = √n hₙ₋₁`) and `B hₙ = ζⁿ/√(n!)` (3.1 with 3.2) agree with
  `d/dζ (ζⁿ/√(n!)) = √n ζⁿ⁻¹/√((n−1)!)`.

Route. Write `K(ζ, u) = G_ζ(u)`, so `∂_u K = (√2 ζ − u) K` and `∂_ζ K = (√2 u − ζ) K`.
Integration by parts on `ℝ` (`integral_mul_deriv_eq_deriv_mul`; `Kψ` tends to `0` at `±∞`) gives
`∫ K ψ′ du = −∫ (√2 ζ − u) K ψ du`. Differentiation under the integral
(`hasDerivAt_integral_of_dominated_loc_of_deriv_le` on `|ζ − ζ₀| < 1`, where the `ζ`-derivative
of the integrand is bounded by `C (1 + |u|) e^{−u²/2 + √2 (|ζ₀| + 1)|u|} |ψ(u)|`, an integrable
function) gives `(Bψ)′(ζ) = ∫ (√2 u − ζ) K ψ du`. Hence
`B((uψ + ψ′)/√2) = ∫ (√2 u − ζ) K ψ du = (Bψ)′` and `B((uψ − ψ′)/√2) = ∫ ζ K ψ du = ζ Bψ`.

### 3.5 The oscillator evolution

Prove `bargmannTransform_evolution`: for real `t` and a bounded operator `U` on `L²(ℝ)` with
`U hₙ = e^{−it(n+½)} hₙ` for every `n`,
- `B(Uf)(ζ) = e^{−it/2} Bf(e^{−it} ζ)` for every `f ∈ L²(ℝ)` and every `ζ`;
- `U ψ_α = e^{−it/2} ψ_{e^{−it} α}` for every `α`.

(Hall, §10.2, notes that coherent states behave simply under the oscillator evolution; the
statement and route are proved here.)

*Needs:* 3.1, 3.2; Tau Ceti `TauCeti.hasSum_integral_mul_hermiteFunction_mul_pow`,
`TauCeti.integral_hermiteFunction_mul_hermiteFunction`, `TauCeti.hermiteHilbertBasis`,
`TauCeti.coe_hermiteHilbertBasis`; Mathlib `HilbertBasis.dense_span`, `ContinuousLinearMap.ext_on`.

**Checks.**
- `t = 2π`: `e^{−2πi(n+½)} = −1`, so `U = −1`, and the formula reads `B(−f)(ζ) = −Bf(ζ)`.
- `t = π`: `e^{−iπ(n+½)} = −i(−1)ⁿ`, so `B(Uf)(ζ) = −i Bf(−ζ)`; this is parity, `Uf(u) = −i f(−u)`,
  since `G_ζ(−u) = G_{−ζ}(u)`.
- The direction of rotation: at `t = π/2` and `f = h₁`, `B(U h₁)(ζ) = e^{−3iπ/4} ζ`, which is
  `e^{−it/2} (e^{−it} ζ)`; `e^{−it/2} (e^{it} ζ)` would give `e^{iπ/4} ζ`.

Route. First, `B hₙ(ζ) = ζⁿ/√(n!)` for every `ζ`: Tau Ceti's
`TauCeti.hasSum_integral_mul_hermiteFunction_mul_pow` at the square-integrable `f = hₙ` gives
`B hₙ(ζ) = Σ_m (∫ hₙ h_m du) ζᵐ/√(m!)`, and `∫ hₙ h_m du` is `1` for `m = n` and `0` otherwise
(`TauCeti.integral_hermiteFunction_mul_hermiteFunction`). Fix `ζ`. By
3.1 the maps `f ↦ B(Uf)(ζ)` and `f ↦ e^{−it/2} Bf(e^{−it} ζ)` are continuous linear functionals
on `L²(ℝ)`, and on `hₙ` both give `e^{−it(n+½)} ζⁿ/√(n!)`. The span of the `hₙ` is dense
(`HilbertBasis.dense_span` with `TauCeti.coe_hermiteHilbertBasis`), so they agree
(`ContinuousLinearMap.ext_on`). For the coherent states, apply the bounded `U` to the expansion of
3.2: `U ψ_α = Σ e^{−|α|²/2} (αⁿ/√(n!)) e^{−it(n+½)} hₙ`, which equals
`e^{−it/2} Σ e^{−|α|²/2} ((e^{−it} α)ⁿ/√(n!)) hₙ` and so, by 3.2 at `e^{−it} α` (of modulus
`|α|`), is `e^{−it/2} ψ_{e^{−it}α}`.

### Examples

- `B ψ_α = e^{−|α|²/2} e^{αζ}`: by 3.1 and 3.2,
  `B ψ_α(ζ) = e^{|ζ|²/2} ⟨ψ_ζ̄, ψ_α⟩ = e^{|ζ|²/2} e^{−|ζ|²/2 − |α|²/2 + ζα}`. So `B` carries the
  coherent states to the normalised kernel functions `e^{−|α|²/2} K_ᾱ` of 1.2.
- Relation to SpecialFunctionsAffineHeisenbergGroups 3.4: by `bargmann_spec` the class of
  `bargmannTransform f` in `L²(γ)` is the image of `f` under that roadmap's Bargmann isometry, and
  by 3.1 it is the entire representative of that class.
- The rotation of QuantumHarmonicOscillator 4.2 in the Fock picture: with
  `(R F)(ζ) = e^{−it/2} F(e^{−it} ζ)`, 3.5 says `B U = R B`, and the chain rule gives
  `(R F)′ = e^{−it} R(F′)`; with 3.4 this is the Fock form of `U* a U = e^{−it} a`, which on the
  Hermite basis reads `e^{it(n−½)} e^{−it(n+½)} √n hₙ₋₁ = e^{−it} √n hₙ₋₁`.
- Husimi distribution: for a unit vector `f`, `α ↦ π⁻¹ |⟨ψ_α, f⟩|²` is a probability density on `ℂ`
  (3.3 with `g = f`), equal to `π⁻¹ e^{−|α|²} |Bf(ᾱ)|²` by 3.1.

### Dependencies

3.1 needs Tau Ceti's generating function of the Hermite functions; 3.2 needs Tau Ceti's Hermite
functions and their generating function; 3.3 needs 3.1 and SpecialFunctionsAffineHeisenbergGroups
3.4; 3.4 needs 3.1; 3.5 needs 3.1, 3.2 and Tau Ceti's Hermite functions and their generating
function. Layer 3 does not use Layers 1–2.

## Scope and ownership

Owned here: the Taylor-coefficient description of the Gaussian space of entire functions on `ℂ`
(1.1), its reproducing kernel with the sharp bound on point evaluations (1.2), the common domain,
adjointness and maximality of creation and annihilation on it (Layer 2), the Bargmann transform as
an entire function at every point and its intertwining of the ladder operators, the coherent states
on the line with their Hermite expansion, Poisson law, overlaps and resolution of the identity, and
the oscillator evolution in the Bargmann picture (Layer 3).

Already in the library or on main, and used rather than restated:
- SpecialFunctionsAffineHeisenbergGroups 3.4: the Fock measure (Tau Ceti's
  `TauCeti.Probability.properComplexGaussianScalar`, used here) and the Bargmann kernel (the
  function `TauCeti.coherentState` of Tau Ceti, used here), the orthonormality of
  `ζⁿ/√(n!)` and the description of their closed span as the
  square-integrable entire functions (`fockSpace_spec`), and the Bargmann transform as an isometry
  of `L²(ℝ)` onto that span with `B hₙ = ζⁿ/√(n!)` and its Heisenberg covariance (`bargmann_spec`,
  used in 3.3). Its Examples to 3.4 describe coherent states as `U(g) h₀`, and its Layer 4 the
  oscillator group on the Fock space, with the rotations `F(ζ) ↦ F(e^{iα} ζ)` (4.1); neither is
  restated here. Its statement of `bargmann_spec` notes that the kernel integral converges at every
  `ζ`; 3.1 states that convergence together with the bound, the coherent-state form and
  holomorphy. 3.4 is the infinitesimal form of the Heisenberg covariance in `bargmann_spec`, proved
  directly on Schwartz functions; 3.5 identifies `e^{−itH}` under `B` with a rotation of the Fock
  picture, which that roadmap does not state.
- ThetaKernelsForUnitaryDualPairs §3.45: the Fock model and the Bargmann transform of a real
  symplectic space of any dimension, its `K`-types, and the Bargmann transforms of tempered
  distributions with their growth bounds. Its item (iv) uses the coefficient pairing
  `⟨F, z^κ⟩ = κ! π^{−|κ|} conj(f_κ)` in its normalisation `e^{−π|z|²}`; the one-variable pairing
  here is the polarization of 1.1, proved inline. Its item (ii) gives the action of the lift of
  `exp(θJ)` on the Fock model, `G ↦ det_J^{−1/2} · G ∘ k⁻¹`; 3.5 is the one-variable rotation for
  the operator `U` of the Conventions in the normalisation of `B`, proved from the Hermite
  expansion, and the identification of `U` with that lift is not made here.
- Mathlib's `RKHS` (`Mathlib/Analysis/InnerProductSpace/Reproducing.lean`): the abstract theory of
  reproducing-kernel Hilbert spaces of functions. 1.2 computes the kernel of this one space, whose
  elements are here classes in `L²(γ)` with an entire representative, and does not use it.
- Tau Ceti (from the completed roadmap OrthogonalL2Bases): the Hermite functions, their Hilbert
  basis and expansion, and the ladder operators on real Schwartz space.
- Tau Ceti's standard proper complex Gaussian law
  (`Probability/Distributions/Gaussian/ProperComplex/`): the measure `γ`, its density
  `π⁻¹ e^{−|ζ|²}`, and its absolute moments `∫ |ζ|^r dγ = Γ(1 + r/2)` for `r > −2`, which give
  `‖ζⁿ‖² = n!` in 1.1.
- Tau Ceti's generating function of the Hermite functions
  (`Analysis/SpecialFunctions/Hermite/Function/GeneratingFunction.lean`): the kernel
  `TauCeti.coherentState`, its square integrability, its expansion `Σ hₙ(u) αⁿ/√(n!) = G_α(u)` at
  every real `u` (`TauCeti.hasSum_hermiteFunction_mul_pow`) and the termwise integrated form
  `Σ (∫ f hₙ) αⁿ/√(n!) = ∫ f G_α` for square-integrable `f`
  (`TauCeti.hasSum_integral_mul_hermiteFunction_mul_pow`). These give the kernel of 3.1, the
  pointwise expansion behind the first clause of 3.2, and `B hₙ = ζⁿ/√(n!)` in 3.5; 3.2 states the
  expansion in `L²(ℝ)` together with the norm, the number distribution and the overlaps.
- Tau Ceti's Fock model (`Analysis/HeisenbergModel/Fock/`): for signs `ε` on a finite set `ι`, the
  Fock space `TauCeti.Fock.FockSpace` of the Weil representation of `U(ε)`, a Banach space, for the
  `L¹` norm of `π^{−|ι|} dx`, of integrable functions on `ι → ℂ` reproduced by the Gaussian kernel.
  Its polynomial vectors `x ↦ P(ζ(x)) e^{−|x|²/2}`, with `ζ(x)ᵢ = conj(xᵢ)` where `εᵢ = 1`, are
  dense (`TauCeti.Fock.denseRange_polyVector`); the monomial vectors are orthogonal with
  `⟨X^μ, X^μ⟩ = μ!` (`TauCeti.Fock.innerSL_polyVector_monomial`); multiplication by `Xᵢ` is
  adjoint to `∂ᵢ` on them (`TauCeti.Fock.innerSL_polyVector_X_mul`); and evaluation at a point is
  the pairing with a translate of the vacuum
  (`TauCeti.ReproducingModel.innerSL_heisenbergRep_vacuum`).
  For one variable of sign `1`, the vector of a polynomial `P` has the pairings of `P` in `L²(γ)`
  (substitute `ζ = x̄`). Those results concern polynomials and the elements of that space; 1.1,
  1.2 and Layer 2 concern every entire function square integrable for `γ`, with exact domains, and
  do not use the model.
- WeilRepresentationsOnBanachSpacesOfData §10.3: the Hilbert space of entire functions on `ℂ^ι`
  square integrable for `π^{−|ι|} e^{−|z|²} dz`, the map from Tau Ceti's Fock model onto its
  subspace of entire functions integrable against `e^{−|z|²/2}`, the reproducing formula on that
  subspace, its density, and the orthonormal basis of normalised monomials. It does not state the
  Taylor-coefficient criterion of 1.1, the reproducing formula and sharp bound of 1.2 for every
  square-integrable entire function, or the domain statements of Layer 2.
- QuantumHarmonicOscillator: the abstract ladder theorem (1.1–1.2), instantiated in an Example of
  Layer 2, and the description of `e^{−itH}` by `U hₙ = e^{−it(n+½)} hₙ` in its Conventions, which
  is the hypothesis of 3.5; its Mehler kernels and Heisenberg rotation are not restated.
- QuantumFoundations §4.2 (uncertainty relations and their Gaussian minimisers) and §9.2 (the
  closed ladder operators on `L²(ℝ)`).

Not treated here: Landau levels and the lowest Landau level; several complex variables (Tau Ceti's
Fock model, ThetaKernelsForUnitaryDualPairs §3.45);
weighted and `L^p` Fock spaces; Toeplitz operators and Berezin quantization; anti-Wick ordering
beyond the Husimi Example; sampling and interpolation in Fock spaces; the Stone–von Neumann theorem
(MetaplecticAutomorphicForms §1.2); squeezed states.

Related formal work. The Lean development accompanying Bertolini, de Dios Pont, Pineau, Ramos and
Taylor's work on phase retrieval (github.com/susannabertolini/PhaseRetrieval) defines the Fock norm
of polynomials and computes it in polar coordinates. physlib (leanprover-community/physlib) has the
quantum harmonic oscillator and, in `PhyslibAlpha/QuantumMechanics/QuantumHarmonicOscillator.lean`,
coherent states in the number basis: the sequences `e^{−|α|²/2} αⁿ/√(n!)`, in `ℓ²`, with their
Poisson number distribution and their characterisation as the eigenvectors of the annihilation
operator on sequences. A search of physlib found no Gaussian space of entire functions and no
Bargmann transform. The coherent states here are functions in `L²(ℝ)`, and 3.2 identifies their
Hermite coefficients with those sequences. Nothing here is taken from either development.

## Exact supplier contracts

### From Mathlib

- `MemLp`, `Lp`, `MemLp.toLp`, `Measure.withDensity`,
  `integral_withDensity_eq_integral_toReal_smul`,
  `integral_comp_polarCoord_symm`, `Complex.volume_preserving_equiv_real_prod`,
  `LinearIsometryEquiv.measurePreserving`, `Complex.conjLIE` (1.1, 3.3).
- `Complex.hasSum_taylorSeries_of_entire` (for entire `f`, `f z = Σ (n!)⁻¹ (z − c)ⁿ f⁽ⁿ⁾(c)`),
  `iteratedDeriv`, `deriv`, `Differentiable` (1.1, 2.3).
- `norm_inner_le_norm`; `norm_inner_eq_norm_iff` (for nonzero `x`, `y`,
  `|⟨x, y⟩| = ‖x‖‖y‖` iff `y = r x` with `r ≠ 0`) (1.2).
- `MemLp.integrable_mul` (Hölder), `integral_cexp_quadratic`, `Complex.exp_conj`,
  `hasDerivAt_integral_of_dominated_loc_of_deriv_le` (3.1, 3.4).
- `HilbertBasis.tsum_inner_mul_inner`, `HilbertBasis.dense_span`, `ContinuousLinearMap.ext_on`,
  `NormedSpace.expSeries_div_hasSum_exp`, `Complex.exp_eq_exp_ℂ`, `LinearIsometry.inner_map_map`
  (3.2, 3.3, 3.5).
- `integral_mul_deriv_eq_deriv_mul` (integration by parts on `ℝ` with limits at `±∞`),
  `SchwartzMap` (3.4).

### From Tau Ceti

- `TauCeti.hermiteFunction`, `TauCeti.hermiteFunctionLp`, `TauCeti.coeFn_hermiteFunctionLp`
  (`Analysis/SpecialFunctions/Hermite/Function/{Basic,Lp}.lean`), `TauCeti.hermiteHilbertBasis`,
  `TauCeti.coe_hermiteHilbertBasis` (`.../Function/HilbertBasis.lean`).
- `TauCeti.Probability.properComplexGaussianScalar`
  (`Probability/Distributions/Gaussian/ProperComplex/Basic.lean`);
  `TauCeti.Probability.properComplexGaussianScalar_eq_withDensity` (it is Lebesgue measure with
  density `e^{−|ζ|²}/π`; `.../ProperComplex/PDF.lean`), used in the Conventions, 1.1 and 3.3;
  `TauCeti.Probability.integral_norm_rpow_properComplexGaussianScalar` (`∫ |ζ|^r dγ = Γ(1 + r/2)`
  for `−2 < r`; `.../ProperComplex/Modulus.lean`), used in 1.1.
- `TauCeti.coherentState` (`G_t(u) = exp(−u²/2 + √2 t u − t²/2)/√√π` for complex `t`, real
  `u`), `TauCeti.memLp_two_coherentState` (`G_t` is square integrable for every complex `t`),
  `TauCeti.hasSum_hermiteFunction_mul_pow` (`Σ hₙ(u) tⁿ/√(n!) = G_t(u)` for real `u`, complex
  `t`) and `TauCeti.hasSum_integral_mul_hermiteFunction_mul_pow` (for `f` square integrable on
  `ℝ`, `Σ (∫ f hₙ) tⁿ/√(n!) = ∫ f G_t`), in
  `Analysis/SpecialFunctions/Hermite/Function/GeneratingFunction.lean`; used in the Conventions,
  3.1, 3.2 and 3.5. `TauCeti.integral_hermiteFunction_mul_hermiteFunction`
  (`∫ hₘ hₙ = 1` if `m = n` and `0` otherwise; `.../Function/Orthonormal.lean`), used in 3.5.
- `TauCeti.hermiteAnnihilationCLM`, `TauCeti.hermiteCreationCLM`,
  `TauCeti.hermiteAnnihilationCLM_apply_hermiteSchwartzMap` (`.../Function/Operator.lean`),
  `TauCeti.hermiteSchwartzMap` (`.../Function/Schwartz.lean`), in the Conventions and a Check of
  3.4.

### From TauCetiRoadmap.SpecialFunctionsAffineHeisenbergGroups

- 3.4: `bargmann_spec` (a linear isometry `B` of `L²(ℝ)` into `L²(fockMeasure)`, where
  `fockMeasure` is Lebesgue measure with density `π⁻¹ e^{−|ζ|²}` and so equals `γ`, with range
  `fockSpace`, `B hₙ = fockMonomial n`, and `B f` almost everywhere
  equal to the integral of `f` against that roadmap's Bargmann kernel, which is `G_ζ(u)`, for every
  `f`), used in 3.3 and in an Example of Layer 3.

### From TauCetiRoadmap.QuantumHarmonicOscillator

- 1.1 `exists_nat_eigenvalue_eq` (Dirac's ladder theorem) and 1.2 `vacuum_tower`, for linear maps
  `a`, `b` of a complex inner product space with `⟨a x, y⟩ = ⟨x, b y⟩` and `ab − ba = 1`; used in an
  Example of Layer 2. Its Conventions (the operator `U` with `U hₙ = e^{−it(n+½)} hₙ`) fix the
  hypothesis of 3.5, and 4.2 (`heisenberg_rotation`) is compared in an Example of Layer 3.

## References

- B. C. Hall, *Holomorphic methods in analysis and mathematical physics*, in: First Summer School
  in Analysis and Mathematical Physics (Cuernavaca, 1998), Contemp. Math. 260, AMS, 2000, 1–59
  (arXiv:quant-ph/9912054v2): Definition 2.1, Theorems 2.2–2.3 (§2); Definition 3.3, §3.2 Steps
  1–3, Theorem 3.4 (§3.2); Theorems 6.1–6.2 and Exercise 6.1 (§6); §10.2, (10.4)–(10.10).
- V. Bargmann, *On a Hilbert space of analytic functions and an associated integral transform,
  Part I*, Comm. Pure Appl. Math. 14 (1961), 187–214 (cited through Hall).
- J. R. Klauder, *The action option and a Feynman quantization of spinor fields in terms of
  ordinary c-numbers*, Ann. Physics 11 (1960), 123 (cited through Hall, §6.4).
