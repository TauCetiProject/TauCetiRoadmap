# Roadmap: Integral Transforms: Radon Transform

**Summary.** The Radon transform `R f (θ, p)` integrates a function on `ℝⁿ` over the hyperplane
`⟨x, θ⟩ = p`. This roadmap builds its analysis on `L¹` and on Schwartz space and proves:

- slicing (`R f (θ, ·)` is integrable with integral `∫ f`), evenness, the translation and
  rotation rules, the pairing with functions of `⟨x, θ⟩`, the Laplacian rule
  `R (Δ f) = ∂_p² R f`, and the necessary range conditions: for Schwartz `f`, `R f (θ, ·)` is a
  Schwartz function and the moments `∫ p^k R f (θ, p) dp` are homogeneous polynomials in `θ`;
- the Fourier slice theorem `(R f (θ, ·))^ (σ) = f̂ (σ θ)`, the convolution rule, injectivity on
  `L¹`, and injectivity for compactly supported data from an open set of directions;
- for the backprojection `R^# g (x) = ∫_{S^{n−1}} g (θ, ⟨x, θ⟩) dθ`, the duality with `R`, the
  identity `R^# R f = |S^{n−2}| |x|^{−1} ∗ f` on `L¹`, and its Riesz-potential form;
- the inversion formulas: the Riesz-potential form `R^# Λ^{n−1−γ} R f = 2 (2π)^{n−1} I^γ f`,
  filtered backprojection, the local derivative and Laplacian forms in odd dimension, and the
  Hilbert-transform form in even dimension, with Radon's formula in the plane;
- the Plancherel formula;
- the radial transform as a quadratic Weyl integral, its divergence criterion, its inversion and
  the radial support theorem, and the transforms of Gaussians, balls, truncated and Poisson-type
  powers and planar Hermite functions;
- for the X-ray transform, slicing, the slice theorem on `θ^⊥`, the planar coincidence with `R`
  and `P^# P f = 2 |x|^{1−n} ∗ f`; for the Funk transform on the sphere, its eigenvalues on
  spherical harmonics and injectivity on even functions.

It is a synthesis of several monographs (Helgason, Natterer, Rubin and Deans), not a
transcription of any one of them. It consumes Tau Ceti's slicing of Lebesgue measure by
orthogonal lines, its `L¹` Fourier uniqueness and inversion, and its Riesz derivatives
`(−Δ)^{s/2}` on Schwartz space. Its nearest neighbours are
[RieszPotentialTheory](../RieszPotentialTheory/README.md) (the Fourier transform of the Riesz
kernel), [SemilinearWaveEquations](../SemilinearWaveEquations/README.md) (which states the
Laplacian rule and the radial formula as ingredients),
[IntegralGeometryOfConvexBodies](../IntegralGeometryOfConvexBodies/README.md) (invariant measures
on affine flats) and [SpecialFunctionsHigherSpheres](../SpecialFunctionsHigherSpheres/README.md)
(spherical harmonics and Funk–Hecke). Three roadmaps of the same family supply the
compact-support theorem of the Fourier transform
(FourierTransformPositivityInversionAndClassicalPairs), the Hilbert transform on the line
(HilbertTransformOnTheLine) and the quadratic Weyl integral and Abel transform
(FractionalIntegralsAndAbelIntegralEquations).

## How to read the build

Layer 1 defines the Radon transform and proves slicing, symmetries, the derivative rules and the
necessary range conditions. Layer 2 proves the Fourier slice theorem and the injectivity
theorems. Layer 3 defines the backprojection and computes `R^# R`. Layer 4 proves the inversion
formulas and Layer 5 the Plancherel formula. Layer 6 treats radial functions and explicit
transforms, and Layer 7 the X-ray and Funk transforms. Layer 2 uses Layer 1; Layer 3 uses
Layers 1–2; Layers 4–5 use Layers 1–3; Layer 6 uses Layer 1; Layer 7 uses Layers 1–2 and, for
the Funk transform, Layer 6. Every bold headline with a Lean name is stated in
`Suggested.lean`. The targets in prose are corollaries, variants and comparisons, and the forms of
6.1 and 6.2 that use the quadratic Weyl integral or the Abel transform of
FractionalIntegralsAndAbelIntegralEquations.

## Conventions

- **Space and measure.** `E` is a finite-dimensional real inner product space of dimension `n`
  with Lebesgue measure. A direction is a unit vector `θ`; the hyperplane `{⟨x, θ⟩ = p}` is
  `p θ + θ^⊥`, and `θ^⊥ = (ℝ ∙ θ)ᗮ` carries its own Lebesgue measure. `S^{n−1}` carries the
  unnormalized surface measure `(volume : Measure E).toSphere`, of mass
  `|S^{n−1}| = 2π^{n/2}/Γ(n/2)`. Natterer's backprojection uses the same measure. Rubin's
  `d_*θ` ((4.2.2), p. 132) and Helgason's measure for the dual transform ((17), p. 9) are
  probability measures, so their backprojections are ours divided by `|S^{n−1}|`, and the
  constants below are converted. Helgason's `dω` in the Plancherel formula (Theorem 4.1, p. 21)
  is the surface measure, so 5.1 matches his constant without conversion.
- **Directions.** `radonTransform` is used only at unit `θ`; Natterer's extension to non-unit
  directions ((1.4), p. 12) is not used.
- **Data.** Functions take values in a complete complex normed space `F`, so that Bochner
  integrals are not the junk value `0` of an incomplete space; derivative and inversion
  statements are for `𝓢(E, ℂ)`. `radonTransform f θ p` is the Bochner integral over the slice,
  hence the junk value `0` where the slice is not integrable; divergence is stated with
  `radonTransformENNReal`, the `∫⁻` of a function with values in `[0, ∞]`.
- **Fourier transform.** Mathlib's `𝓕 f (ξ) = ∫ e^{−2πi⟨x, ξ⟩} f(x) dx` and its inverse `𝓕⁻`.
  Helgason uses the angular frequency, `f̂ (ω) = ∫ e^{−i⟨x, ω⟩} f(x) dx` ((4), p. 4), which
  agrees with ours at `ω = 2π ξ`. Natterer's transform carries the extra factor `(2π)^{−n/2}`
  (Theorem II.1.1, p. 11); his inversion formulas are operator identities, unaffected by it.
- **Riesz derivatives.** `I^γ f = 𝓕⁻ ((2π|ξ|)^{−γ} 𝓕 f)` is Tau Ceti's
  `SchwartzMap.rieszDeriv f (−γ)`, which converges for `γ < n`; it is Natterer's `I^γ` (p. 18)
  and Helgason's `(−L)^{−γ/2}`. On the line the filter `Λ^β g = 𝓕⁻ ((2π|σ|)^β 𝓕 g)` is
  `radonFilter β g`, so that `Λ² = −d²/dp²`. Riesz potentials of measures, with their kernels
  `|x|^{α−n}`, belong to RieszPotentialTheory, whose constant `A(n, α)` enters at 3.2.
- **Hilbert transform.** `H g (p) = π⁻¹ p.v. ∫ g(q)/(p − q) dq`, the local copy of the
  principal-value transform of HilbertTransformOnTheLine §1.1; its symbol is `−i sign σ`.
- **Powers and the Gamma function.** Real powers of nonnegative reals are Mathlib's real power,
  with `0^0 = 1`; this is why the ball formula of 6.3 assumes `n > 1` or `|p| < a`. Complex
  powers of positive reals are Mathlib's principal complex power.
- **Radial derivative.** `D = (2r)⁻¹ d/dr`, as in Rubin (4.3.12), p. 136, and in
  FractionalIntegralsAndAbelIntegralEquations §6.1.
- **Names.** The Lean-named definitions are `radonTransform`, `radonTransformENNReal`,
  `backprojection`, `radonFilter`, `xrayTransform`, `xrayBackprojection` and `funkTransform`.
  `hilbertTruncated`, `HasHilbertTransformAt` and `hilbertTransform` in `Suggested.lean` are
  verbatim local copies of the definitions of HilbertTransformOnTheLine §1.1.
- **Namespace.** Implementations live in the TauCeti namespace; `Suggested.lean` states the
  prototypes in `TauCetiRoadmap.RadonTransform`.

## Layer 1: the Radon transform

### 1.1 Definition and slicing

Sources: Helgason Ch. I, §1, p. 2; Natterer §II.1, p. 9, and the `L¹` extension, p. 17; Rubin
(4.1.7), p. 123, and Proposition 4.1 with (4.1.20), p. 126.

**Definitions** (`radonTransform`, `radonTransformENNReal`). `R f (θ, p) = ∫_{θ^⊥} f(p θ + y) dy`
and its `[0, ∞]`-valued form.

**Slicing in `[0, ∞]`** (`lintegral_radonTransformENNReal`). For measurable `f ≥ 0` and unit `θ`,
`∫⁻ R f (θ, p) dp = ∫⁻ f`.

