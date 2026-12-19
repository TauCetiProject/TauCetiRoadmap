# Roadmap: Integral Transforms: Continuous Wavelet and Weinstein Transforms

**Summary.** This roadmap builds three transforms that analyse a function by translates and dilates
of a single profile or by the joint eigenfunctions of a singular Laplacian. For the continuous
wavelet transform on the line it proves that admissibility forces mean zero and is preserved by
convolution, the Fourier form of the transform with its continuity and bound, the isometry with the
admissibility constant over all scales and over positive scales, the characterization of the range
by its reproducing kernel, and the Haar and Mexican hat examples in closed form. For the Bessel
wavelet transform, built on the Hankel convolution of order `ν > −1/2`, it proves the transform form
and the isometry, with Parseval's identity of the normalized Hankel transform on `L¹ ∩ L²` and its
agreement there with the unitary Hankel transform it consumes. For the Weinstein transform on
`ℝ^{d−1} × (0, ∞)` it proves Poisson's form, the bounds and the singular differential equation of
the normalized Bessel function, then the continuity, the multiplication formula and
Riemann–Lebesgue, the Gaussian, the operational rules, inversion on `L¹`, the Schwartz-space
isomorphism, Plancherel, and the translation and convolution with Young's inequality.

The roadmap is a synthesis of several sources: Debnath and Shah, Debnath and Bhatta and the
handbook chapter of Sheng for the continuous wavelet transform, Upadhyay and Maurya for the Bessel
wavelet transform, and Upadhyay and Sartaj for the Weinstein transform. The triangle kernel, the
Hankel convolution and the normalized Bessel function are FourierCosineSineAndHankelTransforms
(§§5.1–5.3). The abstract orthogonality relations of
square-integrable representations are [DufloMoore](../RepresentationTheory/DufloMoore/README.md);
the short-time Fourier transform is [TimeFrequencyAnalysis](../TimeFrequencyAnalysis/README.md);
discrete orthonormal wavelets are
[SplinesAndMultiresolution](../SplinesAndMultiresolution/README.md) (Layers 5–6); the Bessel
functions and their bounds are [SpecialFunctionsBessel](../SpecialFunctionsBessel/README.md).

## How to read the build

Layer 1 is the continuous wavelet transform on `L²(ℝ)`: admissibility (1.1), the wavelet family
and the transform (1.2), the isometry and the range (1.3), and the examples (1.4). Layer 2 is the
Bessel wavelet transform on `L²(dm_ν)`: the normalized Hankel transform on `L¹ ∩ L²(dm_ν)` (2.1),
the transform and its Fourier–Bessel form (2.2), and the isometry (2.3). Layer 3 is the
normalized Bessel function `𝔧_ν`: Poisson's form (3.1), the bounds (3.2) and the singular
differential equation with uniqueness (3.3). Layer 4 is the Weinstein transform: the measure, the
kernel, the space `𝒮_*` and the operator (4.1), the transform on `L¹_α` (4.2), the Gaussian and
the operational rules (4.3), inversion and Plancherel (4.4), and the translation and convolution
(4.5).

Layers 1 and 3 are independent. Layer 2 needs the triangle kernel and the Hankel convolution of
the supplier and the real-axis bound `|𝔧_ν| ≤ 1`, which it takes from SpecialFunctionsBessel §6.5;
Layer 4 needs Layer 3. Each layer needs only earlier layers and the suppliers.

## Conventions

- **Fourier transform.** Mathlib's `𝓕 f ξ = ∫ e^{−2πitξ} f(t) dt` on `ℝ`, and on `L²(ℝ)` its
  unitary extension `MeasureTheory.Lp.fourierTransformₗᵢ`. The admissibility constant
  `C_ψ = ∫ |𝓕ψ(ξ)|²/|ξ| dξ` does not depend on the normalization of the Fourier transform, since
  `dξ/|ξ|` is invariant under dilation: Debnath and Shah use `ψ̂(ω) = ∫ e^{−iωt} ψ(t) dt`, and
  Debnath and Bhatta use `(2π)^{−1/2} ∫ e^{−iωt} ψ(t) dt` with `C_ψ = 2π ∫ |ψ̂(ω)|²/|ω| dω`; all
  three give the same `C_ψ`. Formulas for `ψ̂` itself are quoted after rescaling to `𝓕`.
- **Inner product.** `⟨f, g⟩ = ∫ f conj(g)`; Mathlib's inner product on `L²` is conjugate-linear
  in its first argument, so `W_ψ f(a, b) = ⟨f, ψ_{a,b}⟩` is Mathlib's inner product of `ψ_{a,b}`
  and `f`.
- **Wavelet family.** `ψ_{a,b}(t) = |a|^{−1/2} ψ((t − b)/a)` for `a ≠ 0`; the scale `a` ranges
  over `ℝ \ {0}` unless "positive scales" is said. At `a = 0` the definitions give the junk value
  `0`; `{a = 0}` is a null set and every statement assumes `a ≠ 0` or integrates over it.
- **Hankel side.** For real `ν > −1/2`: `𝔧_ν(z) = Γ(ν + 1) ₀𝐅₁(; ν + 1; −z²/4)`, the measure
  `dm_ν(r) = r^{2ν+1} dr/(2^ν Γ(ν + 1))` on `(0, ∞)`, the triangle kernel `D_ν`, the normalized
  transform `f̃(k) = ∫ f(r) 𝔧_ν(kr) dm_ν(r)` and the Hankel convolution `f # g` are the definitions
  of FourierCosineSineAndHankelTransforms §5.1, copied verbatim. `𝔧_ν` is not DLMF's spherical
  Bessel function. Upadhyay and Maurya use the symmetric kernel `(xy)^{1/2} J_μ(xy)` on Lebesgue
  measure; the bridge is `h_ν[x^{ν+1/2} ψ](k) = k^{ν+1/2} ψ̃(k)` (2.2).
