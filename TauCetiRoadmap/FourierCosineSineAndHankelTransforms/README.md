# Roadmap: Integral Transforms: Fourier Cosine, Sine and Hankel Transforms

**Summary.** This roadmap develops the transforms of functions on the half-line `(0, ∞)` whose
kernels are `cos`, `sin` and the Bessel function `J_ν`. For the Fourier cosine and sine transforms,
normalized so that each is its own inverse, it proves the bridge to the Fourier transform of the
even and odd extensions, pointwise inversion at points of bounded variation, the agreement of their
unitary extensions to `L²(0, ∞)` with the integrals, the cosine convolution theorem and the
exponential and Cauchy pairs for complex parameters. For the Hankel transform
`H_ν f(k) = ∫₀^∞ f(r) J_ν(kr) r dr` it proves, for `ν ≥ −1/2` and `r^{1/2} f` integrable, absolute
convergence with a bound and continuity, pointwise inversion at points of bounded variation, and the
Parseval relation; the derivative rule and the transform of the Bessel operator with explicit
boundary conditions; the Laplace-type integral of `r^{μ−1} e^{−ar}` in Ferrers form; and the
Weber–Schafheitlin integral of `J_μ(at) J_ν(bt) t^{−λ}` for unequal arguments, as an improper
integral down to `Re λ > −1`. It builds the Hankel translation for `ν > −1/2`: the triangle kernel,
the product formula, the translation operator with its transform rule and its contraction on `L^p`,
the convolution written through the translation, the convolution theorem and Young's inequality. It
ends with the finite Hankel transform on `(0, a)` and its rule for the Bessel operator at the zeros
of `J_ν`.

The roadmap is a synthesis of several sources: Debnath and Bhatta for the cosine and sine transforms
and the operational rules, Sneddon and Lebedev for the Hankel transform and its finite form,
Upadhyay and Maurya for the Hankel translation, and the tables of Oberhettinger and of Erdélyi et
al. for the two integrals of Layer 4. The Hankel transform itself is the definition of
[SpecialFunctionsMotionGroupsBessel](../SpecialFunctionsMotionGroupsBessel/README.md) §5.2, which
owns its inversion and Plancherel theorems on smooth compactly supported functions and its unitary
extension to `L²(r dr)`; the Bessel functions, their bounds, recurrences and integrals are
[SpecialFunctionsBessel](../SpecialFunctionsBessel/README.md)'s. The Fourier cosine and sine
transforms on `L²` are that unitary extension at `ν = −1/2` and `ν = 1/2`, and pointwise inversion
is [AnalyticNumberTheoryPartIII](../AnalyticNumberTheoryPartIII/README.md) §7.3.

## How to read the build

Layer 1 is the Fourier cosine and sine transforms: the bridge to the Fourier transform (1.1),
inversion (1.2), `L²` (1.3), convolution (1.4) and pairs (1.5). Layer 2 is the Hankel transform on
`r^{1/2} L¹`: the kernel bound with absolute convergence (2.1), inversion (2.2) and the Parseval
relation (2.3). Layer 3 is the operational calculus: scaling, recurrence and derivative (3.1) and
the Bessel operator (3.2). Layer 4 computes two integrals in closed form: the Ferrers form of the
Laplace-type integral (4.1) and the Weber–Schafheitlin integral (4.2), with the radial pairs that
come from the Fourier transform (4.3). Layer 5 is the Hankel translation: the normalized kernel, the
measure, the triangle kernel, the translation and the convolution (5.1), the product formula (5.2),
and the rules of the translation, its relation to the convolution, the convolution theorem and
Young's inequality (5.3). Layer 6 is the finite Hankel transform (6.1).

The layers are in build order: each layer needs only earlier layers and the suppliers, with one
exception. 1.3 uses the orders `±1/2` of 2.1, which rest on the closed forms of `J_{∓1/2}` and on
nothing of Layer 1.

## Conventions

- **Fourier transform.** Mathlib's `𝓕 f ξ = ∫ e^{−2πixξ} f(x) dx` on `ℝ`.
- **Cosine and sine transforms.** `fourierCos f ξ = 2 ∫₀^∞ f(x) cos(2πxξ) dx` and
  `fourierSin f ξ = 2 ∫₀^∞ f(x) sin(2πxξ) dx` for `f : ℝ → ℂ`, of which only the values on `(0, ∞)`
  matter. With the even extension `f_e(x) = f(|x|)` and the odd extension `f_o(x) = sign(x) f(|x|)`,
  `𝓕 f_e = fourierCos f` and `𝓕 f_o = −i fourierSin f` (1.1). Debnath and Bhatta write
  `F_c(k) = (2/π)^{1/2} ∫₀^∞ f(x) cos(kx) dx`; then `F_c(k) = (2π)^{−1/2} fourierCos f (k/(2π))`,
  and likewise for the sine. Their formulas are quoted after this rescaling.
- **Bessel functions.** `Complex.besselJ ν z` is Mathlib's `J_ν(z)`, the principal branch, and
  `Complex.Gamma` is Mathlib's `Γ`. On `(0, ∞)` all powers are principal: `((r : ℝ) : ℂ) ^ s` is
  `e^{s log r}`. `J_ν` for real `ν` and `x > 0` is real-valued.
- **Hankel transform.** `hankelTransform ν f k = ∫₀^∞ f(r) J_ν(kr) r dr`, the definition of
  SpecialFunctionsMotionGroupsBessel §5.2 copied verbatim, for complex `ν`. It is a Bochner integral
  and is `0` where the integrand is not integrable, so every statement carries an integrability
  hypothesis or a limit of truncated integrals. Sneddon and Lebedev use the same kernel `J_ν(kr) r`;
  Upadhyay and Maurya use the symmetric kernel `(kr)^{1/2} J_ν(kr)`, which is `H_ν` applied to
  `r^{−1/2} f` and multiplied by `k^{1/2}`.
- **Hypergeometric functions.** `Complex.regularizedGaussHGFun a b c z` is Mathlib's regularized
  Gauss function `𝐅(a, b; c; z) = F(a, b; c; z)/Γ(c)`, the sum of its series, used only for
  `|z| < 1`; `Complex.regularizedHGFun 0 {c} z` is the regularized `₀𝐅₁(; c; z)`. With `1/Γ` read as
  entire, nothing is excluded at nonpositive integer `c`. Mathlib's `Γ` vanishes at its poles, so a
  quotient by `Γ` at a pole is `0`, which is the value of the entire `1/Γ` there.
- **Bounded variation.** `BoundedVariationOn f (Set.Icc a b)` is Mathlib's bounded variation of a
  complex function on an interval; at a point of local bounded variation the one-sided limits
  `f(x⁻)`, `f(x⁺)` exist, and the theorems take them as hypotheses.

## Layer 1: the Fourier cosine and sine transforms

### 1.1 Definitions and the bridge to `𝓕`

- **The transforms** (`fourierCos`, `fourierSin`): as in the Conventions (Debnath–Bhatta (2.13.1),
  (2.13.3), p. 98, rescaled).
- **The bridge** (`fourierCos_eq_fourier`, `fourierSin_eq_fourier`): for `f` integrable on `(0, ∞)`,
  `fourierCos f ξ = 𝓕 f_e(ξ)` and `fourierSin f ξ = i 𝓕 f_o(ξ)`.
- **Bounds and decay** (prose): for `f` integrable on `(0, ∞)`, `fourierCos f` and `fourierSin f`
  are continuous, bounded by `2 ∫₀^∞ |f|`, and tend to `0` at infinity; `fourierCos f` is even and
  `fourierSin f` is odd in `ξ`. This is the bridge composed with the operator `L¹ → C₀` of
  FourierTransformPositivityInversionAndClassicalPairs (§1.1).
- **Dilation** (prose): `fourierCos (f(c ·)) ξ = c⁻¹ fourierCos f (ξ/c)` for `c > 0`, and the same
  for the sine (Debnath–Bhatta, Theorem 2.14.1, (2.14.1), p. 101), by the substitution
  `integral_comp_mul_left_Ioi`.

*Proof route.* Split `∫_ℝ` at `0` and fold the negative half-line onto the positive one:
`e^{−2πixξ} + e^{2πixξ} = 2 cos(2πxξ)` for the even extension and
`e^{−2πixξ} − e^{2πixξ} = −2i sin(2πxξ)` for the odd one.

*Needs:* Mathlib `integral_comp_mul_left_Ioi`; FourierTransformPositivityInversionAndClassicalPairs
§1.1.

**Checks.**
- `fourierCos (e^{−2πx}) (1/2) = 1/(π (1 + 1/4)) = 0.254648`, from 1.5 at `a = 1`.
- `fourierCos 1_(0,1) (1/4) = 2 ∫₀¹ cos(πx/2) dx = 4/π = 1.273240`, and
  `fourierSin 1_(0,1) (1/4) = 2 ∫₀¹ sin(πx/2) dx = 4/π` as well, while
  `fourierSin 1_(0,1) (1/2) = 2 ∫₀¹ sin(πx) dx = 4/π`.
- `fourierSin f 0 = 0` for every `f`, while `fourierCos f 0 = 2 ∫₀^∞ f`.
- Negative control (junk value): `fourierSin` of `x/(x² + 1)` is `0`, since the integrand is not
  integrable; the improper integral of 1.5 is `π e^{−2πξ}`.
