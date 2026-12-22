# Roadmap: Integral Transforms: The Mellin Transform on Weighted Spaces

**Summary.** The Mellin transform turns dilations of the half-line into multiplication by a
power, so it diagonalizes `x d/dx`, Mellin convolutions and lattice sums `Σ f(nx)`. On the
weighted spaces `X_c` of functions integrable against `x^{c−1} dx` this roadmap proves:

- for `f ∈ X_c` on a strip `a < Re s < b`, the derivatives of the transform are the transforms of
  `(log x)^r f`, it tends to `0` on vertical lines uniformly on closed substrips, and
  it decays exponentially when `f` extends holomorphically to a sector;
- the rules `x f' ↦ −s F(s)` for locally absolutely continuous `f` with `f, x f' ∈ X_{Re s}`,
  the rule for `f^{(n)}`, the integral rule for `Re s < 0`, and the multipliers of the Mellin
  derivative `Θ_{c′}` on the Mellin–Sobolev space of the line `Re s = c`: `(−τi)^r` for `c′ = c`
  and `(c′ − c − τi)^r` in general;
- inversion almost everywhere when the transform is integrable on a line, uniqueness from a set
  with an accumulation point, and inversion from the transform side for holomorphic transforms
  integrable on lines and decaying uniformly on substrips;
- Plancherel's identity on `X_c ∩ X²_c`, the transform and its inverse on `X²_c` as limits in mean
  of truncations, and the convolution theorem and norm bound for `X²_c ⋆ X_c`;
- the transform of `∫ h(xt) f(t) dt` for kernels with bounded improper Mellin integrals, the
  one-sided Hilbert transform on `X²_σ`, `0 < σ < 1`, with multiplier `π cot(πs)`, and three
  pairs (`(1 − x)⁻¹` as a principal value, `log(1 + x)`, `log|1 − x|`);
- Müntz's formula `ζ(s) F(s) = ∫ x^{s−1}(Σ f(nx) − F(1)/x) dx` on `0 < Re s < 1` for `f` of
  bounded variation decaying faster than `1/x`, and the continued Bose and Fermi pairs;
- Ramanujan's master theorem in Hardy's half-plane form;
- the meromorphic continuation of the transform from an expansion at `0⁺` with logarithmic
  terms, and the expansion of an inverse transform from the poles to the right of its line.

It is a synthesis of several monographs and tables (Bardaro–Butzer–Mantellini–Schmeisser,
Paris–Kaminski, Sneddon, Oberhettinger, Brychkov–Marichev–Savischenko and the
Bertrand–Bertrand–Ovarlez chapter of Poularikas), not a transcription of any one of them. It
consumes, without restating them, the Parseval formula, line shifting and continued transforms
without logarithms of [AsymptoticExpansions](../AsymptoticExpansions/README.md), the
principal-value inversion and the Mellin convolution of
[AnalyticNumberTheoryPartIII](../AnalyticNumberTheoryPartIII/README.md), the unitary
Mellin–Plancherel map on `L²(dx/x)` of
[SpecialFunctionsAffineHeisenbergGroups](../SpecialFunctionsAffineHeisenbergGroups/README.md),
the oscillatory and Cauchy–Saalschütz integrals of
[SpecialFunctionsGamma](../SpecialFunctionsGamma/README.md), and the holomorphy of two-sided
Laplace transforms on strips of
[ProbabilisticAndMetricNumberTheoryPartII](../ProbabilisticAndMetricNumberTheoryPartII/README.md).
MellinBarnesIntegralsMeijerGAndFoxH, FractionalIntegralsAndAbelIntegralEquations,
StieltjesTransform and FourierCosineSineAndHankelTransforms build on it.

## How to read the build

Layer 1 sets up the spaces `X_c` and the transform on a strip. Layer 2 proves the operational rules,
Layer 3 inversion and uniqueness, and Layer 4 the `L²` theory. Layer 5 treats integral operators
with product kernels and a few further pairs, Layer 6 lattice sums and `ζ`, Layer 7 Ramanujan's
master theorem, and Layer 8 the two asymptotic directions: from a singular expansion of `f` to the
poles of its transform, and from the poles of a transform to the expansion of its inverse. Layers
2–8 depend on Layer 1. Layer 4 also uses Layer 3; Layer 5 uses Layers 2 and 4; Layer 6 uses Layers 3
and 8 (6.2 takes its second continuation from 8.1); Layer 7 uses Layer 3 and AsymptoticExpansions
§8.2; Layer 8 uses Layer 3. Every bold headline with a Lean name is stated in `Suggested.lean`; the
other headlines are targets of the same standing, stated in prose.

## Conventions

- The transform is Mathlib's `mellin`: `mellin f s = ∫₀^∞ t^{s−1} f(t) dt` as a Bochner integral,
  with `MellinConvergent f s` for absolute convergence and `HasMellin f s m` for convergence with
  value `m`. A statement that a transform has a value always carries the convergence, so the junk
  value `0` of a divergent integral never enters a conclusion.
- `X_c` is the space of `f` with `MellinConvergent f c`; on a strip, `f ∈ X_(a,b)` means
  `MellinConvergent f σ` for every `σ ∈ (a, b)`. `X²_c` is `L²` of the measure `x^{2c−1} dx` on
  `(0, ∞)` (`mellinL2Measure`); its norm is `(∫₀^∞ |x^c f(x)|² dx/x)^{1/2}`.
- The inverse transform is Mathlib's `mellinInv σ F x = (2π)⁻¹ ∫ x^{−(σ+iτ)} F(σ+iτ) dτ`, with
  `Complex.VerticalIntegrable F σ` for integrability on the line `Re s = σ`.
- Lines are parametrized as `σ + τ i` with `τ` real and Lebesgue measure `dτ`; the factor `(2π)⁻¹`
  stands in front of every line integral.
- Conditionally convergent integrals are limits of truncations: `∫₀^R` as `R → ∞`, principal
  values as limits over `(0, ∞)` minus `[1 − ε, 1 + ε]`, limits in mean over `[1/ρ, ρ]`.
- Complex powers of positive reals are principal powers through the real logarithm.
- The Mellin convolution is Tau Ceti's `TauCeti.mellinConv`,
  `(f ⋆ g)(x) = ∫₀^∞ f(y) g(x/y) dy/y`; residues are Tau Ceti's `TauCeti.Contour.residue`, and
  asymptotic expansions are Tau Ceti's `Asymptotics.HasAsymptoticExpansion`.

## Layer 1: The spaces `X_c` and the transform on a strip

### 1.1 The weighted norm

Sources: Bardaro–Butzer–Mantellini–Schmeisser (BBMS) Definition 6.1 and Remark 6.2, p. 125, and
Lemma 6.3, p. 126; Paris–Kaminski (3.1.2)–(3.1.6), p. 80.

**Definition** (`mellinWeightedENorm`). `‖f‖_{X_c} = ∫₀^∞ x^{c−1} ‖f(x)‖ dx`, a lower Lebesgue
integral with values in `[0, ∞]`.

**Convergence** (`mellinConvergent_iff_mellinWeightedENorm_lt_top`). For `f` a.e.-strongly
measurable on `(0, ∞)`, `MellinConvergent f s` holds exactly when `‖f‖_{X_{Re s}} < ∞`.

**Bound** (`eNorm_mellin_le_mellinWeightedENorm`). `‖mellin f s‖ ≤ ‖f‖_{X_{Re s}}` for every `f`
and `s`, with no convergence hypothesis: off `X_{Re s}` the left side is `0`.

The two statements above are short API lemmas (an unfolding of absolute integrability, and the
bound of a Bochner integral by the lower integral of its norm), kept as the interface that later
sections cite.

Three facts on which the layer rests are Tau Ceti's and are consumed. In
`TauCeti/Analysis/MellinTransform/StripBounds.lean`: the set of `σ` with `f ∈ X_σ` is an interval
(convergence at `a` and `b` gives convergence on `[a, b]`), and the transform is bounded on the
closed strip `a ≤ Re s ≤ b`, with the constant `‖f‖_{X_a} + ‖f‖_{X_b}`. And the logarithmic
substitution `x = e^{−u}` identifies `X_c` with `L¹(ℝ)` through `u ↦ e^{−cu} f(e^{−u})`
(`TauCeti/Analysis/MellinTransform/Basic.lean`), which with Mathlib's `mellin_eq_fourier` makes the
transform on a line a Fourier transform.

**Checks.**

- `‖e^{−x}‖_{X_{1/2}} = Γ(1/2) = √π ≈ 1.7724539`.
- `‖1_(0,1]‖_{X_{1/4}} = ∫₀¹ x^{−3/4} dx = 4`, and the same value is `∫₀^∞ e^{−u/4} du` after
  `x = e^{−u}`.
- Negative control: `‖e^{−x}‖_{X_0} = ∫₀^∞ x^{−1} e^{−x} dx = ∞`. The norm takes the value `⊤`
  here; a real-valued norm would return the junk value `0` and make `e^{−x}` look like an element
  of `X_0`. On the line `Re s = 0` the truncated integrals `∫_ε^∞ x^{i−1} e^{−x} dx` keep moving as
  `ε → 0` (about `−1.145 − 0.600i`, `0.058 − 1.475i`, `−0.571 + 0.411i` at `ε = 10^{−2}`,
  `10^{−4}`, `10^{−8}`), as BBMS Remark 6.7, p. 129, notes.
- `|Γ(1 + 5i)| ≈ 0.0021759 ≤ Γ(1/2) + Γ(2) ≈ 2.7725`, Tau Ceti's strip bound for `e^{−x}` on
  `1/2 ≤ Re s ≤ 2`.

*Needs:* Mathlib `mellin`, `MellinConvergent`, `mellin_eq_fourier`; Tau Ceti's strip convexity,
strip bound and logarithmic substitution.

### 1.2 Holomorphy, the logarithm rule and decay on vertical lines

Sources: BBMS Theorem 6.5, p. 127, and Theorem 6.11, p. 131; Paris–Kaminski (3.1.10), p. 82, and
Lemmas 3.1–3.2, p. 85.