**Slicing of integrable functions** (`integrable_radonTransform`). For integrable `f` and unit
`θ`: almost every slice is integrable, `R f (θ, ·)` is integrable, `∫ R f (θ, p) dp = ∫ f`, and
`∫ |R f (θ, p)| dp ≤ ∫ |f|`.

**Evenness** (`radonTransform_neg`). `R f (−θ, −p) = R f (θ, p)` for all `f`, `θ` and `p`; the
pairs `(θ, p)` and `(−θ, −p)` describe the same hyperplane (Natterer p. 9).

Route: Tau Ceti's continuous linear equivalence orthogonalLineEquiv `θ^⊥ × ℝ ≃ E`,
`(y, p) ↦ y + p θ` (`TauCeti/Analysis/InnerProductSpace/LinearIsometry.lean`), is measure
preserving by measurePreserving_orthogonalLineEquiv, and lintegral_eq_lintegral_lintegral_line
slices `∫⁻` along the lines `ℝ θ` (both in
`TauCeti/MeasureTheory/Measure/Lebesgue/OrthogonalSlices.lean`); Tonelli–Fubini on
`θ^⊥ × ℝ` concludes. Evenness is the equality of the submodules `(ℝ ∙ θ)ᗮ` and `(ℝ ∙ −θ)ᗮ`.

**Checks.**

- The unit ball in `ℝ³` at `p = 1/2`: the slice is a disc of radius `√3/2` and area
  `3π/4 = 2.3561944902…`, the value of 6.3.
- In dimension one `θ^⊥ = {0}`, so `R f (±1, p) = f(±p)`.
- In `ℝ²`, `∫⁻ R 1_{B(0,1)} (θ, p) dp = ∫_{−1}^1 2 (1 − p²)^{1/2} dp = π`, the area of the
  unit disc.
- *Negative control (junk value).* `f = (1 + |x|²)^{−1/2}` on `ℝ³` has
  `radonTransformENNReal = 2π ∫_{|p|}^∞ (1 + r²)^{−1/2} r dr = ∞` on every hyperplane, while the
  Bochner `radonTransform` is the junk value `0`.

*Needs:* Tau Ceti `TauCeti/MeasureTheory/Measure/Lebesgue/OrthogonalSlices.lean` and
`TauCeti/Analysis/InnerProductSpace/LinearIsometry.lean`; Mathlib Fubini–Tonelli.

### 1.2 Symmetries and the pairing

Sources: Helgason Ch. I, (1), p. 3; Rubin Remark 4.3 and Proposition 4.4, (4.1.22)–(4.1.23),
p. 127, and (4.1.9), p. 123; Natterer (1.6)–(1.7), p. 13.

**Translation** (`radonTransform_comp_add`). For unit `θ`,
`R [f(· + t)] (θ, p) = R f (θ, p + ⟨t, θ⟩)`.

- Target in prose: the pairing. For unit `θ` and `g : ℝ → ℂ` with `x ↦ g(⟨x, θ⟩) f(x)`
  integrable, `∫ g(p) R f (θ, p) dp = ∫ g(⟨x, θ⟩) f(x) dx`.
- Target in prose: rotation, `R [f ∘ A] (θ, p) = R f (A θ, p)` for every linear isometry `A`
  and every `θ`; `A` maps `θ^⊥` onto `(A θ)^⊥` preserving measure.

Route: translation splits `t = ⟨t, θ⟩ θ + (t − ⟨t, θ⟩ θ)` and translates in `θ^⊥`. The pairing
is slicing (1.1) applied to `x ↦ g(⟨x, θ⟩) f(x)`, whose transform is `g(p) R f (θ, p)` because
`⟨p θ + y, θ⟩ = p` on the slice.

**Checks.**

- Translation of the Gaussian `e^{−π|x|²}` by `t = (1, 0, 0)` on `ℝ³`, `θ = e₁`, `p = 0`: the
  left side is `∫ e^{−π(1 + |y|²)} dy = e^{−π}`, the right side `R f (e₁, 1) = e^{−π}`.
- Pairing with `g = 1` is the slicing identity of 1.1.
- *Negative control.* Translation with `p − ⟨t, θ⟩` gives `e^{−π}` at `p = 0` too, but at
  `p = 1` it gives `e^{0} = 1` instead of `R f (e₁, 2) = e^{−4π}`.

*Needs:* 1.1.

### 1.3 Derivatives and the necessary range conditions

Sources: Helgason Ch. I, (2) and Lemma 2.1, p. 3, Lemma 2.3, p. 4, and Theorem 2.4, p. 5; Rubin
Proposition 4.6, (4.1.25)–(4.1.27), pp. 128–129, (4.1.11), p. 123, and Theorem 4.47, p. 153;
Natterer Theorem II.4.1, p. 36.

**Laplacian** (`radonTransform_laplacian`). For Schwartz `f` and unit `θ`,
`R (Δ f) (θ, p) = ∂_p² R f (θ, p)`.

**Derivative rules for `C²` data** (`radonTransform_fderiv_laplacian_of_contDiff`). Let `f` be
`C²` with derivatives of order at most `2` bounded by `C (1 + |x|)^{−N}` for some `N > n − 1`.
Then for every unit `θ`, every `v` and every `p`, `R (∂_v f) (θ, p) = ⟨v, θ⟩ ∂_p R f (θ, p)` and
`R (Δ f) (θ, p) = ∂_p² R f (θ, p)` (Helgason (2), p. 3; Rubin (4.1.25), p. 128, for the first
derivatives). The hypotheses hold for Schwartz `f` and for `f ∈ C_c²`.

**Schwartz in the height** (`exists_schwartzMap_eq_radonTransform`). For Schwartz `f` and unit
`θ`, `R f (θ, ·)` is a Schwartz function on the line.

**Moment conditions** (`exists_multilinear_integral_pow_mul_radonTransform`). For Schwartz `f`
and `k ≥ 0` there is a continuous `k`-linear form `M` with `∫ p^k R f (θ, p) dp = M(θ, …, θ)`
for every unit `θ`.

- Target in prose: joint smoothness, `(θ, p) ↦ R f (θ, p)` extends smoothly to a neighbourhood of
  `S^{n−1} × ℝ`, with every derivative rapidly decreasing in `p` uniformly in `θ` (Helgason
  Theorem 2.4, p. 5, the necessity half; Rubin Theorem 4.47, p. 153).

Route: the Laplacian rule from the first-derivative rule: for `v ⊥ θ`, `∂_v f` integrates to `0`
over each hyperplane, and for `v = θ` differentiation under the integral sign; on the slices
`1 + |p θ + y| ≥ 1 + |y|`, and `(1 + |y|)^{−N}` is integrable on `θ^⊥` for `N > n − 1`, which
dominates uniformly in `p`. Rapid decay from
`|p|^k |R f (θ, p)| ≤ ∫ |⟨x, θ⟩|^k |f(x)| dx` and the same bound for derivatives; or from the
slice theorem (2.1), since `σ ↦ 𝓕 f (σ θ)` is Schwartz. The moments are the pairing (1.2) with
`g(p) = p^k`, and `∫ ⟨x, θ⟩^k f(x) dx` is the `k`-linear form `(v₁, …, v_k) ↦ ∫ ∏ ⟨x, vᵢ⟩ f(x) dx`
on the diagonal.

**Checks.**

- `f = e^{−π|x|²}`: `R f = e^{−π p²}` (6.3), and `∂_p² e^{−πp²} = (4π²p² − 2π) e^{−πp²}` equals
  `R (Δ f)`, since `Δ f = (4π²|x|² − 2πn) f` and `R(|x|² f)(θ, p) = (p² + (n − 1)/(2π)) e^{−πp²}`.
- Moments of the Gaussian: `k = 0` gives `1`, `k = 2` gives `1/(2π)` for every `θ`, the form
  `(v, w) ↦ ⟨v, w⟩/(2π)`.
- `C²` data that are not Schwartz: `f = (1 − |x|²)_+³` on `ℝ³`, whose third radial derivative jumps
  at `|x| = 1`, has `R f = (π/4)(1 − p²)_+⁴`; at `p = 1/2`, quadrature of `Δ f` over the slice and
  `∂_p² R f` are both `2.6507188015…`, and `R (∂_θ f) = ∂_p R f = −1.3253594007…`.
- *Negative control.* For `n ≥ 2`, a function on `S^{n−1} × ℝ` that is even and Schwartz but fails
  the moment condition at `k = 1`: `g(θ, p) = θ₁³ p e^{−πp²}` has `∫ p g dp = θ₁³/(2π)`, which is
  not the restriction of a linear form on `S^{n−1}`, so `g` is not a Radon transform.

*Needs:* 1.1, 1.2; Mathlib `hasDerivAt_integral_of_dominated_loc_of_deriv_le`,
`ContinuousMultilinearMap`.

## Layer 2: the Fourier slice theorem and injectivity

### 2.1 Projection-slice, line inversion and convolution