- Negative control (normalization): for `f = e^{−x}` at `k = 1.3`, Debnath–Bhatta's `F_c(k)` is
  `(2/π)^{1/2}/(1 + k²) = 0.296611`, and `fourierCos f (k/(2π)) = 2/(1 + k²) = 0.743494`: the two
  differ by the factor `(2π)^{1/2}`.
- Junk value: the constant `1` is not integrable against `cos(2πxξ)` on `(0, ∞)`, so
  `fourierCos 1 ξ = 0`; no statement uses it.

### 1.2 Pointwise inversion

- **Cosine inversion** (`tendsto_fourierCos_inversion`): if `f` is integrable on `(0, ∞)`, `x > 0`,
  and `f` has bounded variation on `[x − δ, x + δ]` for some `δ > 0` with one-sided limits `f(x⁻)`,
  `f(x⁺)`, then `2 ∫₀^R fourierCos f (ξ) cos(2πxξ) dξ → (f(x⁻) + f(x⁺))/2` as `R → ∞`
  (Debnath–Bhatta (2.13.2), p. 98, rescaled).
- **Sine inversion** (`tendsto_fourierSin_inversion`): the same with `sin` and `fourierSin`
  (Debnath–Bhatta (2.13.4), p. 98, rescaled).

*Proof route.* Apply the bounded-variation inversion of AnalyticNumberTheoryPartIII §7.3, in the
Fourier form recorded by FourierTransformPositivityInversionAndClassicalPairs §1.3, to `f_e` and to
`f_o` at `x`. By the bridge,
`∫_{−R}^{R} 𝓕 f_e(ξ) e^{2πixξ} dξ = 2 ∫₀^R fourierCos f (ξ) cos(2πxξ) dξ`, since `fourierCos f` is
even, and likewise for `f_o` with `𝓕 f_o = −i fourierSin f` odd. The extensions have bounded
variation near `x > 0` because they agree with `f` there.

*Needs:* 1.1; AnalyticNumberTheoryPartIII §7.3; FourierTransformPositivityInversionAndClassicalPairs
§1.3.

**Checks.**
- `f = 1_(0,1)` at `x = 1`: `fourierCos f (ξ) = sin(2πξ)/(πξ)`, and
  `2 ∫₀^∞ sin(2πξ) cos(2πξ)/(πξ) dξ = (1/π) ∫₀^∞ sin(4πξ)/ξ dξ = 1/2`, the mean of `0` and `1`.
- `f = e^{−2πx}` at `x = 1`: `2 ∫₀^∞ cos(2πξ)/(π(1 + ξ²)) dξ = e^{−2π}`, which is 1.5's second pair
  at `a = 1`, `ξ = 1`.

### 1.3 The transforms on `L²(0, ∞)`

- **The unitary cosine and sine transforms** (consumed): SpecialFunctionsMotionGroupsBessel §5.2
  owns the unitary involution of `L²((0, ∞), r dr)` that extends `H_ν` from smooth compactly
  supported functions, for real `ν > −1`. At `ν = ∓1/2`, conjugated by the unitary
  `L²(0, ∞) → L²((0, ∞), r dr)`, `g ↦ r^{−1/2} g`, and rescaled by `k = 2πξ`, it is a unitary
  involution `U_c` (`U_s`) of `L²(0, ∞)` that agrees with `fourierCos g` (`fourierSin g`) for smooth
  `g` with compact support in `(0, ∞)`, by the closed forms of 2.1:
  `H_{∓1/2}(r^{−1/2} g)(k) = (2/(πk))^{1/2} · fourierCos g (k/(2π))/2` (resp. `fourierSin`).
- **Agreement on `L¹ ∩ L²`** (`existsUnique_unitary_fourierCos`, `existsUnique_unitary_fourierSin`):
  there is exactly one unitary `U` of `L²(0, ∞)` with `U ∘ U = id` and `U f = fourierCos f` almost
  everywhere for every `f ∈ L¹(0, ∞) ∩ L²(0, ∞)`, and the same for `fourierSin` (Debnath–Bhatta
  (2.14.9), p. 102, and (2.14.12), p. 103, for the isometries). It is `U_c` (`U_s`). Smooth
  functions with compact support in `(0, ∞)` are dense in `L¹ ∩ L²` for the sum of the two norms;
  along an approximating sequence `fourierCos gₙ` converges uniformly by the bound of 1.1, and
  `U_c gₙ` converges in `L²`, so the limits agree almost everywhere. The same holds for the sine.
  `L¹ ∩ L²` is dense in `L²`, so `U` is unique.
- **Parseval forms** (prose): `∫₀^∞ fourierCos f · conj(fourierCos g) = ∫₀^∞ f conj g`, and the same
  for the sine, for `f, g ∈ L¹(0, ∞) ∩ L²(0, ∞)` (Debnath–Bhatta (2.14.9), p. 102, and (2.14.12), p.
  103). By the bridge of 1.1 each is half of the Parseval identity on `L¹(ℝ) ∩ L²(ℝ)`, Tau Ceti's
  `MeasureTheory.Integrable.integral_inner_fourier_fourier`, for the even (odd) extensions; it uses
  neither the agreement nor the unitary extension.

*Needs:* 1.1, 2.1 and SpecialFunctionsMotionGroupsBessel §5.2 for the first two bullets; 1.1 and Tau
Ceti `TauCeti/Analysis/Fourier/LpSpace.lean` for the Parseval forms.

**Checks.**
- `f = e^{−2πx}`: `∫₀^∞ |f|² = 1/(4π) = 0.0795775`, and `∫₀^∞ ξ²/(π²(1 + ξ²)²) dξ = 1/(4π)` from
  1.5's sine pair.
- `x e^{−πx²}` is fixed by the sine transform and `e^{−πx²}` by the cosine transform: at `ξ = 0.6`
  the transforms are `0.193631` and `0.322719`, the values of the functions there.
- Negative control: `U_s ∘ U_s = id` and the agreement need the factor `2` in `fourierSin`; with the
  factor `1` the square of the transform is `1/4` of the identity.

### 1.4 Convolution

- **The cosine convolution theorem** (`fourierCos_cosineConvolution`): for `f, g` integrable on
  `(0, ∞)` and `h(x) = ∫₀^∞ f(y) (g(x + y) + g(|x − y|)) dy`,
  `fourierCos h ξ = fourierCos f ξ · fourierCos g ξ` (Debnath–Bhatta, Theorem 2.14.2, (2.14.7), p.
  101, rescaled, where the factor `(2π)^{−1/2}` disappears).
- **The sine–sine form** (prose): for `f, g` integrable on `(0, ∞)` and
  `h(x) = ∫₀^∞ f(y) (g_o(y + x) + g_o(y − x)) dy`, with `g_o` the odd extension,
  `fourierCos h ξ = fourierSin f ξ · fourierSin g ξ` (Debnath–Bhatta (2.14.10)–(2.14.11), p. 103):
  the same argument with `h = −f_o ⋆ g_o`, since `𝓕 f_o · 𝓕 g_o = −fourierSin f · fourierSin g`.

*Proof route.* `h(x)` is the convolution `f_e ⋆ g_e` at `x ≥ 0`, and `h` extended evenly is
`f_e ⋆ g_e`; by the bridge and `Real.fourier_mul_convolution_eq`, its cosine transform is
`𝓕 f_e · 𝓕 g_e`.

*Needs:* 1.1; Mathlib `Real.fourier_mul_convolution_eq`.

**Checks.**
- `f = e^{−x}`, `g = 1_(0,1)`, `ξ = 0.3`: both sides are `0.443264`, with
  `fourierCos f ξ = 2/(1 + (2πξ)²)` and `fourierCos g ξ = sin(2πξ)/(πξ)`.
- Negative control: with `g(x − y)` (extension by zero) in place of `g(|x − y|)`, the left side at
  the same point is `0.165595`.
- The sine–sine form for the same `f`, `g` and `ξ`: both sides are `1.150011`. Negative control:
  with `g` extended by zero in place of `g_o`, the left side is `0.796637`.

### 1.5 Pairs

For `Re a > 0`:

- **Exponential** (`fourierCos_exp_neg`, `fourierSin_exp_neg`):
  `fourierCos (e^{−2πa·}) ξ = a/(π(a² + ξ²))` and `fourierSin (e^{−2πa·}) ξ = ξ/(π(a² + ξ²))`
  (Debnath–Bhatta, Example 2.13.1, (2.13.5)–(2.13.6), p. 98, for real `a > 0`, rescaled; the
  computation by `∫₀^∞ e^{−cx} dx = 1/c` holds for `Re c > 0`).
- **Cauchy kernel** (`fourierCos_inv_sq_add_sq`): for `ξ ≥ 0`,
  `fourierCos ((x² + a²)⁻¹) ξ = (π/a) e^{−2πaξ}` (Debnath–Bhatta, Example 2.13.1, p. 99, rescaled).
- **The improper sine pair** (`tendsto_fourierSin_div_sq_add_sq`): for `ξ > 0`,
  `2 ∫₀^R sin(2πxξ) x/(x² + a²) dx → π e^{−2πaξ}` as `R → ∞` (Debnath–Bhatta, Example 2.13.1, p. 99,
  rescaled). The integrand is not integrable, so `fourierSin` of `x/(x² + a²)` is the junk value
  `0`; the limit is the meaningful form.
- **Gaussians** (prose): `fourierCos (e^{−π·²}) = e^{−πξ²}` and
  `fourierSin (x e^{−πx²}) ξ = ξ e^{−πξ²}`, by the bridge from Mathlib's Gaussian transform and its
  derivative in `ξ`.