**Logarithm rule** (`iteratedDeriv_mellin`). If `f ∈ X_(a,b)`, then `mellin f` is holomorphic on
`a < Re s < b`, and for every `r ∈ ℕ` and `s` in the strip `(log x)^r f ∈ X_{Re s}` and
`(mellin f)^{(r)}(s) = mellin ((log x)^r f) s`.

Holomorphy is
[ProbabilisticAndMetricNumberTheoryPartII](../ProbabilisticAndMetricNumberTheoryPartII/README.md)
§2.5 in Mellin form and is consumed (for complete `E`; otherwise every Bochner integral is `0`):
with `φ(t) = f(eᵗ)`, its Mellin adapter identifies the two-sided Laplace transform of `φ` at `s`
with `mellin f (−s)`, and its holomorphy bullet applies on `−b < Re s < −a`, since for
`[c, d] ⊂ (−b, −a)` the supremum `sup_{σ∈[c,d]} e^{−σt} ‖φ(t)‖` is at most
`(e^{−ct} + e^{−dt}) ‖φ(t)‖`, whose integral is `‖f‖_{X_{−c}} + ‖f‖_{X_{−d}} < ∞`. Owned here are
the memberships of `(log x)^r f` and the logarithm rule for all derivatives (Mathlib's
`mellin_differentiableAt_of_isBigO_rpow` treats power bounds at both ends, which do not cover a bare
`f ∈ X_(a,b)`).

Route: on a compact subset of the strip, `|log x|^r x^{σ−1}` is dominated by
`C(x^{a'−1} + x^{b'−1})` for `a < a' < σ < b' < b`; differentiate under the integral sign.

**Uniform Riemann–Lebesgue lemma** (`tendstoUniformlyOn_mellin_vertical`). If `f ∈ X_(a,b)` and
`[α, β] ⊆ (a, b)`, then `mellin f (σ + τi) → 0` as `|τ| → ∞`, uniformly in `σ ∈ [α, β]`.

Route: approximate `u ↦ e^{−σu} f(e^{−u})` in `L¹` uniformly in `σ ∈ [α, β]` by step functions,
using Tau Ceti's strip bound (1.1) for the uniformity.

**Sectorial decay** (`isBigO_mellin_of_differentiableOn_sector`). Let `0 < α, β ≤ π`, let `F` be
holomorphic on the sector `−α < arg z < β` and equal to `f` on `(0, ∞)`, and suppose that on every
closed subsector and for every `δ > 0`, `F(z) = O(|z|^{−a−δ})` as `z → 0` and
`F(z) = O(|z|^{−b+δ})` as `z → ∞`. Then for `ε > 0` and `[σ₁, σ₂] ⊆ (a, b)`,
`mellin f (σ + τi) = O(e^{−(β−ε)τ})` as `τ → +∞` and `O(e^{(α−ε)τ})` as `τ → −∞`, uniformly in
`σ ∈ [σ₁, σ₂]`.

Route: rotate the path of the Mellin integral to the ray `arg z = β − ε/2` (respectively
`−(α − ε/2)`). In the variable `w = log z` a truncated sector is a rectangle, so this is Mathlib's
rectangle theorem `integral_boundary_rect_eq_zero_of_differentiableOn` applied to
`w ↦ e^{sw} F(e^w)`; the vertical sides vanish in the limit by the power bounds. On the ray
`|z^{s−1}| = |z|^{σ−1} e^{−(β−ε/2)τ}`.

**Checks.**

- `Γ'(1) = ∫₀^∞ log x e^{−x} dx = −γ ≈ −0.5772157` and
  `Γ''(1) = ∫₀^∞ (log x)² e^{−x} dx = γ² + π²/6 ≈ 1.9781120`.
- Sectorial decay with `F(z) = e^{−z}`, `α = β = π/2`: on `1 ≤ σ ≤ 2` the largest `|Γ(σ + τi)|` is
  `0.011095`, `1.2005·10^{−5}`, `5.0982·10^{−12}` at `τ = 5, 10, 20`, against
  `√(2π) τ^{3/2} e^{−πτ/2}` = `0.010879`, `1.1946·10^{−5}`, `5.0918·10^{−12}`, the rate
  `e^{−πτ/2}` of ZerosOfLFunctions §1.3.
- With `F(z) = 1/(1 + z)`, `α = β = π` and `0 < Re s < 1`: `|π/sin(π(1/2 + τi))|` is
  `9.4689·10^{−7}` at `τ = 5`, equal to `2π e^{−5π}` to the digits shown.
- Negative control: `1_(0,1]` is not the restriction of a function holomorphic in a sector, and
  its transform `1/s` decays only like `1/|τ|` (`|1/(1/2 + 5i)| ≈ 0.19901`).

*Needs:* 1.1; ProbabilisticAndMetricNumberTheoryPartII §2.5 (holomorphy on strips and the Mellin
adapter); Mathlib `mellin`, `integral_boundary_rect_eq_zero_of_differentiableOn`. (The second Check
compares with the Gamma rate of ZerosOfLFunctions §1.3.)

## Layer 2: Operational rules

### 2.1 Derivatives and integrals

Sources: Paris–Kaminski (3.1.7)–(3.1.9), p. 81; BBMS Proposition 6.8, pp. 129–130, and Theorem
6.10, p. 130; Oberhettinger, Introduction, relations (a)–(i), pp. 2–4.

**Derivative rule** (`mellin_mul_deriv_of_absolutelyContinuous`). Let `f` be absolutely continuous
on every compact interval of `(0, ∞)`, with `f ∈ X_{Re s}` and `x f'(x) ∈ X_{Re s}`. Then
`mellin (x f') s = −s mellin f s`.

**Derivative rule of order `n`** (`mellin_iteratedDeriv`). Let `f` be `C^{n−1}` on `(0, ∞)` with
`f^{(n−1)}` locally absolutely continuous and `f^{(k)} ∈ X_{Re s − n + k}` for `0 ≤ k ≤ n`. Then
`mellin f^{(n)} s = (−1)^n (s − 1)(s − 2)⋯(s − n) mellin f (s − n)`.

The boundary terms need no hypothesis: they vanish by the memberships. For the first rule,
`g(x) = x^s f(x)` is locally absolutely continuous with `g′ = s x^{s−1} f + x^{s−1}(x f′)`, which is
integrable on `(0, ∞)` by the two memberships, so `g` has limits at `0⁺` and at `∞`; and since
`∫₀^∞ |g(x)| dx/x = ‖f‖_{X_{Re s}} < ∞`, both limits are `0`. In the rule of order `n` the same
argument applies at step `k < n` to `g = x^{s−k−1} f^{(n−k−1)}`, with the memberships of
`f^{(n−k−1)}` and `f^{(n−k)}`.

**Integral rule** (`hasMellin_integral_zero_left`). If `Re s < 0` and `f ∈ X_{Re s + 1}`, then
`x ↦ ∫₀^x f` lies in `X_{Re s}` and its transform is `−mellin f (s + 1)/s`.

Route: integrate by parts on `[ε, R]` and let `ε → 0`, `R → ∞`, the boundary terms vanishing as
above (derivative rules); for the
integral rule apply Tonelli to `x^{s−1} ∫₀^x f = ∫₀^∞ f(t) x^{s−1} 1_{t<x}` and integrate in `x`
first. The dilation rule `mellin (f(hx)) s = h^{−s} mellin f s` (Mathlib's
`mellin_comp_mul_left`), the power rule `mellin (x^a f) s = mellin f (s + a)`
(`mellin_cpow_smul`), the reflection `mellin (f(1/x)) s = mellin f (−s)` (`mellin_comp_inv`) and
the rule for `f(x^a)` (`mellin_comp_rpow`) are Mathlib's. The Mellin translation
`τ_h^c f(x) = h^c f(hx)` of BBMS Theorem 6.10 has transform `h^{c−s} mellin f s`: two lines from
`mellin_comp_mul_left`, stated here and not separately.

The boundary between this roadmap and
[SpecialFunctionsAffineHeisenbergGroups](../SpecialFunctionsAffineHeisenbergGroups/README.md)
§1.1: there the derivative rule is owned for `C¹` functions with compact support in `(0, ∞)`;
here it is owned for locally absolutely continuous functions with the two memberships, which that
case satisfies. Tau Ceti has the iterated rule for smooth functions whose derivatives
decay exponentially (`TauCeti/Analysis/MellinTransform/NormalizedContinuation.lean`), another
special case of the rule owned here.

**Checks.**

- For `f = e^{−x}`: `mellin f'' (3 + i) = Γ(3 + i)` and
  `(s − 1)(s − 2) Γ(s − 2) = Γ(s)` at `s = 3 + i`, both `0.96287 + 1.33910i`; at `n = 1`,
  `s = 2.5 + 0.7i`, `mellin f' s = −Γ(s) = −(s − 1)Γ(s − 1) = −1.03376 − 0.57187i`, and the
  formula without the sign `(−1)^n` gives the opposite value.
- For `f(x) = min(1, 1/x)` (absolutely continuous, with a corner at `1`) and `s = 0.4 + 0.3i`:
  `mellin (x f') s = −1/(1 − s)` and `−s mellin f s = −s(1/s + 1/(1 − s))` agree,
  `−1.33333 − 0.66667i`.
- Negative control: `f = 1_(0,1]` is not absolutely continuous near `1`. Then `x f' = 0` a.e., so
  `mellin (x f') s = 0`, while `−s mellin f s = −s · (1/s) = −1`.
- Integral rule for `f = e^{−x}` at `s = −0.5 + 0.4i`: `mellin (1 − e^{−x}) s` and
  `−Γ(s + 1)/s` agree, `2.00814 + 0.04650i`.

*Needs:* 1.1; Mathlib `mellin_comp_mul_left`, `mellin_cpow_smul`, `mellin_comp_inv`,
`mellin_comp_rpow`, `AbsolutelyContinuousOnInterval` and integration by parts for absolutely
continuous functions.

### 2.2 The Mellin derivative and Mellin–Sobolev spaces

