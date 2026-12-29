# Roadmap: Integral Transforms: Homogeneous Distributions and Principal Values

**Summary.** For the Fourier transform with kernel `e^{−2πi⟨x, ξ⟩}` acting on tempered distributions
by duality, this roadmap proves the explicit transforms and the support theorems of distribution
theory that sit beside the `L¹` and `L²` theories. It proves the rules for translation and
modulation, and for convolution and product with a Schwartz function, and takes the reflection and
dilation rules from Tau Ceti. It defines homogeneity and the tempered distribution of a function
integrable against a power of `(1 + |x|²)⁻¹`, proves that the Fourier transform exchanges the
degrees `γ` and `−n − γ`, and constructs the Riesz family `u_z`, the normalized powers `|x|^z`
continued analytically to all complex `z`, with `𝓕 u_z = u_{−n−z}` and the endpoint `u_{−n}`, a
multiple of the Dirac mass.

It also proves the rules for the gradient and the Laplacian of the Riesz family, and the exchange
and integration by parts rules for a double integral of a singular kernel against two decaying
densities. For a function `Ω` integrable on the unit sphere it constructs the finite part of
`Ω(x/|x|) |x|^{−n}`, which is the principal value when `Ω` has integral `0`, finds its behaviour
under dilations and its Fourier transform, and computes the multiple of the Dirac mass that appears
when a function homogeneous of degree `1 − n` is differentiated, as in the second derivatives of the
Newtonian kernel.

On the line it defines the principal value of `1/x` as the derivative of
`log |x|`, identifies it with the symmetric and truncated integrals and its convolution with a
Schwartz function with the odd-difference integral of the Hilbert transform, computes its transform
`−iπ sgn ξ` and proves the Sokhotski–Plemelj limits for `1/(x ± iε)`. It proves that a compactly
supported distribution has an entire transform of temperate growth, the Paley–Wiener–Schwartz
theorem on the line, the Phragmén–Lindelöf step behind its equivalent forms, the Paley–Wiener
theorem for a strip, the smooth representative of a bounded function whose transform has compact
support, and the transform of the Dirac comb of a lattice.

The roadmap is a synthesis of several sources: Grafakos for the rules, homogeneity, the Riesz
family, the distributions of degree `−n`, compact support and the comb; Hörmander for derivatives of
homogeneous functions; Serov for homogeneity and the Sokhotski–Plemelj formulas;
Zayed for the Paley–Wiener theorems of the strip and of Schwartz; Bracewell for the comb on the
line. It consumes the entire extension and the compact-support theorem for integrable functions of
the companion roadmap FourierTransformPositivityInversionAndClassicalPairs (§3.3), the Fourier
transform of the Riesz kernel for real exponents from
[RieszPotentialTheory](../RieszPotentialTheory/README.md) §1.2, which it continues to complex
exponents, Poisson summation over a lattice from
[ThetaSeries](../ThetaSeries/README.md) §1.1, and the Euclidean Paley–Wiener theorem for smooth
functions from [AutomorphicSpectralTheory](../AutomorphicSpectralTheory/README.md) §1.6. From Tau
Ceti it consumes the Fourier rules for linear changes of variables, Phragmén–Lindelöf for functions
bounded on the line, the Bernstein inequalities and the localized Fourier transform. The
Hilbert transform as an operator is
[HilbertTransformAndLittlewoodPaleyTheory](../HilbertTransformAndLittlewoodPaleyTheory/README.md)
§2.2; here the principal value is a distribution.

## How to read the build

Layer 1 is the calculus of operations: translation, reflection and dilation as pullbacks and their
Fourier rules (1.1, 1.2), and convolution and product with a Schwartz function (1.3). Layer 2 is
homogeneity: the distribution of a function of polynomial growth (2.1), homogeneity and its
behaviour under `𝓕` (2.2), the Riesz family (2.3) and its derivatives (2.5), kernels paired with two
densities (2.4), and the critical degree `−n`: finite parts (2.6), derivatives of functions of
degree `1 − n` (2.7) and transforms (2.8). Layer 3 is the principal value of `1/x`: its
definition and two integral forms (3.1), its transform (3.2) and the Sokhotski–Plemelj limits
(3.3). Layer 4 is about support and growth: compactly supported distributions (4.1), the
Paley–Wiener–Schwartz theorem (4.2) and the strip (4.3). Layer 5 has the smooth representative of a
band-limited bounded function (5.1) and the Dirac comb (5.2).

The layers are in build order: each layer needs only earlier layers and the suppliers. Layer 3
uses 2.1 for `log |x|` and `sgn`, and 1.3 for the convolution of 3.1; 4.2 uses 1.3 for mollified
transforms; Layer 5 uses no earlier section.

## Conventions

- **Space.** `V` is a finite-dimensional real inner product space with Lebesgue measure `volume`
  and `n = finrank ℝ V`. Statements on `ℝⁿ` with coordinates use `EuclideanSpace ℝ ι`; statements
  on the line use `ℝ`.
- **Distributions.** `𝓢'(V, F)` is Mathlib's space of tempered distributions with values in a
  complex normed space `F`: continuous linear maps on `𝓢(V, ℂ)`. The pairing `u φ` is bilinear,
  not sesquilinear. A function `g` of temperate growth gives
  `Function.HasTemperateGrowth.toTemperedDistribution`, an `Lᵖ` class gives
  `MeasureTheory.Lp.toTemperedDistribution`, a measure of temperate growth gives
  `MeasureTheory.Measure.toTemperedDistribution`; `TemperedDistribution.delta x` is `δ_x`. The
  support is Mathlib's `Distribution.dsupport`.
- **Fourier transform.** Mathlib's `𝓕 φ ξ = ∫ e^{−2πi⟨x, ξ⟩} φ(x) dx` on `𝓢(V, ℂ)` and
  `𝓕 u φ = u (𝓕 φ)` on `𝓢'(V, F)` (`TemperedDistribution.fourier_apply`); `𝓕 δ₀ = 1`
  (`TemperedDistribution.fourier_delta_zero`). On `L²(ℝ)` it is Mathlib's `𝓕` on `Lp ℂ 2`. The
  normalizations `(2π)^{−n/2} ∫ e^{∓i⟨x, ξ⟩}` of other sources appear only in Checks and in
  *Prior formalization*.
