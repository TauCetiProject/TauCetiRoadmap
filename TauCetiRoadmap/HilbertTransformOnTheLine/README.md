# Roadmap: Integral Transforms: Hilbert Transform on the Line

**Summary.** This roadmap develops the Hilbert transform of functions on the real line as a
principal-value integral with kernel `1/(π(x − y))`, and connects it with the `L²` operator of
symbol `−i sign ξ` in Tau Ceti. It proves that the principal value exists at points of Hölder
continuity and almost everywhere on `L¹`, with the maximal truncation of weak type `(1, 1)` and
bounded on `Lᵖ` with constant `C max(p, (p − 1)^{−2})`; that it is the `L²` operator on `L²`;
that its norm on `Lᵖ`, `1 < p < ∞`, is Pichorides' constant; and that it is skew-adjoint, squares
to `−I`, and gives each indicator of a set of finite measure an explicit distribution function.
It proves Kober's theorem that an integrable function with integrable transform has mean zero,
and that mean zero does not suffice. On the upper half-plane it identifies the conjugate Poisson
integral as the imaginary part of the Cauchy integral and as `(H f) ∗ P_y`, characterizes the
conjugate pairs among `L²` boundary values, and gives the rational eigenbasis
`(1 + ix)^n/(1 − ix)^{n+1}` and the spectrum `{i, −i}`. It closes with the operators commuting
with translations and dilations, moments, convolutions, and the product rules of Bedrosian,
Tricomi and Cotlar.

The roadmap is a synthesis of several sources: King's first volume for the identities, the
theorems of Kober and Pichorides and the history, and Grafakos for the real-variable theory, the
maximal truncation, the extremals for Pichorides' constant and the distribution of `H 1_E`. It
consumes the `L²` operator, its `Lᵖ` bound and its endpoint failures, the Poisson kernel and the
Schwarz integral from Tau Ceti; the Calderón–Zygmund and Cotlar machinery of
[RealVariableHarmonicAnalysis](../RealVariableHarmonicAnalysis/README.md); M. Riesz's theorem,
as the scalar case of the UMD theory, and the symbol of the principal value from
[HilbertTransformAndLittlewoodPaleyTheory][HTLP]; and the Hardy spaces of the half-plane of
[DiracScatteringAndNonlinearFourierTransform][DSNFT].

## How to read the build

Layer 1 is the principal value: the truncations, existence at Hölder points (1.1), the affine rules
and parity (1.2), the maximal truncation with almost everywhere existence and the consumed `Lᵖ`
theory of M. Riesz (1.3), and the bridge to Tau Ceti's `L²` operator (1.4). Layer 2 is the Cauchy
integral of an `Lᵖ` function, the Poisson and conjugate Poisson kernels and the convolution theorems
on `L²` (2.1). Layer 3 is the `Lᵖ` theory: Pichorides' constant (3.1), duality, inversion and the
maximal inequality (3.2), the distribution of `H 1_E` (3.3) and Kober's theorem (3.4). Layer 4 is
conjugate pairs (4.1) and the eigenbasis and spectrum (4.2). Layer 5 is the algebra: uniqueness
under translations and dilations (5.1), moments and convolution (5.2), and the product identities
(5.3).

The layers are in build order: each layer needs only earlier layers and the suppliers. Within
Layer 1, 1.3 needs only 1.1 and the suppliers, and 1.4 needs 1.3.

## Conventions

- **Kernel and sign.** `H f (x) = π⁻¹ p.v. ∫ f(y)/(x − y) dy`, the kernel of King (1.2), p. 2, and
  of Grafakos, Definition 5.1.1, p. 314. The opposite kernel `1/(π(y − x))`, used in lean-DLMF
  and by some of King's sources (King, p. 3), changes the sign of every pair below.
- **Fourier transform.** Mathlib's `𝓕 f ξ = ∫ e^{−2πixξ} f(x) dx`, and on `L²` the unitary
  `Lp.fourierTransformₗᵢ`. With this kernel the symbol of `H` is `−i sign ξ` (Grafakos (5.1.12),
  p. 317). King uses the angular frequency `e^{−iωx}`; conditions on supports such as Bedrosian's
  scale by `2π` and keep their form.
- **Truncations and junk values.** `hilbertTruncated f ε x` is the Bochner integral over
  `{y | ε < |x − y|}`, which is `0` when the integrand is not integrable there. The principal value
  `hilbertTransform f x` is `0` where the limit does not exist, so every pointwise statement goes
  through `HasHilbertTransformAt`, and every almost-everywhere statement is about functions for
  which the principal value exists almost everywhere (1.3). Whether the truncation set is
  `ε < |x − y|` or `ε ≤ |x − y|` changes nothing: the two sets differ by two points.
- **Maximal function.** `maximalHilbertTransform` takes values in `[0, ∞]`, so the supremum is
  never a junk value.
- **The `L²` operator.** Tau Ceti's `TauCeti.rieszTransform ℂ (1 : ℝ)` on `Lp ℂ 2`, with symbol
  `−i sign ξ` for Mathlib's `𝓕` (Tau Ceti `RieszTransform/Hilbert`). No second `L²` operator is
  defined here.
- **Poisson kernels.** `P_y(x) = y/(π(x² + y²))` is Mathlib's `ProbabilityTheory.cauchyPDFReal 0 y`
  with `y : ℝ≥0`; Tau Ceti's half-plane kernel agrees with it
  (`TauCeti.upperHalfPlanePoissonKernel_add_mul_I_eq_cauchyPDFReal`). The conjugate kernel is
  `conjugatePoissonKernel y x = x/(π(x² + y²))`.
- **Cauchy integral.** For real `f`, the Cauchy integral `(i/π) ∫ f(t)/(z − t) dt` is Tau Ceti's
  normalized Schwarz integral `TauCeti.upperHalfPlaneSchwarzIntegralFunNormalized`, which is
  `(π i)⁻¹ ∫ f(t)/(t − z) dt`.
- **Scalars.** The Lean statements are for complex-valued (or real-valued) functions. The
  vector-valued theory, which needs the UMD property, is that of
  [HilbertTransformAndLittlewoodPaleyTheory][HTLP] §1.2, whose scalar case (`E = ℂ`) is consumed in
  1.3. The definitions here are stated for a complete real normed space `E` and agree with its
  truncations once its outer cutoff tends to infinity.

## Layer 1: the principal value

### 1.1 Truncations and the principal value

Define the truncation `hilbertTruncated f ε x`, the predicate `HasHilbertTransformAt f L x` that
the truncations tend to `L` as `ε → 0⁺`, the principal value `hilbertTransform f x`, and the
maximal truncation `maximalHilbertTransform f x = sup_{ε > 0} ‖H^{(ε)} f (x)‖` in `[0, ∞]`
(Grafakos, Definition 5.1.1, p. 314, and Definition 5.1.10, (5.1.28), p. 322; King (1.2), p. 2).

