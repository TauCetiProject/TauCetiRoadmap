# Roadmap: Integral Transforms: Fourier Transform Positivity, Inversion and Classical Pairs

**Summary.** For the Fourier transform with kernel `e^{−2πi⟨x, ξ⟩}` on a finite-dimensional real
inner product space, this roadmap proves the classical facts that sit between the `L¹` theory and
the explicit transforms of analysis. On `L¹` it packages the transform as a bounded operator into
the continuous functions vanishing at infinity, of norm exactly one, and proves that a function
that is integrable, continuous at the origin and has a nonnegative transform has an integrable
transform whose integral is the value at the origin. It computes the classical pairs: the
Bochner–Riesz functions `(1 − |x|²)₊^a` for `Re a > −1` in every dimension, the exponential
`e^{−2π|x|}`, the Poisson kernel of the upper half-space with its semigroup law, the triangle, and
the ratio `sin(πa)/(2(cosh πx + cos πa))` for `|a| < 1`. It proves the `L²` convergence of ball
truncations and of Abel-damped integrals, Heisenberg's inequality for Schwartz functions in every
dimension with arbitrary centres together with its equality case (modulated Gaussians), the entire
extension of the transform of a compactly supported integrable function, the fact that an
integrable function and its transform cannot both have compact support unless the function
vanishes, and the absolute and continuous convergence of lattice periodizations of functions
decaying like `(1 + |x|)^{−n−δ}`.

The roadmap is a synthesis of several sources: Grafakos and Serov for the `n`-dimensional
`L¹` and `L²` theory, Stein and Shakarchi for the one-dimensional pairs and Heisenberg's
inequality, and Oberhettinger's tables for the hyperbolic pairs. It records, without owning them,
the Fourier forms of results of other roadmaps: pointwise inversion from
[AnalyticNumberTheoryPartIII](../AnalyticNumberTheoryPartIII/README.md) §7.3, the `J₀`, Basset and
subordination identities from [SpecialFunctionsBessel](../SpecialFunctionsBessel/README.md), the
hyperbolic-secant pairs from [SpecialFunctionsGamma](../SpecialFunctionsGamma/README.md) §2.1, and
Poisson summation from [LocallyCompactAbelianGroups](../LocallyCompactAbelianGroups/README.md)
§4.5, whose lattice form needs exactly the convergence and continuity proved in 4.1. The Poisson
kernel is the definition of
[RealVariableHarmonicAnalysis](../RealVariableHarmonicAnalysis/README.md), which uses its
transform. Heisenberg's inequality in operator form is
[QuantumFoundations](../QuantumFoundations/README.md) §4.2; here it is the Fourier-side inequality
in `n` dimensions with its equality case.

## How to read the build

Layer 1 is the transform on `L¹`: the operator into `C₀` with its norm (1.1), integrability of
nonnegative transforms (1.2) and pointwise inversion (1.3), which is consumed. Layer 2 computes the
classical pairs: the radial pairs in `n` dimensions through Tau Ceti's radial formula (2.1, 2.2),
and the one-dimensional pairs through convolution, the residue theorem and Beta integrals (2.3,
2.4). Layer 3 is the quantitative and qualitative uncertainty material: `L²` truncation and Abel
damping (3.1), Heisenberg's inequality with its equality case (3.2) and the compact-support results
(3.3). Layer 4 is the periodization of decaying functions; the Poisson formula is consumed.

The layers are in build order: each layer needs only earlier layers and the suppliers.

## Conventions

- **Space.** `V` is a finite-dimensional real inner product space with its Lebesgue measure
  `volume` and `n = finrank ℝ V`; `E` is a complete normed complex space and `H` a complex
  Hilbert space. Statements on `ℝⁿ` with coordinates use `EuclideanSpace ℝ ι`.
- **Fourier transform.** Mathlib's `𝓕 f ξ = ∫ e^{−2πi⟨x, ξ⟩} f(x) dx` and
  `𝓕⁻ f x = ∫ e^{2πi⟨x, ξ⟩} f(ξ) dξ`. For a non-integrable `f` the Bochner integral is `0`, so
  every statement about `𝓕 f` with `f` not known to be integrable carries an integrability
  hypothesis or conclusion. On `L²(V; H)` the transform is Mathlib's `𝓕` on `Lp H 2`, the unitary
  extension from Schwartz functions. Other normalizations (the kernel `e^{−i⟨x, ξ⟩}` with or
  without `(2π)^{−n/2}`) appear only in Checks and in *Prior formalization*.
- **Order on `ℂ`.** `0 ≤ z` for `z : ℂ` is the order of the scope `ComplexOrder`: `z` is a
  nonnegative real.
- **Powers.** `((t : ℝ) : ℂ) ^ a` for `t > 0` is the principal power `e^{a log t}`; real powers
  `t ^ s` of positive reals are the real powers of Mathlib.
- **Special functions.** `Complex.besselJ` is Mathlib's `J_ν`, and `Complex.Gamma`, `Real.Gamma`
  are Mathlib's. `Real.sinc x` is `sin x / x` with value `1` at `0`. The Bessel `K_ν` of the prose
  is SpecialFunctionsBessel's, its Conventions' improper integrals included.
- **Kernels.** `bochnerRiesz a` is `m_a(x) = (1 − ‖x‖²)^a` on the open unit ball and `0` outside.
  `poissonKernel n t` is RealVariableHarmonicAnalysis's Poisson kernel on `ℝⁿ`,
  `P_t(x) = Γ((n+1)/2) π^{−(n+1)/2} t (t² + ‖x‖²)^{−(n+1)/2}`, copied verbatim with its binders
  (`n : ℕ`, `x : EuclideanSpace ℝ (Fin n)`); for `t ≤ 0` no statement uses it. Tau Ceti's
  references below are to modules, by path.
- **Lattices.** A lattice is `L : Submodule ℤ V` with `[DiscreteTopology L]` and
  `[IsZLattice ℝ L]`; the covolume `ZLattice.covolume L` is Mathlib's. The dual lattice `L*` is
  Tau Ceti's (`TauCeti/Algebra/Module/ZLattice/Dual.lean`), Mathlib's dual submodule of `L` for
  the inner product; it is the dual lattice of Tau Ceti's lattice Poisson formula and of
  LocallyCompactAbelianGroups §4.5.

## Layer 1: the Fourier transform on `L¹`

### 1.1 The map `L¹ → C₀`

- **The operator** (`fourierL1ToC0`): the Fourier transform as a continuous linear map from
  `Lp E 1` to `C₀(V, E)`, the continuous functions vanishing at infinity, whose value at a class
  is the Fourier integral of any representative (`fourierL1ToC0_apply`) and which agrees with
  Mathlib's `Real.Lp.fourierTransformCLM` into the bounded continuous functions
  (`toBCF_fourierL1ToC0`). The definition and both identities are given (Grafakos, Proposition
  2.2.17, p. 114, the Riemann–Lebesgue lemma; Serov, Theorem 17.4, pp. 144–145).
- **Its norm** (`norm_fourierL1ToC0`): `‖fourierL1ToC0 V E‖ = 1` when `E` is nontrivial (Serov,
  Theorem 17.4, pp. 144–145, where the norm is attained by nonnegative functions).
- **Uniform continuity** (prose): for integrable `f`, `𝓕 f` is uniformly continuous (Grafakos,
  Exercise 2.2.6(a), p. 117). Every function in `C₀(V, E)` is uniformly continuous
  (`ZeroAtInftyContinuousMap.uniformContinuous`); apply it to `fourierL1ToC0` and
  `fourierL1ToC0_apply`.
- **The inverse transform** (prose): the same statements hold for `𝓕⁻`, since
  `𝓕⁻ f w = 𝓕 f (−w)` (`Real.fourierInv_eq_fourier_neg`).

*Proof route.* The bound `‖𝓕 f‖_∞ ≤ ‖f‖₁` is `Real.norm_fourier_le_integral_norm`, so the norm is at
most one. For the lower bound take `f = g e` with `g ≥ 0` integrable and not zero and `e` a unit
vector of `E`: then `𝓕 f 0 = (∫ g) e` and `‖𝓕 f‖_∞ ≥ ∫ g = ‖f‖₁`.