Sources: Natterer Theorem II.1.1, p. 11, and Theorem II.1.2, p. 13; Helgason Ch. I, (4)–(5),
p. 4; Rubin Proposition 4.5, p. 128, Theorem 4.39 and Corollary 4.40, p. 151.

**Projection-slice theorem** (`fourier_radonTransform`). For integrable `f`, unit `θ` and every
`σ`, `𝓕 [R f (θ, ·)] (σ) = 𝓕 f (σ θ)`.

**Convolution** (`radonTransform_convolution`). For integrable `f, g : E → ℂ` and unit `θ`,
`R (f ∗ g) (θ, ·) = R f (θ, ·) ∗ R g (θ, ·)` almost everywhere.

- Target in prose: inversion along a line. If moreover `σ ↦ 𝓕 f (σ θ)` is integrable, then
  `R f (θ, ·) = 𝓕⁻ [σ ↦ 𝓕 f (σ θ)]` almost everywhere (Rubin Corollary 4.40, p. 151).

Route: the pairing (1.2) with `g(p) = e^{−2πipσ}`. Line inversion is the slice theorem composed with
Tau Ceti's `L¹` inversion in `TauCeti/Analysis/Fourier/L1Inversion.lean` on the line. Convolution:
slicing and Fubini, as in Natterer p. 13.

**Checks.**

- The unit disc: `R 1_{B} (θ, p) = 2 (1 − p²)^{1/2}` and both sides at `σ = 0.3` equal
  `J₁(0.6π)/0.3 = 1.9382426559…`.
- `f = e^{−π|x|²}`: `𝓕 [e^{−πp²}] = e^{−πσ²} = 𝓕 f (σ θ)`.
- *Negative control (angular frequency).* The kernel `e^{−ipσ}` gives `3.1063820240…` at
  `σ = 0.3` for the disc, which is `𝓕 f (σ θ/(2π))`, not `𝓕 f (σ θ)`.

*Needs:* 1.1, 1.2; Tau Ceti `TauCeti/Analysis/Fourier/L1Inversion.lean`; Mathlib
`convolution`.

### 2.2 Injectivity

Sources: Helgason Ch. I, Corollary 2.12, p. 15, and Remark 3.3, p. 17; Natterer Theorem II.3.4,
p. 33.

**Injectivity on `L¹`** (`ae_eq_zero_of_radonTransform`). On a nontrivial space, an integrable
`f` with `R f (θ, p) = 0` for almost every `θ` and almost every `p` vanishes almost everywhere.

**Local injectivity** (`ae_eq_zero_of_radonTransform_eq_zero_on_open`). On a nontrivial space,
an integrable `f` with compact support and `R f (θ, ·) = 0` for all `θ` in a nonempty open subset
`U` of the sphere vanishes almost everywhere.

Route: by 2.1, `𝓕 f (σ θ) = 0` for almost every `θ` and every `σ`; `𝓕 f` is continuous, so it
vanishes on the closure of a dense set of rays, everywhere, and Tau Ceti's `L¹` uniqueness
theorem in `TauCeti/Analysis/Fourier/IntegrableUniqueness.lean` gives `f = 0`. Local injectivity
(Helgason Corollary 2.12 for continuous `f`; Natterer Theorem II.3.4): `𝓕 f` vanishes on the
open cone over `U`. Transport `f` to `EuclideanSpace ℝ (Fin n)` by a linear isometry, which
commutes with `𝓕`. For values in `F`, pass to `ℓ ∘ f` for every continuous linear functional
`ℓ`, so that the data are `ℂ`-valued as in FourierTransformPositivityInversionAndClassicalPairs
§3.3. That section extends `𝓕 (ℓ ∘ f)` to an entire function `U` on `ℂⁿ`. For a point `ξ₀` of
the cone and any `v`, the restriction `t ↦ U(ξ₀ + t v)` vanishes near `t = 0`, so it vanishes
on `ℂ` by `AnalyticOnNhd.eqOn_zero_of_preconnected_of_eventuallyEq_zero`; hence `𝓕 (ℓ ∘ f) = 0`,
and the `L¹` uniqueness theorem gives `ℓ ∘ f = 0` almost everywhere.

**Checks.**

- In dimension one, `R f (±1, p) = f(±p)`, so injectivity is the statement `f = 0`.
- *Negative control (integrability).* Zalcman's smooth function on `ℝ²` with `f = O(|x|^{−2})`,
  vanishing integrals over all lines and `f ≠ 0` (Helgason Remark 3.3, p. 17), is not
  integrable.
- *Negative control (compact support).* A Schwartz `f` whose Fourier transform is a bump
  supported in a small ball around `ξ₀ ≠ 0` with `±ξ₀/|ξ₀| ∉ closure U` has
  `R f (θ, ·) = 0` for `θ ∈ U` by 2.1, and `f ≠ 0`.
- *Negative control (dimension).* On the zero space the sphere is empty, so the hypothesis of
  injectivity holds for `f = 1`.

*Needs:* 2.1; FourierTransformPositivityInversionAndClassicalPairs §3.3; Tau Ceti
`TauCeti/Analysis/Fourier/IntegrableUniqueness.lean`; Mathlib
`AnalyticOnNhd.eqOn_zero_of_preconnected_of_eventuallyEq_zero`.

## Layer 3: backprojection

### 3.1 Definition and duality

Sources: Natterer (1.6)–(1.7), p. 13; Rubin §4.2, (4.2.2), p. 132, and Lemma 4.13, (4.2.3),
p. 133; Helgason Ch. I, p. 3.

**Definition** (`backprojection`). `R^# g (x) = ∫_{S^{n−1}} g(θ, ⟨x, θ⟩) dθ` with the
unnormalized surface measure.

**Duality** (`integral_integral_radonTransform_eq_integral_backprojection`). If
`(θ, x) ↦ f(x) g(θ, ⟨x, θ⟩)` is integrable on `S^{n−1} × E`, then
`∫_{S^{n−1}} ∫ R f (θ, p) g(θ, p) dp dθ = ∫ f(x) R^# g (x) dx`.

Route: Fubini on `S^{n−1} × E` and the pairing (1.2) for each `θ`.

**Checks.**

- `g = 1`: `R^# 1 = |S^{n−1}|`, which is `4π` for `n = 3`.
- Duality at `g = 1` reads `|S^{n−1}| ∫ f = ∫_{S^{n−1}} ∫ R f dp dθ`.
- `g(θ, p) = e^{−πp²}` on `ℝ³` at `|x| = 1/2`:
  `R^# g = 2π ∫_{−1}^1 e^{−πt²/4} dt = 9.9262841507…`, which is `R^# R` of the Gaussian (3.2),
  since `R [e^{−π|·|²}] = e^{−πp²}`.
- *Negative control (normalization).* With the probability measure (Helgason, Rubin),
  `R^# 1 = 1`, and the value of 3.2 below becomes `9.9262841507…/(4π) = 0.7899085946…`.

*Needs:* 1.2; Mathlib `MeasureTheory.integral_prod`.

### 3.2 `R^# R` and Riesz potentials

Sources: Natterer Theorem II.1.5, p. 15; Rubin Proposition 4.37, p. 149; Helgason Ch. I, (17),
p. 9.

**`R^# R` on `L¹`** (`backprojection_radonTransform`). For `n ≥ 2` and integrable `f`,
`R^# R f (x) = |S^{n−2}| ∫ |x − y|^{−1} f(y) dy` for almost every `x`, with
`|S^{n−2}| = 2π^{(n−1)/2}/Γ((n−1)/2)`.

- Target in prose: the Fourier form. For Schwartz `f` on a nontrivial space,
  `R^# R f = 2 (2π)^{n−1} I^{n−1} f` (Natterer Theorem II.2.1 at `α = n − 1`).
- Target in prose: Riesz derivatives of negative order as potentials. For Schwartz `f` and
  `0 < γ < n`, `I^γ f (x) = (2π)^{−γ} A(n, γ) ∫ |x − y|^{γ−n} f(y) dy`, with
  `A(n, γ) = π^{γ−n/2} Γ((n − γ)/2)/Γ(γ/2)`.
- Target in prose: the `Lᵖ` form of the first item for `1 ≤ p < n/(n − 1)` (Rubin
  Proposition 4.37).
- Target in prose: Natterer's convolution identity `(R^# g) ∗ f = R^# (g ∗ R f)`, the
  convolution in `p` (Theorem II.1.3, p. 14), for `f` Schwartz and `g` continuous and bounded
  with `g(θ, ·)` integrable uniformly in `θ`.

