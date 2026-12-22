# Roadmap: Integral Transforms: Abelian and Tauberian Theorems for Laplace Integrals

**Summary.** This roadmap relates the behaviour of a function `f` on `[0, ∞)`, with values in a
complex Banach space, to the behaviour of its Laplace transform `F(s) = ∫₀^∞ e^{−st} f(t) dt`,
where the integral need only converge as an improper integral. The Abelian theorems pass from
`f` to `F`. If the integral converges somewhere and `t^{−ν} f(t) → A` as `t → 0+`, with
`Re ν > −1`, then `s^{ν+1} F(s) → Γ(ν + 1) A` as `s → ∞` in every sector `|arg s| ≤ ψ < π/2`; in
particular `s F(s) → f(0+)`. The logarithmic version and Watson's lemma (an asymptotic expansion
of `f` at `0+` in powers `t^{ν_n}` gives one of `F` at infinity) hold under the same conditional
convergence. Symmetrically, `t^{−ν} f(t) → A` as `t → ∞` gives `s^{ν+1} F(s) → Γ(ν + 1) A` as
`s → 0` in sectors, and so the final value theorem `F(s) → ∫₀^∞ f`. The Tauberian theorems go
back under an extra condition on `f`. For bounded `f` the Abel mean `x F(x)` and the Cesàro mean
`t⁻¹ ∫₀^t f` have the same limit; if `t ‖f(t)‖` is bounded, `F(x) → A` as `x → 0+` gives
convergence of `∫₀^∞ f` to `A` (Hardy and Littlewood); the bound may be one-sided for real `f`
(Littlewood's form); and Tauber's original theorem holds as an equivalence with
`∫₀^t u f(u) du = o(t)`. In the other direction of the transform, an asymptotic expansion of `F`
at its leading singularity `α₀`, in a sector of opening more than `π`, gives one of `f` at
infinity with the factors `e^{α₀ t}` and `1/Γ(−ν_n)`. Widder's theorem characterizes the Laplace
transforms of bounded functions by the norm `sup x^{k+1}/k! ‖r⁽ᵏ⁾(x)‖`, which equals the `L^∞`
norm, and its vector form represents every function of finite norm through a Lipschitz function.
The roadmap ends with the heat-kernel pairs `e^{−a√s}` and `e^{−a√s}/√s` for complex `a` and the
convolution semigroup `ψ_a ∗ ψ_b = ψ_{a+b}`.

The roadmap is the fifth of a family on integral transforms. It is built on the improper
transform of the roadmap LaplaceTransformConditionalConvergenceAndAbscissae, whose half-plane
theory, sector decay, integration rule and convolution rule it consumes, and on Tau Ceti's
absolutely convergent transform and Watson's lemma. Karamata's Tauberian theorem for measures
comes from [InfinitelyDivisibleLawsAndTriangularArrays][idl], and the function form here is its
corollary. Watson's lemma for absolutely convergent integrals is
[AsymptoticExpansions](../AsymptoticExpansions/README.md), and the Bessel pairs, whose Laplace
forms close the roadmap, are [SpecialFunctionsBessel](../SpecialFunctionsBessel/README.md).

## How to read the build

Layer 1 is the Abelian theory as `s → ∞`: the initial value theorem with a power weight, its
logarithmic form, and Watson's lemma, all under conditional convergence. Layer 2 is the Abelian
theory as `s → 0`, with the final value theorem and the Cesàro form as corollaries. Layer 3 is the
Tauberian theory as `x → 0+`: bounded functions (Abel to Cesàro, with the density of the
exponentials in `L¹(0, ∞)`), the Hardy–Littlewood theorem,
the theorem under a local oscillation bound, Tauber's equivalence, the one-sided theorem for real
functions, and Karamata's theorem for functions as a corollary of the measure form. Layer 4 is
the expansion of the original from the leading singularity of the transform. Layer 5 is Widder's
theory of transforms of bounded functions: the Widder norm with the Lipschitz representation and
its isometry, the norm identity, and the scalar characterization. Layer 6 is the heat-kernel
pairs and their convolution semigroup, with the Bessel pairs as corollaries of their owners.

Every section needs only earlier sections and the suppliers. Layers 1 and 2 are independent of
each other; Layer 3 uses 2.1 (in 3.4); Layer 5 uses the density of the exponentials of 3.1;
Layers 4 and 6 use only the suppliers and earlier sections of their own layer.

## Conventions

- **Values.** `E` is a complex Banach space (`NormedAddCommGroup E`, `NormedSpace ℂ E`,
  `CompleteSpace E`). Section 3.5, the density statement of 3.1 (real `L¹(0, ∞)`), the function
  forms of 3.6 (`g ≥ 0`) and Layer 6 are scalar; 5.3 is stated for `ℂ`, where the Radon–Nikodym
  property holds; the rest is `E`-valued, including the norm identity 5.2.
- **The improper transform** is the one of LaplaceTransformConditionalConvergenceAndAbscissae
  §1.1: `HasImproperLaplace f s F` says that `f` is locally integrable on `[0, ∞)` and
  `∫₀^T e^{−st} f(t) dt → F` as `T → ∞`; `ImproperLaplaceConvergent f s` is
  `∃ F, HasImproperLaplace f s F`; and `improperLaplace f s` is the limit of the truncated
  integrals, unspecified where they diverge. No statement below uses `improperLaplace` at a point
  where the hypotheses do not give convergence. `Suggested.lean` copies the three definitions
  verbatim. Tau Ceti's `TauCeti.HasLaplace` is the absolutely convergent transform; it is used
  where the source theorem gives absolute convergence (Layers 5 and 6).
- **Sectors.** At infinity, the sector `|arg s| ≤ arccos δ` with `0 < δ ≤ 1` is the filter
  `cocompact ℂ ⊓ 𝓟 {s | δ * ‖s‖ ≤ s.re}`; at the origin it is
  `𝓝[{s | s ≠ 0 ∧ δ * ‖s‖ ≤ s.re}] 0`. For `δ > 1` the sets are `{0}` and `∅`, the filters
  are `⊥`, and the statements are vacuous. Real limits `x → 0+` are along `𝓝[>] 0`.
- **Powers** are principal: `(t : ℂ) ^ ν` for `t > 0` is `exp(ν log t)`, and `s ^ w` for
  `Re s > 0` uses the principal logarithm, so `s ^ (1/2)` is the root with positive real part.
- **Asymptotic expansions** are Tau Ceti's `Asymptotics.HasAsymptoticExpansion l φ a f`: for every
  `N`, `f − ∑_{n<N} φ n • a n = O(φ N)` along `l`. For exponents with strictly increasing real
  parts this is equivalent to `o` of the last retained term
  (`Asymptotics.HasAsymptoticExpansion.isLittleO`), the form of Doetsch's statements.
- **Reciprocal Gamma.** Mathlib's `Complex.Gamma` is `0` at `0, −1, −2, …` and `0⁻¹ = 0`, so
  `(Complex.Gamma (-ν))⁻¹` is the entire function `1/Γ(−ν)`, which vanishes at `ν = 0, 1, 2, …`.
- **The Widder norm** `widderNorm r = sup_{x > 0, k ≥ 0} x^{k+1}/k! ‖r⁽ᵏ⁾(x)‖` takes values in
  `ℝ≥0∞`; a real supremum would give the junk value `0` for an unbounded family.
  `r⁽ᵏ⁾` is `iteratedDeriv k r`, which agrees on `(0, ∞)` with the derivatives of `r` there when
  `r` is smooth on `(0, ∞)`.
- **The first-passage kernel** is `ψ_a(t) = a/(2√π) t^{−3/2} e^{−a²/(4t)}` for `t > 0`, with
  complex `a` (`firstPassageKernel a t`); its values for `t ≤ 0` do not enter any statement. It
  is not the Gauss–Weierstrass kernel `TauCeti.heatKernel t x = (4πt)^{−n/2} e^{−‖x‖²/(4t)}` of
  the pinned Tau Ceti; for real `a > 0` and `n = 1`, `ψ_a(t) = (a/t) · TauCeti.heatKernel t a`
  (6.1).

## Layer 1: Abelian theorems as `s → ∞`

### 1.1 The initial value theorem

- **The Abelian theorem at infinity**
  (`ImproperLaplaceConvergent.tendsto_cpow_smul_improperLaplace`): if the improper integral of
  `f` converges at some `s₀`, `Re ν > −1` and `t^{−ν} f(t) → A` as `t → 0+`, then
  `s^{ν+1} F(s) → Γ(ν + 1) A` as `s → ∞` in every sector `δ|s| ≤ Re s`, `δ > 0` (Doetsch,
  Theorems 33.3 and 33.4, p. 226, for complex `ν` in the sector; Arendt–Batty–Hieber–Neubrander
  (ABHN), Propositions 4.1.3 and 4.1.4(b), p. 246, for real `s` and exponentially bounded
  primitive).
- **The initial value** (prose corollary): if `f(0+)` exists, `s F(s) → f(0+)` in every sector
  (Doetsch, Theorem 33.4, p. 226). Route: the case `ν = 0`.
- **The initial value of a derivative** (prose corollary): if `g 0, …, g n` satisfy the
  hypotheses of the differentiation rule of LaplaceTransformConditionalConvergenceAndAbscissae
  §3.3 and `g n (0+)` exists, then `sⁿ⁺¹ G₀(s) − ∑_{k<n} s^{n−k} g k (0+) → g n (0+)` in every
  sector (ABHN, Corollary 4.1.5, p. 246, for `n = 1`). Route: 1.1 at `ν = 0` applied to `g n`,
  with the differentiation rule.

*Proof route.* By damping (LaplaceTransformConditionalConvergenceAndAbscissae §3.1) take
`Re s₀ < 0`; in the sector `Re s → ∞`, so it suffices to treat `Re s > Re s₀ + 1`. Split at a
small `η > 0`. On `(0, η)` write `f(t) = t^ν (A + ε(t))` with `‖ε‖ ≤ ε₀` there; the complex Gamma
integral gives `∫₀^η e^{−st} t^ν dt = Γ(ν + 1) s^{−ν−1} + O(e^{−η Re s})`, and
`|s^{ν+1}| ∫₀^η e^{−t Re s} t^{Re ν} ε₀ dt ≤ C_δ ε₀ Γ(Re ν + 1)`, since `|s| ≤ Re s / δ` and
`|s^{ν+1}| ≤ |s|^{Re ν + 1} e^{π|Im ν|/2}`. On `(η, ∞)` the advance rule
(LaplaceTransformConditionalConvergenceAndAbscissae §3.1) writes the tail as `e^{−sη}` times an
improper transform that converges at `s₀`, which tends to `0` in the sector by §2.1 of that
roadmap; the factor `|s^{ν+1}| e^{−η Re s}` tends to `0` in the sector. Let `η → 0`.

*Needs:* LaplaceTransformConditionalConvergenceAndAbscissae §§2.1, 3.1, 3.3; AsymptoticExpansions
§4.1.

**Checks.**
- `f(t) = sin t / t`, `ν = 0`, `A = 1`: `F(s) = arctan(1/s)` (absolutely convergent for
  `Re s > 0`, conditionally at `s = 0`), and `s arctan(1/s) = 1 − 1/(3s²) + …`; at
  `s = 100 + 100i` it is `1 + 1.7·10⁻⁵ i` (mpmath).
- `f = t^ν` with `Re ν > −1`: `F(s) = Γ(ν + 1) s^{−ν−1}` for `Re s > 0`, so the limit is attained.
- Negative control for the converse (Doetsch, p. 226): `f(t) = (πt)^{−1/2} cos(1/t)` has
  `F(s) = s^{−1/2} e^{−√(2s)} cos √(2s)` (Doetsch, table, p. 321, no. 57 at `a = 2`; 6.2 below),
  so `s^{1/2} F(s) → 0` in every sector, while `t^{1/2} f(t) = π^{−1/2} cos(1/t)` has no limit.
  At `s = 2` both sides are `−0.0398237942…` (mpmath).
- Negative control for the sector: `f = 1_{[0,1]}` has `f(0+) = 1` and
  `s F(s) = 1 − e^{−s}` for all `s`, which tends to `1` in every sector but has no limit along the
  imaginary axis `s = iy`.

### 1.2 The logarithmic Abelian theorem

- **The logarithmic Abelian theorem**
  (`ImproperLaplaceConvergent.tendsto_rpow_div_log_smul_improperLaplace`): if the improper
  integral of `f` converges at some `s₀`, `β > −1` is real and `f(t)/(t^β log(1/t)) → A` as
  `t → 0+`, then `x^{β+1} F(x) / log x → Γ(β + 1) A` as real `x → ∞` (Doetsch, Theorem 33.6,
  p. 227, for real `f`, real `A ≠ 0` and `f` continuous near `0`, in the form
  `F(x) ∼ A Γ(β + 1) x^{−β−1} (log x − ψ(β + 1))`; the factor `log x − ψ(β + 1)` is
  asymptotic to `log x`; here adapted to `E`-valued `f` and to `A = 0`, without continuity).

*Proof route.* Subtract `A t^β log(1/t)`, whose transform at real `x > 0` is
`Γ(β + 1) x^{−β−1} (log x − ψ(β + 1))` (Tau Ceti's logarithmic Gamma moment at real rate,
`TauCeti/Analysis/SpecialFunctions/Gamma/IntegralComplexRate.lean`). The remainder is
`o(t^β log(1/t))` at `0+`; split at `η` as in 1.1: on `(0, η)` it contributes at most
`ε₀ x^{−β−1} (log x + C)` by the absolute logarithmic moment bound
`∫₀^∞ e^{−xt} t^{β} |log t| dt ≤ x^{−β−1} (M + Γ(β + 1) |log x|)` of the same Tau Ceti module, and
the tail is `O(e^{−ηx/2})` (the advance rule and the sector decay, as in 1.1).

*Needs:* LaplaceTransformConditionalConvergenceAndAbscissae §§2.1, 3.1; Tau Ceti
`TauCeti/Analysis/SpecialFunctions/Gamma/IntegralComplexRate.lean`.

**Checks.**
- `f(t) = log(1/t)`, `β = 0`, `A = 1`: `F(x) = (log x + γ)/x`, and
  `x F(x)/log x = 1 + γ/log x → 1`; at `x = 10⁸` the quotient is `1.0313…`, which shows the slow
  logarithmic approach.
- `β = 1/2`, `x = 7`: `∫₀^∞ e^{−7t} t^{1/2} log(1/t) dt = 0.0913691085…` and
  `Γ(3/2) 7^{−3/2} (log 7 − ψ(3/2))` agree (mpmath).
- Negative control for the weight: with `x^{β+1}` alone, without `log x`, the quotient tends to
  `∞` for `A ≠ 0`.
- The adaptation to `A = 0`: `f(t) = t^{1/2}` has `f(t)/(t^{1/2} log(1/t)) → 0`, and
  `x^{3/2} F(x)/log x = Γ(3/2)/log x → 0` (`0.04811…` at `x = 10⁸`, mpmath).
- Negative control for convergence: `f = log(1/t)` on `(0, 1)` and `f = e^{t²}` on `[1, ∞)`
  satisfies the hypothesis at `0+` with `β = 0`, `A = 1`, but its transform converges nowhere, so
  `F` is the unspecified value of `improperLaplace` and no limit follows.

### 1.3 Watson's lemma for a conditionally convergent integral

- **Watson's lemma under conditional convergence**
  (`ImproperLaplaceConvergent.hasAsymptoticExpansion_improperLaplace`): if the improper integral
  of `f` converges at some `s₀` and `f` has the expansion `∑ c_n t^{ν_n}` as `t → 0+`, with
  `−1 < Re ν₀ < Re ν₁ < ⋯`, then `F` has the expansion `∑ Γ(ν_n + 1) c_n s^{−ν_n−1}` as `s → ∞`
  in every sector `δ|s| ≤ Re s`, `δ > 0` (Doetsch, Theorem 33.7, p. 228).
- **The logarithmic expansion** (prose corollary): for real exponents `−1 < λ₀ < λ₁ < ⋯`, an
  expansion `f(t) ∼ log(1/t) ∑ c_n t^{λ_n}` as `t → 0+` gives
  `F(x) ∼ ∑ c_n Γ(λ_n + 1) x^{−λ_n−1} (log x − ψ(λ_n + 1))` as real `x → ∞` (Doetsch,
  Theorem 33.9, p. 230). Route: as below, with the logarithmic remainder estimate of Tau Ceti's
  `TauCeti/Analysis/LaplaceTransform/Watson/Log.lean` for the head and the logarithmic Gamma
  moment of 1.2 for the terms.

*Proof route.* Split at `1`. The head `∫₀¹ e^{−st} f(t) dt` is an absolutely convergent integral of
a function with the given expansion and compact support, the setting of Watson's lemma in a sector
(AsymptoticExpansions §4.2); for each `N` its remainder is the transform of
`1_{(0,1]} (f − ∑_{n<N} c_n t^{ν_n})`, which is `O(t^{Re ν_N})`, and Tau Ceti's remainder bound
`TauCeti/Analysis/LaplaceTransform/Remainder.lean` (vector-valued) bounds it by
`O((Re s)^{−Re ν_N − 1})`, comparable to `|s^{−ν_N−1}|` in the sector. The terms
`∫₁^∞ e^{−st} t^{ν_n} dt` are `O(e^{−Re s})`. The tail `∫₁^∞ e^{−st} f(t) dt` is `e^{−s}` times an
improper transform converging at `s₀` (the advance rule), which tends to `0` in the sector, so it is
`O(e^{−Re s/2})`, smaller than every power.

*Needs:* LaplaceTransformConditionalConvergenceAndAbscissae §§2.1, 3.1; AsymptoticExpansions
§§4.1, 4.2; Tau Ceti `TauCeti/Analysis/LaplaceTransform/Remainder.lean`,
`TauCeti/Analysis/LaplaceTransform/Watson/Log.lean`,
`TauCeti/Analysis/SpecialFunctions/Gamma/IntegralComplexRate.lean`.

**Checks.**
- `f(t) = sin t / t = ∑ (−1)^n t^{2n}/(2n + 1)!`, whose integral converges only conditionally at
  `s = 0`: the expansion is `∑ (−1)^n s^{−2n−1}/(2n + 1)`, the expansion of `arctan(1/s)`; six
  terms at `s = 5 + 3i` agree with `arctan(1/s)` to `8·10⁻¹²` (mpmath).
- A convergent power series of `f` at `0` gives in general only an asymptotic expansion of `F`:
  `f(t) = (1 + t)^{−1} = ∑ (−t)^n` gives `∑ (−1)^n n! s^{−n−1}`, which diverges for every `s`.
- Negative control for the exponents: `Re ν₀ > −1` cannot be dropped; `t^{−1}` is not locally
  integrable, and `HasImproperLaplace` requires local integrability.

## Layer 2: Abelian theorems as `s → 0`

### 2.1 The Abelian theorem at the origin

- **The Abelian theorem at the origin** (`tendsto_cpow_smul_improperLaplace_nhdsZero`): if `f`
  is locally integrable on `[0, ∞)`, `Re ν > −1` and `t^{−ν} f(t) → A` as `t → ∞`, then the
  transform converges absolutely on `Re s > 0`, and `s^{ν+1} F(s) → Γ(ν + 1) A` as `s → 0` in
  every sector `δ|s| ≤ Re s`, `δ > 0` (Doetsch, Theorem 34.1, pp. 231–232; ABHN, Proposition
  4.1.4(a), p. 246, for real `s` and the Cesàro hypothesis).
- **The final value theorem in the sector** (prose corollary): if `∫₀^∞ f` converges as an improper
  integral to `A`, then `F(s) → A` as `s → 0` in every sector (Doetsch, Theorem 34.3, p. 233,
  applied to the primitive `Φ` below; ABHN, Theorem 4.1.2(d), p. 245, for real `s`). Route: by the
  integration rule (LaplaceTransformConditionalConvergenceAndAbscissae §3.2) `F(s) = s G(s)` for
  `Re s > 0`, with `G` the transform of the primitive `Φ(t) = ∫₀^t f`, and `Φ(t) → A`; apply 2.1
  with `ν = 0` to `Φ`.
- **The Cesàro form** (prose corollary): if `t⁻¹ ∫₀^t f → A`, then the improper integral of `f`
  converges on `Re s > 0` and `s F(s) → A` as `s → 0` in every sector (ABHN, Theorem 4.1.2(c),
  p. 245, for real `s`). Route: `Φ(t) = O(t)`, so the improper
  integral of `f` converges on `Re s > 0` by the growth characterization of the abscissa
  (LaplaceTransformConditionalConvergenceAndAbscissae §1.4); then 2.1 with `ν = 1` applied to
  `Φ`, and the integration rule.
- **The shifted form** (prose corollary): if `e^{−s₀t} t^{−ν} f(t) → A` as `t → ∞`, then
  `(s − s₀)^{ν+1} F(s) → Γ(ν + 1) A` as `s → s₀` in every sector with vertex `s₀` (Doetsch,
  Theorem 34.4, p. 233). Route: damping.

*Proof route.* Absolute convergence: on `(T, ∞)` the bound `‖f(t)‖ ≤ (‖A‖ + 1) t^{Re ν}` makes
`e^{−t Re s} f` integrable. Limit: write `f(t) = t^ν (A + ε(t))` for `t ≥ T` with `‖ε‖ ≤ ε₀`. The
part on `(0, T)` is bounded by `∫₀^T ‖f‖`, and `|s^{ν+1}| → 0` since `Re ν + 1 > 0`. On
`(T, ∞)` the complex Gamma integral gives `s^{ν+1} ∫_T^∞ e^{−st} t^ν dt → Γ(ν + 1)`, and the
error is at most `|s^{ν+1}| ε₀ Γ(Re ν + 1) (Re s)^{−Re ν − 1} ≤ C_δ ε₀` in the sector.

*Needs:* LaplaceTransformConditionalConvergenceAndAbscissae §§1.4, 3.1, 3.2;
AsymptoticExpansions §4.1; Tau Ceti `TauCeti.HasLaplace`.

**Checks.**
- `f(t) = (1 + t)^{−1/2}`, `ν = −1/2`, `A = 1`: `F(s) = √(π/s) e^s erfc √s`, so
  `s^{1/2} F(s) = √π e^s erfc √s → √π`; at `s = 10⁻⁶ + 5·10⁻⁷ i` the value is
  `1.7704 − 0.0005i` against `√π = 1.77245…` (mpmath).
- Final value: `f(t) = sin t / t`, `F(x) = arctan(1/x) → π/2 = ∫₀^∞ sin t / t dt`.
- Negative control for the converse (Doetsch, p. 233): `f = sin` has `s F(s) = s/(s² + 1) → 0`
  and `F(s) → 1`, while `f(t)` has no limit and `∫₀^T sin = 1 − cos T` does not converge.
- Negative control for `Re ν > −1`: `f(t) = (1 + t)^{−1}` has `t f(t) → 1` (`ν = −1`), and
  `F(s) = e^s E₁(s) → ∞` as `s → 0+` (`17.84…` at `s = 10⁻⁸`), not `Γ(0) · 1`.

## Layer 3: Tauberian theorems as `x → 0+`

### 3.1 Bounded functions: from Abel to Cesàro means

- **Abel to Cesàro for bounded functions** (`tendsto_average_of_tendsto_smul_improperLaplace`):
  if `f` is locally integrable on `[0, ∞)`, `‖f(t)‖ ≤ M` for almost every `t ≥ τ`, and
  `x F(x) → A` as real `x → 0+`, then `t⁻¹ ∫₀^t f → A` (ABHN, Theorem 4.2.7, p. 250). The
  transform converges absolutely for `x > 0`.
- **Density of the exponentials** (`topologicalClosure_span_exp_neg_mul_eq_top`): the functions
  `e^{−βu}`, `β > 0`, span a dense subspace of `L¹(0, ∞)` (ABHN, Lemma 1.7.1, p. 40, for the
  exponents `a + nb`).

*Proof route* (ABHN's proof). Reduce to `τ = 0` by changing `f` on `[0, τ]`, which changes
`x F(x)` by `O(x)` and the Cesàro mean by `O(1/t)`. For `α, β > 0`,
`β ∫₀^∞ e^{−βu} f(αu) du = x F(x)` at `x = β/α`, which tends to `A` as `α → ∞`. So
`∫₀^∞ h(u) f(αu) du → A ∫₀^∞ h` for `h` in the span of the exponentials `e^{−βu}`, and by the
uniform bound `‖f‖ ≤ M` for every `h` in its closure, which is `L¹(0, ∞)` by the density of the
exponentials. Take `h = 1_{[0,1]}`: `∫₀¹ f(αu) du = α⁻¹ ∫₀^α f`.

Density (ABHN's proof): `g ↦ e^{−t} g(e^{−t})` maps `L¹(0, 1)` isometrically onto `L¹(0, ∞)`
and the monomial `v^{β−1}` to `e^{−βt}`. Continuous functions are dense in `L¹(0, 1)` (Mathlib
`MeasureTheory.Lp.boundedContinuousFunction_dense`), and polynomials are uniformly dense in the
continuous functions on `[0, 1]` (Weierstrass, Mathlib `polynomialFunctions_closure_eq_top`), so
the polynomials are dense in `L¹(0, 1)` and their images, the span of the `e^{−βt}`,
`β = 1, 2, …`, are dense in `L¹(0, ∞)`.

*Needs:* Tau Ceti `TauCeti.HasLaplace`; Mathlib `polynomialFunctions_closure_eq_top`,
`MeasureTheory.Lp.boundedContinuousFunction_dense`.

**Checks.**
- `f = cos t`: `x F(x) = x²/(x² + 1) → 0` and `t⁻¹ ∫₀^t cos = sin t / t → 0`.
- Negative control for boundedness (ABHN, p. 250): `f(t) = t sin t` has
  `x F(x) = 2x²/(x² + 1)² → 0` (`F(3) = 0.06`, mpmath), but
  `t⁻¹ ∫₀^t f = sin t / t − cos t` has no limit.
- The converse direction is 2.1's Cesàro form, so for bounded `f` the two means have the same
  limit whenever either exists.
- Density, the isometry at a monomial: `∫₀¹ v^{β−1} dv = 1/β = ∫₀^∞ e^{−βt} dt`.
- Negative control for the norm: the span is not dense in `L^∞(0, ∞)`; every combination of
  exponentials tends to `0` at `∞`, so the constant `1` is at `L^∞` distance at least `1` from it.

### 3.2 The Hardy–Littlewood theorem

- **The Hardy–Littlewood Tauberian theorem**
  (`hasImproperLaplace_zero_of_tendsto_improperLaplace`): if `f` is locally integrable on
  `[0, ∞)` and `t ‖f(t)‖ ≤ M` for almost every `t ≥ τ`, then the transform converges absolutely
  on `Re s > 0`; if moreover `F(x) → A` as real `x → 0+`, then `∫₀^∞ f` converges as an improper
  integral to `A` (ABHN, Theorem 4.2.9, p. 253, vector-valued; Widder, Chapter V, Corollary 4.5a,
  p. 196, scalar, in a one-sided form).

*Proof route* (ABHN's proof). Reduce to `τ = 0` by the advance rule
(LaplaceTransformConditionalConvergenceAndAbscissae §3.1), replacing `f` by `f(· + τ)`. With
`Φ(t) = ∫₀^t f`, `‖Φ(t) − F(1/t)‖ ≤ M (sup_{0<r≤1} (1 − e^{−r})/r + ∫₁^∞ e^{−r} dr/r)`, so `Φ` is
bounded. `Φ` has Abel limit `A`, since `x · (transform of Φ)(x) = F(x)` by the integration rule
(LaplaceTransformConditionalConvergenceAndAbscissae §3.2). By 3.1, `Φ` has Cesàro limit `A`. And
`‖Φ(t) − Φ(u)‖ ≤ M log(t/u)` for `t ≥ u ≥ τ`: `Φ` oscillates feebly, and a feebly oscillating
function with a Cesàro limit converges to it (ABHN, Theorem 4.2.5, p. 249, a two-line estimate on
`[t(1 − δ), t(1 + δ)]`).

*Needs:* §3.1; LaplaceTransformConditionalConvergenceAndAbscissae §§3.1, 3.2.

**Checks.**
- `f(t) = sin t / t` (ABHN, Example 4.2.10, p. 254): `|t f(t)| ≤ 1` and
  `F(x) = π/2 − arctan x → π/2`, so `∫₀^∞ sin t / t dt = π/2`.
- Negative control for the Tauberian condition: `f = cos` has `F(x) = x/(x² + 1) → 0`, but
  `∫₀^T cos = sin T` does not converge; `t cos t` is unbounded.
- Absolute convergence for `Re s > 0` needs the bound: `f(t) = e^{t}` violates it and converges
  nowhere on `Re s ≤ 1`.

### 3.3 A Tauberian theorem for the function itself

- **The Tauberian theorem under a local oscillation bound**
  (`tendsto_of_tendsto_smul_improperLaplace`): let the improper transform of `f` converge for
  every real `x > 0`, let `t ‖f(t) − f(u)‖ ≤ M` whenever `t ≥ τ`, `u ≥ 0` and `|u − t| ≤ δ₀`, and
  let `x F(x) → A` as real `x → 0+`. Then `f(t) → A` as `t → ∞` (ABHN, Theorem 4.2.14, p. 255).
- **The primitive form** (prose corollary): if
  `limsup_{t→∞} ∫_t^{t+δ} ‖r f(r)‖ dr < ∞` for some `δ > 0` and `F(x) → A` as `x → 0+`, then
  `∫₀^t f → A` (ABHN, Theorem 4.2.15, p. 256). Route: 3.3 applied to `Φ(t) = ∫₀^t f`, which
  satisfies the oscillation bound, with the integration rule.

*Proof route* (ABHN's proof). For `0 < δ < δ₀` the mean `f_δ(t) = δ⁻¹ (f(t + δ) − f(t))` satisfies
`t ‖f_δ(t)‖ ≤ M/δ` for large `t`, and its transform tends to `A − δ⁻¹ ∫₀^δ f` as `x → 0+` (ABHN,
Lemma 4.2.12, p. 255, by the advance rule). By 3.2, `∫₀^t f_δ → A − δ⁻¹ ∫₀^δ f`, that is,
`δ⁻¹ ∫_t^{t+δ} f → A`. The oscillation bound gives
`‖f(t) − δ⁻¹ ∫_t^{t+δ} f‖ ≤ M/t → 0`.

*Needs:* §3.2; LaplaceTransformConditionalConvergenceAndAbscissae §§3.1, 3.2.

**Checks.**
- `f = Si`, the sine integral: `|Si(t) − Si(u)| ≤ |t − u|/(t − δ₀)` gives the bound, and
  `x F(x) = arctan(1/x) → π/2` (at `x = 2`, `x F(x) = 0.4636476…` = `arctan(1/2)`, mpmath), so
  `Si(t) → π/2`.
- Negative control: `f = sin` has `x F(x) → 0` but no limit; `t |sin t − sin u|` is unbounded.

### 3.4 Tauber's theorem

- **Tauber's theorem as an equivalence** (`hasImproperLaplace_zero_iff_isLittleO`): let the
  improper transform of `f` converge for every real `x > 0`, with `F(x) → A` as `x → 0+`. Then
  `∫₀^∞ f` converges to `A` if and only if `∫₀^t u f(u) du = o(t)` as `t → ∞` (Widder, Chapter V,
  Theorem 3b, p. 187, for Laplace–Stieltjes integrals; here `E`-valued, with the same proof).
- **Tauber's `o(1/t)` theorem** (prose corollary): if `t f(t) → 0`, then `F(x) → A` implies
  `∫₀^∞ f = A` (Widder, Chapter V, Theorem 3a, p. 186). Route: `t⁻¹ ∫₀^t u f(u) du` is the Cesàro
  mean of `u f(u) → 0`.

*Proof route* (Widder's proof). With `β(t) = ∫₀^t u f(u) du` and `Φ(t) = ∫₀^t f`,
`β(t) = t Φ(t) − ∫₀^t Φ`, which gives the forward direction. Conversely, integration by parts
gives `∫₁^∞ e^{−xu} f(u) du = −β(1) e^{−x} + x ∫₁^∞ e^{−xu} β(u) u⁻¹ du + ∫₁^∞ e^{−xu} β(u) u⁻² du`.
The middle term tends to `0` by 2.1 applied to `β(u)/u → 0` (Widder, Chapter V, Corollary 1a,
p. 182), so the transform at `x` of `h(u) = 1_{[1,∞)}(u) β(u) u⁻²` tends to
`A − Φ(1) + β(1)`. Since `u h(u) → 0`, Tauber's direct estimate applies to `h`:
`‖∫₁^T h − 𝓛h(1/T)‖ ≤ T⁻¹ ∫₁^T u ‖h(u)‖ du + sup_{u ≥ T} u ‖h(u)‖ · ∫₁^∞ e^{−v} v⁻¹ dv`, and both
terms tend to `0`. So `∫₁^∞ h` converges, and integrating by parts back gives `Φ(t) → A`.

*Needs:* §2.1.

**Checks.**
- `f = cos`: `∫₀^t u cos u du = t sin t + cos t − 1` (`4.3528…` at `t = 7`, mpmath) is not
  `o(t)`, and `∫₀^T cos` diverges, though `F(x) → 0`: both sides of the equivalence are false.
- `f(t) = sin t / t`: `∫₀^t sin u du = 1 − cos t = o(t)`, and `∫₀^∞ f = π/2 = lim F`: both sides
  are true.
- Negative control for the Abel hypothesis: `f(t) = 1/((1 + t) log(2 + t))` has
  `∫₀^t u f(u) du ∼ t/log t = o(t)`, but `∫₀^T f ∼ log log T` diverges and `F(x) → ∞`.

### 3.5 The one-sided Tauberian theorem

- **The one-sided theorem**
  (`hasImproperLaplace_zero_of_tendsto_improperLaplace_of_le_mul`): let `f` be real, let its
  improper transform converge for every real `x > 0` with `F(x) → A` as `x → 0+`, and let
  `t f(t) ≥ −K` for almost every `t ≥ τ`. Then `∫₀^∞ f` converges as an improper integral to `A`
  (Widder, Chapter V, Corollary 4.5a, p. 196; Theorem 4.5, p. 195, for Laplace–Stieltjes
  integrals).

*Proof route* (Widder's proof). Reduce to `τ = 0` (a change of `f` on `[0, τ]` changes both sides by
the same continuous amount) and to `K ≥ 0` (replace `K` by `max K 0`). The transform `F` is smooth
on `(0, ∞)` with `F″(x) = ∫₀^∞ t² e^{−xt} f(t) dt ≥ −K ∫₀^∞ t e^{−xt} dt = −K/x²`
(LaplaceTransformConditionalConvergenceAndAbscissae §1.5). Landau's lemma (Widder, Chapter V,
Theorem 4.4, p. 193: if `G(x) = o(1)` as `x → 0+` and `G″(x) ≥ −C/x²`, then `G′(x) = o(1/x)`; proved
by Taylor's theorem on `[x, x(1 + δ)]`) applied to `G = F − A` gives `F′(x) = o(1/x)`. The measure
`μ = (t f(t) + K) dt` on `ℝ≥0` is nonnegative with transform `−F′(x) + K/x ∼ K/x`; the improper
integral of the nonnegative function `e^{−xt} (t f(t) + K)` converges for every `x > 0` (the
transform of `t f(t)` is `−F′`, LaplaceTransformConditionalConvergenceAndAbscissae §1.5), so it is
Lebesgue integrable by monotone convergence, as §6.4 requires. Karamata's theorem
(InfinitelyDivisibleLawsAndTriangularArrays §6.4 with `ρ = 1`, `L ≡ 1` and `c = K`) gives
`∫₀^t u f(u) du + Kt ∼ Kt`, that is, `∫₀^t u f(u) du = o(t)` (for `K = 0` the measure has transform
`o(1/x)` and mass `o(t)` by the same theorem with `c = 0`). Then 3.4 gives the claim.

*Needs:* §3.4; InfinitelyDivisibleLawsAndTriangularArrays §6.4;
LaplaceTransformConditionalConvergenceAndAbscissae §1.5.

**Checks.**
- `f(t) = sin t / t`: `t f(t) ≥ −1`, `F(x) → π/2`, and `∫₀^∞ f = π/2`.
- Negative control for "real": `f(t) = i cos t` has `Re(t f(t)) = 0 ≥ 0` and
  `F(x) = i x/(x² + 1) → 0`, but `∫₀^T f = i sin T` diverges; a one-sided bound on the real part
  does not suffice for complex `f`.
- Negative control for the one-sided bound: `f = cos` has `F(x) → 0` and `t cos t` unbounded
  below; `∫₀^T cos` diverges.
- A case where only the one-sided bound holds: `f(t) = sin t / t + g(t)` with `g ≥ 0` a sum of
  bumps of height `n` and width `n^{−3}` at `t = n`; `t g(t)` is unbounded, so 3.2 does not apply,
  but `∫ g < ∞`, and `∫₀^∞ f = π/2 + ∫ g = lim F`.

### 3.6 Karamata's theorem for functions

- **Karamata's theorem for functions** (prose corollary): let `g ≥ 0` be locally integrable on
  `[0, ∞)` with `∫₀^∞ e^{−xt} g(t) dt < ∞` for every `x > 0`, let `ρ ≥ 0` and let `L` be slowly
  varying. Then `x^{ρ} L(1/x)⁻¹ ∫₀^∞ e^{−xt} g(t) dt → c` as `x → 0+` if and only if
  `∫₀^t g / (t^ρ L(t)) → c / Γ(ρ + 1)` as `t → ∞` (ABHN, Theorem 4.2.8, p. 251, scalar case with
  constant `L`; Widder, Chapter V, Theorem 4.3, p. 192, for constant `L`). Route: the measure form
  of InfinitelyDivisibleLawsAndTriangularArrays §6.4 applied to `μ = g dt` on `ℝ≥0`, whose mass
  function is `∫₀^x g`; the same section's form at the origin, with `L` measurable, gives the
  version as `x → ∞`.
- **The Cesàro form** (prose corollary): for `f ≥ 0` locally integrable, `β > −1` and
  `x^{β+1}/Γ(β + 1) ∫₀^∞ e^{−xt} t^β f(t) dt → c` as `x → 0+`, the Cesàro means
  `t⁻¹ ∫₀^t f → c` (ABHN, Theorem 4.2.8, p. 251, scalar case). Route: Karamata's theorem for
  `g(t) = t^β f(t)` with `ρ = β + 1` gives `∫₀^t u^β f(u) du ∼ c t^{β+1}/(β + 1)`; then
  integrate by parts against `u^{−β}`.

*Needs:* InfinitelyDivisibleLawsAndTriangularArrays §6.4.

**Checks.**
- `g(t) = t`, `ρ = 2`: `x² ∫₀^∞ e^{−xt} t dt = 1` and `∫₀^t u du / t² = 1/2 = 1/Γ(3)`.
- Negative control for positivity: `g(t) = 1 + t sin t` changes sign; with `ρ = 1` and `L = 1`,
  `x ∫₀^∞ e^{−xt} g(t) dt = 1 + 2x²/(x² + 1)² → 1`, but `t⁻¹ ∫₀^t g = 1 + sin t / t − cos t` has
  no limit.

## Layer 4: the original from the leading singularity

### 4.1 The singular expansion

- **The expansion of the original from the leading singularity**
  (`hasAsymptoticExpansion_atTop_of_singularity`): let `π/2 < ψ < π`, let `F` be holomorphic on
  the sector `S = {s ≠ α₀ : |arg(s − α₀)| ≤ ψ}` and tend to `0` as `|s| → ∞` in `S`, let
  `F(s) ∼ ∑ c_n (s − α₀)^{ν_n}` as `s → α₀` in `S`, with `Re ν_n` strictly increasing, and let
  `f(t)` be the principal-value Bromwich integral of `F` on a line `Re s = a > Re α₀` for
  `t > T`. Then `f(t) ∼ e^{α₀ t} ∑ c_n t^{−ν_n−1}/Γ(−ν_n)` as `t → ∞`, the coefficient being `0`
  when `ν_n ∈ {0, 1, 2, …}` (Doetsch, Theorem 37.1, pp. 254–255).
- **The opening `ψ < π`.** Doetsch allows `ψ = π`, with the two rays of the contour on the two
  sides of a branch cut. With the principal argument used here the set `S` at `ψ = π` would be
  the punctured plane `ℂ ∖ {α₀}`, on which a branch point such as `(s − α₀)^{−1/2}` is not
  holomorphic. The case `ψ = π` adds nothing for real `t`: a function that satisfies Doetsch's
  hypotheses at `ψ = π` satisfies those stated here for every `ψ ∈ (π/2, π)`, with the same
  conclusion.

*Proof route* (Doetsch's proof). Shift `α₀` to `0` by damping. By Cauchy's theorem and the decay of
`F` at infinity in `S` (Jordan's lemma on the arcs), the Bromwich line can be replaced for `t > 0`
by the contour `W` that comes from `∞ e^{−iψ}` along the ray, around `0` on a small circle, and back
to `∞ e^{iψ}`. Mathlib's Cauchy theorem is the rectangle form, and the region is not a rectangle:
after `s = e^{w}` the sector without its vertex becomes the strip `|Im w| ≤ ψ`, a product of
intervals, on which the rectangle form gives the transformed integrand a primitive (integrate along
a horizontal and then a vertical side), so its integral over the image of every closed contour in
the sector vanishes. For each `n`, Hankel's loop integral (SpecialFunctionsGamma §8.1, rotated to
the rays `arg s = ±ψ`) gives `(2πi)⁻¹ ∫_W e^{ts} s^{ν} ds = t^{−ν−1}/Γ(−ν)` for `t > 0`. On the rays
`|e^{ts}| = e^{t|s| cos ψ}` with `cos ψ < 0`, so the remainder `F − ∑_{n<N} c_n s^{ν_n}`, which is
`O(|s|^{Re ν_N})` near `0` and of polynomial growth on the rays, contributes `O(t^{−Re ν_N − 1})` by
Watson's lemma along each ray (Tau Ceti's remainder bound
`TauCeti/Analysis/LaplaceTransform/Remainder.lean`); the circle contributes
`O(ε^{Re ν_N + 1} e^{εt})`, and `ε = 1/t` balances both.

*Needs:* SpecialFunctionsGamma §8.1; AsymptoticExpansions §4.2; Tau Ceti
`TauCeti/Analysis/LaplaceTransform/Remainder.lean`; Mathlib
`Complex.integral_boundary_rect_eq_zero_of_differentiable_on_off_countable`,
`Complex.Gamma_neg_nat_eq_zero`.

**Checks.**
- `F(s) = (s + 1)^{−1/2}`, `α₀ = −1`, `ν₀ = −1/2`, `c₀ = 1` (all other `c_n = 0`): the theorem
  gives `f(t) = e^{−t} t^{−1/2}/Γ(1/2)` to all orders, and that is exact; at `s = 3` the
  transform of `e^{−t} t^{−1/2}/√π` is `1/2` (mpmath).
- The vanishing of `1/Γ(−n)`: `F(s) = e^{−√s}/√s` (the pair 6.2 at `a = 1`) has
  `F(s) = s^{−1/2} − 1 + s^{1/2}/2 − s/6 + …` at `0`; the integer powers contribute nothing, and
  the half-integer ones give `f(t) ∼ (πt)^{−1/2} (1 − 1/(4t) + 1/(32t²) − …)`, the expansion of
  `(πt)^{−1/2} e^{−1/(4t)}`; the terms `k < 8` of the expansion of `F` (four of them nonzero)
  give an expansion of `f` that agrees at `t = 50` to `2·10⁻¹²` (mpmath).
- Negative control for the single leading singularity: `F(s) = 1/(s² + 1)` (`f = sin`) has its
  singularities `±i` on one vertical line; every sector `|arg(s − i)| ≤ ψ` with `ψ > π/2`
  contains `−i`, so the hypotheses fail, and indeed `sin t` has no expansion of the form
  `e^{α₀ t} ∑ c_n t^{−ν_n−1}/Γ(−ν_n)`.

## Layer 5: Laplace transforms of bounded functions

### 5.1 The Widder norm and the Lipschitz representation

- **The Widder norm** (`widderNorm`): for `r : ℝ → E`,
  `‖r‖_W = sup_{x > 0, k ≥ 0} x^{k+1}/k! ‖r⁽ᵏ⁾(x)‖ ∈ [0, ∞]` (ABHN, (2.1), p. 64; Widder,
  Chapter VII, §16, Conditions C, p. 315).
- **The Real Representation Theorem** (`widderNorm_lt_top_iff_exists_lipschitzOnWith`): a
  function `r : ℝ → E`, smooth on `(0, ∞)`, has finite Widder norm if and only if
  `r(x) = x 𝓛Φ(x)` on `(0, ∞)` for a function `Φ` Lipschitz on `[0, ∞)` with `Φ(0) = 0` (ABHN,
  Theorem 2.2.1, p. 69, where `r` is the Laplace–Stieltjes transform `∫ e^{−xt} dΦ(t)`).
- **The isometry** (`widderNorm_le_iff_lipschitzOnWith`): for such `Φ` and `r`, `‖r‖_W ≤ K` if
  and only if `Φ` is `K`-Lipschitz on `[0, ∞)`; so `‖r‖_W` is the best Lipschitz constant of `Φ`
  (ABHN, Theorem 2.2.1, p. 69).

*Proof route* (ABHN's proof, pp. 68–71). Necessity and `‖r‖_W ≤ K` for `K`-Lipschitz `Φ`: the
difference quotients `Φ_h(t) = h⁻¹ (Φ(t + h) − Φ(t))`, `h > 0`, are continuous and bounded by
`K`. By the Gamma-average identity of Tau Ceti's
`TauCeti/Analysis/LaplaceTransform/PostWidder.lean`, `x^{k+1} (−1)^k/k! (𝓛Φ_h)⁽ᵏ⁾(x)` is the
average of `Φ_h` against the Gamma law of shape `k + 1` and rate `x`, so its norm is at most `K`.
By the advance rule (LaplaceTransformConditionalConvergenceAndAbscissae §3.1),
`𝓛Φ_h(x) = h⁻¹ ((e^{xh} − 1) 𝓛Φ(x) − e^{xh} ∫₀^h e^{−xt} Φ(t) dt)`, which tends to
`x 𝓛Φ(x) − Φ(0) = r(x)` as `h → 0+`, locally uniformly on `Re z > 0`; the derivatives converge
with it (§1.5 there), and the bound passes to the limit. Sufficiency and
`Lip(Φ) ≤ ‖r‖_W`: the operators `T_k g = ∫₀^∞ g(t) (−1)^k/k! (k/t)^{k+1} r⁽ᵏ⁾(k/t) dt` from
`L¹(0, ∞)` to `E` have norm at most `‖r‖_W`, and `T_k e_x → r(x)` for each exponential
`e_x(t) = e^{−xt}` (ABHN's computation with the homogeneity of `e^{−x/u} u^{k−1}`, pp. 69–71).
The exponentials span a dense subspace of `L¹(0, ∞)` (the density of 3.1), so `T_k` converges
strongly to an operator `T` of norm at most `‖r‖_W` (an `ε/3` argument with the uniform bound).
Then `Φ(t) = T 1_{[0,t]}` is `‖T‖`-Lipschitz with `Φ(0) = 0`. For a partition
`0 = t_0 < t_1 < ⋯ < t_n` the step function `∑_j e_x(t_j) 1_{(t_{j−1}, t_j]}` has image
`∑_j e_x(t_j) (Φ(t_j) − Φ(t_{j−1}))` under `T`, a Riemann–Stieltjes sum, and these step functions
tend to `e_x` in `L¹(0, ∞)` as the mesh tends to `0` and `t_n → ∞`. The sums tend to
`∫₀^∞ e^{−xt} dΦ(t) = x 𝓛Φ(x)` (summation by parts turns them into Riemann sums of
`x ∫ e^{−xt} Φ(t) dt`, and `Φ(t) = O(t)`), so `r(x) = T e_x = x 𝓛Φ(x)`. Uniqueness of `Φ`
identifies it in the isometry: if `Φ` and `Φ′` are Lipschitz with `x 𝓛Φ(x) = x 𝓛Φ′(x)` for
`x > 0`, the transform of `D = Φ − Φ′`, whose abscissa satisfies `σ_c(D) ≤ 0`, vanishes on
`(0, ∞)`, hence on the whole half-plane `Re s > σ_c(D)` by holomorphy (§1.5 there) and the identity
theorem, so `Φ = Φ′` almost everywhere by
LaplaceTransformConditionalConvergenceAndAbscissae §4.2 at `G = 0` and `h = 0`, which is stated for
`E`-valued functions, and everywhere by continuity.

*Needs:* §3.1; LaplaceTransformConditionalConvergenceAndAbscissae §§1.5, 3.1, 4.2; Tau Ceti
`TauCeti.HasLaplace`, `TauCeti/Analysis/LaplaceTransform/PostWidder.lean`.

**Checks.**
- `widderNorm`, `r(x) = 1/x` (`Φ(t) = t`, `f = 1`): `x^{k+1}/k! · k!/x^{k+1} = 1` for all `k`
  and `x`, so `‖r‖_W = 1`, and `Φ` is `1`-Lipschitz and not `K`-Lipschitz for `K < 1`.
- `widderNorm`, `r(x) = (x + 1)^{−2}` (`f = t e^{−t}`, Widder's example, pp. 315, 317): the
  maximum over
  `x` of the `k`-th term is `((k + 1)/(k + 2))^{k+2}` at `x = k + 1`, which increases to
  `1/e = ‖t e^{−t}‖_∞` (`0.366962…` at `k = 199`, mpmath).
- `widderNorm`, `r(x) = (1 − e^{−x})/x` (`Φ(t) = min(t, 1)`): the supremum over `k < 8`,
  `x < 50` is `1.0` (mpmath), the Lipschitz constant of `Φ`.
- Negative control for the weight: with `x^k/k!` in place of `x^{k+1}/k!` the norm of `1/x` would
  be `∞` (the `k = 0` term is `1/x`), so the `1`-Lipschitz `Φ(t) = t` would not be represented.
- Negative control for `ℝ≥0∞`: `r(x) = x^{−1/2}` has `k = 0` term `x^{1/2}`, unbounded, so
  `‖r‖_W = ⊤`; a real supremum `⨆` would be the junk value `0`.
- `r(x) = e^{−x}`, the transform of the Dirac measure at `1`: the `k`-th term at `x = k + 1` is
  `(k + 1)^{k+1} e^{−k−1}/k! ∼ √(k/(2π))` (`4.006…` at `k = 100`, mpmath), so `‖r‖_W = ⊤`; the
  step `1_{[1,∞)}` is not Lipschitz.
- Negative control for `Φ(0) = 0`: `Φ = 1` (constant) has `x 𝓛Φ(x) = 1`, whose `k = 0` term is
  `x`, unbounded; the isometry needs `Φ(0) = 0`.

### 5.2 The norm identity

- **The norm identity** (`eLpNorm_top_eq_widderNorm`): for `f` essentially bounded on `(0, ∞)`,
  `‖f‖_∞ = ‖F‖_W` (Widder, Chapter VII, Theorems 16a and 16b, pp. 315–316, scalar; ABHN,
  Theorems 2.2.1 and 2.2.3, pp. 69 and 72).

*Proof route.* `‖F‖_W ≤ ‖f‖_∞`: by the Gamma-average identity of Tau Ceti's
`TauCeti/Analysis/LaplaceTransform/PostWidder.lean`, the `k`-th term `x^{k+1}/k! ‖F⁽ᵏ⁾(x)‖` is the
norm of the average of `f` against the Gamma law of shape `k + 1` and rate `x`, at most `‖f‖_∞`
(the essential supremum, Mathlib `MeasureTheory.eLpNorm_exponent_top`). `‖F‖_W ≥ ‖f‖_∞`:
`Φ(t) = ∫₀^t f` is Lipschitz with `Φ(0) = 0`, and `F(x) = x 𝓛Φ(x)` by the integration rule
(LaplaceTransformConditionalConvergenceAndAbscissae §3.2). By the isometry of 5.1, `‖F‖_W` is
the best Lipschitz constant of `Φ`, which is at least `‖f(t)‖` at every Lebesgue point `t` of `f`
(Lebesgue differentiation), hence at least the essential supremum.

*Needs:* §5.1; LaplaceTransformConditionalConvergenceAndAbscissae §3.2; Tau Ceti
`TauCeti/Analysis/LaplaceTransform/PostWidder.lean`; Mathlib
`MeasureTheory.eLpNorm_exponent_top`, `IsUnifLocDoublingMeasure.ae_tendsto_average_norm_sub`.

**Checks.**
- `f = 1`: `‖1‖_∞ = 1 = ‖1/x‖_W`.
- `f = t e^{−t}`: `‖f‖_∞ = 1/e = ‖(x + 1)^{−2}‖_W` (the Check of 5.1).
- Negative control for the essential supremum: `f = 1_{\{1\}}` (a single point) has
  `‖f‖_∞ = 0` and `F = 0`; a pointwise supremum would give `1`.

### 5.3 Widder's characterization

- **Widder's theorem** (`exists_memLp_top_hasLaplace_iff_widderNorm_lt_top`): a function `r`
  smooth on `(0, ∞)` equals on `(0, ∞)` the Laplace transform of an essentially bounded
  `f : ℝ → ℂ` if and only if `‖r‖_W < ∞` (Widder, Chapter VII, Theorem 16a, pp. 315–316; ABHN,
  Theorem 2.2.3, p. 72, for spaces with the Radon–Nikodym property, among them `ℂ`).

*Proof route.* Forward: 5.2. Backward: 5.1 gives `Φ` Lipschitz with `r(x) = x 𝓛Φ(x)`. The real
and imaginary parts of `Φ` are Lipschitz, hence absolutely continuous on every `[0, T]` (Mathlib
`LipschitzOnWith.absolutelyContinuousOnInterval`), and each is the integral of its derivative,
which exists almost everywhere and is bounded by the Lipschitz constant (Mathlib
`AbsolutelyContinuousOnInterval.integral_deriv_eq_sub`). So `Φ(t) = ∫₀^t f` with `f` the sum of
the two derivatives, the second times `i`, and the integration rule gives
`𝓛f(x) = x 𝓛Φ(x) = r(x)`.

*Needs:* §§5.1, 5.2; LaplaceTransformConditionalConvergenceAndAbscissae §3.2; Mathlib
`LipschitzOnWith.absolutelyContinuousOnInterval`,
`AbsolutelyContinuousOnInterval.integral_deriv_eq_sub`.

**Checks.**
- `r(x) = (x + 1)^{−2}` is the transform of `t e^{−t}` and has finite norm `1/e`.
- Negative control: `r(x) = x^{−1/2}` is smooth and is a Laplace transform (of the unbounded
  `t^{−1/2}/√π`), but of no bounded function, and `‖r‖_W = ⊤`.

## Layer 6: the heat-kernel pairs

### 6.1 The first-passage kernel and its transform

- **The first-passage kernel** (`firstPassageKernel`): `ψ_a(t) = a/(2√π) t^{−3/2} e^{−a²/(4t)}`
  for `t > 0` and
  complex `a` (Doetsch, table, p. 320, no. 49). For `a > 0` it is the density of the first
  passage time of Brownian motion with variance `2t` to the level `a`, the Lévy law of location
  `0` and scale `a²/2` of Tau Ceti's `TauCeti/Probability/Distributions/Levy/Basic.lean`.
- **The heat-kernel pair** (`hasLaplace_firstPassageKernel`): for `Re a² > 0`, `Re a > 0` and
  `Re s > 0`, the transform of `ψ_a` converges absolutely to `e^{−a√s}`, principal root
  (Doetsch, table, p. 320, no. 49, for `a > 0`; here for complex `a` in the sector
  `|arg a| < π/4`).
- **The complementary error function** (prose corollary): for `a ≥ 0` and `Re s > 0`, the
  transform of `erfc(a/(2√t))` is `e^{−a√s}/s` (Doetsch, table, p. 320, no. 53). Route:
  `erfc(a/(2√t)) = ∫₀^t ψ_a` for `a > 0`, and the integration rule
  (LaplaceTransformConditionalConvergenceAndAbscissae §3.2). It is the limit, as DLMF's `a`
  tends to `0`, of DLMF 7.14.4 (stated there for `Re a > 0`), with DLMF's `b = s` and
  `c = a²/4`, in SpecialFunctionsEiLiErfIncompleteGamma §12.4.

*Proof route.* For real `a > 0` and real `s > 0` the transform is the moment generating function of
the Lévy law at `−s`, `exp(−√(2 c s))` with `c = a²/2` (Tau Ceti
`TauCeti/Probability/Distributions/Levy/Transforms.lean`). Both sides are holomorphic in `s` on
`Re s > 0` (Tau Ceti `TauCeti.differentiableOn_of_hasLaplace_re_gt`), so they agree there by the
identity theorem; then both sides are holomorphic in `a` on the sector `|arg a| < π/4`, where
`|ψ_a(t)| ≤ |a|/(2√π) t^{−3/2} e^{−Re(a²)/(4t)}` dominates locally uniformly, and agree for
real `a > 0`. At real `a` and real `s` the pair is the Laplace transform of the first-passage law
of StochasticCalculus §6.2 after the time change `t ↦ 2t`.

*Needs:* LaplaceTransformConditionalConvergenceAndAbscissae §3.2; Tau Ceti `TauCeti.HasLaplace`,
`TauCeti.differentiableOn_of_hasLaplace_re_gt`,
`TauCeti/Probability/Distributions/Levy/Transforms.lean`.

**Checks.**
- `firstPassageKernel`, mass: for `a = 1`, `∫₀^∞ ψ_1 = 1` (mpmath), the value of `e^{−a√s}` at
  `s = 0`.
- `firstPassageKernel`, agreement with the library: for `a > 0`, `ψ_a(t)` equals the Lévy density
  `√(c/(2π)) t^{−3/2} e^{−c/(2t)}` with `c = a²/2`.
- `firstPassageKernel`, relation to the Gauss–Weierstrass kernel of the pinned Tau Ceti on `ℝ`:
  for real `a > 0` and `t > 0`, `ψ_a(t) = (a/t) · TauCeti.heatKernel t a`, and the kernel of 6.2
  is `2 · TauCeti.heatKernel t a`; at `a = 1`, `t = 2` the three values are `0.0880163317…`,
  `0.1760326634…` and `0.3520653268…` (mpmath).
- `firstPassageKernel`, negative control for the normalization: with `1/(2√π)` in place of
  `a/(2√π)` the mass would be `1/a`, and the transform `e^{−a√s}/a`, not `1` at `s = 0`.
- The pair at `a = 1`, `s = 2`: both sides are `0.2431167344…`; at `a = 1 + 0.5i`, `s = 2 + i`:
  both sides are `0.1327171977 − 0.2431901755i` (mpmath).
- Negative control for `Re a² > 0`: at `a = 1 + i` (`a² = 2i`) `|ψ_a(t)|` is a multiple of
  `t^{−3/2}`, not integrable at `0`, and the transform does not exist.
- The erfc corollary at `a = 1`, `s = 2`: both sides are `0.1215583672…` (mpmath).

### 6.2 The companion pair

- **The companion pair** (`hasLaplace_cpow_neg_half_mul_cexp`): for `Re a² ≥ 0`, `Re a ≥ 0` and
  `Re s > 0`, the transform of `(πt)^{−1/2} e^{−a²/(4t)}` converges absolutely to
  `e^{−a√s}/√s`, principal roots (Doetsch, table, p. 320, no. 50, for `a ≥ 0`).
- **Doetsch's counterexample** (prose corollary): the transform of `(πt)^{−1/2} cos(1/t)` is
  `s^{−1/2} e^{−√(2s)} cos √(2s)` (Doetsch, table, p. 321, no. 57 at `a = 2`; p. 226). Route: the
  mean of 6.2 at `a = √2 (1 − i)` and `a = √2 (1 + i)`, where `a² = ∓4i`.

*Proof route.* At `a = 0` this is the Gamma integral `Γ(1/2) = √π`. For real `a, s > 0` the
substitution `t = u²` reduces the transform to `(2/√π) ∫₀^∞ exp(−s u² − a²/(4u²)) du`, and the
substitution `v = √s u − a/(2u)` (Cauchy–Schlömilch) turns this integral into
`(√π/(2√s)) e^{−a√s}` by the Gaussian integral (Mathlib `integral_gaussian`). The identity
theorem in `s` and then in `a` gives the open sector `Re a² > 0`, `Re a > 0`. The boundary
`Re a² = 0` follows by dominated convergence, since `|(πt)^{−1/2} e^{−a²/(4t)}| ≤ (πt)^{−1/2}`
there, and both sides are continuous in `a`.

*Needs:* AsymptoticExpansions §4.1; Tau Ceti `TauCeti.differentiableOn_of_hasLaplace_re_gt`;
Mathlib `integral_gaussian`.

**Checks.**
- `a = 0`, `s = 3`: `1/√3 = 0.5773502691…` on both sides (mpmath).
- `a = 1 + 0.5i`, `s = 2 + i`: both sides are `0.0490141339 − 0.1786718655i` (mpmath).
- The boundary case: at `s = 2` the mean of the pairs at `a = √2 (1 ∓ i)` and the direct quadrature
  of `(πt)^{−1/2} cos(1/t)` are both `−0.0398237942…` (mpmath, oscillatory quadrature after
  `t = 1/u`).
- Negative control for `Re a ≥ 0`: `a` and `−a` have the same `a²`, so the integrand does not
  see the sign of `a`; for `a = −1` the right side `e^{√s}/√s` is wrong.

### 6.3 The convolution semigroup

- **The convolution semigroup** (`posConvolution_firstPassageKernel`): `ψ_a ∗ ψ_b = ψ_{a+b}` on
  `(0, ∞)` for `a, b > 0` (Doetsch, §11, (3), pp. 56–57).

*Proof route* (Doetsch's). By 6.1 and the convolution theorem
(LaplaceTransformConditionalConvergenceAndAbscissae §3.4) the transform of `ψ_a ∗ ψ_b` is
`e^{−a√s} e^{−b√s} = e^{−(a+b)√s}` on `Re s > 0`, the transform of `ψ_{a+b}`. Both functions are
continuous on `(0, ∞)`, so they are equal there by uniqueness
(LaplaceTransformConditionalConvergenceAndAbscissae §4.2 at `h = 0`).

*Needs:* §6.1; LaplaceTransformConditionalConvergenceAndAbscissae §§3.4, 4.2; Mathlib
`MeasureTheory.posConvolution`.

**Checks.**
- `a = 1`, `b = 0.7`, `t = 1.3`: both sides are `0.1855929396…` (mpmath).
- The masses: `1 · 1 = 1`, as the transforms at `s = 0` multiply.
- Negative control: the kernels of 6.2 do not form a semigroup in `a`: their transforms multiply to
  `e^{−(a+b)√s}/s`, which is the transform of `erfc((a+b)/(2√t))`, not of the companion kernel.

### 6.4 The Bessel pairs

The pairs of Bessel functions are owned by SpecialFunctionsBessel, and the following are prose
corollaries in the Laplace form, each one or two steps from its owner.

- **`J_ν(at)`** (prose corollary): for `a > 0`, `Re ν > −1` and `Re s > 0`,
  `𝓛[J_ν(at)](s) = a^ν / (√(s² + a²) (s + √(s² + a²))^ν)`, principal root (DLMF 10.22.49 at
  `μ = 1`, `b = a` and `a = s` in DLMF's letters). Route: SpecialFunctionsBessel §11.2 (10.22.49
  at `μ = 1`) with the elementary Gauss function
  `F(α, α + 1/2; 2α; z) = (1 − z)^{−1/2} ((1 + √(1 − z))/2)^{1−2α}` (DLMF 15.4.18) at
  `2α = ν + 1`. The cases `J_ν(at)/t` (`Re ν > 0`) and `t^ν J_ν(at)`
  (`Re ν > −1/2`) are 10.22.49 at `μ = 0` and `μ = ν + 1`, with the elementary functions
  DLMF 15.4.17 and `F(α, β; β; z) = (1 − z)^{−α}` (DLMF 15.4.6).
- **`J₀ ∗ J₀ = sin`** (prose corollary; Doetsch, §11, (2), p. 56). Route (Doetsch's): the
  `J_ν(at)` pair at `ν = 0`, `a = 1` gives `𝓛[J₀](s) = (s² + 1)^{−1/2}`, absolutely convergent
  on `Re s > 0`; the convolution rule (LaplaceTransformConditionalConvergenceAndAbscissae §3.4)
  gives `𝓛[J₀ ∗ J₀] = 1/(s² + 1) = 𝓛[sin]`, and uniqueness (§4.2 there) with continuity gives
  the identity.
- **`J_ν(a√t)`** (prose corollary): for `a > 0`, `Re ν > −1` and `Re s > 0`,
  `𝓛[t^{ν/2} J_ν(a√t)](s) = (a/2)^ν e^{−a²/(4s)} / s^{ν+1}`. Route: Weber's first exponential
  integral (SpecialFunctionsBessel §11.2, DLMF 10.22.51) with `p = √s` and the substitution
  `t = u²`.

Remark. The improper transform of `J₀` at `s = 0` is `1`; this is SpecialFunctionsBessel §11.2
(DLMF 10.22.41 at `ν = 0`), stated there as an improper integral, and the transform does not
converge absolutely at `s = 0`, since `|J₀(t)| ∼ (2/(πt))^{1/2} |cos(t − π/4)|`.

*Needs:* SpecialFunctionsBessel §11.2; SpecialFunctionsHypergeometric §4.1;
LaplaceTransformConditionalConvergenceAndAbscissae §§3.4, 4.2.

**Checks.**
- `𝓛[J₀(2t)](1) = 5^{−1/2} = 0.4472135954…`, the Check of SpecialFunctionsBessel §11.2 at
  `μ = 1`, `ν = 0`, `b = 2`.
- `ν = 0` in the `J_ν(at)` pair gives `1/√(s² + a²)`, and at `a → 0` the pair tends to `1/s`.

## Scope and ownership

The roadmap is complete when every target is a theorem of the `TauCeti` namespace with the
hypotheses stated here and every statement of `Suggested.lean` is proved.

Owned here: the conditional initial value theorem with its corollaries (1.1), the logarithmic
Abelian theorem (1.2), Watson's lemma under conditional convergence (1.3), the Abelian theorem at
the origin with the final value theorem and the Cesàro form in sectors (2.1), the Tauberian
theorems of 3.1–3.5, the function and Cesàro forms of Karamata's theorem (3.6), the singular
expansion of the original (4.1), the Widder norm, the norm identity, Widder's characterization
and the Lipschitz representation with its isometry (Layer 5), the first-passage kernel with the
pairs for complex `a` and the convolution semigroup (6.1–6.3). The Laplace forms of 6.4 are
corollaries of SpecialFunctionsBessel §11.2, not owned targets.

**Not owned here.**
- The improper transform, its half-plane, holomorphy, sector decay, the substitution, integration,
  differentiation and convolution rules and the uniqueness theorem are the roadmap
  LaplaceTransformConditionalConvergenceAndAbscissae (§§1.1–1.5, 2.1, 3.1–3.4, 4.2), consumed
  here.
- Watson's lemma, its logarithmic variant and the complex Gamma integral for absolutely
  convergent Laplace integrals are [AsymptoticExpansions](../AsymptoticExpansions/README.md)
  §§3.3, 3.4, 4.1 and 4.2, which excludes conditionally convergent integrals; the inverse
  Laplace expansions of §4.4 there pass from the behaviour of a transform at infinity to that of
  the original at `0+`, the other direction from 4.1 here; Haar's method (§4.5 there) is a
  different route to expansions of the original.
- Karamata's Tauberian theorem for measures on `ℝ≥0`, with regularly varying weights, its form at
  the origin and the Hardy–Littlewood–Karamata theorem for power series are
  [InfinitelyDivisibleLawsAndTriangularArrays][idl]
  §6.4; 3.6 states only the function forms. The Hardy–Landau theorems for series are Tau Ceti's
  `TauCeti/Analysis/SpecificLimits/Cesaro/Tauberian.lean`.
- Newman's Tauberian theorem (a bounded function whose transform continues across `Re s = 0`) is
  [TauberianBoundaryConvergence](../TauberianBoundaryConvergence/README.md) N1.
- The real-rate Abelian theorems of the pinned Tau Ceti: the final value theorem when `e^{−xt} f`
  is integrable for all `x > 0`
  (`TauCeti/MeasureTheory/Integral/IteratedTailIntegral/Laplace.lean`) and the limit
  `p^{j+1} ∫ e^{−pt} t^j h → j! L` at real `p` (`TauCeti/Analysis/LaplaceTransform/Real.lean`).
  2.1 contains them in sectors and under conditional convergence.
- Completely monotone functions and the Bernstein–Widder theorem are in the pinned Tau Ceti
  (`TauCeti/Analysis/CompletelyMonotone/`); Layer 5 is the different characterization of
  transforms of bounded functions. The Gamma-average identity behind the Post–Widder formula and
  its error bound for Lipschitz originals are Tau Ceti's
  `TauCeti/Analysis/LaplaceTransform/PostWidder.lean`, consumed in 5.1 and 5.2.
- The Bessel pairs are [SpecialFunctionsBessel](../SpecialFunctionsBessel/README.md) §11.2
  (DLMF 10.22.41, 10.22.49, 10.22.51); 6.4 states only their Laplace forms. The error
  function pairs DLMF 7.14.1–7.14.8 are
  [SpecialFunctionsEiLiErfIncompleteGamma](../SpecialFunctionsEiLiErfIncompleteGamma/README.md)
  §12.4. The first-passage law of Brownian motion and its Laplace transform at real `s` are
  [StochasticCalculus](../StochasticCalculus/README.md) §6.2 and Tau Ceti's Lévy law; 6.1 owns
  the complex-rate and complex-parameter pair.
- Hankel's loop integral is [SpecialFunctionsGamma](../SpecialFunctionsGamma/README.md) §8.1.

## Exact supplier contracts

### From Mathlib

- `Complex.integral_boundary_rect_eq_zero_of_differentiable_on_off_countable`: Cauchy's theorem
  for rectangles (4.1).
- `Complex.Gamma_neg_nat_eq_zero`: `Γ(−n) = 0`, so the reciprocal vanishes (4.1).
- `polynomialFunctions_closure_eq_top`: the Weierstrass approximation theorem on `[a, b]` (3.1).
- `MeasureTheory.Lp.boundedContinuousFunction_dense`: bounded continuous functions are dense in
  `Lᵖ`, `p < ∞` (3.1).
- `MeasureTheory.eLpNorm_exponent_top`: the `L^∞` norm as an essential supremum (5.2).
- `IsUnifLocDoublingMeasure.ae_tendsto_average_norm_sub`: Lebesgue differentiation (5.2).
- `LipschitzOnWith`: the Lipschitz condition on `[0, ∞)` (5.1, 5.3).
- `LipschitzOnWith.absolutelyContinuousOnInterval`: Lipschitz functions are absolutely continuous
  (5.3).
- `AbsolutelyContinuousOnInterval.integral_deriv_eq_sub`: an absolutely continuous real function
  is the integral of its almost-everywhere derivative (5.3).
- `MeasureTheory.posConvolution`: the one-sided convolution (6.3).
- `integral_gaussian`: the Gaussian integral (6.2).

### From Tau Ceti

- `TauCeti.HasLaplace` (`TauCeti/Analysis/LaplaceTransform/Basic.lean`): the absolutely convergent
  transform (2.1, 3.1, Layers 5–6).
- `TauCeti.differentiableOn_of_hasLaplace_re_gt`: holomorphy of the absolutely convergent
  transform on open half-planes (6.1, 6.2).
- `Asymptotics.HasAsymptoticExpansion`, `Asymptotics.HasAsymptoticExpansion.isLittleO`
  (`TauCeti/Analysis/Asymptotics/Expansion/Basic.lean`): asymptotic expansions (1.3, 4.1).
- `TauCeti/Analysis/LaplaceTransform/Remainder.lean`: the vector-valued remainder bound of
  Watson's lemma, `O((Re z)^{−s})` for an integrand `O(t^{s−1})` at `0+` (1.3, 4.1).
- `TauCeti/Analysis/LaplaceTransform/Watson/Log.lean`: the logarithmic remainder (1.3).
- `TauCeti/Analysis/SpecialFunctions/Gamma/IntegralComplexRate.lean`: the logarithmic Gamma
  moment at real rate and the absolute logarithmic moment bound (1.2, 1.3).
- `TauCeti/Analysis/LaplaceTransform/PostWidder.lean`: the Gamma-average identity,
  `a^{k+1} (−1)^k/k! F⁽ᵏ⁾(a)` is the average of `f` against the Gamma law of shape `k + 1` and
  rate `a` (5.1, 5.2).
- `TauCeti/Probability/Distributions/Levy/Transforms.lean`: the moment generating function
  `exp(m t − √(−2ct))` of the Lévy law for `t ≤ 0` (6.1).

### From [LaplaceTransformConditionalConvergenceAndAbscissae][LaplaceConv]

- §1.1: `HasImproperLaplace`, `ImproperLaplaceConvergent`, `improperLaplace`, copied verbatim in
  `Suggested.lean` (all layers).
- §1.4: the abscissa of convergence as the growth bound of the primitive (2.1 corollary).
- §1.5: holomorphy of the improper transform on `Re s > σ_c` and its derivatives, the transforms
  of `(−t)ⁿ f(t)` (3.5, 5.1).
- §2.1: the improper transform tends to `0` in every sector `δ|s − z₀| ≤ Re(s − z₀)` (1.1–1.3).
- §3.1: damping and advance as equivalences of improper convergence (1.1–1.3, 3.2, 3.3, 5.1).
- §3.2: the improper transform of the primitive is `F(s)/s` for `Re s > 0` (2.1 corollaries, 3.2,
  3.3, 5.2, 5.3, 6.1).
- §3.3: the differentiation rule (1.1 corollary).
- §3.4: the convolution theorem with one absolutely convergent factor (6.3, 6.4).
- §4.2: `E`-valued functions vanishing on `(h, ∞)`; at `h = 0`, uniqueness (5.1 for `E`-valued
  `Φ`, 6.3, 6.4).

### From [AsymptoticExpansions](../AsymptoticExpansions/README.md)

- §4.1: `∫₀^∞ t^{s−1} e^{−zt} dt = Γ(s) z^{−s}` for `Re s > 0`, `Re z > 0`, principal power
  (1.1, 1.3, 2.1, 6.2).
- §4.2: Watson's lemma in a sector for absolutely convergent integrals (1.3, 4.1).

### From [InfinitelyDivisibleLawsAndTriangularArrays][idl]

- §6.4: Karamata's Tauberian theorem for measures on `ℝ≥0`, with the mass function and the form
  at the origin (3.5, 3.6).

### From [SpecialFunctionsGamma](../SpecialFunctionsGamma/README.md)

- §8.1: Hankel's loop integral `1/Γ(z) = (2πi)⁻¹ ∫_{−∞}^{(0+)} e^t t^{−z} dt` (4.1).

### From [SpecialFunctionsBessel](../SpecialFunctionsBessel/README.md)

- §11.2: DLMF 10.22.41, 10.22.49 and 10.22.51 (6.4).

### From [SpecialFunctionsHypergeometric](../SpecialFunctionsHypergeometric/README.md)

- §4.1: the elementary closed forms DLMF 15.4.6 and 15.4.17–15.4.18 as identities of principal
  branches (6.4).

## Beyond this roadmap

- Karamata's theorem in ordered Banach spaces with normal cone and the order-theoretic Tauberian
  theorems (ABHN, Theorems 4.2.6, 4.2.8, 4.2.11 and 4.2.16, pp. 249–256), and the complex
  Tauberian theorems of Ingham and Korevaar beyond Newman's.
- The singular expansion 4.1 in the complex sector `|arg t| ≤ ψ − π/2 − δ` (Doetsch,
  Theorem 37.1, p. 255) and the expansions with several leading singularities on one vertical
  line (Doetsch, §37).
- The Laplace–Stieltjes forms of the theorems of Layers 1–3 for functions of bounded variation
  (Widder, Chapter V), and the vector-valued Widder theorem for spaces with the Radon–Nikodym
  property (ABHN, Theorem 2.2.3).
- The Abelian theorems for the two-sided transform and for Mellin transforms.

## Prior formalization

The Lean project [lean-SFIT](https://github.com/bjbraams/lean-SFIT) (Apache 2.0), commit
`33d8c89`, formalizes these results with the improper transform under the name `HasLaplace` of
its own namespace, and proves without `sorry`:

- 2.1 corollaries: `SFIT/Laplace/Abelian.lean` (the absolute convergence of 2.1 on `Re s > 0`,
  the Cesàro form with `σ_c ≤ 0` at real points, the final value theorem at real points, and the
  sine counterexample).
- 3.2: `SFIT/Laplace/Tauberian.lean` (absolute convergence under `t ‖f(t)‖ ≤ M`).
- 6.1–6.3: `SFIT/Laplace/HeatKernel.lean`, `SFIT/Laplace/HalfKernel.lean` and
  `SFIT/Laplace/HeatConvolution.lean` (the three heat pairs for real `a`, including the `erfc`
  corollary, and the convolution semigroup).

The statements 1.1–1.3, 2.1, 3.2, 4.1 and Layer 5 are stated there with `sorry`.

The project [lean-DLMF](https://github.com/bjbraams/lean-DLMF) (Apache 2.0), commit `6f46232b`,
proves without `sorry` DLMF 7.14.4 for `Re a > 0` in
`DLMF/ErrorFunctions/Integrals/ReciprocalLaplace.lean`, the owner's form of the `erfc` corollary
of 6.1.

## References

The locators refer to these editions; page numbers are printed page numbers.

- W. Arendt, C. J. K. Batty, M. Hieber and F. Neubrander, *Vector-Valued Laplace Transforms and
  Cauchy Problems*, 2nd ed., Monographs in Mathematics 96, Birkhäuser, 2011.
- G. Doetsch, *Introduction to the Theory and Application of the Laplace Transformation*,
  Springer, 1974 (English translation by W. Nader).
- D. V. Widder, *The Laplace Transform*, Princeton Mathematical Series 6, Princeton University
  Press, 1946 (second printing).

[idl]: ../InfinitelyDivisibleLawsAndTriangularArrays/README.md
[LaplaceConv]: ../LaplaceTransformConditionalConvergenceAndAbscissae/README.md