*Needs:* Mathlib `Real.Lp.fourierTransformCLM`, `tendsto_integral_exp_inner_smul_cocompact`,
`Real.norm_fourier_le_integral_norm`, `ZeroAtInftyContinuousMap.uniformContinuous`,
`Real.fourierInv_eq_fourier_neg`.

**Checks.**
- `𝓕(1_{[0,1]})(1/2) = ∫₀¹ e^{−πix} dx = −2i/π = −0.63662 i`; the kernel `e^{−ix ξ}` would give
  `0.95885 − 0.24483 i`.
- `f(x) = e^{−πx²}` on `ℝ` has `‖f‖₁ = 1` and `𝓕 f(0) = 1`, so the norm bound is attained.
- Negative control: for `E` the zero space, `Lp E 1` is the zero space and the operator norm is
  `0`, so `norm_fourierL1ToC0` needs `Nontrivial E`.
- The value at a class does not depend on the representative: `1_{[0,1]}` and `1_{(0,1)}` have the
  same transform `(1 − e^{−2πiξ})/(2πiξ)`.

### 1.2 Nonnegative transforms

- **Integrability** (`integrable_fourier_of_nonneg`): if `f : V → ℂ` is integrable, continuous at
  `0`, and `𝓕 f ξ ≥ 0` for every `ξ`, then `𝓕 f` is integrable and `∫ 𝓕 f = f(0)` (Grafakos,
  Exercise 2.2.7(a)–(b), p. 117, for `f ∈ L¹ ∩ L^∞` continuous at `0`; boundedness is not used by
  the argument below).
- **Inversion at continuity points** (prose): under the same hypotheses `𝓕⁻(𝓕 f)(x) = f(x)` at
  every point `x` where `f` is continuous. Once the first bullet gives integrability of `𝓕 f`,
  this is Mathlib's inversion theorem `MeasureTheory.Integrable.fourierInv_fourier_eq`.
  Almost-everywhere inversion is then Tau Ceti's `L¹` inversion theorem
  (`TauCeti/Analysis/Fourier/L1Inversion.lean`).

*Proof route.* Mathlib's `Real.tendsto_integral_gaussian_smul'` gives
`∫ e^{−π‖ξ‖²/c} 𝓕 f(ξ) dξ → f(0)` as `c → ∞`: the multiplication formula
`VectorFourier.integral_fourierIntegral_smul_eq_flip` with the Gaussian transform
`fourier_gaussian_innerProductSpace` turns the left side into the convolution of `f` with a Gaussian
approximate identity at `0`, which converges at a continuity point. Since `𝓕 f ≥ 0`, monotone
convergence gives `∫ 𝓕 f = lim ∫ e^{−π‖ξ‖²/c} 𝓕 f`, which is finite; so `𝓕 f` is integrable with
integral `f(0)`.

*Needs:* Mathlib `Real.tendsto_integral_gaussian_smul'`,
`VectorFourier.integral_fourierIntegral_smul_eq_flip`, `fourier_gaussian_innerProductSpace`,
`MeasureTheory.Integrable.fourierInv_fourier_eq`.

**Checks.**
- The triangle `max(1 − |x|, 0)` has transform `sinc(πξ)² ≥ 0` (2.3), and
  `∫ sinc(πξ)² dξ = 1`, its value at `0`.
- `e^{−π‖x‖²}` is its own transform; the conclusion is `∫ e^{−π‖ξ‖²} dξ = 1`.
- Negative control (continuity at `0`): `f(x) = |x|^{−1/2} e^{−πx²}` on `ℝ` is integrable with
  `𝓕 f = |ξ|^{−1/2} ⋆ e^{−πξ²} > 0`, which decays like `|ξ|^{−1/2}` and is not integrable; `f` is
  unbounded at `0`.
- Negative control (the value): the triangle with its value at `0` changed to `5` has the same
  transform, whose integral is `1`, not `5`; the triangle so changed is not continuous at `0`.
- Negative control (the sign): `1_{[−1,1]}` has transform `sin(2πξ)/(πξ)`, which is `−0.42441` at
  `ξ = 3/4` and is not integrable.

### 1.3 Pointwise inversion

- **Local bounded variation** (consumed): if `f : ℝ → ℂ` is integrable and of bounded variation on
  `[x − δ, x + δ]` for some `δ > 0`, then
  `∫_{−R}^{R} 𝓕 f(ξ) e^{2πixξ} dξ → (f(x⁻) + f(x⁺))/2` as `R → ∞`.
- **Dini points** (consumed): if `f : ℝ → E` is integrable and `v ↦ (f(x − v) − f(x))/v` is
  integrable on `[−δ, δ]`, the same truncated integrals tend to `f(x)`. This is also Tau Ceti's
  Dini inversion theorem (`TauCeti/Analysis/Fourier/Inversion.lean`).

*Route of the consumption.* Both are the case `c = 0` of AnalyticNumberTheoryPartIII §7.3 in the
variable `y = 2πξ`: the two-sided Laplace transform on the line `Re s = 0` is `G(iy) = 𝓕 f(y/(2π))`,
and `(2π)⁻¹ ∫_{−T}^{T} G(iy) e^{iyx} dy` is `∫_{−T/(2π)}^{T/(2π)} 𝓕 f(ξ) e^{2πixξ} dξ`. The Dini
form is stated there directly for the Fourier transform.

*Needs:* AnalyticNumberTheoryPartIII §7.3; Tau Ceti `TauCeti/Analysis/Fourier/Inversion.lean`.

**Checks.**
- `f = 1_{[−1,1]}` at `x = 1`: the truncated integrals are `∫_{−R}^{R} sin(2πξ) e^{2πiξ}/(πξ) dξ`,
  which tend to `1/2`, the mean of the one-sided limits `0` and `1`.
- `f(x) = e^{−|x|}` at `x = 0` (a Dini point, not differentiable): `𝓕 f(ξ) = 2/(1 + 4π²ξ²)` and
  `∫ 2/(1 + 4π²ξ²) dξ = 1 = f(0)`.

## Layer 2: classical pairs

### 2.1 Bochner–Riesz functions and the ball

- **Integrability** (`integrable_bochnerRiesz`): `bochnerRiesz a` is integrable for `Re a > −1`.
- **The transform** (`fourier_bochnerRiesz`): for `Re a > −1` and `ξ ≠ 0`,
  `𝓕 m_a(ξ) = Γ(a + 1) π^{−a} J_{n/2+a}(2π‖ξ‖) ‖ξ‖^{−n/2−a}` (Grafakos, Appendix B.5,
  pp. 577–578).
- **The value at `0`** (`fourier_bochnerRiesz_zero`): for `Re a > −1`,
  `𝓕 m_a(0) = ∫ m_a = π^{n/2} Γ(a + 1)/Γ(n/2 + a + 1)`.
- **The ball** (prose): `a = 0` gives `𝓕 1_B(ξ) = J_{n/2}(2π‖ξ‖)/‖ξ‖^{n/2}` and
  `𝓕 1_B(0) = π^{n/2}/Γ(n/2 + 1)`, the volume of the unit ball (Grafakos, Appendix B.5, p. 578).
- **The `J₀` pair** (consumed): on `ℝ`, for `|ξ| ≠ 1`, `∫_{−R}^{R} J₀(2πx) e^{−2πixξ} dx` tends to
  `1/(π√(1 − ξ²))` for `|ξ| < 1` and to `0` for `|ξ| > 1`. It is the case `ν = 0`, `a = 2π`,
  `b = 2π|ξ|` of the discontinuous integral DLMF 10.22.59 of SpecialFunctionsBessel §11.2, doubled
  because `J₀` is even and the sine part cancels.
- **The Basset pair** (consumed): on `ℝ`, for `ξ ≠ 0`, the transform of `(1 + x²)^{−ν−1/2}` is
  `2 π^{ν+1/2} |ξ|^ν K_ν(2π|ξ|)/Γ(ν + 1/2)`: as a Fourier integral of an integrable function for
  `Re ν > 0`, and as the limit of `∫_{−R}^{R}` for `−1/2 < Re ν ≤ 0`. It is Basset's integral
  DLMF 10.32.11 of SpecialFunctionsBessel §5.1 at `x = 2π|ξ|`, `z = 1`, doubled.