- **Real parameter** (consumed): for real `a > 0` the cosine exponential pair and the Cauchy pair
  are the case `n = 1` of the exponential and of the Poisson kernel of
  FourierTransformPositivityInversionAndClassicalPairs §2.2, and Tau Ceti's
  `TauCeti/Analysis/Fourier/ExpNegAbs.lean`. Both suppliers treat even functions only, so the sine
  pairs are not consumed.

*Proof route.* The exponential pairs: `2 ∫₀^∞ e^{−2πax} e^{±2πixξ} dx = 1/(π(a ∓ iξ))` and take half
the sum or difference. The Cauchy pair is cosine inversion (1.2) of the cosine exponential pair at
every point, read with `x` and `ξ` exchanged, since `x ↦ a/(π(a² + x²))` is integrable. The sine
pair: the truncations of 1.2's inversion for the sine exponential pair converge to `e^{−2πaξ}`;
exchanging the variables is legitimate on `[0, R]`.

*Needs:* 1.1, 1.2; FourierTransformPositivityInversionAndClassicalPairs §2.2; Tau Ceti
`TauCeti/Analysis/Fourier/ExpNegAbs.lean`.

**Checks.**
- `a = 0.7 + 0.4i`, `ξ = 0.35`: the cosine exponential pair is `0.332061 − 0.129570i`, the sine pair
  `0.097254 − 0.120359i`, the Cauchy pair `0.143069 − 0.823555i` and the improper sine pair
  `0.429570 − 0.519261i`, each by quadrature and by the closed form.
- Negative control (`ξ > 0`): at `ξ = 0` the truncated sine integrals are `0`, while the closed form
  of the improper sine pair is `π`.
- The Cauchy pair at `ξ = 0`: `2 ∫₀^∞ dx/(x² + a²) = π/a = 3.383254 − 1.933288i` at
  `a = 0.7 + 0.4i`. Negative control (`ξ ≥ 0`): at `ξ = −0.35` the left side is the even value
  `0.143069 − 0.823555i`, while `(π/a) e^{−2πaξ}` is `16.997452 + 6.407591i`.
- Negative control (`Re a > 0`): at `a = i`, `e^{−2πix}` is not integrable on `(0, ∞)`, so
  `fourierCos` of it is the junk value `0`, while the closed form is `i/(π(ξ² − 1))`.

## Layer 2: the Hankel transform on `r^{1/2} L¹`

### 2.1 The kernel bound and absolute convergence

- **The transform** (`hankelTransform`): SpecialFunctionsMotionGroupsBessel §5.2's definition,
  copied verbatim.
- **The kernel bound** (`exists_sqrt_mul_norm_besselJ_le`): for complex `ν` with `Re ν ≥ −1/2`,
  `sup_{x > 0} x^{1/2} |J_ν(x)| < ∞` (Sneddon (5-2-8), p. 301, for real `ν`).
- **Absolute convergence and the bound** (`norm_hankelTransform_le`): for `Re ν ≥ −1/2` there is
  `A ≥ 0` such that, for every `f` with `r^{1/2} f` integrable on `(0, ∞)` and every `k > 0`, the
  integrand of `H_ν f(k)` is integrable and `|H_ν f(k)| ≤ A k^{−1/2} ∫₀^∞ r^{1/2} |f(r)| dr`
  (Sneddon §5-2, p. 301).
- **Continuity** (`continuousOn_hankelTransform`): under the same hypotheses `H_ν f` is continuous
  on `(0, ∞)`.
- **The orders `±1/2`** (prose):
  `H_{−1/2}(r^{−1/2} f)(k) = (2/(πk))^{1/2} · fourierCos f (k/(2π))/2` and
  `H_{1/2}(r^{−1/2} f)(k) = (2/(πk))^{1/2} · fourierSin f (k/(2π))/2`, by Tau Ceti's closed forms of
  `J_{∓1/2}` (`TauCeti/Analysis/SpecialFunctions/Bessel/HalfOrder.lean`).
- **The Mellin form** (consumed): if the partial integrals `∫₀^R y^{s−1} J_ν(y) dy` are bounded and
  converge, `t f(t) ∈ X_{1−Re s}`, and `k^{Re s − 1} |J_ν(kt) t f(t)|` is integrable on
  `(0, R] × (0, ∞)` for every `R`, then `∫₀^R k^{s−1} H_ν f(k) dk` tends to
  `2^{s−1} Γ((ν + s)/2)/Γ((ν − s)/2 + 1) · mellin f (2 − s)` as `R → ∞`. This is the Hankel instance
  of the improper product kernels of MellinTransformOnWeightedSpaces §5.1, applied to `t f(t)`, with
  the limit of the partial integrals from DLMF 10.22.43 (SpecialFunctionsBessel §11.2).

*Proof route.* For the kernel bound: near `0`, DLMF 10.14.4, `|J_ν(x)| ≤ (x/2)^ν/Γ(ν + 1)` for real
`ν ≥ −1/2` (SpecialFunctionsBessel §6.5), gives `x^{1/2} |J_ν(x)| ≤ x^{ν+1/2}/(2^ν Γ(ν + 1))`, and
for complex `ν` the power series gives `|J_ν(x)| ≤ C x^{Re ν}` on `(0, 1]`; near `∞`, the leading
form DLMF 10.7.8 (§6.2) gives `x^{1/2} J_ν(x) = (2/π)^{1/2} cos(x − νπ/2 − π/4) + O(x^{−1})`; in
between, continuity on a compact interval. Then `|f(r) J_ν(kr) r| ≤ A k^{−1/2} r^{1/2} |f(r)|`, and
dominated convergence gives continuity.

*Needs:* SpecialFunctionsBessel §§6.2, 6.5, 11.2; Tau Ceti
`TauCeti/Analysis/SpecialFunctions/Bessel/HalfOrder.lean`; MellinTransformOnWeightedSpaces §5.1.

**Checks.**
- `sup_{x>0} x^{1/2} |J_{−1/2}(x)| = (2/π)^{1/2} = 0.797885`, attained where `|cos x| = 1`; at
  `ν = 1` the supremum is `0.825031`, attained at `x = 2.16587`, above the limiting amplitude.
- Negative control (`ν ≥ −1/2`): at `ν = −3/4`, `x^{1/2} |J_ν(x)|` is `1.46672`, `4.63865` and
  `14.6687` at `x = 10^{−2}, 10^{−4}, 10^{−6}`; it grows like `x^{−1/4}`, and the bound fails.
- `H_{−1/2}(r^{−1/2} e^{−r})(1.7) = 0.157314` and `H_{1/2}(r^{−1/2} e^{−r})(1.7) = 0.267433`, each
  by quadrature and from the cosine and sine transforms of `e^{−x}`.

### 2.2 Inversion

- **Hankel inversion** (`tendsto_integral_hankelTransform_mul_besselJ`): let `ν ≥ −1/2` be real, let
  `r^{1/2} f` be integrable on `(0, ∞)`, `r₀ > 0`, and let `f` have bounded variation on
  `[r₀ − δ, r₀ + δ]` for some `δ > 0`, with one-sided limits `f(r₀⁻)`, `f(r₀⁺)`. Then
  `∫₀^K H_ν f(k) J_ν(kr₀) k dk → (f(r₀⁻) + f(r₀⁺))/2` as `K → ∞` (Sneddon, Theorem 1, p. 309, and
  Lebedev (5.14.11), p. 130, for `ν > −1/2`; Upadhyay–Maurya, Theorem 1.21, p. 24, for the symmetric
  kernel and `ν ≥ −1/2`).

*Proof route.* The truncated integral is `∫₀^∞ f(r) D_K(r) r dr` with the kernel
`D_K(r) = ∫₀^K J_ν(kr) J_ν(kr₀) k dk`, by Fubini, justified by the bound of 2.1 on `[0, K]`.
Lommel's integral DLMF 10.22.5 (SpecialFunctionsBessel §11.1) gives `D_K` in closed form as
`K (r J_{ν+1}(Kr) J_ν(Kr₀) − r₀ J_ν(Kr) J_{ν+1}(Kr₀))/(r² − r₀²)`. Away from `r₀` the
Riemann–Lebesgue lemma and the leading forms DLMF 10.7.8 (§6.2) make the contribution vanish. Near
`r₀` the same leading forms give, with `φ = νπ/2 + π/4` and up to an error that vanishes in the
limit, `π (r r₀)^{1/2} D_K(r) = sin(K(r − r₀))/(r − r₀) + sin(K(r + r₀) − 2φ)/(r + r₀)`. The second
term contributes `0` in the limit by the Riemann–Lebesgue lemma. The first is the Dirichlet kernel,
and `f(r) D_K(r) r = f(r) (r/r₀)^{1/2} · (r r₀)^{1/2} D_K(r)`, where the factor `(r/r₀)^{1/2}` is
smooth near `r₀` with value `1` there; so the bounded-variation Dirichlet–Jordan argument of
AnalyticNumberTheoryPartIII §7.3, applied to `f(r) (r/r₀)^{1/2}`, concludes. At `ν = −1/2` the
statement is cosine inversion (1.2) for `r^{1/2} f`, by the closed form of 2.1.

*Needs:* 1.2, 2.1; SpecialFunctionsBessel §§6.2, 11.1; AnalyticNumberTheoryPartIII §7.3.