Route: `R^# R f (x) = ∫_{S^{n−1}} ∫_{θ^⊥} f(x + y) dy dθ`; polar coordinates in each `θ^⊥` and
the exchange of the two spheres give the kernel `|S^{n−2}| |y|^{−1}`; the integral converges
absolutely for almost every `x` because `|y|^{−1}` is locally integrable for `n ≥ 2` and bounded
at infinity. The Fourier form: by 2.1 and line inversion (2.1),
`R^# R f (x) = ∫_{S^{n−1}} ∫ 𝓕 f (σ θ) e^{2πiσ⟨x, θ⟩} dσ dθ`, which is
`2 ∫ |ξ|^{1−n} 𝓕 f (ξ) e^{2πi⟨x, ξ⟩} dξ` in polar coordinates (Tau Ceti
`TauCeti/MeasureTheory/Constructions/HaarToSphere.lean`). Potentials:
`I^γ f (x) = (2π)^{−γ} ∫ |ξ|^{−γ} 𝓕 [f(x + ·)] (ξ) dξ`, and RieszPotentialTheory §1.2 (the
Fourier transform of `|x|^{α−n}` against a Schwartz function, at `α = γ`), stated on
`EuclideanSpace ℝ (Fin n)`, applies after transport to `E` by a linear isometry.

**Checks.**

- `f = e^{−π|x|²}` on `ℝ³` at `|x| = 1/2`: the three forms `R^# R f`, `2π ∫ |x − y|^{−1} f` and
  `2 (2π)² I² f` all equal `9.9262841507…`.
- At `n = 3`, `γ = 2`: `A(3, 2) = π`, and the Fourier and potential forms give
  `2 (2π)² (2π)^{−2} π = 2π = |S¹|`, the constant of the headline.
- `I^γ` of the same Gaussian at `|x| = 1/2`: `0.1940434056…` (`γ = 1`), `0.1442409203…`
  (`γ = 3/2`), `0.1257178574…` (`γ = 2`), from both sides of the potential form.
- *Negative control (constant).* `|S^{n−1}|` in place of `|S^{n−2}|` gives `19.8525683013…`.
- *Negative control (normalization).* Dropping `(2π)^{−γ}` in the potential form gives
  `1.2192106749…` at `γ = 1`.

*Needs:* 2.1, 3.1; [RieszPotentialTheory](../RieszPotentialTheory/README.md) §1.2; Tau Ceti
`SchwartzMap.rieszDeriv`, `SchwartzMap.integrable_rieszDeriv_symbol_smul_fourier` and
`TauCeti/MeasureTheory/Constructions/HaarToSphere.lean`; Mathlib
`MeasureTheory.integral_fun_norm_addHaar`.

## Layer 4: inversion

### 4.1 The Riesz-potential form and filtered backprojection

Sources: Natterer Theorem II.2.1, (2.1), p. 18; Helgason Ch. I, Theorem 3.1, p. 15.

**Definition** (`radonFilter`). `Λ^β g = 𝓕⁻ ((2π|σ|)^β 𝓕 g)` on the line.

**Riesz-potential form** (`backprojection_radonFilter_radonTransform`). For Schwartz `f` on a
nontrivial space and `γ < n`, `R^# Λ^{n−1−γ} R f = 2 (2π)^{n−1} I^γ f`.

**Filtered backprojection** (`eq_backprojection_radonFilter_radonTransform`). For Schwartz `f`
on a nontrivial space, `f = ½ (2π)^{1−n} R^# Λ^{n−1} R f`.

Route: as for the Fourier form of 3.2, with the extra factor `(2π|σ|)^{n−1−γ}`; for `γ < n`
the integrand `|ξ|^{−γ} 𝓕 f (ξ)` is integrable. Filtered backprojection is `γ = 0` with Tau
Ceti's `SchwartzMap.rieszDeriv_zero` and Mathlib's Schwartz Fourier inversion. Natterer's form
`f = ½ (2π)^{1−n} I^{−γ} R^# I^{γ−n+1} R f` follows by applying `I^{−γ}`.

**Checks.**

- For Schwartz `g` on the line, `radonFilter β g = g.rieszDeriv β`, because `|σ| = ‖σ‖`.
- `Λ⁰ g = g`.
- `Λ² g = −g″`.
- `Λ¹ e^{−πp²}` at `0` is `∫ 2π|σ| e^{−πσ²} dσ = 2`.
- Filtered backprojection for `f = e^{−π|x|²}` on `ℝ²` at `|x| = 0.4` returns
  `e^{−0.16π} = 0.6049225628…`.
- *Negative control (normalization).* The multiplier `|σ|^β` without `2π` gives
  `Λ¹ e^{−πp²}(0) = 1/π`, not `2`.

*Needs:* 2.1, 3.1, 3.2; Tau Ceti `SchwartzMap.rieszDeriv`,
`SchwartzMap.integrable_rieszDeriv_symbol_smul_fourier` and `SchwartzMap.rieszDeriv_zero`; Mathlib
`Continuous.fourierInv_fourier_eq`.

### 4.2 Odd dimension: the local formulas

Sources: Helgason Ch. I, Theorem 3.1, p. 15, and Theorem 3.6, p. 18; Natterer (2.4), p. 20, and
p. 21.

**Derivative form** (`eq_backprojection_iteratedDeriv_radonTransform`). For odd `n` and
Schwartz `f`,
`f(x) = ½ (2π)^{1−n} (−1)^{(n−1)/2} ∫_{S^{n−1}} ∂_p^{n−1} R f (θ, ⟨x, θ⟩) dθ`.

**Laplacian form** (`eq_laplacian_backprojection_radonTransform`). For odd `n` and Schwartz `f`,
`f = ½ (2π)^{1−n} (−Δ)^{(n−1)/2} R^# R f`.

- Target in prose: locality. For odd `n`, `f(x)` depends only on the values of `R f` on the
  hyperplanes through a neighbourhood of `x`, in the sense that two Schwartz functions whose
  transforms agree there agree at `x` (Natterer p. 21).
- Target in prose: the Laplacian of an inverse Fourier integral. If `h` and `|ξ|^{2k} h` are
  integrable on `E`, then `𝓕⁻ h` is `C^{2k}` and `(−Δ)^k 𝓕⁻ h = 𝓕⁻ ((2π|ξ|)^{2k} h)`.

Route: for odd `n`, `(2π|σ|)^{n−1} = (2πσ)^{n−1}` is the symbol of `(−1)^{(n−1)/2} ∂_p^{n−1}`,
so 4.1 gives the derivative form. The Laplacian of an inverse Fourier integral is
differentiation under the integral sign (Mathlib `hasFDerivAt_integral_of_dominated_of_fderiv_le`),
iterated `2k` times, each step dominated by `(1 + |ξ|^{2k}) |h(ξ)|`. The Laplacian form:
`R^# R f = 2 (2π)^{n−1} 𝓕⁻ ((2π|ξ|)^{1−n} 𝓕 f)` (3.2), and with `h = (2π|ξ|)^{1−n} 𝓕 f`,
`k = (n − 1)/2`, the previous target gives `(−Δ)^k R^# R f = 2 (2π)^{n−1} 𝓕⁻ 𝓕 f`, which is
`2 (2π)^{n−1} f` by Fourier inversion. Helgason's constant
`(4π)^{(n−1)/2} Γ(n/2)/Γ(1/2)` is `2 (2π)^{n−1}/|S^{n−1}|`. Locality: the derivative form reads
only `∂_p^{n−1} R f (θ, ⟨x, θ⟩)`.

**Checks.**

- `f = e^{−π|x|²}` on `ℝ³` at `|x| = 1/2`: both forms return `e^{−π/4} = 0.4559381278…`
  (the Laplacian form with `R^# R f (x) = 2π ∫_{−1}^1 e^{−π|x|²t²} dt`).
- Helgason's constant: `2 (2π)^{n−1}/|S^{n−1}| = 2π` for `n = 3` and `118.4352528131…` for
  `n = 5`, equal to `(4π)^{(n−1)/2} Γ(n/2)/Γ(1/2)`.
- *Negative control (sign).* Without `(−1)^{(n−1)/2}` the derivative form returns
  `−0.4559381278…`.

*Needs:* 3.2, 4.1; Mathlib's Laplacian `Δ` on functions and
`hasFDerivAt_integral_of_dominated_of_fderiv_le`.

### 4.3 Even dimension

Sources: Natterer (2.5), p. 20, and (2.7), p. 21; Helgason Ch. I, Theorem 3.6 and Lemma 3.7,
pp. 18–19.

**Hilbert-transform form** (`eq_backprojection_hilbertTransform_iteratedDeriv_radonTransform`).
For even `n ≥ 2` and Schwartz `f`,
`f(x) = ½ (2π)^{1−n} (−1)^{(n−2)/2} ∫_{S^{n−1}} H ∂_p^{n−1} R f (θ, ⟨x, θ⟩) dθ`, with `H` acting
in `p`.

- Target in prose: Radon's formula in the plane,
  `f(x) = (4π²)^{−1} ∫_{S¹} p.v. ∫ ∂_q R f (θ, q)/(⟨x, θ⟩ − q) dq dθ`, the case `n = 2`
  (Natterer (2.7), p. 21, at `n = 2`, where `(−1)^{n/2+1} (2π)^{−n} = (4π²)^{−1}`).