*Proof route.* Integrability and the value at `0` by polar coordinates: `∫ m_a` is
`|S^{n−1}| ∫₀¹ (1 − r²)^a r^{n−1} dr = (π^{n/2}/Γ(n/2)) B(n/2, a + 1)`, by `s = r²` in the Beta
integral (`Complex.betaIntegral`, `Complex.Gamma_mul_Gamma_eq_betaIntegral`); the same integral with
`Re a` gives integrability. For `ξ ≠ 0`, Tau Ceti's radial formula on `V`
(`TauCeti/Analysis/SpecialFunctions/Bessel/Zonal/Fourier.lean`) gives
`𝓕 m_a(ξ) = 2π ‖ξ‖^{1−n/2} ∫₀¹ (1 − r²)^a J_{n/2−1}(2π‖ξ‖r) r^{n/2} dr`. With `r = sin θ` this is
Sonine's first finite integral DLMF 10.22.19 of SpecialFunctionsBessel §11.1 with `μ = n/2 − 1`,
`ν = a` and `z = 2π‖ξ‖`, which gives `2^a Γ(a + 1) z^{−a−1} J_{n/2+a}(z)`; the factors combine to
the stated form. For `n = 1` the condition `Re μ > −1` of 10.22.19 holds with `μ = −1/2`.

*Needs:* SpecialFunctionsBessel §§5.1, 11.1, 11.2; Tau Ceti
`TauCeti/Analysis/SpecialFunctions/Bessel/Zonal/Fourier.lean`; Mathlib `Complex.betaIntegral`,
`Complex.Gamma_mul_Gamma_eq_betaIntegral`.

**Checks.**
- `n = 3`, `a = 1/2`, `‖ξ‖ = 0.7`: the radial integral and the formula both give `0.25576 13350`.
- `n = 2`, `a = 0.3 + 0.4i`, `‖ξ‖ = 0.45`: both give `0.87358 60829 − 0.06149 05842 i`.
- `n = 1`, `a = 1/2`, `ξ = 0.3`: `∫_{−1}^{1} √(1 − x²) cos(0.6πx) dx = 0.96912 13279`, the formula's
  value.
- `n = 1`, `a = −1/2`: the formula is `π J₀(2π|ξ|)`, `0.91283 44004` at `ξ = 0.3`, the transform of
  the arcsine density times `π`.
- The value at `0`: `π` for the disc (`n = 2`, `a = 0`), `4π/3 = 4.18879 02048` for the ball in
  `ℝ³`, and `2π/3` for `n = 2`, `a = 1/2`.
- Negative control: the order `n/2 + a − 1` in place of `n/2 + a` gives `−0.20638` at `n = 3`,
  `a = 1/2`, `‖ξ‖ = 0.7`, against `0.25576`.
- `bochnerRiesz 0` is the indicator of the open ball and `bochnerRiesz a 0 = 1` for every `a`;
  at `a = −1` the radial integral `∫₀¹ (1 − r²)^{−1} r^{n−1} dr` diverges, so `Re a > −1` is
  needed.
- The `J₀` pair at `ξ = 1/2`: `2/(π√3) = 0.36755 25969`; with an Abel factor `e^{−εx}`,
  `ε = 10^{−6}`, the closed form of the damped integral is `0.36755 25969`. At `ξ = 3/2` the
  damped value is `5.4 × 10^{−8}`.
- The Basset pair at `ν = 0.7`, `ξ = 0.4`: `0.30214 96516` by quadrature and by the formula; at
  `ν = −0.2` (improper case), `0.06995 35517`; at `ν = 1/2` it is `π e^{−2π|ξ|}`, the Cauchy pair
  of 2.2.

### 2.2 The exponential and the Poisson kernel

- **The exponential** (`fourier_exp_neg_two_pi_norm`): on `V`,
  `𝓕(e^{−2π‖·‖})(ξ) = Γ((n+1)/2) π^{−(n+1)/2} (1 + ‖ξ‖²)^{−(n+1)/2}` (Grafakos, Exercise 2.2.11(b),
  p. 118).
- **Subordination** (consumed): `e^{−2|t|} = π^{−1/2} ∫₀^∞ e^{−y − t²/y} y^{−1/2} dy` for real `t`
  (Grafakos, Exercise 2.2.11(a), p. 118). For `t ≠ 0` it is DLMF 10.32.10 of SpecialFunctionsBessel
  §5.1 at `ν = −1/2`, `z = 2|t|`, with `K_{−1/2} = K_{1/2}` (§1.3) and
  `K_{1/2}(z) = (π/(2z))^{1/2} e^{−z}` (DLMF 10.39.2, §2.3); for `t = 0` it is `Γ(1/2) = √π`.
- **The Poisson kernel** (`fourier_poissonKernel`): for `t > 0`, `poissonKernel n t` is integrable
  on `ℝⁿ` and `𝓕 P_t(ξ) = e^{−2πt‖ξ‖}` (Grafakos, Exercise 2.2.11(b), p. 118; Stein–Shakarchi,
  Chapter 5, Lemma 2.4, p. 150, for `n = 1`).
- **Mass one** (consumed): `∫ P_t = 1` for `t > 0` is Tau Ceti's mass-one theorem for the
  half-space Poisson kernel (`TauCeti/Analysis/PDE/PoissonIntegral/HalfSpace.lean`), which
  RealVariableHarmonicAnalysis's Conventions identify with `P_t`; it is also the value of
  `fourier_poissonKernel` at `ξ = 0`.
- **The semigroup law** (`convolution_poissonKernel`): `P_s ⋆ P_t = P_{s+t}` for `s, t > 0`
  (Grafakos, Exercise 2.4.6, p. 144).

*Proof route.* For the exponential, subordination and Fubini write `e^{−2π‖x‖}` as an average of
Gaussians `e^{−π²‖x‖²/y}`, whose transforms are `(π/y)^{−n/2} e^{−y‖ξ‖²}` by Mathlib's
`fourier_gaussian_innerProductSpace`; the `y`-integral is the Gamma integral
`∫₀^∞ e^{−y(1+‖ξ‖²)} y^{(n−1)/2} dy`. For the Poisson kernel, `P_t(x) = t^{−n} P_1(x/t)`, and
`P_1` is the transform of `e^{−2π‖ξ‖}` on `ℝⁿ` by the first bullet and Tau Ceti's `L¹` inversion
theorem (`TauCeti/Analysis/Fourier/L1Inversion.lean`); both sides are continuous and the function
is even, so equality holds everywhere. The semigroup law: both sides are integrable and
continuous. The real convolution commutes with the coercion to `ℂ`, and the convolution theorem
`Real.fourier_mul_convolution_eq`, applied to the coerced kernels, gives the transforms
`e^{−2πs‖ξ‖} e^{−2πt‖ξ‖}` and `e^{−2π(s+t)‖ξ‖}`. So the two sides agree almost everywhere by Tau
Ceti's `L¹` uniqueness theorem (`TauCeti/Analysis/Fourier/IntegrableUniqueness.lean`), hence
everywhere.

*Needs:* SpecialFunctionsBessel §§1.3, 2.3, 5.1; RealVariableHarmonicAnalysis Conventions; Mathlib
`fourier_gaussian_innerProductSpace`, `Real.fourier_mul_convolution_eq`; Tau Ceti
`TauCeti/Analysis/Fourier/L1Inversion.lean`, `TauCeti/Analysis/Fourier/IntegrableUniqueness.lean`,
`TauCeti/Analysis/PDE/PoissonIntegral/HalfSpace.lean`.

**Checks.**
- The exponential at `n = 1`, `ξ = 1/2`: `1/(π(1 + 1/4)) = 0.25464 79089`; at `n = 3`, `‖ξ‖ = 1/2`:
  `0.06484 55575`; at `n = 2`, `‖ξ‖ = 1.1`: `0.04844 30770`; each also by radial quadrature.
- Subordination at `t = 0.7`: both sides `0.24659 69639`; at `t = 0`: both `1`.
- Negative control (subordination): `∫ e^{−(x + 1/x)²} dx = 0.03246` is not `√π`; the Cauchy–
  Schlömilch substitution behind the identity uses `x − 1/x`, for which the value is
  `√π = 1.77245 38509`.