- **Weinstein side.** `E` is a finite-dimensional real inner product space with
  `d − 1 = finrank ℝ E ≥ 0` (Upadhyay and Sartaj's `n`), points are `x = (x', x_d) : E × ℝ`, and
  `x_d > 0` is the half-space; `α > −1/2` is real. The kernel is `e^{−i⟨x', ξ'⟩} 𝔧_α(x_d ξ_d)`
  with the angular exponential of the source, and the factor `(2π)^{−(d−1)/2}` sits in the measure
  `μ_α`, which makes the transform unitary. All functions are complex-valued; values on
  `{x_d ≤ 0}`, a `μ_α`-null set, do not matter.
- **Junk values.** Bochner integrals are `0` where the integrand is not integrable, so every
  statement carries an integrability or `L^p` hypothesis. Quantities that can be infinite
  (`C_ψ`, `C_{ν,ψ}`) are `ℝ≥0∞`-valued lower integrals.

## Layer 1: the continuous wavelet transform

### 1.1 Admissibility

- **The admissibility constant** (`waveletAdmissibility`): for `ψ ∈ L²(ℝ)`,
  `C_ψ = ∫ |𝓕ψ(ξ)|²/|ξ| dξ ∈ [0, ∞]`; `ψ` is a wavelet when `ψ ≠ 0` and `C_ψ < ∞`, that is when
  `0 < C_ψ < ∞` (Debnath–Shah, Definition 3.2.1, (3.2.1), p. 95; Debnath–Bhatta, Definition 19.2.1,
  (19.2.1), p. 594). The theorems with a Lean name assume `C_ψ < ∞` only and are trivial at `ψ = 0`;
  the prose statements with `C_ψ⁻¹` or `C_ψ^{−1/2}` are for wavelets.
- **Mean zero** (`integral_eq_zero_of_waveletAdmissibility_lt_top`): if moreover `ψ ∈ L¹`, then
  `∫ ψ = 0` (Debnath–Shah, remark after Definition 3.2.1, p. 95).
- **A sufficient condition** (`waveletAdmissibility_lt_top_of_integral_eq_zero`): if
  `ψ ∈ L¹ ∩ L²`, `t ψ(t)` is integrable and `∫ ψ = 0`, then `C_ψ < ∞`.
- **Convolution** (`waveletAdmissibility_convolution_le`): for `ψ ∈ L²` and `φ ∈ L¹`, `ψ ∗ φ ∈ L²`
  and `C_{ψ∗φ} ≤ ‖φ‖₁² C_ψ` (Debnath–Shah, Theorem 3.2.1, pp. 97–98; Debnath–Bhatta, Theorem
  19.2.1, p. 595). Both sources also assume `φ` bounded, which is not needed.

*Proof route.* Mean zero: `𝓕ψ` is continuous for `ψ ∈ L¹` and agrees almost everywhere with the
`L²` transform (Tau Ceti); if `𝓕ψ(0) ≠ 0`, then `|𝓕ψ|²/|ξ| ≥ c/|ξ|` near `0`, which is not
integrable. The sufficient condition: since `∫ ψ = 0`,
`𝓕ψ(ξ) = ∫ (e^{−2πitξ} − 1) ψ(t) dt`, and `|e^{−2πitξ} − 1| ≤ 2π|t||ξ|` with the first moment
gives `|𝓕ψ(ξ)| ≤ 2π|ξ| ∫ |t||ψ(t)| dt`, so the integral over `|ξ| < 1` is finite; over `|ξ| ≥ 1`
it is at most `‖ψ‖₂²` (Plancherel; the `L¹` and `L²` transforms agree almost everywhere, Tau
Ceti). Convolution: the `L²`
transform of `ψ ∗ φ` is `𝓕ψ · 𝓕φ` (Mathlib's `Real.fourier_mul_convolution_eq` on `L¹ ∩ L²` and
density), and `|𝓕φ| ≤ ‖φ‖₁`.

*Needs:* Mathlib `MeasureTheory.Lp.fourierTransformₗᵢ`, `Real.fourier_mul_convolution_eq`;
Tau Ceti `TauCeti/Analysis/Fourier/LpSpace.lean`, `TauCeti/Analysis/Fourier/Continuous.lean`.

**Checks.**
- Haar wavelet (1.4): `C_ψ = 2 log 2 = 1.386294`, and `∫₀^∞ |𝓕ψ|²/ξ dξ = log 2` is half of it.
- Mexican hat (1.4): `C_ψ = 2π`. Debnath–Shah's `ψ̂(ω) = √(2π) ω² e^{−ω²/2}` gives the same
  `∫ |ψ̂(ω)|²/|ω| dω = 2π`, as the dilation invariance predicts.
- Negative control: the Morlet function `e^{5it − t²/2}` has `∫ ψ = √(2π) e^{−25/2} = 9.34133e−6`,
  small but not zero, so `C_ψ = ∞` by the mean-zero condition.
- Negative control: dropping the weight `1/|ξ|` gives `∫ |𝓕ψ|² = ‖ψ‖₂² = 1` for the Haar wavelet,
  not `2 log 2`.

### 1.2 The wavelet family and the transform

- **The family** (`waveletDilate`): `ψ_{a,b}(t) = |a|^{−1/2} ψ((t − b)/a)` (Debnath–Shah,
  (3.2.13), p. 100).
- **The transform** (`waveletTransform`): `W_ψ f(a, b) = ∫ conj(ψ_{a,b}(t)) f(t) dt` (Debnath–Shah,
  Definition 3.2.2, p. 100; Debnath–Bhatta, Definition 19.2.2, (19.2.4), p. 597).
- **The family on `L²`** (`fourier_waveletDilate`): for `ψ ∈ L²` and `a ≠ 0`, `ψ_{a,b} ∈ L²`,
  `‖ψ_{a,b}‖₂ = ‖ψ‖₂` and `𝓕ψ_{a,b}(ξ) = |a|^{1/2} e^{−2πibξ} 𝓕ψ(aξ)` almost everywhere
  (Debnath–Shah, (3.2.8)–(3.2.10), p. 99; Debnath–Bhatta, (19.2.2)–(19.2.3), p. 594).
- **The Fourier form** (prose): for `ψ, f ∈ L²` and `a ≠ 0`,
  `W_ψ f(a, b) = |a|^{1/2} ∫ 𝓕f(ξ) conj(𝓕ψ(aξ)) e^{2πibξ} dξ` (Debnath–Shah, p. 103). It is
  `MeasureTheory.Lp.inner_fourier_eq` applied to `ψ_{a,b}` and `f`, with the formula for `𝓕ψ_{a,b}`
  above.
- **Continuity and bound** (`continuousOn_waveletTransform`): `W_ψ f` is continuous on
  `{a ≠ 0}` and `|W_ψ f(a, b)| ≤ ‖f‖₂ ‖ψ‖₂`.
- **Linearity and covariance** (prose): `W_ψ f` is linear in `f` and conjugate-linear in `ψ`;
  `W_ψ[f(· − c)](a, b) = W_ψ f(a, b − c)` and `W_ψ[s^{−1/2} f(·/s)](a, b) = W_ψ f(a/s, b/s)` for
  `s > 0` (Debnath–Shah, Theorem 3.2.2(i)–(iii), p. 104, and Debnath–Bhatta, Theorem 19.2.4,
  p. 600, where the dilation carries another power of `c`). Each is a change of variables in the
  defining integral.

*Proof route.* The norm by the substitution `t = at' + b`; the Fourier transform of `ψ_{a,b}` by
Tau Ceti's rules for dilation and translation on `L¹ ∩ L²`, extended by density. The bound is
Cauchy–Schwarz; continuity holds because `(a, b) ↦ ψ_{a,b}` is continuous into `L²` on `a ≠ 0`
(continuity of translation in `L²`, Tau Ceti, and of dilation, by density of continuous functions
with compact support).

*Needs:* 1.1; Mathlib `MeasureTheory.Lp.inner_fourier_eq`; Tau Ceti
`TauCeti/Analysis/Fourier/ChangeOfVariables.lean`,
`TauCeti/MeasureTheory/Function/Lp/Translation.lean`.

**Checks.**
- `f = e^{−t²/2}` and the Mexican hat `ψ`: since `ψ = −g''` with `g = e^{−t²/2}`, the transform is
  `W_ψ f(a, b) = −|a|^{3/2} (2π)^{1/2} |a| s^{−1/2} (b²/s² − 1/s) e^{−b²/(2s)}` with `s = 1 + a²`.
- Quadrature and this closed form give `0.6282324466` at `(0.8, 0.3)`.
- They give `0.8783613174` at `(−1.7, 0.9)`, a negative scale.
- Negative control: the factor `|a|^{−1}` in place of `|a|^{−1/2}` (the `L¹` normalization) gives
  `0.7023852` at `(0.8, 0.3)`, and then `‖ψ_{a,b}‖₂ = |a|^{−1/2} ‖ψ‖₂` is not constant.
- Haar wavelet at `a = 2`, `b = 1`: `ψ_{2,1} = 2^{−1/2} (1_{[1,2)} − 1_{[2,3)})`, of norm `1`.
- Mexican hat: `𝓕ψ(0.37) = √(2π) (2π · 0.37)² e^{−2π² · 0.37²} = 0.9083645`, by quadrature and the
  closed form. Negative control: the unrescaled angular formula `√(2π) ξ² e^{−ξ²/2}` gives
  `0.3204542` at `ξ = 0.37`.

### 1.3 The isometry and the range

- **Isometry** (`integral_waveletTransform_mul_conj`): for a wavelet `ψ` and `f, g ∈ L²`,
  `W_ψ f(a, b) conj(W_ψ g(a, b)) a^{−2}` is integrable on `ℝ²` and
  `∫∫ W_ψ f conj(W_ψ g) db da/a² = C_ψ ⟨f, g⟩` (Debnath–Shah, Theorem 3.2.3, (3.2.20)–(3.2.21),
  p. 104; Debnath–Bhatta, Theorem 19.2.2, (19.2.8)–(19.2.9), p. 598).
- **The isometry as a map** (prose): for a wavelet `ψ`, `C_ψ^{−1/2} W_ψ` is a linear isometry of
  `L²(ℝ)` into `L²(ℝ², a^{−2} da db)`, and its range is closed. This is the isometry with `f = g`.
- **Positive scales** (`integral_waveletTransform_mul_conj_pos`): if `2 ∫₀^∞ |𝓕ψ(ξ)|²/ξ dξ = C_ψ`,
  that is, the frequencies `ξ > 0` and `ξ < 0` carry equal halves of `C_ψ` (for example when `ψ`
  is real-valued), the integral over `a > 0` is `(C_ψ/2) ⟨f, g⟩`. This adapts the isometry; the
  condition is Debnath–Shah's, opening of §3.3, p. 106, and the route is below. Sheng in
  Poularikas, §10.2.1.1, (10.14), p. 10-6, states the positive-scale isometry with the full-line
  constant `C_ψ` and no symmetry condition; the factor `1/2` and the condition are needed, since
  for `𝓕f` supported in `ξ > 0` the integral is `‖f‖²` times the half of `C_ψ` on `ξ > 0`.
- **Weak inversion** (prose): for a wavelet `ψ`,
  `⟨f, g⟩ = C_ψ⁻¹ ∫∫ W_ψ f(a, b) ⟨ψ_{a,b}, g⟩ db da/a²` for every `g ∈ L²`, that is
  `f = C_ψ⁻¹ ∫∫ W_ψ f(a, b) ψ_{a,b} db da/a²` weakly in `L²` (Debnath–Shah, Theorem 3.2.4, (3.2.24),
  p. 105; Debnath–Bhatta, Theorem 19.2.3, (19.2.14), p. 599). It is the isometry read with `ψ_{a,b}`
  paired against `g`.
- **Range** (`mem_range_waveletTransform_iff`): `F ∈ L²(ℝ², a^{−2} da db)` is `W_ψ f` for some
  `f ∈ L²` if and only if `F(a', b') = ∫∫ F(a, b) K(a', b'; a, b) db da/a²` almost everywhere, with
  the reproducing kernel `K(a', b'; a, b) = C_ψ⁻¹ ⟨ψ_{a,b}, ψ_{a',b'}⟩ = C_ψ⁻¹ W_ψ ψ_{a,b}(a', b')`
  (Sheng in Poularikas, §10.2.1.5, p. 10-7).