**Checks.**
- `f = 1_(0,1)`, `ν = 0`: `H_0 f(k) = J_1(k)/k`, and `∫₀^∞ J_1(k) J_0(kr₀) dk` is `1` at `r₀ = 1/2`,
  `1/2` at `r₀ = 1` and `0` at `r₀ = 3/2` (DLMF 10.22.63).
- Negative control: at `r₀ = 1` the limit is the mean `1/2`, not the value `f(1) = 1`.
- The kernel at `ν = 0.3`, `r₀ = 1/2`, `K = 400`, `r = 0.51`: the closed form gives
  `D_K = −48.0769` and the leading form above `−48.0761`. Negative control: the Dirichlet kernel
  `sin(K(r − r₀))/(π(r − r₀))` without the factor `(r r₀)^{−1/2}` is `−24.0898`.

### 2.3 The Parseval relation

- **Parseval** (`integral_mul_hankelTransform_comm`): for real `ν ≥ −1/2` and `r^{1/2} f`,
  `k^{1/2} g` integrable on `(0, ∞)`, `∫₀^∞ f(r) H_ν g(r) r dr = ∫₀^∞ H_ν f(k) g(k) k dk`
  (Upadhyay–Maurya, Theorem 1.22, (1.77), p. 24, for the symmetric kernel).
- **The `L²` theory** (consumed): Plancherel and the unitary involution of `L²((0, ∞), r dr)` are
  SpecialFunctionsMotionGroupsBessel §5.2, for `ν > −1`.

*Proof route.* By 2.1, `|f(r) g(k) J_ν(kr) kr| ≤ A r^{1/2} |f(r)| k^{1/2} |g(k)|`, which is
integrable on `(0, ∞)²`; Fubini.

*Needs:* 2.1; SpecialFunctionsMotionGroupsBessel §5.2.

**Checks.**
- `ν = 0.4`, `f = e^{−r}`, `g = (1 + k²)^{−2}`: both sides are `0.1760860` (to the seven digits of
  the nested quadrature).
- `ν = 0`, `f = g = e^{−r²/2}`: `H_0 f = f`, and both sides are `∫₀^∞ e^{−r²} r dr = 1/2`.

## Layer 3: operational rules

### 3.1 Scaling, recurrence and derivative

- **Scaling** (prose): `H_ν (f(c ·))(k) = c^{−2} H_ν f(k/c)` for `c > 0` (Sneddon (5-2-1), p. 299),
  by `integral_comp_mul_left_Ioi`; both sides are junk together.
- **Recurrence** (prose): if the integrands of `H_{ν−1} f(k)` and `H_{ν+1} f(k)` are integrable,
  `H_{ν−1} f(k) + H_{ν+1} f(k) = (2ν/k) H_ν(r⁻¹ f)(k)` (Sneddon (5-2-3), p. 300, for `ν ≠ 0`), from
  DLMF 10.6.1 (SpecialFunctionsBessel §1.5) under the integral; at `ν = 0` both sides are `0`, since
  `J_{−1} = −J_1`.
- **Derivative** (`hankelTransform_deriv`): let `ν ≠ 0`, `k > 0`, let `f` have derivative `f′` on
  `(0, ∞)`, let the integrands of `H_ν f′(k)` and of `H_{ν±1} f(k)` be integrable, and let
  `f(r) J_ν(kr) r → 0` as `r → 0⁺` and as `r → ∞`. Then
  `H_ν f′(k) = (k/(2ν)) ((ν − 1) H_{ν+1} f(k) − (ν + 1) H_{ν−1} f(k))` (Sneddon (5-4-2), p. 310).
- **Order one** (prose): at `ν = 1` the rule reads `H_1 f′(k) = −k H_0 f(k)`.

*Proof route.* Integrate by parts on `[ε, R]`: the boundary terms vanish by hypothesis, and the
derivative of `r J_ν(kr)` is `(k/(2ν)) ((1 + ν) r J_{ν−1}(kr) + (1 − ν) r J_{ν+1}(kr))`, by DLMF
10.6.1–10.6.2 (SpecialFunctionsBessel §1.5; Tau Ceti
`TauCeti/Analysis/SpecialFunctions/Bessel/Basic.lean`).

*Needs:* SpecialFunctionsBessel §1.5; Tau Ceti
`TauCeti/Analysis/SpecialFunctions/Bessel/Basic.lean`; Mathlib `integral_comp_mul_left_Ioi`.

**Checks.**
- `f = r² e^{−r}`, `ν = 0.6`, `k = 1.3`: scaling at `c = 1.8`, the recurrence and the derivative
  rule hold with both sides `0.418280`, `0.215106` and `0.430724` respectively.
- `H_1 f′(1.3) = −1.3 H_0 f(1.3) = 0.375033` for the same `f`.

### 3.2 The Bessel operator

- **The Bessel operator** (`hankelTransform_besselOperator`): let `k > 0`, let `f` be twice
  differentiable on `(0, ∞)` with `Δ_ν f = f″ + r⁻¹ f′ − ν² r⁻² f`, let the integrands of `H_ν f(k)`
  and `H_ν(Δ_ν f)(k)` be integrable, and let the boundary term `r (f′(r) J_ν(kr) − k f(r) J′_ν(kr))`
  tend to `0` as `r → 0⁺` and as `r → ∞`. Then `H_ν(Δ_ν f)(k) = −k² H_ν f(k)` (Debnath–Bhatta,
  Theorem 7.3.4, (7.3.10), p. 349; Sneddon (5-4-8), p. 312).
- **Simplified conditions** (prose): for real `ν ≥ 0` the boundary hypotheses follow from Debnath
  and Bhatta's conditions `r f(r) → 0` and `r f′(r) → 0` at both ends. At `0⁺`, `r f′ → 0` forces
  `f = o(log(1/r))`, and `J_ν(kr)`, `r J′_ν(kr)` are `O(r^ν)` with `r J′_0(kr) = O(r²)`; at `∞`,
  `J_ν` and `J′_ν` are `O(r^{−1/2})` by 2.1 and DLMF 10.7.8.

*Proof route.* With `W(r) = r (f′(r) J_ν(kr) − k f(r) J′_ν(kr))`, Bessel's equation (Tau Ceti
`TauCeti/Analysis/SpecialFunctions/Bessel/Basic.lean`) gives
`W′(r) = r J_ν(kr) Δ_ν f(r) + k² r J_ν(kr) f(r)`; integrate over `[ε, R]` and let `ε → 0`, `R → ∞`.

*Needs:* Tau Ceti `TauCeti/Analysis/SpecialFunctions/Bessel/Basic.lean`.

**Checks.**
- `f = r² e^{−r}`, `ν = 0.6`, `k = 1.3`: both sides are `−0.0597238`.
- Negative control (the boundary condition): `f = r^{−ν} e^{−r}` at `ν = 0.6`, `k = 1.3`. Both
  integrands are integrable, but the boundary term tends to `−2ν k^ν/(2^ν Γ(ν + 1)) = −1.037116` at
  `0⁺`; the two sides are `0.463385` and `−0.573730`, which differ by `1.037116`.

## Layer 4: two integrals

### 4.1 The Ferrers form

- **The Laplace-type integral in Ferrers form** (`hankelTransform_cpow_mul_exp`): for complex `μ`,
  `ν` with `Re(μ + ν) > −1`, real `a > 0` and `k > 0`, with `x = a/(a² + k²)^{1/2}`,
  `H_ν(r^{μ−1} e^{−ar})(k) = Γ(μ + ν + 1) (a² + k²)^{−(μ+1)/2} 𝖯_μ^{−ν}(x)`, where the Ferrers
  function `𝖯_μ^{−ν}(x) = ((1 + x)/(1 − x))^{−ν/2} 𝐅(μ + 1, −μ; ν + 1; (1 − x)/2)` of
  SpecialFunctionsLegendre §1.1 is written out with the regularized Gauss function at
  `(1 − x)/2 ∈ (0, 1/2)` (Oberhettinger 1972, entry 5.6, p. 45, for the symmetric kernel).
- **Special cases** (prose): `μ = 0` gives
  `H_ν(r^{−1} e^{−ar})(k) = k^ν (a² + k²)^{−1/2} (a + (a² + k²)^{1/2})^{−ν}` for `Re ν > −1`, and
  `μ = ν + 1` gives `H_ν(r^ν e^{−ar})(k) = 2^{ν+1} Γ(ν + 3/2) π^{−1/2} a k^ν (a² + k²)^{−ν−3/2}` for
  `Re ν > −1`, whose case `ν = 0`, `a = 1` is the pair of 4.3 read backwards.
- **Complex `a`** (prose): for `Re a > 0` both sides are holomorphic in `a` once `𝖯_μ^{−ν}` is
  SpecialFunctionsLegendre's function on the cut plane (§1.2), and the identity theorem extends the
  formula.

*Proof route.* DLMF 10.22.49 at `μ + 1` (SpecialFunctionsBessel §11.2) gives
`(k/2)^ν a^{−μ−ν−1} Γ(μ + ν + 1) 𝐅(α, α + 1/2; ν + 1; −k²/a²)` with `α = (μ + ν + 1)/2`. The
degree-two identity `F(α, α + 1/2; c; z) = (1 − z)^{−α} F(2α, 2c − 2α − 1; c; (s − 1)/(2s))`,
`s = (1 − z)^{1/2}`, is DLMF 15.8.17 (SpecialFunctionsHypergeometric §7.1) read from right to left
at `w = (1 − x)/2`; at `z = −k²/a²` it has `s = 1/x` and argument `(1 − x)/2`. Euler's
transformation 15.8.1 (§5.1) turns `F(μ + ν + 1, ν − μ; ν + 1; ·)` into
`((1 + x)/2)^{−ν} F(−μ, μ + 1; ν + 1; ·)`, and the powers combine to the stated form, since
`k (a² + k²)^{−1/2} = (1 − x²)^{1/2}`. This holds for `ν + 1 ∉ {0, −1, −2, …}`, where §7.1's
identities apply. At the excluded `ν`, both sides are continuous in `ν`: the left by dominated
convergence, locally uniformly, and the right because `𝐅` is entire in its third parameter.