Sources: BBMS Definition 3.19, p. 61 (the operator), Definition 3.23, p. 65 (the spaces),
Theorem 6.14, p. 132, and Theorem 6.15, p. 133.

**Definition** (`mellinDeriv`). `Θ_c f(x) = x f'(x) + c f(x)`, with Mathlib's `deriv`.

**Definition** (`MemMellinSobolev`). `g ∈ W^{r,1}_c`: `g` is `C^{r−1}` on `(0, ∞)`, `g^{(r−1)}` is
absolutely continuous on every compact interval of `(0, ∞)`, and `g` and `Θ_c^r g` lie in `X_c`.
This is the class of the regular representative of BBMS's `W^{r,1}_c`.

**Mellin derivative on and off the line** (`mellin_iterate_mellinDeriv`). If `g ∈ W^{r,1}_c`,
then `Θ_c^k g ∈ X_c` for every `k ≤ r`; on the line, for every real `τ`,
`mellin (Θ_c^r g) (c + τi) = (−τi)^r mellin g (c + τi)`; and off it, for every real `c′` and `τ`,
`mellin (Θ_{c′}^r g) (c + τi) = (c′ − c − τi)^r mellin g (c + τi)`.

Route: the intermediate memberships are the content (BBMS Theorem 6.14); the identity on the line
at `r = 1` is 2.1's derivative rule with `s = c + τi`, plus `mellin (c g) = c mellin g`; induct on
`r`. Off the line, write `Θ_{c′} = Θ_c + (c′ − c)`, expand
`Θ_{c′}^r g = Σ_j C(r, j)(c′ − c)^{r−j} Θ_c^j g` almost everywhere on `(0, ∞)` (the derivatives
of the `Θ_c^j g`, `j < r`, exist almost everywhere), and apply the identity on the line to each
term. BBMS Theorem 6.15 assumes `g ∈ W^{r,1}_{c″}` for all `c″` in an interval containing `c` and
`c′`; membership at `c` suffices.

**Checks.**

- `Θ₁ e^{−x} = (1 − x) e^{−x}`, and at `τ = 2`:
  `mellin (Θ₁ e^{−x}) (1 + 2i) = Γ(1 + 2i) − Γ(2 + 2i) = 0.03961 − 0.30381i`, equal to
  `(−2i) Γ(1 + 2i)`.
- `Θ₁² e^{−x} = (x² − 3x + 1) e^{−x}`, with transform `−0.60762 − 0.07922i` at `1 + 2i`, equal to
  `(−2i)² Γ(1 + 2i)`.
- Off the line, `c′ = 1`, `c = 2`, `τ = 1`: `mellin (Θ₁ e^{−x}) (2 + i) = Γ(2 + i) − Γ(3 + i)`
  and `(1 − 2 − i) Γ(2 + i)` agree, `−0.30990 − 0.99603i`. Negative control: the on-line multiplier
  `−τi` gives `0.34307 − 0.65297i` there.
- `e^{−x} ∈ W^{r,1}_c` for every `r` and `c > 0`; `1_(0,1] ∉ W^{1,1}_c`, since it is not absolutely
  continuous near `1`. BBMS's spaces have `r ≥ 1`; at `r = 0` the structure asks for `g ∈ X_c`
  and, since `r − 1` is truncated to `0`, also for local absolute continuity of `g`.

*Needs:* 2.1.

## Layer 3: Inversion and uniqueness

### 3.1 Inversion from the function side and uniqueness

Sources: BBMS Theorem 6.75, p. 174, Theorem 6.77, p. 176, Remark 6.78 and Theorem 6.79, p. 177;
Paris–Kaminski (3.1.3)–(3.1.4), p. 80.

**Inversion almost everywhere** (`mellinInv_mellin_ae_eq`). If `f ∈ X_c` with values in a complete
space and `τ ↦ mellin f (c + τi)` is integrable, then `mellinInv c (mellin f) x = f(x)` for almost
every `x > 0`.

Route: by `mellin_eq_fourier`, the transform on the line is the Fourier transform of the `L¹`
function `u ↦ e^{−cu} f(e^{−u})`; apply Tau Ceti's almost-everywhere `L¹` Fourier inversion
(`TauCeti/Analysis/Fourier/L1Inversion.lean`) and substitute back. Inversion at continuity points
is Mathlib's `mellinInv_mellin_eq`; inversion as a principal value at points of bounded
variation, and at Dini points, is
[AnalyticNumberTheoryPartIII](../AnalyticNumberTheoryPartIII/README.md) §7.3. Uniqueness on one
line, `f = g` a.e. when `f, g ∈ X_c` have equal transforms on `Re s = c`, is Tau Ceti's
(`TauCeti/Analysis/MellinTransform/Uniqueness.lean`).

**Uniqueness from an accumulation point** (`ae_eq_of_mellin_eqOn_of_accPt`). If `f, g ∈ X_(a,b)`
and `mellin f = mellin g` on a set with an accumulation point `s₀` in `a < Re s < b`, then `f = g`
almost everywhere on `(0, ∞)`.

Route: both transforms are holomorphic on the strip (1.2); the identity theorem
(`AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq`) gives equality on the strip, and Tau
Ceti's uniqueness on one line concludes.

**Checks.**

- With `F(s) = π/sin(πs)` on `c = 1/2`: `mellinInv (1/2) F 2 = 1/3 = 1/(1 + 2)`.
- `f = e^{−x}` and `g = 2e^{−2x}` have transforms `Γ(s)` and `2^{1−s}Γ(s)`, which agree at the
  points `s = 1 + 2πik/log 2`, `k ∈ ℤ` (difference below `10^{−47}` at `k = 3`). These points have
  no accumulation point, and `f ≠ g`: the accumulation hypothesis cannot be dropped.
- Negative control: `1_[1,2]` has transform `(2^s − 1)/s`, integrable on no line: on `c = 1`,
  `∫_{−T}^{T} |(2^{1+τi} − 1)/(1 + τi)| dτ` is `11.25`, `21.18`, `30.98` at `T = 10, 100, 1000`,
  growing like `log T`, so the inversion integral is not absolutely convergent and the
  integrability hypothesis is needed.

*Needs:* 1.2; Mathlib `mellin_eq_fourier`, `mellinInv_mellin_eq`,
`AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq`; Tau Ceti's `L¹` Fourier inversion and
uniqueness on one line.

### 3.2 Inversion from the transform side

Sources: Sneddon §4-3, Theorem, p. 273; Bertrand–Bertrand–Ovarlez in Poularikas, (12.18) and
Theorem 12.1, p. 12-3 (under the bound `|F(s)| ≤ K|s|^{−2}` on the strip, which implies the
integrability and uniform decay assumed here); Oberhettinger, Introduction, p. 2.

**Transform-side inversion** (`hasMellin_mellinInv`). Let `F` be holomorphic on `a < Re s < b`,
with `F(σ + τi) → 0` as `|τ| → ∞` uniformly on closed substrips and `τ ↦ F(σ + τi)` integrable for
every `σ ∈ (a, b)`. Then `mellinInv c F x` does not depend on `c ∈ (a, b)` for `x > 0`, and for
every `s` in the strip the Mellin transform of `mellinInv c F` converges absolutely to `F(s)`.

Route: line independence by Cauchy's theorem on rectangles, the horizontal sides vanishing by the
uniform decay. Then `|mellinInv c F x| ≤ (2π)⁻¹ x^{−σ} ∫ |F(σ + τi)| dτ` for every `σ ∈ (a, b)`,
which puts `mellinInv c F` in `X_(a,b)`; on a line the transform of `mellinInv σ F` is `F` by
Fourier inversion for a continuous integrable function with integrable transform. Tau Ceti
proves the line case under the extra hypothesis of convergence and continuity on the line
(`TauCeti/Analysis/MellinInversion.lean`), together with the continuity of `mellinInv` and the
bound above.

**Checks.**

- `F = Γ` on `0 < Re s < b`, for any `b > 0`: `mellinInv c Γ x = e^{−x}` for every `c > 0`.
- Across a pole the value changes: `mellinInv (−1/2) Γ 2 = e^{−2} − 1 ≈ −0.8646647`, the
  subtracted Cauchy–Saalschütz pair of [SpecialFunctionsGamma](../SpecialFunctionsGamma/README.md)
  §3.1 at `n = 0`. The strip hypothesis cannot be widened across `Re s = 0`.
- `F = π/sin(πs)` on `0 < Re s < 1` gives `1/(1 + x)`, and the transform of `1/(1 + x)` converges
  absolutely on the whole strip and on no wider one.

*Needs:* 1.1–1.2, 3.1; Mathlib `mellinInv`, `Complex.VerticalIntegrable` and
`integral_boundary_rect_eq_zero_of_differentiableOn`; Tau Ceti's line case and bounds for
`mellinInv`. (The second Check uses SpecialFunctionsGamma §3.1.)

## Layer 4: The transform on `X²_c`

### 4.1 Plancherel's identity

Sources: BBMS Proposition 7.1, p. 201, and Lemmas 7.4–7.5, p. 204; Paris–Kaminski
(3.1.11)–(3.1.14), p. 83.

**Definition** (`mellinL2Measure`). The measure `x^{2c−1} dx` on `(0, ∞)`; `X²_c` is
`L²(mellinL2Measure c)`.

**Plancherel on `X_c ∩ X²_c`** (`integral_norm_sq_mul_rpow_eq`). If `f ∈ X_c ∩ X²_c`, then
`τ ↦ mellin f (c + τi)` is square integrable and
`∫₀^∞ |f(x)|² x^{2c−1} dx = (2π)⁻¹ ∫ |mellin f (c + τi)|² dτ`, with the transform a Lebesgue
integral. Polarization gives the inner-product form for `f, g ∈ X_c ∩ X²_c`, stated here and not
separately.

Route: substitute `x = e^{−u}`; `x^c f(x)` becomes an `L¹ ∩ L²` function of `u` whose Fourier
transform is `mellin f (c + 2πiξ)`, and Tau Ceti's `L¹ ∩ L²` Plancherel identity
(`TauCeti/Analysis/Fourier/LpSpace.lean`) concludes.