*Proof route.* For fixed `a`, the Fourier form 1.2 and Plancherel in `b` give
`∫ W_ψ f conj(W_ψ g) db = |a| ∫ 𝓕f conj(𝓕g) |𝓕ψ(aξ)|² dξ`. Tonelli in `(a, ξ)` with
`∫ |𝓕ψ(aξ)|² da/|a| = C_ψ` for `ξ ≠ 0` gives the case `f = g` as an identity of lower integrals,
then integrability, then polarization. For positive scales, `∫₀^∞ |𝓕ψ(aξ)|² da/a` is the integral
over the half-line containing `ξ`, which is `C_ψ/2` under the symmetry. For the range,
`P = C_ψ⁻¹ W_ψ W_ψ*` is the orthogonal projection onto the range and its kernel is `K`.

*Needs:* 1.2; Mathlib `MeasureTheory.Lp.inner_fourier_eq`.

**Checks.**
- `f = e^{−t²/2}`, Mexican hat `ψ`: `∫ |W_ψ f(a, b)|² db = (3/2) π^{3/2} |a|^5 (1 + a²)^{−5/2}`
  (`0.7946143` at `a = 0.8`, by quadrature and in closed form), and
  `∫∫ |W_ψ f|² db da/a² = 2π^{3/2} = 11.136656 = C_ψ ‖f‖₂²` with `‖f‖₂² = π^{1/2}`.
- Over positive scales the same integral is `π^{3/2} = 5.568328 = (C_ψ/2) ‖f‖₂²`.
- Negative control: with `da db/|a|` in place of `da db/a²` the integral diverges; truncated at
  `0 < a < A` it is `13.99`, `33.12`, `52.35` for `A = 10, 100, 1000`.
- The kernel on the diagonal is `K(a, b; a, b) = ‖ψ‖₂²/C_ψ = 3/(8√π) = 0.2115711` for the Mexican
  hat, not a delta function: the family `ψ_{a,b}` is redundant.

### 1.4 Examples

- **Haar** (`waveletAdmissibility_haar`): `ψ = 1_{[0,1/2)} − 1_{[1/2,1)}` has
  `|𝓕ψ(ξ)| = sin²(πξ/2)/(π|ξ|/2)` for `ξ ≠ 0` and `C_ψ = 2 log 2` (Debnath–Shah, Example 3.2.1,
  (3.2.4)–(3.2.6), p. 96; Debnath–Bhatta, Example 19.2.1, pp. 594–595).
- **Haar, elementary facts** (prose): `∫ ψ = 0` and `‖ψ‖₂ = 1`; `𝓕ψ` decays only like `|ξ|^{−1}`.
- **Mexican hat** (`waveletAdmissibility_mexicanHat`): `ψ(t) = (1 − t²) e^{−t²/2}` has
  `𝓕ψ(ξ) = √(2π) (2πξ)² e^{−2π²ξ²}` and `C_ψ = 2π` (Debnath–Shah, Example 3.2.3, (3.2.11)–(3.2.12),
  p. 100; Debnath–Bhatta, Example 19.2.3, p. 600).
- **Mexican hat moments** (prose): `ψ = −(e^{−t²/2})''`, `∫ ψ = ∫ t ψ = 0` and
  `∫ t² ψ = −2√(2π)`.
- **Morlet** (prose): `ψ(t) = e^{iω₀t − t²/2}` has `∫ ψ = √(2π) e^{−ω₀²/2} ≠ 0`, so `C_ψ = ∞` by
  1.1; the corrected `(e^{iω₀t} − e^{−ω₀²/2}) e^{−t²/2}` has mean zero and `C_ψ < ∞` by 1.1, and is
  nonzero exactly when `ω₀ ≠ 0` (Sheng in Poularikas, §10.2.5.4, pp. 10-13–10-14, which notes that
  the Gabor wavelet has `H(0) ≠ 0`). Both follow from `fourierIntegral_gaussian` and 1.1.

*Proof route.* Haar: integrate `e^{−2πitξ}` over the two half-intervals; after `u = πξ/2`,
`C_ψ = 2 ∫₀^∞ sin⁴u/u³ du`. Since `(sin⁴u)′ = sin 2u − (1/2) sin 4u` and `sin⁴u/(2u²)` vanishes at
`0` and `∞`, one integration by parts gives `∫₀^∞ sin⁴u/u³ du = ∫₀^∞ (g(2u) − g(4u))/u du` with
`g(x) = sin x/x`. Here `g → 1` at `0⁺`, `g → 0` at `∞`, and the integrand is `O(u)` at `0` and
`O(u^{−2})` at `∞`, so Mathlib's `Frullani.integral_Ioi_eq` at `a = 2`, `b = 4` gives `log 2`.
The cosine form after a second integration by parts is not absolutely convergent, and the theorem
does not apply to it. Mexican hat: the
derivative rule on the Gaussian `fourier_gaussian_pi`, then the Gamma integral
`∫₀^∞ ξ³ e^{−4π²ξ²} dξ` (`_root_.integral_rpow_mul_exp_neg_mul_rpow`).

*Needs:* 1.1; Mathlib `Frullani.integral_Ioi_eq`, `fourierIntegral_gaussian`,
`_root_.integral_rpow_mul_exp_neg_mul_rpow`; Tau Ceti
`TauCeti/Analysis/SpecialFunctions/Hermite/FourierIntegral.lean` (Hermite–Gaussian moments).

**Checks.**
- Haar: `|𝓕ψ(0.3)| = 0.4373734` by quadrature and by the formula; `C_ψ = 1.3862944 = 2 log 2`.
  Negative control: Debnath–Shah's `sin²(ω/4)/(ω/4)` read at `ω = ξ` without `ω = 2πξ` gives
  `0.0748595`.
- Mexican hat: `C_ψ = 6.2831853 = 2π`; `∫ t² ψ = −5.0132565 = −2√(2π)`; `‖ψ‖₂² = 3√π/4 = 1.3293404`.
- Morlet at `ω₀ = 5`: `∫ ψ = 9.3413342e−6 = √(2π) e^{−25/2}`; the corrected function has
  `∫ ψ = 0` to 50 digits.

## Layer 2: the Bessel wavelet transform

Throughout, `ν > −1/2` is real and the Hankel objects are those of
FourierCosineSineAndHankelTransforms §5.1 (Conventions).

### 2.1 The normalized Hankel transform on `L¹ ∩ L²(dm_ν)`

- **The unitary transform** (consumed): the Hankel transform `H_ν` is a unitary involution of
  `L²(r dr)` (SpecialFunctionsMotionGroupsBessel §5.2, for `ν > −1`). The map
  `U f = (2^ν Γ(ν + 1))^{−1/2} r^ν f` is unitary from `L²(dm_ν)` onto `L²(r dr)`, and by the bridge
  `f̃(k) = k^{−ν} H_ν(r^ν f)(k)` of FourierCosineSineAndHankelTransforms §5.1 the conjugate
  `U⁻¹ H_ν U` is the normalized transform on smooth functions with compact support in `(0, ∞)`.
  So `U⁻¹ H_ν U` is the unitary normalized Hankel transform of `L²(dm_ν)` (Upadhyay–Maurya,
  (1.78), p. 24, for the symmetric kernel).
- **Agreement on `L¹ ∩ L²`** (prose): for `f ∈ L¹(dm_ν) ∩ L²(dm_ν)` the integral `f̃` agrees
  almost everywhere with `U⁻¹ H_ν U f`.
- **Parseval on `L¹ ∩ L²`** (`integral_hankelTransformNormalized_mul_conj`): for
  `f, g ∈ L¹(dm_ν) ∩ L²(dm_ν)`, `f̃ ∈ L²(dm_ν)` and `∫ f̃ conj(g̃) dm_ν = ∫ f conj(g) dm_ν`.

*Proof route.* Unitarity of `U` is the identity
`|k^{−ν} H_ν(r^ν f)(k)|² dm_ν(k) = |H_ν(r^ν f)(k)|² k dk/(2^ν Γ(ν + 1))`, read in both variables.
For the agreement, approximate `f` in both norms by smooth functions `f_n` with compact support in
`(0, ∞)`; `|𝔧_ν| ≤ 1` on the real line (SpecialFunctionsBessel §6.5, DLMF 10.14.4) makes `f̃_n → f̃`
uniformly, while `f̃_n` converges to `U⁻¹ H_ν U f` in `L²`. Parseval is the agreement with the
unitarity of `U⁻¹ H_ν U`.

*Needs:* SpecialFunctionsMotionGroupsBessel §5.2; SpecialFunctionsBessel §6.5;
FourierCosineSineAndHankelTransforms §5.1.

**Checks.**
- `ν = 0.3`, `f = e^{−r²/2}`: `f̃ = f` (`0.5460744` at `k = 1.1`), and both sides of the norm
  identity are `2^{−ν−1} = 0.4061262`.
- Parseval at `ν = 0.3`, `f = e^{−r²/2}`, `g = e^{−r²}`: `g̃(k) = 2^{−ν−1} e^{−k²/4}`, and both
  sides are `3^{−ν−1} = 0.2397410`.
- Negative control: without the factor `2^ν Γ(ν + 1)` in `dm_ν` the two sides of the last check are
  `0.3233927` and `0.2648937`.

### 2.2 The transform

- **Dilation** (`besselWaveletDilate`): `D_a ψ(z) = a^{−(ν+1)} ψ(z/a)` for `a > 0`.
- **Dilation properties** (prose): `D_a` is unitary on `L²(dm_ν)` and
  `(D_a ψ)~(k) = a^{ν+1} ψ̃(ak)`, by the substitution `z = aw`, under which
  `dm_ν(z) = a^{2ν+2} dm_ν(w)`.