*Needs:* SpecialFunctionsBessel §11.2; SpecialFunctionsHypergeometric §§5.1, 7.1;
SpecialFunctionsLegendre §§1.1–1.2; Mathlib `Complex.regularizedGaussHGFun`.

**Checks.**
- `μ = 0.7`, `ν = 0.4`, `a = 1.2`, `k = 0.9`: quadrature, the Ferrers form and mpmath's Ferrers
  function (its Legendre function of type 2) all give `0.348484`; at `μ = −0.3`, `ν = 1.5`,
  `a = 0.5`, `k = 2` they give `0.357170`.
- The route: DLMF 10.22.49's form and the Ferrers form agree at the first point to 20 digits
  (`0.348483656434127`), and the degree-two identity holds at `α = 0.85`, `c = 1.4`, `z = −0.7`
  (`0.646694963819317`).
- The excluded `ν`: at `(μ, ν, a, k) = (1.5, −2, 1.2, 0.9)` quadrature and the right side are both
  `0.205839`, and at `(3.2, −1, 0.7, 1.4)` both are `0.131011`.
- `μ = 0`, `ν = 0.4`, `a = 1.2`, `k = 0.9`: quadrature and the closed form of the special case are
  both `0.429596`.
- Negative control: with mpmath's Legendre function of type 3, the function off the cut, in place of
  the Ferrers function, the right side at the first point is `0.281929 + 0.204834i`, not real.

### 4.2 The Weber–Schafheitlin integral

- **Unequal arguments** (`tendsto_integral_besselJ_mul_besselJ_cpow`): for complex `μ`, `ν`, `λ`
  with `−1 < Re λ < Re(μ + ν + 1)` and real `0 < b < a`, `∫₀^R J_μ(at) J_ν(bt) t^{−λ} dt` tends, as
  `R → ∞`, to `b^ν Γ((μ + ν − λ + 1)/2) / (2^λ a^{ν−λ+1} Γ((μ − ν + λ + 1)/2))` times
  `𝐅((μ + ν − λ + 1)/2, (ν − μ − λ + 1)/2; ν + 1; b²/a²)` (Erdélyi et al., *Tables of Integral
  Transforms*, vol. 2, 8.11 (9), p. 48, for the symmetric kernel; DLMF 10.22.56 with `(μ, a)` and
  `(ν, b)` exchanged).
- **`b > a`** (prose): exchange `(μ, a)` with `(ν, b)`.
- **Special cases** (prose): at `μ = ν`, `λ = 1` the value is `(b/a)^ν/(2ν)` for `Re ν > 0`. At
  `λ = μ − ν − 1`, `Re(μ − ν) > 0`, the first parameter of `𝐅` is `ν + 1`, the series sums to
  `(1 − b²/a²)^{μ−ν−1}/Γ(ν + 1)`, and the value is Sonine's discontinuous integral
  `b^ν (a² − b²)^{μ−ν−1}/(2^{μ−ν−1} Γ(μ − ν) a^μ)` (SpecialFunctionsBessel §11.2).

*Proof route.* Take first `Re μ, Re ν > −1/2` and `Re λ > 0`. Then the common strip is not empty,
and for `c` in it the integral is absolutely convergent and the polarized Plancherel identity of
MellinTransformOnWeightedSpaces §4.1, with the Mellin transforms of `J_μ(a·)` and `J_ν(b·)` from
DLMF 10.22.43 (SpecialFunctionsBessel §11.2), turns it into a Mellin–Barnes integral of a ratio of
four Gamma functions times `(b/a)^{s}`. Since `b < a`, the contour closes to the side of the poles
of `Γ((ν − λ + 1 − s)/2)`, and the residue theorem on rectangles (AnalyticNumberTheoryPartIII §8.1)
sums the residues to the `₂F₁` series, which converges at `b²/a² < 1`. This is the route of
SpecialFunctionsBessel §11.2 for DLMF 10.22.64. In general, both sides are holomorphic in
`(μ, ν, λ)` on the convex domain `−1 < Re λ < Re(μ + ν + 1)`: the truncated integrals converge
locally uniformly there, after one integration by parts of the tail with the leading forms DLMF
10.7.8 (§6.2), and the identity theorem, in one variable at a time, extends the formula to the whole
domain. At `b < a` the oscillation `cos((a ± b)t)` of the product never vanishes, which is why the
integral converges down to `Re λ > −1`.

*Needs:* SpecialFunctionsBessel §§6.2, 11.2; AnalyticNumberTheoryPartIII §8.1;
MellinTransformOnWeightedSpaces §4.1; Mathlib `Complex.regularizedGaussHGFun`.

**Checks.**
- `(μ, ν, λ, a, b) = (1.3, 0.6, 0.7, 2, 1)`: quadrature and the formula give `0.368158`.
- `(0.5, 1.2, −0.4, 1.5, 0.7)`, with `Re λ < 0`: `−0.0140226`; `(2, 0, 1.5, 1, 0.5)`: `0.295376`.
- `μ = ν = 0.8`, `λ = 1`, `a = 2`, `b = 1.2`: the formula gives `(0.6)^{0.8}/1.6 = 0.415337`, and
  quadrature agrees.
- At `λ = μ − ν − 1` with `μ = 2.5`, `ν = 0.5`, `a = 2`, `b = 1`, the formula and Sonine's closed
  form both give `0.265165`.
- Negative control (`b < a`): at `(μ, ν, λ) = (1.3, 0.6, 0.7)`, `a = 1`, `b = 2`, the integral is
  `0.0997906`, which the exchanged formula reproduces, while the unexchanged formula gives
  `0.970394 + 0.632530i`, outside its disc of convergence.

### 4.3 Radial pairs

- **The Poisson kernel** (consumed): `H_0((1 + r²)^{−3/2})(k) = e^{−k}` for `k > 0`. With the radial
  Fourier transform of SpecialFunctionsMotionGroupsBessel §5.3 at `n = 2`, it is the transform
  `e^{−2π|ξ|}` of the Poisson kernel of FourierTransformPositivityInversionAndClassicalPairs §2.2.
- **Bochner–Riesz** (consumed): `H_{n/2−1}(r^{n/2−1} (1 − r²)₊^α)` is, through the same radial
  formula, whose weight is `r^{n/2}`, that roadmap's §2.1 transform of `(1 − ‖x‖²)₊^α`; its Hankel
  form is Sonine's first finite integral DLMF 10.22.19 (SpecialFunctionsBessel §11.1),
  `H_ν(r^ν (1 − r²)₊^α)(k) = 2^α Γ(α + 1) k^{−α−1} J_{ν+α+1}(k)`.

*Needs:* SpecialFunctionsMotionGroupsBessel §5.3; SpecialFunctionsBessel §11.1;
FourierTransformPositivityInversionAndClassicalPairs §§2.1–2.2.

**Checks.**
- `H_0((1 + r²)^{−3/2})(k)` is `0.606531` at `k = 1/2` and `0.135335` at `k = 2`, the values of
  `e^{−k}`.
- `H_1(r 1_(0,1))(1.7) = J_2(1.7)/1.7 = 0.165729` (`α = 0`), and at `(ν, α, k) = (1/2, 1, 1.1)` both
  sides of the Bochner–Riesz pair are `0.102252`.
- Negative control (the factor `r^ν`): `H_1(1_(0,1))(1.7) = 0.226963`, not `0.165729`.

## Layer 5: Hankel translation and convolution

Throughout, `ν > −1/2` is real.

### 5.1 The kernel, the measure and the transform

- **The normalized Bessel function** (`besselJNormalized`): `𝔧_ν(z) = Γ(ν + 1) ₀𝐅₁(; ν + 1; −z²/4)`,
  entire in `z`, equal to `Γ(ν + 1) (2/z)^ν J_ν(z)` for `z ≠ 0` and to `1` at `z = 0`.
- **The measure** (`hankelMeasure`): `dm_ν(r) = r^{2ν+1} dr/(2^ν Γ(ν + 1))` on `(0, ∞)`
  (Upadhyay–Maurya, §4.2, p. 66, with their `μ = ν + 1/2`).
- **The triangle kernel** (`hankelTriangleKernel`):
  `D_ν(x, y, z) = 2^{3ν−1} Γ(ν + 1)²/(Γ(ν + 1/2) π^{1/2}) · (xyz)^{−2ν} Δ(x, y, z)^{2ν−1}` for
  `|x − y| < z < x + y`, with `Δ` the area of the triangle with sides `x`, `y`, `z` by Heron's
  formula, and `0` otherwise (Upadhyay–Maurya (4.7), p. 67, with their `μ = ν + 1/2`).
- **The normalized transform** (`hankelTransformNormalized`): `f̃(k) = ∫ f(r) 𝔧_ν(kr) dm_ν(r)`.
- **The convolution** (`hankelConvolution`):
  `(f # g)(x) = ∫∫ f(y) g(z) D_ν(x, y, z) dm_ν(z) dm_ν(y)`, an iterated Bochner integral.