**Checks.**

- `f = e^{−x}`, `c = 1/2`: `∫₀^∞ e^{−2x} dx = 1/2` and `(2π)⁻¹ ∫ |Γ(1/2 + τi)|² dτ = 1/2`.
- `c = 1`: `∫₀^∞ x e^{−2x} dx = 1/4 = (2π)⁻¹ ∫ |Γ(1 + τi)|² dτ`.
- Negative control: with the weight `x^{2c}` in place of `x^{2c−1}`, the left side at `c = 1/2` is
  `∫₀^∞ x e^{−2x} dx = 1/4 ≠ 1/2`.
- `mellinL2Measure c (−∞, 0] = 0`: the measure lives on `(0, ∞)`.

*Needs:* 1.1; Mathlib `mellin_eq_fourier`; Tau Ceti's `L¹ ∩ L²` Plancherel identity.

### 4.2 Limits in mean

Sources: BBMS Definition 7.2 and Proposition 7.3, p. 203, Definition 7.7 and Lemma 7.8, p. 205,
and Theorem 7.10, p. 206.

The unitary map is consumed.
[SpecialFunctionsAffineHeisenbergGroups](../SpecialFunctionsAffineHeisenbergGroups/README.md) §1.1
owns a unitary map `M` from `L²(dx/x)`
onto `L²(ℝ)` that agrees with `(2π)^{−1/2} mellin f (i·)` on continuous functions with compact
support in `(0, ∞)`. Multiplication by `x^c` is an isometry from `X²_c` onto `L²(dx/x)`, and
`mellin (x^c f) (τi) = mellin f (c + τi)`, so `f ↦ (2π)^{1/2} M(x^c f)` is the transform on
`X²_c`; its Plancherel identity `∫ |F|² = 2π ∫₀^∞ |f(x)|² x^{2c−1} dx` and its surjectivity onto
`L²(ℝ)` are the supplier's, moved to weight `c`.
[EllipticProblemsOnNonsmoothDomains](../EllipticProblemsOnNonsmoothDomains/README.md) §5.2 owns
the weighted identity for smooth compactly supported functions and its closure in the weighted
norm. What is owned here is the identification of that map with limits of truncations, and with
`mellin` on `X_c ∩ X²_c`.

**The transform on `X²_c`** (`exists_tendsto_eLpNorm_mellin_truncate`). For `f ∈ X²_c` there is
`F ∈ L²(ℝ)` such that the transforms of the truncations `1_[1/ρ, ρ] f` on the line `Re s = c`
converge to `F` in `L²` as `ρ → ∞`; and if also `f ∈ X_c`, then `F = mellin f (c + ·i)` almost
everywhere.

**The inverse on `X²_c`** (`exists_tendsto_eLpNorm_mellinInv_truncate`). For `G ∈ L²(ℝ)` there is
`g ∈ X²_c` such that the truncated inverse integrals
`(2π)⁻¹ ∫_{−T}^{T} x^{−(c+τi)} G(τ) dτ` converge to `g` in `X²_c` as `T → ∞`. By the supplier's
unitarity, `g` is the preimage of `G` under the transform on `X²_c` (stated here and not
separately).

Route: each truncation lies in `X_c ∩ X²_c` (Cauchy–Schwarz on `[1/ρ, ρ]`), so 4.1 makes the
truncated transforms a Cauchy family in `L²`, and its limit is `(2π)^{1/2} M(x^c f)` because the
truncations converge to `f` in `X²_c`. For the inverse, the truncated inverse integral of `G` is
the inverse transform of `1_[−T,T] G ∈ L¹ ∩ L²`, an element of `X²_c` with norm
`(2π)^{−1/2} ‖1_[−T,T] G‖₂` by the same substitution; these form a Cauchy family in `X²_c`.

**Checks.**

- For `f = e^{−x}` (in `X_c ∩ X²_c` for `c > 0`), `F(τ) = Γ(c + τi)`.
- For `f(x) = x^{−1/2}/(1 + |log x|)` and `c = 1/2`: `‖f‖²_{X²_{1/2}} = ∫ du/(1 + |u|)² = 2`, while
  `‖f‖_{X_{1/2}} = ∫ du/(1 + |u|) = ∞` (with `x = e^u`). So `f ∈ X²_{1/2}` but `f ∉ X_{1/2}`, and
  `mellin f` is the junk value `0` on the line while the limit in mean exists: the limit in mean,
  not `mellin`, is the transform on `X²_c`.
- `G = 1_[−1,1]`, `c = 0`: the inverse is `g(x) = sin(log x)/(π log x)` (value `1/π` at `x = 1`),
  with `∫₀^∞ |g|² dx/x = 1/π`, so `∫ |G|² = 2 = 2π · (1/π)`; and `g ∉ X_0`, since
  `∫ |sin u|/(π|u|) du = ∞`.

*Needs:* 4.1; SpecialFunctionsAffineHeisenbergGroups §1.1 (its Mellin–Plancherel theorem);
EllipticProblemsOnNonsmoothDomains §5.2.

### 4.3 Convolution on `X²_c`

Sources: BBMS Proposition 7.6, p. 205, and Theorem 6.12, p. 131.

**Convolution** (`mellinConv_memLp_and_tendsto`). If `f ∈ X²_c`, `g ∈ X_c`, and the truncated
transforms of `f` converge in `L²` to `F` (4.2), then `f ⋆ g ∈ X²_c` with
`‖f ⋆ g‖_{X²_c} ≤ ‖f‖_{X²_c} ‖g‖_{X_c}`, and the truncated transforms of `f ⋆ g` converge in `L²`
to `F · mellin g (c + ·i)`.

Route: Young's inequality for the group `(0, ∞)` with Haar measure `dx/x`, after multiplying by
`x^c` (`x^c (f ⋆ g) = (x^c f) ⋆ (x^c g)`, and the two norms are those of `L²(dx/x)` and
`L¹(dx/x)`), gives the bound; on `X_c ∩ X²_c` the identity is Tau Ceti's
convolution theorem `TauCeti.hasMellin_mellinConv`, and density with the bound concludes. The
convolution theorem on `X_c` is Tau Ceti's and
[AnalyticNumberTheoryPartIII](../AnalyticNumberTheoryPartIII/README.md) §9.1, and the commutation
`f ⋆ g = g ⋆ f` on `(0, ∞)` is `TauCeti.mellinConv_comm_of_pos`.

**Checks.**

- `e^{−x} ⋆ 1_(0,1] = E₁`, the exponential integral: at `x = 1` both sides are `0.2193839`, and
  `mellin E₁ s = Γ(s)/s` at `s = 0.7 + 0.5i` (`0.481414 − 1.005094i`).
- The bound for `f = e^{−x}`, `g = 1_(0,1]` at `c = 1/2`:
  `‖E₁‖_{X²_{1/2}} = (2 log 2)^{1/2} ≈ 1.17741`, against
  `‖e^{−x}‖_{X²_{1/2}} ‖1_(0,1]‖_{X_{1/2}} = 2^{−1/2} · 2 ≈ 1.41421`; at `c = 1` the two sides
  are `0.43949` and `(1/4)^{1/2} · 1 = 0.5`.
- The bound is in the norms of `X²_c` and `X_c`; with `g ∈ X²_c` only, `f ⋆ g` need not be in
  `X²_c` (for `c = 1/2`, `f = g = 1_[1,∞) x^{−1/2}(1 + log x)^{−3/4}` gives
  `(f ⋆ g)(x) ≍ x^{−1/2}(log x)^{−1/2}` for large `x`, not in `X²_{1/2}`).
- Negative control: the multiplier is `mellin g` on the same line `Re s = c`, not the Parseval
  pairing `mellin g (1 − s)` of AsymptoticExpansions §8.1. For `f = e^{−x}`, `g = 1_(0,1]`,
  `c = 0.7`, `τ = 0.5`, the product is `Γ(s)/s = 0.481414 − 1.005094i`, while
  `Γ(s)/(1 − s) = 1.421442 + 0.826208i`.

*Needs:* 4.1–4.2; Tau Ceti `TauCeti.mellinConv`, `TauCeti.hasMellin_mellinConv`,
`TauCeti.mellinConv_comm_of_pos`; AnalyticNumberTheoryPartIII §9.1.

## Layer 5: Integral operators with product kernels, and further pairs

### 5.1 Product kernels

Sources: Brychkov–Marichev–Savischenko (BMS) Appendix I, relations 1–4, pp. 557–558, and the
product-kernel formula, p. 559; Paris–Kaminski (3.1.11)–(3.1.15), pp. 83–84; Oberhettinger,
Introduction, pp. 2–4.

**Improper product kernels** (`tendsto_mellin_integral_kernel_mul`). Let `h` be locally integrable
on `(0, ∞)` with bounded partial integrals `∫₀^R y^{s−1} h(y) dy` converging to `H` as `R → ∞`,
let `f ∈ X_{1−Re s}`, and let `x^{Re s − 1} |h(xt) f(t)|` be integrable on `(0, R] × (0, ∞)` for
every `R`. Then `∫₀^R x^{s−1} ∫₀^∞ h(xt) f(t) dt dx → H · mellin f (1 − s)` as `R → ∞`.

Route: Fubini on `(0, R] × (0, ∞)` and `x ↦ x/t` give
`∫₀^∞ t^{−s} f(t) (∫₀^{Rt} y^{s−1} h(y) dy) dt`; dominated convergence with the bounded partial
integrals concludes. When `h ∈ X_{Re s}` the absolutely convergent form is
[AsymptoticExpansions](../AsymptoticExpansions/README.md) §8.1 (Parseval).