- **The transform** (`besselWaveletTransform`): `B_ψ f(b, a) = (f # conj(D_a ψ))(b)`
  (Upadhyay–Maurya, Definition 1.9, (1.86)–(1.87), p. 25, and (2.7)–(2.9), p. 42, in the normalized
  form). At `b = 0` the triangle kernel vanishes and so does the definition, a junk value on a null
  set.
- **The translate form** (prose): for `b > 0`,
  `B_ψ f(b, a) = ∫ f(y) conj(τ_b D_a ψ(y)) dm_ν(y)` with the Hankel translation
  `τ_b g(y) = ∫ g(z) D_ν(y, b, z) dm_ν(z)` of FourierCosineSineAndHankelTransforms §5.1, since `D_ν`
  is real and symmetric. The contraction `‖τ_b g‖_p ≤ ‖g‖_p` for `1 ≤ p ≤ ∞` is its §5.3.
- **The admissibility constant** (`besselWaveletAdmissibility`):
  `C_{ν,ψ} = ∫₀^∞ |ψ̃(k)|² dk/k ∈ [0, ∞]`.
- **Transform form** (`besselWaveletTransform_eq_integral`): for `ψ, f ∈ L¹ ∩ L²(dm_ν)`, `a > 0`
  and `b > 0`, `B_ψ f(b, a) = a^{ν+1} ∫ 𝔧_ν(bk) f̃(k) conj(ψ̃(ak)) dm_ν(k)` (Upadhyay–Maurya,
  (2.10), p. 43, in the normalized form).
- **The symmetric form** (prose): with `φ(x) = x^{ν+1/2} ψ(x)`, Upadhyay–Maurya's transform is
  `h_ν φ(k) = k^{ν+1/2} ψ̃(k)` and their constant `∫ x^{−2ν−2} |h_ν φ(x)|² dx` equals `C_{ν,ψ}`
  (Upadhyay–Maurya, (1.75), p. 24, and Theorem 2.3, p. 44). The identity is a substitution in the
  kernels.

*Proof route.* The transform form: by the rule for the transform of a translate (supplier §5.3), the
normalized transform of `τ_b D_a ψ` is `𝔧_ν(bk) a^{ν+1} ψ̃(ak)`; the contraction `‖τ_b g‖_p ≤ ‖g‖_p`
(supplier §5.3) puts `τ_b D_a ψ` in `L¹ ∩ L²(dm_ν)`, and Parseval (2.1) against `f` gives the
formula. No real-valuedness of `ψ` is needed, unlike Upadhyay–Maurya, since the conjugate is
kept.

*Needs:* 2.1; FourierCosineSineAndHankelTransforms §§5.1–5.3.

**Checks.**
- The Bessel Mexican hat `ψ(r) = (2ν + 2 − r²) e^{−r²/2} = −L_ν e^{−r²/2}` has
  `ψ̃(k) = k² e^{−k²/2}` (`0.6607501` at `ν = 0.3`, `k = 1.1`).
- Its admissibility constant is `C_{ν,ψ} = ∫₀^∞ k³ e^{−k²} dk = 1/2`.
- Negative control: weighting `|ψ̃|²` by `dm_ν(k)/k^{2ν+2}`, the measure of the transform instead of
  `dk/k`, gives `C_{ν,ψ}/(2^ν Γ(ν + 1)) = 0.4525231` at `ν = 0.3`, not `1/2`.
- Dilation at `ν = 0.3`, `a = 0.7`: `‖D_{0.7} ψ‖² = ‖ψ‖² = 1.2143173`.
- Dilation and transform: `(D_{0.7} ψ)~(1.1) = 0.7^{1.3} ψ̃(0.77) = 0.2772441`.
- Negative control: Upadhyay–Maurya's exponent `a^{−(ν+1/2)}` for the symmetric kernel, used on
  `dm_ν`, gives `‖a^{−(ν+1/2)} ψ(·/a)‖² = a ‖ψ‖² = 0.8500221` at `a = 0.7`; it is not unitary.
- `ν = 1/2`, `f = e^{−r²/2}`, `(b, a) = (0.9, 0.7)`: the Hankel convolution, computed with the
  elementary kernel `D_{1/2}`, and the transform form both give `0.1982101`.
- As `b → 0⁺`, `B_ψ f(b, a) → ⟨f, D_a ψ⟩ = 2(ν + 1) a^{ν+3} (1 + a²)^{−ν−2}`, `0.3202348` at
  `ν = 0.3`, `a = 0.7`.
- Negative control: the dilation `|a|^{−1/2} ψ(·/a)` of 1.2 in place of `D_a` gives
  `a^{ν+1/2} B_ψ f(b, a) = 0.1387471` at the same point, `ν = 1/2`.
- Upadhyay–Maurya's form at `ν = 0.3`, `k = 1.1`: `h_ν φ(k) = k^{ν+1/2} ψ̃(k) = 0.7131015`, and
  their constant is `1/2`.

### 2.3 The isometry

- **Isometry** (`integral_besselWaveletTransform_mul_conj`): for `ψ ∈ L¹ ∩ L²(dm_ν)` with
  `C_{ν,ψ} < ∞` and `f, g ∈ L²(dm_ν)`, `B_ψ f conj(B_ψ g) a^{−2ν−3}` is integrable for
  `dm_ν(b) da` on `(0, ∞)²` and its integral is `C_{ν,ψ} ∫ f conj(g) dm_ν` (Upadhyay–Maurya,
  Theorem 2.3, (2.12), p. 44, and its proof, p. 45, in the normalized form). Their statement
  prints the weight `db da/a²` and the constant `∫ x^{−2μ−2} h_μ ψ(x) dx` without the square; the
  proof on p. 45 uses `a^{−2μ−2}` and `|h_μ ψ|²`.
- **Weak inversion** (prose): for `0 < C_{ν,ψ} < ∞`, that is for `ψ ≠ 0`,
  `f = C_{ν,ψ}⁻¹ ∫₀^∞ ∫₀^∞ B_ψ f(b, a) τ_b D_a ψ dm_ν(b) a^{−2ν−3} da` weakly in `L²(dm_ν)`
  (Upadhyay–Maurya, Theorem 2.4, p. 46). It is the isometry read weakly.

*Proof route.* As in 1.3: for fixed `a`, the transform form and Plancherel (2.1) in `b` give
`∫ |B_ψ f(b, a)|² dm_ν(b) = a^{2ν+2} ∫ |f̃(k)|² |ψ̃(ak)|² dm_ν(k)` for `f ∈ L¹ ∩ L²`; Tonelli with
`∫₀^∞ |ψ̃(ak)|² da/a = C_{ν,ψ}` for `k > 0` gives `C_{ν,ψ} ‖f‖²`; density in `f` (the map
`f ↦ B_ψ f(b, a)` is continuous on `L²(dm_ν)` by Cauchy–Schwarz and the contraction of the
translate, 2.2) and polarization finish.

*Needs:* 2.1, 2.2.

**Checks.**
- `ν = 1/2`, Bessel Mexican hat, `f = e^{−r²/2}`: at `a = 0.7` both sides of the Plancherel step
  are `0.0270409`; the double integral is `0.1767767 = 2^{−ν−2} = C_{ν,ψ} ‖f‖²`.
- Negative control: the weight `a^{−2}` of 1.3 in place of `a^{−2ν−3}` gives `0.7071068` at
  `ν = 1/2`.

## Layer 3: the normalized Bessel function

`𝔧_ν` is the copied definition of FourierCosineSineAndHankelTransforms §5.1; `𝔧_ν(0) = 1`,
`𝔧_ν` is even and entire, and `𝔧_ν(z) = Γ(ν + 1) (2/z)^ν J_ν(z)` for `z ≠ 0` (prose: unfolding
and the ₀𝐅₁ form of `J_ν`, SpecialFunctionsBessel §2.3).

### 3.1 Poisson's form

- **Poisson's form** (`besselJNormalized_eq_integral_cos`): for `Re ν > −1/2` and every complex
  `z`, `𝔧_ν(z) = 2Γ(ν + 1)/(√π Γ(ν + 1/2)) ∫₀¹ (1 − t²)^{ν−1/2} cos(zt) dt` (Upadhyay–Sartaj,
  (4.15), p. 33).

*Proof route.* Poisson's integral DLMF 10.9.4 (SpecialFunctionsBessel §5.1) multiplied by
`Γ(ν + 1)(2/z)^ν` gives the identity on the slit plane; both sides are entire in `z`, so it
extends to all `z`. Alternatively, expand `cos(zt)` and integrate termwise against the Beta
weight.

*Needs:* SpecialFunctionsBessel §5.1; Tau Ceti `TauCeti/Analysis/SpecialFunctions/Beta/Basic.lean`.

**Checks.**
- `ν = 0.3`, `z = 1.7 + 0.4i`: both sides are `0.5321062 − 0.1909791 i`, and so is
  `Γ(ν + 1)(2/z)^ν J_ν(z)`.

### 3.2 Bounds