- **The translation** (`hankelTranslation`): `τ_y f(x) = ∫ f(z) D_ν(x, y, z) dm_ν(z)`, read for
  `x, y > 0`.
- **The convolution as a superposition of translates** (prose):
  `(f # g)(x) = ∫ f(y) τ_y g(x) dm_ν(y)` for all `f`, `g` and `x`. This unfolds the two definitions
  and takes the constant `f(y)` out of the inner integral; it needs no integrability. The form with
  the translation on `f` exchanges the integrals and is in 5.3.
- **The bridge** (prose): `f̃(k) = k^{−ν} H_ν(r^ν f)(k)` for `k > 0`, since
  `𝔧_ν(kr) r^{2ν+1}/(2^ν Γ(ν + 1)) = k^{−ν} r^{ν+1} J_ν(kr)`.

*Needs:* Mathlib `Complex.regularizedHGFun`.

**Checks.**
- `𝔧_{1/2}(z) = sin z/z` and `𝔧_{−1/2}(z) = cos z`: at `z = 1.7` the values are `0.583332` and
  `−0.128844`; at `ν = 0.3` the Bessel and `₀𝐅₁` forms agree (`0.525413`).
- Negative control: without the factor `Γ(ν + 1)`, the regularized `₀𝐅₁` at `0` is
  `1/Γ(ν + 1) = 1.114243` at `ν = 0.3`, not `1`.
- `dm_0 = r dr`, `dm_{1/2} = (2/π)^{1/2} r² dr` and `dm_{−1/2} = (2/π)^{1/2} dr`; `m_{1/2}((0, 1))`
  is `(2/π)^{1/2}/3 = 0.265962`. Negative control: the density `r^{2ν}` in place of `r^{2ν+1}` gives
  `0.398942`.
- `D_{1/2}(x, y, z) = (2π)^{1/2}/(4xyz)` on the triangle: `0.208886` at `(1, 1.5, 2)`. Heron's
  formula gives area `6` for the sides `3, 4, 5`, and `D_ν(1, 1.5, 3) = 0` outside the triangle.
- `f = e^{−r²}`: `f̃(k) = e^{−k²/4}/2^{ν+1}`, `0.348838`, `0.283345` and `0.123333` at `k = 1.2` for
  `ν = 0`, `0.3`, `1.5`, by quadrature and the closed form; the bridge reproduces the value at
  `ν = 0.3`. Negative control: the density without `2^ν Γ(ν + 1)` gives `0.313072` at `ν = 0.3`.
- `f = g = 1_(0,1)`, `ν = 1/2`: `(f # g)(2.2) = 0`, since `D_ν(2.2, y, z) = 0` for `y, z < 1`.
- `hankelTranslation`: `τ_y 1 = 1` (5.2 at `t = 0`), and `τ_{0.9} 1_(0,1)(2) = 0`, since the kernel
  at `(2, 0.9, z)` lives on `1.1 < z < 2.9`.
- `hankelTranslation`: for `f = e^{−r²/2}`, `y = 0.9`, `x = 1.4`, `τ_y f(x)` is `0.322020` at
  `ν = 1/2`, where it is `(e^{−(x−y)²/2} − e^{−(x+y)²/2})/(2xy)`, and `0.333614` at `ν = 0.3`.
- `hankelTranslation`, negative control: the Euclidean translates `f(|x − y|) = 0.882497` and
  `f(x + y) = 0.071005` at the same point are different.

### 5.2 The product formula

- **Product formula** (`integral_besselJNormalized_mul_hankelTriangleKernel`): for `x, y > 0` and
  real `t`, `∫ 𝔧_ν(zt) D_ν(x, y, z) dm_ν(z) = 𝔧_ν(xt) 𝔧_ν(yt)` (Upadhyay–Maurya (4.8), p. 67).
- **Normalization, symmetry and positivity** (prose): `∫ D_ν(x, y, z) dm_ν(z) = 1` is the case
  `t = 0` (Upadhyay–Maurya (4.9), p. 67); `D_ν` is symmetric in its three arguments and nonnegative.

*Proof route.* Gegenbauer's addition theorem DLMF 10.23.8 (SpecialFunctionsBessel §4.3), multiplied
by `sin^{2ν} θ` and integrated over `θ ∈ (0, π)`, keeps only the term `k = 0` by the orthogonality
of Gegenbauer polynomials and gives
`𝔧_ν(xt) 𝔧_ν(yt) = c_ν ∫₀^π 𝔧_ν(t (x² + y² − 2xy cos θ)^{1/2}) sin^{2ν} θ dθ` with
`c_ν = Γ(ν + 1)/(π^{1/2} Γ(ν + 1/2))`. The substitution `z = (x² + y² − 2xy cos θ)^{1/2}`, with
`xy sin θ = 2Δ` and `z dz = xy sin θ dθ`, turns the right side into the stated integral. This holds
for `ν ≠ 0`, where 10.23.8 applies; the case `ν = 0` follows by continuity in `ν`.

*Needs:* 5.1; SpecialFunctionsBessel §4.3; [LaguerreJacobi](../LaguerreJacobi/README.md) §6.2.

**Checks.**
- `∫ D_ν(1, 1.5, z) dm_ν(z) = 1` at `ν = 0.5`, `0.3`, `−0.2` and `2`, and the product formula holds
  at `t = 0.7` with both sides `0.760285`, `0.726904`, `0.580216` and `0.874589` respectively.
- Negative control: the exponent `2ν − 2` in place of `2ν − 1` (Upadhyay–Maurya's `2μ − 2` read with
  `μ = ν`) gives `∫ D dm = 2.64107` at `ν = 0.3`.

### 5.3 Translation, the convolution theorem and Young's inequality

- **Transform of a translate** (`hankelTransformNormalized_hankelTranslation`): for `f ∈ L¹(dm_ν)`,
  `y > 0` and real `k`, `(τ_y f)~(k) = 𝔧_ν(ky) f̃(k)`.
- **Contraction** (`eLpNorm_hankelTranslation_le`): for `1 ≤ p ≤ ∞`, `f ∈ L^p(dm_ν)` and `y > 0`,
  `‖τ_y f‖_p ≤ ‖f‖_p` in `L^p(dm_ν)`.
- **Convolution through the translation** (`hankelConvolution_ae_eq_integral_hankelTranslation`):
  for `1 ≤ p, q ≤ ∞` with `1/p + 1/q ≥ 1`, `f ∈ L^p(dm_ν)` and `g ∈ L^q(dm_ν)`,
  `(f # g)(x) = ∫ τ_x f(y) g(y) dm_ν(y)` for almost every `x > 0`.
- **Convolution theorem** (`hankelTransformNormalized_hankelConvolution`): for `f, g ∈ L¹(dm_ν)` and
  real `k`, `(f # g)~(k) = f̃(k) g̃(k)` (Upadhyay–Maurya (4.13), p. 67).
- **Young's inequality** (`eLpNorm_hankelConvolution_le`): for `1 ≤ p, q ≤ ∞` and `r` with
  `1/p + 1/q = 1/r + 1`, `f ∈ L^p(dm_ν)` and `g ∈ L^q(dm_ν)`, `‖f # g‖_r ≤ ‖f‖_p ‖g‖_q` in
  `L^·(dm_ν)` (Upadhyay–Maurya (4.16), p. 68).
- **The `L¹` bound** (prose): `‖f # g‖₁ ≤ ‖f‖₁ ‖g‖₁` (Upadhyay–Maurya (4.12), p. 67) is the case
  `p = q = r = 1`, with equality for `f, g ≥ 0` by Tonelli and the normalization of 5.2.

*Proof route.* The transform of a translate: Fubini, justified by `|𝔧_ν| ≤ 1` and the normalization
of 5.2 in the variable `x`, and then the product formula in that variable. The contraction:
`D_ν ≥ 0` and `∫ D_ν(x, y, z) dm_ν(z) = 1`, so Jensen's inequality gives
`|τ_y f(x)|^p ≤ τ_y(|f|^p)(x)` for `p < ∞`, and Tonelli with `∫ D_ν(x, y, z) dm_ν(x) = 1` finishes;
`p = ∞` is the normalization. The convolution theorem: Fubini, justified by `|𝔧_ν| ≤ 1` for
`ν ≥ −1/2` (DLMF 10.14.4, SpecialFunctionsBessel §6.5) and the normalization of 5.2, then the
product formula. Young's inequality: the measure `D_ν(x, y, z) dm_ν(x) dm_ν(y) dm_ν(z)` is symmetric
in its three variables, so the normalization `∫ D_ν(x, y, z) dm_ν(z) = 1` holds in each variable.
The classical proof of Young's inequality then applies verbatim: Hölder's inequality with three
exponents applied to `|f(y)| |g(z)| D_ν(x, y, z)`, split as
`(|f|^p |g|^q)^{1/r} (|f|^p)^{1/p − 1/r} (|g|^q)^{1/q − 1/r}`, and Tonelli. The convolution through
the translation: let `1/r = 1/p + 1/q − 1 ≥ 0`. The same estimate, for the integral of the
nonnegative function `|f(y)| |g(z)| D_ν(x, y, z)` with values in `[0, ∞]`, shows that its `L^r` norm
in `x` is finite, so for almost every `x` the double integral converges absolutely. For those `x`
Fubini exchanges the two integrals, and the symmetry of `D_ν`, read off from its definition, gives
`τ_x f`.