- `∫ P_t = 1` at `t = 0.7` for `n = 1, 2, 3` by radial quadrature; the constant `Γ(n/2) π^{−n/2}`
  of the Newtonian normalization gives mass `2` at `n = 2`.
- `n = 1`: `P_t(x) = t/(π(t² + x²))`, Mathlib's `ProbabilityTheory.cauchyPDFReal 0 t`; at `t = 0.7`,
  `x = 0.3` both are `0.38416 71040`.
- `𝓕 P_t(ξ) = e^{−2πt‖ξ‖}` at `(n, t, ‖ξ‖) = (1, 0.5, 0.8)`, `(2, 0.5, 0.8)` and `(3, 1.3, 0.25)`:
  `0.08100 25922`, `0.08100 25922` and `0.12976 43423` by oscillatory quadrature.
- The semigroup law at `n = 1`, `x = 0.3`, `(s, t) = (0.5, 1)`: `(P_s ⋆ P_t)(x) = 0.20404 47988`
  `= P_{1.5}(x)`; at `n = 2`, `‖x‖ = 0.4`: `0.06380 95713` on both sides.

### 2.3 The triangle

- **The triangle** (`fourier_triangle`): `𝓕(max(1 − |x|, 0))(ξ) = sinc(πξ)²` on `ℝ`
  (Stein–Shakarchi, Chapter 5, Exercise 2, pp. 161–162).
- **The indicator** (consumed): `𝓕 1_{[α,β]}(w) = (β − α) e^{−πi(α+β)w} sinc(π(β − α)w)` is Tau
  Ceti's indicator pair (`TauCeti/Analysis/Fourier/Interval.lean`).

*Proof route.* The triangle is `1_{[−1/2,1/2]} ⋆ 1_{[−1/2,1/2]}`; the convolution theorem
`Real.fourier_mul_convolution_eq` (on the coerced functions, as in 2.2) and the indicator pair with
`α = −1/2`, `β = 1/2` give `sinc(πξ) · sinc(πξ)`.

*Needs:* Mathlib `Real.fourier_mul_convolution_eq`, `Real.sinc`; Tau Ceti
`TauCeti/Analysis/Fourier/Interval.lean`.

**Checks.**
- `ξ = 1/2`: `4/π² = 0.40528 47346`; `ξ = 1.3`: `0.03923 99856`, both also by quadrature.
- `ξ = 0`: `1`, the area of the triangle.
- `ξ = 2`: `0`; the transform vanishes exactly at the nonzero integers.
- Negative control: the indicator of `[−1, 1]` in place of `[−1/2, 1/2]` in the convolution gives
  `max(2 − |x|, 0)` and the transform `4 sinc(2πξ)²`, which is `0` at `ξ = 1/2` where the
  triangle's transform is `4/π²`.

### 2.4 Hyperbolic pairs

- **Powers of the hyperbolic secant** (consumed): for `Re ν > 0` and real `ξ`, the transform of
  `cosh(πx)^{−ν}` is `2^{ν−1} Γ(ν/2 + iξ) Γ(ν/2 − iξ)/(π Γ(ν))` (Oberhettinger, Table I,
  entry 7.5, p. 33, in the cosine normalization).
- **Self-duality** (prose): at `ν = 1` this is `1/cosh(πξ)`: `sech(πx)` is its own transform
  (Grafakos, Exercise 2.4.4, p. 143).
- **The ratio pair** (`fourier_sin_div_cosh_add_cos`): for `|a| < 1`, the transform of
  `g_a(x) = sin(πa)/(2(cosh πx + cos πa))` is `sinh(2πaξ)/sinh(2πξ)` for `ξ ≠ 0` and `a` at
  `ξ = 0` (Stein–Shakarchi, Chapter 5, Problem 3(c), p. 171, for `0 ≤ a < 1`; Oberhettinger,
  Table I, entry 7.7, p. 33).

*Proof route.* The secant powers (consumption): by evenness and `t = πx` the transform is
`(2/π) ∫₀^∞ cosh(2bt)/cosh^{2c}t dt` with `c = ν/2` and `b = iξ`, and `Re c > |Re b| = 0`; this is
DLMF 5.12.7 of SpecialFunctionsGamma §2.1, `4^{c−1} Γ(c + b) Γ(c − b)/Γ(2c)`. The ratio pair: `g_a`
is integrable and continuous, `g_a(z + 2i) = g_a(z)`, and `e^{−2πi(z+2i)ξ} = e^{4πξ} e^{−2πizξ}`.
In the strip `0 < Im z < 2` the poles of `g_a(z) e^{−2πizξ}` are `i(1 − a)` and `i(1 + a)`, with
residues `e^{2π(1−a)ξ}/(2πi)` and `−e^{2π(1+a)ξ}/(2πi)`. The residue theorem on the rectangles
`[−X, X] × [0, 2]` of AnalyticNumberTheoryPartIII §8.1, with the vertical sides `O(e^{−πX})`, gives
`(1 − e^{4πξ}) 𝓕 g_a(ξ) = e^{2π(1−a)ξ} − e^{2π(1+a)ξ}`, which is the formula for `ξ ≠ 0`. At
`ξ = 0`, `∫ g_a = a` is the limit by continuity of `𝓕 g_a` (§1.1), or directly
`∫ g_a = (1/π) arctan(tan(πa/2) tanh(πx/2))|_{−∞}^{∞}`.

*Needs:* §1.1; SpecialFunctionsGamma §2.1; AnalyticNumberTheoryPartIII §8.1; Mathlib
`Complex.integral_boundary_rect_eq_zero_of_differentiableOn`.

**Checks.**
- `ν = 1`, `ξ = 0.3`: the transform and `1/cosh(0.3π)` are both `0.67659 14668`.
- `ν = 2.5`, `ξ = 0.3`: `0.50048 35648` by quadrature and by the formula; `ν = 1 + 0.5i`,
  `ξ = 0.7`: `0.24527 04085 + 0.08785 24695 i`.
- `ν = 2`: the formula is `2ξ/sinh(πξ)`, `0.31439 02951` at `ξ = 0.7`; it is `4s` times the
  characteristic function of the logistic law of scale `s = 1/(2π)` at `−2πξ`, whose density is
  `1/(4s cosh²(x/(2s)))`.
- Negative control: without the factor `2^{ν−1}` the value at `ν = 2.5`, `ξ = 0.3` is `0.17695`.
- The ratio pair at `(a, ξ) = (0.3, 0.4)`: `0.13494 12946`; at `(−0.5, 0.25)`: `−0.37746 98544`; at
  `(0.9, 1.2)`: `0.47048 87502`, each by quadrature and by the formula.
- At `ξ = 0`: `∫ g_a = a` for `a = 0.3` and `a = −0.5` by quadrature; the formula
  `sinh(2πaξ)/sinh(2πξ)` has the limit `a` as `ξ → 0`.
- `a = 0`: `g_0 = 0` and the transform is `0`.
- Negative control: `cos πa` replaced by `−cos πa` gives `0.45956` at `(a, ξ) = (0.3, 0.4)`, the
  transform for the parameter `1 − a` (singular at `a = 0`); the sign fixes `a`, not `1 − a`.

## Layer 3: `L²`, uncertainty and support

### 3.1 Truncation on `L²`

- **Ball truncation** (`tendsto_eLpNorm_fourier_indicator_ball_sub`): for `f ∈ L²(V; H)`, the
  Fourier integrals of `f 1_{B(0,N)}`, which are integrable on a set of finite measure, converge in
  `L²` to the `L²` transform of `f` as `N → ∞` (Grafakos, §2.2.4, pp. 113–114, (2.2.17); Serov,
  Exercise 17.3(1), p. 146).
- **Abel damping** (`tendsto_eLpNorm_fourier_exp_neg_mul_norm_sub`): for `f ∈ L²(V; H)`, the
  Fourier integrals of `e^{−ε‖x‖} f` converge in `L²` to the `L²` transform of `f` as `ε → 0⁺`
  (Serov, Exercise 17.3(2), p. 146).