- **Derivative bounds** (`norm_iteratedDeriv_besselJNormalized_le`): for real `ν > −1/2`, real `x`,
  complex `ζ` and `k ≥ 0`, `|d^k/dζ^k 𝔧_ν(xζ)| ≤ |x|^k e^{|Im ζ| |x|}` (Upadhyay–Sartaj,
  Proposition 4.1(1)–(2), p. 34).
- **Boundedness on the real axis** (`forall_norm_besselJNormalized_le_one_iff`): `|𝔧_ν(xζ)| ≤ 1`
  for every real `x` if and only if `ζ` is real (Upadhyay–Sartaj, Proposition 4.1(3), p. 34).

*Proof route.* Differentiate Poisson's form (3.1) under the integral:
`|t^k cos^{(k)}(xζt)| ≤ e^{|Im ζ||x|}` on `[0, 1]`, and the weight is positive with total mass `1`.
The case `k = 0` on the real line is also DLMF 10.14.4 (SpecialFunctionsBessel §6.5). For the
converse of the second item, `𝔧_ν(iy) = Γ(ν + 1) Σ (y/2)^{2m}/(m! Γ(ν + m + 1))` exceeds `1` for
`y ≠ 0`, and a general non-real `ζ` reduces to this by Poisson's form and the growth of the
hyperbolic cosine.

*Needs:* 3.1; SpecialFunctionsBessel §6.5.

**Checks.**
- `ν = 0.3`, `x = 2.5`, `ζ = 0.8 + 0.6i`: `|𝔧_ν(xζ)| = 0.9704744 ≤ e^{1.5} = 4.4816891`, and the
  second derivative has modulus `3.4929260 ≤ x² e^{1.5} = 28.0105567`.
- `|𝔧_{0.3}(5.3)| = 0.1465001 ≤ 1`, and `𝔧_ν(0) = 1`.
- Negative control: `𝔧_{0.3}(2i) = 1.9543663 > 1`; boundedness by `1` fails off the real axis.

### 3.3 The singular differential equation

- **The equation** (`besselJNormalized_ode`): for real `ν`, complex `λ` and `t > 0`,
  `u(t) = 𝔧_ν(tλ)` satisfies `u'' + (2ν + 1)/t · u' = −λ² u` (Upadhyay–Sartaj, (4.12), p. 33, last
  variable).
- **Uniqueness** (`eq_besselJNormalized_of_ode`): for `ν > −1/2`, a function `C²` on `[0, ∞)` that
  satisfies the equation on `(0, ∞)` with `u(0) = 1` and `u'(0) = 0` is `𝔧_ν(tλ)`
  (Upadhyay–Sartaj, (4.12)–(4.13), p. 33).

*Proof route.* The equation is termwise on the series, or from the derivative of `₀𝐅₁` (Tau Ceti).
Tau Ceti proves the zonal case `ν = n/2 − 1` for integer `n`
(`TauCeti/Analysis/SpecialFunctions/Bessel/Zonal/Basic.lean`), whose proof carries over to real `ν`.
Uniqueness: the difference `v` satisfies `(t^{2ν+1} v')' = −λ² t^{2ν+1} v` with `v(0) = v'(0) = 0`;
integrating twice gives a Volterra equation `v(t) = −λ² ∫₀^t K(t, s) v(s) ds` with
`K(t, s) = s(1 − (s/t)^{2ν})/(2ν)` for `ν ≠ 0` and `s log(t/s)` at `ν = 0`. On `0 < s ≤ t ≤ T` the
kernel is nonnegative and bounded: for `ν > 0`, `K(t, s) ≤ s/(2ν) ≤ T/(2ν)`; for `ν = 0`,
`K(t, s) ≤ t/e ≤ T/e`; for `−1/2 < ν < 0`,
`K(t, s) = s((t/s)^{2|ν|} − 1)/(2|ν|) ≤ T^{2|ν|} s^{1−2|ν|}/(2|ν|) ≤ T/(2|ν|)`, since `2|ν| < 1`. So
`m(t) = sup_{[0,t]} |v|` satisfies `m(t) ≤ c ∫₀^t m`, and Grönwall
(`norm_le_gronwallBound_of_norm_deriv_right_le`, applied to the integral `∫₀^t m`) gives `v = 0`.

*Needs:* Mathlib `Complex.regularizedHGFun`, `norm_le_gronwallBound_of_norm_deriv_right_le`;
Tau Ceti `TauCeti/Analysis/SpecialFunctions/RegularizedHypergeometric/Basic.lean`.

**Checks.**
- `ν = 0.3`, `λ = 1.3`, `t = 0.8`: the residual of the equation is below `10^{−50}`, and
  `u'(0) = 0`.
- Negative control: the coefficient `2ν/t` in place of `(2ν + 1)/t` leaves the residual
  `0.5766486`.

## Layer 4: the Weinstein transform

Throughout, `α > −1/2` and `d − 1 = finrank ℝ E` (Conventions).

### 4.1 The measure, the kernel, the space `𝒮_*` and the operator

- **The measure** (`weinsteinMeasure`): `μ_α = (2π)^{−(d−1)/2} dx' ⊗ dm_α(x_d)`, that is
  `dμ_α(x) = A_α x_d^{2α+1} dx` on `x_d > 0` with `A_α = (2π)^{−(d−1)/2}/(2^α Γ(α + 1))`
  (Upadhyay–Sartaj, (4.2)–(4.5), p. 30).
- **The kernel** (`weinsteinKernel`): `Λ_α(x, ξ) = e^{−i⟨x', ξ'⟩} 𝔧_α(x_d ξ_d)` (Upadhyay–Sartaj,
  (4.13), p. 33).
- **The kernel's equation and bound** (prose): `Δ_{α,x} Λ_α(x, ξ) = −|ξ|² Λ_α(x, ξ)` on `x_d > 0`,
  `Λ_α(0, ξ) = 1`, `Λ_α(x, ξ) = Λ_α(ξ, x)` and `|Λ_α| ≤ 1` for real `x, ξ`; with uniqueness, `Λ_α`
  is the solution of the system (4.12) (Upadhyay–Sartaj, (4.12)–(4.14), p. 33, and Proposition
  4.2, p. 34). These follow from 3.2 and 3.3 and the exponential in `x'`.
- **The space** (`weinsteinSchwartz`): `𝒮_*` is the set of functions that agree on `x_d > 0` with a
  Schwartz function on `E × ℝ` even in `x_d` (Upadhyay–Sartaj, Definition 4.1, p. 29, corrected:
  the source's rapidly decreasing smooth functions on the closed half-space include functions such
  as `x_d e^{−|x|²}` whose even extension is not smooth; for those the operational rule 4.3 holds
  at `k = 1` but fails for `k ≥ 2` when `α ≤ 1/2`, and Theorem 4.2 fails for every `α`).
- **Inclusion** (prose): `𝒮_* ⊆ L^p_α` for `1 ≤ p ≤ ∞` (Upadhyay–Sartaj, Lemma 4.1, p. 31), from
  `(1 + |x|²)^{−k} x_d^{2α+1}` being integrable for large `k`.
- **Density** (`dense_weinsteinSchwartz`): `𝒮_*` is dense in `L^p_α` for `1 ≤ p < ∞`
  (Upadhyay–Sartaj, Theorem 4.1, p. 31).
- **The operator** (`weinsteinOperator`): `Δ_α = Δ_{x'} + ∂²_{x_d} + (2α + 1)/x_d · ∂_{x_d}`, the
  Laplacian in `x'` plus the Bessel operator `L_α` in `x_d` (Upadhyay–Sartaj, (4.9)–(4.11),
  pp. 32–33).

*Proof route.* Density: a smooth function with compact support in the open half-space, extended
evenly in `x_d`, lies in `𝒮_*`; on that open set `μ_α` has a continuous positive density, so
`MeasureTheory.Lp.dense_hasCompactSupport_contDiff` applies after transport. The kernel's
equation is 3.3 in `x_d` and the second derivative of the exponential in `x'`.

*Needs:* 3.2, 3.3; Mathlib `MeasureTheory.Lp.dense_hasCompactSupport_contDiff`;
FourierCosineSineAndHankelTransforms §5.1.

**Checks.**
- Measure, `d = 2`, `α = 0.3`: `∫ e^{−|x|²} dμ_α = 2^{−α−3/2} = 0.2871746`.
- Measure, `d = 1` (`E` trivial), `α = 0.3`: `∫ e^{−x_d²} dμ_α = 2^{−α−1} = 0.4061262`.
- Measure, density form at `d = 2`, `α = 0.3`: `A_α = (2π)^{−1/2}/(2^α Γ(α + 1)) = 0.3610612`.
- Negative control: without the factor `(2π)^{−(d−1)/2}` the mass at `d = 2` is `0.7198399`.
- Kernel, `d = 2`, `α = 0.3`, `x = (0.5, 0.6)`, `ξ = (0.4, 1.1)`:
  `Λ_α(x, ξ) = e^{−0.2i} 𝔧_α(0.66) = 0.8998895 − 0.1824166 i`.
- Kernel bound at the same point: `|Λ_α(x, ξ)| = 0.9181922 ≤ 1`.
- Kernel at the origin: `Λ_α(0, ξ) = 1`.
- Negative control: with the unnormalized `J_α` in place of `𝔧_α` the kernel is `0` at `x = 0`.
- Operator: `Δ_α e^{−t|x|²} = (4t²|x|² − 2t(d − 1) − 2t(2α + 2)) e^{−t|x|²}`; at `t = 0.7`,
  `α = 0.3` and `x = (0.3, 0.9)` both sides are `−1.7447707`.