- **Operations.** `TemperedDistribution.smulLeftCLM F g u` is `g u`; it is meaningful for `g` of
  temperate growth (otherwise Mathlib's multiplication operator is `0`).
  `TemperedDistribution.derivCLM` is `d/dx` on `𝓢'(ℝ, F)`, `⟨u′, φ⟩ = −⟨u, φ′⟩`. The pullbacks
  `translate`, `reflect` and `dilate` are Tau Ceti's `TemperedDistribution.compCLM` along
  `x ↦ x − y`, `x ↦ −x` and `x ↦ a x`.
- **Powers.** `((t : ℝ) : ℂ) ^ z` for `t > 0` is the principal power `e^{z log t}`. `Complex.Gamma`
  is Mathlib's; its value at the poles is `0`, so `Γ(w)⁻¹` is the entire reciprocal Gamma function
  with the value `0` at `w = 0, −1, −2, …`.
- **Lattices.** A lattice is `L : Submodule ℤ V` with `[DiscreteTopology L]` and
  `[IsZLattice ℝ L]`; `ZLattice.covolume L` is Mathlib's covolume and `ZLattice.dual L` is Tau
  Ceti's dual lattice `{m : ⟨m, ℓ⟩ ∈ ℤ for all ℓ ∈ L}`.

## Layer 1: operations and their Fourier rules

### 1.1 Translation, reflection and dilation

- **The operations** (`translate`, `reflect`, `dilate`, `dilationEquiv`): for `y ∈ V` and real
  `a ≠ 0`, `(τ_y u)(φ) = u(φ(· + y))`, `ũ(φ) = u(φ(−·))` and `u(a ·)(φ) = |a|^{−n} u(φ(a⁻¹ ·))`,
  defined as Tau Ceti's pullbacks of tempered distributions along the bijections `x ↦ x − y`,
  `x ↦ −x` and `x ↦ a x` (`dilationEquiv`); on a function of temperate growth each is composition
  with that map (Grafakos, Definition 2.3.11, p. 124). The definitions are given.

*Needs:* Tau Ceti `TauCeti/Analysis/Distribution/TemperedDistribution/ChangeOfVariables.lean` (the
pullback and its value on `δ_x`).

**Checks.**
- `τ_y δ_x = δ_{x+y}`: `(τ_y δ_x)(φ) = φ(x + y)`. Negative control: the pullback along `x ↦ x + y`
  would give `δ_{x−y}`.
- `reflect δ_x = δ_{−x}`, and `reflect` applied twice is the identity.
- `dilate` with `a = −1` is `reflect`, since `|−1|^{−n} = 1` and `(−1)⁻¹ = −1`.
- `u(a ·)` for `u = δ₀` is `|a|^{−n} δ₀`.
- Negative control (the Jacobian): on `ℝ` with `g = φ = e^{−πx²}` and `a = 2`,
  `∫ g(2x) φ(x) dx = 5^{−1/2} = 0.44721 35955`, which is `|a|⁻¹ ∫ g(y) φ(y/2) dy`; without the
  factor `|a|^{−n}` the pullback would give `0.89442 71910`, not the distribution of `g(2 ·)`.
- `dilationEquiv` sends `x` to `a x` with inverse `x ↦ a⁻¹ x`; at `a = 0` the map is not injective,
  which is why `a ≠ 0` is part of the definition.

### 1.2 The Fourier rules

- **Translation** (`fourier_translate`): `𝓕(τ_y u) = e^{−2πi⟨y, ξ⟩} 𝓕 u` (Grafakos, Proposition
  2.3.22 (5), p. 130).
- **Modulation** (`fourier_smulLeftCLM_exp_inner`): `𝓕(e^{2πi⟨x, y⟩} u) = τ_y 𝓕 u` (Grafakos,
  Proposition 2.3.22 (6), p. 130).
- **Reflection** (consumed): `𝓕 ũ = (𝓕 u)~` (Grafakos, Proposition 2.3.22 (4), p. 130). In Tau
  Ceti this is `TemperedDistribution.fourier_compCLMOfContinuousLinearEquiv`, the rule for the
  pullback along a linear isometry, here `x ↦ −x`; `reflect_eq` identifies `reflect` with that
  pullback (proved in `Suggested.lean`).
- **Dilation** (consumed): for `a ≠ 0`, `𝓕(u(a ·)) = |a|^{−n} (𝓕 u)(a⁻¹ ·)` (Grafakos,
  Proposition 2.3.22 (7), p. 130). In Tau Ceti this is
  `TemperedDistribution.fourier_compCLMOfContinuousLinearEquiv_eq_smul`, the rule for the pullback
  along a linear equivalence `A`, with the factor `|det A|⁻¹` and the pullback along the inverse
  adjoint; `dilate_eq` identifies `dilate` with the pullback along `A = a · id`, for which
  `det A = aⁿ` and the inverse adjoint is `a⁻¹ · id`.

*Proof route.* Translation and modulation are the transposes of identities for Schwartz functions,
`𝓕(φ(· + y)) = e^{2πi⟨y, ξ⟩} 𝓕 φ` and `𝓕(e^{−2πi⟨x, y⟩} φ) = (𝓕 φ)(· + y)`, each by a change of
variables in the Fourier integral; then `TemperedDistribution.fourier_apply` and the definitions of
1.1 give the rule. For reflection and dilation, `reflect_eq` and `dilate_eq` follow from
`TemperedDistribution.compCLM_toEquiv`, and the two Tau Ceti rules apply.

*Needs:* 1.1; Mathlib `TemperedDistribution.fourier_apply`; Tau Ceti
`TemperedDistribution.compCLM_toEquiv`,
`TemperedDistribution.fourier_compCLMOfContinuousLinearEquiv`,
`TemperedDistribution.fourier_compCLMOfContinuousLinearEquiv_eq_smul`.

**Checks.**
- `u = δ₀`, `y` arbitrary: `τ_y δ₀ = δ_y`.
- `u = δ₀`: `𝓕 δ_y = e^{−2πi⟨y, ξ⟩}`, the translation rule with `𝓕 δ₀ = 1`; it agrees with Tau
  Ceti's plane-wave transform (`TauCeti/Analysis/Distribution/TemperedDistribution/PlaneWave.lean`).
- `u = 1`: the modulation rule gives `𝓕(e^{2πi⟨x, y⟩}) = τ_y δ₀ = δ_y` (the
  inverse form of Grafakos, Example 2.3.9, p. 124).
- On `ℝ` with `y = 0.7`, `ξ = 0.3`: `𝓕(e^{−π(x−0.7)²})(0.3) = e^{−0.42πi} e^{−0.09π}`
  `= 0.18744 08536 − 0.73003 39254 i` by quadrature and by the rule. Negative control: the phase
  `e^{+2πi⟨y, ξ⟩}` gives `0.18744 08536 + 0.73003 39254 i`.
- Dilation, the consumed rule, on `ℝ` with `a = −2`, `ξ = 0.3`:
  `𝓕(e^{−4πx²})(0.3) = e^{−π(0.15)²}/2 = 0.46587 72855`. Negative control: without `|a|^{−n}` the
  value would be `0.93175 45711`.

### 1.3 Convolution and product with a Schwartz function

- **Convolution** (`fourier_schwartzConvolution`): for `u ∈ 𝓢'(V, ℂ)` and `g ∈ 𝓢(V, ℂ)`, the
  function `g ∗ u : x ↦ u(g(x − ·))`, which is smooth of temperate growth, has transform
  `𝓕(g ∗ u) = (𝓕 g) 𝓕 u` (Grafakos, Proposition 2.3.22 (11), p. 131, with Theorem 2.3.20, p. 127,
  for the smoothness).
- **Product** (`fourier_smulLeftCLM_schwartzMap`): `𝓕(g u) = 𝓕 g ∗ 𝓕 u` (Grafakos, Proposition
  2.3.22 (12), p. 131).

*Proof route.* Tau Ceti's regularization theorem gives `g ∗ u` as a function of temperate growth
(`TemperedDistribution.hasTemperateGrowth_schwartzConvolution`) with
`∫ φ (g ∗ u) = u(g(−·) ⋆ φ)`
(`TauCeti/Analysis/Distribution/TemperedDistribution/Regularization.lean`).
With `φ` replaced by `𝓕 φ`, the Schwartz identity `g(−·) ⋆ 𝓕 φ = 𝓕((𝓕 g) φ)` (Mathlib's
convolution theorem on `𝓢`, `SchwartzMap.fourier_convolution`, applied to `𝓕 g` and `φ`, with
`𝓕 𝓕 g = g(−·)`) turns the right side into `(𝓕 u)((𝓕 g) φ)`. The product rule follows by applying
the convolution rule to `𝓕 u` and `𝓕 g` and the reflection rule of 1.2, since `𝓕 𝓕 = reflect`.

*Needs:* 1.2; Mathlib `SchwartzMap.fourier_convolution`; Tau Ceti
`TemperedDistribution.schwartzConvolution`,
`TemperedDistribution.hasTemperateGrowth_schwartzConvolution` and
`TauCeti/Analysis/Distribution/TemperedDistribution/Regularization.lean`.

**Checks.**
- `u = δ_y`: `g ∗ δ_y = g(· − y)` and the rule is the translation rule of 1.2 times `𝓕 g`.
- `u = 1`: `g ∗ 1` is the constant `∫ g = 𝓕 g(0)`, whose transform `𝓕 g(0) δ₀` is `(𝓕 g) δ₀`.
- On `ℝ` with `g = e^{−πx²}`, `u = 1_{[0,∞)}` and `φ = e^{−π(x−1)²}`: `⟨g ∗ u, 𝓕 φ⟩` and
  `⟨u, 𝓕((𝓕 g) φ)⟩` both equal `0.02160 69591 − 0.05805 89605 i`.
- Negative control: the cross-correlation `x ↦ u(g(· − x))` sends `δ_y` to `g(y − ·)`, whose
  transform `e^{−2πiyξ} 𝓕 g(−ξ)` differs from `(𝓕 g) 𝓕 δ_y` when `g` is not even.

## Layer 2: homogeneous distributions

### 2.1 Functions of polynomial growth

- **The embedding** (`ofIntegrableWeighted`): for `g : V → F` and `k : ℕ` with
  `(1 + |x|²)^{−k} g` integrable, the tempered distribution `φ ↦ ∫ φ(x) g(x) dx`, built as
  `(1 + |x|²)^k` times the `L¹` distribution of `(1 + |x|²)^{−k} g`; otherwise `0`. The definition
  is given.
- **Pairing** (`ofIntegrableWeighted_apply`): under that integrability,
  `ofIntegrableWeighted g k φ = ∫ φ(x) g(x) dx` for every Schwartz `φ` (Grafakos, Example 2.3.10,
  p. 124, for locally integrable functions of polynomial growth). The lemma is proved in
  `Suggested.lean`.

*Proof route.* `(1 + |x|²)^k` has temperate growth, so `TemperedDistribution.smulLeftCLM` multiplies
the test function by it, and `MeasureTheory.Lp.toTemperedDistribution` pairs the product with
`(1 + |x|²)^{−k} g` by the integral; the weights cancel pointwise.

*Needs:* Mathlib `TemperedDistribution.smulLeftCLM`, `MeasureTheory.Lp.toTemperedDistribution`.

**Checks.**
- `g = 1` on `ℝ`, `k = 1`: `∫ (1 + x²)^{−1} dx = π`, so the embedding is Lebesgue measure,
  `MeasureTheory.Measure.toTemperedDistribution` of `volume`.
- Negative control: `g = 1` on `ℝ` with `k = 0`: the weight is `1`, `1` is not integrable, and the
  value is the junk `0`, not Lebesgue measure.
- `g = log |x|` on `ℝ`, `k = 1`: `∫ |log |x|| (1 + x²)^{−1} dx = 4G = 3.66386 23767`, `G` Catalan's
  constant, so `log |x|` embeds with `k = 1`.
- Independence of `k`: if the weighted function is integrable at `k`, it is integrable at every
  `k′ ≥ k` and the two distributions agree, both acting by `∫ φ g`.
- Negative control: `g = e^{|x|²}` is not integrable against any power of `(1 + |x|²)^{−1}` and
  gives `0` for every `k`; it is not a tempered distribution (Grafakos, Example 2.3.10, p. 124).

### 2.2 Homogeneity and the Fourier transform

- **Homogeneity** (`IsHomogeneous`): `u` is homogeneous of degree `γ ∈ ℂ` if `u(a ·) = a^γ u` for
  every `a > 0`; in terms of test functions, `u(φ(·/a)) = a^{n+γ} u(φ)` (Grafakos, Exercise 2.3.9,
  pp. 132–133, with `λ = 1/a`; Serov, Definition 21.5, p. 195). The definition is given.
- **Homogeneous functions** (`isHomogeneous_ofIntegrableWeighted`): if `g(a x) = a^γ g(x)` for all
  `a > 0` and almost every `x`, and `(1 + |x|²)^{−k} g` is integrable, the distribution of `g` is
  homogeneous of degree `γ` (Grafakos, Exercise 2.3.9(a), p. 132).
- **The Fourier transform** (`isHomogeneous_fourier_iff`): `𝓕 u` is homogeneous of degree `−n − γ`
  if and only if `u` is homogeneous of degree `γ` (Grafakos, Exercise 2.3.9(d), p. 133; Serov,
  Lemma 21.6, p. 196).
- **The Dirac mass** (`isHomogeneous_delta_zero`): `δ₀` is homogeneous of degree `−n` (Grafakos,
  Exercise 2.3.9(b), p. 132; Serov, Example 21.8, p. 196).

*Proof route.* For functions, change variables `x = a y` in `∫ φ(x/a) g(x) dx`. For the transform,
the dilation rule of 1.2 (Tau Ceti's rule through `dilate_eq`) with `a` and `a⁻¹` exchanges the two
homogeneity equations, since `|a|^{−n} (a⁻¹)^{−n−γ} = a^γ` for `a > 0`. For `δ₀`,
`δ₀(a ·)(φ) = a^{−n} φ(0)`.

*Needs:* 1.2, 2.1; Tau Ceti
`TemperedDistribution.fourier_compCLMOfContinuousLinearEquiv_eq_smul`.

**Checks.**
- `δ₀` has degree `−n`, its transform `1` has degree `0 = −n − (−n)`.
- `u = 1` is homogeneous of degree `0` and `𝓕 1 = δ₀` of degree `−n`.
- `n = 2`, `z = −0.3 + 0.7i`, `a = 3`, `t = 1.9`: the distribution of `|x|^z` (times the constant
  of 2.3) at `φ(x/t)` with `φ = e^{−πa|x|²}` is `3.66915 40514 + 0.23803 34387 i`, which is
  `t^{n+z}` times its value at `φ`. Negative control: the factor `t^z` alone gives
  `1.01638 61638 + 0.06593 72406 i`.
- Negative control: `0` is homogeneous of every degree, so the degree of a homogeneous distribution
  is determined only when it is nonzero.

### 2.3 The Riesz family

- **The Riesz kernel** (`rieszFun`): `u_z(x) = π^{(z+n)/2} Γ((z+n)/2)⁻¹ |x|^z` (Grafakos, Definition
  2.4.5, p. 137). The definition is given.
- **The family** (`rieszDistribution`): `u_z ∈ 𝓢'(V, ℂ)` for every `z ∈ ℂ`, defined as the
  distribution of `rieszFun z` for `Re z > −n` and as `𝓕 u_{−n−z}` for `Re z ≤ −n`, where the index
  `−n − z` has real part `≥ 0`. The definition is given.
- **Integral form** (`rieszDistribution_apply`): for `Re z > −n`,
  `u_z(φ) = ∫ φ(x) π^{(z+n)/2} Γ((z+n)/2)⁻¹ |x|^z dx` (Grafakos, Definition 2.4.5, p. 137).
- **Analytic continuation** (`differentiable_rieszDistribution_apply`): for every Schwartz `φ`,
  `z ↦ u_z(φ)` is entire (Grafakos, Definition 2.4.5 and the discussion after it, pp. 137–138).
- **Homogeneity** (`isHomogeneous_rieszDistribution`): `u_z` is homogeneous of degree `z`
  (Grafakos, p. 137).
- **The transform** (`fourier_rieszDistribution`): `𝓕 u_z = u_{−n−z}` for every `z ∈ ℂ` (Grafakos,
  Theorem 2.4.6, p. 138, proof pp. 138–140).
- **The endpoint** (`rieszDistribution_neg_finrank`): `u_{−n} = π^{n/2} Γ(n/2)⁻¹ δ₀`, the transform
  of the constant `u₀ = π^{n/2} Γ(n/2)⁻¹` (Grafakos, Theorem 2.4.6, p. 138, at `z = 0`, with
  `𝓕 1 = δ₀`).
- **Powers** (prose): for complex `α` with `0 < Re α < n`,
  `𝓕(|x|^{−α}) = π^{α−n/2} Γ((n−α)/2) Γ(α/2)⁻¹ |ξ|^{α−n}` as tempered distributions; this is
  `fourier_rieszDistribution` at `z = −α` with the constants divided out. For real `α` it is the
  Fourier formula of RieszPotentialTheory §1.2, consumed below.
- **Residues** (prose): the bare integral `z ↦ ∫ |x|^z φ(x) dx`, holomorphic on `Re z > −n`,
  continues meromorphically to `ℂ` with simple poles at `z = −n − 2k`, `k ∈ ℕ`, and
  `Res_{z=−n−2k} ∫ |x|^z φ(x) dx = 2π^{n/2} (4^k k! Γ(n/2 + k))⁻¹ (Δ^k φ)(0)`. It follows from
  `∫ |x|^z φ = π^{−(z+n)/2} Γ((z+n)/2) u_z(φ)`: `Γ((z+n)/2)` has residue `2(−1)^k/k!` in `z` at
  `z = −n − 2k`, and `u_{−n−2k} = 𝓕 u_{2k}` with `𝓕(|x|^{2k}) = (−(4π²)⁻¹ Δ)^k δ₀`.

*Proof route.* For `Re z > −n`, `|x|^{Re z}` is locally integrable and
`(1 + |x|²)^{−k} |x|^{Re z}` is integrable for `2k > Re z + n`, which the exponent
`⌈Re z⌉₊ + n` of the definition satisfies (Tau Ceti's singular-weight integrability,
`TauCeti/Analysis/Distribution/SchwartzSpace/SingularWeight.lean`). On the half-plane `Re z > −n`,
`z ↦ ∫ φ(x) u_z(x) dx` is holomorphic by differentiation under the integral
(`hasDerivAt_integral_of_dominated_loc_of_deriv_le`, with the bound
`|log |x|| |x|^{Re z}` on compact sets of `z`), and on `Re z < 0` the second formula
`z ↦ u_{−n−z}(𝓕 φ)` is holomorphic for the same reason. On the strip `−n < Re z < 0` both formulas
agree: for real `z = α − n` with `0 < α < n` this is RieszPotentialTheory §1.2 transported from
`EuclideanSpace ℝ (Fin n)` to `V` by a linear isometry (whose Fourier rule is Tau Ceti's,
`TauCeti/Analysis/Distribution/TemperedDistribution/LinearEquiv.lean`), with the constants
`π^{α/2} Γ(α/2)⁻¹` and `π^{(n−α)/2} Γ((n−α)/2)⁻¹` whose ratio is `A(n, α)⁻¹`; the identity theorem
(`AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`) extends it to the strip. So the two formulas
glue to an entire function, and the transform identity holds on the strip; for `Re z ≤ −n` and for
`Re z ≥ 0` it is the definition combined with `𝓕 𝓕 u = ũ` and the evenness of `|x|^w`. Homogeneity
follows from 2.2: directly for `Re z > −n` and through `isHomogeneous_fourier_iff` otherwise.
The endpoint is the definition at `z = −n`: `u_{−n} = 𝓕 u₀ = π^{n/2} Γ(n/2)⁻¹ 𝓕 1`. Grafakos's
own route (pp. 138–140) determines the constant by the Gaussian `e^{−π|x|²}` instead of
RieszPotentialTheory.

*Needs:* 1.2, 2.1, 2.2; RieszPotentialTheory §1.2; Mathlib
`hasDerivAt_integral_of_dominated_loc_of_deriv_le`,
`AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`, `TemperedDistribution.fourier_delta_zero`;
Tau Ceti `TauCeti/Analysis/Distribution/SchwartzSpace/SingularWeight.lean`,
`TauCeti/Analysis/Distribution/TemperedDistribution/LinearEquiv.lean`.

**Checks.**
- Gaussian values: for `Re z > −n`,
  `u_z(e^{−πa|x|²}) = π^{n/2} a^{−(z+n)/2} Γ(n/2)⁻¹`, confirmed by radial quadrature at
  `(n, z, a) = (1, −1/2, 2)`: `0.84089 64153 = 2^{−1/4}`; at `(2, −0.3 + 0.7i, 3)`:
  `1.14463 62965 − 0.46318 47260 i`; at `(3, 1.2 − 0.4i, 1/2)`: `26.67818 38899 − 3.72225 71242 i`.
- The transform on Gaussians, `u_z(𝓕 e^{−πa|x|²}) = u_{−n−z}(e^{−πa|x|²})`: at
  `(n, z, a) = (3, −1.2 − 0.4i, 1/2)` both are `9.43216 23691 + 1.31601 66269 i`. Negative control:
  without the factor `π^{(z+n)/2}` the two sides are `3.17204 + 1.22148 i` and
  `4.77237 − 0.43220 i`.
- Self-duality on the line: `u_{−1/2} = π^{1/4} Γ(1/4)⁻¹ |x|^{−1/2}` is its own transform.
- `u₀ = π^{n/2} Γ(n/2)⁻¹` is `1`, `π` and `2π` for `n = 1, 2, 3`; so `u_{−1} = δ₀` on `ℝ`.
- The zero space `n = 0`: every `u_z` is `0`, since `rieszFun` vanishes at `0` for `z ≠ 0` and
  `Γ(0)⁻¹ = 0` at `z = 0`; the four statements of 2.3 hold there, and no `n ≥ 1` hypothesis is
  needed.
- Residues on the line with `φ = e^{−πx²}`, where `∫ |x|^z φ = π^{−(z+1)/2} Γ((z+1)/2)`: the residue
  at `z = −1` is `2 = 2φ(0)`.
- Residues: at `z = −3` it is `−2π = −6.28318 53072 = φ″(0)`, the formula with `n = k = 1`.
- Continuation below `−n`: `u_{−n−2} = 𝓕 u₂ = −π^{(n+2)/2} Γ(n/2 + 1)⁻¹ (4π²)⁻¹ Δδ₀`, and on
  `e^{−πa|x|²}` this is `π^{n/2} a Γ(n/2)⁻¹`, the Gaussian value above at `z = −n − 2`: `2` at
  `(n, a) = (1, 2)` and `4.39822 97150` at `(3, 0.7)`.
- Powers: `n = 3`, `α = 1`: the constant is `1/π = 0.31830 98862`, so `𝓕(1/|x|) = 1/(π|ξ|²)` on
  `ℝ³`;
  `n = 2`, `α = 1 + 0.5i`: `0.09350 54895 + 0.99561 87641 i`, confirmed on `e^{−2π|x|²}`.
- The constant of RieszPotentialTheory §1.2: for `(n, α) = (3, 1.7)` both sides of its Fourier
  formula on `e^{−2π|x|²}` are `1.46561 75309`.

### 2.4 Integrals against two densities

A kernel `K` on `V` that is integrable against `w_k(x)⁻¹`, `w_k(x) = (1 + |x|²)^k`, is a tempered
distribution by 2.1. Here it is paired with two functions that decay but need not be Schwartz. `K`,
`f` and `g` are real- or complex-valued, and `k`, `m` and `j` are natural numbers.

- **Absolute convergence** (`integrable_prod_mul_kernel_mul`): if `w_k⁻¹ K ∈ L¹`, `f` is almost
  everywhere strongly measurable with `|f| ≤ A w_k⁻¹`, and `w_k g ∈ L¹`, then
  `(x, y) ↦ f(x) K(x − y) g(y)` is integrable on `V × V`, and the integral of its absolute value is
  at most `2^k A ‖w_k⁻¹ K‖₁ ‖w_k g‖₁`.
- **Exchange** (`integral_mul_integral_kernel_comm`): under these hypotheses
  `∫ f (K ∗ g) = ∫ g (Ǩ ∗ f)` with `Ǩ(x) = K(−x)`. So the pairing is symmetric in `f` and `g` for an
  even kernel and antisymmetric for an odd one.
- **Differentiation** (`contDiff_integral_kernel_mul`): if `w_k⁻¹ K ∈ L¹`, `f` is of class `C¹` and
  `|f|` and `‖Df‖` are at most `A w_k⁻¹`, then `K ∗ f` is of class `C¹` and
  `∂_v (K ∗ f) = K ∗ ∂_v f`.
- **Integration by parts** (`integral_fderiv_mul_integral_kernel`): if `w_k⁻¹ K ∈ L¹`,
  `m > k + n/2`, and `f`, `g` are of class `C¹` with `|f|`, `‖Df‖`, `|g|`, `‖Dg‖` at most
  `A w_m⁻¹`, then `∫ ∂_v f (K ∗ g) = −∫ f (K ∗ ∂_v g)`.
- **Polynomial and logarithmic factors** (prose): let `f` and `ψ` be of class `C¹`, with `|f|`,
  `‖Df‖` at most `A w_m⁻¹` and `|ψ|`, `‖Dψ‖` at most `B w_j`, `j ≤ m`. Then `|ψ f|` and `‖D(ψ f)‖`
  are at most `2AB w_{m−j}⁻¹`; polynomials `ψ` of degree at most `2j` are of this kind. If moreover
  `f > 0` and `|log f| ≤ B w_j`, as holds with `j = 1` when `f(x) ≥ c e^{−b|x|²}` with `b, c > 0`,
  then `|f log f|` and `‖D(f log f)‖ = ‖(1 + log f) Df‖` are at most `A(1 + B) w_{m−j}⁻¹`. So
  `ψ f` and `f log f` satisfy the hypotheses on `f` of the first three statements when `m − j ≥ k`,
  and those of the integration by parts when `m − j > k + n/2`.

For a distribution `u ∈ 𝓢'(V, ℂ)` in place of `K` and Schwartz `φ`, `g`, the exchange rule
`∫ φ (g ∗ u) = ∫ g (φ ∗ ũ)`, `ũ` the reflection of 1.1, is a corollary of Tau Ceti's
`TemperedDistribution.integral_smul_schwartzConvolution`: both sides are `u(g(−·) ⋆ φ)`.

*Proof route (proved here).* `1 + |x − y|² ≤ 2 (1 + |x|²)(1 + |y|²)` gives
`w_k(x)⁻¹ ≤ 2^k w_k(x − y)⁻¹ w_k(y)`. So the integrand is at most
`2^k A · w_k(x − y)⁻¹ |K(x − y)| · w_k(y) |g(y)|`; integrate in `x` and then in `y`. Exchange is
Fubini. For the derivative write `(K ∗ f)(x) = ∫ K(z) f(x − z) dz`; for `|x| ≤ R` the derivative of
the integrand is at most `2^k A (1 + R²)^k w_k(z)⁻¹ |K(z)|`, so differentiation under the integral
applies. For the integration by parts, `|K ∗ g|` and `‖D(K ∗ g)‖` are at most a multiple of `w_k`,
so `f (K ∗ g)`, `Df (K ∗ g)` and `f D(K ∗ g)` are at most a multiple of `w_{m−k}⁻¹`, which is
integrable because `2(m − k) > n`, and Mathlib's integration by parts on `V` applies.

*Needs:* Mathlib `MeasureTheory.integral_integral_swap`,
`hasFDerivAt_integral_of_dominated_of_fderiv_le`,
`integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable`.

**Checks.**
- `n = 3`, `K = 1/|x|`, `f = e^{−|x|²}`, `g = e^{−2|x|²}`: the double integral is
  `π^{5/2}/√3 = 10.09982 97805`, by radial quadrature in both orders.
- The bound for these functions with `k = 2`: `‖w₂⁻¹ K‖₁ = 2π`, `A = 4/e`, and the right side is
  `250.28101`.
- Parts on the line with `K = log |x|`, `f = e^{−x²}`, `g = e^{−(x−1)²}`: both sides are
  `2.27695 86823`.
- Negative control (the exponent): `n = 3`, `K = 1/|x|`, `f = g = (1 + |x|²)⁻¹`. The double integral
  restricted to `|y| ≤ |x| ≤ R`, and doubled, is `1861.30` at `R = 10` and `29145.85` at `R = 100`,
  and diverges; `f` satisfies the first bound only for `k ≤ 1`, and `w_k⁻¹ K ∈ L¹` needs `k > 1`.
- Negative control (measurability): on the line with `k = 0` and `K = g = e^{−x²}`, the indicator
  `f` of a subset of `[0, 1]` that is not Lebesgue measurable satisfies `|f| ≤ 1`, but
  `f(x) K(x − y) g(y)` is not measurable on `ℝ²`, since its sections in `x` are `f` times a positive
  continuous function.
- Negative control (derivative bounds): on the line `f = e^{−x²}(2 + sin e^{x⁴})/3` satisfies
  `0 < f ≤ A w_m⁻¹` and `|log f| ≤ B w_1`, but `(1 + log f) f′` is unbounded.
- Parity: for `K = x/|x|` on the line and `f = g = e^{−x²}`, `∫ f (K ∗ f) = 0`. Negative control:
  for `K = 1`, which is even, it is `(∫ f)² = π`.

### 2.5 Derivatives of the Riesz family

For every `z ∈ ℂ` and `v ∈ V`:

- **Multiplication** (`smulLeftCLM_norm_sq_rieszDistribution`): `|x|² u_z = (z + n)/(2π) u_{z+2}`.
- **The gradient** (`lineDerivOp_rieszDistribution`): `(z + n − 2) ∂_v u_z = 2πz ⟨x, v⟩ u_{z−2}`.
- **The Laplacian** (`laplacian_rieszDistribution`): `Δ u_z = 2πz u_{z−2}`.
- **Powers of the Laplacian** (prose): for `k ≥ 1`,
  `Δ^k u_{2k−n} = (2π)^k ∏_{j=1}^{k} (2j − n) · u_{−n}`. For odd `n`, or for `2k < n`, the product
  is not `0`, and with the endpoint of 2.3 a multiple of `|x|^{2k−n}` is a fundamental solution of
  `Δ^k`. In particular `Δ² |x| = −8π δ₀` on `ℝ³`.
- **The logarithm** (prose): for `n ≥ 1`, `Δ log |x| = 2 π^{1−n/2} Γ(n/2) u_{−2}`, which is `2π δ₀`
  for `n = 2`.

*Proof route (proved here).* For `Re z > −n` the first rule is an identity of functions, by
`Γ(w + 1) = w Γ(w)` at `w = (z + n)/2`. For real `z > 2 − n` the second is one of locally integrable
functions, by the weak derivative of `|x|^z` (Tau Ceti
`TauCeti/Analysis/Sobolev/WeakDeriv/NormRpow.lean`), extended from compactly supported to Schwartz
tests by density. Both sides of each rule, applied to a fixed `φ`, are entire in `z` by
`differentiable_rieszDistribution_apply`, so the rules hold for every `z`. The Laplacian follows
from the first rule and 2.3: `𝓕 Δu_z = −4π²|ξ|² u_{−n−z} = 2πz u_{−n−z+2} = 2πz 𝓕 u_{z−2}`. Iterate
it for the powers. Differentiate it in `z` at `z = 0`, where `u_0` is constant, for the logarithm.

*Needs:* §2.3; Mathlib `Complex.Gamma_add_one`, `TemperedDistribution.laplacian_apply_apply`,
`TemperedDistribution.laplacian_eq_fourierMultiplierCLM`; Tau Ceti
`TauCeti/Analysis/Sobolev/WeakDeriv/NormRpow.lean`.

**Checks.**
- On `φ = e^{−πa|x|²}`, by the Gaussian values of 2.3: `⟨Δu_z, φ⟩ = 56.39773 94348` at
  `(n, z, a) = (3, 1, 0.7)` and `−66.48480 34989` at `(5, −1.4, 2)`, on both sides.
- The gradient on `⟨x, v⟩ φ`, `|v| = 1`, at `(n, z, a) = (5, 0.8, 1.3)`: both sides are
  `3.73857 70839`.
- `n = 3`: `∫ |x| Δ²φ dx = −8π = −25.13274 12287` for `φ = e^{−π|x|²}`.
- `n = 2`: `∫ log |x| Δφ dx = 2π` for the same `φ`.
- `z = 2 − n`: the gradient rule reads `0 = 2π(2 − n) ⟨x, v⟩ u_{−n}`, true since `⟨x, v⟩ δ₀ = 0`.
  Negative control: divided by `z + n − 2` the rule has no meaning there, although for `n ≥ 3`
  `∂_v |x|^{2−n} ≠ 0` when `v ≠ 0`.
- Negative control: for `n = 4`, `k = 2` the product is `0`, since `u_0` is constant; the
  fundamental solution of `Δ²` on `ℝ⁴` is a multiple of `log |x|`.

### 2.6 Principal values and finite parts of degree `−n`

`S` is the unit sphere of `V` with the surface measure `σ`, Mathlib's `toSphere` of `volume`; its
total mass is `n ω_n`, `ω_n` the volume of the unit ball. For `Ω` integrable on `S`, with values in
a complex Banach space, `K_Ω(x) = Ω(x/|x|) |x|^{−n}` (`sphericalKernel`); the definition is given.

- **The finite part** (`sphericalFinitePart`): the tempered distribution
  `W_Ω = Σ_i ∂_i (x_i |x|^{−n} log |x| Ω(x/|x|))`, `x_i` the coordinates in an orthonormal basis.
  The functions under the derivatives are integrable against `(1 + |x|²)⁻¹`. The definition is
  given.
- **Integral form** (`sphericalFinitePart_apply`):
  `W_Ω(φ) = ∫_{|x|<1} (φ(x) − φ(0)) K_Ω(x) dx + ∫_{|x|≥1} φ(x) K_Ω(x) dx`.
- **Truncated integrals** (`tendsto_integral_sphericalFinitePart`): as `ε → 0⁺`,
  `∫_{|x|≥ε} φ K_Ω dx + log ε (∫_S Ω dσ) φ(0) → W_Ω(φ)`. If `∫_S Ω dσ = 0` this is the principal
  value (Grafakos, (2.4.12), p. 140, and (5.2.2), p. 333).
- **Dilation** (`dilate_sphericalFinitePart`): `W_Ω(a ·) = a^{−n} (W_Ω + log a (∫_S Ω dσ) δ₀)` for
  `a > 0`.
- **Homogeneity** (`isHomogeneous_sphericalFinitePart_iff`): `W_Ω` is homogeneous of degree `−n` if
  and only if `∫_S Ω dσ = 0`; the reverse implication is stated by Grafakos, p. 140.
- **The radius of subtraction** (prose): the integral form with the radius `ρ > 0` in place of `1`
  is `W_Ω − log ρ (∫_S Ω dσ) δ₀`; it does not depend on `ρ` exactly when `∫_S Ω dσ = 0`.
- **The Riesz family at its first pole** (prose): for `n ≥ 1`, `W_1` is the constant term at
  `z = −n` of the meromorphic continuation in 2.3 of `z ↦ ∫ |x|^z φ dx`. So
  `∫ |x|^z φ dx − σ(S) φ(0)/(z + n) → W_1(φ)` as `z → −n` with `Re z > −n`, where the integral
  converges, and for `z → −n` without restriction when the integral is read as its continuation.
- **Convolution** (prose): for Schwartz `φ` and scalar `Ω` with `∫_S Ω dσ = 0`, `(φ ∗ W_Ω)(x)` of
  1.3 is `lim_{ε→0⁺} ∫_{|x−y|≥ε} K_Ω(x − y) φ(y) dy` for every `x`.

*Proof route (proved here).* In polar coordinates the definition gives
`W_Ω(φ) = −∫_S Ω(θ) ∫_0^∞ log r ∂_r φ(rθ) dr dσ(θ)`. Integrating by parts in `r` on `(0, 1)`, with
`φ(rθ) − φ(0)` as primitive, and on `(1, ∞)` gives the integral form; both integrals converge
absolutely since `|φ(x) − φ(0)| ≤ |x| sup ‖Dφ‖`. The truncated form splits the integral at `|x| = 1`
and uses `∫_{ε≤|x|<1} K_Ω = log(1/ε) ∫_S Ω`; the same identity gives the change of radius. For the
dilation, substitute in the truncated form, which changes `ε` to `ε/a`. Homogeneity is the case
`log a ≠ 0`, `φ(0) ≠ 0` of the dilation law. At the first pole split the integral at `|x| = 1` too:
for `Re z > −n` the part of `φ(0)` in the ball is `σ(S) φ(0)/(z + n)`, and what is left is
holomorphic on `Re z > −n − 1`, with the value `W_1(φ)` at `−n`. The convolution is the truncated
form at `φ(x − ·)`.

*Needs:* §§1.1, 1.3, 2.1, 2.2, 2.3; Mathlib
`MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd`; Tau Ceti
`TauCeti/MeasureTheory/Constructions/HaarToSphere.lean`.

**Checks.**
- `n = 1`, `Ω = sgn`: the definition is `d/dx log |x|`, the definition of `p.v. 1/x` in Layer 3.
- `n = 1`, `Ω = 1`, `φ = e^{−πx²}`: the finite part of `1/|x|` gives
  `−(γ + log π) = −1.72194 55508`, `γ` Euler's constant.
- `n = 2`, `Ω(θ) = 1/2 + cos 2θ + sin θ`, `φ(x) = e^{−π|x−c|²}`, `c = (0.6, 0.3)`: the definition
  and the integral form are both `1.80342 50988`; the truncated form is `1.78887 01310` at
  `ε = 10⁻²` and `1.80328 10441` at `ε = 10⁻⁴`.
- Negative control: without `log ε`, the last two values are `5.30792 62919` and `8.84139 33659`.
- For these data and `a = 3`, `W_Ω(φ(·/a)) = W_Ω(φ) + π φ(0) log a = 2.64293 33442`.
- Negative control: `W_1` is not homogeneous, and `|x|^{−n}` is not locally integrable; no choice of
  finite part removes `log a`, since a multiple of `δ₀` is itself homogeneous of degree `−n`.
- Negative control (the side of the pole): for real `z < −n` and `φ(0) > 0` the integral
  `∫ |x|^z φ dx` diverges, so the first-pole limit from that side is one of the continuation only.

### 2.7 Derivatives of functions of degree `1 − n`

With `S`, `σ` and `ω_n` as in 2.6, let `K : V → F`, `F` a complex Banach space, be of class `C¹` on
`V ∖ {0}` with `K(ax) = a^{1−n} K(x)` for `a > 0` and `x ≠ 0`. It is integrable against
`(1 + |x|²)⁻¹`, and `∂_v K` has degree `−n` off the origin.

- **Mean zero** (`integral_toSphere_fderiv_eq_zero`): `∫_S ∂_v K dσ = 0`.
- **The jump formula** (`lineDerivOp_ofIntegrableWeighted_of_homogeneous`): as distributions,
  `∂_v K = p.v. ∂_v K + (∫_S ⟨θ, v⟩ K(θ) dσ(θ)) δ₀`, `p.v. ∂_v K` being `W_Ω` for `Ω = ∂_v K` on
  `S` (Hörmander, Theorem 3.2.5, p. 79, is the case of a divergence that vanishes off the origin;
  Grafakos, Exercise 5.1.10, p. 332, the case `K = |x|^{1−n}`).
- **The kernel of the second derivatives** (`lineDerivOp_inner_div_norm_pow`):
  `∂_v (⟨x, w⟩ |x|^{−n}) = p.v. (⟨v, w⟩ − n ⟨x, v⟩⟨x, w⟩ |x|⁻²) |x|^{−n} + ω_n ⟨v, w⟩ δ₀`.
- **The Newtonian kernel** (prose): let `G(x) = |x|^{2−n}/(n(n − 2)ω_n)` for `n ≥ 3` and
  `G(x) = −(2π)⁻¹ log |x|` for `n = 2`, so that `−ΔG = δ₀`. Its distributional gradient is the
  function `−x/(n ω_n |x|^n)`, so `∂_v ∂_w G = p.v. ∂_v ∂_w G − n⁻¹ ⟨v, w⟩ δ₀`. For Schwartz `f` the
  second derivatives of `G ∗ f` are
  `lim_{ε→0⁺} ∫_{|x−y|≥ε} D²G(x − y)(v, w) f(y) dy − n⁻¹ ⟨v, w⟩ f(x)` (Gilbarg–Trudinger, Lemma 4.2,
  p. 55, in the form for bounded locally Hölder continuous `f` on a domain; their `Γ` is `−G`).
- **The projection kernel** (prose): on `ℝ³` let `a(x) = (|x|² I − x ⊗ x) |x|⁻³`. As distributions
  `a` is the Hessian of `|x|`, `Σ_j ∂_j a_ij = −2 x_i |x|⁻³` and `Σ_ij ∂_i ∂_j a_ij = −8π δ₀`; the
  first two have no point mass, their right sides having degrees `−1` and `−2`.

*Proof route (proved here).* Let `χ` be smooth on `[0, ∞)`, `0` near `0` and `1` on `[1, ∞)`, and
`χ_ε = χ(|x|/ε)`. Integration by parts for the scalar `φ` and the vector-valued `χ_ε K` gives
`−∫ χ_ε K ∂_v φ = ∫ χ_ε (∂_v K) φ + ∫ χ′(|x|/ε) ε⁻¹ ⟨x/|x|, v⟩ K φ`. In polar coordinates the last
term is `∫_S ⟨θ, v⟩ K(θ) ∫_0^∞ χ′(r/ε) ε⁻¹ φ(rθ) dr dσ(θ)`, which tends to `φ(0) ∫_S ⟨θ, v⟩ K`. The
left side converges. The first term on the right is a convergent quantity plus
`φ(0) (∫_S ∂_v K) ∫_0^1 χ(r/ε) dr/r`, and the last integral tends to `∞`; so `∫_S ∂_v K = 0`, and
the limit is the integral form of 2.6. For `⟨x, w⟩ |x|^{−n}` use `∫_S ⟨θ, v⟩⟨θ, w⟩ dσ = ω_n ⟨v, w⟩`,
which rotation invariance gives from its trace `σ(S) = n ω_n`.
The gradient of `G` is Tau Ceti's weak derivative of `|x|^s` at `s = 2 − n` for `n ≥ 3`
(`TauCeti/Analysis/Sobolev/WeakDeriv/NormRpow.lean`), and for `n = 2` its weak derivative of the
planar kernel (`TauCeti/Analysis/PDE/FundamentalSolution/Planar/DistributionalLaplacian.lean`),
carried from `ℂ` to `V` by a linear isometry. The second derivatives of `G ∗ f` are the convolutions
of `f` with those of `G` (Tau Ceti `TemperedDistribution.fderiv_schwartzConvolution_apply` and
`TemperedDistribution.schwartzConvolution_lineDerivOp_left`), and the convolution rule of 2.6 gives
the limit. The Hessian of `|x|` is Tau Ceti's weak derivative of `|x|^s ⟨x, v⟩` at `s = −1`; the two
divergences are the gradient of `Δ|x| = 2/|x|` and `2Δ(1/|x|) = −8π δ₀`, by 2.5.

*Needs:* §§1.3, 2.1, 2.5, 2.6; Mathlib
`MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd`,
`integral_smul_fderiv_eq_neg_fderiv_smul_of_integrable`; Tau Ceti
`TemperedDistribution.fderiv_schwartzConvolution_apply`,
`TemperedDistribution.schwartzConvolution_lineDerivOp_left`,
`TauCeti/MeasureTheory/Constructions/HaarToSphere.lean`,
`TauCeti/Analysis/Sobolev/WeakDeriv/NormRpow.lean`,
`TauCeti/Analysis/PDE/FundamentalSolution/Planar/DistributionalLaplacian.lean`.

**Checks.**
- `n = 1`: `K = c₊` on `(0, ∞)` and `c₋` on `(−∞, 0)`; `K′ = (c₊ − c₋) δ₀`.
- `n = 2`, `K = (x₁ + 2|x|) |x|⁻²`, `v = e₁`, `φ = e^{−π|x−c|²}`, `c = (0.4, −0.5)`: `∂_1 K` has
  mean `0` on the circle, the coefficient of `δ₀` is `π`, and both sides are `−2.11815 28838`.
  Negative control: the principal value alone is `−2.98462 69479`.
- `n = 3`, `v = (1, 0.4, −0.2)`, `w = (0.3, 1, 0.6)`, `φ = e^{−π|x−c|²}`, `c = (0.5, −0.3, 0.4)`:
  `∫ (4π|x|)⁻¹ ∂_v ∂_w φ = −0.07046 90921`, the principal value minus `⟨v, w⟩ φ(0)/3`. Negative
  control: the principal value alone is `−0.03027 90406`.
- The trace: `Σ_i ∂_i ∂_i G = −δ₀`, since the principal value has trace `0` and `n · n⁻¹ = 1`.
- The projection kernel with the same `φ`: `∫ 2 x · ∇φ |x|⁻³ dx = −8π φ(0) = −5.22458 35992`.
- Negative control: `K = |x|^{−n}` has the wrong degree; its derivative has degree `−n − 1`, and no
  principal value of the form of 2.6 represents it.

### 2.8 Fourier transforms of the distributions of degree `−n`

`S`, `σ`, `K_Ω` and `W_Ω` are those of 2.6, and `γ` is Euler's constant.

- **The transform** (`fourier_sphericalFinitePart`): for `Ω` integrable on `S`, put
  `m_Ω(ξ) = −∫_S (γ + log(2π|⟨ξ, θ⟩|) + (iπ/2) sgn⟨ξ, θ⟩) Ω(θ) dσ(θ)` (`sphericalSymbol`, whose
  definition is given). For almost every `ξ` the function `θ ↦ log|⟨ξ, θ⟩| Ω(θ)` is integrable on
  `S`, so the integral converges absolutely; `(1 + |ξ|²)^{−(n+1)} m_Ω` is integrable on `V`; and
  `𝓕 W_Ω` is the distribution of the function `m_Ω` (Grafakos, Proposition 5.2.3, p. 336, for
  `n ≥ 2` and `∫_S Ω dσ = 0`).
- **Mean zero** (prose): if `∫_S Ω dσ = 0`, the constant `γ + log 2π` drops out of `m_Ω`, and
  `m_Ω(aξ) = m_Ω(ξ)` for `a > 0`.
- **Smoothness of the transform** (`IsHomogeneous.singularSupport_fourier_subset`): call
  `u ∈ 𝓢'(V, ℂ)` *smooth off the origin* if its singular support, Tau Ceti's
  `Distribution.singularSupport` of the restriction `TemperedDistribution.toDistribution` of `u` to
  test functions, is contained in `{0}`. If `u` is homogeneous, of any complex degree, and smooth
  off the origin, then `𝓕 u` is smooth off the origin (Grafakos, Proposition 2.4.8, p. 141, proof
  pp. 141–142).
- **Multipliers of degree zero** (`exists_fourierInv_eq_add_sphericalFinitePart`): for `n ≥ 1`, if
  `m : V → ℂ` is homogeneous of degree `0` and `C^∞` off the origin, there is `Ω`, `C^∞` off the
  origin with `∫_S Ω dσ = 0`, such that `𝓕⁻¹ m = m̄ δ₀ + W_Ω`, `m̄` the mean of `m` over `S`
  (Grafakos, Proposition 2.4.7, pp. 140–141, with a constant that is not identified).

*Proof route.* The bounds for `m_Ω` (proved here). By rotation invariance
`∫_V (1 + |ξ|²)^{−(n+1)} |log|⟨ξ, θ⟩|| dξ` is finite and does not depend on `θ ∈ S`. Integrate first
in `ξ` and then in `θ` against `|Ω(θ)|`: by Tonelli's theorem `(ξ, θ) ↦ log|⟨ξ, θ⟩| Ω(θ)` is
integrable for the weight, and Fubini's theorem gives both statements. This has to be proved, since
the distribution of 2.1 is `0` for a function that is not integrable against the weight.

The transform (proved here for general `Ω`). In the truncated form of 2.6 applied to `𝓕 φ`, cut the
integral off at `|x| ≤ N` as well, and use Fubini and polar coordinates. What is left is the limit,
for `s = ⟨ξ, θ⟩ ≠ 0`, of `log ε + ∫_ε^N e^{−2πirs} dr/r` as `ε → 0⁺` and `N → ∞`, which is
`−γ − log(2π|s|) − (iπ/2) sgn s`, with a bound by a multiple of `1 + |log|s||` uniform in
`0 < ε ≤ 1 ≤ N` (Grafakos, Lemma 5.2.5, pp. 336–337, gives the dependence on `s`). The constant is
found by pairing with `e^{−πx²}` for `n = 1` and `Ω = 1`: the left side is `−(γ + log π)` by
`Γ′(1) = −γ`, and `∫ log|ξ| e^{−πξ²} dξ = −(γ + log 4π)/2` by `Γ′(1/2) = −√π(γ + 2 log 2)`. The
bounds for `m_Ω` give the domination, a Schwartz function being at most a multiple of
`(1 + |ξ|²)^{−(n+1)}`.

Smoothness is Grafakos's proof, for `u` of degree `z`. Off the origin `u` is a smooth function, by
Tau Ceti's `Distribution.exists_contDiffOn_apply_eq_integral`, and it is homogeneous, so `∂^α u` is
there a function bounded by a multiple of `|x|^{Re z − |α|}`. Cut `∂^α u` with a compactly supported
smooth `χ` equal to `1` near `0`. The transform of `χ ∂^α u` is `𝓕 χ ∗ 𝓕(∂^α u)` by the product rule
of 1.3, a smooth function. The rest `(1 − χ) ∂^α u` is a function bounded by a multiple of
`(1 + |x|)^{Re z − |α|}`, whose transform is of class `C^M` once `|α| > n + M + Re z`. Where a
coordinate of `ξ` is not `0`, take `α` a multiple of that coordinate direction and divide by
`(2πiξ)^α`. As `M` is arbitrary, `𝓕 u` is smooth off the origin.

For the multipliers, `𝓕⁻¹(m − m̄)` is homogeneous of degree `−n` by 2.2 and a function
`Ω(x/|x|) |x|^{−n}` off the origin by the smoothness. It vanishes on radial test functions, because
their transforms are radial and `m − m̄` has mean `0`. A radial test function supported in an
annulus gives `∫_S Ω dσ = 0`. The difference `𝓕⁻¹(m − m̄) − W_Ω` is supported at `0` and homogeneous
of degree `−n`, so it is `c δ₀` by the structure of distributions supported at a point; `W_Ω`
vanishes on radial functions too, so `c = 0`.

*Needs:* §§1.3, 2.1, 2.2, 2.6; Mathlib `Real.eulerMascheroniConstant_eq_neg_deriv`,
`Real.hasDerivAt_Gamma_one_half`,
`MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd`; Tau Ceti
`TemperedDistribution.contDiff_schwartzConvolution`,
`TauCeti/Analysis/Distribution/SingularSupport.lean`,
`TauCeti/Analysis/Distribution/TemperedDistribution/TestFunction.lean`,
`TauCeti/MeasureTheory/Constructions/HaarToSphere.lean`,
`TauCeti/Analysis/Distribution/TemperedDistribution/Support.lean`.

**Checks.**
- `n = 1`, `Ω = sgn`: `m_Ω = −iπ sgn ξ`, the transform of `p.v. 1/x` in Layer 3.
- `n = 1`, `Ω = 1`: `m_Ω = −2(γ + log(2π|ξ|))`; its integral against `e^{−πξ²}` is `−1.72194 55508`,
  the value of `W_1` on the same function in 2.6.
- `n = 2`, `Ω` and `φ` of the third Check of 2.6: `W_Ω(𝓕 φ)` and `∫ m_Ω φ` are both
  `−5.21010 34752 − 2.19748 11585 i`.
- `n = 3`, `Ω(θ) = (3θ₃² − 1)/(4π)`, the kernel of `∂_3 ∂_3 G`: `m_Ω(ξ) = 1/3 − ξ₃²/|ξ|²`. With the
  term `−δ₀/3` of 2.7 this is `−ξ₃²/|ξ|²`, the transform of `∂_3 ∂_3 G`.
- Negative control: the sign of the logarithm. With `+log|⟨ξ, θ⟩|` the last example would give
  `ξ₃²/|ξ|² − 1/3`, and the trace over the three directions would still be `0`.
- `u = δ₀`: its singular support is `{0}`, and that of its transform `1` is empty.
- Negative control (homogeneity): `u = e^{2πi⟨x, a⟩}` with `a ≠ 0` is a smooth function, and its
  transform `δ_a` is not smooth off the origin.
- `m = 1`: `m̄ = 1`, `Ω = 0` and `𝓕⁻¹ 1 = δ₀`.

## Layer 3: the principal value of `1/x`

### 3.1 The distribution `p.v. 1/x`

- **Definition** (`principalValueInv`): `p.v. 1/x` is the distributional derivative of
  `log |x|` (Grafakos, Exercise 2.3.4(d), p. 132; Serov, Example 18.12, p. 155). The definition is
  given.
- **Symmetric form** (`principalValueInv_apply`):
  `p.v. 1/x (φ) = ∫_0^∞ (φ(x) − φ(−x))/x dx` (Grafakos, (5.1.1), p. 314).
- **Truncated integrals** (`tendsto_integral_principalValueInv`):
  `∫_{|x| ≥ ε} φ(x)/x dx → p.v. 1/x (φ)` as `ε → 0⁺` (Grafakos, (5.1.1), p. 314; Serov,
  Definition 18.6, p. 154).
- **Convolution with a Schwartz function** (`schwartzConvolution_principalValueInv_apply`): for
  Schwartz `φ` and every `x`, the function `p.v. 1/x ∗ φ` of 1.3 has the value
  `∫_0^∞ (φ(x − t) − φ(x + t))/t dt` at `x`, and it is the limit as `ε → 0⁺` of
  `∫_{|x−y| ≥ ε} φ(y)/(x − y) dy`. So the Hilbert transform of a Schwartz function is
  `H φ = π⁻¹ (p.v. 1/x ∗ φ)`, the odd-difference form of HilbertTransformOnTheLine §1.1
  (Grafakos, (5.1.3) and (5.1.4), p. 314, where `H φ = W₀ ∗ φ`).

*Proof route.* By definition `p.v. 1/x (φ) = −∫ log |x| φ′(x) dx`. Integration by parts on
`[ε, ∞)` and `(−∞, −ε]` gives `∫_{|x|≥ε} φ(x)/x dx + log ε (φ(ε) − φ(−ε))`, and the boundary term
is `O(ε log ε)`. The truncated integral is `∫_ε^∞ (φ(x) − φ(−x))/x dx`, whose integrand is bounded
by `2 sup |φ′|` near `0` and integrable at infinity; dominated convergence gives the symmetric
form. Convolution: by 1.3, `(p.v. 1/x ∗ φ)(x)` is `p.v. 1/x` applied to `y ↦ φ(x − y)`, so the
symmetric form gives `∫_0^∞ (φ(x − t) − φ(x + t))/t dt`, and the truncated form, after the
substitution `y ↦ x − y`, gives the limit.

*Needs:* 1.3, 2.1; Mathlib `TemperedDistribution.derivCLM`.

**Checks.**
- `φ(x) = e^{−π(x−1)²}`: the symmetric integral and `−∫ log |x| φ′` are both
  `1.25379 78935 66391`; the truncated integrals are `1.24836 68501` at `ε = 10^{−2}` and
  `1.25374 35894` at `ε = 10^{−4}`.
- `φ` even: `p.v. 1/x (φ) = 0`.
- `x · p.v. 1/x = 1`: `p.v. 1/x (x φ) = ∫ φ`.
- Convolution with `φ = e^{−πx²}`: `∫_0^∞ (φ(x − t) − φ(x + t))/t dt` is `1.91513 16498` at
  `x = 0.5` and `0.88071 18121` at `x = 1.3`, which is `π` times `H φ(x) = 2π^{−1/2} D(√π x)`, `D`
  Dawson's integral; the truncated integrals at `ε = 10^{−5}` are `1.91510 30023` and
  `0.88071 10042`. So `H φ(0.5) = 0.60960 53375`. Negative control: the convolution with
  `π⁻¹ p.v. 1/x` taken as `∫ φ(y)/(y − x) dy` has the opposite sign, `−0.60960 53375`.
- Negative control: without the symmetric cut-off, `∫_{ε ≤ x}` together with `∫_{x ≤ −2ε}` converges
  to `p.v. 1/x (φ) + φ(0) log 2`, which is `1.28375 14992` for this `φ` (`1.28374 33537` at
  `ε = 10^{−5}`); the limit depends on the symmetric truncation.

### 3.2 The transform of `p.v. 1/x`

- **The transform** (`fourier_principalValueInv`): `𝓕(p.v. 1/x) = −iπ sgn ξ`, the right side being
  `−iπ` times the distribution of `sgn` (Grafakos, (5.1.12), p. 317, for `W₀ = π⁻¹ p.v. 1/x`;
  Serov, Exercise 18.6, p. 161, in his normalization).
- **The sign and the Heaviside function** (prose): `𝓕(sgn) = (iπ)⁻¹ p.v. 1/ξ` and
  `𝓕(1_{[0,∞)}) = δ₀/2 + (2πi)⁻¹ p.v. 1/ξ` (Serov, Exercise 18.8, p. 163, in his normalization).
  They follow from the first bullet by `𝓕 𝓕 u = ũ`, the oddness of `p.v. 1/x`, and
  `1_{[0,∞)} = (1 + sgn)/2` with `𝓕 1 = δ₀`.

*Proof route.* On `ℝ`, `TemperedDistribution.derivCLM` is the line derivative `∂₁` in the
direction `1` (both are `⟨u′, φ⟩ = −⟨u, φ′⟩`). `x · p.v. 1/x = 1` (3.1), so by Mathlib's rule for
the derivative of a transform (`TemperedDistribution.lineDerivOp_fourier_eq`,
`∂_m (𝓕 u) = 𝓕(−2πi ⟨·, m⟩ u)`) `v = 𝓕(p.v. 1/x)` satisfies `v′ = −2πi 𝓕 1 = −2πi δ₀`. The
distribution `w = v + 2πi 1_{[0,∞)}` has derivative `0`, so `ξ 𝓕⁻ w = 0`, `𝓕⁻ w` is supported at
the origin, `w` is a polynomial (Tau Ceti's description of the tempered distributions whose
transform is supported at the origin as the polynomials,
`TauCeti/Analysis/Distribution/TemperedDistribution/Polynomial.lean`), and `w′ = 0` makes it a
constant `c`. `p.v. 1/x` is odd, hence
so is `v`, which forces `c = iπ` and `v = −2πi 1_{[0,∞)} + iπ = −iπ sgn`. Grafakos's route through
the Dirichlet integral `∫_0^∞ sin(t)/t dt = π/2` is an alternative.

*Needs:* 2.1, 3.1; Mathlib `TemperedDistribution.lineDerivOp_fourier_eq`; Tau Ceti
`TauCeti/Analysis/Distribution/TemperedDistribution/Polynomial.lean`.

**Checks.**
- `φ(x) = x e^{−πx²}`, `𝓕 φ(ξ) = −iξ e^{−πξ²}`: `p.v. 1/x (𝓕 φ) = −i ∫ e^{−πξ²} = −i` and
  `−iπ ∫ sgn(x) x e^{−πx²} dx = −i`. Negative control: `+iπ sgn` gives `+i`.
- `φ = e^{−π(x−1)²}`: both sides are `−3.10330 01509 i`.
- The sign: `⟨sgn, 𝓕 φ⟩ = −0.39909 62648 i = (iπ)⁻¹ p.v. 1/x (φ)` for the same `φ`.
- The Heaviside function: `⟨1_{[0,∞)}, 𝓕 φ⟩ = 0.02160 69591 − 0.19954 81324 i`, which is
  `φ(0)/2 + (2πi)⁻¹ p.v. 1/x (φ)`.
- Conversion: Serov's transform carries the factor `(2π)^{−1/2}` and the kernel `e^{−ixξ}`; his
  `−i √(π/2) sgn ξ` becomes `−iπ sgn ξ` after the change of variable `ξ ↦ 2πξ`, which leaves `sgn`
  unchanged, and the factor `√(2π)`.

### 3.3 The Sokhotski–Plemelj formulas

- **The limits** (`tendsto_integral_div_add_mul_I`): for every Schwartz `φ` on `ℝ`, as `ε → 0⁺`,
  `∫ φ(x)/(x + iε) dx → p.v. 1/x (φ) − iπ φ(0)` and `∫ φ(x)/(x − iε) dx → p.v. 1/x (φ) + iπ φ(0)`
  (Serov, Definition 18.25 and Example 18.26, pp. 161–162).
- **Their transforms** (prose): the limits `(x ± i0)⁻¹ = p.v. 1/x ∓ iπ δ₀` are tempered
  distributions, with `𝓕((x + i0)⁻¹) = −2πi 1_{[0,∞)}` and `𝓕((x − i0)⁻¹) = 2πi 1_{(−∞,0]}`; they
  are linear combinations of 3.2 and `𝓕 δ₀ = 1`.

*Proof route.* `1/(x + iε) = x/(x² + ε²) − iε/(x² + ε²)`. The second part is `−iπ` times the
Poisson kernel `ε/(π(x² + ε²))`, an approximate identity, so its integral against `φ` tends to
`−iπ φ(0)`. The first part is odd, so its integral is `∫_0^∞ (φ(x) − φ(−x)) x/(x² + ε²) dx`, which
tends to the symmetric form of 3.1 by dominated convergence with the bound of 3.1. The sign `−iε`
gives the second limit.

*Needs:* 3.1; Mathlib `ProbabilityTheory.cauchyPDFReal` (the Poisson kernel on the line) and
`MeasureTheory.tendsto_integral_of_dominated_convergence`.

**Checks.**
- `φ = e^{−π(x−1)²}`: the limits are `1.25379 78936 ∓ 0.13576 05282 i`; at `ε = 10^{−5}` the
  integrals are `1.25378 93634 ∓ 0.13577 64745 i`.
- Transforms: with the same `φ`, `⟨(x + i0)⁻¹, 𝓕 φ⟩ = −6.24489 28045 i = −2πi ∫_0^∞ φ` and
  `⟨(x − i0)⁻¹, 𝓕 φ⟩ = 0.03829 25027 i = 2πi ∫_{−∞}^0 φ`.
- Negative control: the two limits differ by `2πi φ(0)`, so `p.v. 1/x` alone is neither limit.
- Negative control: for `φ = e^{−πx²}` (even) the limits are `∓iπ`, while `p.v. 1/x (φ) = 0`.

## Layer 4: compact support and Paley–Wiener theorems

### 4.1 Compactly supported distributions

- **Entire transform** (`exists_differentiable_fourier_of_isCompact_dsupport`): if
  `u ∈ 𝓢'(ℝⁿ, ℂ)` has compact support, then `𝓕 u` is the distribution of the restriction to `ℝⁿ` of
  an entire function `U` on `ℂⁿ`, and that restriction has temperate growth (Grafakos, Theorem
  2.3.21, p. 129).
- **The formula** (prose): `U(ζ) = u(χ e_{−ζ})` with `e_{−ζ}(x) = e^{−2πi Σ_j x_j ζ_j}` and any
  `χ ∈ C_c^∞` equal to `1` near the support (Grafakos, Theorem 2.3.21, p. 129); it is the first step
  of the proof.
- **No compactly supported pair** (consumed): a nonzero `C_c^∞` function on a nonzero space has no
  compactly supported transform (Grafakos, Exercise 2.3.6, p. 132). It is the case of integrable
  functions of FourierTransformPositivityInversionAndClassicalPairs §3.3.

*Proof route.* On `ℝⁿ` the restriction of `U` is Tau Ceti's localized Fourier transform
`η ↦ u(χ e_{−η})` of the distribution `u` restricted to an open set containing the support
(`TauCeti/Analysis/Distribution/WaveFrontSet/Basic.lean`, through the restriction of tempered
distributions in `TauCeti/Analysis/Distribution/TemperedDistribution/TestFunction.lean`). Tau Ceti
proves its polynomial bound on `ℝⁿ`
(`TauCeti/Analysis/Distribution/WaveFrontSet/Localization.lean`) and the pairing formula
`u(χ ψ) = ∫ 𝓕⁻ψ(η) U(η) dη` (`TauCeti/Analysis/Distribution/WaveFrontSet/Sobolev/Tempered.lean`);
with `ψ = 𝓕 φ`, and `χ 𝓕 φ` in place of `𝓕 φ` because `χ = 1` near the support, it gives
`𝓕 u = U` on `ℝⁿ`. What is owned here is the extension to `ℂⁿ` and the growth of the derivatives:
difference quotients of `ζ ↦ χ e_{−ζ}` converge in `𝓢`, so `U` is holomorphic in each variable,
and `∂^α U(ζ) = u(χ (−2πix)^α e_{−ζ})`. Since `u` has finite order (Tau Ceti's bound by finitely
many Schwartz seminorms, used in
`TauCeti/Analysis/Distribution/TemperedDistribution/Regularization.lean`), each derivative grows
polynomially on `ℝⁿ`.

*Needs:* FourierTransformPositivityInversionAndClassicalPairs §3.3; Mathlib
`Distribution.dsupport`; Tau Ceti `TauCeti/Analysis/Distribution/WaveFrontSet/Basic.lean`,
`TauCeti/Analysis/Distribution/WaveFrontSet/Localization.lean`,
`TauCeti/Analysis/Distribution/WaveFrontSet/Sobolev/Tempered.lean`,
`TauCeti/Analysis/Distribution/TemperedDistribution/TestFunction.lean`,
`TauCeti/Analysis/Distribution/TemperedDistribution/Regularization.lean` and
`TauCeti/Analysis/Distribution/TemperedDistribution/Cutoff.lean`.

**Checks.**
- `u = δ_y`: `U(ζ) = e^{−2πi⟨y, ζ⟩}`, entire, bounded on `ℝⁿ`.
- `u = ∂_j δ₀`: `U(ζ) = 2πi ζ_j`, a polynomial.
- `u = 1_{[−1,1]}` on `ℝ`: `U(ζ) = sin(2πζ)/(πζ)`, as in
  FourierTransformPositivityInversionAndClassicalPairs §3.3.
- Negative control: `u = 1` has transform `δ₀`, which is not a function; the hypothesis of compact
  support is needed.

### 4.2 The Paley–Wiener–Schwartz theorem on the line

- **Exponential type** (`HasExponentialTypeLE`): `F : ℂ → E` has exponential type at most `τ` if
  for every `ε > 0` there is `C` with `‖F(z)‖ ≤ C e^{(τ+ε)|z|}` for all `z` (Zayed, Theorem 12.28,
  p. 253, for the notion). The definition is given.
- **The theorem** (`exists_dsupport_subset_Icc_fourier_eq_iff`): for `R ≥ 0` and `F` entire, `F`
  restricted to `ℝ` is the transform of a tempered distribution supported in `[−R, R]` if and only
  if `|F(ζ)| ≤ C (1 + |ζ|)^N e^{2πR|Im ζ|}` on `ℂ` for some `C` and `N` (Zayed, Theorem 12.28,
  p. 253, for `R > 0` in the form stated at the end of the polynomial case below).
- **Phragmén–Lindelöf, bounded case** (consumed): an entire `F` of exponential type at most `τ`
  with `|F(x)| ≤ C` on `ℝ` satisfies `|F(ζ)| ≤ C e^{τ|Im ζ|}` on `ℂ`. In Tau Ceti this is
  `TauCeti.PhragmenLindelof.norm_le_mul_exp_abs_im_of_forall_pos_norm_le_exp`;
  `norm_le_mul_exp_of_hasExponentialTypeLE_of_bounded` restates it with `HasExponentialTypeLE`
  (proved in `Suggested.lean`).
- **Phragmén–Lindelöf, polynomial case** (`norm_le_of_hasExponentialTypeLE_of_polynomial`): an
  entire `F` of exponential type at most `2πR` with `|F(x)| ≤ C(1 + |x|)^N` on `ℝ` satisfies
  `|F(ζ)| ≤ C′ (1 + |ζ|)^{N′} e^{2πR|Im ζ|}` on `ℂ`. So the theorem holds equally with "exponential
  type at most `2πR` and polynomial growth on `ℝ`", Zayed's form.

*Proof route.* Necessity: by 4.1 with cut-offs `χ_ε` equal to `1` on `[−R − ε/2, R + ε/2]` and
supported in `[−R − ε, R + ε]`, finite order gives
`|U(ζ)| ≤ C (1 + |ζ|)^N ε^{−N} e^{2π(R+ε)|Im ζ|}`; the choice `ε = (1 + |ζ|)⁻¹` gives the bound.
Sufficiency: `F` has polynomial growth on `ℝ`, so `u = 𝓕⁻¹ F` is tempered. For a mollifier `ρ`
supported in `[−ε, ε]`, `𝓕 ρ` is entire and decays faster than any power times `e^{2πε|Im ζ|}`
(the necessity half of the Euclidean Paley–Wiener theorem of AutomorphicSpectralTheory §1.6, with
`λ = 2πiζ`), so `F 𝓕 ρ` is the transform of a smooth function supported in `[−R − ε, R + ε]` by
the sufficiency half of the same theorem; that function is `u ∗ ρ` by 1.3, and letting
`ε → 0` gives `dsupport u ⊆ [−R, R]`. For `R = 0` the bound says `F` is a polynomial and the
support is `{0}`, Tau Ceti's description of distributions whose transform is supported at the
origin (`TauCeti/Analysis/Distribution/TemperedDistribution/Polynomial.lean`). Phragmén–Lindelöf,
polynomial case, by Taylor division: let `m = ⌈max N 0⌉₊` and let `P` be the Taylor polynomial of
`F` at `0` of degree `m`. Then `G(ζ) = (F(ζ) − P(ζ))/ζ^{m+1}`, with the removable singularity at
`0` filled in, is entire, of exponential type at most `2πR`, and bounded on `ℝ` (by the growth of
`F` for `|x| ≥ 1` and by continuity on `[−1, 1]`). The bounded case gives
`|G(ζ)| ≤ C₁ e^{2πR|Im ζ|}`, and `F = P + ζ^{m+1} G` gives the bound with `N′ = m + 1`. For `R < 0`
the bounded case forces `G = 0`, so `F = P`; the statement holds for every real `R`.

*Needs:* 1.3, 4.1; AutomorphicSpectralTheory §1.6; Tau Ceti
`TauCeti.PhragmenLindelof.norm_le_mul_exp_abs_im_of_forall_pos_norm_le_exp` and
`TauCeti/Analysis/Distribution/TemperedDistribution/Polynomial.lean`.

**Checks.**
- `F(ζ) = sin(2πRζ)/(πζ)`, the transform of `1_{[−R,R]}`: at `R = 0.75`, `|F(ζ)| e^{−2πR|Im ζ|}` is
  `0.07870` at `ζ = 0.3 + 2i`, `0.04981` at `−1.1 − 3i` and `0.03913` at `4 + 0.5i`.
- Negative control (support): `F(ζ) = e^{−2πi(R+1)ζ} = 𝓕 δ_{R+1}` has type `2π(R + 1)`; at
  `ζ = 10i` and `R = 0.75` the ratio `|F(ζ)| e^{−2πR|Im ζ|}` is `1.94 × 10^{27}`.
- Negative control (type): `F(ζ) = e^{−ζ²}` is bounded on `ℝ` and is the transform of a Gaussian,
  which has no compact support; `|F(10i)| = e^{100}`, not of exponential type.
- `R = 0`: `F(ζ) = 1 + ζ²` is the transform of `δ₀ − (4π²)⁻¹ δ₀″`, supported in `{0}`.
- `HasExponentialTypeLE`: `sin(2πRζ)` has type at most `2πR`, since `|sin w| ≤ e^{|Im w|}`.
- `HasExponentialTypeLE`: a polynomial has type at most `0`.
- Negative control (`HasExponentialTypeLE`): `e^{ζ}` has no type below `1`, since `|e^{x}| = e^{x}`
  on the positive axis.

### 4.3 The Paley–Wiener theorem for a strip

- **The strip** (`memLp_exp_mul_fourier_iff`): for `f ∈ L²(ℝ)` and `a > 0`, `e^{2πa|ξ|} 𝓕 f(ξ)` is
  square integrable if and only if `f` agrees almost everywhere on `ℝ` with a function `F`
  holomorphic on `|Im z| < a` with `sup_{|y|<a} ‖F(· + iy)‖₂ < ∞` (Zayed, Theorem 12.17,
  pp. 242–243, in his normalization).

*Proof route.* Sufficiency of the transform condition: `F(z) = ∫ 𝓕 f(ξ) e^{2πizξ} dξ` converges
absolutely for `|Im z| < a` (Cauchy–Schwarz with `e^{−2π(a−|y|)|ξ|} ∈ L²`), is holomorphic, and
Plancherel (`MeasureTheory.Lp.fourierTransformₗᵢ`) gives
`‖F(· + iy)‖₂² = ∫ e^{−4πyξ} |𝓕 f(ξ)|² dξ ≤ ∫ e^{4πa|ξ|} |𝓕 f|²`. Necessity: Cauchy's theorem on
rectangles (`Complex.integral_boundary_rect_eq_zero_of_differentiableOn`) with the uniform `L²`
bound shows that `F(· + iy)` has transform `e^{−2πyξ} 𝓕 f(ξ)` for `|y| < a`; the uniform bound and
monotone convergence as `|y| → a` give `e^{2πa|ξ|} 𝓕 f ∈ L²`.

*Needs:* Mathlib `MeasureTheory.Lp.fourierTransformₗᵢ`,
`Complex.integral_boundary_rect_eq_zero_of_differentiableOn`.

**Checks.**
- `f(x) = sech(πx)` has `𝓕 f(ξ) = sech(πξ)` (`0.56975 15312` at `ξ = 0.37`), and
  `∫ e^{4πa|ξ|} sech²(πξ) dξ` is `5.16076 36477` at `a = 0.4` and `62.18055 02782` at `a = 0.49`.
- For the same `f`, `‖F(· + iy)‖₂² = ∫ e^{4πyξ} sech²(πξ) dξ` is `1.26175 46691`, `5.82492 23595`
  and `31.21490 33754` at `y = 0.3, 0.45, 0.49`, unbounded as `y → 1/2`.
- Negative control: at `a = 1/2`, `e^{2πa|ξ|} sech(πξ) → 2`, not square integrable, and
  `sech(πz)` has poles at `±i/2`; the theorem holds with `a < 1/2` only.
- Conversion: Zayed's transform has the frequency `w = 2πξ` (no `2π` in the exponent); his strip
  width `σ` and weight `e^{σ|w|}` become `a = σ` and `e^{2πa|ξ|}`.

## Layer 5: band-limited functions and the Dirac comb

### 5.1 Bounded functions with compactly supported transform

- **Smooth representative** (`exists_contDiff_ae_eq_of_dsupport_fourier_subset`): if `f ∈ L^∞(V)`
  and the support of the distributional transform of `f` lies in the closed ball of radius `R`,
  then `f` agrees almost everywhere with a smooth function (Grafakos, Exercise 2.3.11, p. 133).
- **Bernstein's inequality** (consumed): `‖∂^α f‖_∞ ≤ C_{α,n} R^{|α|} ‖f‖_∞` for that smooth
  representative (Grafakos, Exercise 2.3.11, p. 133). It is the case `p = q = ∞` of Tau Ceti's
  Bernstein inequalities, which hold for every radius `R > 0`, every `1 ≤ p ≤ q ≤ ∞` and every
  order (`TauCeti/Analysis/Distribution/TemperedDistribution/Bernstein.lean`).

*Proof route.* For `R ≤ 0` replace `R` by `1`. Let `σ` be Tau Ceti's low-pass Schwartz function
`ContDiffBump.lowPassSchwartz`, equal to `1` near the closed ball of radius `R`. The transform of
`f` vanishes off its support (Tau Ceti's localization principle,
`TauCeti/Analysis/Distribution/TemperedDistribution/Support.lean`), so `f = 𝓕⁻σ ⋆ f` almost
everywhere (Tau Ceti `TauCeti/Analysis/Distribution/TemperedDistribution/Convolution.lean`). That
convolution is `schwartzConvolution f (𝓕⁻σ)` at every point
(`MeasureTheory.Lp.schwartzConvolution_toTemperedDistribution`), and it is smooth
(`TemperedDistribution.contDiff_schwartzConvolution`).

*Needs:* Tau Ceti `ContDiffBump.lowPassSchwartz`,
`MeasureTheory.Lp.schwartzConvolution_toTemperedDistribution`,
`TemperedDistribution.contDiff_schwartzConvolution`,
`TauCeti/Analysis/Distribution/TemperedDistribution/Support.lean`,
`TauCeti/Analysis/Distribution/TemperedDistribution/Convolution.lean` and
`TauCeti/Analysis/Distribution/TemperedDistribution/Bernstein.lean`.

**Checks.**
- `f(x) = sin(2πRx)/(πx)` on `ℝ` is bounded by `f(0) = 2R`, its transform is `1_{[−R,R]}`, and it
  is smooth.
- `f(x) = sin(2πRx)` has transform `(δ_R − δ_{−R})/(2i)`, supported in the sphere of radius `R`,
  and `sup |f′| = 2πR = 2πR sup |f|`.
- Negative control: `sgn` is bounded and not almost everywhere equal to a continuous function; its
  transform `(iπ)⁻¹ p.v. 1/ξ` (3.2) has support `ℝ`.

### 5.2 The Dirac comb

- **The lattice measure** (`latticeMeasure`): `Σ_{ℓ∈L} δ_ℓ`, the counting measure of `L`. The
  definition is given.
- **Temperate growth** (`hasTemperateGrowth_latticeMeasure`): `Σ_{ℓ∈L} (1 + |ℓ|)^{−N} < ∞` for
  some `N`, so the lattice measure has temperate growth (Grafakos, Exercise 2.3.8, p. 132, for
  `L = ℤⁿ`).
- **The comb** (`diracComb`, `diracComb_apply`): `Ш_L`, the tempered distribution of the lattice
  measure, acts by `Ш_L(φ) = Σ_{ℓ∈L} φ(ℓ)`. The definition is given.
- **The transform** (`fourier_diracComb`): `𝓕 Ш_L = covol(L)⁻¹ Ш_{L*}`, `L*` the dual lattice
  (Grafakos, Theorem 3.2.8, p. 187, at `x = 0` for `L = ℤⁿ`; Bracewell, p. 214, for `L = ℤ`).
- **Self-duality** (prose): `𝓕 Ш_ℤ = Ш_ℤ` on `ℝ`, and `𝓕 Ш_{ℤⁿ} = Ш_{ℤⁿ}`; the case `L = ℤⁿ` of the
  transform.

*Proof route.* Temperate growth: `ZLattice.summable_norm_rpow` with exponent `−n − 1`, after
separating `ℓ = 0`. The action: `MeasureTheory.integral_sum_measure` and the integral against a
Dirac mass. The transform: `𝓕 Ш_L(φ) = Σ_ℓ 𝓕 φ(ℓ)`, and Poisson summation (ThetaSeries §1.1;
Tau Ceti `SchwartzMap.tsum_eq_tsum_dual_fourier`) at `v = 0` for `𝓕 φ` gives
`covol(L)⁻¹ Σ_{m∈L*} 𝓕 𝓕 φ(m) = covol(L)⁻¹ Σ_m φ(−m)`, which is `covol(L)⁻¹ Ш_{L*}(φ)` since
`L* = −L*`.

*Needs:* ThetaSeries §1.1; Mathlib `ZLattice.summable_norm_rpow`,
`MeasureTheory.integral_sum_measure`, `MeasureTheory.Measure.toTemperedDistribution`,
`ZLattice.covolume`; Tau Ceti `ZLattice.dual`, `SchwartzMap.tsum_eq_tsum_dual_fourier`.

**Checks.**
- `latticeMeasure` of `ℤ`: the interval `[−1/2, 1/2)` has measure `1`.
- `latticeMeasure` of `ℤ`: `[0, 3]` has measure `4`, and `ℝ` has infinite measure.
- Negative control (`latticeMeasure`): for `2ℤ`, `[0, 3]` has measure `2`, and `[1/4, 3/4]` has
  measure `0` for `ℤ`, so the measure is not a multiple of Lebesgue measure.
- Temperate growth on `ℤ`: `Σ_k (1 + |k|)^{−2} = 2ζ(2) − 1 = π²/3 − 1 = 2.28986 81337`. Negative
  control: with exponent `−1` (`N = n`) the partial sums over `|k| ≤ 10³` and `|k| ≤ 10⁵` are
  `13.97294` and `23.18031`, growing like `2 log M`; `N > n` is needed.
- `L = ℤ`, `φ = e^{−0.6πx²}`: `Ш_ℤ(φ) = Σ e^{−0.6πk²} = 1.30473 46738 = 0.6^{−1/2} Σ e^{−πk²/0.6}`,
  the theta transformation.
- `L = 2ℤ` (covolume `2`, `L* = ℤ/2`), same `φ`: both sides are `1.29099 44508`. Negative control:
  without `covol(L)⁻¹` the right side is `2.58198 89016`, and with `L` in place of `L*` it is
  `0.50053 14920`.
- A planar lattice with basis `(1, 0), (1/2, 1)` (covolume `1`): both sides at `e^{−0.6π|x|²}` are
  `1.69398 75355`.
- `diracComb` and the measure: `Ш_L(φ) = ∫ φ d(latticeMeasure L)`, and for `φ ≥ 0` its value is
  the lattice sum.

## Downstream consumers

No roadmap on main consumes this roadmap. Its natural consumers are:

- HilbertTransformOnTheLine and ConjugateFunctionAndFiniteHilbertTransform, which leave to 3.1 the
  identification of the principal-value transform of a Schwartz function with convolution by
  `π⁻¹ p.v. 1/x` (`schwartzConvolution_principalValueInv_apply`), and RadonTransform, which leaves
  to 2.3 the Riesz family; none of the three uses them in a route;
- roadmaps on Riesz potentials and fractional Laplacians of complex order on `ℝⁿ`, through the
  Riesz family of 2.3 and its Laplacian (2.5);
- [FluidMechanicsAndKineticTheoryDictionary](../FluidMechanicsAndKineticTheoryDictionary/README.md)
  §6.8, whose Coulomb normalization is the identity `Σ_ij ∂_i ∂_j a_ij = −8π δ₀` of 2.7;
- [GeneralEllipticBoundaryProblems](../GeneralEllipticBoundaryProblems/README.md) §3.1, whose
  multipliers homogeneous of degree `0` are a multiple of the identity plus an operator with a
  kernel of degree `−n` and mean zero; this is the last target of 2.8 read as a convolution;
- collision integrals of kinetic theory with a singular kernel, in which 2.4 gives the exchange of
  the two particles and the integration by parts against polynomials and `log f`.

## Scope and ownership

The roadmap is complete when every target is a theorem of the `TauCeti` namespace with the
hypotheses stated here and every statement of `Suggested.lean` is proved.

Owned here: the elementary operations and the translation and modulation rules (1.1, 1.2);
convolution and product with a Schwartz function (1.3); the distribution of a function of polynomial
growth (2.1); homogeneity, its exchange under `𝓕` and the homogeneity of `δ₀` (2.2); the Riesz
family, its analytic continuation, homogeneity, transform and endpoint, and the transform of
`|x|^{−α}` for complex `0 < Re α < n`, and the residues of `∫ |x|^z φ` (2.3); the exchange,
differentiation and integration by parts rules for a kernel paired with two decaying densities
(2.4); the gradient and Laplacian of the Riesz family (2.5); the finite parts and principal values
of degree `−n` on `V`, their behaviour under dilations, the distributional derivatives of functions
homogeneous of degree `1 − n`, and the transforms of these distributions (2.6–2.8); `p.v. 1/x`, its
integral forms, its convolution with a Schwartz function and its transform, the transforms of `sgn`
and the Heaviside function, and the Sokhotski–Plemelj formulas with the transforms of `(x ± i0)⁻¹`
(Layer 3); the entire extension of the transform of a compactly supported distribution (4.1); the
Paley–Wiener–Schwartz theorem on the line and the polynomial case of its Phragmén–Lindelöf step
(4.2); the Paley–Wiener theorem for a strip (4.3); the smooth representative of a band-limited
bounded function (5.1); the lattice measure, the Dirac comb and its transform (5.2). The bullets
marked *consumed* restate results of other roadmaps in the form used here; they are not targets of
this roadmap.

**Not owned here.**
- The Fourier transform on `𝓢` and `𝓢′`, derivatives and multiplication by temperate functions,
  and `𝓕 δ₀ = 1` are Mathlib's. Pullbacks along affine maps, the Fourier rules for linear
  equivalences and isometries, the transforms of `δ_x`, exponentials and polynomials, the structure
  of distributions supported at a point, Schwartz regularization and the finite order of tempered
  distributions are Tau Ceti's (`TauCeti/Analysis/Distribution/TemperedDistribution/`); the
  reflection and dilation rules of 1.2 are its rules for linear changes of variables, which 1.2
  consumes through `reflect_eq` and `dilate_eq`. 1.2 adds the translation and modulation rules for
  distributions; 1.3 adds the two transform rules. Tau Ceti's localized Fourier transform
  (`TauCeti/Analysis/Distribution/WaveFrontSet/`) gives the real-variable half of 4.1.
- The Fourier transform of `|x|^{α−n}` for real `0 < α < n`, in weak form on Schwartz functions, is
  RieszPotentialTheory §1.2; 2.3 continues it to the Riesz family for every complex `z`. The
  Riesz distributions of Lorentzian geometry (WaveEquationsOnLorentzianManifolds) and the Riesz
  distributions on symmetric cones (RieszDistributionsAndFractionalIntegralsOnMatrixCones) are
  different objects with the same name.
- Homogeneous distributions of complex degree on compactly supported tests, with the convention
  `u(φ(λ ·)) = λ^{−n−a} u(φ)` (the convention of 2.2), and the meromorphic family `t₊^ν` on the
  line with its residues `(−1)^k δ^{(k)}/k!` at `ν = −1 − k`, are
  [RelativisticQuantumFieldTheory](../RelativisticQuantumFieldTheory/README.md) §6.7. The Fourier
  quadratic form of the planar kernel `|z|^{−2+2s}`, whose constant is that of the *Powers* bullet
  of 2.3 at `n = 2`, `α = 2 − 2s`, is [NoncompactQuantumSymmetry][nqs] M4.Riesz. Their carriers
  are compactly supported tests and a planar quadratic form; 2.2 and 2.3 work with tempered
  distributions on `V`, and nothing is owned twice.
- The extension of homogeneous distributions from `ℝⁿ ∖ {0}` to `ℝⁿ` on compactly supported tests,
  with its obstruction in degree `−n`, is RelativisticQuantumFieldTheory §6.7 too. 2.6 is the
  explicit tempered extension by a finite part, for integrable `Ω`. On compactly supported tests,
  and with the unit ball as the region of subtraction, `W_Ω` is the finite part there; another
  normalization adds a multiple of `δ₀` (*The radius of subtraction* in 2.6). The dilation law and
  the criterion for homogeneity agree on the common domain, and the distribution
  `∂_x(sgn x · log |x|)` there is `W_1` for `n = 1`.
- For `n = 1` and `Ω = sgn`, 2.6 and 2.8 contain the truncated integrals and the transform of
  `p.v. 1/x`. Layer 3 owns these under its own names, with what is special to the line.
- The bounds on `L²` and `Lᵖ` of the singular integral operators whose kernels are those of 2.6 are
  not stated here: the Calderón–Zygmund theory is [PDE](../PDE/README.md) §2.3, and rough kernels
  `Ω(x/|x|) |x|^{−n}` with a Lipschitz graph are
  [RealVariableHarmonicAnalysis](../RealVariableHarmonicAnalysis/README.md) §9.4. The kernel of a
  multiplier of degree `0`, as an identity of tempered distributions with the constant and the mean
  zero, is owned here (2.8). GeneralEllipticBoundaryProblems §3.1 states the same decomposition to
  introduce its operator `T`, and owns the Hölder bound of `T`, which is not treated here.
- The singular support of a distribution and its representation by a smooth function off the
  singular support are Tau Ceti's (`TauCeti/Analysis/Distribution/SingularSupport.lean`); 2.8 is
  about the singular support of the transform.
- The Newtonian kernel with its distributional Laplacian, its pointwise Hessian, the estimates of
  that Hessian and its representation as a Fourier multiplier off the support are Tau Ceti's
  (`TauCeti/Analysis/PDE/FundamentalSolution/Euclidean/`); 2.7 adds the distribution on all of `V`,
  with its point mass. The weak derivatives of `|x|^s` and of `|x|^s ⟨x, v⟩` that are locally
  integrable are Tau Ceti's too (`TauCeti/Analysis/Sobolev/WeakDeriv/NormRpow.lean`).
- The kernel of `(m² − Δ)⁻¹`, `m > 0`, which is `e^{−m|x|}/(4π|x|)` on `ℝ³`, its transform, its
  decay and its limit as `m → 0` are RelativisticQuantumFieldTheory §§7.1 and 7.3. It is not
  homogeneous.
- The Hilbert transform as an operator, with symbol `−i sgn ξ` on inverse transforms of `L¹`, is
  HilbertTransformAndLittlewoodPaleyTheory §2.2. In Tau Ceti, the Riesz transform
  in dimension one is the Hilbert transform on `L²(ℝ)`, with symbol
  `−i sgn ξ`, the isometry property and the kernel `1/(πx)`
  (`TauCeti/Analysis/Fourier/RieszTransform/Hilbert.lean`). The principal-value transform on the
  line, with its `Lᵖ` theory, is HilbertTransformOnTheLine (Layers 1 and 3).
  Layer 3 owns the distribution `p.v. 1/x`, its transform and the identity
  `H φ = π⁻¹ (p.v. 1/x ∗ φ)` for Schwartz `φ`.
- The `L²` Paley–Wiener theorems on the line, for a half-line (Hardy space) and for a finite
  interval, are [DiracScatteringAndNonlinearFourierTransform][dirac] §§2.6, 2.7; the Euclidean
  Paley–Wiener theorem for smooth compactly supported functions is AutomorphicSpectralTheory §1.6.
  4.2 owns the theorem for distributions and 4.3 the strip.
- The entire extension of the transform of a compactly supported integrable function, and the
  theorem that an integrable function and its transform are not both compactly supported, are
  FourierTransformPositivityInversionAndClassicalPairs §3.3.
- Phragmén–Lindelöf for an entire function of exponential type bounded on the line is Tau Ceti's
  (`TauCeti.PhragmenLindelof.norm_le_mul_exp_abs_im_of_forall_pos_norm_le_exp`); 4.2 owns the
  polynomial case.
- The Bernstein inequalities for every radius are Tau Ceti's
  (`TauCeti/Analysis/Distribution/TemperedDistribution/Bernstein.lean`), and in dyadic form for
  Littlewood–Paley pieces they are [PDE](../PDE/README.md) §7.1. 5.1 owns only the smooth
  representative.
- Poisson summation for Schwartz functions over a lattice is ThetaSeries §1.1 and Tau Ceti's
  (`TauCeti/Analysis/Fourier/Poisson/Lattice.lean`); on locally compact abelian groups it is
  [LocallyCompactAbelianGroups](../LocallyCompactAbelianGroups/README.md) §§4.3, 4.5. 5.2 owns the
  comb as a tempered distribution.

## Exact supplier contracts

### From Mathlib

- `TemperedDistribution.fourier_apply`, `TemperedDistribution.fourier_delta_zero`,
  `TemperedDistribution.lineDerivOp_fourier_eq`: the transform on `𝓢′`, `𝓕 δ₀ = 1` and the
  derivative of a transform (1.2, 2.3, 3.2).
- `SchwartzMap.fourier_convolution`: the convolution theorem on `𝓢` (1.3).
- `TemperedDistribution.smulLeftCLM`, `TemperedDistribution.derivCLM`, `TemperedDistribution.delta`,
  `MeasureTheory.Lp.toTemperedDistribution`, `Function.HasTemperateGrowth.toTemperedDistribution`,
  `MeasureTheory.Measure.toTemperedDistribution`, `Distribution.dsupport`: the operations,
  embeddings and support (Conventions, 2.1, 3.1, 4.1, 5.2).
- `hasDerivAt_integral_of_dominated_loc_of_deriv_le`,
  `AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`: holomorphy of parameter integrals and the
  identity theorem (2.3).
- `TemperedDistribution.laplacian_apply_apply`,
  `TemperedDistribution.laplacian_eq_fourierMultiplierCLM`, `Complex.Gamma_add_one`: the Laplacian
  on `𝓢′`, its Fourier multiplier and the recursion of `Γ` (2.5).
- `MeasureTheory.integral_integral_swap`, `hasFDerivAt_integral_of_dominated_of_fderiv_le`,
  `integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable`: Fubini, differentiation under the integral
  and integration by parts on `V` (2.4).
- `integral_smul_fderiv_eq_neg_fderiv_smul_of_integrable`: integration by parts on `V` for a scalar
  and a vector-valued function (2.7).
- `MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd`: polar coordinates (2.6–2.8).
- `Real.eulerMascheroniConstant_eq_neg_deriv`, `Real.hasDerivAt_Gamma_one_half`: `Γ′(1) = −γ` and
  `Γ′(1/2) = −√π(γ + 2 log 2)` (2.8).
- `ProbabilityTheory.cauchyPDFReal`, `MeasureTheory.tendsto_integral_of_dominated_convergence`: the
  Poisson kernel of the line and dominated convergence (3.3).
- `MeasureTheory.Lp.fourierTransformₗᵢ`,
  `Complex.integral_boundary_rect_eq_zero_of_differentiableOn`: Plancherel and Cauchy's theorem on
  rectangles (4.3).
- `ZLattice.summable_norm_rpow`, `MeasureTheory.integral_sum_measure`, `ZLattice.covolume`: lattice
  sums, integrals against sums of measures and the covolume (5.2).

### From Tau Ceti

- `TemperedDistribution.compCLM` and
  `TauCeti/Analysis/Distribution/TemperedDistribution/ChangeOfVariables.lean`: pullbacks (1.1).
- `TemperedDistribution.compCLM_toEquiv`,
  `TemperedDistribution.fourier_compCLMOfContinuousLinearEquiv`,
  `TemperedDistribution.fourier_compCLMOfContinuousLinearEquiv_eq_smul`: pullbacks along linear
  equivalences and their Fourier rules, for isometries and for general equivalences with the factor
  `|det A|⁻¹` (1.2, 2.2, 2.3).
- `TauCeti/Analysis/Distribution/TemperedDistribution/PlaneWave.lean`: transforms of `δ_x` (Checks
  of 1.2).
- `TemperedDistribution.schwartzConvolution`,
  `TemperedDistribution.hasTemperateGrowth_schwartzConvolution`,
  `TemperedDistribution.contDiff_schwartzConvolution`,
  `MeasureTheory.Lp.schwartzConvolution_toTemperedDistribution` and
  `TauCeti/Analysis/Distribution/TemperedDistribution/Regularization.lean`: regularization, its
  smoothness and its value on `Lᵖ` functions, and finite order (1.3, 4.1, 5.1).
- `TemperedDistribution.integral_smul_schwartzConvolution`: `∫ φ (g ∗ u) = u(g(−·) ⋆ φ)`, for the
  remark on distributions in 2.4; no target uses it.
- `TemperedDistribution.fderiv_schwartzConvolution_apply`,
  `TemperedDistribution.schwartzConvolution_lineDerivOp_left`: a derivative of `g ∗ u` falls on `g`
  or on `u` (2.7); `TemperedDistribution.contDiff_schwartzConvolution` is also used in 2.8.
- `TauCeti/Analysis/Sobolev/WeakDeriv/NormRpow.lean`: the weak derivatives of `|x|^s` for
  `s > 1 − n` and of `|x|^s ⟨x, v⟩` for `s > −n` (2.5, 2.7).
- `TauCeti/MeasureTheory/Constructions/HaarToSphere.lean`: integrals over `V` in polar coordinates
  for the surface measure of the unit sphere, and its invariance under linear isometries (2.6–2.8).
- `TauCeti/Analysis/PDE/FundamentalSolution/Planar/DistributionalLaplacian.lean`: the weak
  derivative of the logarithmic kernel of the plane (2.7).
- `TauCeti/Analysis/Distribution/TemperedDistribution/Support.lean`: the distributions supported at
  a point are the finite combinations of derivatives of its Dirac mass (2.8).
- `Distribution.singularSupport` and `Distribution.exists_contDiffOn_apply_eq_integral`
  (`TauCeti/Analysis/Distribution/SingularSupport.lean`), `TemperedDistribution.toDistribution`
  (`TauCeti/Analysis/Distribution/TemperedDistribution/TestFunction.lean`): the singular support,
  the smooth function off it, and the restriction of a tempered distribution to test functions
  (2.8).
- `TauCeti/Analysis/Distribution/WaveFrontSet/Basic.lean`,
  `TauCeti/Analysis/Distribution/WaveFrontSet/Localization.lean`,
  `TauCeti/Analysis/Distribution/WaveFrontSet/Sobolev/Tempered.lean` and
  `TauCeti/Analysis/Distribution/TemperedDistribution/TestFunction.lean`: the localized Fourier
  transform `η ↦ u(χ e_{−η})`, its polynomial bound and the pairing formula, for tempered
  distributions restricted to open sets (4.1).
- `TauCeti.PhragmenLindelof.norm_le_mul_exp_abs_im_of_forall_pos_norm_le_exp`: an entire function
  with `‖f(w)‖ ≤ B_ε e^{(a+ε)|w|}` for every `ε > 0` and `‖f(x)‖ ≤ C` on `ℝ` satisfies
  `‖f(z)‖ ≤ C e^{a|Im z|}` (4.2).
- `TauCeti/Analysis/Distribution/TemperedDistribution/Cutoff.lean`: cut-offs of distributions
  (4.1).
- `TauCeti/Analysis/Distribution/SchwartzSpace/SingularWeight.lean`: integrability of
  `|x|^t φ` for `t > −n` (2.3).
- `TauCeti/Analysis/Distribution/TemperedDistribution/Polynomial.lean`: the tempered distributions
  whose transform is supported at the origin are the polynomials (3.2, 4.2).
- `ContDiffBump.lowPassSchwartz`,
  `TauCeti/Analysis/Distribution/TemperedDistribution/Support.lean` and
  `TauCeti/Analysis/Distribution/TemperedDistribution/Convolution.lean`: low-pass Schwartz
  functions, the localization principle for the support, and the reproducing convolution
  `f = 𝓕⁻σ ⋆ f` of an `Lᵖ` function whose transform vanishes where `σ ≠ 1` (5.1).
- `TauCeti/Analysis/Distribution/TemperedDistribution/Bernstein.lean`: the Bernstein inequalities
  `‖∂_{m₁} ⋯ ∂_{m_k} f‖_q ≤ C^{k+1} R^{k + n(1/p − 1/q)} ∏ ‖m_i‖ ‖f‖_p` for `f ∈ Lᵖ` whose transform
  vanishes off the closed ball of radius `R > 0`, `1 ≤ p ≤ q ≤ ∞` (5.1).
- `ZLattice.dual`, `SchwartzMap.tsum_eq_tsum_dual_fourier`: the dual lattice and Poisson summation
  (5.2).

### From FourierTransformPositivityInversionAndClassicalPairs

- §3.3: the entire extension of the transform of a compactly supported integrable function, and
  `f = 0` when `f` and `𝓕 f` are both compactly supported (4.1).

### From [RieszPotentialTheory](../RieszPotentialTheory/README.md)

- §1.2: for `0 < α < n` and Schwartz `φ` on `EuclideanSpace ℝ (Fin n)`,
  `∫ |x|^{α−n} φ(x) dx = A(n, α)⁻¹ ∫ |ξ|^{−α} 𝓕 φ(ξ) dξ`, `A(n, α) = π^{α−n/2} Γ((n−α)/2)/Γ(α/2)`
  (2.3).

### From [AutomorphicSpectralTheory](../AutomorphicSpectralTheory/README.md)

- §1.6: the Euclidean Paley–Wiener theorem: the Fourier–Laplace transform maps the smooth functions
  supported in the closed ball of radius `R` onto the entire functions with
  `sup e^{−R|Re λ|} (1 + |λ|)^N |ĥ(λ)| < ∞` for every `N`, `ĥ(λ) = ∫ h(x) e^{−λx} dx`; both halves
  are used (4.2).

### From [ThetaSeries](../ThetaSeries/README.md)

- §1.1: Poisson summation over a full lattice,
  `Σ_{ℓ∈L} f(v + ℓ) = covol(L)⁻¹ Σ_{m∈L*} 𝓕 f(m) e^{2πi⟨v, m⟩}` for Schwartz `f` (5.2).

## Beyond this roadmap

- The Paley–Wiener–Schwartz theorem in `n` dimensions, for supports in convex compact sets with the
  support function in the exponent; 4.2 is the one-dimensional theorem.
- Finite parts of degree `−n − k`, `k ≥ 1`, given by a function on the sphere, with the derivatives
  of `δ₀` that enter their dilation law and the derivatives of homogeneous functions of degree
  `1 − n − k`.
- The distributions `x₊^λ` on the line as tempered distributions, with their poles at the negative
  integers and the normalized family `x₊^λ/Γ(λ + 1)`; 2.3 treats only the radial powers `|x|^z`.
  On compactly supported tests the family `t₊^ν` and its residues are
  [RelativisticQuantumFieldTheory](../RelativisticQuantumFieldTheory/README.md) §6.7.
- Poisson summation for measures that are not lattice combs (quasicrystals and Fourier
  quasicrystals).

## Prior formalization

The Lean project [lean-SFIT](https://github.com/bjbraams/lean-SFIT) (Apache 2.0), commit
`33d8c89`, proves without `sorry`, in its Fourier namespace:

- 1.1: the definitions `translate`, `reflect`, `dilate`, `dilationEquiv` and their values on test
  functions (`SFIT/Fourier/Basic/Distribution.lean`).
- 1.2: the translation and modulation rules, and the reflection and dilation rules in the notation
  of 1.1 (`SFIT/Fourier/Distribution.lean`).
- 2.2: `IsHomogeneous`, `isHomogeneous_fourier_iff` and `isHomogeneous_delta_zero`
  (`SFIT/Fourier/Basic/Distribution.lean`, `SFIT/Fourier/Distribution.lean`).
- 4.2: the definition of exponential type (`SFIT/Fourier/Basic/ExponentialType.lean`).
- 5.1: the smooth representative and Bernstein's inequality for every `R > 0`
  (`SFIT/Fourier/Distribution.lean`, `SFIT/Fourier/BandLimited.lean`).

`#print axioms` reports only the three standard axioms for each of these.

The project [lean-DLMF](https://github.com/bjbraams/lean-DLMF) (Apache 2.0), commit `6f46232b`,
normalizes its Fourier transform with the factor `(2π)^{−1/2}` and the kernel `e^{ixt}`. It proves
without `sorry` the transforms of `sgn` and of the Heaviside function, with `sgn′ = 2δ`
(`DLMF/AlgebraicAnalytic/Distributions/Theory.lean`, with the principal-value pairing in
`DLMFMathlib/Analysis/Fourier/Sign.lean`), the normalization-converted prose items of 3.2;
`#print axioms` reports only the three standard axioms for them.

The project [lean-plasma](https://github.com/bjbraams/lean-plasma) (Apache 2.0), commit `800389f`,
proves without `sorry`, for Schwartz densities on a three-dimensional space, special cases of
Layer 2: in `Alpha/Mathematics/ForMathlib/NewtonPotential.lean` the derivatives of `K ∗ f` for a
kernel integrable against a weight, the Hessian of `|x| ∗ f` as the integral of the projection
kernel, and `Δ(|x| ∗ f) = 2 |x|⁻¹ ∗ f`, `Δ(|x|⁻¹ ∗ f) = −4π f`; and in
`Alpha/Plasma/Collisions/SpeciesExchange.lean` the exchange and integration by parts rules of 2.4
for `K = |x|⁻¹`.

## References

The locators refer to these editions; page numbers are printed page numbers.

- R. N. Bracewell, *The Fourier Transform and Its Applications*, 2nd ed., McGraw-Hill, 1978.
- D. Gilbarg and N. S. Trudinger, *Elliptic Partial Differential Equations of Second Order*,
  Classics in Mathematics, Springer, 2001.
- L. Grafakos, *Classical Fourier Analysis*, 3rd ed., Graduate Texts in Mathematics 249, Springer,
  2014.
- L. Hörmander, *The Analysis of Linear Partial Differential Operators I*, Grundlehren der
  mathematischen Wissenschaften 256, Springer, 1983.
- V. Serov, *Fourier Series, Fourier Transform and Their Applications to Mathematical Physics*,
  Applied Mathematical Sciences 197, Springer, 2017.
- A. I. Zayed, *Handbook of Function and Generalized Function Transformations*, CRC Press, 1996.

[dirac]: ../DiracScatteringAndNonlinearFourierTransform/README.md
[nqs]: ../NoncompactQuantumSymmetry/README.md