*Proof route.* `f 1_{B(0,N)}` is in `L¹ ∩ L²`, and so is `e^{−ε‖x‖} f` for `ε > 0`, by
Cauchy–Schwarz since `e^{−ε‖x‖} ∈ L²`. By Tau Ceti's comparison of the two transforms on
`L¹ ∩ L²` (`TauCeti/Analysis/Fourier/LpSpace.lean`) their Fourier integrals are almost everywhere
their `L²` transforms. Plancherel (`MeasureTheory.Lp.fourierTransformₗᵢ` is a linear isometry)
gives `‖𝓕(f 1_{B(0,N)}) − 𝓕 f‖₂ = ‖f 1_{B(0,N)ᶜ}‖₂` and
`‖𝓕(e^{−ε‖·‖} f) − 𝓕 f‖₂ = ‖(1 − e^{−ε‖·‖}) f‖₂`, which tend to `0` by dominated convergence.

*Needs:* Mathlib `MeasureTheory.Lp.fourierTransformₗᵢ`; Tau Ceti
`TauCeti/Analysis/Fourier/LpSpace.lean`.

**Checks.**
- `f(x) = (1 + |x|)^{−1}` on `ℝ` is in `L²` and not in `L¹`: the truncation error is
  `‖f 1_{|x|>N}‖₂ = (2/(1 + N))^{1/2}`, `1` at `N = 1` and `0.42640` at `N = 10`; the rate depends
  on the tail of `f`.
- For `f ∈ L¹ ∩ L²` the limit is the Fourier integral of `f` almost everywhere.
- `f = 1_{[−1,1]}`: the truncations are almost everywhere constant in `N ≥ 1` and the error is `0`.
- Abel damping, `f = 1_{[−1,1]}`: the error `‖(1 − e^{−ε|x|}) f‖₂` is `0.07867` at `ε = 0.1` and
  `0.00813` at `ε = 0.01`, of order `ε`.
- Abel damping, `f = (1 + |x|)^{−1}`: the error is `0.45664` at `ε = 0.1` and `0.16199` at
  `ε = 0.01`, of order `ε^{1/2}`; the rate again depends on the tail.
- Negative control (one-sided limit): for `ε < 0` and `f = (1 + |x|)^{−1}`, `e^{−ε|x|} f` is not
  integrable, its Fourier integral is the junk value `0`, and the error is `‖f‖₂ = √2`; the limit
  must be taken along `ε → 0⁺`.

### 3.2 Heisenberg's inequality

- **The inequality** (`sq_integral_norm_sq_le`): for a Schwartz function `f` on `V` with
  `n = finrank ℝ V ≥ 1` and any `y, z ∈ V`,
  `(∫ |f|²)² ≤ (4π/n)² (∫ ‖x − y‖² |f(x)|² dx)(∫ ‖ξ − z‖² |𝓕 f(ξ)|² dξ)` (Grafakos,
  Exercise 2.2.13, pp. 118–119; Stein–Shakarchi, Chapter 6, Exercise 6, p. 209, for `y = z = 0`;
  Stein–Shakarchi, Chapter 5, Theorem 4.1, p. 158, for `n = 1`, whose statement includes the
  shifted form).
- **The equality case** (`sq_integral_norm_sq_eq_iff`): equality holds exactly when
  `f(x) = A e^{2πi⟨x, z⟩} e^{−B‖x − y‖²}` with `A ∈ ℂ` and `B > 0` (Stein–Shakarchi, Chapter 5,
  Theorem 4.1, pp. 158–159, for `n = 1` and `y = z = 0`).

*Proof route.* Replace `f` by `x ↦ e^{−2πi⟨x + y, z⟩} f(x + y)`, which moves both centres to `0`
and keeps the three integrals (the transform is translated and modulated). For an orthonormal basis
`(e_j)`, integration by parts (`SchwartzMap.integral_mul_lineDerivOp_right_eq_neg_left`) gives
`∫ |f|² = −2 Re ∫ ⟨x, e_j⟩ conj(f) ∂_{e_j} f`; summing over `j`,
`n ∫ |f|² = −2 Re ∫ conj(f) ⟨x, ∇f⟩ ≤ 2 ‖ |x| f ‖₂ ‖∇f‖₂` by Cauchy–Schwarz in `L²(V; ℂⁿ)`. The
transform of `∂_{e_j} f` is `2πi ⟨ξ, e_j⟩ 𝓕 f` (`SchwartzMap.fourier_lineDerivOp_eq`), so Plancherel
(`SchwartzMap.integral_norm_sq_fourier`) gives `‖∇f‖₂ = 2π ‖ |ξ| 𝓕 f ‖₂`. Equality in both steps
forces `∇f(x) = −2B x f(x)` with `B` real, and `B > 0` since `f` is integrable unless `f = 0`;
solving along rays gives `f(x) = A e^{−B‖x‖²}`. Conversely, the modulated Gaussians give
equality by direct computation.

*Needs:* Mathlib `SchwartzMap.integral_mul_lineDerivOp_right_eq_neg_left`,
`SchwartzMap.fourier_lineDerivOp_eq`, `SchwartzMap.integral_norm_sq_fourier`.

**Checks.**
- The isotropic Gaussian `e^{−π‖x‖²}` gives equality for `n = 1, 2, 3`: `∫ |f|² = 2^{−n/2}` and
  `∫ ‖x‖² |f|² = ∫ ‖ξ‖² |𝓕 f|² = n 2^{−n/2}/(4π)`, so `(4π/n) · n 2^{−n/2}/(4π) = 2^{−n/2}`.
- Negative control (the constant): `2π/n` in place of `4π/n` makes the isotropic Gaussian violate
  the inequality (`2^{−n/2}/2` on the right against `2^{−n/2}` on the left).
- Strict inequality for the anisotropic Gaussian `e^{−π(x₁² + 4x₂²)}` on `ℝ²`: `∫ |f|² = 1/4`
  against `(4π/2)(∫ ‖x‖² |f|²)^{1/2}(∫ ‖ξ‖² |𝓕 f|²)^{1/2} = 0.3125`; so equality needs the same `B`
  in every direction.
- Strict inequality for `x e^{−πx²}` on `ℝ`: `4π (∫ x² |f|²)^{1/2} (∫ ξ² |𝓕 f|²)^{1/2}` is `3` times
  `∫ |f|² = 0.05627`.
- Negative control (dimension): for `V` of dimension `0`, `4π/0 = 0` in Lean and the inequality
  would claim `|f(0)|⁴ ≤ 0`; `Nontrivial V` is needed.
- `f = 0` gives equality with `A = 0`.

### 3.3 Compact support of `f` and `𝓕 f`

- **Entire extension** (`exists_differentiable_fourier_of_hasCompactSupport`): for `f` integrable
  with compact support on `ℝⁿ`, `𝓕 f` is the restriction of an entire function on `ℂⁿ` (Grafakos,
  Theorem 2.3.21, p. 129, for compactly supported distributions).
- **Not both compactly supported** (`ae_eq_zero_of_hasCompactSupport_fourier`): on a nontrivial
  `V`, if `f` is integrable and both `f` and `𝓕 f` have compact support, then `f = 0` almost
  everywhere (Stein–Shakarchi, Chapter 5, Exercise 21, p. 167, for continuous `f` on `ℝ`).

*Proof route.* The extension is `U(ζ) = ∫ e^{−2πi Σ_j x_j ζ_j} f(x) dx`; on `|ζ| ≤ R` the integrand
and its derivative are bounded by `e^{2πn R ρ} |f(x)|(1 + 2πnρ)`, where `ρ` bounds the support,
and `hasFDerivAt_integral_of_dominated_of_fderiv_le` differentiates under the integral. For the
second statement transfer to `ℝⁿ` by an orthonormal basis; for every line `t ↦ ξ + t v` the
restriction of `U` is real analytic and vanishes on a nonempty open set of `t` outside the support
of `𝓕 f`, so it vanishes identically
(`AnalyticOnNhd.eqOn_zero_of_preconnected_of_eventuallyEq_zero`). Hence `𝓕 f = 0` and `f = 0`
almost everywhere by Tau Ceti's `L¹` uniqueness theorem. For `E`-valued `f`, apply the scalar
argument to `ℓ ∘ f` for every continuous linear functional `ℓ` on `E`: `ℓ ∘ f` is integrable with
compact support and `𝓕(ℓ ∘ f) = ℓ ∘ 𝓕 f` (`ContinuousLinearMap.integral_comp_comm`), so
`ℓ(𝓕 f ξ) = 0` for every `ℓ` and `ξ`. The continuous functionals separate points
(`SeparatingDual.eq_zero_of_forall_dual_eq_zero`), so `𝓕 f = 0`, and Tau Ceti's uniqueness theorem,
which is stated for `E`-valued functions, gives `f = 0` almost everywhere; no separability of the
range is used.