- **Absolute convergence** (`integrableOn_inv_sub_smul_of_memLp`). For `f ∈ Lᵖ`, `1 ≤ p < ∞`,
  every `x` and `ε > 0`, the integrand `(x − y)⁻¹ f(y)` is integrable on `{y | ε < |x − y|}`:
  Hölder's inequality with `1/(x − y) ∈ L^{p'}` there (Grafakos, Remark 5.1.2, p. 315).
- **Hölder points** (`hasHilbertTransformAt_of_holderOnWith`). If `f` is integrable and Hölder
  continuous of some positive order on a ball around `x`, the principal value exists at `x` and
  equals `π⁻¹ ∫_0^∞ (f(x − t) − f(x + t))/t dt`. Proof: on
  `{ε < |x − y|}` fold `y = x ∓ t`; near `0` the odd difference is `O(t^r)`, and beyond `δ` it is
  integrable against `1/t` because `f` is.
- **Schwartz functions.** For a Schwartz function the principal value exists at every point, and
  equals the same odd-difference integral: the Hölder case with order one. The identity
  `H φ = π⁻¹ (p.v. 1/x) ∗ φ` belongs to TemperedDistributionsHomogeneousAndPrincipalValue and is
  not stated here.

*Needs:* Mathlib's Hölder inequality in `eLpNorm` form and `HolderOnWith`.

**Checks.**

- `H^{(ε)} 1_{[0,1]} (2) = π⁻¹ log 2 = 0.2206356` for every `0 < ε < 1`.
- `H 1_{[0,1]} (0.3) = π⁻¹ log (0.3/0.7) = −0.2697033`, the value of
  `π⁻¹ log |x/(x − 1)|` (Grafakos, Example 5.1.3, p. 315).
- *Negative control (sign).* The opposite kernel `1/(π(y − x))` gives `−0.2206356` at `x = 2`.
- *Negative control (Hölder hypothesis).* At the jump `x = 0`,
  `H^{(ε)} 1_{[0,1]} (0) = −π⁻¹ log(1/ε)`:
  `−1.4659` at `ε = 10⁻²` and `−2.9317` at `ε = 10⁻⁴`. There is no principal value, and
  `hilbertTransform 1_{[0,1]} 0` is the junk value `0`.
- `H 1_{[−1,0]} (2) = π⁻¹ log (3/2) = 0.1290636 = −H 1_{[0,1]} (−2)`, as the reflection rule of
  1.2 requires.
- At `x = 2`, `‖H^{(ε)} 1_{[0,1]} (2)‖ = π⁻¹ log(2/ε)` for `1 ≤ ε < 2` and `π⁻¹ log 2` for
  `ε < 1`, so `maximalHilbertTransform 1_{[0,1]} 2 = π⁻¹ log 2`.
- *Negative control (values in `[0, ∞]`).* `maximalHilbertTransform 1_{[0,1]} 0 = ∞`; a real
  supremum would return the junk value `0` there.

### 1.2 Affine changes of variable and parity

- **Translations, dilations and reflection** (`hasHilbertTransformAt_comp_mul_add_iff`). For
  `a ≠ 0`, `f(a · + b)` has principal value `sign a · L` at `x` exactly when `f` has principal
  value `L` at `ax + b`. With `a = 1` this is `H τ_b = τ_b H`, with `a > 0` and `b = 0` it is
  `H S_a = S_a H`, and with `a = −1` it is `H R = −R H` (King, (4.64)–(4.75), pp. 155–156). Proof:
  substitute in the truncated integral; the truncation radius scales by `|a|`.
- **Even functions** (`hasHilbertTransformAt_iff_of_even`). For even `f ∈ Lᵖ`, `1 ≤ p < ∞`, and
  `x ≠ 0`, the principal value at `x` is `L` exactly when
  `(2x/π) ∫_{y > 0, ε < ||x| − y|} f(y)/(x² − y²) dy → L` (King (4.4)–(4.5), p. 146).
- **Odd functions** (`hasHilbertTransformAt_iff_of_odd`). For odd `f`, likewise with
  `(2/π) ∫ y f(y)/(x² − y²) dy` (King (4.6), p. 146).

For the parity rules fold `y ↦ −y` in the truncated integral. The excised set
`{ε < |x − y|} ∩ {ε < |x + y|}` differs from `{ε < ||x| − y|}` on `(0, ∞)` by the interval
`(|x| − ε, |x| + ε)` mirrored to `(−|x| − ε, −|x| + ε)`, where the folded kernel is bounded for
`ε < |x|`, so the difference tends to `0`.

*Needs:* 1.1; Mathlib's change of variables for affine maps of `volume`.

**Checks.**

- For the even `P_1`, the folded integral gives `±0.1273240` at `x = ±2`, which is
  `Q_1(±2) = ±2/(5π)` (2.1).
- For the odd `Q_1`, the folded integral gives `−0.0636620` at `x = 2`, which is `−P_1(2)`
  (2.1 and `H² = −I`).
- *Negative control.* Dropping the factor `sign a` in the reflection rule gives
  `H 1_{[−1,0]} (2) = −0.1290636`, the wrong sign (1.1).

### 1.3 Maximal truncation, almost everywhere existence and M. Riesz's theorem

- **Weak type `(1, 1)` of the maximal truncation**
  (`exists_mul_volume_lt_maximalHilbertTransform_le`). There is `C` with
  `t · |{H^* f > t}| ≤ C ‖f‖₁` for all integrable `f` and `t > 0` (Grafakos, Corollary 5.3.6,
  p. 371). Route: the Hilbert kernel is a standard kernel (Tau Ceti
  `TauCeti.hasStandardKernel_rieszTransform`), and Cotlar's inequality of
  [RealVariableHarmonicAnalysis](../RealVariableHarmonicAnalysis/README.md) §8.1 bounds `H^* f`
  by maximal functions of `f` and of Tau Ceti's `L²` transform of `f`; for `p = 1` combine the
  Calderón–Zygmund decomposition of §1.4 there with the `L²` bound, as in Grafakos's proof.
- **Almost everywhere existence on `L¹`** (`ae_hasHilbertTransformAt_of_integrable`). For
  integrable `f` the principal value exists almost everywhere (Grafakos, Corollary 5.3.6,
  p. 371). Route: existence on Schwartz functions (1.1), density, and the weak type bound above.
- **`Lᵖ`, `1 < p < ∞`: M. Riesz's theorem, `Lᵖ` and almost everywhere convergence.** For `f ∈ Lᵖ`
  the truncations converge in `Lᵖ` and almost everywhere, and the limit `H f` lies in `Lᵖ` with
  `‖H f‖_p ≤ C_p ‖f‖_p`. This is the scalar case `E = ℂ` of
  [HilbertTransformAndLittlewoodPaleyTheory][HTLP] §1.2, where UMDSpaces §3.2 makes the UMD constant
  of `ℂ` finite; its outer cutoff `R → ∞` is harmless because the single truncation converges
  absolutely (1.1). On `L² ∩ Lᵖ` it is also Tau Ceti's `TauCeti.exists_eLpNorm_rieszTransform_le`
  read through 1.4; *consumed*.
- **Weak type `(1, 1)` of `H`.** `t · |{|H f| > t}| ≤ C ‖f‖₁`: `|H f| ≤ H^* f` wherever the
  principal value exists. Tau Ceti proves the weak type bound of the `L²` operator extended to
  `L¹` (`TauCeti.HasStandardKernel.exists_mul_volume_lt_enorm_le`); the statement here is about
  the principal value itself.

*Needs:* 1.1; for the consumed bullet [HilbertTransformAndLittlewoodPaleyTheory][HTLP] §1.2 and
UMDSpaces §3.2; [RealVariableHarmonicAnalysis](../RealVariableHarmonicAnalysis/README.md) §1.4
(Calderón–Zygmund decomposition) and §8.1 (Cotlar's inequality); Tau Ceti
`TauCeti.hasStandardKernel_rieszTransform`; the Hardy–Littlewood maximal inequality of
[RealVariableHarmonicAnalysis](../RealVariableHarmonicAnalysis/README.md) §1.2.

**Checks.**

- `H^* f ≥ |H f|` wherever the principal value exists; for `1_{[0,1]}` at `x = 2` both are
  `π⁻¹ log 2` (1.1).
- The weak type bound is consistent with 3.3: for `E = [0, 1]` and `α = 1/2`,
  `|{|H 1_E| > α}| = 0.8690744`, below `C |E|/α = 2.6937706` for Davis's best constant
  `C = 1.3468853` (Beyond).
- *Negative control.* No weak type constant below `2/π` works: `α · 2/sinh(πα) → 2/π` as
  `α → 0`, and at `α = 0.1`, `α · |{|H 1_{[0,1]}| > α}| = 0.6262671 > 1/2`.

### 1.4 The bridge to the `L²` operator

- **The principal value is the `L²` operator** (`hilbertTransform_ae_eq_rieszTransform`). For
  `f ∈ L²`, `H f = TauCeti.rieszTransform ℂ 1 f` almost everywhere. Route: for `f = 𝓕⁻a` with
  `a ∈ L¹` and `f ∈ L²` this is the identification of
  [HilbertTransformAndLittlewoodPaleyTheory][HTLP] §2.2, whose double truncation passes to the
  single one as the outer cutoff tends to infinity (1.1); extend by density, with almost everywhere
  existence on `L²` (1.3) and the `L²` bound of the maximal truncation of
  RealVariableHarmonicAnalysis §8.1. Off the support of a compactly supported `f`, Tau Ceti's kernel
  formula `TauCeti.ae_rieszTransform_eq_integral` gives the identity directly.
- **Consequences.** For `f ∈ L²`: `𝓕(H f) = −i sign ξ 𝓕 f`, `‖H f‖₂ = ‖f‖₂`, `H(H f) = −f` and
  `∫ H f · conj g = −∫ f · conj (H g)` (Grafakos (5.1.12)–(5.1.15), p. 317). Each is the Tau Ceti
  lemma `TauCeti.norm_rieszTransform_real_apply`, `TauCeti.rieszTransform_rieszTransform_apply` or
  `TauCeti.adjoint_rieszTransform` read through the bridge.
- **Endpoints.** `H` is bounded neither on `L¹` nor on `L^∞`. These are Tau Ceti's
  `TauCeti.not_exists_eLpNorm_one_rieszTransform_real_le` and
  `TauCeti.not_exists_eLpNorm_top_rieszTransform_real_le`, with
  `H 1_{[a,b]} (x) = π⁻¹ log |(x − a)/(x − b)|` off `[a, b]`
  (`TauCeti.ae_rieszTransform_indicatorConstLp_eq_log_smul`), unbounded near `a` and `b` and not
  integrable (`TauCeti.not_integrable_rieszTransform_indicatorConstLp`); *consumed*.

*Needs:* 1.1, 1.3; [HilbertTransformAndLittlewoodPaleyTheory][HTLP] §2.2;
RealVariableHarmonicAnalysis §8.1; Tau Ceti `RieszTransform/Basic`, `RieszTransform/Hilbert` and
`RieszTransform/Kernel`.

**Checks.**

- `𝓕 Q_1 (0.3) = −i e^{−0.6π}`, imaginary part `−0.1518358`; with `H P_1 = Q_1` (2.1) and
  `𝓕 P_1 (ξ) = e^{−2π|ξ|}` this is the symbol `−i sign ξ`.
- `H(H P_1) = H Q_1 = −P_1`: at `x = 2` the odd folding of 1.2 gives `−0.0636620 = −P_1(2)`.
- *Negative control.* lean-DLMF's transform is `−H` (kernel `1/(π(y − x))`); its bridge to the
  same Tau Ceti operator carries a minus sign.

## Layer 2: the Cauchy integral and the conjugate Poisson kernel

### 2.1 Poisson and conjugate Poisson kernels

Define `conjugatePoissonKernel y x = π⁻¹ x/(x² + y²)` (Grafakos (5.1.17), p. 318).

- **Holomorphy and real part.** For real `f ∈ Lᵖ`, `1 ≤ p < ∞`, the Cauchy integral
  `F(z) = (i/π) ∫ f(t)/(z − t) dt` is holomorphic on the upper half-plane with
  `Re F(x + iy) = P_y ∗ f (x)` (Grafakos, (5.1.16), p. 317). For integrable `f` this is Tau Ceti:
  `TauCeti.differentiableOn_upperHalfPlaneSchwarzIntegralFun` and
  `TauCeti.re_upperHalfPlaneSchwarzIntegralFun` for the subtracted Schwarz integral, which
  differs from `F` by the imaginary constant of
  `TauCeti.upperHalfPlaneSchwarzIntegralFunNormalized_sub_upperHalfPlaneSchwarzIntegralFun`.
  For `p > 1` the same constant `∫ t f(t)/(1 + t²) dt` converges by Hölder's inequality; one
  line.
- **The imaginary part** (`im_upperHalfPlaneSchwarzIntegralFunNormalized`).
  `Im F(x + iy) = (Q_y ∗ f)(x)` for real `f ∈ Lᵖ`, `1 ≤ p < ∞`, and `y > 0`: the imaginary part
  of `(i/π)/(x + iy − t)` is `Q_y(x − t)`.
- **Conjugate Poisson integrals and truncations**
  (`tendsto_eLpNorm_conjugatePoisson_sub_hilbertTruncated`,
  `ae_tendsto_conjugatePoisson_hilbertTransform`). For real `f ∈ Lᵖ`, `1 ≤ p < ∞`,
  `f ∗ Q_y − H^{(y)} f → 0` in `Lᵖ` as `y → 0⁺`; for complex `f ∈ Lᵖ`, `f ∗ Q_y → H f` almost
  everywhere (Grafakos, Theorem 5.1.5, p. 318). Route: `Q_y − (π x)⁻¹ 1_{|x| > y}` is
  `y⁻¹ ψ(x/y)` with `ψ(x) = π⁻¹ (x/(x² + 1) − x⁻¹ 1_{|x| > 1})`, which is odd, so of integral
  `0`, and satisfies `|ψ| ≤ Φ` for the integrable radially decreasing
  `Φ(x) = π⁻¹ min(1/2, |x|⁻³)`. The `Lᵖ` mollification theorem of
  [BochnerSpaces](../BochnerSpaces/README.md) §5.2, which allows kernels of arbitrary support and
  sign, gives the `Lᵖ` convergence to `(∫ ψ) f = 0`; the approximate-identity theorem of
  [OperatorsOnBochnerSpaces](../OperatorsOnBochnerSpaces/README.md) §5.1 for kernels with such a
  majorant gives convergence to `0` at every Lebesgue point of `f`, where the maximal function of
  `f ∈ Lᵖ` is finite; and 1.3 gives the almost everywhere limit of the truncations (for
  `1 < p < ∞`, the consumed bullet there).
- **Boundary values.** `P_y ∗ f + i Q_y ∗ f → f + i H f` almost everywhere: OperatorsOnBochnerSpaces
  §5.1 applied to `P_y(x) = y⁻¹ P_1(x/y)`, itself radially decreasing and of integral `1`, and the
  previous bullet; one line.
- **`H P_y = Q_y`** (`hasHilbertTransformAt_cauchyPDFReal`), at every point (Grafakos,
  Exercise 5.1.8, p. 331). Route: residues, or the partial fractions
  `y/((x − t)(t² + y²))`.
- **Fourier transform of `Q_y`** (`fourier_conjugatePoissonKernel`). `Q_y ∈ L²` and
  `𝓕 Q_y = −i sign ξ e^{−2πy|ξ|}` almost everywhere (Grafakos, Exercise 5.1.8, p. 331): the
  bridge 1.4 applied to `H P_y = Q_y`, with `𝓕 P_y = e^{−2πy|ξ|}` from Tau Ceti's module
  `Complex/UpperHalfPlane/Poisson/Fourier`.
- **Convolution theorems on `L²`** (`convolution_eq_integral_fourier_mul_fourier`,
  `fourier_mul_eq_integral_fourier_mul_fourier`). For `f, g ∈ L²(ℝ; ℂ)`, with `𝓕` the unitary
  transform on `L²`: `(f ∗ g)(x) = ∫ 𝓕 f(ξ) 𝓕 g(ξ) e^{2πixξ} dξ` at every `x`, and
  `𝓕(f g)(ξ) = ∫ 𝓕 f(η) 𝓕 g(ξ − η) dη` at every `ξ`, the integral transform of the integrable
  `f g` on the left. Route: each side is an inner product in `L²`, `⟨f, conj g(x − ·)⟩` and
  `⟨f, conj g · e^{2πiξ·}⟩`, and Plancherel's theorem (`Lp.fourierTransformₗᵢ` is unitary)
  carries it to the Fourier side, where translation and modulation exchange roles. Mathlib's
  convolution theorem assumes both factors integrable; for an integrable real kernel and an `L²`
  function the identity `𝓕(k ∗ f) = 𝓕 k · 𝓕 f` is Tau Ceti's
  `TauCeti.coeFn_fourier_convolutionLp`.
- **Semigroup.** `Q_y ∗ P_s = Q_{y+s}` and `Q_y ∗ Q_s = −P_{y+s}` at every point, for `y, s > 0`:
  the first convolution theorem above with the products of the transforms,
  `e^{−2π(y+s)|ξ|}` times `−i sign ξ` and `(−i sign ξ)²`, and Fourier inversion of
  `e^{−2π(y+s)|ξ|}`.

*Needs:* 1.1–1.4; [BochnerSpaces](../BochnerSpaces/README.md) §5.2;
[OperatorsOnBochnerSpaces](../OperatorsOnBochnerSpaces/README.md) §5.1; Tau Ceti
`Complex/UpperHalfPlane/Poisson/Function` (Schwarz integral),
`Complex/UpperHalfPlane/Poisson/Fourier` and `Fourier/L2Multiplier/Basic`; Mathlib's
`Lp.fourierTransformₗᵢ` and `ProbabilityTheory.cauchyPDFReal`.

**Checks.**

- `Q_1(2) = 2/(5π) = 0.1273240 = H P_1 (2)` by quadrature.
- `Q_{0.01} ∗ 1_{[0,1]} (2) − H^{(0.01)} 1_{[0,1]} (2) = −1.19 · 10⁻⁵`.
- `Q_y` at `y = 0` is the Hilbert kernel `1/(πx)`, and `conjugatePoissonKernel y 0 = 0`.
- *Negative control.* The kernel of the opposite convention, `−Q_y`, gives `−0.1273240` at
  `x = 2`, against the quadrature value `0.1273240` of `H P_1 (2)`.
- Semigroup at `x = 0.7` by quadrature of the convolutions: `(Q_1 ∗ Q_1)(0.7) = −0.1417861`,
  which is `−P_2(0.7)` and the Fourier-side integral `−2 ∫_0^∞ e^{−4πξ} cos(1.4πξ) dξ`; and
  `(Q_1 ∗ P_1)(0.7) = 0.0496251 = Q_2(0.7)`.
- *Negative control (symbol squared).* Dropping the factor `(−i sign ξ)² = −1` in the first
  convolution theorem gives `Q_1 ∗ Q_1 = P_2`, `+0.1417861` at `x = 0.7`.

## Layer 3: `Lᵖ` theory

### 3.1 Pichorides' constant

Define `pichoridesConstant p`, which is `tan(π/(2p))` for `p ≤ 2` and `cot(π/(2p))` for `p > 2`;
the two branches agree at `p = 2`.

- **Power functions** (`hasHilbertTransformAt_abs_rpow_neg`). For `0 < a < 1` and `x ≠ 0`,
  `H |t|^{−a} (x) = tan(πa/2) sign x |x|^{−a}` and `H (sign t |t|^{−a}) (x) = −cot(πa/2) |x|^{−a}`.
  Route: by 1.2 reduce to `x = ±1`; the folded integrals are Beta integrals
  `p.v. ∫_0^∞ y^{−a}/(1 − y²) dy = (π/2) tan(πa/2)` and its odd companion, from the reflection
  formula of the Gamma function after the substitution `y² = s`.
- **Pichorides' bound** (`eLpNorm_hilbertTransform_le`). `‖H f‖_p ≤ A_p ‖f‖_p` with
  `A_p = pichoridesConstant p` (King (4.382)–(4.384), p. 203; Grafakos, Remark 5.1.8, p. 322).
  Route (Pichorides; Grafakos, Exercise 5.1.12(a)–(e), pp. 332–333), for `1 < p ≤ 2` and real
  `f`: the
  function `Re (|u| + iv)^p` of a holomorphic `u + iv` is subharmonic; applied to the Cauchy
  integral of 2.1 it gives `∫ Re (|f| + iHf)^p ≥ 0`; combine with the elementary inequality
  `|b|^p ≤ tan^p(π/(2p)) |a|^p − B_p Re (|a| + ib)^p` for real `a, b`. Complex `f` follow from
  the real case because a conjugate-symmetric scalar multiplier has the same norm on complex as on
  real inputs ([HilbertTransformAndLittlewoodPaleyTheory][HTLP] §1.1, Gaussian
  complexification); `p > 2` follows by duality, since `H` is skew-adjoint on `L²` (1.4) and
  `A_p = A_{p'}`.
- **Sharpness** (`exists_eLpNorm_hilbertTransform_gt`). For every `C < A_p` some real
  `f ∈ Lᵖ` has `‖H f‖_p > C ‖f‖_p` (King (4.384), p. 203; Pichorides, *On the best values of the
  constants in the theorems of M. Riesz, Zygmund and Kolmogorov*). Route (Grafakos,
  Exercise 5.1.12(f), p. 333), for `1 < p ≤ 2`: for `π/(2p') < γ < π/(2p)` the function
  `f_γ(x) = (x + 1)⁻¹ |x + 1|^{2γ/π} |x − 1|^{−2γ/π} cos γ` lies in `Lᵖ` and
  `|H f_γ| = tan γ · |f_γ|` pointwise; let `γ ↑ π/(2p)`. For `p ≥ 2` use duality and
  `A_p = A_{p'}`.
- **Remark (another extremal family).** The truncated powers `|t|^{−1/p} 1_{1 ≤ |t| ≤ R}`
  (`p ≤ 2`) and `sign t · |t|^{−1/p} 1_{1 ≤ |t| ≤ R}` (`p ≥ 2`) also give the lower bound: by the
  power pairs with `a = 1/p`, both `p`-th power norms grow like `log R` with leading
  coefficients in the ratio `A_p^p`, and the defect is bounded, so the ratio tends to `A_p` at
  rate `O(1/log R)`.
- **Elementary bounds.** `A_p ≤ 2p` for `p ≥ 2` and `A_p ≤ 2p/(p − 1)` for `1 < p ≤ 2`, the
  constants of the Cotlar-identity proof (Grafakos, Theorem 5.1.7, p. 320); one-line inequalities
  for `tan` and `cot`.

*Needs:* 1.1–1.4, 2.1; [HilbertTransformAndLittlewoodPaleyTheory][HTLP] §1.1 (complexification);
Mathlib's `Real.tan`, `Real.cot` and the Gamma reflection formula.

**Checks.**

- `pichoridesConstant 2 = 1`, matching the `L²` isometry of 1.4.
- `pichoridesConstant (3/2) = pichoridesConstant 3 = √3 = 1.7320508` and
  `pichoridesConstant (4/3) = pichoridesConstant 4 = 1 + √2 = 2.4142136`: `A_p = A_{p'}` for
  conjugate exponents, as duality requires.
- *Negative control (branch).* Using `tan(π/(2p))` also for `p > 2` gives `tan(π/6) = 0.5774`
  at `p = 3`, less than `1`; but `‖H‖_p ≥ 1` for every `p` because `H² = −I`.
- `A_4 = 2.4142 ≤ 2 · 4 = 8` and `A_{4/3} = 2.4142 ≤ 2 · (4/3)/(1/3) = 8`.
- Power pairs at `x = ±1`: for `a = 1/3`, `H|t|^{−a} = ±0.5773503 = ±tan(π/6)` and
  `H(sign t |t|^{−a}) = −1.7320508 = −cot(π/6)` at both points; for `a = 2/3` the values are
  `±1.7320508` and `−0.5773503`.
- *Negative control (parity).* The transform of the even `|t|^{−a}` is odd, so a formula without
  the factor `sign x` fails at `x = −1`.

### 3.2 Duality, inversion and the maximal inequality

For `1 < p < ∞`, `1/p + 1/q = 1`, `f ∈ Lᵖ` and `g ∈ L^q`:

- **Skew-symmetry** (`integral_hilbertTransform_mul`). `∫ H f · g = −∫ f · H g` (King (4.172),
  p. 170).
- **Inversion** (`hilbertTransform_hilbertTransform_ae`). `H(H f) = −f` almost everywhere
  (King (4.18), p. 148).

Route: on `L² ∩ Lᵖ` these are the `L²` identities of 1.4 (adjoint `−H`, `H² = −I`); extend by
density with M. Riesz's theorem (1.3) and Hölder's inequality.

- **Parseval's formula.** `∫ H f · H g = ∫ f · g` (King (4.174)–(4.176), p. 170): skew-symmetry
  with `H g ∈ L^q` in place of `g`, then inversion; one line.
- **Conjugate Poisson integrals** (`integral_conjugatePoissonKernel_mul_eq`). For `f ∈ Lᵖ`,
  `1 < p < ∞`, `f ∗ Q_y = (H f) ∗ P_y` at every point (Grafakos (5.1.31), p. 323): skew-symmetry
  with `g = P_y(x − ·)` and `H P_y = Q_y` (2.1).
- **The maximal inequality** (`exists_eLpNorm_maximalHilbertTransform_le`). There is an absolute
  `C` with `‖H^* f‖_p ≤ C max(p, (p − 1)^{−2}) ‖f‖_p` for `1 < p < ∞` (Grafakos,
  Theorem 5.1.12, p. 323). Route: by the previous bullet and the comparison of `f ∗ Q_ε` with
  `H^{(ε)} f` (Grafakos (5.1.35), p. 323), `H^* f` is bounded by maximal functions of `H f` and
  `f`: the bound `sup_ε ∫ |φ_ε(y)| |g(x − y)| dy ≤ ‖Φ‖₁ M g(x)` of OperatorsOnBochnerSpaces §5.1,
  applied to `P_1` and to the kernel `ψ` of 2.1 with their majorants; then 3.1 and the
  Hardy–Littlewood maximal inequality.

*Needs:* 1.3, 1.4, 2.1, 3.1; [OperatorsOnBochnerSpaces](../OperatorsOnBochnerSpaces/README.md)
§5.1; the Hardy–Littlewood maximal inequality of
[RealVariableHarmonicAnalysis](../RealVariableHarmonicAnalysis/README.md) §1.2.

**Checks.**

- `f = g = P_1`: `∫ H P_1 · P_1 = ∫ Q_1 P_1 = 0` (odd times even), and skew-symmetry gives
  `∫ Q_1 P_1 = −∫ P_1 Q_1`, consistent.
- `∫ Q_1² = ∫ P_1² = 1/(2π) = 0.1591549`, Parseval's formula with `f = g = P_1`.
- *Negative control.* Without the minus sign, skew-symmetry with `f = P_1`, `g = Q_1` would read
  `∫ Q_1² = ∫ P_1 · (−P_1)`, a positive number equal to a negative one.
- `1_{[0,1]} ∗ Q_1 = (H 1_{[0,1]}) ∗ P_1` at `x = 2`: both `0.1458322`.
- The constant in the maximal inequality blows up at both ends: `max(p, (p − 1)^{−2})` is `4` at
  `p = 3/2`, `4` at `p = 4` and `100` at `p = 1.1`. No bound uniform in `p` near `1` can hold,
  since `H^* 1_{[0,1]}` is not in `L¹`: it decays like `1/(π|x|)`.

### 3.3 The distribution of `H 1_E`

- **The level-set law** (`volume_lt_abs_hilbertTransform_indicator`). For measurable `E` of
  finite measure and `α > 0`, `|{|H 1_E| > α}| = 2|E| / sinh(πα)` (Grafakos, Exercise 5.1.4,
  p. 330, after Stein and Weiss). Route: for a finite union of intervals, `H 1_E = π⁻¹ log|R|`
  with `R` a rational function whose level sets are counted by the argument principle (each
  value is taken once per interval); pass to general `E` by approximation in measure with the
  weak type bound of 1.3.

*Needs:* 1.1, 1.3.

**Checks.**

- `E = [0, 1]`: `0.8690744 = 2/sinh(π/2)` at `α = 1/2`, and `0.1731791 = 2/sinh(π)` at `α = 1`,
  by direct quadrature of `{|π⁻¹ log|x/(x − 1)|| > α}`.
- `E = [0, 1] ∪ [2, 3]`, `α = 0.3`: `3.6753368 = 4/sinh(0.3π)`; the law depends on `E` only
  through `|E|`.
- *Negative control.* `|E|/sinh(πα)` (a dropped factor `2`) gives `0.4345` at `α = 1/2`.

### 3.4 Integrable functions with integrable transform

- **Kober's theorem** (`integral_eq_zero_of_integrable_hilbertTransform`). If `f` and `H f` are
  integrable, then `∫ f = 0` (King (4.431), p. 212). Route (real variable; King's proof,
  pp. 213–214, goes through contour integration): suppose `∫ f = c ≠ 0` and split
  `f = f 1_{|t| ≤ R} + f 1_{|t| > R}` with `R` so large that the tail has `L¹` norm `δ`. For
  `|x| ≥ 2R` the first part has transform `(π x)⁻¹ ∫_{|t| ≤ R} f + O(R x⁻²)`. By the weak type
  bound of 1.3, on each shell `[r, 2r]` the transform of the tail exceeds `|c|/(4πx)` only on a
  set of measure `O(δ r/|c|)`, less than `r/2` for small `δ`. So `∫_r^{2r} |H f| ≥ c'` with
  `c' > 0` independent of `r` for all large `r`, and summing over dyadic shells contradicts
  integrability.
- **Mean zero is not enough**
  (`exists_integrable_integral_eq_zero_not_integrable_hilbertTransform`). Pitt's example
  `f = (x log² x)⁻¹ − 2/log 2` on `(0, 1/2)`, `0` elsewhere, is integrable with mean `0`. For
  small `x > 0`, `−H f (−x) ≥ 1/(2π x |log x|)` minus a term of order `log(1/x)`; the first is
  not integrable at `0` and the second is (King (4.432)–(4.439), pp. 212–213).

*Needs:* 1.1, 1.3.

**Checks.**

- `∫ P_1 = 1` while `H P_1 = Q_1` is not integrable (`Q_1(x) ~ 1/(πx)`), as Kober requires.
- `f = P_1 − P_2` has mean `0`, and `H f = Q_1 − Q_2` is integrable: `∫ |Q_1 − Q_2| = 0.4412712`.
- Pitt's `f` has mean `0`: `∫_0^{1/2} dx/(x log² x) = 1/log 2` exactly, and the constant part
  contributes `−(2/log 2)(1/2)`.
- `1_{[0,1]}` is integrable with mean `1`, and its transform decays like `1/(πx)` (1.4) and is
  not integrable, as Kober's theorem requires of a function of non-zero mean.

## Layer 4: conjugate pairs and eigenfunctions

### 4.1 Conjugate pairs

- **Conjugate pairs in `L²`** (`tfae_hilbertTransform_re_im`). For `F ∈ L²(ℝ; ℂ)` the following
  are equivalent: `Im F = H (Re F)` a.e.; `Re F = −H (Im F)` a.e.; `𝓕 F = 0` a.e. on `(−∞, 0)`;
  `P₊ F = F` for Tau Ceti's `TauCeti.rieszProjection` (King §4.22, (4.450)–(4.455), p. 215).
  Route: the bridge 1.4 turns the first two into multiplier identities for `−i sign ξ`;
  `TauCeti.rieszProjection_eq_smul_add` writes `P₊ = ½(I + iH)` (King (4.352), p. 199).
- **Holomorphic extension.** The four conditions are also equivalent to `F` being the boundary
  value of a function holomorphic in the upper half-plane with bounded `L²` norms on horizontal
  lines, and then `G(z) = ∫_0^∞ 𝓕F(ξ) e^{2πizξ} dξ`. This is the half-plane Paley–Wiener
  theorem of [DiracScatteringAndNonlinearFourierTransform][DSNFT] §2.6, which owns it in the form
  `F(z) = ∫_0^∞ φ(s) e^{isz} ds`; the substitution `s = 2πξ` gives `φ(s) = (2π)⁻¹ 𝓕F(s/(2π))`;
  *consumed*. King's printed fourth condition, (4.454), p. 215, asks only that each horizontal
  `L²` norm be finite; his proof uses the uniform bound ((4.460), p. 217, and p. 219), which is
  the form consumed.
- **Riesz projections.** `P_± = ½(I ± iH)` are complementary orthogonal projections with
  symbols `1_{±ξ > 0}`, and `H = −i(P₊ − P₋)`; Tau Ceti proves `P₊` with
  `TauCeti.rieszProjection_eq_smul_add`, and `P₋ = I − P₊`; *consumed*.

*Needs:* 1.4; Tau Ceti `RieszTransform/RieszProjection`;
[DiracScatteringAndNonlinearFourierTransform][DSNFT]
§2.6.

**Checks.**

- `F(x) = 1/(x + 1 + 2i)`, holomorphic in the upper half-plane: at `x = 1/2`,
  `H(Re F) = −0.32 = Im F` and `−H(Im F) = 0.24 = Re F`.
- *Negative control.* `F(x) = 1/(x + 1 − 2i)` has a pole in the upper half-plane: at `x = 1/2`
  the first condition gives `−0.32` against `Im F = 0.32`.
- `F = P_1 + i Q_1 = (i/π)/(x + i)`: `𝓕 F (ξ) = 2 e^{−2πξ} 1_{ξ > 0}`, which vanishes for
  `ξ < 0`; at `ξ = 0.4` the value is `0.1620052`, and at `ξ = −0.4` it is `0`.
- *Negative control (uniform bound).* `G(z) = e^{−z²}` is entire, its boundary values are in
  `L²`, and `∫ |G(x + iy)|² dx = √(π/2) e^{2y²}` is finite for each `y` (`9.2608084` at `y = 1`)
  but unbounded; `𝓕 G (−0.4) = √π e^{−0.16π²} = 0.3653967 ≠ 0`, so the uniform bound cannot be
  weakened to finiteness for each `y`.

### 4.2 Eigenfunctions and the spectrum

Let `φ_n(x) = (1 + ix)^n/(1 − ix)^{n+1}`, `n ∈ ℤ` (King (4.328)–(4.344), pp. 195–197).

- **Eigenfunctions** (`hasHilbertTransformAt_cayley`). `H φ_n = −i φ_n` for `n ≥ 0` and
  `H φ_n = i φ_n` for `n < 0`, at every point. Route: `φ_n` for `n ≥ 0` is the boundary value of
  `(1 + iz)^n/(1 − iz)^{n+1}`, holomorphic in the upper half-plane with decay `|z|^{−1}`, so 4.1
  applies pointwise through partial fractions in `1/(x + i)`; `φ_{−n−1} = conj φ_n` conjugates
  the eigenvalue.
- **Basis** (`exists_orthonormal_cayley`). The functions `π^{−1/2} φ_n` form a Hilbert basis of
  `L²(ℝ)` (King, p. 197, after Higgins). Route: the Cayley transform `x ↦ (x − i)/(x + i)`
  carries `L²(ℝ, dx/(π(1 + x²)))` unitarily onto `L²` of the circle and `φ_n` to
  `e^{inθ}` up to the factor `(1 − ix)^{−1}`; completeness of the trigonometric system is
  Mathlib's Hilbert basis of `L²` of the circle.
- **Spectrum** (`spectrum_rieszTransform_real`). The spectrum of `H` on `L²` is `{i, −i}`: `H` is
  the unitary multiplier by `−i sign ξ`, whose essential range is `{−i, i}`, and both values are
  eigenvalues by the eigenfunctions above.
- **Multiplicity.** Each of `±i` has infinite multiplicity, by the basis; one line from it.

*Needs:* 1.1, 1.4, 4.1; Mathlib's Fourier basis of the circle and `spectrum`; Tau Ceti
`RieszTransform/Hilbert`.

**Checks.**

- At `x = 0.7`, `H φ_n = −i φ_n` for `n = 0, 1, 2` and `H φ_n = i φ_n` for `n = −1, −2`
  (differences below `10⁻³⁰` at 30 digits).
- `‖φ_3‖₂² = π`; `⟨φ_0, φ_1⟩ = 0` and `⟨φ_2, φ_{−1}⟩ = 0`.
- *Negative control.* `φ_0 = 1/(1 − ix) = (1 + ix)/(1 + x²) = P_1 π + i π Q_1`, so
  `H φ_0 = π(Q_1 − i P_1) = −i φ_0`; the eigenvalue `+i` would give `π(−Q_1 + iP_1)`, which
  fails at every `x ≠ 0`.

## Layer 5: algebraic identities

### 5.1 Operators commuting with translations and dilations

- **Operators commuting with translations are multipliers.** A bounded operator `T` on `Lᵖ(ℝ)`,
  `1 < p < ∞`, that commutes with translations has a symbol `m ∈ L^∞` with `‖m‖_∞ ≤ ‖T‖` such
  that for every `f ∈ L² ∩ Lᵖ`, `T f ∈ L²` and `𝓕(T f) = m · 𝓕 f` almost everywhere (Grafakos,
  Theorem 2.5.2, p. 146, and Theorem 2.5.10, p. 154, in dimension one). Route: `T` commutes with
  convolution by integrable functions (an `Lᵖ`-valued Bochner integral of translates). For
  Schwartz `f, g`, `∫ T f · g = ∫ f · R T R g` with `R` the reflection, since both are the value at
  `0` of the continuous function `T f ∗ R g = f ∗ T(R g)`; so `T` is bounded on Schwartz functions
  in the `L^{p'}` norm with the same constant, and the Riesz–Thorin theorem of Tau Ceti (module
  `Normed/Interpolation/ComplexMethod/RieszThorin`, at `θ = 1/2`) gives
  `‖T f‖₂ ≤ ‖T‖ ‖f‖₂`. With a real Gaussian `γ` and real Schwartz `φ`,
  `T(φ ∗ γ) = (T φ) ∗ γ = φ ∗ T γ`, and `TauCeti.coeFn_fourier_convolutionLp` turns this into
  `𝓕(T φ) 𝓕 γ = 𝓕 φ 𝓕(T γ)`, which extends to complex `φ` by linearity; so
  `m = 𝓕(T γ)/𝓕 γ`, and `‖m 𝓕 φ‖₂ ≤ ‖T‖ ‖𝓕 φ‖₂` for all Schwartz `φ` gives `‖m‖_∞ ≤ ‖T‖`.
- **Uniqueness** (`exists_eq_add_hilbertTransform_of_commute`). A bounded operator `T` on `Lᵖ`,
  `1 < p < ∞`, that commutes with translations and positive dilations is `c I + d H` for
  constants `c, d` (King (4.82), p. 157). Route: by the previous bullet `T` is the multiplier
  with a bounded symbol `m` on `L² ∩ Lᵖ`; dilation invariance makes `m` homogeneous of degree
  `0`, so constant on each half-line, and `T = c I + d H` on `L² ∩ Lᵖ` by 1.4; extend by density
  with 1.3.
- **With reflection.** If `T` also anticommutes with `f ↦ f(−·)`, then `c = 0` and `T` is a
  multiple of `H` (King (4.104)–(4.110), p. 160; Grafakos, Exercise 5.1.11(a), p. 332, on `L²`);
  one line from the theorem.

*Needs:* 1.3, 1.4; Mathlib's `𝓕` on `L²` and Bochner integrals in `Lᵖ`; Tau Ceti
`Fourier/L2Multiplier/Basic` and `Normed/Interpolation/ComplexMethod/RieszThorin`.

**Checks.**

- The translation `f ↦ f(· − a)` has symbol `m(ξ) = e^{−2πiaξ}`, with `‖m‖_∞ = 1`, its norm on
  every `Lᵖ`; `H` has symbol `−i sign ξ`, with `‖m‖_∞ = 1 ≤ A_p` (3.1).
- `T = H` and `T = I` satisfy the hypotheses, with `(c, d) = (0, 1)` and `(1, 0)`.
- `T = P₊ = ½(I + iH)` gives `(c, d) = (1/2, i/2)`.
- *Negative control.* The reflection `f ↦ f(−·)` commutes with positive dilations but not with
  translations, and is not of the form `c I + d H`.

### 5.2 Moments and convolution

- **The moment formula** (`HasHilbertTransformAt.pow_mul`). If `H f` exists at `x` with value
  `L` and `t^m f` is integrable for every `m < n`, then
  `H(t^n f)(x) = x^n L − π⁻¹ Σ_{k<n} x^k ∫ t^{n−1−k} f(t) dt` (King (4.111), p. 160, and (4.113),
  p. 161). Route: `(x^n − t^n)/(x − t) = Σ_k x^k t^{n−1−k}` in the truncated integrals. No
  integrability of `t^n f` itself is needed: for `n ≥ 1`, on `{ε < |x − t|}` the integrand
  `t^n f(t)/(x − t)` is `t^{n−1} f(t)` times `t/(x − t)`, and `|t/(x − t)| ≤ 1 + |x|/ε`; for
  `n = 0` the conclusion is the hypothesis.
- **Convolution** (`hilbertTransform_convolution_ae`). For `f ∈ Lᵖ`, `1 < p < ∞`, and `h ∈ L¹`,
  `H(f ∗ h) = (H f) ∗ h` almost everywhere (King (4.157), p. 168). Route: the identity holds for
  the truncations by Fubini; pass to the limit in `Lᵖ` (1.3), with Young's inequality.

*Needs:* 1.1, 1.3.

**Checks.**

- `n = 1`, `f = P_1`, `x = 0.7`: `H(t P_1)(0.7) = −0.2136308 = 0.7 · Q_1(0.7) − 1/π`.
- `n = 2`, `f = 1/(π(1 + t²)²)`, `x = 0.7`: both sides `−0.0255927`.
- `H(1_{[0,1]} ∗ P_1)(0.3) = (1_{[0,1]} ∗ Q_1)(0.3) = −0.0497516`.
- *Negative control.* Without the correction term, `n = 1` would give `0.7 · Q_1(0.7) = 0.1046791`.

### 5.3 Products: Bedrosian, Tricomi and Cotlar

- **Bedrosian's theorem** (`hilbertTransform_mul_of_fourier_support`). For `f, g ∈ L²` and
  `a > 0` with `𝓕 f = 0` a.e. on `|ξ| > a` and `𝓕 g = 0` a.e. on `|ξ| < a`,
  `H(f g) = f · H g` almost everywhere (King (4.257), p. 184; King uses angular frequency). Route:
  `𝓕 f` has compact support, so it is integrable and `f` is bounded; hence `f g` and `f · H g` lie
  in `L¹ ∩ L²`. By the second convolution theorem of 2.1, `𝓕(f g) = 𝓕 f ∗ 𝓕 g` and
  `𝓕(f · H g) = 𝓕 f ∗ (−i sign · 𝓕 g)`; on the support of `𝓕 f(η) 𝓕 g(ξ − η)` the sign of `ξ` is
  that of `ξ − η`, so the second is `−i sign ξ · 𝓕(f g)`, and 1.4 concludes.
- **Tricomi's identity** (`hilbertTransform_tricomi`). For `f ∈ L^{p₁}`, `g ∈ L^{p₂}`, `p₁, p₂ > 1`
  and `1/p₁ + 1/p₂ < 1`, `H(f H g + g H f) = H f · H g − f g` almost everywhere (King
  (4.269)–(4.270), p. 187). Route: for real Schwartz `f, g`, `F = f + iHf` and `G = g + iHg` are
  bounded, lie in `L²` and have transforms vanishing on `(−∞, 0)` (1.4, 4.1); so `F G ∈ L²`, and
  by the second convolution theorem of 2.1 its transform `𝓕 F ∗ 𝓕 G` also vanishes there. The
  second condition of 4.1 for `F G`, `Re(F G) = −H(Im(F G))`, is the identity. Complex `f, g`
  follow by bilinearity, and general `f, g` by density with 3.1 and Hölder's inequality.
- **Products of eigenfunctions.** If `H f = α f` and `H g = β g` with `α + β ≠ 0`, then
  `H(f g) = (αβ − 1)/(α + β) f g`; one line from Tricomi's identity (King (4.350), p. 199).
- **Cotlar's identity** (`hasHilbertTransformAt_mul_hilbertTransform`). For real Schwartz `f`,
  `(H f)² = f² + 2 H(f H f)` at every point (Grafakos (5.1.23), p. 320): Tricomi's identity with
  `g = f`, read pointwise.

*Needs:* 1.4, 2.1 (the convolution theorems on `L²`), 3.1, 4.1; Mathlib's Fourier inversion.

**Checks.**

- Bedrosian with `f(t) = (sin πt/(πt))²`, so `𝓕 f` vanishes off `[−1, 1]`, and
  `g(t) = cos(6πt) f(t)`, so `𝓕 g` vanishes on `|ξ| < 2`: `H g = sin(6πt) f(t)`, and at `t = 0.3`
  both sides of Bedrosian's identity are `−0.3191279`.
- *Negative control.* With `g(t) = cos(πt/2) f(t)` the supports overlap, and the two sides
  differ at `t = 0.3`: `0.6184141` against `0.4231891`.
- Tricomi with `f = P_1`, `g = P_2` at `x = 0.7`: both sides `−0.0228689`.
- Cotlar with `f = P_1` at `x = 0.7`: both sides `0.0223627`.

## Downstream consumers

- ConjugateFunctionAndFiniteHilbertTransform copies the definitions of 1.1 and uses the line
  theory (§§1.1–1.3, 2.1, 3.1–3.2, 4.2, 5.2–5.3) for the conjugate function on the circle, the
  table of pairs and the finite Hilbert transform; it transfers the constant of 3.1.
- StieltjesTransform copies the definitions of 1.1.
- RadonTransform uses the Schwartz case of 1.1 and the bridge 1.4 for the inversion formula in
  even dimension.
- Analytic signals, envelope and instantaneous phase in signal processing (Bedrosian, 5.3).

## Scope and ownership

**Owned here.** The principal-value transform on the line for scalar functions: the definitions
`hilbertTruncated`, `HasHilbertTransformAt`, `hilbertTransform`, `maximalHilbertTransform`,
`pichoridesConstant` and `conjugatePoissonKernel`, and all Lean-named headlines above.

**Consumed, not restated.**

- Tau Ceti: the `L²` operator `TauCeti.rieszTransform ℂ 1` with its symbol, isometry, square,
  adjoint, kernel and `Lᵖ` bound; the endpoint failures on `L¹` and `L^∞`; the weak type bound of
  the `L²` operator on `L¹`; the Riesz projection; the half-plane Poisson kernel, its Fourier
  transform and its Schwarz integral; the transform of the convolution of an integrable real
  kernel with an `L²` function; the Riesz–Thorin theorem.
- [BochnerSpaces](../BochnerSpaces/README.md) §5.2 and
  [OperatorsOnBochnerSpaces](../OperatorsOnBochnerSpaces/README.md) §5.1: approximate identities
  in `Lᵖ` for every integrable kernel, and at Lebesgue points for kernels with an integrable
  radially decreasing majorant, with the maximal bound.
- [RealVariableHarmonicAnalysis](../RealVariableHarmonicAnalysis/README.md): Calderón–Zygmund
  decomposition and weak type `(1, 1)` of singular integrals (§1.4), the Riesz-transform
  characterization of `H¹` (§3.2), Cotlar's inequality (§8.1), and the Cauchy integral on
  Lipschitz graphs (§9.2), whose flat case is `π H`. A Check of §3.2 there is the Fourier form of
  Kober's theorem, with `R_j f` defined by its symbol; 3.4 here is the statement for the
  principal value.
- [PDE](../PDE/README.md) §2.3: Calderón–Zygmund operators and Mihlin multipliers in `ℝⁿ`, with the
  Hilbert transform as an instance.
- [HilbertTransformAndLittlewoodPaleyTheory][HTLP]: the complexification of scalar multipliers
  (§1.1); truncations and UMD bounds (§1.2), whose scalar case is M. Riesz's theorem with `Lᵖ` and
  almost everywhere convergence of the truncations; and the identification of the principal value
  on inverse Fourier transforms of `L¹` with the symbol `−i sign ξ` (§2.2). UMDSpaces §3.2 gives
  the UMD constant of `ℂ`.
- [DiracScatteringAndNonlinearFourierTransform][DSNFT]
  §2.6: Hardy spaces of the half-plane and their Paley–Wiener description.

**Boundaries with neighbouring roadmaps.** The conjugate function on the circle, the finite
Hilbert transform on an interval, the airfoil equation and the tables of elementary and
special-function pairs on the line (trigonometric, Gaussian, Bessel, Struve) are
ConjugateFunctionAndFiniteHilbertTransform's. The doubly truncated principal value
`π⁻¹ ∫_{ε<|t|<R} f(x − t) dt/t`, with `ε → 0` and `R → ∞` independently, is
[HilbertTransformAndLittlewoodPaleyTheory][HTLP] §1.2's; it is the limit in which `H cos = sin`
holds, since the single truncations of `cos` are not integrable. Principal value as a tempered
distribution, its Fourier transform, and the identity `H φ = π⁻¹ (p.v. 1/x) ∗ φ` for Schwartz `φ`
belong to TemperedDistributionsHomogeneousAndPrincipalValue; they are not stated here, and no
route here uses them.

## Exact supplier contracts

### From Mathlib

- `ProbabilityTheory.cauchyPDFReal` (the Poisson kernel `P_y`), Hölder's inequality in `eLpNorm`
  form, `HolderOnWith`, `Lp.fourierTransformₗᵢ` (Plancherel's theorem), Fourier inversion,
  `spectrum`, `Orthonormal`, the Fourier basis of the circle, the reflection formula of the Gamma
  function, `Real.tan`, `Real.cot`, `SchwartzMap`.

### From Tau Ceti

- `RieszTransform/Basic`, `RieszTransform/Hilbert`, `RieszTransform/Kernel`: the `L²` operator
  `TauCeti.rieszTransform`, `TauCeti.exists_eLpNorm_rieszTransform_le`,
  `TauCeti.norm_rieszTransform_real_apply`,
  `TauCeti.rieszTransform_rieszTransform_apply`, `TauCeti.adjoint_rieszTransform`,
  `TauCeti.not_exists_eLpNorm_one_rieszTransform_real_le`,
  `TauCeti.not_exists_eLpNorm_top_rieszTransform_real_le`,
  `TauCeti.ae_rieszTransform_indicatorConstLp_eq_log_smul`,
  `TauCeti.not_integrable_rieszTransform_indicatorConstLp`, `TauCeti.ae_rieszTransform_eq_integral`,
  `TauCeti.hasStandardKernel_rieszTransform`,
  `TauCeti.HasStandardKernel.exists_mul_volume_lt_enorm_le`.
- `RieszTransform/RieszProjection`: `TauCeti.rieszProjection`,
  `TauCeti.rieszProjection_eq_smul_add`.
- `Complex/UpperHalfPlane/Poisson/Basic` and `Function`:
  `TauCeti.upperHalfPlanePoissonKernel_add_mul_I_eq_cauchyPDFReal`,
  `TauCeti.upperHalfPlaneSchwarzIntegralFunNormalized`,
  `TauCeti.differentiableOn_upperHalfPlaneSchwarzIntegralFun`,
  `TauCeti.re_upperHalfPlaneSchwarzIntegralFun`,
  `TauCeti.upperHalfPlaneSchwarzIntegralFunNormalized_sub_upperHalfPlaneSchwarzIntegralFun`.
- `Complex/UpperHalfPlane/Poisson/Fourier`: the Fourier transform `e^{−2πy|ξ|}` of the
  half-plane Poisson kernel at height `y`.
- `Fourier/L2Multiplier/Basic`: `TauCeti.coeFn_fourier_convolutionLp`, the transform of the
  convolution of an integrable real kernel with an `L²` function (2.1, 5.1).
- `Normed/Interpolation/ComplexMethod/RieszThorin`: the Riesz–Thorin theorem for operators on
  Lebesgue spaces (5.1).

### From [RealVariableHarmonicAnalysis](../RealVariableHarmonicAnalysis/README.md)

- §1.2: the Hardy–Littlewood maximal inequality, for 1.3 and 3.2.
- §1.4: weak type `(1, 1)` of Calderón–Zygmund operators, for the maximal bound of 1.3.
- §8.1: Cotlar's inequality for the maximal truncation of operators with standard kernels.

### From [HilbertTransformAndLittlewoodPaleyTheory][HTLP]

- §1.1: a conjugate-symmetric scalar symbol has the same norm on complex and on real inputs.
- §1.2 with UMDSpaces §3.2, at `E = ℂ`: for `f ∈ Lᵖ`, `1 < p < ∞`, the truncations converge in
  `Lᵖ` and almost everywhere to a limit bounded in `Lᵖ`.
- §2.2: the principal value on inverse Fourier transforms of integrable functions is the
  multiplier `−i sign ξ`, for the bridge 1.4.

### From [BochnerSpaces](../BochnerSpaces/README.md)

- §5.2: for every integrable kernel `k`, of arbitrary support, and `1 ≤ p < ∞`,
  `k_ε ∗ f → (∫ k) f` in `Lᵖ` as `ε → 0⁺`, with `k_ε(x) = ε⁻¹ k(x/ε)` (2.1).

### From [OperatorsOnBochnerSpaces](../OperatorsOnBochnerSpaces/README.md)

- §5.1: if `|φ| ≤ Φ` for an integrable, nonnegative, radially decreasing `Φ`, then
  `sup_ε ∫ |φ_ε(y)| |f(x − y)| dy ≤ ‖Φ‖₁ M f(x)` at every `x`, and `φ_ε ∗ f → (∫ φ) f(x)` at
  every Lebesgue point `x` of `f` with `M f(x) < ∞`, which for `f ∈ Lᵖ` is every Lebesgue point
  (2.1, 3.2).

### From [DiracScatteringAndNonlinearFourierTransform][DSNFT]

- §2.6: the boundary map of the half-plane Hardy space `H²` is an isometry onto the functions
  with `𝓕 g = 0` a.e. on `(−∞, 0)`, with the Fourier–Laplace formula for the extension.

## Beyond this roadmap

- **Davis's constant.** The best weak type `(1, 1)` constant of `H` is
  `(1 + 3⁻² + 5⁻² + ⋯)/(1 − 3⁻² + 5⁻² − ⋯)` (Davis, by Brownian motion); the proof needs
  conformal invariance of planar Brownian motion, which no roadmap owns.
- **The Poincaré–Bertrand formula in `Lᵖ`.** Interchanging two principal-value integrations at
  the cost of `−φ₁ φ₂` (King (4.19), p. 148) needs the theory of iterated singular integrals on
  products, which no roadmap owns; ConjugateFunctionAndFiniteHilbertTransform does not state the
  form on an interval either.
- **Hille–Tamarkin.** If `f` and `H f` are integrable then `H(H f) = −f` (King, (4.428)–(4.429),
  p. 211). The
  sources state it without proof, and the known proofs pass through the boundary theory of the
  half-plane Hardy space `H¹` in Smirnov's sense, which no roadmap owns.

## Prior formalization

- **lean-SFIT** (commit `33d8c89`) proves without `sorry`, in `SFIT/Hilbert/`:
  `Basic/PrincipalValue` (the definitions of 1.1, linearity, translation, positive dilation and
  reflection, one direction each, and the moment formula of 5.2 without a hypothesis on `t^n f`),
  `Basic/Kernels` (the same `conjugatePoissonKernel`), `Pointwise` (the Hölder and Schwartz cases
  of 1.1), `Algebra` (the parity rules of 1.2), `L2` (almost everywhere existence on `Lᵖ`,
  `1 ≤ p < ∞`, and the bridge of 1.4), `Lp` (the `Lᵖ` bound with Pichorides' constant of 3.1 and
  the elementary bounds), `Poisson` (the Cauchy integral, `H P_y = Q_y`, `𝓕 Q_y` and the almost
  everywhere limit of 2.1), and `Cayley` (the eigenfunctions of 4.2). Most of the other headlines
  are stated there with `sorry`, among them the `Lᵖ` convergence of the truncations.
- **lean-DLMF** (commit `6f46232b`) proves, with the opposite sign of the kernel, almost
  everywhere existence on `Lᵖ`, `1 ≤ p < ∞`, the bridge to Tau Ceti's operator, the bound with
  Pichorides' constant (in the form `∫ |H f|^p ≤ A_p^p ∫ |f|^p`, with a definition of the
  constant identical to `pichoridesConstant`) and the conjugate Poisson limit, in
  `DLMF/AlgebraicAnalytic/Transforms/` (modules Hilbert, HilbertL2 and HilbertMaximal).
  lean-SFIT transfers these through `SFIT/Hilbert/Basic/Bridge`.

## References

- F. W. King, *Hilbert Transforms*, vol. 1, Cambridge University Press, 2009: Chapter 4.
- L. Grafakos, *Classical Fourier Analysis*, 3rd ed., Springer, 2014: §§2.5, 5.1, 5.3.
- S. K. Pichorides, On the best values of the constants in the theorems of M. Riesz, Zygmund and
  Kolmogorov, *Studia Math.* **44** (1972), 165–179.
- H. Kober, A note on Hilbert's operator, *Bull. Amer. Math. Soc.* **48** (1942), 421–427.
- E. M. Stein and G. Weiss, An extension of a theorem of Marcinkiewicz and some of its
  applications, *J. Math. Mech.* **8** (1959), 263–284.
- B. Davis, On the weak type (1, 1) inequality for conjugate functions, *Proc. Amer. Math. Soc.*
  **44** (1974), 307–311.

[DSNFT]: ../DiracScatteringAndNonlinearFourierTransform/README.md
[HTLP]: ../HilbertTransformAndLittlewoodPaleyTheory/README.md