Route: for even `n`, `(2π|σ|)^{n−1} = (−1)^{(n−2)/2} (−i sign σ)(2πiσ)^{n−1}`. The Hilbert
transform of the Schwartz function `g = ∂_p^{n−1} R f (θ, ·)` exists at every point and equals
the odd-difference integral `π⁻¹ ∫_0^∞ (g(p − t) − g(p + t))/t dt` (HilbertTransformOnTheLine
§1.1), which is continuous in `p` by dominated convergence (bound `2 sup|g′|` on `t ≤ 1` and,
for `p` in a bounded set, `2C (1 + t)^{−2}/t` on `t ≥ 1`, since `|g(p ∓ t)| ≤ C (1 + t)^{−2}` for
Schwartz `g`). It equals `𝓕⁻ (−i sign σ 𝓕 g)` almost everywhere
(HilbertTransformOnTheLine §1.4, whose symbol comes from
[HilbertTransformAndLittlewoodPaleyTheory](../HilbertTransformAndLittlewoodPaleyTheory/README.md)
§2.2), hence everywhere, the right side being continuous as well; 4.1 at `γ = 0` concludes.

**Checks.**

- Radon's formula for `f = e^{−π|x|²}` at `|x| = 0.3` returns `e^{−0.09π} = 0.7537132120…`.
- At `n = 2` the constant is `½ (2π)^{−1} = 1/(4π)`, and `H` contributes `π⁻¹`, giving Radon's
  `(4π²)^{−1}`.