*Needs:* Mathlib `hasFDerivAt_integral_of_dominated_of_fderiv_le`,
`AnalyticOnNhd.eqOn_zero_of_preconnected_of_eventuallyEq_zero`,
`ContinuousLinearMap.integral_comp_comm`, `SeparatingDual.eq_zero_of_forall_dual_eq_zero`; Tau Ceti
`TauCeti/Analysis/Fourier/IntegrableUniqueness.lean`.

**Checks.**
- `f = 1_{[−1,1]}`: `𝓕 f(ξ) = sin(2πξ)/(πξ)` extends to the entire `sin(2πζ)/(πζ)`, whose zeros
  `ζ = k/2`, `k ≠ 0`, show that `𝓕 f` has no compact support.
- The triangle: `sinc(πξ)²` is entire and has unbounded support.
- Negative control (integrability): `f(x) = 1/x` on `[−1, 1] ∖ {0}` and `0` elsewhere has compact
  support and is not integrable; its Fourier integral is the junk value `0`, which has compact
  support, yet `f` is not almost everywhere `0`.
- Negative control (dimension): on the zero space every function has compact support and
  `𝓕 f = f`, so `f = 1` is a counterexample without `Nontrivial V`.

## Layer 4: periodization

### 4.1 Periodization under decay

- **Convergence and continuity** (`summable_and_continuous_periodization`): if `f : V → E` is
  continuous and `‖f(x)‖ ≤ C(1 + ‖x‖)^{−n−δ}` with `δ > 0`, then for every lattice `L`,
  `Σ_{ℓ∈L} ‖f(v + ℓ)‖ < ∞` for every `v` and `v ↦ Σ_{ℓ∈L} f(v + ℓ)` is continuous (Grafakos,
  Theorem 3.2.8, pp. 187–188, in the proof, for `L = ℤⁿ`).
- **Poisson summation under decay** (consumed): if moreover `Σ_{m∈L*} ‖𝓕 f(m)‖ < ∞` over the dual
  lattice `L*`, then for every `v`,
  `Σ_{ℓ∈L} f(v + ℓ) = covol(L)⁻¹ Σ_{m∈L*} 𝓕 f(m) e^{2πi⟨v, m⟩}` (Grafakos, Theorem 3.2.8,
  pp. 187–188, for `L = ℤⁿ`). It is the lattice form of Poisson summation of
  LocallyCompactAbelianGroups §4.5 for `G = V`, `H = L`, whose hypotheses besides integrability
  (implied by the decay) and the summability of `𝓕 f` on `L*` are the two conclusions of the first
  bullet; the identification of characters, dual measure, annihilator and covolume is the
  Euclidean comparison of that section.

*Proof route.* For `‖v‖ ≤ R`, Peetre's inequality `1 + ‖ℓ‖ ≤ (1 + R)(1 + ‖v + ℓ‖)` gives
`‖f(v + ℓ)‖ ≤ C(1 + R)^{n+δ} (1 + ‖ℓ‖)^{−n−δ}`, and `Σ_ℓ (1 + ‖ℓ‖)^{−n−δ}` is finite by
`ZLattice.summable_norm_sub_rpow` (with `x = 0`, separating `ℓ = 0`). The Weierstrass test on each
ball (`continuousOn_tsum`) gives continuity.

*Needs:* LocallyCompactAbelianGroups §4.5; Mathlib
`ZLattice.summable_norm_sub_rpow`, `continuousOn_tsum`, `ZLattice.covolume`.

**Checks.**
- `f(x) = 1/(1 + x²)` on `ℝ`, `L = ℤ`, `v = 0.3`: `Σ_k f(v + k) = π sinh(2π)/(cosh(2π) − cos(0.6π))`
  `= 3.13794 91124`, which is also the Poisson side `π Σ_m e^{−2π|m|} e^{2πimv}` (with
  `𝓕 f(m) = π e^{−2π|m|}`).
- Negative control (decay): `f(x) = (1 + |x|)^{−1}` on `ℝ` (`δ = 0`) has divergent periodization;
  the partial sums over `|k| ≤ 10³` and `|k| ≤ 10⁵` at `v = 0.3` are `13.77915` and `22.98652`,
  growing like `2 log N`.
- The case `n = 1`, `L = ℤ` of the consumed Poisson formula is Mathlib's
  `Real.tsum_eq_tsum_fourier_of_rpow_decay_of_summable` (continuity, `f = O(|x|^{−b})` with `b > 1`
  and summability of `𝓕 f` on `ℤ`); `Real.tsum_eq_tsum_fourier_of_rpow_decay` assumes decay of
  both `f` and `𝓕 f`.

### 4.2 Periodization of integrable functions

- **The `L¹` periodization** (consumed): for `f` integrable on `V` and a lattice `L` with a
  measurable fundamental domain `D`, the series `Σ_{ℓ∈L} f(x + ℓ)` converges absolutely for almost
  every `x`, `∫_D |Σ_ℓ f(x + ℓ)| dx ≤ ∫ |f|`, and the Fourier coefficients
  `∫_D (Σ_ℓ f(x + ℓ)) e^{−2πi⟨x, m⟩} dx` are `𝓕 f(m)` for `m ∈ L*`.

*Proof route.* This is the extended Weil formula of LocallyCompactAbelianGroups §4.1 and the
transform of the fibre integral of its §4.3, for `G = V`,
`H = L` with counting measure, transported to `D` by the identification of the compatible
measure on `V ⧸ L` with Mathlib's `MeasureTheory.QuotientMeasureEqMeasurePreimage`, which its §4.5
proves for countable `H` and second countable `G`.

*Needs:* LocallyCompactAbelianGroups §§4.1, 4.3, 4.5.

**Checks.**
- `f = 1_{[0,1]}` on `ℝ`, `L = ℤ`, `D = [0, 1)`: the periodization is `1` on `D` except at `0`,
  where it is `2`; the coefficients are `𝓕 f(m) = 0` for `m ≠ 0` and `1` for `m = 0`.
- `f(x) = e^{−|x|}`: `Σ_k e^{−|x+k|} = cosh(x − 1/2)/sinh(1/2)` on `[0, 1]`, of integral `2 = ∫ f`.

## Downstream consumers

- [RealVariableHarmonicAnalysis](../RealVariableHarmonicAnalysis/README.md) §3.1, in the step
  4 ⇒ 3 of its proof route, writes `𝓕Φ₀(ξ) = ∫ ϑ(s) e^{−2πs|ξ|} ds` for an average `Φ₀` of
  Poisson kernels, which is `fourier_poissonKernel` (2.2); its Checks use the same transform.
- [ScatteredDataKernelInterpolation](../ScatteredDataKernelInterpolation/README.md) §1.2 uses, in
  its proof route, that a bounded continuous integrable function with nonnegative transform has
  an integrable transform (1.2), and the triangle in its Checks (2.3).
- TemperedDistributionsHomogeneousAndPrincipalValue §4.1 uses the entire extension and the
  compact-support theorem of 3.3.
- FourierCosineSineAndHankelTransforms uses the operator of 1.1 (its §1.1), the pointwise
  inversion recorded in 1.3 (its §1.2), and the Bochner–Riesz pair, the exponential and the
  Poisson kernel of 2.1 and 2.2 (its §§1.5, 4.3).
- RadonTransform §2.2 uses the entire extension of 3.3.

## Scope and ownership

The roadmap is complete when every target is a theorem of the `TauCeti` namespace with the
hypotheses stated here and every statement of `Suggested.lean` is proved (two are proved there,
see 1.1).

