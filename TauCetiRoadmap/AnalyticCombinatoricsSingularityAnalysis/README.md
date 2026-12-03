# Roadmap: Analytic combinatorics: singularity analysis and saddle points

**Summary.** A counting sequence `aₙ` is studied through its generating function
`f(z) = ∑ aₙ zⁿ`, and the asymptotics of `aₙ` are read off from the behaviour of `f` near the
singularities on its circle of convergence. This roadmap builds the two complex-analytic methods
that do this for functions of moderate and of fast growth: the singularity analysis of Flajolet and
Odlyzko, and the saddle-point method in Hayman's form.

The basic object is a Δ-domain, a disc of radius `R > 1` from which a closed sector with vertex `1`
and half-opening `φ < π/2`, pointing away from the origin, has been removed. The standard scale is
the family `(1 − z)^(−α) λ(z)^β` with `λ(z) = z⁻¹ log(1/(1 − z))`. For every complex `α` the
coefficient `[zⁿ](1 − z)^(−α)` has a full expansion `n^(α−1)/Γ(α) · (1 + e₁(α)/n + e₂(α)/n² + ⋯)`
in which `eₖ` is an explicit polynomial of degree `2k`, and the logarithmic factor adds an
expansion in powers of `1/log n`. The transfer theorems then say: if `f` is holomorphic in a
Δ-domain and `f(z) = O(|1 − z|^(−α) log^β(1/|1 − z|))` as `z → 1` in it, for real `α` and `β`, then
`aₙ = O(n^(α−1) log^β n)`, and likewise with `o`. In particular, if `f` is holomorphic in a
Δ-domain at a point `ρ ≠ 0`, is given by its Taylor series on `|z| < |ρ|`, and satisfies
`f(z) ∼ C (1 − z/ρ)^(−α)` as `z → ρ` in that domain, with `α ∉ {0, −1, −2, …}`, then
`aₙ ∼ C ρ^(−n) n^(α−1)/Γ(α)`. With finitely many such singularities on the circle `|z| = |ρ|`
their contributions add, and they may cancel: the coefficients of
`(1 − z)^(−1/2) + (1 + z)^(−1/2)` vanish at every odd `n`. The theory also covers singular
differentiation and integration, Pringsheim's theorem on positive coefficients, and the
square-root singularity of tree functions: if `y = z φ(y)` with `φ` aperiodic, with nonnegative
coefficients and `φ(0) ≠ 0`, and `φ(τ) = τ φ′(τ)` inside the disc of convergence of `φ`, then
`[zⁿ] y ∼ √(φ(τ)/(2 φ″(τ))) ρ^(−n) / √(π n³)` with `ρ = τ/φ(τ)`. Catalan numbers, Motzkin numbers
and Cayley's `nⁿ⁻¹/n!` are instances.

For a function `G` that grows too fast for singularity analysis, Hayman's method takes over. Put
`a(r) = r G′(r)/G(r)` and `b(r) = r a′(r)`. If `G` is real and positive near the end of its
radius of convergence `ρ ≤ ∞`, `b(r) → ∞`, and `G(r e^(iθ))` is Gaussian in `θ` on a shrinking
arc and small off it (Hayman admissibility), then `[zⁿ] G ∼ G(ζ)/(ζⁿ √(2π b(ζ)))` where `a(ζ) = n`.
Admissibility is preserved by products and holds for `e^(P(z))` whenever the polynomial `P` has
nonnegative coefficients and aperiodic support; this covers `e^z` (which gives Stirling's formula
for `1/n!`) and the involutions through `exp(z + z²/2)`.