- Operator, negative control: the kernel equation at `t = 0.8`, `λ = 1.3` is the check of 3.3;
  with `2α/x_d` in place of `(2α + 1)/x_d` it fails (residual `0.5766486`).
- `𝒮_*`: `e^{−|x|²}` belongs to it, and the Hankel part of its transform decays faster than any
  power (`ξ_d^{2α+3}` times it is below `10^{−24}` at `ξ_d = 20` and `40`, `α = 0.3`).
- `𝒮_*`: `(1 + |x|²)^{−1}` does not belong to it (Upadhyay–Sartaj, Example, p. 30).
- Negative control: `x_d e^{−|x|²}` is the restriction of a Schwartz function but not of an even
  one, so it is not in `𝒮_*`; the Hankel part of its transform decays only like `ξ_d^{−(2α+3)}`
  (`ξ_d^{2α+3}` times it is `−1.3300909` at `ξ_d = 20` and `−1.3026871` at `ξ_d = 40`).

### 4.2 The transform on `L¹_α`

- **The transform** (`weinsteinTransform`): `𝓕_α φ(ξ) = ∫ Λ_α(x, ξ) φ(x) dμ_α(x)` for
  `ξ ∈ E × ℝ` (Upadhyay–Sartaj, Definition 4.2, (4.17), p. 34). The transform is even in `ξ_d`,
  since `𝔧_α` is even.
- **Continuity and bound** (`continuous_weinsteinTransform`): for `φ ∈ L¹_α`, `𝓕_α φ` is
  continuous and `|𝓕_α φ(ξ)| ≤ ‖φ‖_{L¹_α}` (Upadhyay–Sartaj, Proposition 4.3, p. 35).
- **Multiplication formula** (`integral_weinsteinTransform_mul`): for `φ, ψ ∈ L¹_α`,
  `∫ 𝓕_α φ · ψ dμ_α = ∫ φ · 𝓕_α ψ dμ_α` (Upadhyay–Sartaj, Proposition 4.4, (4.19), p. 36).
- **Riemann–Lebesgue** (`tendsto_weinsteinTransform_cocompact`): `𝓕_α φ(ξ) → 0` as `|ξ| → ∞`.

*Proof route.* Continuity and the bound by dominated convergence with `|Λ_α| ≤ 1`; the
multiplication formula by Fubini and the symmetry of `Λ_α`. Riemann–Lebesgue: by density (4.1)
reduce to `φ ∈ 𝒮_*`, where 4.3 with `k = 1` gives `|ξ|² |𝓕_α φ(ξ)| ≤ ‖Δ_α φ‖_{L¹_α}`.

*Needs:* 3.2, 4.1, 4.3 (the case `k = 1`, whose proof does not use this section).

**Checks.**
- The bound for the positive Gaussian `φ = e^{−t|x|²}` (4.3) at `t = 0.7`, `α = 0.3`, `d = 2`:
  `𝓕_α φ(0.4, 1.1) = 0.3345611 ≤ 𝓕_α φ(0) = ‖φ‖_{L¹_α} = 1.4^{−1.8} = 0.5457196`.
- The multiplication formula for `φ = e^{−t|x|²}` and `ψ = e^{−s|x|²}` at `t = 0.7`, `s = 0.4`,
  `α = 0.3`, `d = 2`: both sides are `(1 + 4ts)^{−(α + (d+1)/2)} = 0.2585803` by quadrature.

### 4.3 The Gaussian and the operational rules

- **Gaussian** (`weinsteinTransform_gaussian`): for `t > 0`,
  `𝓕_α[e^{−t|x|²}](ξ) = (2t)^{−(α + (d+1)/2)} e^{−|ξ|²/(4t)}` (Upadhyay–Sartaj, Example, p. 35,
  with `n = d − 1`).
- **Operational rules** (`weinsteinTransform_iterate_weinsteinOperator`): for `φ ∈ 𝒮_*` and
  `k ≥ 0`, `𝓕_α(Δ_α^k φ)(ξ) = (−|ξ|²)^k 𝓕_α φ(ξ)`, and `Δ_α^k(𝓕_α φ)(ξ) = 𝓕_α((−|x|²)^k φ)(ξ)`
  for `ξ_d > 0` (Upadhyay–Sartaj, Proposition 4.5, (4.20)–(4.21), p. 36).

*Proof route.* Gaussian: Fubini over the product measure; the `x'` factor by
`fourier_gaussian_innerProductSpace` after the rescaling `ξ' = 2πv`, and the `x_d` factor by
Weber's integral DLMF 10.22.51 (SpecialFunctionsBessel §11.2). Operational
rules: `k = 1` and induction, since `Δ_α` maps `𝒮_*` into itself. In `x'` integrate by parts; in
`x_d`, `L_α` is symmetric for `x_d^{2α+1} dx_d` and the boundary terms at `0` vanish because the
even extension has `∂_{x_d} φ = 0` there; then 3.3. The second rule by differentiation under the
integral, dominated by 3.2.

*Needs:* 3.2, 3.3, 4.2; Mathlib `fourier_gaussian_innerProductSpace`; SpecialFunctionsBessel
§11.2.

**Checks.**
- `d = 2`, `α = 0.3`, `t = 0.7`, `ξ = (0.4, 1.1)`: quadrature and the formula give `0.3345611`.
  Negative control: the exponent `α + d/2` gives `0.3958580`.
- The operational rule at the same point for the Gaussian: both sides are `−0.4583487`.

### 4.4 Inversion and Plancherel

- **Inversion** (`weinsteinTransform_inversion`): if `φ ∈ L¹_α` and `𝓕_α φ ∈ L¹_α`, then
  `φ(x) = ∫ conj(Λ_α(x, ξ)) 𝓕_α φ(ξ) dμ_α(ξ)` for almost every `x` (Upadhyay–Sartaj, (4.18),
  p. 34).
- **`𝒮_*` onto itself** (`weinsteinTransform_mem_weinsteinSchwartz`): `𝓕_α` maps `𝒮_*` into
  itself, and `𝓕_α` applied to `ξ ↦ 𝓕_α φ(−ξ', ξ_d)` returns `φ` on `x_d > 0` (Upadhyay–Sartaj,
  Theorem 4.2, (4.22), p. 37).
- **Bijection** (prose): `𝓕_α` is a bijection of `𝒮_*` with `𝓕_α⁻¹ φ(ξ) = 𝓕_α φ(−ξ', ξ_d)`,
  since the reflection `ξ' ↦ −ξ'` commutes with `𝓕_α`.
- **Plancherel** (`exists_linearIsometryEquiv_eq_weinsteinTransform`): `𝓕_α` extends from `𝒮_*`
  to a linear isometry equivalence of `L²_α` (Upadhyay–Sartaj, Theorem 4.3, p. 38).
- **Parseval on `𝒮_*`** (prose): `∫ φ conj(ψ) dμ_α = ∫ 𝓕_α φ conj(𝓕_α ψ) dμ_α` for
  `φ, ψ ∈ 𝒮_*` (Upadhyay–Sartaj, Proposition 4.6, (4.23), p. 37). It is the isometry,
  polarized.

*Proof route.* Inversion on `𝒮_*`: the transform factors through the Fourier transform in `x'` and
the normalized Hankel transform in `x_d`, so Fubini reduces it to Fourier inversion in `x'`
(Mathlib, after rescaling) and Hankel inversion in `x_d` (FourierCosineSineAndHankelTransforms
§2.2 through the bridge of §5.1). An alternative avoids Hankel inversion: the Gaussian 4.3 and
the translation 4.5 give an approximate identity, and dominated convergence finishes. On `L¹`:
both sides are locally integrable and agree against every test function by the multiplication
formula, hence almost everywhere. `𝒮_*` onto itself: smoothness and decay of all derivatives,
from the operational rules (4.3) and the derivative bounds (3.2); evenness in `ξ_d` is built in.
Plancherel: the isometry on the dense `𝒮_*` (inversion plus the multiplication formula), extended
by continuity; onto because the extension maps `𝓕_α φ(−ξ', ξ_d)` to `φ`.

*Needs:* 4.1–4.3; FourierCosineSineAndHankelTransforms §§2.2, 5.1; Mathlib
`MeasureTheory.Integrable.fourierInv_fourier_eq`.

**Checks.**
- Gaussians are their own transforms up to scaling: at `t = 1/2`, `𝓕_α[e^{−|x|²/2}] = e^{−|ξ|²/2}`,
  so inversion and Plancherel hold for it with `‖e^{−|x|²/2}‖²_{L²_α} = 2^{−α−3/2} = 0.2871746` at
  `d = 2`, `α = 0.3`.
- Negative control: inversion with `Λ_α` in place of `conj(Λ_α)` returns `φ(−x', x_d)`; for the
  `x'` factor `e^{−(x'−1)²}` at `x' = 0.5` it gives `e^{−2.25} = 0.1053992` instead of
  `e^{−0.25} = 0.7788008`.

### 4.5 Translation and convolution