Owned here: the operator `L¹ → C₀` and its norm (1.1); integrability of nonnegative transforms
and, through Mathlib's inversion theorem, inversion at continuity points under that hypothesis
(1.2); the Bochner–Riesz pair with its
value at `0`, and the ball (2.1); the transform of `e^{−2π‖x‖}` on `V`, the transform and the
semigroup law of `poissonKernel` (2.2); the triangle (2.3); the ratio pair and the self-duality of
`sech(πx)` (2.4); ball truncation and Abel damping on `L²` (3.1); Heisenberg's inequality in `n`
dimensions with centres and its equality case (3.2); the entire extension and the
compact-support theorem (3.3); convergence and continuity of periodizations under decay (4.1).
The bullets marked *consumed* restate results of other roadmaps or of Tau Ceti in the form used
here; they are not targets of this roadmap.

**Not owned here.**
- `poissonKernel` is RealVariableHarmonicAnalysis's definition (Conventions; its Layer 3 in
  `Suggested.lean`), copied verbatim; that roadmap does not state its transform or its semigroup
  law. Mathlib's root-level `poissonKernel` is the kernel of the disc, a different function.
- `L¹` inversion and uniqueness are Tau Ceti's (`TauCeti/Analysis/Fourier/L1Inversion.lean`,
  `TauCeti/Analysis/Fourier/IntegrableUniqueness.lean`); Fourier inversion and Plancherel on a
  locally compact abelian group are [VonNeumannAlgebras](../VonNeumannAlgebras/README.md) Layer 11,
  and the abstract Riemann–Lebesgue lemma and `L¹` uniqueness are
  [BanachAlgebras](../BanachAlgebras/README.md) §7.5. 1.1 is the Euclidean operator.
- Tau Ceti's integrability theorem for continuous integrable positive definite functions
  (`TauCeti/Analysis/Bochner/Fourier/Nonneg.lean`) has a different hypothesis (positive
  definiteness of `f`, not positivity of `𝓕 f`) from 1.2, and assumes continuity everywhere.
- Pointwise inversion at points of bounded variation and at Dini points is
  [AnalyticNumberTheoryPartIII](../AnalyticNumberTheoryPartIII/README.md) §7.3; the Dini form is
  also Tau Ceti's (`TauCeti/Analysis/Fourier/Inversion.lean`).
- The radial Fourier transform is Tau Ceti's
  (`TauCeti/Analysis/SpecialFunctions/Bessel/Zonal/Fourier.lean`), whose statement on `ℝⁿ` is
  [SpecialFunctionsMotionGroupsBessel](../SpecialFunctionsMotionGroupsBessel/README.md) §5.3.
  ScalarDiffractionAndFourierOptics §4.3 computes the transform of the indicator of a disc in `ℝ²`
  through it, the ball of 2.1 at `n = 2`.
- Sonine's integral, Basset's integral, DLMF 10.32.10 and the discontinuous integrals are
  [SpecialFunctionsBessel](../SpecialFunctionsBessel/README.md) §§5.1, 11.1, 11.2; the `J₀` and
  Basset pairs and subordination are their Fourier forms.
- The hyperbolic Beta integral DLMF 5.12.7 is
  [SpecialFunctionsGamma](../SpecialFunctionsGamma/README.md) §2.1; the secant-power pair is its
  Fourier form.
- Tau Ceti has, in one dimension: the transform of `e^{−a|x|}`
  (`TauCeti/Analysis/Fourier/ExpNegAbs.lean`), which at `a = 2π` is the case `n = 1` of the
  exponential of 2.2; the indicator pair (`TauCeti/Analysis/Fourier/Interval.lean`); and the
  characteristic function and the convolution law of the Cauchy distribution
  (`TauCeti/Probability/Distributions/Cauchy/Basic.lean`), the case `n = 1` of 2.2 in measure
  form; and the transform `e^{−2πy|ξ|}` of the upper half-plane Poisson kernel as a function on
  `ℝ` (`TauCeti/Analysis/Complex/UpperHalfPlane/Poisson/Fourier.lean`), the case `n = 1` of
  `fourier_poissonKernel`, which is cited there, not reproved. New here: dimension `n` and the
  semigroup law.
- The mass-one theorem of the half-space Poisson kernel is Tau Ceti's
  (`TauCeti/Analysis/PDE/PoissonIntegral/HalfSpace.lean`).
- The uncertainty relations for operators and the Gaussian minimizers for position and momentum
  are [QuantumFoundations](../QuantumFoundations/README.md) §4.2; for `n = 1` and `y = z = 0`,
  3.2's inequality is the image of its commutator form under Plancherel and is not a separate
  statement. Tau Ceti's position-side inequality for compactly supported `C¹` maps
  (`TauCeti/Analysis/Calculus/LineDeriv/IntegrationByParts.lean`) is an integration-by-parts
  ingredient; 3.2 is the Fourier-side inequality with centres.
  [HardyAndRellichInequalitiesInSeveralVariables][hardy-rellich] states no Heisenberg inequality.
- The `L²` Paley–Wiener theorem is
  [DiracScatteringAndNonlinearFourierTransform][dirac]
  §2.7 and is in Tau Ceti (`TauCeti/Analysis/Fourier/PaleyWiener.lean` and
  `TauCeti/Analysis/Fourier/PaleyWiener/`). The first of these modules also has, with no `L²`
  hypothesis, the entire function `z ↦ ∫_{−t}^{t} φ(s) e^{isz} ds` and its restriction to `ℝ` as
  the rescaled transform of `φ 1_{(−t,t]}`: the entire extension of 3.3 on `ℝ`, which is cited
  there, not reproved. New in 3.3: dimension `n` and the compact-support theorem.
- Poisson summation on locally compact abelian groups, Weil's formula and the lattice form are
  [LocallyCompactAbelianGroups](../LocallyCompactAbelianGroups/README.md) §§4.1, 4.3, 4.5;
  Poisson summation for Schwartz functions on Euclidean lattices is in Tau Ceti and in
  [ThetaSeries](../ThetaSeries/README.md) §1.1. Here 4.1 owns only the convergence and
  continuity of the periodization under decay.

## Exact supplier contracts

### From Mathlib

- `Real.Lp.fourierTransformCLM`, `tendsto_integral_exp_inner_smul_cocompact`,
  `Real.norm_fourier_le_integral_norm`, `ZeroAtInftyContinuousMap.uniformContinuous`,
  `Real.fourierInv_eq_fourier_neg`: the transform on `L¹`, the Riemann–Lebesgue lemma and the
  bound (1.1).
- `Real.tendsto_integral_gaussian_smul'`, `VectorFourier.integral_fourierIntegral_smul_eq_flip`,
  `MeasureTheory.Integrable.fourierInv_fourier_eq`: Gaussian summability at a point, the
  multiplication formula and inversion at continuity points (1.2).
- `Complex.betaIntegral`, `Complex.Gamma_mul_Gamma_eq_betaIntegral`, `Complex.besselJ`: the Beta
  integral and Bessel functions (2.1).
- `fourier_gaussian_innerProductSpace`, `Real.fourier_mul_convolution_eq`,
  `ProbabilityTheory.cauchyPDFReal`: Gaussian transforms, the convolution theorem and the Cauchy
  density (1.2, 2.2, 2.3).
- `Real.sinc`: the cardinal sine (2.3).
- `Complex.integral_boundary_rect_eq_zero_of_differentiableOn`: the boundary integral of a
  rectangle (2.4, through AnalyticNumberTheoryPartIII §8.1).
- `MeasureTheory.Lp.fourierTransformₗᵢ`: Plancherel on `L²` (3.1).
- `SchwartzMap.integral_mul_lineDerivOp_right_eq_neg_left`, `SchwartzMap.fourier_lineDerivOp_eq`,
  `SchwartzMap.integral_norm_sq_fourier`: integration by parts, derivatives under `𝓕`, and
  Plancherel for Schwartz functions (3.2).
- `hasFDerivAt_integral_of_dominated_of_fderiv_le`,
  `AnalyticOnNhd.eqOn_zero_of_preconnected_of_eventuallyEq_zero`: differentiation under the
  integral and the identity theorem (3.3).