The roadmap is a synthesis of Flajolet and Sedgewick (*Analytic Combinatorics*, Chapters IV, VI and
VIII), Pemantle, Wilson and Melczer (*Analytic Combinatorics in Several Variables*, Chapter 3),
Wong (*Asymptotic Approximations of Integrals*, Chapter II §7) and the NIST *Digital Library of
Mathematical Functions* (§5.11); see [References](#references). The nearest roadmaps are these.
[AsymptoticExpansions](../AsymptoticExpansions/README.md) §13.6 owns Darboux's method, which
compares coefficients of functions holomorphic in a disc using smoothness on its boundary circle;
the transfer theorems here instead use continuation beyond the circle into a Δ-domain, and Layer 2
uses its Euler–Maclaurin formula §13.1. [SpecialFunctionsGamma](../SpecialFunctionsGamma/README.md)
§8.1 owns Hankel's loop integral for `1/Γ`, which the proofs of Layers 2–3 integrate against.
Tau Ceti's contour library supplies Cauchy's integral formula on star-shaped domains, which
carries the coefficient integral from a small circle to the Hankel-type contours of Layer 3.
Mathlib supplies the binomial series, the Gamma function with its reflection formula and Euler's
limit, and the analytic inverse function theorem used in Layer 5.

[Suggested.lean](Suggested.lean) states, against the pinned Mathlib and Tau Ceti and each with
`sorry`, the headlines below that carry a Lean name, each with every conclusion this README
attaches to it, together with the definitions their statements need. It is not an exhaustive
acceptance test: the other headlines of this README are targets of the same standing, stated in
prose with their locators or proof routes.

Suggested home: `TauCeti/Analysis/Complex/SingularityAnalysis/` for Layers 1–5 and
`TauCeti/Analysis/Complex/Hayman.lean` for Layer 6.

## How to read the build

Layer 1 defines Δ-domains and proves the geometry the contour arguments use. Layer 2 computes the
coefficients of the standard scale exactly and asymptotically, with full expansions. Layer 3 proves
the transfer theorems and assembles them into singularity analysis with one or several dominant
singularities. Layer 4 shows that singular expansions survive differentiation and integration.
Layer 5 proves Pringsheim's theorem and the Daffodil lemma for nonnegative coefficients and applies
Layers 1–3 to tree functions. Layer 6, on Hayman admissibility, uses only the Daffodil argument of
§5.1. Each subsection has bold headlines with a Lean name, a locator with its printed page or a
proof route, and a *Needs:* line; each layer ends with **Checks.** and *Dependencies*.

## Conventions

- **Generating functions and coefficients.** A generating function is a function `f : ℂ → ℂ`
  with a coefficient sequence `a : ℕ → ℂ`, tied by
  `∀ z ∈ Metric.ball 0 r, HasSum (fun n ↦ a n * z ^ n) (f z)` for the relevant radius `r`; this
  is the hypothesis form of every theorem. The coefficients of a fixed explicit function are its
  Taylor coefficients `iteratedDeriv n f 0 / n!` (§2.2). In Layer 6 the disc of radius
  `ρ : ℝ≥0∞` is `Metric.eball 0 ρ`, so that entire functions are the case `ρ = ⊤`.
- **Powers and logarithms.** Complex powers are Mathlib's principal `cpow`, so that
  `(1 − z)^(−α)` is holomorphic off the ray `[1, ∞)`. Comparison functions in `O` and `o`
  statements are real: `‖1 − z‖ ^ (−α)` and `Real.log ‖1 − z‖⁻¹ ^ β` with `Real.rpow`. In a
  Δ-domain `|arg(1 − z)|` is bounded, so for complex `α` the bound `O(|(1 − z)^(−α)|)` is the
  real bound with exponent `Re α`; real exponents lose no generality.
- **The coefficient `[zⁿ](1 − z)^(−α)`** is Mathlib's `Ring.choose (α + n − 1) n`, the
  coefficient in `Complex.one_div_one_sub_cpow_hasFPowerSeriesOnBall_zero`.
- **`1/Γ` at the poles.** Mathlib's `Complex.Gamma` takes the value `0` at `0, −1, −2, …`
  (`Complex.Gamma_neg_nat_eq_zero`), so `(Gamma α)⁻¹` is the entire function `1/Γ` everywhere.
  The expansions of Layer 2 therefore hold for all complex `α` without exception: at
  `α ∈ {0, −1, −2, …}` both sides vanish for large `n`.
- **Limits.** "`z → ζ` in a Δ-domain `D`" is the filter `𝓝[D] ζ`; "`n → ∞`" is `atTop` on
  `ℕ`; "`r → ρ⁻`" is `leftNhdsRadius ρ` (§6.1), which is `atTop` on `ℝ` when `ρ = ⊤`.
- **Expansions** are written out as explicit remainder bounds: "`u ∼ ∑ cₖ φₖ`" means that
  `u − ∑_{k<N} cₖ φₖ` is `O` of the stated error for every `N`. This is how
  [AsymptoticExpansions](../AsymptoticExpansions/README.md) Conventions write generalized
  expansions. Its expansion predicate, which its Conventions require for expansions in an
  asymptotic scale, is not in the pinned Tau Ceti and is not used here: `ringChoose_expansion` is
  such a scale expansion (scale `n^(α−1−k)`) with the predicate unfolded;
  `standardCoeff_expansion` is a generalized expansion, since its error is not the next term.
- **Junk values.** `Real.log 0 = 0` and `0 ^ s` are junk only at `n ∈ {0, 1}`, which `atTop`
  ignores. `logFactor` has the value `1` at `0` by definition, where the formula
  `−log(1 − z)/z` would give Lean's `0/0 = 0`. For `R > 0` and `φ < π`, `deltaDomainAt 0 φ R`
  is all of `ℂ`, since `z/0 = 0 ∈ Δ`; every theorem at a singularity `ζ` assumes `ζ ≠ 0` or
  `|ζ| = ρ > 0`.
- **Namespace.** Implementations live in the `TauCeti` namespace; `Suggested.lean` states the
  prototypes in `TauCetiRoadmap.AnalyticCombinatoricsSingularityAnalysis`.

## Layer 1: Δ-domains

### 1.1 Δ-domains and their geometry

**Definition** (`deltaDomain`): for real `φ` and `R`,
`deltaDomain φ R = {z | ‖z‖ < R ∧ z ≠ 1 ∧ φ < |arg (z − 1)|}`, the domain `Δ(φ, R)` of
Flajolet–Sedgewick, Definition VI.1, p. 389, and of Pemantle–Wilson–Melczer, §3.4, p. 71 (there
with the complementary angle). A Δ-domain at `1` is one with `0 < φ < π/2` and `R > 1`.

**Definition** (`deltaDomainAt`): `deltaDomainAt ζ φ R = {z | z / ζ ∈ deltaDomain φ R}`, the image
of `Δ(φ, R)` under `z ↦ ζ z` for `ζ ≠ 0` (Flajolet–Sedgewick, Definition VI.1, p. 389).

- **Basic geometry** (`deltaDomain_basic`): for `0 ≤ φ ≤ π/2` and `R ≥ 1`, `Δ(φ, R)` is open,
  star-shaped about `0`, contains the open unit disc and has `1` in its closure.

*Proof route.* Openness: `arg` is continuous off the ray `(−∞, 0]`, and on that ray
`|arg| = π > φ`, so the condition is open near it as well. Star-shape: the excluded set
`{1 + w | |arg w| ≤ φ}` is `1` plus a convex cone `K` (convex because `φ ≤ π/2`); if `t z ∈ 1 + K`
with `0 < t ≤ 1`, then `z − 1 = ((1 − t) + (t z − 1))/t ∈ K`, so `z` is excluded too. The unit disc:
`|z| < 1` gives `Re(z − 1) < 0`, hence `|arg(z − 1)| > π/2 ≥ φ`.

*Needs:* Mathlib's `Complex.arg` and its continuity on `Complex.slitPlane`.

**Checks.**
- `0 ∈ Δ(φ, R)` and `−1 ∈ Δ(φ, R)` for `R > 1` and `φ < π`, since `arg(−1) = π`.
- `1.01 ∉ Δ(φ, 2)` for every `φ ≥ 0`, since `arg(0.01) = 0`.
- `1 + 0.01 i ∈ Δ(φ, 2)` for `φ < π/2`, since `arg(0.01 i) = π/2`.
- Negative control for `φ ≤ π/2`: `z = 0.97 + 0.2 i` has `|z| = 0.990 < 1` and
  `arg(z − 1) = π − arctan(0.2/0.03) = 1.7197`, which is less than `3π/4 = 2.3562`, so
  `z ∉ Δ(3π/4, 2)`: the unit disc is not contained in it.
- Negative control for `φ ≥ 0`: `Δ(−0.1, 2)` is the disc of radius `2` minus the point `1`; it
  contains `1.5` but not the point `1` of the segment `[0, 1.5]`, so it is not star-shaped
  about `0`.
- `deltaDomainAt 1 φ R = deltaDomain φ R`.
- `−1 ∈ deltaDomainAt (−2) φ R` for `R > 1` and `0 ≤ φ < π/2`, because
  `(−1)/(−2) = 1/2 ∈ Δ(φ, R)`.
- `deltaDomainAt 0 φ R = univ` for `R > 0` and `φ < π`, because `z/0 = 0` in Lean; for `φ ≥ π`
  it is empty.

### Dependencies

Mathlib only.

## Layer 2: the standard scale

### 2.1 The coefficients of `(1 − z)^(−α)`

**Definition** (`gammaRatioLogCoeff`): `d₀(α) = 0` and, for `j ≥ 1`,
`d_j(α) = (−1)^(j+1) (B_{j+1}(α) − B_{j+1}(1)) / (j (j + 1))`, with the Bernoulli polynomials
`Polynomial.bernoulli`. These are the coefficients of
`log Γ(n + α) − log Γ(n + 1) − (α − 1) log n ∼ ∑ d_j(α) n^(−j)` (DLMF 5.11.8, p. 141, at `h = α`
and `h = 1`, printed for `h ∈ [0, 1]`; for every complex `α` it is the expansion of the route
below, equivalently the logarithm of DLMF 5.11.13 at `b = 1`).

**Definition** (`standardScaleCoeff`): `eₖ(α)` is the `k`-th coefficient of the power series
`exp(∑_j d_j(α) w^j)`, the substitution (`PowerSeries.subst`) of `∑ d_j(α) w^j`, which has zero
constant term, into `PowerSeries.exp`. This is the coefficient `G_k(α, 1)` of DLMF 5.11.13 and
5.11.15, p. 141, and the `eₖ` of Flajolet–Sedgewick, Theorem VI.1, p. 381.

- **Full expansion** (`ringChoose_expansion`): for every complex `α` and every `N`,
  `[zⁿ](1 − z)^(−α) = n^(α−1)/Γ(α) · ∑_{k<N} eₖ(α) n^(−k) + O(n^(Re α − 1 − N))`, and
  `[zⁿ](1 − z)^(−α) ∼ n^(α−1)/Γ(α)` (Flajolet–Sedgewick, Theorem VI.1 and (13), p. 381, proof
  pp. 382–383, and Note VI.1, p. 384; Pemantle–Wilson–Melczer, Lemma 3.10, p. 68; DLMF 5.11.13,
  p. 141, at `z = n`, `a = α`, `b = 1`).
- **The coefficients are polynomials** (`standardScaleCoeff_polynomial`): `eₖ(α)` is a polynomial
  in `α` of degree at most `2k`, and for `k ≥ 1` it is divisible by `α (α − 1) ⋯ (α − k)`
  (Flajolet–Sedgewick, Theorem VI.1 and its footnote 2, p. 381, where `eₖ` is defined for `k ≥ 1`
  only; here `e₀ = 1`).

*Proof route.* Leading term: `Ring.choose (α + n − 1) n = n^α / ((α + n) · GammaSeq α n)` by
expanding both products, and `GammaSeq α n → Γ(α)` (`Complex.GammaSeq_tendsto_Gamma`); for
`α ∈ {0, −1, …}` both sides vanish for `n > −α`. Full expansion, for `α ∉ {0, −1, …}`: put
`uₙ = Γ(α) n^(1−α) Ring.choose (α + n − 1) n`, so `uₙ → 1` and
`u_{n+1}/uₙ = exp δ(1/n)` with `δ(w) = log(1 + α w) − α log(1 + w)`, holomorphic for
`|w| < min(1, 1/|α|)`. Then `log uₙ = −∑_{m ≥ n} δ(1/m)`; expanding `δ` in powers of `w` and each
tail `∑_{m ≥ n} m^(−j)` by Euler–Maclaurin
([AsymptoticExpansions](../AsymptoticExpansions/README.md) §13.1, or directly its expansion of
power sums §13.3, DLMF 2.10.7, with `α = −j`) gives an expansion
`log uₙ ∼ ∑ c_j n^(−j)`. Its coefficients satisfy `D(w) − D(w/(1 + w)) = −δ(w)` as power series,
for `D = ∑ c_j w^j`; this equation has at most one solution with zero constant term, and
`∑ d_j(α) w^j` is one, because `B_{m}(x + 1) − B_{m}(x) = m x^(m−1)`. Exponentiating gives the
`eₖ`. Polynomiality: each `d_j` is a polynomial of degree `j + 1` vanishing at `α = 0` and
`α = 1`, and `eₖ` is a sum of products `d_{j₁} ⋯ d_{j_r}` with `j₁ + ⋯ + j_r = k`, so it has degree
at most `2k`, and for `k ≥ 1` it vanishes at `α = 0`. For `α = m ∈ {1, …, k}` the coefficient
`Ring.choose (m + n − 1) n` is `n^(m−1)/(m − 1)!` times a polynomial in `1/n` of degree `m − 1`,
so the expansion terminates and `eₖ(m) = 0` for `k ≥ m`. At `k = 0` there is no divisibility:
`e₀ = 1`. Flajolet–Sedgewick's proof (pp. 382–383) is the alternative route:
Cauchy's formula on the Hankel contour `z = 1 + t/n` and Hankel's integral for `1/Γ`
([SpecialFunctionsGamma](../SpecialFunctionsGamma/README.md) §8.1).

*Needs:* Mathlib `Complex.GammaSeq_tendsto_Gamma`, `Complex.Gamma_neg_nat_eq_zero`,
`Polynomial.bernoulli`, `PowerSeries.subst`, `PowerSeries.exp`;
[AsymptoticExpansions](../AsymptoticExpansions/README.md) §§13.1, 13.3.

### 2.2 The logarithmic scale

**Definition** (`logFactor`): `λ(z) = −log(1 − z)/z` for `z ≠ 0` and `λ(0) = 1`
(Flajolet–Sedgewick, (29), p. 393; Pemantle–Wilson–Melczer, §3.4, p. 71).

**Definition** (`standardFn`): `standardFn α β z = (1 − z)^(−α) λ(z)^β`.

**Definition** (`standardCoeff`): `standardCoeff α β n = iteratedDeriv n (standardFn α β) 0 / n!`,
its Taylor coefficients.

- **The logarithmic factor** (`logFactor_basic`): `λ` is holomorphic on
  `{z | 1 − z ∈ Complex.slitPlane}`, has positive real part on the closed unit disc minus `1`, and
  `λ(z) = ∑ zⁿ/(n + 1)` on the unit disc. Route: `λ(z) = ∫₀¹ dt/(1 − t z)` and
  `Re(1 − t z) ≥ 1 − t > 0`. Consequently `standardFn α β` is holomorphic on the unit disc, and on
  some Δ-domain at `1` (near `1`, `λ` is large with small argument).
- **Logarithmic expansion** (`standardCoeff_expansion`): for all complex `α`, `β` and every `N`,
  `standardCoeff α β n − n^(α−1) (log n)^β ∑_{k<N} C(β, k) (1/Γ)^(k)(α) (log n)^(−k)`
  is `O(n^(Re α − 1) (log n)^(Re β − N))`, where `C(β, k)` is the binomial coefficient
  `(descPochhammer ℂ k).eval β / k!` (for `α ∉ {0, −1, …}`: Flajolet–Sedgewick, Theorem VI.2
  and (21), p. 385, which writes the factor as `Γ(α) (1/Γ)^(k)(α)` after the leading `1/Γ(α)`, and
  Pemantle–Wilson–Melczer, Proposition 3.14, p. 71; for all `α` by the route below).
- Target in prose: for `α ∉ {0, −1, …}`, `standardCoeff α β n ∼ n^(α−1) (log n)^β / Γ(α)`; this
  is `N = 1` of the expansion.

*Proof route.* Flajolet–Sedgewick, p. 385: Cauchy's formula on the contour `z = 1 + t/n`, the
expansion of `λ(1 + t/n)^β` in powers of `log(−t)/log n`, and termwise integration against
Hankel's integral, differentiated `k` times in its parameter, which gives `(−1)^k (1/Γ)^(k)`
([SpecialFunctionsGamma](../SpecialFunctionsGamma/README.md) §8.1). The truncation and
justification are those of §2.1 and Layer 3. Because the formula carries `(1/Γ)^(k)(α)` rather than
`1/Γ(α)`, it covers `α ∈ {0, −1, …}` too.

*Needs:* §2.1; Mathlib `Complex.differentiable_one_div_Gamma`; Tau Ceti
`TauCeti.Contour.cauchyIntegralFormula_iteratedDeriv_starConvex`;
[SpecialFunctionsGamma](../SpecialFunctionsGamma/README.md) §8.1.

### 2.3 Exact formulas with one logarithm

- **Shifted harmonic numbers** (`hasSum_one_sub_cpow_mul_log`): for `α ∉ {0, −1, …}`,
  `[zⁿ] (1 − z)^(−α) log(1/(1 − z)) = Ring.choose (α + n − 1) n · ∑_{j<n} 1/(j + α)`
  (Flajolet–Sedgewick, Note VI.8, p. 389).

*Proof route.* Differentiate `(1 − z)^(−α)` with respect to `α` (Flajolet–Sedgewick, Note VI.7,
p. 389): the coefficient becomes `∂_α Ring.choose (α + n − 1) n`, and the logarithmic derivative of
`α (α + 1) ⋯ (α + n − 1)` is `∑_{j<n} 1/(j + α)`. Differentiation under the sum is justified by
locally uniform convergence of the binomial series in `α`.

*Needs:* Mathlib `Complex.one_div_one_sub_cpow_hasFPowerSeriesOnBall_zero`.

**Checks.**
- `d₁(α) = α(α − 1)/2` and `d₂(α) = −α(α − 1)(2α − 1)/12`.
- `d_j(0) = d_j(1) = 0` for all `j`.
- Negative control for the index: with `B_j` in place of `B_{j+1}`, `d₁` would be `(α − 1)/2`.
- `e₀ = 1`, which is not divisible by `α`: the divisibility of `standardScaleCoeff_polynomial`
  needs `k ≥ 1`.
- `e₁(α) = α(α − 1)/2`, `e₂(α) = α(α − 1)(α − 2)(3α − 1)/24` and
  `e₃(α) = α²(α − 1)²(α − 2)(α − 3)/48`, as in Flajolet–Sedgewick (13), p. 381.
- `e₁` and `e₂` are `G₁(α, 1)` and `G₂(α, 1)` of DLMF 5.11.15.
- At `α = 2`: `Ring.choose (n + 1) n = n + 1 = n (1 + 1/n)`, so `e₁(2) = 1` and `eₖ(2) = 0` for
  `k ≥ 2`. Negative control for the exponent: with `n^α` in place of `n^(α−1)` the leading term
  would be `n²`.
- At `α = 1/2`, `n = 10`: `Ring.choose 9.5 10 = 0.1761970520`; the partial sums of the expansion
  with `1, 2, 3, 4` terms are `0.1784124116`, `0.1761822565`, `0.1761961949`, `0.1761970661`, with
  `e₁ = −1/8`, `e₂ = 1/128`, `e₃ = 5/1024`.
- At `α = −2`: `Ring.choose (n − 3) n = 0` for `n ≥ 3` and `(Gamma (−2))⁻¹ = 0`, so both sides of
  `ringChoose_expansion` vanish.
- `λ(0) = 1`, `λ(1/2) = 2 log 2 = 1.3862944`, `λ(−1) = log 2 = 0.6931472`. Negative control:
  the bare formula `−log(1 − z)/z` is `0` at `z = 0` in Lean.
- `standardCoeff α 0 n = Ring.choose (α + n − 1) n`; `standardCoeff 0 1 n = 1/(n + 1)`, which the
  expansion reproduces at `N = 2` through `(1/Γ)′(0) = 1`; `standardCoeff (−1) 1 n = −1/(n(n + 1))`,
  reproduced through `(1/Γ)′(−1) = −1`.
- At `α = 1/2`, `β = −1` the first correction is `C(−1, 1) (1/Γ)′(1/2) Γ(1/2)`, which is
  `ψ(1/2) = −γ − 2 log 2 = −1.9635100`, Flajolet–Sedgewick's example on p. 385.
- `hasSum_one_sub_cpow_mul_log` at `α = 1/2`, `n = 5`: `Ring.choose 4.5 5 = 0.24609375`,
  `∑_{j<5} 1/(j + 1/2) = 3.5746032`, product `0.8796875`, the coefficient computed directly.
  Negative control for `α ∉ {0, −1, …}`: at `α = 0` the coefficient is `1/n`, while
  `Ring.choose (n − 1) n = 0`.

### Dependencies

Layer 1 is not used. Mathlib's binomial series, Gamma function and Bernoulli polynomials;
[AsymptoticExpansions](../AsymptoticExpansions/README.md) §13.1;
[SpecialFunctionsGamma](../SpecialFunctionsGamma/README.md) §8.1; Tau Ceti's Cauchy integral
formula on star-shaped domains.

## Layer 3: transfer theorems

### 3.1 Big-O and little-o transfer

Let `φ < π/2`, `R > 1`, `f` holomorphic on `Δ(φ, R)` with coefficients `aₙ` on the unit disc, and
`α`, `β` real.

- **Big-O transfer** (`coeff_isBigO_of_isBigO`): if
  `f(z) = O(|1 − z|^(−α) log^β(1/|1 − z|))` as `z → 1` in `Δ(φ, R)`, then
  `aₙ = O(n^(α−1) log^β n)` (Flajolet–Sedgewick, Theorem VI.3 (i), p. 390, proof pp. 390–392,
  detailed there for `β = 0`; Pemantle–Wilson–Melczer, Theorem 3.15 (i), p. 71, proof
  pp. 72–74 for the case without logarithm).
- **Little-o transfer** (`coeff_isLittleO_of_isLittleO`): the same with `o` in hypothesis and
  conclusion (Flajolet–Sedgewick, Theorem VI.3 (ii), p. 390, proof p. 392;
  Pemantle–Wilson–Melczer, Theorem 3.15 (ii), p. 72).

*Proof route.* Flajolet–Sedgewick, pp. 390–392. By Cauchy's formula on the star-shaped domain
`Δ(φ, R)` (`TauCeti.Contour.cauchyIntegralFormula_iteratedDeriv_starConvex` at `z = 0`, with
`aₙ = iteratedDeriv n f 0 / n!` from the coefficient hypothesis), `aₙ` is the integral of
`f(z) z^(−n−1)/(2πi)` over the closed contour made of the circle `|z − 1| = 1/n` outside the
sector, the two segments `arg(z − 1) = ±θ` with `φ < θ < π/2` out to `|z| = r`, and the arc
`|z| = r` with `1 < r < R`. The small circle contributes `O(n^(α−1) log^β n)` (length `O(1/n)`),
the segments `O(n^(α−1) log^β n)` after `z = 1 + e^(iθ) t/n`, since
`|1 + e^(iθ) t/n| ≥ 1 + t cos θ / n`, and the arc `O(r^(−n))`. On the compact parts of the contour
away from `1`, `f` is bounded by continuity. The logarithmic factor on the segments: for
`β ≥ 0`, `log(n/t) ≤ log n` for `t ≥ 1`; for `β < 0`, split at `t = √n`: for `t ≤ √n`,
`log(n/t) ≥ (1/2) log n`, so `log^β(n/t) ≤ 2^(−β) log^β n`, and for `t > √n` the factor
`(1 + t cos θ/n)^(−n)` is `O(e^(−c√n))`, which absorbs every power of `log n`. For `o`, split the
segments at `|z − 1| = log² n / n`.

*Needs:* Layer 1; Tau Ceti `TauCeti.Contour.cauchyIntegralFormula_iteratedDeriv_starConvex`.

### 3.2 Transfer of an algebraic singularity

- **Algebraic singularity** (`coeff_isEquivalent_of_isEquivalent`): let `ρ ≠ 0`, `α ∉ {0, −1, …}`,
  `f` holomorphic on `deltaDomainAt ρ φ R` with coefficients `aₙ` on `|z| < |ρ|`, and
  `f(z) ∼ C (1 − z/ρ)^(−α)` as `z → ρ` in that domain. Then
  `aₙ ∼ C ρ^(−n) n^(α−1)/Γ(α)` (Flajolet–Sedgewick, Corollary VI.1, p. 392, and Theorem VI.4,
  p. 393; Pemantle–Wilson–Melczer, Theorem 3.15 (iii), p. 72).

*Proof route.* `g(z) = f(ρ z)` is holomorphic on `Δ(φ, R)` with coefficients `aₙ ρⁿ`; write
`g = C (1 − z)^(−α) + o(|1 − z|^(−Re α))`, apply §2.1 to the first term and §3.1 (little-o) to the
second. When `C = 0` the hypothesis makes `f` vanish near `ρ` in the domain, hence everywhere by
the identity theorem, and both sides vanish.

*Needs:* §§2.1, 3.1.

### 3.3 Singularity analysis

- **Finitely many dominant singularities** (`coeff_sub_isBigO_of_singularExpansions`): let
  `ζ₁, …, ζ_r` be distinct with `|ζ_i| = ρ > 0`, `f` holomorphic on the indented disc
  `⋂_i deltaDomainAt ζ_i φ R` with coefficients `aₙ` on `|z| < ρ`, and, as `z → ζ_i` in it,
  `f(z) = σ_i(z/ζ_i) + O(|1 − z/ζ_i|^(−A) log^B(1/|1 − z/ζ_i|))`, where each `σ_i` is a finite
  combination `∑_k c_{ik} standardFn α_{ik} β_{ik}`. Then
  `aₙ = ∑_i ζ_i^(−n) ∑_k c_{ik} standardCoeff α_{ik} β_{ik} n + O(ρ^(−n) n^(A−1) log^B n)`
  (Flajolet–Sedgewick, Theorem VI.5, p. 398, proof p. 399, and Theorem VI.4, p. 393).
- Target in prose: the case of one singularity, `r = 1`, is Flajolet–Sedgewick's Theorem VI.4,
  p. 393, the method summarized in their Figure VI.7, p. 394; and the same statements hold with
  `o` in place of `O` in hypothesis and conclusion (Flajolet–Sedgewick, p. 398, last sentence of
  Theorem VI.5's discussion).

*Proof route.* Flajolet–Sedgewick, p. 399: the contour of §3.1 with one indentation at each
`ζ_i` and arcs of `|z| = r ρ` between them. Near `ζ_i` the function `σ_i(z/ζ_i)` is holomorphic
(by `logFactor_basic`, after shrinking the domain), its own loop integral extends to the full
Hankel contour and gives `ζ_i^(−n)` times its Taylor coefficient up to `O((rρ)^(−n))`, and the
remainder is bounded as in §3.1. The arcs give `O((r ρ)^(−n))`.

*Needs:* §§2.2, 3.1.

### 3.4 Large exponents without continuation

- **Large negative exponents** (`coeff_isBigO_of_norm_le_on_ball`): if `f` is holomorphic on the
  unit disc and `|f(z)| ≤ C |1 − z|^(−α)` on the whole disc with `α > 1`, then
  `aₙ = O(n^(α−1))` (Flajolet–Sedgewick, Note VI.10, p. 392).

*Proof route.* Cauchy's formula on the circle of radius `1 − 1/n` and
`∫_{−π}^{π} |1 − r e^(iθ)|^(−α) dθ = O((1 − r)^(1−α))` for `α > 1`.

*Needs:* Tau Ceti `TauCeti.circleLaurentCoeff` (the coefficient as an integral over the circle of
radius `1 − 1/n`); Mathlib `circleIntegral`.

**Checks.**
- Catalan numbers through §3.2: `C(z) = (1 − √(1 − 4z))/(2z)` is holomorphic in a Δ-domain at
  `1/4` with `C(z) − 2 ∼ −2 (1 − 4z)^(1/2)` (Pemantle–Wilson–Melczer, Example 3.16, p. 74). With
  `α = −1/2` and `Γ(−1/2) = −2√π`, the conclusion is `Cₙ ∼ 4ⁿ/(√π n^(3/2))`; at `n = 10`,
  `C₁₀ = 16796` against `18707.90`, ratio `0.8978`; at `n = 1000` the ratio is `0.99888`.
- Negative control for `α ∉ {0, −1, …}` in §3.2: `f(z) = (1 − z) + (1 − z)^(3/2)` satisfies
  `f ∼ (1 − z)` (`α = −1`), but its coefficients are `[zⁿ](1 − z)^(3/2) ∼ n^(−5/2)/Γ(−3/2)`, which
  are not eventually `0`; the conclusion with `1/Γ(−1) = 0` would say they are.
- §3.3 with `ζ = ±1`: `f(z) = (1 − z)^(−1/2) + (1 + z)^(−1/2)` has
  `aₙ = (1 + (−1)ⁿ) Ring.choose (n − 1/2) n = (1 + (−1)ⁿ)/√(π n) + O(n^(−3/2))`; at `n = 1000`,
  `0.0356780` against `0.0356825`, and `aₙ = 0` for odd `n`. No single equivalent `c ρ^(−n) n^s`
  with `c ≠ 0` exists.
- Negative control for continuation (`R > 1`) in §3.1: the lacunary series
  `f(z) = ∑_{k ≥ 1} z^(2^k)/k²` is bounded on the unit disc, so it satisfies the hypothesis of
  `coeff_isBigO_of_isBigO` with `α = β = 0` on `Δ(φ, 1)`, but `a_{2^k} = 1/k²` is not `O(2^(−k))`
  (at `k = 20`, `n a_n = 2621.44`). It also shows that the conclusion of §3.4 fails at `α = 0`.
- Negative control for `φ < π/2`: `f(z) = exp(−1/(1 − z))` has `|f| ≤ 1` on `Re z < 1`, which is
  `Δ(π/2, R)` intersected with `|z| < R`, but `aₙ = e^(−1) L_n^(−1)(1)` (Laguerre) has `n aₙ`
  unbounded: `n aₙ = 0.40, −0.40, 0.69, 3.29` at `n = 10, 10², 10³, 10⁴`.

### Dependencies

Layers 1–2; Tau Ceti's Cauchy integral formula on star-shaped domains; Mathlib's circle integrals.

## Layer 4: closure under differentiation and integration

### 4.1 Singular differentiation

- **Derivatives** (`deriv_isBigO_of_isBigO`): if `g` is holomorphic on `Δ(φ, R)` and
  `g(z) = O(|1 − z|^A)` as `z → 1` in it, then for every `φ′` with `φ < φ′ < π/2`,
  `g′(z) = O(|1 − z|^(A−1))` as `z → 1` in `Δ(φ′, R)` (Flajolet–Sedgewick, Theorem VI.8, p. 419,
  proof pp. 419–420).
- Target in prose: consequently, if `f(z) = ∑_j c_j (1 − z)^(α_j) + O(|1 − z|^A)` in a
  Δ-domain, then `f^(r)` has the termwise-differentiated expansion with remainder
  `O(|1 − z|^(A−r))` in every narrower Δ-domain (Flajolet–Sedgewick, Theorem VI.8, p. 419).

*Proof route.* For `z ∈ Δ(φ′, R)` near `1` the disc of radius `κ |1 − z|` about `z` lies in
`Δ(φ, R)` for a fixed small `κ` (elementary geometry of the two cones), and every point of it is at
distance comparable to `|1 − z|` from `1`; Cauchy's estimate on its boundary circle gives the
bound.

*Needs:* Layer 1; Tau Ceti `TauCeti.norm_circleLaurentCoeff_le` (or Mathlib's Cauchy estimate
`Complex.norm_iteratedDeriv_le_of_forall_mem_sphere_norm_le`).

### 4.2 Singular integration

- **Primitives** (`integral_isBigO_of_isBigO`): let `0 ≤ φ < π/2`, `R > 1`, `g` holomorphic on
  `Δ(φ, R)` with `g(z) = O(|1 − z|^A)` as `z → 1` in it, and `∫₀ᶻ g` the integral along the
  segment `[0, z]`. If `A < −1`, then `∫₀ᶻ g = O(|1 − z|^(A+1))`. If `A > −1`, then `g` is
  integrable on `[0, 1]` and `∫₀ᶻ g − ∫₀¹ g = O(|1 − z|^(A+1))` (Flajolet–Sedgewick, Theorem VI.9,
  p. 420, proof pp. 421–422).
- Target in prose: the integrated singular expansion of Flajolet–Sedgewick, Theorem VI.9 (54) and
  (55), p. 420, with its integration constant `L₀`, which follows by integrating the terms
  `c_j (1 − z)^(α_j)` explicitly.

*Proof route.* Flajolet–Sedgewick, pp. 421–422: for `A < −1` and `z` near `1` integrate along
the segment from `0` to `1 − |1 − z|` and then along the arc of the circle `|w − 1| = |1 − z|`
to `z`, on which `|arg(w − 1)| ≥ |arg(z − 1)|`, so that the arc stays in `Δ(φ, R)`; for
`A > −1` integrate from `1` along the segment to `z`. The segment `[0, z]` lies in `Δ(φ, R)` by
star-shape (§1.1).

*Needs:* Layer 1; Mathlib `intervalIntegral.integral_eq_sub_of_hasDerivAt`.

**Checks.**
- §4.1 with `g = (1 − z)^(3/2)`: `g′ = −(3/2)(1 − z)^(1/2) = O(|1 − z|^(1/2))`, exponent `A − 1`.
- §4.2 with `g = (1 − z)^(−1/2)`, `A = −1/2`: `∫₀ᶻ g = 2 − 2(1 − z)^(1/2)` and `∫₀¹ g = 2`, so the
  difference is `O(|1 − z|^(1/2))`.
- §4.2 with `g = (1 − z)^(−2)`, `A = −2`: `∫₀ᶻ g = (1 − z)^(−1) − 1 = O(|1 − z|^(−1))`.
- At `A = −1` neither conclusion holds: `∫₀ᶻ (1 − w)^(−1) dw = log(1/(1 − z))`, which is neither
  `O(1)` nor convergent as `z → 1`.

### Dependencies

Layer 1; Mathlib's interval integrals and Cauchy estimates.

## Layer 5: nonnegative coefficients and inverse functions

### 5.1 Pringsheim's theorem and the Daffodil lemma

- **Pringsheim's theorem** (`not_analyticAt_radius`): if `aₙ ≥ 0` and the series `∑ aₙ zⁿ` has
  radius of convergence `R ∈ (0, ∞)` (`FormalMultilinearSeries.radius` of
  `FormalMultilinearSeries.ofScalars`), then no function holomorphic at `R` agrees with the series
  on `|z| < R` (Flajolet–Sedgewick, Theorem IV.6, p. 240, and Note IV.13, pp. 240–242;
  Pemantle–Wilson–Melczer, Proposition 6.38, pp. 156–157, in several variables).
- **Daffodil lemma** (`norm_tsum_lt_of_aperiodic`): if `aₙ ≥ 0`, the support of `a` is aperiodic
  (for every `d ≥ 2` it contains two indices not congruent modulo `d`), and `∑ aₙ rⁿ` converges for
  `0 ≤ r < R`, then `|∑ aₙ zⁿ| < ∑ aₙ |z|ⁿ` for every `z` with `|z| < R` off the ray `[0, ∞)`
  (Flajolet–Sedgewick, Definition IV.5 and Lemma IV.1, p. 266).

*Proof route.* Pringsheim (Note IV.13): if the function were holomorphic at `R`, its Taylor series
at `R − h` would have nonnegative coefficients (derivatives of a series with nonnegative
coefficients), and summing it at `R + h′` would show convergence of `∑ aₙ (R + h′)ⁿ`, by Tonelli for
nonnegative double series. Daffodil: equality in the triangle inequality forces all
`aₙ |z|ⁿ e^(inθ)` with `aₙ ≠ 0` onto one ray, so `(m − n)θ ∈ 2πℤ` for all `m`, `n` in the support;
aperiodicity forces `θ ∈ 2πℤ`.

*Needs:* Mathlib's power series of analytic functions and `FormalMultilinearSeries.radius`.

### 5.2 Tree functions

**Definition** (`treeKernel`): `treeKernel c u = ∑' n, cₙ uⁿ`, the function `φ` of a variety of
trees.

Throughout, `cₙ ≥ 0`, `c₀ ≠ 0`, `∑ cₙ rⁿ` converges for `0 ≤ r < R_φ`, and `τ ∈ (0, R_φ)` solves
the characteristic equation `φ(τ) = τ φ′(τ)` (conditions (H1) and (H2) of Flajolet–Sedgewick,
(35)–(36), pp. 402–403). Put `ρ = τ/φ(τ)`.

- **The tree function** (`treeFunction_exists`): the equation `y = z φ(y)` has a solution
  `y = ∑ aₙ zⁿ` with `aₙ ≥ 0`, `a₀ = 0`, radius of convergence exactly `ρ`, `|y(z)| < R_φ` and
  `y(z) = z φ(y(z))` on `|z| < ρ`; any coefficient sequence `b` with `b₀ = 0` solving the equation
  near `0` equals `a` (Flajolet–Sedgewick, Proposition IV.5, p. 278).
- **Square-root singularity** (`treeFunction_singularExpansion`): if `φ` is aperiodic, `y`
  continues to a Δ-domain at `ρ`, in which
  `y(z) = τ − √(2φ(τ)/φ″(τ)) √(1 − z/ρ) + O(|1 − z/ρ|)` (Flajolet–Sedgewick, Theorem VI.6,
  pp. 404–405, proof pp. 405–406).
- **Coefficients** (`treeFunction_coeff_isEquivalent`): if `φ` is aperiodic,
  `aₙ ∼ √(φ(τ)/(2φ″(τ))) ρ^(−n) / √(π n³)` (Flajolet–Sedgewick, Theorem VI.6, p. 405).
- Target in prose: if `φ(u) = ψ(u^p)` with `p ≥ 2` maximal, then `aₙ = 0` unless
  `n ≡ 1 (mod p)`, and for those `n` the equivalent of `treeFunction_coeff_isEquivalent` holds
  multiplied by `p` (Flajolet–Sedgewick, Note VI.17, p. 407).

*Proof route.* Existence: `ψ(u) = u/φ(u)` has `ψ′(0) = 1/φ(0) ≠ 0`, so its local inverse is
holomorphic at `0` (`AnalyticAt.analyticAt_localInverse`); comparing coefficients in
`y = z φ(y)` shows they are determined recursively and nonnegative. On `(0, ρ)`, `y` increases
towards `τ`, because `ψ` increases on `(0, τ)` from `0` to `ρ` (as `u φ′(u)/φ(u)` increases,
Flajolet–Sedgewick, p. 278); the series therefore converges at `ρ` with `y(ρ) = τ`, and the radius
is `ρ` by Pringsheim (§5.1), since `ψ′(τ) = 0` makes `y` singular at `ρ`. Continuation: at
`|ζ| = ρ`, `ζ ≠ ρ`, the Daffodil lemma (§5.1) gives `|y(ζ)| < τ`, where `ψ′ ≠ 0`, so `y` continues
across the circle away from `ρ`; at `ρ`, `ρ − z = H(y)` with `H(τ) = H′(τ) = 0` and
`H″(τ) = τ φ″(τ)/φ(τ)²`, and inverting the square root gives the expansion in a slit
neighbourhood of `ρ`; compactness of the circle yields a Δ-domain. Coefficients: §3.2 applied to
`y − τ ∼ −d₁ (1 − z/ρ)^(1/2)` with `α = −1/2`.

*Needs:* §§3.2, 5.1; Mathlib `AnalyticAt.analyticAt_localInverse`.

**Checks.**
- Pringsheim: `1/(1 − z)` (coefficients `1`, radius `1`) is not holomorphic at `1`.
- Negative control for `aₙ ≥ 0` in Pringsheim: `1/(1 + z)` has radius `1` and is holomorphic
  at `1`.
- Daffodil: for `e^z` and `z = i r`, `|e^(ir)| = 1 < e^r`.
- Negative control for aperiodicity in the Daffodil lemma: `1/(1 − z²)` has `|f(−r)| = f(r)`.
- Binary trees, `φ = (1 + u)²` (`c = (1, 2, 1, 0, …)`): `τ = 1`, `ρ = 1/4`, `φ(τ) = 4`,
  `φ″(τ) = 2`, `aₙ = Cₙ` and the constant is `1`: `Cₙ ∼ 4ⁿ/√(π n³)`, ratio `0.99888` at `n = 1000`.
- Unary–binary trees, `φ = 1 + u + u²`: `τ = 1`, `ρ = 1/3`, `aₙ = M_{n−1}` (Motzkin) and
  `aₙ ∼ 3^(n+1/2)/(2√(π n³))`; at `n = 11`, `M₁₀ = 2188` against `2372.47`; ratio `0.99953` at
  `n = 2000`.
- Cayley trees, `φ = e^u`: `τ = 1`, `ρ = e^(−1)`, `aₙ = n^(n−1)/n!` and `aₙ ∼ eⁿ/√(2π n³)`, which
  is Stirling's formula (Flajolet–Sedgewick, Note VI.16, p. 407); at `n = 10`,
  `10⁹/10! = 275.573` against `277.878`, ratio `0.99170`, and `1 − 1/120 + 1/28800 = 0.99170`.
- Negative control for aperiodicity: `φ = 1 + u²` (period `2`) has `τ = 1`, `ρ = 1/2`, and
  `a_{2k} = 0` and `a_{2k+1} = C_k` (Catalan), whose ratio to the aperiodic formula tends to `2`
  (`1.99985` at `n = 10001`), as in Flajolet–Sedgewick (40), p. 407.
- Negative control for `c₀ ≠ 0`: `c = (0, 1, 0, …)` satisfies the characteristic equation at every
  `τ`, while `y = 0` is the solution.

### Dependencies

Layers 1–3; Mathlib's analytic inverse function theorem and radius of convergence.

## Layer 6: saddle points and Hayman admissibility

### 6.1 The saddle-point quantities

**Definition** (`leftNhdsRadius`): for `ρ : ℝ≥0∞`, the filter on `ℝ` of `r → ρ⁻`, the comap of
`𝓝[<] ρ` under `ENNReal.ofReal`.

**Definition** (`haymanA`): `a(r) = Re(r G′(r)/G(r))`.

**Definition** (`haymanB`): `b(r) = r a′(r)` (Flajolet–Sedgewick, (47)–(48), p. 564; Wong,
Chapter II, (7.4)–(7.5), p. 122).

- **Monotonicity** (`haymanA_strictMonoOn`): for coefficients `aₙ ≥ 0` with at least two nonzero,
  `a(r)` is strictly increasing on `(0, ρ)` (Flajolet–Sedgewick, p. 564, and Note VIII.4, p. 550).
- Target in prose: the saddle-point bound `aₙ ≤ G(r)/rⁿ` for `aₙ ≥ 0` and every `0 < r < ρ`
  (one term of a series of nonnegative terms; Flajolet–Sedgewick, Corollary VIII.1, p. 549, states
  it at a root of `r G′(r)/G(r) = n + 1`, for `G` not a polynomial with `G(ρ⁻) = ∞`).

*Proof route.* `a(r)` is the mean and `b(r)` the variance of the Boltzmann law
`n ↦ aₙ rⁿ/G(r)`; `a′(r) = b(r)/r > 0` when two coefficients are nonzero.

*Needs:* Mathlib's termwise differentiation of power series (`HasFPowerSeriesOnBall.fderiv`).

### 6.2 Hayman admissibility

**Definition** (`IsHaymanAdmissible`): `G` is holomorphic on the disc of radius `ρ`, real and
positive on `(R₀, ρ)`, `b(r) → ∞` as `r → ρ⁻`, and there is `θ₀(r) ∈ (0, π)` with
`G(r e^(iθ)) = G(r) e^(iθ a(r) − θ² b(r)/2) (1 + o(1))` uniformly in `|θ| ≤ θ₀(r)` and
`G(r e^(iθ)) = o(G(r)/√b(r))` uniformly in `θ₀(r) ≤ |θ| ≤ π`, as `r → ρ⁻`
(Flajolet–Sedgewick, Definition VIII.1, p. 565, with the capture condition in Hayman's form of
Note VIII.10, p. 568; Wong, Chapter II, conditions (F₁)–(F₃), p. 123, for `ρ = ∞`).

*Needs:* §6.1.

### 6.3 Hayman's theorem

- **Local Gaussian law** (`IsHaymanAdmissible.boltzmann_gaussian`): uniformly in all integers
  `n`, with `aₙ = 0` for `n < 0`,
  `aₙ rⁿ/G(r) = (2π b(r))^(−1/2) (exp(−(a(r) − n)²/(2 b(r))) + o(1))` as `r → ρ⁻`
  (Flajolet–Sedgewick, Proposition VIII.5, p. 567, and Note VIII.9, pp. 567–568; Wong,
  Chapter II, Lemma 2, p. 124).
- **Capture** (`IsHaymanAdmissible.tendsto_haymanA`): for admissible `G`, `a(r) → ∞` as `r → ρ⁻`
  (Flajolet–Sedgewick, Note VIII.10, p. 568; Wong, Chapter II, Lemma 3, p. 125, for `ρ = ∞`).
- **Coefficients** (`IsHaymanAdmissible.coeff_isEquivalent`): for admissible `G` with coefficients
  `aₙ`, the equation `a(ζ) = n` has solutions `ζₙ → ρ⁻` for all large `n`, and along any such
  solutions `aₙ ∼ G(ζₙ)/(ζₙⁿ √(2π b(ζₙ)))` (Flajolet–Sedgewick, Theorem VIII.4, p. 565, proof
  pp. 565–566; Wong, Chapter II, Theorem 6, p. 126).

*Proof route.* Local law (Flajolet–Sedgewick, pp. 565–568; Wong, pp. 124–125): write `aₙ rⁿ` as
`(2π)⁻¹ ∫_{−π}^{π} G(r e^(iθ)) e^(−inθ) dθ`, valid for every integer `n` with `aₙ = 0` for
`n < 0`; bound the arc `θ₀ ≤ |θ| ≤ π` by the decay condition, replace `G` by its Gaussian form on
`|θ| ≤ θ₀` by the locality condition, and complete the Gaussian integral, which needs
`b(r) θ₀(r)² → ∞` (from the two conditions at `θ = θ₀`). Capture (Wong, p. 125): `b → ∞` makes
`a` increasing near `ρ`; if `a` stayed bounded, then `(a(r) + 1)²/b(r) → 0`, and the local law at
`n = −1`, whose coefficient is `0`, would give `0 = (2π b(r))^(−1/2) (1 + o(1))`. The argument does
not use `ρ = ∞`. Coefficients: the local law at `r = ζₙ`, where `a(ζₙ) = n`. Existence of `ζₙ`:
`a` is continuous on `(R₀, ρ)` and tends to `∞`, so for every `r′` near `ρ` and every
`n > a(r′)` there is a root in `(r′, ρ)`.

*Needs:* §§6.1–6.2; Mathlib's Gaussian integral (`integral_gaussian`).

### 6.4 Products

- **Products** (`IsHaymanAdmissible.mul`): if `G` and `H` are admissible with the same `ρ`, so is
  `G H` (Flajolet–Sedgewick, Theorem VIII.5 (i), p. 568, first clause; the proof is the route
  below).

*Proof route.* `a` and `b` are additive: `a_{GH} = a_G + a_H` and `b_{GH} = b_G + b_H`. Take
`θ₀ = min(θ₀_G, θ₀_H)`. Locality on `|θ| ≤ θ₀` is the product of the two Gaussian forms. Decay,
where `|θ|` exceeds both thresholds: `|G H| = o(G H/√(b_G b_H))`, and `b_G b_H ≥ (b_G + b_H)/2`
once both are at least `1`. Decay on the gap, say `θ₀_G ≤ |θ| ≤ θ₀_H`: there
`|H(r e^(iθ))| ≤ 2 H(r) e^(−θ² b_H/2)` and `|G(r e^(iθ))| = o(G(r)/√b_G)`. If `b_H ≤ b_G` this
is `o(G H/√(b_G + b_H))` at once. If `b_H > b_G`, put `x = θ₀_G² b_G`, which tends to `∞` (route
of §6.3), and `y = b_H/b_G ≥ 1`; then `θ² b_H ≥ x y` and `e^(−x y/2) √y ≤ C/√x`, so
`e^(−θ² b_H/2)/√b_G = o(1/√b_H)`. Positivity and `b → ∞` are inherited.

*Needs:* §6.3.

### 6.5 Exponentials of polynomials

In this section `P` is a real polynomial with nonnegative coefficients whose support has gcd `1`
(for every `d ≥ 2` some nonzero coefficient has index not divisible by `d`); `P` is then not
constant.

- **Admissibility** (`isHaymanAdmissible_exp_polynomial`): `e^(P(z))` is admissible with `ρ = ∞`
  (the hypothesis of Flajolet–Sedgewick, Corollary VIII.2, pp. 568–569; the proof is the direct
  route below).
- **Moser–Wyman form** (`coeff_exp_polynomial_isEquivalent`):
  `[zⁿ] e^(P(z)) ∼ e^(P(r))/(rⁿ √(2π λ))` with `r = rₙ > 0` the root of `r P′(r) = n` and
  `λ = r P′(r) + r² P″(r)` (Flajolet–Sedgewick, Corollary VIII.2, pp. 568–569).

*Proof route.* Admissibility, directly and without Hayman's closure theorem: let `d` be the degree
and `p_d > 0` the leading coefficient. Here `a(r) = r P′(r)` and
`b(r) = r P′(r) + r² P″(r) ∼ d² p_d r^d`, and
`P(r e^(iθ)) − P(r) = i θ a(r) − θ² b(r)/2 + O(θ³ r^d)` uniformly in `θ`. Take
`θ₀(r) = r^(−5d/12)`, as the heuristic (55) of Flajolet–Sedgewick, p. 566, suggests: then
`θ₀³ r^d → 0` gives locality and `θ₀² r^d = r^(d/6) → ∞`. Decay: `|e^(P(r e^(iθ)))|/e^(P(r))` is
`exp(∑_j p_j r^j (cos jθ − 1))`, and every term is `≤ 0`. For `θ₀ ≤ |θ| ≤ π/d` the term `j = d`
is at most `−c p_d r^d θ² ≤ −c p_d r^(d/6)`. For `π/d ≤ |θ| ≤ π`, the continuous function
`θ ↦ max_{j ∈ supp P, j ≥ 1} (1 − cos jθ)` is positive, by the gcd condition (the Daffodil
argument of §5.1), so has a minimum `m > 0`, and the sum is at most `−m min_j p_j r^j ≤ −m′ r`
for `r ≥ 1`. Both bounds beat `(1/2) log b(r) = O(log r)`. Moser–Wyman: §6.3 with these `a`
and `b`.

*Needs:* §§5.1, 6.3.

**Checks.**
- `leftNhdsRadius ⊤ = atTop`.
- `leftNhdsRadius 1 = 𝓝[<] 1`. Negative control: the comap of `𝓝 ρ`, without the left
  restriction, would also contain `r > ρ`.
- For `G = e^z` (§6.5 with `P = z`): `a(r) = r`, `b(r) = r`, `ζₙ = n`, and Hayman's theorem is
  `1/n! ∼ eⁿ/(nⁿ √(2π n))`, Stirling's formula (`Stirling.factorial_isEquivalent_stirling`); at
  `n = 10`, `2.7788e−7` against `1/10! = 2.7557e−7`.
- Negative control for the definition of `b`: for `e^z`, `r² (log G)″` alone is `0`.
- §6.4 with `G = H = e^z`: `a(r) = 2r`, `b(r) = 2r`, `ζₙ = n/2`, and the formula gives
  `2ⁿ eⁿ/(nⁿ √(2π n))`, which is Stirling's formula for `[zⁿ] e^(2z) = 2ⁿ/n!`.
- Involutions, `G = exp(z + z²/2)` (§6.5 with `P = z + z²/2`): `a(r) = r + r²`,
  `b(r) = r + 2r²`; `I₁₀ = 9496` against `9630.07`, ratio `0.99984` at `n = 1000`.
- Bell numbers, `G = exp(e^z − 1)`, which is admissible by Hayman's closure theorem (see *Beyond
  this roadmap*): `a(r) = r e^r`, `b(r) = r(1 + r) e^r` (Wong, Example 13, p. 127); the ratio of
  `Bₙ/n!` to the formula of §6.3 is `0.99595` at `n = 100` and `0.99875` at `n = 400`.
- The Boltzmann law of `e^z` at `r = 400` is the Poisson law; the largest deviation of
  `√(2π r) e^(−r) rⁿ/n!` from `exp(−(n − r)²/(2r))` over `n` is `0.0116`.
- Negative control for admissibility: `G = 1/(1 − z)` has `a(r) = r/(1 − r)`,
  `b(r) = r/(1 − r)²`, `ζₙ = n/(n + 1)`, and the formula of §6.3 would give
  `[zⁿ] G → e/√(2π) = 1.0844` instead of `1` (Flajolet–Sedgewick, Note VIII.11, p. 568).
- Negative control for the gcd condition of §6.5: `P = z²` has support `{2}`, and `e^(z²)` is not
  admissible, since `|G(−r)| = G(r)` (Flajolet–Sedgewick, p. 565); its odd coefficients vanish.

### Dependencies

§5.1 (the Daffodil argument, in §6.5); Mathlib's power series, Gaussian integral and Stirling's
formula.

## Downstream consumers

No roadmap on main consumes this one. Its natural consumers are the asymptotic enumeration of trees
and branching structures (the `n^(−3/2)` laws of §5.2), random mappings and permutations with
restricted cycles (Layer 6), and probabilistic limit laws proved through generating functions.

## Scope and ownership

The roadmap is complete when every target below is a theorem of the `TauCeti` namespace with the
hypotheses stated here, every owned definition has the API its Checks name, and every statement in
`Suggested.lean` is proved.

Owned here:
- Δ-domains `deltaDomain`, `deltaDomainAt` and their geometry (Layer 1);
- the coefficients of the standard scale `(1 − z)^(−α) λ(z)^β` with full expansions in powers of
  `1/n` and of `1/log n`, the coefficients `gammaRatioLogCoeff` and `standardScaleCoeff`, the
  factor `logFactor`, the functions `standardFn` and their coefficients `standardCoeff`, and the
  exact formula with one logarithm (Layer 2);
- the big-O, little-o and equivalence transfers, singularity analysis with finitely many dominant
  singularities, and the transfer of large exponents from the disc (Layer 3);
- singular differentiation and integration (Layer 4);
- Pringsheim's theorem, the Daffodil lemma, tree functions (`treeKernel`) with their square-root
  singularity and coefficients, and the periodic case (Layer 5);
- `leftNhdsRadius`, `haymanA`, `haymanB`, `IsHaymanAdmissible`, Hayman's theorem, the local
  Gaussian law, closure under products, admissibility of `e^P` for aperiodic `P` with
  nonnegative coefficients, and the Moser–Wyman corollary (Layer 6).

**Not owned here.**
- Darboux's method (DLMF 2.10.25–2.10.32), which needs only smoothness on the circle of
  convergence, is owned by [AsymptoticExpansions](../AsymptoticExpansions/README.md) §13.6
  (Darboux's comparison theorem for circle Laurent coefficients, with finitely many exceptional
  points). Its pole case, the coefficient asymptotics of a function holomorphic on a disc
  punctured at one pole of finite order, is §13.6 with the principal part as comparison function.
  Both are formalized in Tau Ceti in revisions later than the pinned one, which has only the
  circle Laurent coefficient with its additivity, Cauchy estimate and independence of the
  radius. Meromorphic coefficient asymptotics with several poles
  (Flajolet–Sedgewick, Theorem IV.10, p. 258) are not restated; their polynomial-error form is the
  case `α ∈ {1, 2, …}` of §3.3.
- The Cauchy–Hadamard formula for the radius of convergence is formalized in Tau Ceti (radius of a
  power series as a `limsup`), and so is Mathlib's `FormalMultilinearSeries.radius_inv_eq_limsup`
  for formal multilinear series.
- Hankel's loop integral for `1/Γ` is owned by
  [SpecialFunctionsGamma](../SpecialFunctionsGamma/README.md) §8.1; Stirling's formula for `n!` is
  Mathlib's; complex Stirling on sectors is owned by
  [ZerosOfLFunctions](../ZerosOfLFunctions/README.md) §1.2. The expansion of `Γ(z + a)/Γ(z + b)`
  for complex `z → ∞` in sectors (DLMF 5.11.13) is not owned by any roadmap; §2.1 owns only its
  restriction to integers `z = n` with `b = 1`.
- Saddle-point expansions of integrals with a large parameter (Laplace's method, saddle points
  and steepest descent) are owned by [AsymptoticExpansions](../AsymptoticExpansions/README.md)
  Layer 5; Layer 6 is the coefficient form for fast-growing generating functions and uses none of
  it.
- Generating functions of probability laws on `ℕ` and the Galton–Watson process are owned by
  [PopulationDynamics](../PopulationDynamics/README.md); Layer 5 works with deterministic
  coefficient sequences only.

## Exact supplier contracts

### From [AsymptoticExpansions](../AsymptoticExpansions/README.md)

- §13.1, Euler–Maclaurin (DLMF 2.10.1), for `C^(2m)` functions on `[a, n]`. Used in §2.1 for the
  tails `∑_{m ≥ n} m^(−j)`.
- §13.3, the expansion of the power sums `∑_{1 ≤ m < n} m^α` for real `α ≠ −1` (DLMF 2.10.7).
  Used in §2.1 for the same tails, with `α = −j`, as a shortcut of §13.1.
- §13.6, Darboux's method, named in *Scope and ownership*; not used by a route.

### From [SpecialFunctionsGamma](../SpecialFunctionsGamma/README.md)

- §8.1, Hankel's loop integral: for every complex `z` and `ε > 0`, `1/Γ(z)` is the sum of a ray
  integral and a circle integral of `e^t t^(−z)` on the loop around the negative axis (DLMF
  5.9.2). Used in §2.2 and in the alternative route of §2.1, after the substitution `t ↦ −t`.

### From Tau Ceti

- `TauCeti.Contour.cauchyIntegralFormula_iteratedDeriv_starConvex` and
  `TauCeti.Contour.cauchyTheorem_starConvex` (`TauCeti/Analysis/Contour/StarConvex.lean`,
  imported): Cauchy's theorem and Cauchy's formula for every derivative, for a closed piecewise
  `C¹` curve in an open set star-shaped about some point. Used in §§2.2, 3.1, 3.3 with `Ω` a
  Δ-domain, star-shaped by §1.1.
- `TauCeti.circleLaurentCoeff`, `TauCeti.norm_circleLaurentCoeff_le` and
  `TauCeti.circleLaurentCoeff_eq_of_differentiable_on_annulus_off_countable`
  (`TauCeti/Analysis/Complex/Laurent/Basic.lean`, imported): the coefficient
  `(2πi)⁻¹ ∮ (z − c)^(−n−1) f(z) dz`, its Cauchy estimate and its independence of the radius. Used
  in §§3.4, 4.1.

### From Mathlib

- `Complex.one_div_one_sub_cpow_hasFPowerSeriesOnBall_zero`: the binomial series of
  `(1 − z)^(−a)` with coefficients `Ring.choose (a + n − 1) n`. Used in Layer 2 and the Checks.
- `Complex.GammaSeq_tendsto_Gamma`, `Complex.Gamma_mul_Gamma_one_sub`,
  `Complex.Gamma_neg_nat_eq_zero`, `Complex.differentiable_one_div_Gamma`: Euler's limit, the
  reflection formula (in the Hankel integral and for `Γ(−1/2) = −2√π`), the zeros of `1/Γ`, and the
  entire function `1/Γ`. Used in Layers 2–3.
- `Stirling.factorial_isEquivalent_stirling`: Stirling's formula, a Check of Layer 6.
- `PowerSeries.subst`, `PowerSeries.exp`, `Polynomial.bernoulli`: the definitions of §2.1.
- `FormalMultilinearSeries.ofScalars`, `FormalMultilinearSeries.radius`: radius of convergence,
  §5.1.
- `AnalyticAt.analyticAt_localInverse`: the analytic inverse function theorem, §5.2.
- `Complex.slitPlane`: the domain of the principal logarithm, §2.2.

## Beyond this roadmap

- **Hadamard products and polylogarithms**: closure of singularity analysis under Hadamard products
  (Flajolet–Sedgewick, Theorems VI.10–VI.11, pp. 422–423) and the singular expansions of
  polylogarithms (Theorem VI.7, p. 408).
- **Tauberian and real-variable transfers**: the Hardy–Littlewood–Karamata theorem for monotone
  coefficients (Flajolet–Sedgewick, Theorem VI.13, p. 435), which needs regular variation.
- **Hayman's closure theorem**: admissibility of `e^G`, of `G + P`, `G P` and `P ∘ G` for real
  polynomials `P`, and of `e^P` whenever its coefficients are eventually positive
  (Flajolet–Sedgewick, Theorem VIII.5, p. 568, stated there with a proof sketch only; Wong,
  Chapter II, Theorem 7, p. 126, for entire functions, without proof). The proofs are in Hayman,
  *A generalisation of Stirling's formula*. As printed, the product and composition clauses need
  extra hypotheses when `ρ < ∞`: `e^(z/(1 − z)) (z − 2)` is negative on `(0, 1)`, and `P ∘ G` is
  constant for constant `P`. This theorem would make the Bell numbers' `exp(e^z − 1)` an instance
  of §6.3.
- **Full saddle-point expansions** under Harris–Schoenfeld admissibility, and large powers
  `[zⁿ] A(z) B(z)ⁿ` (Flajolet–Sedgewick, Chapter VIII, §§VIII.5, VIII.8).
- **Several variables**: smooth and multiple points of multivariate generating functions
  (Pemantle–Wilson–Melczer, Chapters 5–10).

## Prior formalization

- **[lean-CKMA](https://github.com/bjbraams/lean-CKMA)** (the author's project, Apache 2.0,
  commit f2c08ab) has no Lean formalization of singularity analysis, the transfer theorems or
  Hayman's method.

## References

- P. Flajolet and A. Odlyzko, Singularity analysis of generating functions, *SIAM J. Discrete
  Math.* 3 (1990), 216–240. Cited through Flajolet–Sedgewick and Pemantle–Wilson–Melczer.
- P. Flajolet and R. Sedgewick, *Analytic Combinatorics*, Cambridge University Press, 2009. Used:
  Theorem IV.6, p. 240, and Note IV.13, pp. 240–242; Definition IV.5 and Lemma IV.1, p. 266;
  Proposition IV.5, p. 278; Theorem VI.1 and (13), p. 381, proof pp. 382–383; Note VI.1, p. 384;
  Theorem VI.2 and (21), p. 385; Notes VI.7 and VI.8, p. 389; Definition VI.1, p. 389;
  Theorem VI.3, p. 390, proof pp. 390–392; Corollary VI.1 and Note VI.10, p. 392; (29) and
  Theorem VI.4, p. 393; Figure VI.7, p. 394; Theorem VI.5, p. 398, proof p. 399; (35)–(36),
  pp. 402–403; Theorem VI.6, pp. 404–405, proof pp. 405–406; Notes VI.16 and VI.17 and (40),
  p. 407; Theorem VI.8, p. 419, proof pp. 419–420; Theorem VI.9, p. 420, proof pp. 421–422;
  Corollary VIII.1, p. 549; Note VIII.4, p. 550; (47)–(48), p. 564; Definition VIII.1 and
  Theorem VIII.4, p. 565, proof pp. 565–566; (55), p. 566; Proposition VIII.5, p. 567; Note VIII.9,
  pp. 567–568; Notes VIII.10 and VIII.11 and Theorem VIII.5, p. 568; Corollary VIII.2,
  pp. 568–569.
- W. K. Hayman, A generalisation of Stirling's formula, *J. Reine Angew. Math.* 196 (1956),
  67–95. Not read; cited by title in *Beyond this roadmap* only.
- F. W. J. Olver, D. W. Lozier, R. F. Boisvert and C. W. Clark (eds.), *NIST Handbook of
  Mathematical Functions*, Cambridge University Press, 2010 (the DLMF). Used: §5.11(i), 5.11.8,
  and §5.11(iii), 5.11.13 and 5.11.15, p. 141.
- R. Pemantle, M. C. Wilson and S. Melczer, *Analytic Combinatorics in Several Variables*, 2nd
  ed., Cambridge University Press, 2024. Used: Lemma 3.10, p. 68; Proposition 3.14, p. 71; the
  Δ-domain and Theorem 3.15, pp. 71–72, proof pp. 72–74; Example 3.16, p. 74; Proposition 6.38,
  pp. 156–157.
- R. Wong, *Asymptotic Approximations of Integrals*, Academic Press, 1989; reprinted SIAM, 2001.
  Used: Chapter II, §7, (7.4)–(7.5), p. 122; conditions (F₁)–(F₃), p. 123; Lemma 2, p. 124;
  Lemma 3, p. 125; Theorems 6 and 7, p. 126; Example 13, p. 127.