*Needs:* 5.1, 5.2; SpecialFunctionsBessel §6.5.

**Checks.**
- `ν = 1/2`, `f = g = 1_(0,1)`, `k = 2.3`, where `dm_ν`, `D_ν` and `𝔧_ν` are elementary:
  `(f # g)~(k)` and `f̃(k)²` are both `0.0223190` (to the six digits of the nested quadrature), and
  `‖f # g‖₁ = ‖f‖₁² = 0.0707355`.
- Negative control: with `J_ν(kr)` in place of `𝔧_ν(kr)`, the two sides at the same point are
  `0.0214740` and `0.0219903`.
- The convolution through the translation, `f = g = e^{−r²/2}` at `x = 1.4`: both sides are
  `0.216596` at `ν = 1/2` and `0.248804` at `ν = 0.3`, the values of `2^{−ν−1} e^{−x²/4}`. With
  `f = 1`, `g = e^{−r²/2}` (`p = ∞`, `q = 1`) both sides are `1`.
- The same with a singular `f ∈ L¹(dm_ν)`: `f = |r − 1|^{−1/2} 1_(0,2)`, `g = 1_(0,1)`, `ν = 1/2`,
  `x = 1/2`: both sides are `0.775852`.
- Negative control (the hypothesis on `f`): `f = 1/|r − 1|`, `g = 1_(0,1)`, `ν = 1/2`, `x = 1/2`;
  `f` is in no `L^p(dm_ν)`. The left side is the junk value `0`, since `τ_y g(1/2)` is continuous in
  `y` with value `3/8` at `y = 1`. The right side is `(2/π)^{1/2}/6 = 0.132981`, all of it from
  `0 < y < 1/2`, where `τ_{1/2} f(y) = y⁻¹ (log((1 + 2y)/(1 − 2y)) − 2y)`; for `1/2 < y < 1`,
  `τ_{1/2} f(y)` is the junk value `0`.
- The transform of a translate, `f = e^{−r²/2}` (`f̃ = f`), `y = 0.9`, `k = 1.1`: both sides are
  `0.461144` at `ν = 1/2` and `0.448499` at `ν = 0.3`. Negative control: without the factor
  `𝔧_ν(ky)` the right side is `0.546074`.
- The contraction for the same `f` and `y`: `‖τ_y f‖₁ = ‖f‖₁ = 1`, with equality since `f ≥ 0`, and
  `‖τ_y f‖₂² = 0.242311 ≤ ‖f‖₂² = 0.353553` at `ν = 1/2`. Negative control: the Euclidean translate
  `f(|· − y|)` has `L¹(dm_ν)` norm `3.432656` at `ν = 1/2`, so it is not a contraction.

## Layer 6: the finite Hankel transform

### 6.1 The transform and the Bessel operator

- **The finite transform** (`finiteHankelTransform`): `𝓗_{ν,a} f(k) = ∫₀^a f(r) J_ν(kr) r dr`
  (Sneddon (8-4-7), p. 446).
- **The Bessel operator** (`finiteHankelTransform_besselOperator`): let `ν ≥ 0`, `a > 0`, `α > 0`
  with `J_ν(α) = 0` and `k = α/a`; let `f` be twice differentiable on `(0, a]`, let `f` and `r f′`
  be bounded near `0`, and let `Δ_ν f · r J_ν(kr)` be integrable on `(0, a]`. Then
  `𝓗_{ν,a}(Δ_ν f)(k) = −k² 𝓗_{ν,a} f(k) + a k f(a) J_{ν+1}(ak)` (Sneddon (8-4-16), p. 448;
  Debnath–Bhatta (13.3.3)–(13.3.5), p. 504, with the boundary term `−a k f(a) J′_ν(ak)`, which is
  the same by `J′_ν(ak) = −J_{ν+1}(ak)` at a zero of `J_ν`, their (13.2.3), p. 502).
- **Inversion** (consumed): for `ν ≥ −1/2` and `f` of bounded variation near `r ∈ (0, a)`,
  `(2/a²) Σᵢ 𝓗_{ν,a} f(kᵢ) J_ν(kᵢ r)/J_{ν+1}(akᵢ)²` converges to `(f(r⁻) + f(r⁺))/2`, where
  `kᵢ = j_{ν,i}/a` (Sneddon (8-4-8)–(8-4-9), p. 447; Lebedev, Theorem 3, p. 129). It is the
  Fourier–Bessel series of SpecialFunctionsBessel §10.7, rescaled from `(0, 1)` to `(0, a)`.

*Proof route.* As in 3.2 on `[ε, a]`, with `W` the boundary term. At `a`,
`W(a) = a (f′(a) J_ν(α) − k f(a) J′_ν(α)) = a k f(a) J_{ν+1}(α)`, since `J_ν(α) = 0` and
`J′_ν = (ν/z) J_ν − J_{ν+1}` (DLMF 10.6.2). At `0⁺`, `W(ε) → 0`: `k f(ε) J′_ν(kε) ε → 0` by the
boundedness of `f` and the power series of `J_ν`, and `ε f′(ε) J_ν(kε) → 0` for `ν > 0` by the
boundedness of `ε f′(ε)`; for `ν = 0`, the integrability of `Δ_0 f · r J_0(kr) = (r f′)′ J_0(kr)`
makes `r f′(r)` converge as `r → 0⁺`, and the boundedness of `f` forces the limit to be `0`.

*Needs:* 3.2; SpecialFunctionsBessel §§1.5, 10.7.

**Checks.**
- `ν = 0`, `a = 1`, `k = j_{0,1}`: `𝓗_{0,1}(1)(k) = J_1(j_{0,1})/j_{0,1} = 0.215877`.
- Negative control: without the weight `r` the integral is `0.611396`.
- `f = r²(1 + r)`, `a = 1`, `k = j_{ν,1}`: the rule holds at `ν = 0`, `1` and `2.5` with both sides
  `1.854930`, `1.379407` and `−0.0635345`.
- `ν = 1`, `f = r(1 − r²)`, `k = j_{1,2}`: `f(1) = 0`, so the boundary term vanishes, and both sides
  are `0.342227`.
- Negative control: `f = 1 + r²`, `ν = 0`, `k = j_{0,1}`: the rule gives `0.863510`, the left side;
  the boundary term written with `J_ν(ak)` in place of `J_{ν+1}(ak)` vanishes and gives `−1.633409`.
- The Fourier–Bessel series of `f = 1` on `(0, 1)` at `ν = 0`,
  `Σᵢ 2 J_0(j_{0,i} r)/(j_{0,i} J_1(j_{0,i}))`, has partial sum `0.99986` after `4000` terms at
  `r = 0.4`.

## Downstream consumers

- KontorovichLebedevTransform uses the cosine transform and its inversion (1.1, 1.2).
- ContinuousWaveletAndWeinsteinTransforms builds the Bessel wavelet transform and the Weinstein
  translation and convolution on Layer 5 (5.1–5.3), and uses Hankel inversion (2.2).
- MehlerFockAndOtherIndexTransforms uses cosine inversion (1.1, 1.2) and the Hankel transform (2.1),
  the latter for the composition with the Kontorovich–Lebedev transform.

## Scope and ownership

The roadmap is complete when every target is a theorem of the `TauCeti` namespace with the
hypotheses stated here and every statement of `Suggested.lean` is proved.

Owned here: the cosine and sine transforms with the bridge (1.1), their pointwise inversion (1.2),
the agreement of their `L²` extensions with the integrals (1.3), the cosine convolution theorem
(1.4) and the complex-parameter pairs (1.5); the kernel bound, absolute convergence and continuity
of the Hankel transform (2.1), its pointwise inversion (2.2) and the Parseval relation (2.3); the
derivative rule (3.1) and the Bessel operator rule (3.2); the Ferrers form (4.1) and the
Weber–Schafheitlin integral for unequal arguments (4.2); the normalized kernel, measure, triangle
kernel, normalized transform, translation and convolution (5.1), the product formula (5.2), the
transform rule and contraction of the translation, the convolution through the translation, the
convolution theorem and Young's inequality (5.3); the finite transform and its Bessel operator rule
(6.1). The bullets marked *consumed* restate results of other roadmaps or of Tau Ceti in the form
used here; they are not targets.

**Not owned here.**
- `hankelTransform` is SpecialFunctionsMotionGroupsBessel's definition (§5.2), copied verbatim; that
  roadmap owns inversion and Plancherel for smooth `φ` with compact support in `(0, ∞)`, the unitary
  involution of `L²((0, ∞), r dr)`, the Laguerre eigenfunctions and the transform of angular modes,
  and §5.3 owns the radial Fourier transform on `ℝⁿ`. At `ν = ∓1/2` the unitary involution is the
  cosine and sine transform on `L²(0, ∞)` (1.3). 2.2 is the pointwise theorem under `r^{1/2} f ∈ L¹`
  and local bounded variation; for smooth compactly supported `φ` and `ν ≥ −1/2` it gives §5.2's
  inversion together with §5.2's decay, and §5.2 keeps `−1 < ν < −1/2`. Tau Ceti's radial formula
  (`TauCeti/Analysis/SpecialFunctions/Bessel/Zonal/Fourier.lean`) is the same theorem in Tau Ceti.