The instances are corollaries, stated here and not separately. The cosine and sine transforms
(`h = cos`, `H = Γ(s) cos(πs/2)` on `0 < Re s < 1`; `h = sin`,
`H = π/(2Γ(1 − s) cos(πs/2))` on `−1 < Re s < 1`) take `H` from
[SpecialFunctionsGamma](../SpecialFunctionsGamma/README.md) §3.2; the exponential kernel `e^{ix}`
combines the two. The Hankel kernel `J_ν` takes `H` from
[SpecialFunctionsBessel](../SpecialFunctionsBessel/README.md) §11.2 (DLMF 10.22.43). The Laplace
transform (`h = e^{−x}`, `H = Γ(s)`) and the Stieltjes transform (`f ↦ ∫ f(t)/(x + t) dt`, with
`π/sin(πs)`) are absolutely convergent and need only Tonelli and Tau Ceti's pairs.

**One-sided Hilbert transform** (`exists_tendsto_eLpNorm_mellinConv_pvKernel`). Let `0 < σ < 1`,
`f ∈ X²_σ`, and let the truncated transforms of `f` converge in `L²` to `F` (4.2). Let
`k_ε(u) = (1 − u)⁻¹` for `u ∉ [1 − ε, 1 + ε]` and `0` otherwise, so that
`(f ⋆ k_ε)(x) = ∫ f(t)/(t − x) dt` over `t > 0` with `x/t ∉ [1 − ε, 1 + ε]`. Then as `ε → 0⁺`
the truncated operators `f ⋆ k_ε` converge in `X²_σ` to some `H f ∈ X²_σ`, and the truncated
transforms of `H f` converge in `L²` to `π cot(π(σ + τi)) F(τ)`: the half-line operator
`p.v. ∫₀^∞ f(t)/(t − x) dt` has Mellin multiplier `π cot(πs)` on `X²_σ`. With the kernel
`1/(x − t)` the multiplier is `−π cot(πs)` (stated here and not separately).

Route: for `0 < ε < 1`, `k_ε ∈ X_σ` (`u^{σ−1}/|1 − u|` is integrable at `0` and at `∞` for
`0 < σ < 1`), so 4.3 gives `f ⋆ k_ε ∈ X²_σ` with truncated transforms converging to
`F · mellin k_ε (σ + ·i)`. The transform `mellin k_ε (σ + τi)` is the truncated integral of 5.2's
principal-value pair, which tends to `π cot(π(σ + τi))` as `ε → 0⁺`, and
AnalyticNumberTheoryPartIII §7.2's uniform bounds for truncated Dirichlet integrals bound it
uniformly in `τ` and `ε`. Dominated convergence on the transform side and the isometry of 4.2 make
`f ⋆ k_ε` a Cauchy family in `X²_σ`, and its limit has the stated transform. Almost-everywhere
existence of the principal value is not stated here; it follows by localization from the
almost-everywhere convergence of the Hilbert truncations for `Lᵖ` inputs in
[HilbertTransformAndLittlewoodPaleyTheory](../HilbertTransformAndLittlewoodPaleyTheory/README.md)
§1.2, the part of the integral away from `x` converging absolutely.

**Checks.**

- Cosine kernel, `f(t) = 1/(1 + t²)`: `∫₀^∞ cos(xt)/(1 + t²) dt = (π/2) e^{−x}`, with transform
  `(π/2)Γ(s)`; and `H mellin f (1 − s) = Γ(s) cos(πs/2) · π/(2 cos(πs/2)) = (π/2)Γ(s)`.
- Sine kernel, `f(t) = e^{−t}`: `∫₀^∞ sin(xt) e^{−t} dt = x/(1 + x²)`, and
  `H mellin f (1 − s) = π/(2Γ(1 − s) cos(πs/2)) · Γ(1 − s) = π/(2 cos(πs/2))`; at `s = 0.4 + 0.3i`
  the transform of `x/(1 + x²)` is `1.583124 + 0.505171i`, the same value.
- Negative control: for `f(t) = t/(1 + t²)` the double-integrability hypothesis fails
  (`∫₀^∞ |sin(xt)| t/(1 + t²) dt = ∞`), and the sine instance does not apply as stated.
- Hilbert multiplier: for `f(t) = 1/(1 + t)` (in `X²_σ` for `0 < σ < 1`),
  `p.v. ∫₀^∞ f(t)/(t − x) dt = −log x/(1 + x)` (`−0.2746531` at `x = 3`), whose transform
  `π² cos(πs)/sin²(πs)` is `π cot(πs)` times `mellin f s = π/sin(πs)`. Negative control: the kernel
  `1/(x − t)` changes the sign.
- BMS Appendix I, relation 8, p. 558, has the kernel `1/(t − x)` and prints the multiplier as
  `Γ(s)Γ(1 − s)/(Γ(s + 1/2)Γ(1/2 − s)) = cos(sπ)`. The quotient of Gamma functions is `cot(πs)`,
  not `cos(sπ)`, and both forms lack the factor `π`: the multiplier is `π cot(πs)`.

*Needs:* 1.1, 2.1, 4.2–4.3, 5.2; AsymptoticExpansions §8.1; SpecialFunctionsGamma §3.2;
SpecialFunctionsBessel §11.2; AnalyticNumberTheoryPartIII §7.2. (The remark on almost-everywhere
existence cites HilbertTransformAndLittlewoodPaleyTheory §1.2.)

### 5.2 Three pairs with logarithms and a principal value

Sources: Paris–Kaminski p. 92, with the reflection and differentiation rules (3.1.6)–(3.1.8),
pp. 80–81.

**Principal value** (`tendsto_mellin_inv_one_sub_pv`). For `0 < Re s < 1`,
`∫_{(0,∞) ∖ [1−ε, 1+ε]} x^{s−1}/(1 − x) dx → π cos(πs)/sin(πs)` as `ε → 0⁺`.

**Logarithm** (`hasMellin_log_one_add`). For `−1 < Re s < 0`, `log(1 + x)` lies in `X_{Re s}` and
its transform is `π/(s sin(πs))`.

**Logarithm of a distance** (`hasMellin_log_abs_one_sub`). For `−1 < Re s < 0`, `log|1 − x|` lies
in `X_{Re s}` and its transform is `π cos(πs)/(s sin(πs))`.

Route for the principal value: subtract `x^{s−1}` near `1`, where `(x^{s−1} − 1)/(1 − x)` is
bounded, and use `π/sin(πs)` for `1/(1 + x)` with the reflection `x ↦ 1/x`. Route for
`log(1 + x)`: apply 2.1, whose hypotheses hold on `−1 < Re s < 0` (`log(1 + x)` is smooth, and
`log(1 + x)` and `x/(1 + x)` lie in `X_{Re s}`); `x · (log(1 + x))' = x/(1 + x)` has transform
`π/sin(π(s + 1)) = −π/sin(πs)`, so `mellin (log(1 + x)) s = π/(s sin(πs))`. Route for
`log|1 − x|`: 2.1 does not apply across `x = 1`, where the function is unbounded. Integrate by
parts separately on `(0, 1 − ε]` and `[1 + ε, ∞)`: the end terms at `0` and `∞` vanish on
`−1 < Re s < 0`, the terms at `1 ∓ ε` sum to `((1 − ε)^s − (1 + ε)^s) log ε / s → 0`, and the
remaining integrals are `s⁻¹ ∫ x^s/(1 − x) dx` over the same two pieces, which tend to
`s⁻¹ π cot(π(s + 1)) = π cot(πs)/s` by the principal-value pair at `s + 1`. No value divides by
zero: `sin(πs) ≠ 0` and `s ≠ 0` on the strips.

The remaining entries of the classical table are owned elsewhere and consumed: `e^{−x}` and
`e^{−x²}` are Mathlib's and Tau Ceti's; `(1 + x)^{−a}` and the Beta pair are Tau Ceti's and
[SpecialFunctionsHypergeometric](../SpecialFunctionsHypergeometric/README.md) §6.3; the truncated
exponentials (Cauchy–Saalschütz) and the oscillatory pairs are SpecialFunctionsGamma §§3.1–3.2;
`K_ν` is SpecialFunctionsBessel §11.4 (DLMF 10.43.19) and `J_ν` §11.2, so that
`x^{−ν/2} J_ν(2√x)` and `2K₀(2√x) ↦ Γ(s)²` are substitutions; the pair
`1_(0,1] (log x)^n ↦ (−1)^n n!/s^{n+1}` for `Re s > 0` is Tau Ceti's power-log integral with
`mellin_comp_inv`.

**Checks.**

- At `s = 0.3 + 0.2i`, the principal value is `1.353115 − 2.297011i` and `π cot(πs)` agrees to
  `10^{−8}`; the reversed kernel `1/(x − 1)` gives the opposite sign.
- At `s = −0.4 + 0.3i`, `mellin (log(1 + x)) s = 2.775387 + 3.345986i = π/(s sin(πs))`.
- At `s = −0.4 + 0.3i`, `mellin (log|1 − x|) s = −2.195734 + 4.400915i = π/(s tan(πs))`.
- `∫₀¹ x (log x)² dx = 1/4 = 2!/2³`, the power-log pair at `n = 2`, `s = 2`.

*Needs:* 2.1; Tau Ceti's power-log integral; SpecialFunctionsGamma §§3.1–3.2;
SpecialFunctionsBessel §§11.2, 11.4; SpecialFunctionsHypergeometric §6.3.

## Layer 6: Lattice sums and `ζ`

### 6.1 Müntz's formula

Sources: Paris–Kaminski (4.1.1)–(4.1.4), p. 118, and (4.1.11), p. 120; Sneddon (4-7-6), p. 284;
Bertrand–Bertrand–Ovarlez in Poularikas, (12.161)–(12.165), p. 12-16 (the harmonic-sum rule
only).

The harmonic-sum rule `mellin (Σ λ_k f(μ_k x)) s = (Σ λ_k μ_k^{−s}) mellin f s`, under absolute
convergence of `Σ |λ_k| μ_k^{−Re s}`, is Tau Ceti's
(`TauCeti/Analysis/MellinTransform/Series.lean`);
with `λ_k = 1`, `μ_k = k` it gives `ζ(s) mellin f s` for `Re s > 1`, and with `λ_k = (−1)^{k−1}`
the factor `(1 − 2^{1−s}) ζ(s)`.