- `ContinuousLinearMap.integral_comp_comm`, `SeparatingDual.eq_zero_of_forall_dual_eq_zero`:
  functionals commute with the integral and separate points (3.3).
- `ZLattice.summable_norm_sub_rpow`, `continuousOn_tsum`, `ZLattice.covolume`,
  `Real.tsum_eq_tsum_fourier_of_rpow_decay_of_summable`, `Real.tsum_eq_tsum_fourier_of_rpow_decay`:
  lattice sums, the Weierstrass test and the one-dimensional Poisson formulas (4.1).
- `MeasureTheory.QuotientMeasureEqMeasurePreimage`: quotient measures and fundamental domains
  (4.2).

### From Tau Ceti

Cited by module; no Tau Ceti declaration is named in `Suggested.lean`.

- `TauCeti/Analysis/Fourier/L1Inversion.lean`: `L¹` inversion (1.2, 2.2).
- `TauCeti/Analysis/Fourier/IntegrableUniqueness.lean`: `L¹` uniqueness (2.2, 3.3).
- `TauCeti/Analysis/Fourier/Inversion.lean`: Dini inversion on `ℝ` (1.3).
- `TauCeti/Analysis/SpecialFunctions/Bessel/Zonal/Fourier.lean`: the radial transform on `V`
  (2.1).
- `TauCeti/Analysis/Fourier/Interval.lean`: the indicator pair (2.3).
- `TauCeti/Analysis/PDE/PoissonIntegral/HalfSpace.lean`: mass one of the half-space Poisson
  kernel (2.2).
- `TauCeti/Analysis/Fourier/LpSpace.lean`: the `L²` transform of an `L¹ ∩ L²` function is its
  Fourier integral (3.1).
- `TauCeti/Algebra/Module/ZLattice/Dual.lean`: the dual lattice (4.1, 4.2).
- `TauCeti/Analysis/Complex/UpperHalfPlane/Poisson/Fourier.lean`,
  `TauCeti/Analysis/Fourier/PaleyWiener.lean`: the cases `n = 1` of 2.2 and 3.3, named in *Scope
  and ownership*.

### From [RealVariableHarmonicAnalysis](../RealVariableHarmonicAnalysis/README.md)

- Conventions and Layer 3 of its `Suggested.lean`: `poissonKernel` (verbatim copy) (2.2).

### From [AnalyticNumberTheoryPartIII](../AnalyticNumberTheoryPartIII/README.md)

- §7.3: pointwise inversion of the two-sided Laplace transform at points of local bounded
  variation and at Dini points, and the Dini form for the Fourier transform (1.3).
- §8.1: the residue theorem on rectangles with finitely many poles (2.4).

### From [SpecialFunctionsBessel](../SpecialFunctionsBessel/README.md)

- §1.3: `K_{−ν} = K_ν` (2.2).
- §2.3: `K_{1/2}(z) = (π/(2z))^{1/2} e^{−z}`, DLMF 10.39.2 (2.2).
- §5.1: DLMF 10.32.10 and Basset's integral 10.32.11 (2.1, 2.2).
- §11.1: Sonine's first finite integral, DLMF 10.22.19 (2.1).
- §11.2: the discontinuous integrals DLMF 10.22.59 (2.1).

### From [SpecialFunctionsGamma](../SpecialFunctionsGamma/README.md)

- §2.1: `∫₀^∞ cosh(2bt)/cosh^{2a}t dt = 4^{a−1} Γ(a + b) Γ(a − b)/Γ(2a)` for `Re a > |Re b|`,
  DLMF 5.12.7 (2.4).

### From [LocallyCompactAbelianGroups](../LocallyCompactAbelianGroups/README.md)

- §4.1: the extended Weil formula (4.2).
- §4.3: the transform of the fibre integral (4.2).
- §4.5: Poisson summation on uniform lattices, the Euclidean comparison and the quotient
  measure (4.1, 4.2).

## Beyond this roadmap

- Heisenberg's inequality for all `f ∈ L²` with the moments as possibly infinite integrals, and
  the uncertainty principles of Hardy, Beurling, Benedicks and Amrein–Berthier (Folland and
  Sitaram, *The uncertainty principle: a mathematical survey*).
- Bochner–Riesz means and their `Lᵖ` boundedness; only the transform of `m_a` is here.
- The Fourier transform of compactly supported distributions (Paley–Wiener–Schwartz) and the
  converse growth characterizations in `n` dimensions. The `L²` Paley–Wiener theorem on `ℝ` is
  DiracScatteringAndNonlinearFourierTransform §2.7 (see *Scope and ownership*), and the
  Paley–Wiener–Schwartz theorem on the line is TemperedDistributionsHomogeneousAndPrincipalValue
  §4.2.
- Poisson summation for functions of bounded variation and for measures (the Dirac comb), and the
  pointwise Fourier series of the periodization; the Dirac comb is
  TemperedDistributionsHomogeneousAndPrincipalValue §5.2.

## Prior formalization

The Lean project [lean-SFIT](https://github.com/bjbraams/lean-SFIT) (Apache 2.0), commit
`33d8c89`, proves without `sorry`, in its Fourier namespace:

- 1.1: `fourierL1ToC0`, `fourierL1ToC0_apply`, `toBCF_fourierL1ToC0`, the bound `≤ 1` and
  uniform continuity (`SFIT/Fourier/Basic/L1.lean`).
- 1.2 and 1.3: integrability and the integral of nonnegative transforms, as two theorems, and the
  bounded-variation inversion on `ℝ` (`SFIT/Fourier/L1.lean`).
- 2.1: `integrable_bochnerRiesz` and `fourier_bochnerRiesz_zero` (`SFIT/Fourier/BochnerRiesz.lean`,
  with the definition in `SFIT/Fourier/Basic/Kernels.lean`).
- 2.2: a Poisson kernel on `V`, its identification with the Cauchy density for `n = 1`, and
  `∫ P_t = 1` by direct computation (`SFIT/Fourier/Basic/Kernels.lean`, `SFIT/Fourier/Pairs.lean`).
- 2.3: the indicator and triangle pairs (`SFIT/Fourier/Pairs.lean`).
- 3.1: ball truncation (`SFIT/Fourier/L2.lean`).
- 3.2: the inequality with centres (`SFIT/Fourier/Uncertainty.lean`).
- 3.3: both statements (`SFIT/Fourier/PaleyWiener.lean`).
- 4.1 and 4.2: the one-dimensional Poisson formula under decay on `ℤ`, the almost-everywhere
  convergence and the `L¹` bound of the periodization, and its Fourier coefficients
  (`SFIT/Fourier/Poisson.lean`).

The project [lean-DLMF](https://github.com/bjbraams/lean-DLMF) (Apache 2.0), commit `0347ccb2`,
normalizes its Fourier transform with the factor `(2π)^{−1/2}` and the kernel `e^{±ixt}`. It
proves without `sorry` the inverse direction of the ratio pair of 2.4, the transform of
`sinh(at)/sinh(πt)` for `|a| < π`
(`DLMF/AlgebraicAnalytic/Transforms/Tables/HyperbolicSineRatio.lean`).

[atlas-lean](https://github.com/facebookresearch/atlas-lean) (Meta, Apache-2.0 with a notice
restricting use for model training, commit `cdbb4b9`) proves
Heisenberg's inequality for Schwartz functions on `ℝ`
(`MathlibExt/Analysis/Fourier/HeisenbergUncertainty.lean`).

## References

The locators refer to these editions; page numbers are printed page numbers.

- L. Grafakos, *Classical Fourier Analysis*, 3rd ed., Graduate Texts in Mathematics 249, Springer,
  2014.
- F. Oberhettinger, *Tables of Fourier Transforms and Fourier Transforms of Distributions*,
  Springer, 1990.
- V. Serov, *Fourier Series, Fourier Transform and Their Applications to Mathematical Physics*,
  Applied Mathematical Sciences 197, Springer, 2017.
- E. M. Stein and R. Shakarchi, *Fourier Analysis: An Introduction*, Princeton Lectures in
  Analysis I, Princeton University Press, 2003.

[hardy-rellich]: ../HardyAndRellichInequalitiesInSeveralVariables/README.md
[dirac]: ../DiracScatteringAndNonlinearFourierTransform/README.md