- **Translation** (`weinsteinTranslation`): `τ_x φ(y) = ∫ φ(x' + y', z) D_α(x_d, y_d, z) dm_α(z)`,
  the Euclidean translation in `x'` and the translation by the kernel `D_α` of
  FourierCosineSineAndHankelTransforms §5.1 in `x_d`. Upadhyay–Sartaj's translation (4.31)–(4.32),
  p. 39, is `φ(x' − y', ·)` in `x'`; the one here composes it with `y' ↦ −y'`, so that `τ_x` is the
  natural translation.
- **Angular form, positivity and `τ_x 1 = 1`** (prose): for `x_d, y_d > 0`, with
  `ρ = (x_d² + y_d² + 2x_d y_d cos ϑ)^{1/2}`,
  `τ_x φ(y) = Γ(α + 1)/(√π Γ(α + 1/2)) ∫₀^π φ(x' + y', ρ) sin^{2α} ϑ dϑ`, by the substitution
  `z = ρ`; `τ_x` maps nonnegative functions to nonnegative functions and `τ_x 1 = 1` (the
  normalization in the supplier's §5.2).
- **Contraction** (`eLpNorm_weinsteinTranslation_le`): `‖τ_x φ‖_{L^p_α} ≤ ‖φ‖_{L^p_α}` for
  `1 ≤ p ≤ ∞` and `x_d > 0`.
- **Transform of a translate** (`weinsteinTransform_weinsteinTranslation`): for `φ ∈ L¹_α` and
  `x_d > 0`, `𝓕_α(τ_x φ)(ξ) = e^{+i⟨x', ξ'⟩} 𝔧_α(x_d ξ_d) 𝓕_α φ(ξ)`. This is Upadhyay–Sartaj,
  Lemma 4.2, (4.34), p. 39, for the translation here. For their own translation the factor is
  `e^{−i⟨x', ξ'⟩} 𝔧_α(x_d ξ_d) 𝓕_α φ(−ξ', ξ_d)`; their (4.34) omits the reflection `ξ' ↦ −ξ'`.
- **Convolution** (`weinsteinConvolution`): `(φ ∗_α ψ)(x) = ∫ τ_x φ(−y', y_d) ψ(y) dμ_α(y)`
  (Upadhyay–Sartaj, Definition 4.5, (4.30), p. 39, where the reflection in `y'` is part of their
  translation).
- **Convolution theorem** (`weinsteinTransform_weinsteinConvolution`): for `φ, ψ ∈ L¹_α`,
  `φ ∗_α ψ ∈ L¹_α` and `𝓕_α(φ ∗_α ψ) = 𝓕_α φ · 𝓕_α ψ` (Upadhyay–Sartaj, Theorems 4.5–4.6,
  (4.38), pp. 40–41).
- **Young's inequality** (`eLpNorm_weinsteinConvolution_le`): for `1 ≤ p, q ≤ ∞` and
  `1/p + 1/q = 1/r + 1`, `‖φ ∗_α ψ‖_r ≤ ‖φ‖_p ‖ψ‖_q` in `L^·_α` (Upadhyay–Sartaj, Proposition
  4.7, (4.39)–(4.41), p. 42).

*Proof route.* The translation and the convolution are products: in `x'` the Euclidean
translation and convolution scaled by `(2π)^{−(d−1)/2}`, in `x_d` the translation by `D_α` and the
Hankel convolution of the supplier. The contraction follows from Minkowski's integral inequality in
`x_d`, with the contraction of the Hankel translation (supplier §5.3), and translation invariance in
`x'`. The transform of a translate: Fubini, the Euclidean shift `e^{+i⟨x', ξ'⟩}`, and the transform
of a Hankel translate (supplier §5.3) in `x_d`. The convolution theorem and Young's inequality: the
supplier's §5.3 in `x_d` combined with the Euclidean results in `x'` (Mathlib
`Real.fourier_mul_convolution_eq` and Tau Ceti's Young inequality), by the same three-exponent
Hölder argument on the product measure.

*Needs:* 4.1, 4.2; FourierCosineSineAndHankelTransforms §§5.1–5.3; Tau Ceti
`TauCeti/Analysis/Convolution/Young.lean`.

**Checks.**
- `τ_x 1 = 1`: `Γ(1.3)/(√π Γ(0.8)) ∫₀^π sin^{0.6} ϑ dϑ = 1` at `α = 0.3`.
- Product formula in angular form at `α = 0.3`, `x_d = 0.7`, `y_d = 1.2`, `λ = 1.5`:
  `𝔧_α(1.05) 𝔧_α(1.8) = 0.3826186`, equal to the angular integral and to the supplier's triangle-
  kernel integral. Negative control: the angular integral without the weight `sin^{2α} ϑ`, with
  constant `1/π`, gives `0.3949288`.
- The `x_d` part of the transform of a translate for `e^{−r²}` at `x_d = 0.6`, `ξ_d = 1.1`,
  `α = 0.3`: both sides are `0.2755628`.
- The `x'` part, `d = 2`, `φ(y) = e^{−(y−1)²}`, `x' = 0.5`, `ξ' = 0.4`:
  `∫ e^{−iyξ'} φ(x' + y) dy = 1.6690092 − 0.3383249 i = e^{+ix'ξ'} ∫ e^{−iyξ'} φ(y) dy`.
- Negative control: the factor `e^{−ix'ξ'}` with `∫ e^{−iyξ'} φ(y) dy` misses the same value by
  `0.67665`.
- Hankel convolution of `e^{−r²}` and `e^{−r²/2}` at `x_d = 0.6`, `α = 0.3`:
  `(2(a + b))^{−(α+1)} e^{−ab x_d²/(a+b)} = 0.2126312` with `a = 1`, `b = 1/2`, by quadrature.
- For these positive functions the `L¹` norms satisfy `‖φ ∗_α ψ‖₁ = ‖φ‖₁ ‖ψ‖₁ = 0.4061262`.
- Negative control: without the reflection `y' ↦ −y'` the `x'` part is a correlation; for
  `φ(y) = e^{−(y−1)²}`, `ψ(y) = e^{−(y+0.3)²}` at `x' = 0.5` it is `0.9100929` instead of the
  convolution `1.2284969`, and its transform is not `𝓕φ 𝓕ψ`.

## Downstream consumers

No roadmap consumes these results. Natural consumers are Weinstein-type uncertainty principles
and Weinstein wavelet and Gabor transforms, the pseudo-differential operators of Weinstein type
(the later chapters of Upadhyay and Sartaj), and the Bessel wavelet frames and Sobolev-type
spaces of Upadhyay and Maurya.

## Scope and ownership

The roadmap is complete when every target is a theorem of the `TauCeti` namespace with the
hypotheses stated here and every statement of `Suggested.lean` is proved.

Owned here: admissibility, the wavelet family and transform, the isometry over all and over positive
scales, the range and the Haar and Mexican hat examples (Layer 1); Parseval's identity of the
normalized Hankel transform on `L¹ ∩ L²(dm_ν)` and its agreement with the unitary transform, the
Bessel wavelet transform, its transform form and its isometry (Layer 2); Poisson's form, the bounds
and the singular equation of `𝔧_ν` with uniqueness (Layer 3); the Weinstein measure, kernel, space
`𝒮_*`, operator, transform, translation and convolution, with every theorem of Layer 4.

**Not owned here.**
- The normalized Bessel function, the measure `dm_ν`, the triangle kernel, the normalized Hankel
  transform, the Hankel translation and the Hankel convolution, with the product formula, the
  transform rule and contraction of the translation, the convolution theorem and Young's inequality,
  are FourierCosineSineAndHankelTransforms §§5.1–5.3; they are copied or consumed. That roadmap's
  triangle kernel stops at `ν > −1/2`, and so do Layers 2 and 4.
- The Hankel transform `H_ν` on `L²(r dr)` with its inversion and Plancherel theorem is
  SpecialFunctionsMotionGroupsBessel §5.2; 2.1 consumes it, conjugated to `L²(dm_ν)`, and owns only
  its agreement with the integral on `L¹ ∩ L²(dm_ν)` and the Parseval identity there. Tau Ceti's
  zonal Bessel function (`TauCeti/Analysis/SpecialFunctions/Bessel/Zonal/Basic.lean`) is
  `𝔧_{n/2−1}(λr)` for integer `n`; Layer 3 covers all real orders.
- Poisson's integral and the bounds of `J_ν` are SpecialFunctionsBessel's (§§5.1, 6.5); 3.1 and
  3.2 are their normalized forms with the derivative bounds and the converse added.
- [DufloMoore](../RepresentationTheory/DufloMoore/README.md) §2.1 proves the orthogonality relations
  of an irreducible square-integrable representation with its Duflo–Moore operator. The isometry 1.3
  is the instance for the full affine group `ℝ^× ⋉ ℝ` on `L²(ℝ)`, whose Duflo–Moore operator is the
  Fourier multiplier `|ξ|^{−1/2}`; it is proved here directly by Plancherel and Tonelli, with the
  explicit constant. Routing it through DufloMoore §2.1 would need the irreducibility of this
  representation and the identification of its operator, which no roadmap states. Restricted to
  `a > 0` the representation splits into the two Hardy spaces, the representations `T_{±1}` of
  [SpecialFunctionsGroupModels](../SpecialFunctionsGroupModels/README.md) §2.4, which is why the
  positive-scale form needs the symmetry hypothesis. The measure `a^{−2} da db` on `a > 0` is the
  left Haar measure of SpecialFunctionsGroupModels §0.2.
- [TimeFrequencyAnalysis](../TimeFrequencyAnalysis/README.md) owns the short-time Fourier
  transform, the analogue of Layer 1 for the Heisenberg group; nothing is shared.
- [SplinesAndMultiresolution](../SplinesAndMultiresolution/README.md) Layers 5–6 own multiresolution
  analyses and discrete orthonormal wavelets, including the Haar basis; 1.4 treats the Haar
  function only as an admissible profile.
- [RealVariableHarmonicAnalysis](../RealVariableHarmonicAnalysis/README.md) §7.3 uses a Calderón
  reproducing formula on `ℝⁿ` inside its tent-space theory, and
  [HilbertTransformAndLittlewoodPaleyTheory](../HilbertTransformAndLittlewoodPaleyTheory/README.md)
  owns the discrete Littlewood–Paley decomposition; 1.3 is the one-dimensional continuous identity
  with an arbitrary admissible profile.

## Exact supplier contracts

### From Mathlib

- `MeasureTheory.Lp.fourierTransformₗᵢ`, `MeasureTheory.Lp.inner_fourier_eq`: the Fourier
  transform on `L²(ℝ)` and Parseval (1.1–1.3).
- `Real.fourier_mul_convolution_eq`: the convolution theorem on `L¹` (1.1, 4.5).
- `Frullani.integral_Ioi_eq`: Frullani's integral (1.4).
- `MeasureTheory.Integrable.fourierInv_fourier_eq`: Fourier inversion (4.4).
- `fourierIntegral_gaussian`, `fourier_gaussian_innerProductSpace`: Gaussian transforms (1.4, 4.3).
- `_root_.integral_rpow_mul_exp_neg_mul_rpow`: Gamma integrals (1.4).
- `MeasureTheory.Lp.dense_hasCompactSupport_contDiff`: smooth compactly supported functions are
  dense in `L^p` (4.1).
- `norm_le_gronwallBound_of_norm_deriv_right_le`: Grönwall's inequality (3.3).
- `Complex.regularizedHGFun`, `Complex.besselJ`: `₀𝐅₁` and `J_ν` (Layer 3).

### From Tau Ceti

Cited by module; `Suggested.lean` imports only Mathlib.

- `TauCeti/Analysis/Fourier/LpSpace.lean`: the `L²` transform equals the integral on `L¹ ∩ L²`
  (1.1, 1.2).
- `TauCeti/Analysis/Fourier/Continuous.lean`: continuity and the bound `‖𝓕f‖_∞ ≤ ‖f‖₁` (1.1).
- `TauCeti/Analysis/Fourier/ChangeOfVariables.lean`: the transform of a dilate and of a translate
  (1.2).
- `TauCeti/MeasureTheory/Function/Lp/Translation.lean`: continuity of translation in `L^p` (1.2).
- `TauCeti/Analysis/SpecialFunctions/Hermite/FourierIntegral.lean`: Hermite–Gaussian moments (1.4).
- `TauCeti/Analysis/SpecialFunctions/Beta/Basic.lean`: the Beta integral `∫ (1 − x²)^{a−1}` (3.1).
- `TauCeti/Analysis/SpecialFunctions/RegularizedHypergeometric/Basic.lean`: the derivative of
  `₀𝐅₁` (3.3).
- `TauCeti/Analysis/Convolution/Young.lean`: Young's inequality for group convolutions (4.5).

### From FourierCosineSineAndHankelTransforms

- §2.2: pointwise Hankel inversion (4.4).
- §5.1: `besselJNormalized`, `hankelMeasure`, `hankelTriangleKernel`,
  `hankelTransformNormalized`, `hankelConvolution` (verbatim copies), the Hankel translation `τ_b`
  (2.2, 4.5) and the bridge
  `f̃(k) = k^{−ν} H_ν(r^ν f)(k)` (Layers 2–4).
- §5.2: the product formula `∫ 𝔧_ν(zt) D_ν(x, y, z) dm_ν(z) = 𝔧_ν(xt) 𝔧_ν(yt)` with the
  normalization, symmetry and positivity of `D_ν` (2.2, 4.5).
- §5.3: the transform of a Hankel translate and its contraction on `L^p(dm_ν)` (2.2, 4.5), the
  convolution theorem and Young's inequality for the Hankel convolution (4.5).

### From [SpecialFunctionsMotionGroupsBessel](../SpecialFunctionsMotionGroupsBessel/README.md)

- §5.2: the Hankel transform `H_ν` as a unitary involution of `L²(r dr)`, with Plancherel on
  smooth functions with compact support in `(0, ∞)` (2.1).

### From [SpecialFunctionsBessel](../SpecialFunctionsBessel/README.md)

- §2.3: the ₀𝐅₁ form of `J_ν` (Layer 3).
- §5.1: Poisson's integral DLMF 10.9.4 (3.1).
- §6.5: the bound DLMF 10.14.4 for `ν ≥ −1/2` (Layer 2, 3.2).
- §11.2: Weber's integral DLMF 10.22.51 (4.3).

## Beyond this roadmap

- The Bessel wavelet transform and the Weinstein transform for `−1 < ν ≤ −1/2`, where the
  Hankel translation is no longer given by a kernel function.
- The topology of `𝒮_*`, the bicontinuity of `𝓕_α` on it, and Weinstein tempered distributions
  (Upadhyay–Sartaj, Theorem 4.2 for continuity, Definitions 4.3–4.4 and Theorem 4.4, pp. 37–39).
- Pseudo-differential operators of Weinstein type, Weinstein wavelet transforms and uncertainty
  principles (the later chapters of Upadhyay and Sartaj).
- Continuous wavelet transforms in several variables (the similitude group), wavelet frames and
  the discretization of the continuous transform.
- Bessel wavelet transforms on Sobolev-type and Zemanian spaces (Upadhyay and Maurya, later
  chapters).

## Prior formalization

The Lean project [lean-SFIT](https://github.com/bjbraams/lean-SFIT) (Apache 2.0), commit `33d8c89`,
proves without `sorry`, in its Wavelet and Weinstein namespaces (checked with `#print axioms`):

- 1.1: mean zero and the sufficient condition (`SFIT/Wavelet/Elementary.lean`).
- 1.2: the norm of the family, the bound and both covariance rules
  (`SFIT/Wavelet/Elementary.lean`).
- 1.4: the Haar constant `2 log 2`, the Mexican hat transform and constant `2π`, the Morlet
  function and its correction (`SFIT/Wavelet/Haar.lean`, `SFIT/Wavelet/GaussianExamples.lean`).
- 3.1, 3.2 (the derivative bounds) and 3.3 (uniqueness) (`SFIT/Weinstein/Transform.lean`).
- 4.1 (density), 4.2 (continuity, bound and multiplication formula), 4.3 (the Gaussian and the
  operational rule for `k = 1`), 4.4 (inversion on `L¹`, inversion on `𝒮_*` and the `L²`
  isometry equivalence) (`SFIT/Weinstein/Transform.lean`, `SFIT/Weinstein/GaussianIntegral.lean`,
  `SFIT/Weinstein/Operational.lean`, `SFIT/Weinstein/Inversion.lean`).

Its definitions differ in form: the Weinstein translation is the angular integral of 4.5, the
kernel takes a complex `ξ_d`, and the measure is written with the explicit density. The convolution
rule of 1.1, the Fourier form, continuity and isometry of 1.2–1.3, the converse of 3.2, the
Riemann–Lebesgue lemma, `𝓕_α 𝒮_* ⊆ 𝒮_*`, and the translation and convolution theorems of 4.5 are
stated there with `sorry` and are not credited. Layer 2 is not formalized there.

The project [lean-DLMF](https://github.com/bjbraams/lean-DLMF) (Apache 2.0), commit `6f46232b`,
proves without `sorry` Poisson's form of the regularized `₀𝐅₁` for `Re ν > −1/2` and every complex
argument, which is 3.1 divided by `Γ(ν + 1)` (`DLMF/Bessel/ClassicalIntegralTransforms.lean`), and
Weber's integral `∫₀^∞ J_ν(at) e^{−p²t²} t^{ν+1} dt`, the `x_d` factor of 4.3
(`DLMF/Bessel/Sonine.lean`); both checked with `#print axioms`.

## References

The locators refer to these editions; page numbers are printed page numbers.

- L. Debnath and D. Bhatta, *Integral Transforms and Their Applications*, 3rd ed., CRC Press, 2015.
- L. Debnath and F. A. Shah, *Lecture Notes on Wavelet Transforms*, Birkhäuser, 2017.
- Y. Sheng, Wavelet transform, in A. D. Poularikas (ed.), *The Transforms and Applications
  Handbook*, 3rd ed., CRC Press, 2010, Chapter 10.
- S. K. Upadhyay and J. S. Maurya, *The Bessel Wavelet Transform*, Industrial and Applied
  Mathematics, Springer Nature Singapore, 2025.
- S. K. Upadhyay and M. Sartaj, *Pseudo-Differential Operators and the Weinstein Transform*,
  Industrial and Applied Mathematics, Springer Nature Singapore, 2026.