**Müntz's formula** (`riemannZeta_mul_mellin_eq_integral`). Let `f` be of bounded variation on
`(0, ∞)` with `f(x) = O(x^{−b})`, `b > 1`, as `x → ∞`. Then for `0 < Re s < 1`,
`x^{s−1} (Σ_{n≥1} f(nx) − mellin f 1/x)` is integrable on `(0, ∞)` and its integral is
`ζ(s) mellin f s`.

Route: bounded variation gives `|x Σ f(nx) − ∫₀^∞ f| ≤ x · Var f`, so the bracket is bounded near
`0`, and it is `O(1/x)` at `∞`; this gives integrability on `0 < Re s < 1`. For `1 < Re s < b`
the Tau Ceti harmonic sum gives `ζ(s) mellin f s = ∫ x^{s−1} Σ f(nx) dx`; split at `x = 1`, move
`mellin f 1 ∫₁^∞ x^{s−2} = mellin f 1/(1 − s)` across, and continue both sides by the identity
theorem. Paris–Kaminski derive the formula formally and assume `f(x) = f(0⁺) + O(x^α)` near `0`;
bounded variation alone suffices.

**Checks.**

- `f = e^{−x}`, `s = 1/2`: `ζ(1/2)Γ(1/2) ≈ −2.5884110` and
  `∫₀^∞ x^{−1/2}(1/(e^x − 1) − 1/x) dx` agree; at `s = 1/2 + 2i` both are
  `0.0207326 − 0.0546533i`.
- `f = 1_(0,1]`: `Σ f(nx) = ⌊1/x⌋` and `mellin f s = 1/s`, so
  `∫₀^∞ x^{s−1}(⌊1/x⌋ − 1/x) dx = ζ(s)/s`; at `s = 1/2` both are `−2.9207090` (the sum truncated at
  `n = 2·10^5` agrees to `10^{−8}`). This `f` is discontinuous, so a continuity hypothesis would
  exclude a classical case.
- Negative control: at `s = 1` the integrand `x^0(⌊1/x⌋ − 1/x)` is not integrable at `∞`
  (`∫₁^∞ dx/x` diverges), so `Re s < 1` cannot be dropped.

*Needs:* 1.2, 3.1; Tau Ceti's harmonic sums; Mathlib `riemannZeta`, `BoundedVariationOn`.

### 6.2 Continued pairs for `ζ`

Sources: Paris–Kaminski (4.1.3), p. 118, and (4.1.5)–(4.1.7), p. 119; Sneddon (4-7-12), p. 285.

The pair `1/(e^x − 1) ↦ Γ(s) ζ(s)` for `Re s > 1` is Tau Ceti's
(`TauCeti/Analysis/SpecialFunctions/IncompleteGamma/IncompleteZeta.lean`), and the Jacobi theta
pair `θ₃(0 | ix²) − 1 ↦ π^{−s/2} Γ(s/2) ζ(s)` is
[SpecialFunctionsTheta](../SpecialFunctionsTheta/README.md) §3.3.

**First continuation** (`hasMellin_one_div_exp_sub_one_sub_inv`). For `0 < Re s < 1`,
`1/(e^x − 1) − 1/x` lies in `X_{Re s}` with transform `Γ(s) ζ(s)`.

**Second continuation** (`hasMellin_one_div_exp_sub_one_sub_inv_add_half`). For `−1 < Re s < 0`,
`1/(e^x − 1) − 1/x + 1/2` lies in `X_{Re s}` with transform `Γ(s) ζ(s)`.

**Fermi pair** (`hasMellin_one_div_exp_add_one`). For `Re s > 0`, `s ≠ 1`, `1/(e^x + 1)` lies in
`X_{Re s}` with transform `(1 − 2^{1−s}) Γ(s) ζ(s)`.

Route: the first continuation is Müntz's formula 6.1 with `f = e^{−x}`. For the second, apply 8.1
to `1/(e^x − 1) ∼ x^{−1} − 1/2 + x/12 − ⋯` with `N = 2`: on `−1 < Re s < 0` the continuation is
`mellin (1_(0,1](f − 1/x + 1/2)) s + 1/(s − 1) − 1/(2s) + mellin (1_(1,∞) f) s`, and
`∫₁^∞ x^{s−2} dx = −1/(s − 1)` and `∫₁^∞ x^{s−1}/2 dx = −1/(2s)` turn it into the transform of
`f − 1/x + 1/2` over `(0, ∞)`; the continuation is `Γ(s)ζ(s)` by uniqueness. The Fermi pair is the
alternating harmonic sum for `Re s > 1`, continued by the identity theorem; at `s = 1` the factor
`1 − 2^{1−s}` vanishes and Mathlib's `riemannZeta 1` is a junk value, so `s = 1` is excluded.

**Checks.**

- `Γ(−1/2) ζ(−1/2) ≈ 0.7369375` and `∫₀^∞ x^{−3/2}(1/(e^x − 1) − 1/x + 1/2) dx` agree to `10^{−20}`.
- `∫₀^∞ x/(e^x + 1) dx = π²/12 ≈ 0.8224670 = (1 − 2^{−1}) Γ(2) ζ(2)`.
- Negative control: at `s = 1`, `∫₀^∞ dx/(e^x + 1) = log 2 ≈ 0.6931472`, while the formula with
  Mathlib's junk value gives `(1 − 1) · 1 · riemannZeta 1 = 0`.

*Needs:* 6.1, 8.1; Tau Ceti's Bose pair; SpecialFunctionsTheta §3.3.

## Layer 7: Ramanujan's master theorem

### 7.1 The master theorem

Sources: Paris–Kaminski (3.1.16), p. 84, and the counterexample on p. 85. Paris–Kaminski state
Hardy's conditions in sector form (holomorphy in `|arg s| ≤ α` with `π/2 ≤ α < π` and exponential
type below `π`); the statement and route here use the half-plane form below instead.

**Master theorem** (`ramanujan_master_theorem`). Let `0 < δ < 1`, `A < π`, and let `φ` be
holomorphic on `Re z > −δ` with `|φ(z)| ≤ C e^{P Re z + A|Im z|}` there. Then there is `F`,
holomorphic on the part of the slit plane where `|arg x| < π − A`, with
`F(x) = Σ_{k≥0} φ(k)(−x)^k` for `0 < x < e^{−P}`, and for `0 < Re s < δ` the Mellin transform of
`F` on `(0, ∞)` converges absolutely to `π φ(−s)/sin(πs)`.

Route: define `F` as the inverse transform of `π φ(−s)/sin(πs)` on `Re s = δ/2`; the growth
bound and `|1/sin(π(σ + τi))| ≍ e^{−π|τ|}` give exponential decay on lines, hence holomorphy in the
sector by rotating `x`. For `0 < x < e^{−P}`, shift the line left across the poles at
`s = −k` with residues `φ(k)(−x)^k` (AsymptoticExpansions §8.2) to obtain the series; 3.2 gives
the transform.

**Checks.**

- `φ(z) = 1/Γ(z + 1)` with `δ = 1/2`, `P = 0`, `A = π/2` and a suitable `C` (on `Re z = −x`,
  `|1/Γ(1 + z)| ≍ |Im z|^{x−1/2} e^{π|Im z|/2}`, so `A = π/2` needs `δ ≤ 1/2`): `F(x) = e^{−x}` and
  `π/(sin(πs) Γ(1 − s)) = Γ(s)`.
- `φ(z) = 1/(z + 1)`: `F(x) = log(1 + x)/x`, and at `s = 1/2`,
  `∫₀^∞ x^{−3/2} log(1 + x) dx = 2π = π/(sin(π/2) · (1 − 1/2))`.
- Negative control: `φ(z) = sin(πz)` has `φ(k) = 0`, so the series gives `F = 0`, while
  `π φ(−s)/sin(πs) = −π`. Here `|φ(z)| ≍ e^{π|Im z|}`, so `A = π` and the hypothesis `A < π` fails.

*Needs:* 1.2, 3.2; AsymptoticExpansions §8.2. (The first Check uses the two-sided rate for `Γ` of
ZerosOfLFunctions §1.3.)

## Layer 8: Singular expansions and the asymptotics of inverse transforms

### 8.1 Continuation from an expansion with logarithmic terms

Sources: Paris–Kaminski (3.2.3), p. 86, Lemma 3.3, p. 87, and (3.2.4)–(3.2.5), p. 88.

[AsymptoticExpansions](../AsymptoticExpansions/README.md) §8.3 continues the transform from
expansions `f(x) ∼ Σ a_k x^{α_k}` at `0⁺` with strictly increasing `Re α_k` and no logarithms.
Tau Ceti implements that case (`TauCeti/Analysis/MellinTransform/Continued.lean`). This section
owns the logarithmic case.

**Continuation with logarithms** (`exists_meromorphic_mellin_continuation`). Let `f` be locally
integrable on `(0, ∞)`, `f(x) = O(x^{−b'})` at `∞` for every `b' < b`, and
`f(x) ∼ Σ A_k x^{a_k} (log x)^{n_k}` as `x → 0⁺` (an `Asymptotics.HasAsymptoticExpansion` with these
scale functions), with `Re a_k` non-decreasing to `∞` and `−Re a_0 < b`. Among terms with equal
`Re a_k` the expansion fixes the order: higher powers of the logarithm come first. Then there is
`G`, meromorphic on `Re s < b`, equal to `mellin f` on `−Re a_0 < Re s < b` and holomorphic off the
points `−a_k`, such that for every `N`, on `−Re a_N < Re s < b` off the poles,
`G(s) = mellin (1_(0,1] (f − Σ_{k<N} A_k x^{a_k} (log x)^{n_k})) s` plus
`Σ_{k<N} A_k (−1)^{n_k} n_k!/(s + a_k)^{n_k+1}` plus `mellin (1_(1,∞) f) s`. The middle sum displays
the principal parts: a term `x^{a}(log x)^{n}` gives a pole of order `n + 1` at `−a`.