- *Negative control (kernel sign).* The kernel `1/(q − ⟨x, θ⟩)` (lean-DLMF's convention for `H`)
  returns `−0.7537132120…`.

*Needs:* 4.1; HilbertTransformOnTheLine §§1.1, 1.4;
[HilbertTransformAndLittlewoodPaleyTheory](../HilbertTransformAndLittlewoodPaleyTheory/README.md)
§2.2.

## Layer 5: the Plancherel formula

### 5.1 Plancherel

Sources: Helgason Ch. I, Theorem 4.1, p. 21.

**Plancherel** (`integral_norm_sq_eq_integral_norm_sq_radonFilter`). For Schwartz `f` on a
nontrivial space,
`∫ |f|² = ½ (2π)^{1−n} ∫_{S^{n−1}} ∫ |Λ^{(n−1)/2} R f (θ, p)|² dp dθ`.

- Target in prose: the isometry. `f ↦ Λ^{(n−1)/2} R f` extends from Schwartz space to an
  isometry of `L²(E)` onto the even functions in `L²(S^{n−1} × ℝ, ½ (2π)^{1−n} dθ dp)` (Helgason
  Theorem 4.1).

Route: Plancherel on the line in `p` for each `θ`, the slice theorem 2.1, and polar coordinates:
`½ ∫_{S^{n−1}} ∫ |σ|^{n−1} |𝓕 f (σ θ)|² dσ dθ = ∫ |𝓕 f|²`. Ontoness for the isometry: an even
`g` orthogonal to the range has `𝓕_p g (θ, σ)` orthogonal to every `𝓕 f (σ θ)`, hence `0`.

**Checks.**

- `f = e^{−π|x|²}` on `ℝ²`: both sides are `½`.
- In dimension one, `Λ⁰ = 1` and the right side is `½ (|f|₂² + |f|₂²)`.
- *Negative control.* Without the factor `½` (the double cover of the hyperplanes by
  `S^{n−1} × ℝ`) the right side is `1` for the Gaussian.

*Needs:* 2.1, 4.1; Mathlib's Plancherel theorem on the line.

## Layer 6: radial functions and explicit transforms

### 6.1 The radial transform

Sources: Rubin Lemma 4.17, (4.3.3)–(4.3.7), p. 135.

**Radial formula** (`radonTransform_radial`). For `n ≥ 2`, every profile `f₀`, unit `θ` and
every `p`, `R [f₀(|·|)] (θ, p) = |S^{n−2}| ∫_{|p|}^∞ (r² − p²)^{(n−3)/2} r f₀(r) dr`, as totalized
integrals. For continuous radial `f` with compact support this is the radial formula that
[SemilinearWaveEquations](../SemilinearWaveEquations/README.md) §10.1 states as an ingredient.

**Divergence** (`radonTransformENNReal_radial_eq_top`). For `n ≥ 2` and measurable `f₀ ≥ 0`
with `∫_a^∞ f₀(r) r^{n−2} dr = ∞` for every `a > 0`, the `[0, ∞]`-valued transform of
`f₀(|·|)` is `∞` on every hyperplane.

- Target in prose: the Weyl form. Under the hypotheses of the radial formula,
  `R [f₀(|·|)] (θ, p) = π^{(n−1)/2} I^{(n−1)/2}_{−,2} f₀ (|p|)`, with the quadratic Weyl integral
  of FractionalIntegralsAndAbelIntegralEquations §6.1. At `n = 2` it is
  `R [f₀(|·|)] (θ, p) = A f₀ (|p|)` for the Abel transform `A` of
  FractionalIntegralsAndAbelIntegralEquations §7.1; the case `n = 2` is included here.

Route: polar coordinates in `θ^⊥` (Mathlib `MeasureTheory.integral_fun_norm_addHaar`) and
`r = (p² + s²)^{1/2}`. The Weyl form unfolds the quadratic Weyl integral of
FractionalIntegralsAndAbelIntegralEquations §6.1, whose integrand agrees with the radial one on
`r > |p|`, with `Γ(1/2) = √π` at `n = 2`. Divergence: for `r ≥ 2|p| + 1`,
`(r² − p²)^{(n−3)/2} r ≥ c r^{n−2}`.

**Checks.**

- `f₀ = e^{−r²}`, `n = 4`, `p = 0.6`: the radial formula, the Weyl form and the Gaussian of 6.3
  give `π^{3/2} e^{−0.36} = 3.8848906192…`.
- `n = 2`: `π^{1/2} I^{1/2}_{−,2}` is the Abel transform `2 ∫_{|p|}^∞ f₀(r) r (r² − p²)^{−1/2} dr`
  of FractionalIntegralsAndAbelIntegralEquations §7.1.
- `n = 3`: `R [f₀(|·|)] (θ, p) = 2π ∫_{|p|}^∞ f₀(r) r dr`; `|S¹| = 2π`.
- *Negative control (divergence for some `a` only).* `n = 3`, `f₀(r) = |r − 1|^{−1}` on `(0, 2)`
  and `0` beyond: `∫_{1/2}^∞ f₀(r) r dr = ∞`, yet `radonTransformENNReal` of `f₀(|·|)` at
  `(θ, 3)` is `0`. The last sentence of Rubin's Lemma 4.17 (p. 135) is false when read with
  (4.3.3) failing for some `a`: its proof cites Lemma 2.41 (p. 65), which assumes local
  integrability on `[a, ∞)` and concludes only for `t ≥ a`, and this `f₀` is not locally
  integrable at `1`. The hypothesis here holds for every `a > 0`.

*Needs:* 1.1; FractionalIntegralsAndAbelIntegralEquations §§6.1, 7.1; Mathlib
`MeasureTheory.integral_fun_norm_addHaar`.

### 6.2 Radial inversion and the radial support theorem

Sources: Rubin Theorem 4.20, (4.3.11)–(4.3.14), p. 136; Helgason Ch. I, Theorem 2.6 and its
proof, (18)–(20), pp. 10–11.

**Odd dimension** (`ae_iterate_radialDeriv_radonTransform_radial`). For odd `n ≥ 3`, `f₀` with
`r^{n−2} f₀(r)` integrable on `(a, ∞)` for every `a > 0`, and unit `θ`,
`(−D)^{(n−1)/2} F₀ = π^{(n−1)/2} f₀` almost everywhere on `(0, ∞)`, where
`F₀ = R [f₀(|·|)] (θ, ·)` and `D = (2r)⁻¹ d/dr` (Rubin (4.3.12)).

**Even dimension** (`ae_iterate_radialDeriv_integral_radonTransform_radial`). For even `n ≥ 2`,
integrable `f₀(|·|)` and unit `θ`,
`(−D)^{n/2} [∫_r^∞ F₀(s) (s² − r²)^{−1/2} s ds] = ½ π^{n/2} f₀(r)` for almost every `r > 0` (Rubin
(4.3.14)). At `n = 2` this is the Abel inversion of FractionalIntegralsAndAbelIntegralEquations
§7.2.

**Radial support theorem** (`ae_eq_zero_of_radonTransform_radial_eq_zero`). For `n ≥ 2`,
integrable `f₀(|·|)` and `A ≥ 0`: if `R [f₀(|·|)] (θ, p) = 0` for `|p| > A`, then `f₀ = 0` almost
everywhere on `(A, ∞)`.

Route: by the Weyl form (6.1), `F₀ = π^{(n−1)/2} I^{k}_{−,2} f₀` with `k = (n − 1)/2`. Odd `n`: for
`m ≥ 2`, `−D I^m_{−,2} f₀ = I^{m−1}_{−,2} f₀` at every `r > 0`, by differentiation under the
integral sign, dominated by `C r^{n−2} |f₀(r)|` on `(r₀/2, ∞)`; and `−D I^1_{−,2} f₀ = f₀` almost
everywhere by the Lebesgue differentiation theorem. Even `n`:
`∫_r^∞ F₀(s) (s² − r²)^{−1/2} s ds = (√π/2) I^{1/2}_{−,2} F₀ (r)`, and the semigroup law of the
quadratic Weyl integrals (FractionalIntegralsAndAbelIntegralEquations §6.1, absolutely convergent
because `f₀(|·|)` is integrable) gives `I^{1/2}_{−,2} I^{(n−1)/2}_{−,2} f₀ = I^{n/2}_{−,2} f₀`; then
`(−D)^{n/2}` with the integer order `n/2` as in the odd case returns `f₀`, and the constants give
`(√π/2) π^{(n−1)/2} = ½ π^{n/2}`. Support: both inversion formulas at `r > A` read `F₀` only on
`(r, ∞)`, where it vanishes; this is the radial step of Helgason's proof of Theorem 2.6.

**Checks.**

- `n = 3`, `f₀ = e^{−r²}`, `r = 0.7`: `F₀ = π e^{−t²}` and
  `−D F₀ (0.7) = π e^{−0.49} = 1.9246225794…`.
- `n = 5`: `F₀ = π² e^{−t²}` and `(−D)² F₀ (0.7) = π² e^{−0.49} = 6.0463801563…`.
- Even dimension, `f₀ = e^{−r²}`, `r = 0.7`: the formula returns `f₀(0.7) = 0.6126263942…` for
  `n = 2`, `4` and `6`.
- *Negative control (operator).* `D` in place of `−D` gives `−π e^{−0.49}` for `n = 3`.
- *Negative control (even sign).* `D^{n/2}` in place of `(−D)^{n/2}` gives `−0.6126263942…` for
  `n = 2` and `6`.
- *Negative control (radiality).* Helgason's function `(x + iy)^{−5}` on `ℝ²`, made smooth in a
  small disc around `0` (Remark 2.9, p. 14), is integrable, has vanishing integrals over all lines
  outside the unit circle and does not vanish outside the unit disc; it is not radial.

*Needs:* 6.1; FractionalIntegralsAndAbelIntegralEquations §§6.1, 7.2; Mathlib
`IntervalIntegrable.ae_hasDerivAt_integral`.

### 6.3 Explicit transforms

Sources: Deans §2.5, Examples 1–2, pp. 61–62, and §3.7, (7.5), p. 81; Rubin Examples 4.18–4.19,
(4.3.8) and (4.3.10), pp. 135–136.

**Gaussian** (`radonTransform_gaussian`). For `Re a > 0` and unit `θ`,
`R [e^{−a|x|²}] (θ, p) = (π/a)^{(n−1)/2} e^{−a p²}`, with the principal power.

**Truncated powers** (`radonTransform_rpow_sub_sq`). For `n ≥ 2`, `Re α > 0`, `a > 0` and unit
`θ`, `R [(a² − |x|²)_+^{α/2−1}] (θ, p) = λ_α (a² − p²)_+^{(α+n−1)/2−1}` for `|p| < a` and `0`
otherwise, with `λ_α = π^{(n−1)/2} Γ(α/2)/Γ((α + n − 1)/2)` (Rubin (4.3.10)).

**Poisson-type powers** (`radonTransform_add_sq_rpow`). For `n ≥ 2`, `Re α > 0`, `u ≥ 0`, unit
`θ` and `u > 0` or `p ≠ 0`, `R [(u + |x|²)^{−(α+n−1)/2}] (θ, p) = λ_α (u + p²)^{−α/2}` (Rubin
(4.3.8)).

**Planar Hermite functions** (`radonTransform_hermite`). With the probabilists' Hermite
polynomials `He_k` (Mathlib's `Polynomial.hermite`) on `ℝ²`,
`R [He_l(x₀) He_k(x₁) e^{−|x|²/2}] (θ, p) = √(2π) θ₀^l θ₁^k He_{l+k}(p) e^{−p²/2}`.

- Target in prose: the ball. For `a > 0`, unit `θ`, and `n > 1` or `|p| < a`,
  `R 1_{B(0,a)} (θ, p) = π^{(n−1)/2}/Γ((n + 1)/2) · (a² − p²)_+^{(n−1)/2}`.

Route: the Gaussian factorizes along `θ` and `θ^⊥`, with Mathlib's complex Gaussian integral.
The ball is the truncated power at `α = 2`, and for `n = 1` the slice at `|p| < a` is a point
inside the ball. Truncated and Poisson-type powers: the radial formula 6.1 and a Beta integral.
Hermite: Deans (7.5) is stated for the physicists' `H_k` with `e^{−x²−y²}`; the substitution
`x ↦ x/√2` and `He_k(x) = 2^{−k/2} H_k(x/√2)` give the form here. Deans proves it from the
generating function; alternatively, the slice theorem and `𝓕 [He_k e^{−x²/2}] ∝ (−i)^k He_k`
after scaling.

**Checks.**

- Gaussian, `n = 3`, `a = 1 + i`, `p = 0.7`: direct integration and the formula both give
  `0.3961902657… − 1.3019674765… i`.
- Ball, `n = 3`, `a = 1`, `p = 1/2`: `3π/4 = 2.3561944902…`; `n = 2`:
  `2 (1 − p²)^{1/2} = 1.7320508076…`.
- Truncated power, `n = 3`, `α = 1 + i/2`, `a = 1`, `p = 0.3`: both sides
  `4.7371662105… − 2.5098893023… i`.
- Poisson-type power, `n = 2`, `α = 3/2`, `u = 2`, `p = 0.4`: both sides `1.3449227339…`.
- Hermite, `l = 1`, `k = 2`, `θ = (cos 0.4, sin 0.4)`, `p = 1/2`: both sides `−0.4248415849…`.
- *Negative control (ball exponent).* The exponent `n/2` in the ball formula gives
  `2.0405242848…` at `n = 3`, `p = 1/2`.
- *Negative control (Gaussian power).* The power `(π/a)^{n/2}` gives
  `−0.1970513709… − 2.0187797015… i`.
- *Negative control (Hermite).* Exchanging `θ₀^l θ₁^k` for `θ₁^l θ₀^k` gives `−1.0048448415…`.
- *Negative control (ball hypothesis).* In dimension one at `|p| > a` the ball formula without
  its hypothesis gives `0^0 = 1` for a slice outside the ball.

*Needs:* 6.1; Mathlib `integral_gaussian_complex`,
`Polynomial.hermite`, `Complex.Gamma`.

## Layer 7: the X-ray and Funk transforms

### 7.1 The X-ray transform

Sources: Natterer §II.1, p. 9, Theorem II.1.1, p. 11, and Theorem II.1.5, p. 15.

**Definitions** (`xrayTransform`, `xrayBackprojection`). `P f (θ, y) = ∫ f(y + t θ) dt` for unit
`θ` and `y ⊥ θ`; `P^# g (x) = ∫_{S^{n−1}} g(θ, x − ⟨x, θ⟩ θ) dθ`.

**Slicing** (`integrable_xrayTransform`). For integrable `f` and unit `θ`, `P f (θ, ·)` is
integrable on `θ^⊥` with integral `∫ f`.

**Slice theorem** (`fourier_xrayTransform`). For integrable `f`, unit `θ` and `ξ ∈ θ^⊥`, the
Fourier transform on `θ^⊥` of `P f (θ, ·)` at `ξ` is `𝓕 f (ξ)`.

**`P^# P`** (`xrayBackprojection_xrayTransform`). For `n ≥ 2` and integrable `f`,
`P^# P f (x) = 2 ∫ |x − y|^{1−n} f(y) dy` for almost every `x`.

**The plane** (`xrayTransform_eq_radonTransform`). For `n = 2`, orthonormal `θ, θ′`, every `f` and
every `p`, `P f (θ, p θ′) = R f (θ′, p)`.

Route: the slicing equivalence of 1.1 (orthogonalLineEquiv with
measurePreserving_orthogonalLineEquiv) read with the line `ℝ θ` inside; the slice theorem is
Fubini; in the plane `(ℝ ∙ θ′)ᗮ = ℝ ∙ θ`. `P^# P f (x) = ∫_{S^{n−1}} ∫ f(x + t θ) dt dθ`,
which is twice the polar-coordinate integral of `|y|^{1−n} f(x + y)`.

**Checks.**

- `f = e^{−π|x|²}` on `ℝ³`: `P f (θ, y) = e^{−π|y|²}`, and at `|x| = 1/2` both sides of `P^# P`
  equal `7.6605265990…`.
- `P^# 1 = |S^{n−1}|`.
- The plane: `f(x) = (1 + x₁) e^{−π|x|²}` on `ℝ²`, `θ = (cos 0.4, sin 0.4)`,
  `θ′ = (−sin 0.4, cos 0.4)`, `p = 0.3`: both sides are `0.6656602871…`; exchanging `θ` and `θ′` on
  one side gives `0.9619779640…`.
- *Negative control (constant).* The factor `1` in place of `2` gives `3.8302632995…`.
- *Negative control (projection).* Evaluating `g` at `x` instead of its projection on `θ^⊥`
  gives `4π e^{−π/4} = 5.7294874907…` for `g(θ, y) = e^{−π|y|²}`.

*Needs:* 1.1, 2.1; Mathlib `MeasureTheory.integral_fun_norm_addHaar`.

### 7.2 The Funk transform

Sources: Rubin §6.1, (6.1.1), p. 279, Theorem 6.1, (6.1.3), p. 280, and Lemma 6.7, p. 284;
Helgason Ch. II, §4A, p. 63.

**Definition** (`funkTransform`). `F f (θ)` is the mean of `f` over the great sphere
`S^{n−1} ∩ θ^⊥`.

**Eigenvalues** (`funkTransform_harmonic`). For `n ≥ 2` and a harmonic homogeneous polynomial
`Y` of degree `m` on `ℝⁿ` (Tau Ceti's `MvPolynomial.harmonicSubmodule`), `F Y = f_m Y` on the
sphere, with `f_m = (−1)^{m/2} Γ((n − 1)/2) Γ((m + 1)/2)/(√π Γ((m + n − 1)/2))` for even `m` and
`f_m = 0` for odd `m`.

**Symmetry** (`integral_funkTransform_mul`). For `n ≥ 2` and continuous `f, g`,
`∫_{S^{n−1}} (F f) g = ∫_{S^{n−1}} f (F g)`.

**Funk's theorem** (`eq_zero_of_funkTransform_eq_zero`). For `n ≥ 2`, a continuous even `f`
whose Funk transform vanishes at every unit vector vanishes on the sphere.

- Target in prose: `F` has norm `1` on `Lᵖ(S^{n−1})`, `1 ≤ p ≤ ∞`, and on `C(S^{n−1})`, and
  annihilates odd functions (Rubin Theorem 6.1(a)).

Route: Funk–Hecke does not apply directly, since the kernel `δ(⟨x, y⟩)` is singular. Apply the
Radon transform at `p = 0` to `P(x) e^{−π|x|²}` with `P` the homogeneous extension of `Y`: by
the slice theorem (2.1) and Hecke's identity
([GeometryOfNumbersAndQuadraticArithmetic](../GeometryOfNumbersAndQuadraticArithmetic/README.md)
§4.3), `R [P e^{−π|·|²}] (θ, 0) = ∫ 𝓕 [P e^{−π|·|²}] (σ θ) dσ`, which is
`(−i)^m P(θ) Γ((m + 1)/2) π^{−(m+1)/2}` for even `m` and `0` for odd `m`; polar coordinates in
`θ^⊥` give
`|S^{n−2}| F Y (θ) Γ((m + n − 1)/2)/(2π^{(m+n−1)/2})` for the same quantity. Symmetry: both
sides are the integral of `f(x) g(y)` over the orthonormal pairs `(x, y)` with the
rotation-invariant measure of mass `|S^{n−1}|`. Funk's theorem: let `F f = 0` with `f` even, and let
`Y` be harmonic homogeneous of degree `m`. For even `m`, `0 = ∫ (F f) Y = f_m ∫ f Y` by symmetry and
the eigenvalues, with `f_m ≠ 0`; for odd `m`, `∫ f Y = 0` by parity. Tau Ceti's density of harmonic
restrictions (`TauCeti/Analysis/MvPolynomial/Sphere.lean`) gives `f = 0` on the sphere, for
`F`-valued `f` through continuous linear functionals. Hecke's identity there assumes
`polynomialLaplacian P = 0` for `P` homogeneous of degree `ℓ`, the coordinate sum of second
partial derivatives; Tau Ceti's `MvPolynomial.harmonicSubmodule` is the same condition, homogeneity
together with vanishing of `∑ᵢ ∂ᵢ² P`, so the two notions of harmonic polynomial coincide.

**Checks.**

- `m = 0`: `f_0 = 1`, so `F 1 = 1` (the normalization).
- `n = 3`, `Y = x₁x₂`, `θ = (cos 0.7, sin 0.7, 0)`: the great-circle mean is
  `−0.2463624325… = f_2 cos 0.7 sin 0.7` with `f_2 = −1/2 = P_2(0)`.
- `n = 4`, `Y = x₁² − x₂²`, `θ = e₁`: the mean of `−x₂²` over `S²` is `−1/3 = f_2`.
- `n = 2`: the great sphere is two antipodal points and `f_m = (−1)^{m/2}`.
- Odd harmonic `x₁³ − 3x₁x₂²` on `S²`: the mean vanishes.
- Symmetry on `S²` for `f = x₁² + x₁x₂`, `g = x₁⁴`: both integrals are `4π/35 = 0.3590391604…`,
  while `∫ f g = 4π/7`.
- *Negative control (normalization).* The unnormalized Gegenbauer value `C_2^{(1)}(0) = −1` at
  `n = 4` is not `f_2 = −1/3`.
- *Negative control (evenness).* `f(x) = x₁` is continuous, odd and nonzero, with `F f = 0`.

*Needs:* 2.1, 6.1;
[GeometryOfNumbersAndQuadraticArithmetic](../GeometryOfNumbersAndQuadraticArithmetic/README.md)
§4.3; Tau Ceti `MvPolynomial.harmonicSubmodule` and `TauCeti/Analysis/MvPolynomial/Sphere.lean`.

## Downstream consumers

- [SemilinearWaveEquations](../SemilinearWaveEquations/README.md) §10.1 states, as ingredients
  for `f ∈ C_c²`, the Laplacian rule and the radial formula. The radial formula there is the
  case of 6.1 for continuous `f` with compact support, and the Laplacian rule there is the case of
  compact support of the `C²` rule of 1.3. §10.1 keeps its own statements and does not depend on
  this roadmap.

## Scope and ownership

The roadmap is complete when every target below is a theorem of the TauCeti namespace with the
hypotheses stated here, every owned definition has the API its Checks name, and every statement
in `Suggested.lean` is proved.

Owned here:

- the Radon transform on `ℝⁿ` and its `[0, ∞]`-valued form, the backprojection, the filter
  `Λ^β`, the X-ray transform with its backprojection, and the Funk transform;
- slicing, symmetries, derivative rules, the necessary range conditions, the slice theorem,
  injectivity, `R^# R`, the inversion and Plancherel formulas, the radial theory and the
  explicit transforms, and the X-ray and Funk theorems of Layers 1–7.

Not owned here:

- [RieszPotentialTheory](../RieszPotentialTheory/README.md) owns Riesz potentials of measures,
  their kernels `|x|^{α−n}` and the Fourier transform of the kernel (§1.2), consumed at 3.2.
  TemperedDistributionsHomogeneousAndPrincipalValue §2.3 owns the Riesz family of homogeneous
  distributions and its Fourier transform; the potential form of 3.2 is its pairing with a
  Schwartz function, stated here only in prose.
- Tau Ceti owns the Riesz derivatives `SchwartzMap.rieszDeriv`, the slicing of Lebesgue measure
  by orthogonal lines, the `L¹` Fourier uniqueness and inversion theorems, polar coordinates and
  the harmonic polynomials; all are consumed.
- FourierTransformPositivityInversionAndClassicalPairs owns the entire extension of the Fourier
  transform of a compactly supported integrable function (§3.3), consumed at 2.2.
- HilbertTransformOnTheLine owns the principal-value Hilbert transform on the line (§1.1) and
  its `L²` bridge (§1.4), consumed at 4.3; the definitions are local copies.
- FractionalIntegralsAndAbelIntegralEquations owns the quadratic Weyl integral with its
  semigroup law (§6.1) and the Abel transform with its inversion (§§7.1–7.2), consumed at
  6.1–6.2. Its Scope names this roadmap as the owner of the radial transform in dimension
  `n ≥ 2`; at `n = 2` the radial transform is that roadmap's Abel transform, which it keeps.
- [SemilinearWaveEquations](../SemilinearWaveEquations/README.md) §10.1 keeps its Laplacian rule
  and radial formula for `C_c²` data, which are cases of 1.3 and 6.1; see *Downstream consumers*.
- [IntegralGeometryOfConvexBodies](../IntegralGeometryOfConvexBodies/README.md) §4.3 owns the
  motion-invariant measure on affine flats. The product `dθ dp` on `S^{n−1} × ℝ` used here is a
  double cover of the hyperplanes; with directions carrying the rotation probability, its
  push-forward gives the hyperplanes meeting the unit ball measure `2`, the normalization there.
  Nothing here uses that measure.
- [SpecialFunctionsHigherSpheres](../SpecialFunctionsHigherSpheres/README.md) owns spherical
  harmonics, the `L²` Hilbert sum (§2.2) and the Funk–Hecke formula for continuous kernels
  (§4.3). The Funk eigenvalues of 7.2 are the singular kernel `δ(⟨x, y⟩)`, outside its scope.
- [GeometryOfNumbersAndQuadraticArithmetic](../GeometryOfNumbersAndQuadraticArithmetic/README.md)
  §4.3 owns Hecke's identity `𝓕 [P e^{−πt|x|²}] = (−i)^ℓ t^{−ℓ−n/2} P e^{−π|ξ|²/t}`, consumed at
  7.2.
- [RiemannianManifoldsWithConvexBoundary](../RiemannianManifoldsWithConvexBoundary/README.md)
  lists the geodesic X-ray transform on manifolds as further work; the X-ray transform here is
  the Euclidean one.

## Exact supplier contracts

### From Mathlib

- `MeasureTheory.integral_fun_norm_addHaar` (polar coordinates for radial functions), the
  sphere measure `toSphere`, `MeasureTheory.integral_prod`, `convolution`, `SchwartzMap`,
  `Continuous.fourierInv_fourier_eq`, the Laplacian `Δ` on functions, `Polynomial.hermite`,
  `ContinuousMultilinearMap`.
- By name in routes: Fubini–Tonelli, `hasDerivAt_integral_of_dominated_loc_of_deriv_le` and
  `hasFDerivAt_integral_of_dominated_of_fderiv_le`, `IntervalIntegrable.ae_hasDerivAt_integral`,
  `AnalyticOnNhd.eqOn_zero_of_preconnected_of_eventuallyEq_zero`, `integral_gaussian_complex`
  and Plancherel on the line.

### From Tau Ceti

- `SchwartzMap.rieszDeriv f s = 𝓕⁻ ((2π|ξ|)^s 𝓕 f)` for `f ∈ 𝓢(E, ℂ)`, with
  `SchwartzMap.integrable_rieszDeriv_symbol_smul_fourier` (integrability for `s > −n`).
- `SchwartzMap.rieszDeriv_zero` (order `0` is the identity).
- `MvPolynomial.harmonicSubmodule` (harmonic homogeneous polynomials of degree `d`).
- By path, used only in routes (not imported by `Suggested.lean`):
  - `TauCeti/Analysis/InnerProductSpace/LinearIsometry.lean`: orthogonalLineEquiv, the
    equivalence `θ^⊥ × ℝ ≃ E`, `(y, p) ↦ y + p θ`, for unit `θ` (1.1, 7.1);
  - `TauCeti/MeasureTheory/Measure/Lebesgue/OrthogonalSlices.lean`:
    measurePreserving_orthogonalLineEquiv and lintegral_eq_lintegral_lintegral_line (slicing of
    `∫⁻` along the lines `ℝ θ`) (1.1, 7.1);
  - `TauCeti/Analysis/Fourier/IntegrableUniqueness.lean`: an integrable function with vanishing
    Fourier transform vanishes almost everywhere (2.2);
  - `TauCeti/Analysis/Fourier/L1Inversion.lean`: `L¹` Fourier inversion almost everywhere (2.1);
  - `TauCeti/MeasureTheory/Constructions/HaarToSphere.lean`: polar coordinates
    `∫ f = ∫_0^∞ ∫_{S^{n−1}} f(r θ) r^{n−1} dθ dr` (3.2, 5.1);
  - `TauCeti/Analysis/MvPolynomial/Sphere.lean`: restrictions of harmonic polynomials are dense
    in `C(S^{n−1})` and in `L²(S^{n−1})` (7.2).

### From RieszPotentialTheory

- §1.2: for `0 < α < n` and Schwartz `φ`,
  `∫ |x|^{α−n} φ(x) dx = A(n, α)⁻¹ ∫ |ξ|^{−α} 𝓕 φ (ξ) dξ` with
  `A(n, α) = π^{α−n/2} Γ((n − α)/2)/Γ(α/2)` (3.2).

### From GeometryOfNumbersAndQuadraticArithmetic

- §4.3: Hecke's identity for harmonic `P` of degree `ℓ` (7.2).

### From HilbertTransformAndLittlewoodPaleyTheory

- §2.2: the principal value on inverse transforms of `L¹` has symbol `−i sign ξ` (4.3, through
  HilbertTransformOnTheLine §1.4).

### From [FourierTransformPositivityInversionAndClassicalPairs][FourierPairs]

- §3.3: for integrable `f : EuclideanSpace ℝ ι → ℂ` with compact support, `𝓕 f` is the
  restriction of an entire function on `ℂ^ι` (2.2).

### From [HilbertTransformOnTheLine](../HilbertTransformOnTheLine/README.md)

- §1.1: the definitions `hilbertTruncated`, `HasHilbertTransformAt` and `hilbertTransform`, and
  existence of the principal value at every point for Schwartz functions (4.3).
- §1.4: for `f ∈ L²`, the principal value equals Tau Ceti's `L²` Hilbert transform almost
  everywhere, with symbol `−i sign ξ` (4.3).

### From FractionalIntegralsAndAbelIntegralEquations

- §6.1: the quadratic Weyl integral `I^α_{−,2}` (6.1) and its semigroup law (6.2, even `n`).
- §§7.1–7.2: the Abel transform and its inversion, the case `n = 2` of 6.1–6.2 (prose).

## Beyond this roadmap

- The full range theorem on Schwartz space: an even Schwartz function on `S^{n−1} × ℝ` with the
  moment conditions of 1.3 is a Radon transform (Helgason Theorem 2.4, p. 5; Rubin Theorem 4.48,
  p. 154; Natterer Theorem II.4.2, p. 37, the Helgason–Ludwig conditions), and the Paley–Wiener
  theorem for compact support (Helgason Theorem 2.10, p. 14).
- The support theorem for rapidly decreasing functions: `R f (θ, p) = 0` for `|p| > A` implies
  `f = 0` outside `B(0, A)` (Helgason Theorem 2.6, pp. 10–11; Natterer Theorem II.3.1, p. 30),
  with the counterexample of Helgason Remark 2.9, p. 14, beyond the radial case of 6.2. The
  inversion formulas of Layer 4 and the Plancherel formula of Layer 5 are the base for this and
  the range theorem.
- Injectivity from a set of directions on which no nonzero homogeneous polynomial vanishes, for
  smooth compactly supported `f` (Natterer Theorem II.3.4, p. 33), beyond the open sets of 2.2.
- The singular value decomposition of `R` on the unit ball and the continuity estimates of
  Natterer Theorem II.1.6, p. 17.
- The Funk transform as a bijection of smooth even functions with an explicit inverse (Rubin
  Corollary 6.6, p. 284), and the cosine and sine transforms on the sphere.
- Radon transforms on spaces of constant curvature and on symmetric spaces (Helgason Ch. III).

## Prior formalization

- **lean-SFIT** (commit `33d8c89`, module paths under `SFIT/Radon/`) proves without `sorry`: the
  definitions in `Basic/RadonTransform.lean` and `Basic/Multiplier.lean` (there the
  Radon transform integrates against a measure on `E` and the Riesz multiplier uses `|ξ|^{−γ}`
  without `2π`); 1.1 slicing, integrability, the `L¹` bound and evenness in
  `Basic/RadonTransform.lean`; 1.2, the Laplacian and moment items of 1.3, 2.1 and injectivity on
  `L¹` (for all directions) in `Elementary.lean`; the radial formula of 6.1 in `Radial.lean`; the
  duality of 3.1 in `Backprojection.lean`; the Gaussian, ball, truncated and Poisson-type powers of
  6.3 in `Explicit.lean` (the last for `u > 0` only); X-ray slicing, the slice theorem and the
  planar coincidence of 7.1 in `XRayFunk.lean` (the last with the dimension `2` as a typeclass
  fact). Stated with `sorry` there: `R^# R`, the inversion formulas, the Plancherel isometry, the
  Hermite transform, `P^# P`, the Funk eigenvalues, and the range and support theorems of
  `Range.lean`.
- **lean-DLMF** (commit `6f46232b`): the Funk–Hecke formula on `S²`
  (`DLMF/SphericalHarmonics/Theorems.lean`), which is related to 7.2 but not used by it.

## References

- S. Helgason, *The Radon Transform*, 2nd ed., Progress in Mathematics 5, Birkhäuser, 1999.
  Chapter I, §§1–4, and Chapter II, §4A.
- F. Natterer, *The Mathematics of Computerized Tomography*, Classics in Applied Mathematics 32,
  SIAM, 2001 (reprint of the Teubner–Wiley edition of 1986). Chapter II, §§1–4.
- B. Rubin, *Introduction to Radon Transforms: With Elements of Fractional Calculus and Harmonic
  Analysis*, 2nd ed., Encyclopedia of Mathematics and its Applications 191, Cambridge University
  Press, 2027. §§4.1–4.3, 4.5–4.6 and 6.1.
- S. R. Deans, *The Radon Transform and Some of Its Applications*, Wiley, 1983. §§2.5 and 3.7.

[FourierPairs]: ../FourierTransformPositivityInversionAndClassicalPairs/README.md