- The Bessel functions and their integrals are SpecialFunctionsBessel's: the bounds (§6.5), Lommel's
  integrals (§11.1), DLMF 10.22.43, 10.22.49, 10.22.57, 10.22.59–10.22.64 (§11.2), the integrals of
  three Bessel functions (§11.3) and the Fourier–Bessel series (§10.7). Its *Beyond* section leaves
  the general Weber–Schafheitlin integral 10.22.56 to another roadmap; 4.2 owns it. 4.1 is the
  Ferrers form of §11.2's 10.22.49 at real `a`, `k`. 10.22.57 (equal arguments) stays there, and
  10.22.66 is not treated here.
- Pointwise Fourier inversion at points of bounded variation is AnalyticNumberTheoryPartIII §7.3;
  1.2 and 2.2 are its cosine, sine and Hankel forms.
- The Ferrers function is SpecialFunctionsLegendre's (§1.1); 4.1 states the integral with its
  hypergeometric form on `(0, 1)`, where the two agree.
- The `L¹` operator, the radial pairs and the Poisson kernel are
  FourierTransformPositivityInversionAndClassicalPairs's (§§1.1, 2.1, 2.2); 1.5 and 4.3 record their
  half-line forms. The improper product kernels and the Mellin Plancherel identity are
  MellinTransformOnWeightedSpaces's (§§4.1, 5.1).
- Hankel transforms of functions of a matrix argument and the Hankel transform on Euclidean spaces
  of several variables are not treated.

## Exact supplier contracts

### From Mathlib

- `Real.fourier_mul_convolution_eq`: the convolution theorem on `L¹(ℝ)` (1.4).
- `integral_comp_mul_left_Ioi`: dilation on the half-line (1.1, 3.1).
- `Complex.besselJ`, `Complex.Gamma`: Bessel and Gamma functions (Layers 2–6).
- `Complex.regularizedGaussHGFun`, `Complex.regularizedHGFun`: the regularized Gauss function and
  `₀𝐅₁` (4.1, 4.2, 5.1).
- `BoundedVariationOn`: bounded variation (1.2, 2.2).

### From Tau Ceti

Cited by module; `Suggested.lean` imports only Mathlib.

- `TauCeti/Analysis/Fourier/ExpNegAbs.lean`: the transform of `e^{−a|x|}` (1.5).
- `MeasureTheory.Integrable.integral_inner_fourier_fourier` in
  `TauCeti/Analysis/Fourier/LpSpace.lean`: Parseval's identity on `L¹ ∩ L²` (1.3).
- `TauCeti/Analysis/SpecialFunctions/Bessel/HalfOrder.lean`: `J_{±1/2}` in closed form (2.1).
- `TauCeti/Analysis/SpecialFunctions/Bessel/Basic.lean`: the derivative of `J_ν`, the recurrence
  `J_{ν−1} − J_{ν+1} = 2J′_ν` and Bessel's equation on the slit plane (3.1, 3.2).
- `TauCeti/Analysis/SpecialFunctions/Bessel/Zonal/Fourier.lean`: the radial Fourier transform (4.3).

### From [SpecialFunctionsMotionGroupsBessel](../SpecialFunctionsMotionGroupsBessel/README.md)

- §5.2: `hankelTransform` (verbatim copy), and the `L²` theory of the Hankel transform (1.3, 2.3).
- §5.3: the Fourier transform of radial functions on `ℝⁿ` (4.3).

### From [SpecialFunctionsBessel](../SpecialFunctionsBessel/README.md)

- §1.5: the recurrences DLMF 10.6.1–10.6.2 (3.1, 6.1).
- §4.3: Gegenbauer's addition theorem DLMF 10.23.8 (5.2).
- §6.2: the leading form DLMF 10.7.8 (2.1, 2.2, 4.2).
- §6.5: the bound DLMF 10.14.4 for `ν ≥ −1/2` (2.1, 5.3).
- §10.7: the Fourier–Bessel series DLMF 10.23.18–10.23.20 (6.1).
- §11.1: Lommel's integral DLMF 10.22.5 and Sonine's DLMF 10.22.19 (2.2, 4.3).
- §11.2: DLMF 10.22.43, 10.22.49, Sonine's discontinuous integral and the Mellin–Parseval route of
  10.22.64 (2.1, 4.1, 4.2).

### From [SpecialFunctionsHypergeometric](../SpecialFunctionsHypergeometric/README.md)

- §5.1: Euler's transformation DLMF 15.8.1 (4.1).
- §7.1: the degree-two identity DLMF 15.8.17 (4.1).

### From [SpecialFunctionsLegendre](../SpecialFunctionsLegendre/README.md)

- §§1.1–1.2: the Ferrers function `𝖯_ν^μ` and its holomorphy (4.1).

### From [AnalyticNumberTheoryPartIII](../AnalyticNumberTheoryPartIII/README.md)

- §7.3: pointwise inversion at points of local bounded variation (1.2, 2.2).
- §8.1: the residue theorem on rectangles (4.2).

### From [LaguerreJacobi](../LaguerreJacobi/README.md)

- §6.2: the orthogonality of Gegenbauer polynomials (5.2).

### From FourierTransformPositivityInversionAndClassicalPairs

- §1.1: the operator `L¹ → C₀` (1.1).
- §1.3: pointwise inversion in Fourier form (1.2).
- §§2.1–2.2: the Bochner–Riesz pair, the exponential and the Poisson kernel (1.5, 4.3).

### From MellinTransformOnWeightedSpaces

- §4.1: Plancherel's identity on `X²_c`, polarized (4.2).
- §5.1: improper product kernels, the Hankel instance (2.1).

## Beyond this roadmap

- The Hankel transform on `L^p((0, ∞), r dr)` for `1 < p < 2` (Hausdorff–Young) and its boundedness
  on weighted `L^p` spaces; distributional Hankel transforms of Zemanian type.
- The Weber–Schafheitlin integral at equal arguments beyond the absolutely convergent range, and the
  Ferrers form for complex `a` beyond `Re a > 0`.
- Hankel translation for `−1 < ν ≤ −1/2`, where `D_ν` is no longer a function, and the harmonic
  analysis of the Hankel hypergroup (Kingman, Hirschman).
- The finite Hankel transforms with Dini and Robin boundary conditions, and on an annulus (Sneddon
  §8-4).

## Prior formalization

The Lean project [lean-SFIT](https://github.com/bjbraams/lean-SFIT) (Apache 2.0), commit `33d8c89`,
proves without `sorry`, in its Fourier and Hankel namespaces (checked with `#print axioms`):

- 1.1, 1.2, 1.4 and 1.5: the transforms, the bridge, dilation, bounds and decay, inversion, the
  cosine convolution theorem, the complex exponential and Cauchy pairs, the improper sine pair and
  the Gaussian pairs (`SFIT/Fourier/Basic/CosineSine.lean`, `SFIT/Fourier/CosineSine.lean`).
- 2.1–2.3: the kernel bound, absolute convergence, the bound and continuity for complex `ν` with
  `Re ν ≥ −1/2` and a vector-valued `f`, and inversion and the Parseval relation for real `ν ≥ −1/2`
  (`SFIT/Hankel/Basic/Bessel.lean`, `SFIT/Hankel/Boundedness.lean`, `SFIT/Hankel/Inversion.lean`,
  `SFIT/Hankel/DirichletKernel.lean`, `SFIT/Hankel/DirichletKernelLocal.lean`).
- 3.1–3.2: scaling, recurrence, the derivative rule, the order-one rule and the Bessel operator
  (`SFIT/Hankel/Basic/Transform.lean`, `SFIT/Hankel/Operational.lean`).
- 6.1: the finite transform and its Bessel operator rule (`SFIT/Hankel/FiniteHankel.lean`).
- The definitions of 5.1 (`SFIT/Hankel/Basic/Convolution.lean`).

The theorems of 5.2–5.3, 4.1 and 4.2 and the `L²` Hankel transform are stated there with `sorry` and
are not credited.

The project [lean-DLMF](https://github.com/bjbraams/lean-DLMF) (Apache 2.0), commit `6f46232b`,
normalizes its cosine and sine transforms with `(2/π)^{1/2}` and the kernel `cos(xt)`, `sin(xt)`. It
proves without `sorry` the cosine inversion theorem and the exponential, Cauchy and Gaussian pairs
(`DLMF/AlgebraicAnalytic/Transforms/Fourier.lean`,
`DLMF/AlgebraicAnalytic/Transforms/Tables/FourierAndCosine.lean`), Lommel's integrals and the
orthogonality of Bessel functions on `(0, 1)` (`DLMF/Bessel/Lommel.lean`), the equal-argument case
of the Weber–Schafheitlin integral (`DLMF/Bessel/BookIntegralTransforms.lean`), and DLMF 10.22.49
for complex parameters, the first step of the route of 4.1; all checked with `#print axioms`.

## References

The locators refer to these editions; page numbers are printed page numbers.

- L. Debnath and D. Bhatta, *Integral Transforms and Their Applications*, 3rd ed., CRC Press, 2015.
- A. Erdélyi, W. Magnus, F. Oberhettinger and F. G. Tricomi, *Tables of Integral Transforms*, vol.
  2, McGraw-Hill, 1954.
- N. N. Lebedev, *Special Functions and Their Applications*, Prentice-Hall, 1965.
- F. Oberhettinger, *Tables of Bessel Transforms*, Springer, 1972.
- I. N. Sneddon, *The Use of Integral Transforms*, McGraw-Hill, 1972.
- S. K. Upadhyay and J. S. Maurya, *The Bessel Wavelet Transform*, Industrial and Applied
  Mathematics, Springer Nature Singapore, 2025.