Route: `∫₀¹ x^{s+a−1}(log x)^n dx = (−1)^n n!/(s + a)^{n+1}` for `Re(s + a) > 0` (Tau Ceti's
power-log integral after `x ↦ 1/x`); the first term converges on `−Re a_N < Re s` by the expansion,
the last on `Re s < b`. The mirror statement at `∞`, from `f(x) ∼ Σ B_k x^{−b_k}(log x)^{m_k}`,
follows by `mellin_comp_inv` with principal parts `(−1)^{m_k+1} B_k m_k!/(s − b_k)^{m_k+1}`,
stated here and not separately: `f(1/x) ∼ Σ (−1)^{m_k} B_k x^{b_k}(log x)^{m_k}` at `0⁺` gives
`B_k m_k!/(s + b_k)^{m_k+1}`, and `s ↦ −s` gives `B_k m_k!/(b_k − s)^{m_k+1}`.

**Checks.**

- `f = e^{−x} log x`, with `a_k = k`, `n_k = 1`, `A_k = (−1)^k/k!`: `mellin f = Γ'`. At
  `s = −1/2` the formula with `N = 1` gives `−0.1293536 = Γ'(−1/2)`; the principal part `−1/s²`
  with the sign `(−1)^{n_k}` dropped gives `7.8706464`.
- `f = (1 + log x) e^{−x}`: `mellin f = Γ + Γ'`, whose Laurent expansion at `0` is
  `−1/s² + 1/s + ⋯`. The expansion lists `log x` (`k = 0`, `A_0 = 1`, `n_0 = 1`) before `1`
  (`k = 1`, `A_1 = 1`, `n_1 = 0`), since `f = O(1)` fails at `0⁺`; the double pole comes from
  `A_0` and the residue `1` from `A_1`.
- Mirror at `∞`, odd power of the logarithm: `f = 1_(1,∞) x^{−2} log x` (`B_0 = 1`, `b_0 = 2`,
  `m_0 = 1`) has `mellin f s = ∫₀^∞ u e^{(s−2)u} du = 1/(2 − s)²` on `Re s < 2`, coefficient `+1`
  at `(s − 2)^{−2}`, as `(−1)^{m_0+1} = 1` gives; at `s = 1.9` the value is `100`. A principal part
  `−B_0 m_0!/(s − 2)²` would give `−100`.
- The expansion `1/(e^x − 1) ∼ 1/x − 1/2 + x/12 − ⋯` (all `n_k = 0`) gives the simple poles of
  `Γ(s)ζ(s)` at `s = 1`, with residue `1`, and at `s = 0`, with residue `−1/2 = ζ(0)`.

*Needs:* 1.2; Tau Ceti's power-log integral and `Asymptotics.HasAsymptoticExpansion`;
AsymptoticExpansions §8.3; Mathlib `mellin_comp_inv`.

### 8.2 The expansion of an inverse transform from its poles

Sources: Oberhettinger, Introduction, Theorem 2, pp. 8–9 (and Theorem 1, pp. 7–8, for the mirror
statement as `x → 0⁺`); Paris–Kaminski §5.1, pp. 179–180.

[AsymptoticExpansions](../AsymptoticExpansions/README.md) §8.2 shifts the line under absolute
integrability on both lines, and Tau Ceti implements the shift and the `o(x^{−β})` bound for an
integrable far line (`TauCeti/Analysis/MellinTransform/LineShift.lean`,
`TauCeti/Analysis/MellinInversion.lean`). This section owns the form in which the far line carries
only an improper integral.

**Asymptotics from the poles** (`isLittleO_mellinInv_add_sum_residue`). Let `F` be holomorphic on
`c ≤ Re s ≤ β` except at a finite set `P` of poles with `c < Re p < β`, with `F(σ + τi) → 0` as
`|τ| → ∞` uniformly in `σ ∈ [c, β]`, `F` integrable on `Re s = c`, and the truncated integrals
`∫_{−T}^{T} x^{−τi} F(β + τi) dτ` converging uniformly for `x ≥ X > 0`. Then
`mellinInv c F x + Σ_{p∈P} Res_{s=p}(x^{−s} F(s)) = o(x^{−β})` as `x → ∞`.

**Residue structure** (`residue_cpow_neg_mul_eq`). At a pole `p` of order `k` of `F`,
`Res_{s=p}(x^{−s} F(s)) = x^{−p} Q(log x)` for `x > 0`, with a polynomial `Q` of degree less than
`k` that does not depend on `x`.

Route: Cauchy's theorem on the rectangles `c ≤ Re s ≤ β`, `|Im s| ≤ T`, with the horizontal sides
vanishing by the uniform decay; the far-line term is `x^{−β}(2π)⁻¹ L(x)` with `L` the uniform
limit. Given `η > 0`, uniform convergence gives `T` with the tail beyond `T` below `η` for all
`x ≥ X`; on `[−T, T]` the function `τ ↦ F(β + τi)` is continuous, so
`∫_{−T}^{T} e^{−iτ log x} F(β + τi) dτ → 0` as `x → ∞` by the Riemann–Lebesgue lemma. Hence
`L(x) → 0`. For the residues expand `x^{−s} = x^{−p} e^{−(s−p) log x}` against the principal part
of `F`.

**Checks.**

- `F(s) = π/sin(πs)`, `c = 1/2`, `β = 5/2`: `mellinInv c F x = 1/(1 + x)`, the poles `1, 2` carry
  residues `−x^{−1}` and `x^{−2}` of `x^{−s}F(s)`, and
  `1/(1 + x) − 1/x + 1/x² = 1/(x²(1 + x))`; `x^{5/2}` times it is `0.28748`, `0.09901`, `0.03159`
  at `x = 10, 100, 1000`.
- Residue structure, `F = Γ²` at `0` (order `2`): `Res(x^{−s}Γ(s)², 0) = −log x − 2γ`, a polynomial
  of degree `1` in `log x`; at `x = 3` both sides are `−2.2530436`.
- Negative control: the sign. Shifting to the right crosses the poles clockwise, so the residues
  are added to `mellinInv c F x`; with the opposite sign the first Check would give
  `1/(1 + x) + 1/x − 1/x² ∼ 2/x`, not `o(x^{−5/2})`.

*Needs:* 1.2, 3.2; Tau Ceti `TauCeti.Contour.residue`; AsymptoticExpansions §8.2; Mathlib's
`integral_boundary_rect_eq_zero_of_differentiableOn` and Riemann–Lebesgue lemma.

## Downstream consumers

- MellinBarnesIntegralsMeijerGAndFoxH consumes only the transform-side inversion of 3.2; it names
  8.2 and Müntz's formula of 6.1 as neighbouring results without using them.
- FractionalIntegralsAndAbelIntegralEquations uses the spaces `X_c` of 1.1 and the convolution
  theorem with its norm bound of 4.3 (and the integral rule of 2.1 in a Check).
- StieltjesTransform takes the Mellin form of the Stieltjes kernel and the one-sided Hilbert
  multiplier from 5.1–5.2.
- FourierCosineSineAndHankelTransforms uses the polarized Plancherel identity of 4.1 and the
  product kernels of 5.1.
- The Mellin form of the Kontorovich–Lebedev transform on `L_{ν,2}` rests on the transform on
  `X²_c` of 4.2.

## Scope and ownership

Owned here: the weighted norm, its finiteness criterion and the bound on a line (1.1); the
derivatives on a bare strip (logarithm rule), uniform decay and sectorial decay (1.2), holomorphy
being ProbabilisticAndMetricNumberTheoryPartII §2.5 in Mellin form; the derivative rules for locally
absolutely continuous functions and the integral rule (2.1); the Mellin derivative and
Mellin–Sobolev spaces, on and off the line (2.2); inversion almost everywhere, uniqueness from an
accumulation point and transform-side inversion (3.1–3.2); the `L²` identity with the
Lebesgue-integral transform on `X_c ∩ X²_c`, the identification of the transform and its inverse on
`X²_c` with limits in mean of truncations, and the `X²_c ⋆ X_c` convolution with its norm bound
(4.1–4.3); improper product kernels, the one-sided Hilbert transform on `X²_σ` and the three pairs
of 5.2 (5.1–5.2); Müntz's formula, the continued Bose pairs and the Fermi pair (6.1–6.2);
Ramanujan's master theorem (7.1); continuation with logarithmic terms and the asymptotics of inverse
transforms with an improper far line (8.1–8.2).

Consumed and not restated: Mathlib's transform, inverse transform, dilation, power and reflection
rules and inversion at continuity points; Tau Ceti's strip convexity and strip bound, logarithmic
substitution, uniqueness on one line, `L¹` Fourier inversion and `L¹ ∩ L²` Plancherel identity,
harmonic sums, Bose pair, power-log integral, Mellin convolution and its transform, the line case of
transform-side inversion, the line shift and `o(x^{−β})` bound for an integrable far line, and the
continued transforms without logarithms; the Parseval formula, line shifting under absolute
integrability and continued transforms without logarithms of AsymptoticExpansions §§8.1–8.3;
holomorphy of two-sided Laplace transforms on strips and its Mellin adapter of
ProbabilisticAndMetricNumberTheoryPartII §2.5; principal-value inversion and the Mellin convolution
API of AnalyticNumberTheoryPartIII §§7.3 and 9.1; the unitary map on `L²(dx/x)` (with its Plancherel
identity and surjectivity, moved to every weight `c` in 4.2) and the derivative rule for compactly
supported `C¹` functions of SpecialFunctionsAffineHeisenbergGroups §1.1; the smooth weighted
Plancherel identity and its closure of EllipticProblemsOnNonsmoothDomains §5.2; the special-function
pairs of SpecialFunctionsGamma §§3.1–3.2, SpecialFunctionsBessel §§11.2 and 11.4,
SpecialFunctionsHypergeometric §6.3 and SpecialFunctionsTheta §3.3. Not owned here: the
almost-everywhere existence of the one-sided Hilbert transform as a principal value, which follows
from HilbertTransformAndLittlewoodPaleyTheory §1.2 by localization.

## Exact supplier contracts

### From Mathlib

- `mellin`, `MellinConvergent`, `HasMellin`, `mellinInv`, `Complex.VerticalIntegrable`.
- `mellin_comp_mul_left`, `mellin_cpow_smul`, `mellin_comp_inv`, `mellin_comp_rpow`: dilation,
  power, reflection and `f(x^a)` rules.
- `mellin_eq_fourier`: the transform on a line as a Fourier transform; `mellinInv_mellin_eq`:
  inversion at continuity points; `mellin_differentiableAt_of_isBigO_rpow`.
- `AbsolutelyContinuousOnInterval`, `BoundedVariationOn`,
  `AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq`,
  `integral_boundary_rect_eq_zero_of_differentiableOn`,
  `MeasureTheory.Lp.fourierTransformₗᵢ`.

### From Tau Ceti

- `TauCeti.mellinConv`, `TauCeti.hasMellin_mellinConv` (convolution theorem under absolute
  convergence at `Re s`), `TauCeti.mellinConv_comm_of_pos`; `TauCeti.Contour.residue`;
  `Asymptotics.HasAsymptoticExpansion`.
-  By path and content, in modules this roadmap does not import:
  `TauCeti/Analysis/MellinTransform/StripBounds.lean` (convexity of the convergence set and the
  bound on closed strips); `TauCeti/Analysis/MellinTransform/Basic.lean` (logarithmic substitution);
  `TauCeti/Analysis/MellinTransform/Uniqueness.lean` (uniqueness on one line);
  `TauCeti/Analysis/Fourier/L1Inversion.lean` and `TauCeti/Analysis/Fourier/LpSpace.lean` (`L¹`
  inversion a.e., `L¹ ∩ L²` Plancherel); `TauCeti/Analysis/MellinTransform/Series.lean` (harmonic
  sums); `TauCeti/Analysis/MellinTransform/PowerLog.lean`
  (`∫₁^∞ y^p (log y)^k dy = k!/(−(p + 1))^{k+1}` for `Re p < −1`);
  `TauCeti/Analysis/SpecialFunctions/IncompleteGamma/IncompleteZeta.lean` (the Bose pair for
  `Re s > 1`); `TauCeti/Analysis/MellinInversion.lean` (line case of transform-side inversion,
  continuity and bound of `mellinInv`, `o` bounds);
  `TauCeti/Analysis/MellinTransform/LineShift.lean` and
  `TauCeti/Analysis/MellinTransform/Continued.lean`.

### From AsymptoticExpansions

- §8.1: for `I(x) = ∫₀^∞ f(t) h(xt) dt`, `mellin I z = mellin f (1 − z) mellin h z` on a common
  strip of absolute convergence, and the inversion of `I` at continuity points.
- §8.2: the line shift with residues under absolute integrability on both lines and uniform
  decay on the strip.
- §8.3: continued transforms from power expansions without logarithms, strictly increasing
  exponents.

### From ProbabilisticAndMetricNumberTheoryPartII

- §2.5: for `f : ℝ → V` (`V` a complex Banach space), holomorphy of the two-sided Laplace
  transform on `a < Re s < b` when `t ↦ sup_{σ∈[c,d]} e^{−σt} ‖f(t)‖` is integrable for each compact
  `[c, d] ⊂ (a, b)`; and the Mellin adapter: with `g(u) = f(log u)`, the two-sided transform of `f`
  at `s` converges to `z` exactly when `MellinConvergent g (−s)` and `mellin g (−s) = z`.

### From AnalyticNumberTheoryPartIII

- §7.2: the uniform bound on truncated Dirichlet integrals (route of the one-sided Hilbert
  transform in 5.1).
- §7.3: principal-value Mellin inversion at points of bounded variation and at Dini points.
- §9.1: the Mellin convolution and its transform under absolute convergence.

### From SpecialFunctionsAffineHeisenbergGroups

- §1.1: the unitary map `L²(dx/x) → L²(ℝ)` extending `f ↦ (2π)^{−1/2} mellin f (i·)` from
  continuous functions with compact support in `(0, ∞)`; the derivative rule for compactly
  supported `C¹` functions.

### From EllipticProblemsOnNonsmoothDomains

- §5.2: the weighted Plancherel identity for smooth compactly supported, Hilbert-valued functions
  and its closure.

### From HilbertTransformAndLittlewoodPaleyTheory

- §1.2: for UMD targets, in particular `ℂ`, the truncations `π⁻¹ ∫_{ε<|t|<R} f(x − t) dt/t` of
  `f ∈ Lᵖ` converge in `Lᵖ` and almost everywhere (the remark on almost-everywhere existence in 5.1
  only).

### From SpecialFunctionsGamma

- §3.1: Cauchy–Saalschütz, `Γ(z) = ∫₀^∞ t^{z−1}(e^{−t} − Σ_{k≤n} (−t)^k/k!) dt` for
  `−n − 1 < Re z < −n`.
- §3.2: `∫₀^R t^{z−1} cos t dt → Γ(z) cos(πz/2)` for `0 < Re z < 1` and
  `∫₀^R t^{z−1} sin t dt → π/(2Γ(1 − z) cos(πz/2))` for `−1 < Re z < 1`.

### From SpecialFunctionsBessel

- §11.2: the Mellin transform of `J_ν` (DLMF 10.22.43).
- §11.4: `∫₀^∞ t^{μ−1} K_ν(t) dt = 2^{μ−2} Γ((μ − ν)/2) Γ((μ + ν)/2)` for `|Re ν| < Re μ`.

### From SpecialFunctionsHypergeometric and SpecialFunctionsTheta

- SpecialFunctionsHypergeometric §6.3: the Mellin–Barnes form of the Beta integral and of
  `(1 + u)^{−a}`.
- SpecialFunctionsTheta §3.3: `mellin (θ₃(0 | ix²) − 1) s = π^{−s/2} Γ(s/2) ζ(s)` for `Re s > 1`.

### From ZerosOfLFunctions

- §1.3: `log|Γ(σ + it)| = (σ − 1/2) log|t| − π|t|/2 + log(2π)/2 + O(1/|t|)` uniformly on compact
  `σ`-intervals (Checks of 1.2 and 7.1).

## Beyond this roadmap

- Mellin transforms on `X^p_c` for `1 < p < 2` (Hausdorff–Young, BBMS §7.2) and the Mellin
  distance of BBMS Chapter 10.
- Mellin–Paley–Wiener theorems and Mellin bandlimited functions (BBMS Chapter 8), the
  Mellin–Poisson summation formula (BBMS §6.9, p. 191) and exponential sampling.
- The oscillatory growth bound for continued transforms of functions with oscillatory expansions
  at `∞` (Paris–Kaminski Lemma 3.3, p. 87, which refers to Bleistein–Handelsman).
- Mellin transforms of distributions and of functions of several variables.

## Prior formalization

- **lean-SFIT** (commit `33d8c89`, module paths under `SFIT/Mellin/`, with lean-DLMF at `0347ccb2`),
  proved without `sorry` in the declaration and the results it uses: 1.1 in
  `Basic/WeightedNorm.lean`; 1.2 in `Analytic.lean` and `RayRotation.lean` (sectorial decay as two
  theorems); 2.1 in `Operational.lean`; the definitions of 2.2 in `Basic/MellinDeriv.lean`;
  inversion almost everywhere and uniqueness of 3.1 in `Inversion.lean`; the identity of 4.1 in
  `Plancherel.lean`; product kernels of 5.1 and the cosine and sine instances (with an extra
  hypothesis `f ∈ X_1`) in `Relations.lean`; the power-log pair in `Pairs.lean`; the Fermi pair and
  the harmonic sums of 6.1–6.2 in `Dirichlet.lean`; the master theorem of 7.1 in `Ramanujan.lean`.
  Stated with `sorry` there: the theorems of 2.2, 3.2 and 4.2, `log|1 − x|`, Müntz's formula, the
  two continued Bose pairs, and 8.1–8.2. lean-SFIT has no counterpart of 4.3.
- **lean-DLMF** (commit `0347ccb2`): holomorphy on the strip, the Riemann–Lebesgue limit and
  principal-value Mellin inversion in
  `DLMF/AlgebraicAnalytic/Transforms/MellinHilbertStieltjes.lean`; the principal-value pair
  `(1 − x)⁻¹ ↦ π cot(πs)` and the pair for `log(1 + ax)` in
  `DLMF/AlgebraicAnalytic/Transforms/MellinTable.lean`; the Fermi pair in
  `DLMF/Zeta/IntegralReps/ExponentialKernels.lean`; a Mellin–Parseval formula and uniqueness from
  a vanishing transform in `DLMFMathlib`; the continued transforms without logarithms and their
  residues, and line shifting with absolute integrability on the far line, in
  `DLMF/AsymptoticApproximations` and `DLMFMathlib/Analysis/Complex/VerticalResidues`.
- **lean-codes** (commit `d8d7311`): a proof of Ramanujan's master theorem for the inverse
  transform of `π φ(−s)/sin(πs)` (series and Mellin pair, without the sectorial extension), in
  `ToMathlib/Analysis/SpecialFunctions/RamanujanMaster.lean`.

## References

- C. Bardaro, P. L. Butzer, I. Mantellini, G. Schmeisser, *Mellin Analysis, Transform Theory, and
  Applications*, Birkhäuser, 2025. Chapters 3, 6 and 7.
- R. B. Paris, D. Kaminski, *Asymptotics and Mellin–Barnes Integrals*, Encyclopedia of
  Mathematics and its Applications 85, Cambridge University Press, 2001. Chapters 3–5.
- I. N. Sneddon, *The Use of Integral Transforms*, McGraw-Hill, 1972. Chapter 4.
- F. Oberhettinger, *Tables of Mellin Transforms*, Springer, 1974. Introduction.
- Yu. A. Brychkov, O. I. Marichev, N. V. Savischenko, *Handbook of Mellin Transforms*, CRC Press,
  2019. Appendix I.
- J. Bertrand, P. Bertrand, J.-P. Ovarlez, The Mellin transform, in A. D. Poularikas (ed.),
  *Transforms and Applications Handbook*, 3rd ed., CRC Press, 2010. Chapter 12.
