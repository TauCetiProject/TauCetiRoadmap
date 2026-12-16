# Roadmap: Asymptotic expansions

**Summary.** Functions defined by integrals, sums or differential equations are often needed through
their behaviour as a variable tends to a limit. An asymptotic expansion describes it: a series whose
partial sums approximate the function with errors of ever smaller order. This roadmap builds the
general methods for finding such expansions, those of Chapter 2 of the NIST *Digital Library of
Mathematical Functions* (DLMF §§2.1–2.10; see [References](#references)), for arbitrary functions
under explicit hypotheses. Layer 4 adds Lerch's uniqueness theorem and the convolution theorem of
DLMF §1.14(iii): if `e^{−σt} f` is integrable on `(0, ∞)`, the values of its Laplace integral at the
points `σ + nb` (`n ∈ ℕ`, `b > 0`) determine `f` almost everywhere, and the Laplace integral of the
convolution `f ∗ g` is the product of the two Laplace integrals on `Re z ≥ σ`.

Throughout the roadmap, `f` has the expansion `∑ a_n φ_n` along a filter when, for every `N`,
`f − ∑_{n<N} a_n φ_n` is `O(φ_N)`. When each `φ_{n+1}` is `o(φ_n)`, the `φ_n` form an asymptotic
scale, and the coefficients are unique as soon as every `φ_n` is frequently nonzero. The function is
not determined by them: as `x → +∞`, both `e^{−x}` and `0` have the zero expansion in powers of
`1/x`.

The prototype of the integral methods is Watson's lemma. Let `e^{−σt} q(t)` be integrable on
`(0, ∞)` for some real `σ`, and let `q(t) ∼ ∑ c_s t^{α_s − 1}` as `t → 0+`, with `Re α₀ > 0`,
strictly increasing real parts of the exponents, and remainder `O(t^{Re α_N − 1})` after `N` terms.
Then for every `δ ∈ (0, π/2)` the Laplace transform `∫₀^∞ e^{−zt} q(t) dt` has the expansion
`∑ Γ(α_s) c_s z^{−α_s}` as `z → ∞` in `|ph z| ≤ π/2 − δ`. For instance,
`∫₀^∞ e^{−xt}/(1 + t) dt ∼ ∑ (−1)^s s! x^{−s−1}` as `x → +∞`. Under further conditions, including
holomorphy of `q` around the positive axis, rotating the path continues the transform and its
expansion to wider sectors, glued in logarithmic coordinates `z = e^ζ`.

Laplace's method treats `∫_a^∞ e^{−x p(t)} q(t) dt`. Suppose that, as `t → a+`,
`p(t) − p(a) ∼ ∑ p_s (t − a)^{s+μ}` with `μ > 0` and `p₀ > 0`, and `q(t) ∼ ∑ q_s (t − a)^{s+λ−1}`
with `Re λ > 0`, and that outside each neighbourhood of `a` the function `p` stays above `p(a)` by a
positive margin. Under further regularity and integrability conditions, `e^{x p(a)}` times the
integral has the expansion `∑ Γ((s+λ)/μ) b_s x^{−(s+λ)/μ}` as `x → +∞`, with explicit coefficients
`b_s`. Under conditions on the path, the method extends to contour integrals, for `z` in a closed
sector of opening less than `π`. Applied to the two halves of a path through a point `t₀` with
`p′(t₀) = 0 ≠ p″(t₀)`, it gives the saddle-point expansion
`2 e^{−z p(t₀)} ∑ Γ(s + ½) b_{2s} z^{−s−½}` of the contour integral.

Layers 5 and 6 also treat integrals over `ℝ^m`, in §§5.6–5.9 and 6.3–6.5, with Tau Ceti's Morse
lemma as supplier. Let `x₀` be an interior minimum of `φ` with positive definite Hessian `H`,
separated from the rest of the domain, let `e^{−λ₀φ} A` be integrable for some `λ₀`, and let `φ` be
`C²` and `A` continuous near `x₀`. Then
`∫ e^{−λφ} A ∼ e^{−λφ(x₀)} (2π/λ)^{m/2} (det H)^{−1/2} A(x₀)` as `λ → +∞`, and the full expansion
holds when `φ` and `A` are `C^∞` near `x₀` (§5.9). If instead `x₀` is a nondegenerate critical point
of a real phase `φ` and `A` is smooth with compact support on which `x₀` is the only critical point,
then `∫ e^{iλφ} A ∼ e^{iλφ(x₀)} (2π/λ)^{m/2} |det H|^{−1/2} e^{iπ sgn H/4} A(x₀)` (§6.4). The
coefficients of both full expansions are given by one formula, evaluated at two values of a
parameter, and the stationary-phase remainder is bounded uniformly in finitely many derivatives of
`A`. The quadratic phase and the leading term of stationary phase are those of
[DispersiveHarmonicAnalysis][dha-10], which this roadmap consumes for the quadratic phase; what it
adds is the explicit higher coefficients, the remainder uniform in the amplitude, and their versions
with parameters.

For `w″ = (f + g) w`, with `f` positive and `C²` and `g` continuous on an interval, the
Liouville–Green theorem gives solutions `f^{−1/4} exp(±∫ f^{1/2}) (1 + ε)` with
`|ε| ≤ exp(½ V) − 1`, where `V`, assumed finite, integrates an explicit expression in `f` and `g`
from the corresponding end.

Mathlib supplies the order symbols `O`, `o` and `∼`, but no notion of asymptotic expansion and none
of the methods above. From [ZerosOfLFunctions](../ZerosOfLFunctions/README.md) the roadmap takes the
asymptotics of `Γ` on vertical lines, and derives from them a bound for `Γ` on vertical strips away
from its poles. ContourIntegration supplies residues. Among the special-function roadmaps that build
on this roadmap, SpecialFunctionsParabolicCylinder (DLMF Chapter 12) takes Watson's lemma on rotated
rays and the contour tools for Mellin–Barnes integrals.

Layer 1 is the foundation: the notion and its algebra, including that of asymptotic power series.
Every later layer states its conclusions through it. Layer 2, on transcendental equations, uses the
inversion of power series. Layers 3–7 are the integral methods, in dependency order, from Watson's
lemma to uniform methods for coalescing critical points; Layer 4 also proves Lerch's uniqueness
theorem and the convolution theorem for Laplace integrals, and Layers 5–6 treat integrals over `ℝ^m`
at a nondegenerate critical point as well as one-variable integrals. Layers 8–9 are the
Mellin-transform and distributional methods; the continued Mellin transforms of Layer 8 feed
Layer 9. Layers 10–12 are the differential and difference equations. Volterra integral equations
underlie the existence and error bounds for the irregular singularity of rank one and for Layer 11,
and their discrete analogue underlies Layer 12. Layer 13, on sums, is independent of Layers 6–12.
Each layer's worked examples are statements to prove, testing the general theorems on explicit
functions.

Suggested home: `TauCeti/Analysis/Asymptotics/`, beside Tau Ceti's existing
`TauCeti/Analysis/Asymptotics/Lemmas.lean`, with the differential equations of Layers 10–11 under
`TauCeti/Analysis/ODE/`.

## Conventions

- **Namespace.** General targets live in the namespace `Asymptotics`, or in Mathlib's namespace
  of the object they extend (for example `Complex` for the Gamma integral of 4.1).
- **The two notions.** For a filter `l` on `α`, scale functions `φ : ℕ → α → 𝕜` with
  `[NormedField 𝕜]`, coefficients `a : ℕ → E` in a normed `𝕜`-space and `f : α → E`:

```lean
def Asymptotics.IsAsymptoticScale (l : Filter α) (φ : ℕ → α → 𝕜) : Prop :=
  ∀ n, φ (n + 1) =o[l] φ n

def Asymptotics.HasAsymptoticExpansion (l : Filter α) (φ : ℕ → α → 𝕜) (a : ℕ → E)
    (f : α → E) : Prop :=
  ∀ N, (fun x => f x - ∑ n ∈ range N, φ n x • a n) =O[l] φ N
```

  These are DLMF's asymptotic scale (2.1.19) and Poincaré expansion with respect to a scale
  (2.1.13, 2.1.20). They are not wrappers of a single bound: each carries the API of 1.1
  (uniqueness, linearity, congruence, rescaling and composition of scale, multiplication, inversion,
  integration and differentiation), and the other layers state their conclusions through
  `HasAsymptoticExpansion`. No other predicate is introduced. In particular:
  - an **asymptotic power series** `P : 𝕜⟦X⟧` in a small variable `w : α → 𝕜` with
    `w → 0` along `l` is
    `HasAsymptoticExpansion l (fun n x => w x ^ n) (fun n => PowerSeries.coeff n P) f`;
  - a **uniform** expansion (DLMF 2.1.18), whose coefficients `a s u` depend on a parameter `u`
    in a set `U`, is written out along the product filter `𝓟 U ×ˢ l`:
    `∀ N, (fun p => f p.1 p.2 − ∑ s ∈ range N, φ s p.2 • a s p.1) =O[𝓟 U ×ˢ l] fun p => φ N p.2`;
  - a **generalized** expansion `f ~ ∑ f_s; {ψ_s}` (DLMF 2.1.20–2.1.21) is written out:
    `∀ N, (fun x => f x − ∑ s ∈ range N, f_s x) =O[l] ψ N`.
- **Limits at infinity and sectors.** "`z → ∞` in `X ⊆ ℂ`" is `Bornology.cobounded ℂ ⊓ 𝓟 X`;
  "`x → +∞` in `ℝ`" is `atTop`; "`t → a+`" is `𝓝[>] a`. A closed sector `|ph z| ≤ θ` with
  `θ ≤ π` is `{z | |Complex.arg z| ≤ θ}`. Sectors that are not contained in a sheet of the slit
  plane are written in **logarithmic coordinates** `z = exp ζ`: the filter is
  `comap re atTop ⊓ 𝓟 {ζ | β₁ ≤ ζ.im ∧ ζ.im ≤ β₂}`, and powers are written `exp (c * ζ)`, never
  reduced to `Complex.arg`. Solutions of differential equations near an irregular singularity
  are functions of `ζ` on a half-plane `{ζ | log a < ζ.re}` (10.4), and the Laplace integrals
  along rotated rays are glued in the same coordinates (4.3).
- **Powers.** Series terms use the principal `Complex.cpow`; comparison functions use real
  `Real.rpow` of norms, or the complex scale `z ^ (−α s)` itself, which has the same norm up to a
  factor bounded in every sector of finite opening. Bounds near `0+` are
  `O(t ^ (Re α − 1))` along `𝓝[>] 0` with real powers.
- **Integrals.** Laplace integrals are `∫ t in Ioi 0, cexp (−(z * t)) • q t`, the shape of the
  `laplace` of Mathlib's Laplace-transform pull request (cited under
  [Exact supplier contracts](#from-mathlib)). They converge absolutely, as integrability of
  `t ↦ e^{−σt} q t` on `(0, ∞)` for some real `σ`. An oscillatory integral over an infinite range
  (3.2, Layer 6) is the improper integral `lim_{T→∞} ∫_a^T`, stated with
  `Tendsto (fun T => ∫ t in a..T, _) atTop`. Its hypothesis is DLMF's: an integral
  `∫ e^{ixt} r(t) dt` **converges at `∞` uniformly for all sufficiently large `x`** when
  `∀ ε > 0, ∃ c, ∀ x ≥ x₀, ∀ T′ ≥ T ≥ c, ‖∫_T^{T′} e^{ixt} r(t) dt‖ ≤ ε` for some `x₀`.
- **Mellin transforms** are Mathlib's `mellin f s = ∫ t in Ioi 0, t ^ (s − 1) • f t`. The
  analytically continued transforms of DLMF 2.5.26 and 2.5.28 are the explicit functions
  `mellinContAtZero` and `mellinContAtTop` of 8.3.
- **Variation.** DLMF's variational operator `𝒱_{a,b}(F) = ∫_a^b |F′|` (2.3.6) is written as that
  integral. Mathlib's `eVariationOn` is not used.
- **Bernoulli numbers and functions.** `Bₙ` is Mathlib's `bernoulli n` (with `B₁ = −½`),
  `Bₙ(x)` is `bernoulliFun n x`, and the periodic function `B̃ₙ(x)` of DLMF §24.2 is
  `bernoulliFun n (Int.fract x)`.
- **Differential equations** are not predicates. A solution is a function with explicit
  differentiability hypotheses and the equation written with `deriv` (complex domain) or
  `iteratedDeriv` (real domain).
- **Termwise-differentiated expansions.** "The expansion `q(t) ∼ ∑ c_s t^{α_s − 1}` is
  infinitely differentiable" means: for every `k` and `N`,
  `q^{(k)}(t) − ∑_{s<N} c_s (α_s − 1)(α_s − 2)⋯(α_s − k) t^{α_s − 1 − k} = O(t^{Re α_N − 1 − k})`
  as `t → 0+`, with the falling factorial `(descPochhammer ℂ k).eval (α_s − 1)`.

## Layer 1: scales and expansions

### 1.1 The notions and their API

Define `IsAsymptoticScale` and `HasAsymptoticExpansion` as pinned. Prove:
- congruence along `=ᶠ[l]` of the function, equality of coefficients, and congruence of the
  scale (`φ n =ᶠ[l] ψ n` for all `n` gives the same expansions with the same coefficients);
- rescaling the scale: if `φ n =ᶠ[l] κ n • ψ n` for constants `κ n`, an expansion with
  coefficients `a n` in `φ` is one with coefficients `κ n • a n` in `ψ`. Mutual `IsBigO`
  comparability of the scales does not preserve expansions, since it changes every partial
  sum; a general change of scale needs explicit transition coefficients;
- linearity (`add`, `neg`, `sub`, `const_smul`) and multiplication of `f` and of the scale by
  a common scalar function;
- composition with `Tendsto g l' l`;
- `isLittleO`: for an asymptotic scale, the remainder after `N + 1` terms is `o(φ N)`;
- `HasAsymptoticExpansion.unique`: for an asymptotic scale with every `φ n` frequently nonzero
  along `l`, the coefficients are unique.

**Checks.**

- `n ↦ x⁻ⁿ` is an asymptotic scale along `atTop` on `ℝ`, and not along `𝓝[>] 0`, where each
  ratio `x^{−n−1}/x^{−n} = x⁻¹` tends to `∞`.
- Along `atTop`, `e^{−x}` has the zero expansion in `x⁻ⁿ`, as `0` does: an expansion does not
  determine the function.
- With `φ n = x⁻ⁿ` and `ψ n = 2x⁻ⁿ` along `atTop`, `f = 1` has the coefficients `(1, 0, 0, …)` in
  `φ` and `(½, 0, 0, …)` in `ψ`, as the rescaling rule gives; the coefficients `(1, 0, 0, …)` do
  not expand `f` in `ψ`.

*Needs:* Mathlib `IsBigO`, `IsLittleO` and their algebra.

### 1.2 Order-symbol examples

DLMF 2.1.4–2.1.10, as checks: `tanh z ∼ z` as `z → 0` in `ℂ`; `e^{−x} = o(1)` as `x → +∞` in
`ℝ`, and also in the closed sector `|ph z| ≤ π/2 − δ`, while `e^{−z} = o(1)` fails along
`cobounded ℂ ⊓ 𝓟 {z | |arg z| < π/2}` (witness `z = 1 + it`); `sin(πx + x⁻¹) = O(x⁻¹)` as
`x → ±∞` in `ℤ`; `e^{ix} = O(1)` on `ℝ` (along `⊤`); the tail of a power series convergent
near `0` is `O(zⁿ)` (2.1.8); `e^z = 1 + z + O(z²)` (2.1.9).

*Needs:* 1.1; Mathlib `IsEquivalent`, `Complex.tanh` and
`HasFPowerSeriesAt.isBigO_sub_partialSum_pow`.

### 1.3 Poincaré expansions

At infinity in a set `X ⊆ ℂ`, the scale is `z ↦ (zⁿ)⁻¹` along `cobounded ℂ ⊓ 𝓟 X`; on `ℝ` at
`+∞` it is `x ↦ (xⁿ)⁻¹` along `atTop`; at a finite point `c` it is `z ↦ (z − c)ⁿ` along the
punctured filter `𝓝[X \ {c}] c` (2.1.16). Prove:
- these are asymptotic scales; uniqueness holds at
  infinity when `cobounded ℂ ⊓ 𝓟 X` is not `⊥` (that is, `X` is unbounded), and at `c` when
  `𝓝[X \ {c}] c` is not `⊥` (that is, `c` is an accumulation point of `X`). Both are instances
  of the frequent-nonvanishing hypothesis of `HasAsymptoticExpansion.unique`; nonbottomness of
  the unpunctured `𝓝[X] c` does not suffice (for `X = {c}` every `(z − c)ⁿ` with `n ≥ 1`
  vanishes on the filter);
- the characterization **2.1.15** (`hasAsymptoticExpansion_inv_pow_iff`): the expansion holds
  if and only if `zⁿ (f z − ∑_{s<n} a_s z^{−s}) → a_n` for every `n`;
- a series `∑ a_s z^{−s}` convergent for `|z| > R` is the expansion of its sum along
  `cobounded ℂ` (`hasAsymptoticExpansion_of_hasSum`);
- **2.1.17**: in `|ph z| ≤ π/2 − δ`, the functions `0`, `e^{−z}` and `e^{−√z}` (principal
  root) all have the zero expansion.

*Needs:* 1.1; Mathlib `HasSum` and `HasFPowerSeriesAt.isBigO_sub_partialSum_pow`.

### 1.4 Asymptotic power series

In a small variable `w → 0` (pinned form; the expansions at `∞` are the case `w = z⁻¹`), prove
closure under sums, products (coefficients of `P * Q`, `hasAsymptoticExpansion_pow_mul`),
reciprocals when `constantCoeff P ≠ 0` (coefficients of `P⁻¹`, `hasAsymptoticExpansion_pow_inv`),
composition and inversion. The last two involve two filters: `l` on `α` with small variable
`w : α → 𝕜`, `w → 0` along `l`, and `m` on `β` with small variable `σ : β → 𝕜`, and a map
`y : α → β` with `Tendsto y l m`.
- **Composition** (`hasAsymptoticExpansion_pow_subst`): if `H ∼ P` in `σ` along `m`,
  `constantCoeff Q = 0` and `σ ∘ y ∼ Q` in `w` along `l`, then `H ∘ y ∼ P.subst Q` in `w`
  along `l`.
- **Inversion** (`hasAsymptoticExpansion_pow_substInv`): if `σ → 0` along `m`, `H ∼ P` in `σ`
  along `m` with `constantCoeff P = 0` and `coeff 1 P ≠ 0`, and eventually along `l`
  `H (y x) = w x`, then `σ ∘ y ∼ P.substInvOfIsUnit _` in `w` along `l`. The hypothesis
  `Tendsto y l m` selects the branch of the inverse; the equation `H (y x) = w x` alone does not.

For a power series `P` with constant coefficient `exp ℓ` and `r ∈ ℂ`, define the formal power

```text
formalCpow ℓ r P = C(exp(r ℓ)) · (binomialSeries ℂ r).subst (C(exp(−ℓ)) · P − 1),
```

the power `P^r` whose constant term is `exp(r ℓ)`. Prove the rules for complex powers and
logarithms (DLMF §2.1(iii), "substitution, logarithms and powers"): if `f ∼ P` with
`constantCoeff P ∈ slitPlane` and `ℓ = Complex.log (constantCoeff P)`, then the principal powers
and logarithm satisfy `f ^ r ∼ formalCpow ℓ r P` and
`log f ∼ C ℓ + (logSeries).subst (C (exp (−ℓ)) * P − 1)`, where
`logSeries = PowerSeries.mk fun k => if k = 0 then 0 else (−1) ^ (k + 1) / k`.

**Checks.**

- `formalCpow ℓ 1 P = P`, `formalCpow ℓ (r + r′) P = formalCpow ℓ r P * formalCpow ℓ r′ P`,
  and `formalCpow ℓ n P = P ^ n` for natural `n`.
- For `P = 1 + X` (`ℓ = 0`), `formalCpow 0 r P = binomialSeries ℂ r`, with coefficients
  `Ring.choose r k`.
- `formalCpow (ℓ + 2πi) r P = exp(2πi r) · formalCpow ℓ r P`: the choice of `ℓ` is the choice of
  branch, and it matters unless `r` is an integer.

*Needs:* 1.1; Mathlib `PowerSeries.subst`, `PowerSeries.substInvOfIsUnit`,
`PowerSeries.binomialSeries` and `Complex.log`.

### 1.5 Integration and differentiation

DLMF §2.1(ii).
- **2.1.11–2.1.12**: for continuous `f` on `[x₀, ∞)` with `f(x) ∼ x^ν` (`ν ∈ ℂ`):
  `∫ₓ^∞ f ∼ −x^{ν+1}/(ν+1)` if `Re ν < −1`; and, for the primitive `F(x) = ∫_{x₀}^x f`,
  `F(x) → const` if `Re ν < −1`, `F ∼ log x` if `ν = −1`, `F ∼ x^{ν+1}/(ν+1)` if `Re ν > −1`.
- Termwise integration of a Poincaré expansion at `+∞` with `a₀ = a₁ = 0`:
  `∫ₓ^∞ f ∼ ∑_{s≥2} a_s x^{1−s}/(s − 1)`.
- **Ritt's theorem** (`isBigO_deriv_of_isBigO_sector`): if `f` is holomorphic on
  `{R < |z|, |ph z| < θ}` with `θ ≤ π` and `f = O(|z|^ν)` there, `ν` real, then
  `f′ = O(|z|^{ν−1})` in every closed subsector `|ph z| ≤ θ′ < θ`; the same with `o` in place of
  `O`. Consequently a Poincaré expansion of such an `f` may be differentiated termwise in closed
  subsectors.

*Needs:* 1.1, 1.3; Mathlib's Cauchy estimates (for Ritt's theorem) and interval integrals.

### 1.6 Borel–Ritt existence and non-uniqueness

For every `a : ℕ → ℂ` and every `θ ∈ (0, π)` there is `f`, holomorphic on `{1 < |z|, |ph z| < θ}`,
whose Poincaré expansion along `cobounded ℂ ⊓ 𝓟 {|ph z| ≤ θ}` is `∑ a_s z^{−s}`
(`exists_hasAsymptoticExpansion_sector`); and the same on the positive real axis. Two such
functions differ by a function with the zero expansion, and nonzero such functions exist (2.1.17).
Tau Ceti proves these statements for complex coefficients in
`TauCeti/Analysis/Asymptotics/BorelRitt.lean` (`Asymptotics.exists_hasAsymptoticExpansion_sector`,
for `θ ≤ π`).

**Borel–Ritt for coefficients in a complete normed space**
(`exists_hasAsymptoticExpansion_sector_of_complete`). Let `E` be a complete normed space over `ℂ`.
For every `a : ℕ → E` and every `θ ∈ (0, π)` there is `f : ℂ → E`, holomorphic on
`{1 < |z|, |ph z| < θ}`, whose Poincaré expansion along `cobounded ℂ ⊓ 𝓟 {|ph z| ≤ θ}` is
`∑ a_s z^{−s}`. Locator: Wasow, *Linear Turning Point Theory*, Theorem 3.1-1, p. 38, states the case
of coefficients holomorphic and bounded on a parameter region, in the variable `ε = 1/z` on a sector
of finite radius, with the expansion uniform on compact subregions; Wasow gives no proof at that
place. The statement for every complete normed space is an adaptation, with a complete route. Route:
Tau Ceti's construction with `‖a_s‖` in place of `|a_s|`,
`f(z) = a₀ + ∑_{s≥1} a_s z^{−s} (1 − exp(−b_s z^{1/4}))` with `b_s = ((1 + ‖a_s‖) 2^s)⁻¹` and the
principal fourth root. For `|z| ≥ 1` and `s ≥ 1` the `s`-th term has norm at most `2^{−s}`, because
`|1 − e^{−u}| ≤ |u|` for `Re u ≥ 0` and `Re z^{1/4} ≥ 0`, so the series converges absolutely and
locally uniformly in the complete space `E`, and its sum is holomorphic (Mathlib's
`TendstoLocallyUniformlyOn.differentiableOn` for Banach-valued maps). The cone bound
`Re z^{1/4} ≥ cos(π/4) |z|^{1/4}` makes each `exp(−b_s z^{1/4})` decay faster than every power of
`z⁻¹` along `cobounded ℂ`, and the remainder estimates of Tau Ceti's proof hold with norms in `E`.
The case `E = ℂ` is Tau Ceti's theorem. IrregularSingularitiesOfLinearSystems §2.3 applies the
statement with `E` a space of bounded holomorphic functions of a parameter, which gives an expansion
uniform in the parameter.

**Checks.**

- `E = ℂ`: the statement is the complex Borel–Ritt theorem above, Tau Ceti's
  `Asymptotics.exists_hasAsymptoticExpansion_sector` restricted to `0 < θ < π`.
- For `E` the space of bounded continuous functions on `[0, 1]` with the sup norm and
  `a_s(p) = s! p^s`, `‖a_s‖ = s!`, so the weights `b_s = ((1 + s!) 2^s)⁻¹` do not depend on `p`.
  Evaluation at `p` has norm `1`, so it turns `f` into a complex function with the expansion
  `∑ s! p^s z^{−s}` and the same remainder constants for every `p ∈ [0, 1]`: the uniformity in the
  parameter that IrregularSingularitiesOfLinearSystems §2.3 uses.
- For `|z| ≥ 1` and `s ≥ 1`, the bound `‖a_s‖ |z|^{−s} b_s |z^{1/4}| ≤ 2^{−s}` holds whatever the
  size of `a_s`: for `a_s = s!` in `E = ℂ` and `s = 10`, `z = 1` it is
  `10! / ((1 + 10!) 2^{10}) < 2^{−10}`.
- Completeness cannot be dropped. Let `E = ℂ[X]` with the norm `‖∑ c_k X^k‖ = ∑ |c_k|`, which is
  not complete, and `a_s = X^s`. If `f` were holomorphic on the sector `S` with this expansion, its
  `k`-th coefficient `f_k` (a continuous linear functional of `f`) would be holomorphic on `S` with
  the expansion `z^{−k}`, so `f_k ≠ 0`. The closed sets `{z ∈ S : f_k(z) = 0 for all k > d}` cover
  `S`, since each `f(z)` is a polynomial; by Baire one of them has interior, so some `f_{d+1}`
  vanishes on an open subset of the connected set `S` and hence on `S`, a contradiction.

*Needs:* 1.3; Mathlib `Complex.exp`, the principal `Complex.cpow` and
`TendstoLocallyUniformlyOn.differentiableOn`; Tau Ceti
`Asymptotics.exists_hasAsymptoticExpansion_sector`.

### Examples

- The order-symbol examples of 1.2 and the zero expansions of 2.1.17 in 1.3.
- `1/(z − 1) ∼ ∑_{s≥1} z^{−s}` along `cobounded ℂ`, by `hasAsymptoticExpansion_of_hasSum` with
  `R = 1`, `a₀ = 0` and `a_s = 1` for `s ≥ 1`.
- The checks of 1.1 and 1.4.

### Dependencies

Mathlib `IsBigO`, `IsLittleO`, `IsEquivalent`, `PowerSeries.subst`, `PowerSeries.substInvOfIsUnit`,
`PowerSeries.binomialSeries`, `Complex.log`, the Cauchy estimates for Ritt's theorem, and the
convergent-power-series bound `HasFPowerSeriesAt.isBigO_sub_partialSum_pow`.

## Layer 2: transcendental equations

### 2.1 Inversion of `f(x) ∼ x`

DLMF 2.2.1–2.2.2. If `f` is continuous and strictly increasing on `[a, ∞)` and `f(x) ∼ x` as
`x → +∞`, then for every `y > f(a)` the equation `f(x) = y` has a unique root `x(y) ∈ (a, ∞)`,
and `x(y) ∼ y` as `y → +∞`.

*Needs:* Mathlib's intermediate value theorem and `IsEquivalent`.

### 2.2 Successive resubstitution

Example 2.2.3–2.2.6, as a check: for `y > ½ + ½ log 2`, the root `t > 1/√2` of `t² − log t = y`
(the branch tending to `∞`; DLMF's `x = t² > ½`) satisfies
`t = y^{1/2}(1 + ¼ y^{−1} log y + o(y^{−1}))`.

*Needs:* 1.4, 2.1.

### 2.3 Lagrange's reversion

DLMF 2.2.7–2.2.8. Under the hypotheses of 2.1, if `f(x) − x ∼ f₀ + f₁x^{−1} + f₂x^{−2} + ⋯`,
then `y − x(y) ∼ F₀ + F₁y^{−1} + F₂y^{−2} + ⋯` (`hasAsymptoticExpansion_reversion`) with
`F_s = reversionCoeff f s`, where `F₀ = f₀` and, for `s ≥ 1`,

```text
s F_s = [X^{s+1}] (1 + f₀X + f₁X² + f₂X³ + ⋯)^s,
```

the coefficient of `x^{−1}` in the expansion of `f(x)^s`. The complex form needs no
monotonicity: for sets `S, S′ ⊆ ℂ`, if `f(x) − x` has the expansion along `cobounded ℂ ⊓ 𝓟 S`
and `x : ℂ → ℂ` satisfies, eventually along `cobounded ℂ ⊓ 𝓟 S′`, `x(y) ∈ S` and `f(x(y)) = y`,
with `x(y) ∼ y`, then `y − x(y)` has the expansion `∑ F_s y^{−s}` along `cobounded ℂ ⊓ 𝓟 S′`.

**Checks.**

- `reversionCoeff f 0 = f₀`, `reversionCoeff f 1 = f₁` and `reversionCoeff f 2 = f₂ + f₀f₁`.
- For `f(x) = x + f₀ + f₁/x`, direct resubstitution gives
  `x = y − f₀ − f₁/y − f₀f₁/y² + O(y^{−3})`, agreeing with `F₀`, `F₁`, `F₂`.
- For `f(x) = x + f₀`, every `F_s` with `s ≥ 1` vanishes and `x(y) = y − f₀` exactly.

*Needs:* 1.3, 1.4, 2.1.

### Examples

The resubstitution example 2.2 and the checks of 2.3.

### Dependencies

1.4 (inversion of asymptotic power series in `w = x⁻¹`); Mathlib's intermediate value theorem.

## Layer 3: Laplace and Fourier integrals of a real variable

### 3.1 Integration by parts

DLMF 2.3.1–2.3.3. If `t ↦ e^{−σt} q(t)` is integrable on `(0, ∞)` and `q` is `C^∞` on `[0, ε)`,
then `∫₀^∞ e^{−xt} q(t) dt ∼ ∑ q^{(s)}(0) x^{−s−1}` as `x → +∞`. If `q` is `C^∞` on `[0, ∞)` and
every `σ_n = sup_{t>0} t^{−1} log |q^{(n)}(t)/q^{(n)}(0)|` is finite (with `q^{(n)}(0) ≠ 0`), the
`n`th remainder is at most `|q^{(n)}(0)| / (xⁿ (x − σ_n))` for `x > max(0, σ_n)`.

*Needs:* 1.3; Mathlib dominated convergence and integration by parts on intervals.

### 3.2 Fourier integrals at the endpoints

DLMF 2.3.4–2.3.6. For `q` `C^∞` on `[a, b]`, `a < b` finite, `∫_a^b e^{ixt} q(t) dt` has the
endpoint expansion 2.3.4 as `x → +∞`. For `b = ∞`, let `q` be `C^∞` on `[a, ∞)` such that each
`∫ e^{ixt} q^{(s)}(t) dt` converges at `∞` uniformly for all sufficiently large `x` (see
[Conventions](#conventions)); then the improper integral exists for large `x` and has the
expansion 2.3.5. In both cases the `n`th remainder is bounded by `x^{−n} ∫_a^b |q^{(n)}|`.

**Check.** If `q^{(s)}(t) → 0` as `t → ∞` and `q^{(s+1)}` is integrable on `[a, ∞)` for every
`s`, the uniform convergence holds for `x ≥ 1`, by one integration by parts:
`|∫_T^{T′} e^{ixt} q^{(s)}| ≤ x⁻¹ (|q^{(s)}(T)| + |q^{(s)}(T′)| + ∫_T^∞ |q^{(s+1)}|)`. The converse
fails: `q(t) = sin t/t` meets the hypothesis for `x ≥ 2`, while `q′` is not integrable on `[1, ∞)`.

*Needs:* 1.3; Mathlib integration by parts on intervals.

### 3.3 Watson's lemma on the real line

DLMF 2.3.7–2.3.8, with a general exponent sequence. Let `α : ℕ → ℂ` have `Re α₀ > 0` and strictly
increasing real parts, `c : ℕ → ℂ`, and `q : ℝ → ℂ` with `t ↦ e^{−σt} q(t)` integrable on
`(0, ∞)` and, for every `N`, `q(t) − ∑_{s<N} c_s t^{α_s − 1} = O(t^{Re α_N − 1})` as `t → 0+`.
Then, as `x → +∞`, `∫₀^∞ e^{−xt} q(t) dt ∼ ∑ Γ(α_s) c_s x^{−α_s}`. DLMF's case is
`α_s = (s + λ)/μ`; the general sequence covers the extension of Bleistein and Handelsman (1975,
§4.1). Also prove that, given the bound at `N = 1`, the integrability hypothesis is equivalent to
`q` locally integrable on `(0, ∞)` together with `e^{−σt} q(t)` integrable on `(1, ∞)`: the bound
gives `q(t) = O(t^{Re α₀ − 1})` at `0+`, which is integrable since `Re α₀ > 0`. Either form may be
used as the hypothesis.

*Needs:* 1.1; Mathlib `Complex.integral_cpow_mul_exp_neg_mul_Ioi` and dominated convergence.

### 3.4 The logarithmic variant

DLMF 2.3.9. Under the hypotheses of 3.3, `∫₀^∞ e^{−xt} q(t) log t dt` has the generalized
expansion with terms `(Γ′(α_s) − Γ(α_s) log x) c_s x^{−α_s}` with respect to the scale
`x^{−Re α_s} log x`.

*Needs:* 3.3; Mathlib `Complex.Gamma` and differentiation under the integral sign.

### 3.5 General kernels

DLMF 2.3.10–2.3.12. Let `f` and `q` be locally integrable on `(0, ∞)`, with
`|f(t)| ≤ A e^{−a t^κ}` on `(0, ∞)`, `q(t) = O(e^{b t^κ})` as `t → +∞` (`A, a, b, κ > 0`), and
`q` with the expansion of 3.3. Then `∫₀^∞ f(xt) q(t) dt ∼ ∑ 𝓜f(α_s) c_s x^{−α_s}` as `x → +∞`,
with `𝓜f = mellin f`.

*Needs:* 3.3; Mathlib `mellin`.

### Examples

- DLMF 2.11.1–2.11.3, for 3.2: for integers `m → ∞`,
  `∫₀^π cos(mt)/(t² + 1) dt ∼ (−1)^m ∑_{s≥1} q_s(π) m^{−2s}`, with
  `q_s = (−1)^{s+1} d^{2s−1}/dt^{2s−1} (t² + 1)⁻¹`, whose first three are given by 2.11.3.
- For 3.3 with `q(t) = (1 + t)⁻¹` (`α_s = s + 1`, `c_s = (−1)^s`):
  `∫₀^∞ e^{−xt}/(1 + t) dt ∼ ∑ (−1)^s s! x^{−s−1}`.
- For 3.3 with `q(t) = t^{α−1}`, `Re α > 0`: the expansion has the single term `Γ(α) x^{−α}`,
  which is the exact value.

### Dependencies

Mathlib `Real.Gamma`, `Complex.Gamma`, `mellin`, `Real.integral_rpow_mul_exp_neg_mul_Ioi`,
`Complex.integral_cpow_mul_exp_neg_mul_Ioi`, dominated convergence and integration by parts on
intervals; 1.1 and 1.3.

## Layer 4: Laplace transforms of a complex variable

### 4.1 The complex Gamma integral

For `Re s > 0` and `Re z > 0`, `∫₀^∞ t^{s−1} e^{−zt} dt = Γ(s) z^{−s}` with the principal power
(`integral_cpow_mul_exp_neg_mul_Ioi_of_re_pos`), by analytic continuation in `z` from Mathlib's
real case `Complex.integral_cpow_mul_exp_neg_mul_Ioi`.

*Needs:* Mathlib `Complex.integral_cpow_mul_exp_neg_mul_Ioi` and the identity theorem.

### 4.1a Holomorphy of the Laplace integral and its derivatives

Widder (1941), Chapter II; for piecewise continuous `q` of exponential growth, DLMF 1.14.18–1.14.19
(analyticity) and 1.14.23 (derivatives).
Let `c ∈ ℝ` and let `q : ℝ → ℂ` be such that `t ↦ e^{−σt} q(t)` is integrable on `(0, ∞)` for
every real `σ > c`, so that `Q(z) = ∫₀^∞ e^{−zt} q(t) dt` converges absolutely on `Re z > c`. No
differentiability or continuity of `q` is assumed. Prove:
- `Q` is holomorphic on `Re z > c`;
- for every `k ∈ ℕ` and every `z` with `Re z > c`, the function `t ↦ t^k e^{−zt} q(t)` is
  integrable on `(0, ∞)` and `Q^{(k)}(z) = (−1)^k ∫₀^∞ t^k e^{−zt} q(t) dt`.

Moreover, if `q` is real-valued, then `Q(z̄) = conj Q(z)` for `Re z > c`, by conjugation under the
integral.

Tau Ceti proves 4.1a in `TauCeti/Analysis/LaplaceTransform/Basic.lean`, the holomorphy and the
derivatives for kernels with values in any complex normed space. The hypothesis at `σ = Re z` and
`TauCeti.HasLaplace.integrableOn_of_re_le` give `TauCeti.HasLaplace q z (Q z)` for every `z` with
`Re z > c`. From this, `TauCeti.differentiableOn_of_hasLaplace_re_gt` gives the holomorphy,
`TauCeti.hasLaplace_neg_pow_smul_iteratedDeriv` the integrability of `(−t)^k e^{−zt} q(t)` with
integral `Q^{(k)}(z)`, and `TauCeti.integral_laplace_conj` the conjugation. Mathlib has the case
`q ≥ 0`: it is the holomorphy of `ProbabilityTheory.complexMGF X μ`, with its derivatives, for
`X t = −t` and `μ` the measure of density `q` on `(0, ∞)`.

*In Tau Ceti:* `TauCeti.HasLaplace.integrableOn_of_re_le`, `TauCeti.differentiableOn_of_hasLaplace_re_gt`, `TauCeti.hasLaplace_neg_pow_smul_iteratedDeriv`, `TauCeti.integral_laplace_conj`.

**Checks.**

- `q = 1`, `c = 0`: `Q(z) = 1/z` on `Re z > 0`, `Q^{(k)}(z) = (−1)^k k! z^{−k−1}`, and
  `∫₀^∞ t^k e^{−zt} dt = k! z^{−k−1}`, as the formula says. Without the sign `(−1)^k` it would
  fail for every odd `k`.
- `q(t) = e^{it}`, `c = 0`: `Q(z) = 1/(z − i)`, and `Q(z̄) = 1/(z̄ − i)` differs from
  `conj Q(z) = 1/(z̄ + i)`: the symmetry needs `q` real-valued.

### 4.2 Watson's lemma in a sector

DLMF 2.4.1. Under the hypotheses of 3.3, for every `δ ∈ (0, π/2)`,
`∫₀^∞ e^{−zt} q(t) dt ∼ ∑ Γ(α_s) c_s z^{−α_s}` as `z → ∞` in `|ph z| ≤ π/2 − δ`, with the scale
`z ^ (−α_s)` (`hasAsymptoticExpansion_laplace_sector`). The Laplace integral converges absolutely
for `Re z > σ`, which holds eventually along the sector filter. The real case 3.3 is its
restriction to the positive axis.

*Needs:* 3.3, 4.1.

### 4.3 Rotation of the path

DLMF §2.4(i), second paragraph. Let `−π < α₁ < 0 < α₂ < π`, let `q` be holomorphic in
`α₁ < ph t < α₂`, and suppose that in every closed subsector `α₁ + δ ≤ ph t ≤ α₂ − δ` the
expansion of 3.3 holds as `t → 0` and `q(t) = O(e^{σ|t|})` as `t → ∞`, with one `σ ≥ 0`. For
`θ ∈ (α₁, α₂)` let `I_θ(z) = e^{iθ} ∫₀^∞ exp(−z e^{iθ} r) q(r e^{iθ}) dr`.

The continuation is carried out in logarithmic coordinates `z = e^ζ`, not in `z`: two rays `θ`,
`θ′` with `|θ − θ′| > π` both converge at points of the negative axis, with different values
(for `q(t) = t^{−1/2}` and `θ = ±3π/4`, at `z = −R` the values are `±i√(π/R)`); they represent
different continuations around `0`. So let

```text
J_θ(ζ) = rayLaplace q θ ζ = e^{iθ} ∫₀^∞ exp(−e^{ζ+iθ} r) q(r e^{iθ}) dr
```

on the strip `S_θ = rayLaplaceDomain σ θ = {ζ | |Im ζ + θ| < π/2, Re e^{ζ+iθ} > σ}`, so that
`J_θ(ζ) = I_θ(e^ζ)`. Prove:
- each `J_θ` is holomorphic on `S_θ`, and `J₀(ζ)` is the Laplace integral at `z = e^ζ`;
- **gluing**: for all `θ, θ′ ∈ (α₁, α₂)`, `J_θ = J_θ′` on `S_θ ∩ S_θ′` (by Cauchy's theorem on
  the sector between the rays; with the holomorphy, `rayLaplace_differentiableOn_and_eqOn`), so
  the `J_θ` define one holomorphic function on `⋃_θ S_θ`, which contains, for every closed
  substrip of `−α₂ − π/2 < Im ζ < −α₁ + π/2`, its part with `Re ζ` sufficiently large;
- for every `δ > 0`, along `Re ζ → ∞` with `|Im ζ + θ| ≤ π/2 − δ`:
  `J_θ(ζ) ∼ ∑ Γ(α_s) c_s exp(−α_s ζ)` (`hasAsymptoticExpansion_rayLaplace`).

Together these give the expansion of the continued Laplace transform, as a function of `ζ`, in
every closed substrip of `−α₂ − π/2 < Im ζ < −α₁ + π/2`, including strips that cross
`Im ζ = ±π`. Its restriction to a strip of width less than `2π` is a function of `z` on the
corresponding sector.

**Checks.**

- `rayLaplace q 0 ζ = ∫ t in Ioi 0, cexp (−(exp ζ * t)) * q t`, the Laplace integral at
  `z = exp ζ`.
- For `q(t) = t^{α−1}` with `Re α > 0`, `rayLaplace q θ ζ = Γ(α) e^{−αζ}` on `S_θ` for every
  `θ ∈ (−π, π)`: the value does not depend on `θ`, and the expansion has a single term.
- For `q(t) = t^{−1/2}` the strips `S_{3π/4}` and `S_{−3π/4}` both meet `Im ζ = ±π`, but at
  different points of the `ζ`-plane (`Im ζ = −π` and `Im ζ = π`), and the values `±i√(π/R)` above
  are those of `J_{±3π/4}` at `ζ = log R ∓ iπ`.

*Needs:* 4.2; Mathlib's Cauchy theorem on rectangles and the identity theorem.

### 4.4 Inverse Laplace transforms

DLMF 2.4.2–2.4.5.
- **2.4.2–2.4.3**: if `q` is differentiable on `(0, ∞)` and `e^{−ct} q(t)` is integrable, then
  `Q(z) = ∫₀^∞ e^{−zt} q(t) dt` is continuous on `Re z ≥ c` and holomorphic on `Re z > c`, and
  for every `t > 0` and `σ ≥ c`,
  `q(t) = lim_{η→∞} (2πi)⁻¹ ∫_{σ−iη}^{σ+iη} e^{tz} Q(z) dz`. The holomorphy is that of 4.1a,
  which needs no differentiability of `q`.
- **2.4.4–2.4.5** (`exists_inverseLaplace_hasExpansion`): if `c > 0` and `Q` is holomorphic on a
  neighbourhood of `Re z ≥ c` with `Q(z) ∼ ∑ Γ(α_s) c_s z^{−α_s}` and
  `Q′(z) ∼ −∑ α_s Γ(α_s) c_s z^{−α_s−1}` as `z → ∞` in `Re z ≥ c` (`α` as in 3.3), then the
  improper integral `q(t) = lim_{η→∞} (2πi)⁻¹ ∫_{σ−iη}^{σ+iη} e^{tz} Q(z) dz` exists for `t > 0`,
  is independent of `σ ∈ [c, ∞)`, and `q(t) − ∑_{s<N} c_s t^{α_s−1} = O(t^{Re α_N − 1})` as
  `t → 0+`.

*Needs:* 3.3, 4.1, 4.1a; Mathlib's Riemann–Lebesgue lemma
`tendsto_integral_exp_inner_smul_cocompact` and the unbounded-rectangle Cauchy theorems.

### 4.4a Uniqueness, convolution and inversion at jumps

DLMF 1.14.28, 1.14.30–1.14.31 and the uniqueness statement of §1.14(iii), which are for piecewise
continuous functions of exponential growth (the uniqueness for continuous ones); Lerch's theorem,
the rule for integrals and the inversion at jumps are taken from Arendt–Batty–Hieber–Neubrander and
Cohen. Throughout, `f, g : ℝ → ℂ` and `σ ∈ ℝ`, with `t ↦ e^{−σt} f(t)` and
`t ↦ e^{−σt} g(t)` integrable on `(0, ∞)`, and `F(z) = ∫₀^∞ e^{−zt} f(t) dt`,
`G(z) = ∫₀^∞ e^{−zt} g(t) dt`, which converge absolutely for `Re z ≥ σ`. Only the values of `f`
and `g` on `(0, ∞)` enter.

- **Lerch's uniqueness theorem** (`ae_eq_of_integral_exp_mul_eq`): if `b > 0` and
  `F(σ + nb) = G(σ + nb)` for every `n ∈ ℕ`, then `f = g` almost everywhere on `(0, ∞)`
  (Arendt–Batty–Hieber–Neubrander, Proposition 1.7.2 and Theorem 1.7.3, p. 40, for a progression
  starting to the right of the abscissa of convergence; with absolute convergence at `σ` the
  progression may start at `σ`, by the route below).
- **The convolution theorem**: for `Re z ≥ σ`, the Laplace
  convolution `(f ∗ g)(t) = ∫₀ᵗ f(u) g(t − u) du` has an absolutely convergent Laplace integral at
  `z`, equal to `F(z) G(z)` (DLMF 1.14.30–1.14.31, for piecewise continuous `f`, `g` of exponential
  growth; Arendt–Batty–Hieber–Neubrander, Proposition 1.6.4, p. 37). In Mathlib's vocabulary
  `f ∗ g` is the convolution `MeasureTheory.convolution` of the zero extensions `1_{(0,∞)} f` and
  `1_{(0,∞)} g` with the multiplication of `ℂ`; for `t > 0` it is `∫₀ᵗ f(u) g(t − u) du`, and it
  vanishes for `t ≤ 0`. It has no Lean name: it is two Mathlib lemmas composed (route below).
- **Uniqueness on half-planes and for continuous functions**: if `F(s) = G(s)` for all real
  `s > σ′`, for some `σ′ ≥ σ` (in particular if `F = G` on the half-plane `Re z > σ′`), then
  `f = g` almost everywhere on `(0, ∞)`; if moreover `f` and `g` are continuous on `(0, ∞)`, then
  `f = g` there (DLMF §1.14(iii), Uniqueness; Cohen, Theorem 2.1, p. 23). Route: Lerch's theorem
  with `σ` replaced by `σ′ + 1` and `b = 1`, then `MeasureTheory.Measure.eqOn_open_of_ae_eq`.
- **Integration** (Arendt–Batty–Hieber–Neubrander, Corollary 1.6.5, p. 38): for
  `Re z ≥ σ` with `Re z > 0`, the Laplace integral of `t ↦ ∫₀ᵗ f(u) du` converges absolutely at
  `z` and equals `F(z)/z`. Route: `∫₀ᵗ f = f ∗ 1`; apply the convolution theorem with `σ` replaced
  by `Re z`, and use `∫₀^∞ e^{−zt} dt = 1/z`.
- **Derivatives with jumps** (DLMF 1.14.28): let `0 = t₀ < t₁ < ⋯ < t_m` and
  `t_{m+1} = ∞`, let `f′ : ℝ → ℂ` be a function (no differentiability of `f` is assumed) with
  `t ↦ e^{−σt} f′(t)` integrable on `(0, ∞)`, and suppose that on each `(t_{k−1}, t_k)` the
  function `f` agrees with a function `f_k` satisfying
  `f_k(t) = f_k(t_{k−1}) + ∫_{t_{k−1}}^t f′(u) du` for every finite `t ∈ [t_{k−1}, t_k]`. The
  one-sided limits are `f(0+) = f₁(0)`, `f(t_k−) = f_k(t_k)` and `f(t_k+) = f_{k+1}(t_k)`. Then
  for every `z` with `Re z ≥ σ`,
  `∫₀^∞ e^{−zt} f′(t) dt = z F(z) − f(0+) − ∑_{k=1}^{m} e^{−z t_k} (f(t_k+) − f(t_k−))`.
  Route: fix `λ > max(0, −Re z)` and put `e_k(t) = 1_{[t_k,∞)}(t) e^{−λ(t−t_k)}`, with Laplace
  integral `e^{−z t_k}/(z + λ)` at `z`. Then `f − ∑_k (f(t_k+) − f(t_k−)) e_k`, redefined on the
  null set `{t₀, …, t_m}`, is a primitive of `f′ + λ ∑_k (f(t_k+) − f(t_k−)) e_k` on `[0, ∞)`
  with value `f(0+)` at `0`; apply the rule for derivatives of
  [ArithmeticDirichletSeriesPartII §0.1a][ads2-01a], Tau Ceti's
  `TauCeti.hasLaplace_deriv_of_primitive`, to it, and the terms in `λ` cancel. The case `m = 0` is
  that rule (DLMF 1.14.27), consumed and not restated.
- **Inversion at jumps**: suppose further that `f` is locally piecewise `C¹` on
  `[0, ∞)`: for every `T > 0` there are `0 = t₀ < t₁ < ⋯ < t_m = T` such that on each
  `(t_{k−1}, t_k)` the function `f` agrees with a function that is `C¹` on `[t_{k−1}, t_k]`. Then
  for every `c ≥ σ` the limit `lim_{η→∞} (2πi)⁻¹ ∫_{c−iη}^{c+iη} e^{tz} F(z) dz` is
  `(f(t+) + f(t−))/2` at every `t > 0` (Cohen, (2.14), p. 28), `f(0+)/2` at `t = 0`, and `0` at
  every `t < 0`. Route: the zero extension `1_{(0,∞)} f` has two-sided Laplace integral `F` on the
  line `Re z = c`, and it is of bounded variation on `[t − δ, t + δ]` for small `δ > 0` (piecewise
  `C¹` there; `0` to the left of `0`); apply the pointwise inversion at points of bounded
  variation of [AnalyticNumberTheoryPartIII §7.3][ant3-73], whose limit is the mean of the
  one-sided limits. In the same way, the inversion of 4.4 at points where `q` is differentiable
  is the one-sided case of the Dini-point form of §7.3, Tau Ceti's
  `TauCeti.tendsto_truncated_laplaceInv_of_dini`: differentiability at `t` bounds the Dini
  quotient.

*Proof route for Lerch's theorem.* Put `h = f − g`, so that `∫₀^∞ e^{−(σ+nb)t} h(t) dt = 0` for
every `n`. The kernel is real, so the same holds for `u = Re h` and `v = Im h`. Write
`u = u⁺ − u⁻`. On `(0, ∞)` with Lebesgue measure let `ν±` have the `ℝ≥0∞`-valued densities
`ENNReal.ofReal (e^{−σt} u±(t))`; they are finite. Let `μ±` be their images under the map
`t ↦ (bt : ℝ≥0)` from the subtype `(0, ∞)`, a measurable embedding. Then
`∫ e^{−nx} dμ⁺(x) = ∫ e^{−nx} dμ⁻(x)` for every `n ∈ ℕ`, so `μ⁺ = μ⁻` by Tau Ceti's
`TauCeti.Measure.ext_of_forall_integral_exp_neg_natCast_mul_eq`. Hence `ν⁺ = ν⁻`
(`MeasurableEmbedding.map_injective`), and `MeasureTheory.withDensity_eq_iff_of_sigmaFinite` gives
`u⁺ = u⁻`, that is `u = 0`, almost everywhere on `(0, ∞)`; likewise `v = 0`.

*Proof route for the convolution theorem.* For `0 < u < t`, `e^{−zt} = e^{−zu} e^{−z(t−u)}`, so
`e^{−zt} (f ∗ g)(t)` is the convolution of `t ↦ 1_{(0,∞)}(t) e^{−zt} f(t)` and
`t ↦ 1_{(0,∞)}(t) e^{−zt} g(t)`, which are integrable on `ℝ` because `|e^{−zt}| ≤ e^{−σt}` for
`t > 0`. Their convolution is integrable (`MeasureTheory.Integrable.integrable_convolution`), with
integral the product of the two integrals (`MeasureTheory.integral_convolution`); it vanishes for
`t ≤ 0`, so its integral over `ℝ` is the Laplace integral over `(0, ∞)`.

**Checks.**

- Equality at finitely many points does not suffice: `f(t) = (1 − 3t) e^{−t}` has
  `F(s) = (s − 2)/(s + 1)²`, so `F(2) = 0` (the transform of `g = 0`), while `F(1) = −1/4`.
- The conclusion holds only almost everywhere: the indicator `f` of `{1}` and `g = 0` have
  `F = G = 0`, and `f(1) ≠ g(1)`.
- The integrability hypothesis is what excludes junk values: for `f(t) = e^{t²}` the integrand
  `e^{−st} f(t)` is not integrable on `(0, ∞)` for any real `s`, so every Bochner integral
  `∫₀^∞ e^{−st} f(t) dt` is `0`, the value for `g = 0`, while `f ≠ 0`.
- `f = 1`, `g(t) = t`: `f ∗ g = t²/2`, with transform `z⁻³ = z⁻¹ · z⁻²`; at `z = 1.5 + 0.8i` both
  sides are `0.0205074504… − 0.2025058944…i`.
- `f(t) = e^{t/2}`, `g = cos`, `σ = 1`: `(f ∗ g)(t) = (2e^{t/2} − 2 cos t + 4 sin t)/5`; at
  `z = 1.5 + 0.8i` its transform and `F(z) G(z) = (z − 1/2)⁻¹ z (z² + 1)⁻¹` are both
  `0.2243353022… − 0.2997345457…i`.
- The zero extensions matter: for `f = g = e^{−|t|}` the convolution on `ℝ` without them is
  `(1 + |t|) e^{−|t|}`, whose Laplace integral at `z = 1` is `3/4`, while `F(1) G(1) = 1/4` is that
  of the Laplace convolution `t e^{−t}`.
- Derivatives with a jump: `f = 1 + t` on `[0, 1)` and `f = 0` on `[1, ∞)` has `f′ = 1_{(0,1)}`,
  `f(0+) = 1` and the jump `f(1+) − f(1−) = −2`; at `z = 1.5 + 0.8i` both sides of the rule are
  `0.4826528041… − 0.1507056426…i`, and without the jump term the right side would be
  `0.1717402449… + 0.1694219162…i`.
- The rule with jumps needs no `Re z > 0`: `f = e^{−2t}(1 + t)` on `[0, 1)` and `f = 0` on
  `[1, ∞)` has `σ = −1` admissible, and at `z = 0` both sides are `−0.7293294335…`.
- Inversion at a jump: for `f = 1_{[0,1)}`, `F(z) = (1 − e^{−z})/z`, the limit at `t = 1` is
  `1/2`; a formula with limit `f(1) = 0` fails.
- Inversion at `t = 0`: for the same `f` the limit at `t = 0` is `f(0+)/2 = 1/2`, not `f(0+) = 1`.

*Needs:* Tau Ceti's `TauCeti.Measure.ext_of_forall_integral_exp_neg_natCast_mul_eq`,
`TauCeti.hasLaplace_deriv_of_primitive` and `TauCeti.tendsto_truncated_laplaceInv_of_dini`;
Mathlib's `MeasureTheory.convolution`, `MeasureTheory.Integrable.integrable_convolution`,
`MeasureTheory.integral_convolution`, `MeasureTheory.withDensity_eq_iff_of_sigmaFinite`,
`MeasurableEmbedding.map_injective` and `MeasureTheory.Measure.eqOn_open_of_ae_eq`;
ArithmeticDirichletSeriesPartII §0.1a and AnalyticNumberTheoryPartIII §7.3 (for the prose
targets).

[ads2-01a]: ../ArithmeticDirichletSeriesPartII/README.md#01a-the-transform-of-a-derivative
[ant3-73]: ../AnalyticNumberTheoryPartIII/README.md#73-principal-value-inversion-on-vertical-lines

### 4.5 Haar's method

DLMF 2.4.6–2.4.9. If `Q` and a comparison function `F` with inverse transform `f` (both given by
4.4's improper integrals on `Re z = c`) satisfy `τ ↦ Q(c + iτ) − F(c + iτ)` integrable on `ℝ`,
then `q(t) = f(t) + o(e^{ct})` as `t → +∞`; if also `Q^{(j)} − F^{(j)}` is integrable on the line
for `j ≤ m`, then `q(t) = f(t) + o(t^{−m} e^{ct})`.

*Needs:* 4.4; Mathlib's Riemann–Lebesgue lemma `tendsto_integral_exp_inner_smul_cocompact`.

### Examples

- 4.1 at `s = 1`, `z = 1 + i`: `∫₀^∞ e^{−(1+i)t} dt = (1 + i)⁻¹`.
- 4.2 with `q(t) = t^{−1/2}`: `∫₀^∞ e^{−zt} t^{−1/2} dt = √π z^{−1/2}` exactly, in every sector
  `|ph z| ≤ π/2 − δ`.
- 4.4 with `Q(z) = z^{−α}`, `Re α > 0`, `c = 1`: the inverse transform is
  `q(t) = t^{α−1}/Γ(α)`, and the expansion of 2.4.5 has the single term with `c₀ = 1/Γ(α)`.

### Dependencies

Layers 1 and 3; Mathlib `Complex.Gamma`, the identity theorem, the Riemann–Lebesgue lemma
`tendsto_integral_exp_inner_smul_cocompact`, and the unbounded-rectangle Cauchy theorems; Tau
Ceti's `TauCeti/Analysis/LaplaceTransform/Basic.lean` (which proves 4.1a, used by 4.4).

For 4.4a: Tau Ceti's `TauCeti/Probability/Moments/LaplaceDeterminacy/Basic.lean`, Mathlib's
convolution and density lemmas, ArithmeticDirichletSeriesPartII §0.1a and
AnalyticNumberTheoryPartIII §7.3.

## Layer 5: Laplace's method and saddle points

### 5.1 The coefficients

For `μ > 0`, `λ ∈ ℂ`, power series `P`, `Q` and a logarithm `ℓ` of `constantCoeff P`, define the
**Laplace coefficients**, with the formal power `formalCpow` of 1.4,

```text
b_s = laplaceCoeff μ λ ℓ P Q s = μ⁻¹ · [X^s] ( Q · formalCpow ℓ (−(λ+s)/μ) P ).
```

With `P = ∑ p_s X^s`, `Q = ∑ q_s X^s` these are the `b_s` of DLMF 2.3.15–2.3.17.

**Checks.**

- 2.3.17 for `b₀`, `b₁`, `b₂`: for instance `b₀ = q₀ p₀^{−λ/μ}/μ` and
  `b₁ = p₀^{−(λ+1)/μ} (q₁/μ − (λ+1) p₁ q₀/(μ² p₀))`.
- For `P = 1` (`ℓ = 0`) and `Q = 1`, `b₀ = μ⁻¹` and `b_s = 0` for `s ≥ 1`.

*Needs:* 1.4.

### 5.2 Laplace's method on the real line

DLMF 2.3.13–2.3.16. Let `μ > 0`, `Re λ > 0` and let `p : ℝ → ℝ`, `q : ℝ → ℂ` satisfy, as
`t → a+` and for every `N`:
- `p(t) − p(a) − ∑_{s<N} p_s (t−a)^{s+μ} = O((t−a)^{N+μ})`, with `p₀ > 0`, and the
  differentiated expansion for `p′`;
- `q(t) − ∑_{s<N} q_s (t−a)^{s+λ−1} = O((t−a)^{N+Re λ−1})`;
- `p′` and `q` continuous on some `(a, a + ε)`; `p` measurable;
- for every `c > a` there is `η > 0` with `p(t) ≥ p(a) + η` for `t ≥ c`;
- `t ↦ e^{−x₀p(t)} q(t)` integrable on `(a, ∞)` for some `x₀`.

Then, as `x → +∞`, `e^{x p(a)} ∫_a^∞ e^{−x p(t)} q(t) dt ∼ ∑ Γ((s+λ)/μ) b_s x^{−(s+λ)/μ}` with
the `b_s` of 5.1 for `ℓ = log p₀` (`hasAsymptoticExpansion_laplace_method`). A finite upper limit
`b` is the case `q = 0` on `[b, ∞)`. Also prove **2.3.16**: with `T` the inverse of `p` on
`[a, a + ε)`, the function `v ↦ q(T(p(a) + v)) / p′(T(p(a) + v))` has the expansion
`∑ b_s v^{(s+λ−μ)/μ}` as `v → 0+`.

*Needs:* 1.4, 3.3, 5.1.

### 5.3 The residue form

DLMF 2.3.18. If `P`, `Q` are the Taylor series at `a` of functions `P̂`, `Q̂` holomorphic at `a`,
with `P̂(a) = exp ℓ`, let `L` be the holomorphic logarithm of `P̂` near `a` with `L(a) = ℓ`. Then
`b_s` is `μ⁻¹` times the `TauCeti.Contour.residue` at `a` of
`t ↦ (t − a)^{−s−1} Q̂(t) exp(−(λ+s) L(t)/μ)`. This is DLMF's
`μ⁻¹ res[q(t)/(p(t) − p(a))^{(λ+s)/μ}]` with the branch made explicit.

*Needs:* 5.1; ContourIntegration `TauCeti.Contour.residue`.

### 5.4 Laplace's method on a contour

DLMF 2.4.10–2.4.13. The path is a `C¹` map `γ : [0, ∞) → ℂ` with `γ(τ) = a + τ e^{iω}` on an
initial segment `[0, τ₀]`; the integral is `I(z) = ∫₀^∞ e^{−z p(γ τ)} q(γ τ) γ′(τ) dτ`. On that
segment the powers are `(t − a)^c = τ^c e^{icω}`. Assume `p` and `q` holomorphic on an open set
containing `γ((0, ∞))`; the expansions 2.4.11 along the initial segment with `Re λ > 0`, `μ > 0`,
`p₀ ≠ 0`, the first differentiable; and conditions (b), (c) of DLMF §2.4(iii) for `z` in the
closed sector `θ₁ ≤ ph z ≤ θ₂`, `θ₂ − θ₁ < π`, written in logarithmic coordinates. Then
`e^{z p(a)} I(z) ∼ ∑ Γ((s+λ)/μ) b_s z^{−(s+λ)/μ}` in that sector, with `ℓ = log |p₀| + i ω₀` for
the branch `ω₀` of `ph p₀` satisfying `|θ + μω + ω₀| ≤ π/2` for all `θ ∈ [θ₁, θ₂]` (2.4.13)
(`hasAsymptoticExpansion_laplace_contour`). In logarithmic coordinates `z = e^ζ`, `θ = Im ζ`, the
sector filter is `comap re atTop ⊓ 𝓟 {ζ | θ₁ ≤ Im ζ ≤ θ₂}` and `z^{−(s+λ)/μ} = e^{−(s+λ)ζ/μ}`:
condition (b) is absolute convergence of `I(e^ζ)` at `∞`, uniformly for `Re ζ` large, and
condition (c) is `Re(e^{iθ}(p(γ τ) − p(a))) > 0` for `τ > 0`, bounded below by a positive constant
for large `τ`, uniformly in `θ ∈ [θ₁, θ₂]`.

*Needs:* 1.4, 4.2, 5.1, 5.2.

### 5.5 Saddle points

DLMF 2.4.14–2.4.16. If the path passes through an interior point `t₀` with `p′(t₀) = 0 ≠ p″(t₀)`,
splitting the path at `t₀` and applying 5.4 to both halves (`μ = 2`, `λ = 1`, directions `ω` and
`ω + π`, the branch of `ph p₀` on each half fixed by 2.4.13) gives
`I(z) ∼ 2 e^{−z p(t₀)} ∑ Γ(s + ½) b_{2s} z^{−s−½}` (2.4.15), the odd coefficients cancelling.
Prove the explicit `b₀` and `b₂` of 2.4.16, as checks, with `ω₀ = ph p″(t₀)` chosen so that
`|θ + 2ω + ω₀| ≤ π/2`.

*Needs:* 5.4.

### 5.6 Hessians, signature and the coefficients in several variables

Subsections 5.6–5.9 and 6.3–6.5 work on `ℝ^m = Fin m → ℝ`, with Lebesgue measure and, in
`Suggested.lean`, the sup norm of `Fin m → ℝ`; no statement depends on the choice of norm, up to the
constants. For `φ : (Fin m → ℝ) → ℝ`, `hessianMatrix φ x` is the matrix `(∂ᵢ∂ⱼφ(x))` of
`fderiv ℝ (fderiv ℝ φ) x` in the standard basis. It is `LinearMap.BilinForm.toMatrix'` of the second
derivative (`LinearMap.BilinForm.toMatrix'_apply`), and the matrix of Tau Ceti's critical Hessian in
a basis (`TauCeti/Geometry/Manifold/Morse/Hessian.lean`) for the standard basis; a definition on
`Fin m → ℝ` avoids the manifold layer. For a real square matrix `Q`, `sgn Q = Matrix.signature Q` is
Tau Ceti's signature, `sigPos − sigNeg` of the quadratic form `Matrix.toQuadraticForm'` of `Q`
(`v ↦ vᵀQv`), Mathlib's positive and negative indices of inertia; for symmetric `Q` it is the number
of positive minus the number of negative eigenvalues. For a complex matrix `B`,
`quadDiffOp B F = ∑ᵢⱼ Bᵢⱼ ∂ᵢ∂ⱼF`. For `ζ ∈ ℂ` (here `ζ = −1` or `ζ = i`), `A : (Fin m → ℝ) → ℂ` and
a point `x₀`, with `H = hessianMatrix φ x₀`, define

```text
criticalPointCoeff ζ φ A x₀ j
    = (−ζ)^{−j} ∑_{μ=0}^{2j} (−1)^μ (2^{j+μ} μ! (j+μ)!)⁻¹ · Q^{j+μ}(g^μ A)(x₀),
Q = quadDiffOp (H⁻¹),     g(x) = φ(x) − φ(x₀) − ½ (x − x₀)ᵀ H (x − x₀).
```

This is the operator `L_j` of Hörmander, Theorem 7.7.5 (p. 220), for the phase `f = −iζφ`: there
`f″ = −iζH` and `⟨f″⁻¹D, D⟩ = −(i/ζ) Q` with `D = −i∂`, and the index pair `(ν, μ)` of Hörmander's
sum has `ν = j + μ`; his restriction `2ν ≥ 3μ` is `μ ≤ 2j`, and the terms with `μ > 2j` vanish in
any case, because `g^μ` vanishes to order `3μ` at `x₀`. So `ζ = −1` gives the coefficients of
Laplace's method (5.9) and `ζ = i` those of stationary phase (6.4).

**The Hessian matrix in the Morse vocabulary** (`hessianMatrix_spec`). If `φ` is `C²` at `x` and
`fderiv ℝ φ x = 0`, then `H = hessianMatrix φ x` is symmetric,
`TauCeti.hessianQuadraticForm φ x v = vᵀHv` for every `v`,
`TauCeti.IsNondegenerateCriticalPoint φ x` holds exactly when `det H ≠ 0`, and `Matrix.signature H`
is `sigPos` of `TauCeti.hessianQuadraticForm φ x` minus `TauCeti.morseIndex φ x`. Route: `H` is
`LinearMap.BilinForm.toMatrix b` of `(fderiv ℝ (fderiv ℝ φ) x).toBilinForm` for the standard basis
`b = Pi.basisFun ℝ (Fin m)`, and Tau Ceti's lemmas on that matrix in any basis give the facts:
symmetry is `TauCeti.isHermitian_toMatrix_toBilinForm_fderiv_fderiv`; the quadratic form is the
expansion of `fderiv ℝ (fderiv ℝ φ) x v v` in the basis (`TauCeti.hessianQuadraticForm_apply`);
nondegeneracy is `TauCeti.isNondegenerateCriticalPoint_iff_separatingLeft` with Mathlib's
`LinearMap.BilinForm.nondegenerate_iff_det_ne_zero`, and one direction is
`TauCeti.IsNondegenerateCriticalPoint.isUnit_det_toMatrix_toBilinForm_fderiv_fderiv`; and the
signature is `LinearMap.BilinForm.signature_toMatrix` with `TauCeti.hessianQuadraticForm_def` and
`TauCeti.morseIndex_def`. At a nondegenerate critical point the signature is therefore `m`
minus twice the Morse index
(`TauCeti.IsNondegenerateCriticalPoint.signature_toMatrix_toBilinForm_fderiv_fderiv`).

**Checks.**

- `hessianMatrix` of `φ(x) = x₁² − x₂²` (`m = 2`, `x = (x₁, x₂)`) is `diag(2, −2)` at every point:
  the convention is the second derivative itself, and a Hessian normalized by `½` would give
  `diag(1, −1)`.
- `hessianMatrix` of `φ(x) = x₁x₂` is `[[0, 1], [1, 0]]`, with determinant `−1`.
- For a real matrix `M`, `hessianMatrix` of `φ(x) = ½ xᵀMx` is `(M + Mᵀ)/2` at every point; it is
  `M` only for symmetric `M` (for `M = [[0, 1], [0, 0]]` it is `[[0, ½], [½, 0]]`).
- The convention of `Matrix.signature`, used in 6.3–6.5, as Tau Ceti's `Matrix.signature_diagonal`
  gives it: the signature of `diag(1, −1)` is `0`.
- The signature of the `2 × 2` identity is `2`.
- The signature of the negative of the `2 × 2` identity is `−2` (`Matrix.signature_neg`).
- `Matrix.signature [[1, 2], [2, 1]] = 0` (eigenvalues `3` and `−1`), although both diagonal entries
  are positive: the signature is not read off the diagonal.
- `Matrix.signature diag(1, 0) = 1`: a null direction counts as neither sign.
- `quadDiffOp 1 F = 4` for `F(x) = x₁² + x₂²`: the Laplacian; an operator normalized by `½`
  would give `2`.
- `quadDiffOp B F = (cᵀBc) F` for `F(x) = e^{c·x}`, `c ∈ ℝ^m`.
- `(quadDiffOp 1)^[2] F = 24` for `m = 1`, `F(x) = x⁴`.
- `quadDiffOp B F = 0` for `B = [[0, 1], [−1, 0]]` and every `C²` function `F`: only the symmetric
  part of `B` acts.
- `criticalPointCoeff ζ φ A x₀ 0 = A(x₀)` for every `ζ`.
- If `φ(x) = c + ½ (x − x₀)ᵀH(x − x₀)`, then `g = 0` and
  `criticalPointCoeff ζ φ A x₀ j = (−2ζ)^{−j} Q^j A(x₀)/j!`.
- For `m = 1`, `φ(x) = x²/2 + x⁴/4`, `A = 1`, `ζ = −1`: the coefficients `j = 0, 1, 2` are `1`,
  `−3/4` and `105/32`, those of `∫ e^{−λφ} dx = √(2π/λ) (1 − 3/(4λ) + 105/(32λ²) + O(λ^{−3}))`.
  Without the sign `(−1)^μ` the coefficient `j = 1` would be `+3/4`.
- For `m = 1`, `φ(x) = x²/2`, `A(x) = e^{−x²/2}`, `ζ = i`: the coefficients `j = 0, 1, 2` are `1`,
  `−i/2` and `−3/8`, those of
  `∫ e^{iλx²/2 − x²/2} dx = √(2π/λ) e^{iπ/4} (1 + i/λ)^{−1/2}`.
- For `m = 2`, `φ(x) = x₁²/2 + x₂² + x₁⁴/4 + x₁²x₂²/2`, `A(x) = cos x₁ + x₂ + 1`, `ζ = −1`
  (`det H = 2`): the coefficients `j = 0, 1` are `2` and `−5/2`.

*Needs:* Tau Ceti `TauCeti.IsNondegenerateCriticalPoint`, `TauCeti.hessianQuadraticForm`,
`TauCeti.hessianQuadraticForm_apply`, `TauCeti.hessianQuadraticForm_def`, `TauCeti.morseIndex`,
`TauCeti.morseIndex_def`, `TauCeti.isNondegenerateCriticalPoint_iff_separatingLeft`,
`TauCeti.isHermitian_toMatrix_toBilinForm_fderiv_fderiv`,
`TauCeti.IsNondegenerateCriticalPoint.isUnit_det_toMatrix_toBilinForm_fderiv_fderiv`,
`TauCeti.IsNondegenerateCriticalPoint.signature_toMatrix_toBilinForm_fderiv_fderiv`,
`LinearMap.BilinForm.signature_toMatrix`, `Matrix.signature`,
`Matrix.signature_def`, `Matrix.signature_diagonal` and `Matrix.signature_neg`; Mathlib `sigPos`,
`sigNeg`, `Matrix.toQuadraticForm'`, `ContDiffAt.isSymmSndFDerivAt`,
`LinearMap.BilinForm.toMatrix'_apply` and `LinearMap.BilinForm.nondegenerate_iff_det_ne_zero`.

### 5.7 Gaussian integrals

**Gaussian integral of a quadratic form** (`integral_cexp_neg_half_quadratic`). For a real
positive-definite matrix `H` (`Matrix.PosDef`) and `c ∈ ℂ^m`, the function
`x ↦ exp(−½ xᵀHx + cᵀx)` is integrable on `ℝ^m` and

```text
∫_{ℝ^m} exp(−½ xᵀHx + cᵀx) dx = (2π)^{m/2} (det H)^{−1/2} exp(½ cᵀH⁻¹c).
```

Hörmander, (3.4.1)″ (p. 85) for `c = 0`, and Theorem 7.6.1 (p. 206) for the Fourier transform,
`c = −iξ`; Zworski, Theorem 3.1 (p. 28). For `c = iξ` with `ξ` real it is already at the pins:
Mathlib's `ProbabilityTheory.charFun_multivariateGaussian` gives the characteristic function
`exp(−ξᵀSξ/2)` of the Gaussian law with covariance `S = H⁻¹`, and Tau Ceti's
`TauCeti.Probability.multivariateGaussian_eq_withDensity` writes that law as Lebesgue measure with
the density `TauCeti.Probability.multivariateGaussianPDF`,
`(2π)^{−m/2} (det S)^{−1/2} exp(−xᵀS⁻¹x/2)`; for real `c` the moment generating function
`TauCeti.Probability.mgf_inner_multivariateGaussian` gives it as well. Only the complex linear term
is not at the pins. Route: transport the two results from `EuclideanSpace ℝ (Fin m)` to `Fin m → ℝ`
with `PiLp.volume_preserving_ofLp`, which gives the formula for `c ∈ iℝ^m`; both sides are entire in
`c ∈ ℂ^m` (differentiation under the integral sign, with the integrable majorant
`exp(−½ xᵀHx + R|x|)` on `|c| ≤ R`), so they agree on `ℂ^m` by the identity theorem in each
variable. Mathlib's diagonal `GaussianFourier.integral_cexp_neg_sum_mul_add`, after the spectral
theorem `Matrix.IsHermitian.spectral_theorem` and the measure-preserving substitution `x = Oy`
(`MeasureTheory.Measure.map_linearMap_addHaar_eq_smul_addHaar`), is an alternative route.

**The quadratic model of Laplace's method.** Prove first, for `H` as above and a Schwartz function
`u` on `ℝ^m`, that for every `k`, as `λ → +∞`,

```text
∫ e^{−λ xᵀHx/2} u(x) dx = (2π/λ)^{m/2} (det H)^{−1/2} ∑_{j<k} λ^{−j} ((½ Q)^j u)(0)/j!
                          + O(λ^{−m/2−k}),       Q = quadDiffOp (H⁻¹).
```

Route: Taylor's formula for `u` at `0` of order `2k` (`map_add_eq_sum_add_integral_iteratedFDeriv`)
with remainder bounded by a constant times `|x|^{2k}`; the scaling `x = y/√λ`; the moments
`∫ x^α e^{−xᵀHx/2} dx`, which are the derivatives `∂_c^α` at `c = 0` of the Gaussian integral above
(differentiation under the integral sign); odd moments vanish, and summing the even ones against
the Taylor coefficients of `u` gives `((½ Q)^j u)(0)/j!`, since `exp(½ cᵀH⁻¹c)` is the exponential
of the quadratic form dual to `Q` (Hörmander, (7.6.7), p. 208, in Fourier form). This is the case
`φ = ½ xᵀHx`, `A = u`, `U = ℝ^m` of 5.9, which is proved from it; it has no name of its own in
`Suggested.lean`.

**Checks.**

- For `m = 2` and `H = [[2, 1], [1, 2]]` (`det H = 3`), the integral with `c = 0` is
  `2π/√3 ≈ 3.6275987`; without the factor `½` in the exponent it would be `π/√3`.
- For the same `H` and `c = (1, i)`: `cᵀH⁻¹c = −2i/3`, and the integral is `(2π/√3) e^{−i/3}`.
- For `m = 1`, `H = (1)` and `u(x) = e^{−x²/2}`, both sides of the quadratic model are
  `√(2π/(λ + 1))`, whose expansion `√(2π/λ)(1 − 1/(2λ) + 3/(8λ²) − ⋯)` has the coefficients
  `((½ Q)^j u)(0)/j! = (½)^j u^{(2j)}(0)/j!`, namely `1`, `−1/2`, `3/8`.

*Needs:* Mathlib `ProbabilityTheory.charFun_multivariateGaussian`, `PiLp.volume_preserving_ofLp`,
`GaussianFourier.integral_cexp_neg_sum_mul_add`, `Matrix.PosDef`,
`Matrix.IsHermitian.spectral_theorem`,
`MeasureTheory.Measure.map_linearMap_addHaar_eq_smul_addHaar`,
`map_add_eq_sum_add_integral_iteratedFDeriv` and differentiation under the integral sign; Tau Ceti
`TauCeti.Probability.multivariateGaussian_eq_withDensity` and
`TauCeti.Probability.mgf_inner_multivariateGaussian`; 5.6 for `quadDiffOp`.

### 5.8 The Morse lemma in integral form

Let `φ` be `C^∞` on a neighbourhood of a nondegenerate critical point `x₀`, with `H` its Hessian
matrix there. Then there are open sets `V ∋ x₀` and `W ∋ 0`, a `C^∞` diffeomorphism `ψ : V → W` with
`ψ(x₀) = 0` and `φ = φ(x₀) + ½ ψᵀHψ` on `V`, and the Jacobian `J = |det D(ψ⁻¹)|`, `C^∞` and positive
on `W` with `J(0) = 1`, such that for all `G : ℝ → ℂ` and `u : ℝ^m → ℂ`

```text
∫_V G(φ(x)) u(x) dx = ∫_W G(φ(x₀) + ½ yᵀHy) u(ψ⁻¹(y)) J(y) dy.
```

This is a corollary, stated without a name of its own in `Suggested.lean`. Route: Tau Ceti's Morse
lemma `TauCeti.IsNondegenerateCriticalPoint.exists_morse_chart_of_contDiffOn` (with `n = ∞`), whose
quadratic form `fderiv ℝ (fderiv ℝ φ) x₀ v v` is `vᵀHv` by 5.6, and Mathlib's change of variables
`MeasureTheory.integral_image_eq_integral_abs_det_fderiv_smul`. The value `J(0) = 1` comes from the
second-order chain rule at a critical point (`TauCeti.hessianQuadraticForm_comp`):
`H = Dψ(x₀)ᵀ H Dψ(x₀)`, so `det Dψ(x₀) = ±1` (Wong, Chapter IX, (2.7), p. 479, proved on p. 480;
Grigis–Sjöstrand, proof of Proposition 2.3, p. 23). With `G(t) = e^{−λt}` or `G(t) = e^{iλt}` it
reduces the integrals of 5.9 and 6.4, localized near `x₀`, to the quadratic models of 5.7 and 6.3
with amplitude `(u ∘ ψ⁻¹) J`, which takes the value `u(x₀)` at `0`. The higher coefficients obtained
this way depend on the Taylor coefficients of `ψ⁻¹`, which the Morse lemma does not fix; their
explicit form `criticalPointCoeff` comes from the interpolation of 5.9 and 6.4.

*Needs:* 5.6; Tau Ceti `TauCeti.IsNondegenerateCriticalPoint.exists_morse_chart_of_contDiffOn` and
`TauCeti.hessianQuadraticForm_comp`; Mathlib
`MeasureTheory.integral_image_eq_integral_abs_det_fderiv_smul`.

### 5.9 Laplace's method at an interior minimum

Let `U ⊆ ℝ^m` be open, `x₀ ∈ U`, `φ : ℝ^m → ℝ` continuous on `U` and `A : ℝ^m → ℂ`. Assume that
`H = hessianMatrix φ x₀` is positive definite; that `x₀` is the strict minimum of `φ` on `U` in the
uniform sense, for every `ε > 0` there is `η > 0` with `φ(x) ≥ φ(x₀) + η` for `x ∈ U` and
`‖x − x₀‖ ≥ ε` (Wong's condition (ii)); and that `e^{−λ₀φ} A` is integrable on `U` for some `λ₀`
(condition (i)). The minimum makes `x₀` a critical point.

- **The expansion** (`hasAsymptoticExpansion_laplace_interiorMin`). If moreover `φ` and `A` are
  `C^∞` on a neighbourhood of `x₀`, then as `λ → +∞`, in the scale `λ^{−m/2−j}`,

  ```text
  e^{λφ(x₀)} ∫_U e^{−λφ(x)} A(x) dx
      ∼ ∑_j (2π)^{m/2} (det H)^{−1/2} criticalPointCoeff (−1) φ A x₀ j · λ^{−m/2−j}.
  ```

  Wong, Chapter IX, Theorem 3 (p. 495), (5.2)–(5.3), for `φ` and `A` smooth on `U`, and
  Chapter VIII, §10 (p. 459), for `m = 2`; the coefficients are those of Hörmander, Theorem 7.7.5
  (p. 220), for the phase `f = i(φ − φ(x₀))`, which has `Im f ≥ 0`. Its first term is
  `(2π)^{m/2} (det H)^{−1/2} A(x₀) λ^{−m/2}`, since `criticalPointCoeff ζ φ A x₀ 0 = A(x₀)` (5.6).
- **The leading term under minimal regularity** (`tendsto_laplace_leadingTerm`). If `φ` is `C²` on
  a neighbourhood of `x₀` and `A` is continuous at `x₀`, then
  `λ^{m/2} e^{λφ(x₀)} ∫_U e^{−λφ} A → (2π)^{m/2} (det H)^{−1/2} A(x₀)` (Wong, Chapter IX, (5.3),
  p. 495, and Exercise 5, p. 507).

Route of the expansion. (a) Far from `x₀`: on `{x ∈ U : ‖x − x₀‖ ≥ ε}`,
`e^{−λφ} ≤ e^{−λ₀φ} e^{−(λ−λ₀)(φ(x₀)+η)}` for `λ ≥ λ₀`, so that part is
`e^{−λφ(x₀)} O(e^{−λη})`. (b) Near `x₀`, a cutoff `χ` (Mathlib `ContDiffBump`) equal to `1` near
`x₀` and supported in a ball where `φ` and `A` are smooth. (c) Hörmander's interpolation (proof of
Theorem 7.7.5, pp. 220–222): for `s ∈ [0, 1]` put `φ_s = φ(x₀) + ½ (x − x₀)ᵀH(x − x₀) + s g`; on a
small enough ball `φ_s − φ(x₀) ≥ c|x − x₀|²` uniformly in `s`, since `|g| ≤ C|x − x₀|³`. For
`I(s) = ∫ χA e^{−λ(φ_s − φ(x₀))}` one has `I^{(μ)}(s) = (−λ)^μ ∫ χA g^μ e^{−λ(φ_s − φ(x₀))}`, so
`|I^{(2k)}(s)| ≤ C λ^{2k} ∫ |x − x₀|^{6k} e^{−cλ|x − x₀|²} dx = O(λ^{−m/2−k})`: for this sign of the
phase no integration by parts is needed. Taylor's formula in `s` to order `2k`, with each
`I^{(μ)}(0)` expanded by the quadratic model of 5.7 for the amplitude `χ A g^μ`, gives the terms
`(−1)^μ (2π/λ)^{m/2} (det H)^{−1/2} λ^{μ−ν} ((½ Q)^ν (g^μ A))(x₀)/(μ! ν!)`, and collecting
`j = ν − μ` gives `criticalPointCoeff (−1)`.

Route of the leading term: (a) as above; near `x₀`, the substitution `x = x₀ + y/√λ`, the pointwise
limit `λ(φ(x₀ + y/√λ) − φ(x₀)) → ½ yᵀHy` from the `C²` Taylor formula, the lower bound `c|y|²` on
the ball from positive-definiteness and continuity of the Hessian, dominated convergence
(`MeasureTheory.tendsto_integral_filter_of_dominated_convergence`) and 5.7 at `c = 0`.

**Checks.**

- `m = 1`, `U = ℝ`, `φ(x) = x²/2 + x⁴/4`, `A = 1`: `∫ e^{−λφ} = √(2π/λ)(1 − 3/(4λ) + O(λ^{−2}))`;
  at `λ = 400`, `(√(λ/2π) ∫ e^{−λφ} − 1) λ = −0.741961…`, against `−3/4 + 105/(32λ) = −0.741797…`.
- `m = 2`, `U = ℝ²`, `φ(x) = x₁²/2 + x₂² + x₁⁴/4 + x₁²x₂²/2`, `A(x) = cos x₁ + x₂ + 1`: the
  leading coefficient is `(2π)(det H)^{−1/2} · 2 = 2^{3/2} π`.
- For the same `φ` and `A`, the coefficient of `λ^{−2}` is `−(5/2)(2π)/√2`.
- The minimum must be interior: for `U = (0, ∞)`, `φ(x) = x²/2`, `A = 1`, the integral is
  `½ √(2π/λ)`, half the formula at the boundary point `x₀ = 0 ∉ U`.
- The separation cannot be dropped: `φ(x) = (x² − 1)²/8` on `U = ℝ` has minima `±1` with
  `φ″(±1) = 1`, and `∫ e^{−λφ} ∼ 2√(2π/λ)`, twice the formula at `x₀ = 1`.
- Smoothness is needed for the expansion: `φ(x) = x²/2 + |x|³` is `C²` but not `C³` at `0`; the
  leading term is `√(2π/λ)`, but `∫ e^{−λφ} = √(2π/λ) − 4/λ + O(λ^{−3/2})`, whose second term is
  outside the scale `λ^{−1/2−j}`.

*Needs:* 5.6, 5.7; 1.1 for `HasAsymptoticExpansion`; Mathlib `ContDiffBump`, Taylor's formula and
`MeasureTheory.tendsto_integral_filter_of_dominated_convergence`.

### Examples

- 5.2 with `a = 0`, `p(t) = t²`, `q = 1` (`μ = 2`, `λ = 1`, `p₀ = 1`):
  `∫₀^∞ e^{−xt²} dt = ½ √(π/x)`, the single term `Γ(½) b₀ x^{−1/2}` with `b₀ = ½`.
- 5.2 with `p(t) = t`, `μ = 1`: the expansion is Watson's lemma 3.3 with `α_s = s + λ`.
- 5.4 with `γ(τ) = τ`, `p(t) = t`, `q = 1` (`a = 0`, `ω = 0`, `μ = λ = 1`, `p₀ = 1`) in
  `|ph z| ≤ π/2 − δ`: `I(z) = 1/z = Γ(1) b₀ z⁻¹` with `b₀ = 1`, and 2.4.13 holds with `ω₀ = 0`.
- 5.5 with `p(t) = t²`, `q = 1` on the real line through `t₀ = 0`, in `|ph z| ≤ π/2 − δ`:
  `b₀ = (2p″(0))^{−1/2} = ½` and `b₂ = 0`, so 2.4.15 reads
  `∫_{−∞}^{∞} e^{−zt²} dt = 2 Γ(½) b₀ z^{−1/2} = √(π/z)`, which is exact.

### Dependencies

1.4, Layers 3 and 4; the residue API of ContourIntegration; Mathlib `PowerSeries.binomialSeries`
and `PowerSeries.subst`.

5.6–5.9: 1.1; the Morse lemma, Hessian index and matrix signature of Tau Ceti (`TauCeti.morseIndex`,
`Matrix.signature` and their companions) and its Gaussian density; Mathlib Gaussian integrals and
characteristic functions, `sigPos`, `sigNeg`, the spectral theorem for Hermitian matrices and the
change of variables formula.

## Layer 6: stationary phase

### 6.1 The Fourier analogue of Watson's lemma

DLMF 2.3.20. Let `α`, `c` be as in 3.3 and let `q` be `C^∞` on `(0, ∞)`, with the expansion of
3.3 as `t → 0+`, infinitely differentiable (see [Conventions](#conventions)), and such that each
`∫ e^{ixt} q^{(s)}(t) dt` converges at `∞` uniformly for all sufficiently large `x`. Then the
improper integral `∫₀^∞ e^{ixt} q(t) dt` exists for large `x` and has the expansion
`∑ e^{iπα_s/2} Γ(α_s) c_s x^{−α_s}` as `x → +∞` (`hasAsymptoticExpansion_fourier`). As in 3.2,
`q^{(s)} → 0` at `∞` with `q^{(s+1)}` integrable on `[1, ∞)` for every `s` implies the hypothesis.

*Needs:* 3.2, 3.3, 4.1.

### 6.2 Stationary phase at an endpoint

DLMF 2.3.21–2.3.23. Let `a < b ≤ ∞`, `μ > 0` and `λ > 0` (real), and let `p : ℝ → ℝ` and
`q : ℝ → ℂ` satisfy, as in DLMF §2.3(iv):
- (a) `p` and `q` are `C^∞` on `(a, b)` and `p′ > 0` there;
- (b) the expansions `p(t) − p(a) ∼ ∑ p_s (t − a)^{s+μ}` with `p₀ > 0` and
  `q(t) ∼ ∑ q_s (t − a)^{s+λ−1}` hold as `t → a+` and are infinitely differentiable.

Put `P₀ = q/p′` and `P_{s+1} = P_s′/p′` on `(a, b)`, that is `P_s = (p′⁻¹ d/dt)^s (q/p′)`
(2.3.21), and let `b_s` be the coefficients of 5.1 for `ℓ = log p₀`.
- (c) If `p(b) = lim_{t→b−} p(t)` is finite and each `P_s(t)` tends to a finite limit `P_s(b)`
  as `t → b−`, then for every `N`, as `x → +∞`,

```text
∫_a^b e^{ixp(t)} q(t) dt − e^{ixp(a)} ∑_{s<N} e^{(s+λ)πi/(2μ)} Γ((s+λ)/μ) b_s x^{−(s+λ)/μ}
    + e^{ixp(b)} ∑_{s<N} P_s(b) (i/x)^{s+1}  =  O(x^{−(N+λ)/μ}) + O(x^{−N−1}),
```

  the generalized expansion 2.3.23 (`isBigO_stationaryPhase_remainder`, for finite `b`).
- (d) If `p(t) → ∞` as `t → b−`, `P₀(t) → 0` as `t → b−`, and each integral
  `∫ e^{ixp(t)} P_s(t) p′(t) dt` (2.3.22) converges at `b` uniformly for all sufficiently large
  `x`, then the improper integral `lim_{T→b−} ∫_a^T` exists for large `x` and the same holds
  without the sum at `b`: `e^{−ixp(a)} ∫_a^b e^{ixp(t)} q(t) dt` has the expansion
  `∑ e^{(s+λ)πi/(2μ)} Γ((s+λ)/μ) b_s x^{−(s+λ)/μ}` (`hasAsymptoticExpansion_stationaryPhase`, for
  `b = ∞` with `p(t) → ∞` as `t → ∞`).

The `b`-terms come from repeated integration by parts,
`∫ e^{ixp} P_s p′ = [e^{ixp} P_s/(ix)] − (ix)⁻¹ ∫ e^{ixp} P_{s+1} p′`, and
`(−1)^s (ix)^{−s−1} = −(i/x)^{s+1}`.

*Needs:* 3.2, 5.1, 5.2, 6.1; Mathlib `descPochhammer` and change of variables on intervals.

### 6.3 The quadratic phase

**The quadratic phase on `ℝ^m`.** The expansion of `∫ e^{iλ xᵀQx/2} u(x) dx` for a real symmetric
`Q` with `det Q ≠ 0` and a Schwartz function `u` is [DispersiveHarmonicAnalysis §10.1][dha-101],
stated there on a finite-dimensional inner product space `E` with an explicit remainder; this
roadmap consumes it and does not restate it. On `ℝ^m = Fin m → ℝ` it reads, for every `k ∈ ℕ`, as
`λ → +∞`,

```text
∫ e^{iλ xᵀQx/2} u(x) dx = (2π/λ)^{m/2} |det Q|^{−1/2} e^{iπ sgn Q/4}
                           · ∑_{j<k} λ^{−j} ((i/2)^j/j!) (quadDiffOp (Q⁻¹))^j u (0) + O(λ^{−m/2−k}),
```

with `sgn Q = Matrix.signature Q` (5.6): §10.1 with `E = EuclideanSpace ℝ (Fin m)`, the
self-adjoint map of `Q`, `t = λ` and `N = k`, whose operator `Δ_Q` is `quadDiffOp (Q⁻¹)` in the
standard basis and whose remainder `R_k(λ)` is `O(λ^{−k})` because `∫ |ξ|^{2k} |û(ξ)| dξ` is finite.
The integral is moved between `Fin m → ℝ` and `EuclideanSpace ℝ (Fin m)` by the
measure-preserving equivalence `EuclideanSpace.volume_preserving_symm_measurableEquiv_toLp`,
composing `u` with the continuous linear equivalence, which keeps it a Schwartz function. 6.4 uses
this form. Sources: Hörmander, Lemma 7.7.3 (p. 218); Zworski, Theorem 3.13 (p. 46);
Grigis–Sjöstrand, (2.4)–(2.6) (p. 21).

**Weighted integration by parts** (`exists_norm_integral_cexp_I_mul_le`). Let `X ⊆ ℝ^m` be open,
`K ⊆ X` compact, `k ∈ ℕ` and `B ∈ ℝ`. There is `C` such that for every real `f`, `C^{k+1}` on `X`
with all derivatives of order at most `k + 1` bounded by `B` there, every `C^k` function `u` with
support in `K`, and every `S ≥ 0` with `‖D^j u(x)‖ ≤ S |∇f(x)|^{2k−j}` for `j ≤ k` and `x ∈ K`,

```text
|∫ e^{iωf(x)} u(x) dx| ≤ C S ω^{−k}         (ω > 0).
```

Hörmander, Theorem 7.7.1 (p. 216), in the form (7.7.1)′, for real `f`: there the right side is
`C ω^{−k} ∑_{|α|≤k} sup |D^α u| |f′|^{|α|−2k}`, which is at most a constant times `S ω^{−k}` under
the hypothesis here. Route: Hörmander's proof, integration by parts with the operator
`|f′|^{−2} ∑ ∂ⱼf ∂ⱼ /(iω)` (Hörmander, p. 216), which needs no lower bound on `|f′|` because the
hypothesis makes `u` vanish to matching order where `f′` does. When `|f′| ≥ ε` on `K` it is Tau
Ceti's non-stationary phase bound `TauCeti.exists_norm_integral_oscillation_le_of_fderiv_lower`
(`TauCeti/Analysis/Fourier/StationaryPhase/AwayFromCritical.lean`) with `N = k` and `s = 1/ω`,
applied after replacing `f` by `θf`, where `θ` is smooth, equal to `1` near `K` and supported in `X`
(that bound asks for a phase that is `C^{k+1}` on all of `ℝ^m`); its constant depends only on `K`,
`k`, `ε` and the bound for the derivatives of the phase on `K`, and is linear in the bound
`S max(1, B)^{2k}` for the derivatives of `u`. The part of 6.4 away from the critical point uses
that bound; the weighted form is what the remainder estimate of 6.4 uses near it.

**Checks.**

The first five Checks test the quadratic phase in the form on `ℝ^m` above (the conventions of
`quadDiffOp` and `Matrix.signature` that 6.4 uses); the last two test weighted integration by parts.

- `m = 2`, `u(x) = e^{−|x|²/2}`, `Q = diag(1, −1)`: the integral is exactly `2π/√(1 + λ²)`, and
  the leading term is `2π/λ`, with `sgn Q = 0` and no phase factor.
- `m = 2`, `u(x) = e^{−|x|²/2}`, `Q = 1`: the integral is `2π/(1 − iλ)`, with leading term
  `2πi/λ = (2π/λ) e^{iπ·2/4}`.
- `m = 2`, `u(x) = e^{−|x|²/2}`, `Q = −1`: the integral is `2π/(1 + iλ)`, with leading term
  `−2πi/λ`; a formula with `|sgn Q|` in place of `sgn Q` would give `+2πi/λ`.
- `m = 2`, `u(x) = e^{−|x|²/2}`, `Q = 1`, `k = 2`: `quadDiffOp 1 u (0) = Δu(0) = −2`, so the term
  `j = 1` is `(2πi/λ) · λ^{−1} (i/2)(−2) = 2π/λ²`, the second term of
  `2π/(1 − iλ) = (2πi/λ)(1 − i/λ + O(λ^{−2}))`.
- `m = 1`, `Q = (1)`, `u(x) = e^{−x²/2}`: the integral is `√(2π/(1 − iλ))` (principal root), and
  the leading term `√(2π/λ) e^{iπ/4}` is the full-line Fresnel integral, twice the value
  `½ √(π/x) e^{iπ/4}` of the 6.2 example at `x = λ/2`.
- Without vanishing of `u` the bound of weighted integration by parts fails: for `m = 1`,
  `f(x) = x²/2` near `0` and `u` a bump with `u(0) = 1`, the integral is
  `√(2π/ω) e^{iπ/4} + O(ω^{−3/2})`, not `O(ω^{−1})`, and the hypothesis with `k = 1` would require
  `|u(0)| ≤ S · 0`.
- The bound needs `S ≥ 0`. Take `m = 1`, `X = (−1, 1)`, `K = [−½, ½]`, `k = 1` and `B = 1/4`.
  With `f = 0`, `u = 0` and `S = −1` the hypothesis holds (`0 ≤ −1 · 0`), and the conclusion
  `0 ≤ −C ω^{−1}` would force `C ≤ 0`. But `f(x) = x/4` is admissible (`|f| < 1/4`, `f′ = 1/4`,
  `f″ = 0` on `X`), and for a nonnegative bump `u ≠ 0` with support in `[−½, ½]` and
  `S = 16 max_{j≤1} sup ‖D^j u‖` the hypothesis holds while `Re ∫ e^{ix/4} u ≥ cos(1/8) ∫ u > 0` at
  `ω = 1`, which `C ≤ 0` contradicts.

*Needs:* 5.6; DispersiveHarmonicAnalysis §10.1; Tau Ceti `Matrix.signature` and
`TauCeti.exists_norm_integral_oscillation_le_of_fderiv_lower`; Mathlib `SchwartzMap`,
`EuclideanSpace.volume_preserving_symm_measurableEquiv_toLp` and `ContDiffBump`.

### 6.4 Stationary phase at a nondegenerate critical point

Let `U ⊆ ℝ^m` be open, `K ⊆ U` compact, `φ` real and `C^∞` on `U`, and `x₀ ∈ U` a critical point
with `det H ≠ 0`, `H = hessianMatrix φ x₀`, such that `∇φ ≠ 0` on `K ∖ {x₀}`.

- **The remainder estimate** (`norm_stationaryPhase_remainder_le`). For every `k` there is `C`
  such that for every `C^∞` amplitude `A` with support in `K`, every `S` bounding `‖D^j A‖` on
  `ℝ^m` for `j ≤ 2k + m + 1`, and every `λ ≥ 1`,

  ```text
  |∫ e^{iλφ} A dx − e^{iλφ(x₀)} (2π/λ)^{m/2} |det H|^{−1/2} e^{iπ sgn H/4}
                    ∑_{j<k} λ^{−j} criticalPointCoeff i φ A x₀ j|  ≤  C S λ^{−m/2−k}.
  ```

  Here `sgn H = Matrix.signature H`. Zworski, Theorem 3.16 (pp. 49–50), with the derivative count
  `2N + n + 1` of (3.5.8); Grigis–Sjöstrand, Proposition 2.3 (p. 22); the coefficients are
  Hörmander's `L_j u` of Theorem 7.7.5 (p. 220) for `f = φ`, with remainder
  `C ω^{−k} ∑_{|α|≤2k} sup |D^α u|` there. The term `j = 0` of the sum is `A(x₀)`, since
  `criticalPointCoeff ζ φ A x₀ 0 = A(x₀)` (5.6), as in Zworski, (3.5.10). The count `2k + m + 1` is
  Zworski's, chosen for one statement valid in every dimension; for even `m` Hörmander's theorem
  gives the same remainder with `2k + m` derivatives.
- **The expansion.** For a fixed such `A`, as `λ → +∞`, in the sense of `HasAsymptoticExpansion`
  (it identifies the coefficients `c_j`, given there only as determined by finitely many
  derivatives at `x₀`, of the expansion of DispersiveHarmonicAnalysis §10.2),

  ```text
  e^{−iλφ(x₀)} ∫ e^{iλφ} A
      ∼ ∑_j (2π)^{m/2} |det H|^{−1/2} e^{iπ sgn H/4} criticalPointCoeff i φ A x₀ j · λ^{−m/2−j},
  ```

  a corollary of the remainder estimate with `S` fixed (Hörmander, (7.7.12), p. 220).

Route of the remainder estimate. A partition of unity separates a small ball around `x₀` from the
rest of `K`, where `|∇φ| ≥ ε`. There Tau Ceti's
`TauCeti.exists_norm_integral_oscillation_le_of_fderiv_lower` (as in 6.3: applied to `θφ`, with `θ`
smooth, equal to `1` near the rest of `K` and supported in `U`, and `s = 1/λ`) gives `C S λ^{−N}`
for every `N ≤ 2k + m + 1`, with `C` independent of `A`. Near `x₀`, Hörmander's interpolation gives
the formula: as in 5.9, with `φ_s = φ(x₀) + ½ (x − x₀)ᵀH(x − x₀) + s g`, the bound on `I^{(2k)}(s)`
comes from weighted integration by parts (6.3) with `u = A g^{2k}`, which vanishes to order `6k` at
`x₀` while `|∇φ_s| ≥ c|x − x₀|` there, and the Taylor coefficients in `s` are evaluated by the
quadratic phase (DispersiveHarmonicAnalysis §10.1, in the form of 6.3), which produces
`criticalPointCoeff i`. This is Hörmander's Theorem 7.7.5, with remainder `ω^{−k}` from `2k`
derivatives; to reach `λ^{−m/2−k}` apply it at order `k′ = k + ⌈m/2⌉` and bound the terms
`k ≤ j < k′` by `C S λ^{−m/2−j}`, which uses `2k′ ≤ 2k + m + 1` derivatives. Zworski's route, the
Morse lemma in integral form (5.8) with `G(t) = e^{iλt}` and the quadratic phase for the amplitude
`(A ∘ ψ⁻¹) J` cut off to a Schwartz function, gives the existence of an expansion and its leading
term (`J(0) = 1`), but not the formula for the higher coefficients; it is the route of
DispersiveHarmonicAnalysis §10.2.

The case `k = 1` of the remainder estimate is the leading term of stationary phase,
DispersiveHarmonicAnalysis §10.2, on `ℝ^m` and with a constant linear in `S` and uniform over the
amplitudes supported in `K`; that section keeps the leading term on a general inner product space,
and this subsection adds the higher coefficients and the uniformity in the amplitude.

**Checks.**

- `m = 2`, `φ(x) = x₁²/2 + x₁⁴/4 − x₂²/2`, `A(x) = e^{−|x|²}` (outside the compact-support
  hypothesis, but the integral factorizes and the expansion still holds): `sgn H = 0` and
  `|det H| = 1`, so the prefactor is `2π/λ` with no phase.
- For the same `φ` and `A`, the coefficients `j = 0, 1, 2` are `1`, `−3i/4` and `−265/32`.
- For the same `φ` and `A`, numerically `(λ ∫ e^{iλφ}A/(2π) − 1) λ` is `−0.012936 − 0.749844i` at
  `λ = 640`, against `c₁ + c₂/λ = −0.012939 − 0.75i`.
- The coefficient `−3i/4` is the sum of the contributions `−3i/4` of the quartic term, `−i` of the
  factor `e^{−x₁²}` and `+i` of `e^{−x₂²}` (each `j = 1` coefficient is linear in these).
- `x₀` must be the only critical point in `K`: for `m = 1`, `φ(x) = x³/3 − x` on `K = [−2, 2]`
  has the critical points `±1`, with `φ″(±1) = ±2`, and both contribute a term of size `λ^{−1/2}`.
- Nondegeneracy cannot be dropped: `φ(x) = x³` at `x₀ = 0` gives an integral of order `λ^{−1/3}`,
  not `λ^{−1/2}`.

*Needs:* 5.6, 5.8, 6.3; 1.1; DispersiveHarmonicAnalysis §10.1; Tau Ceti `Matrix.signature` and
`TauCeti.exists_norm_integral_oscillation_le_of_fderiv_lower`; Mathlib `ContDiffBump`.

### 6.5 Stationary phase with parameters

**Parametric stationary phase** (`exists_stationaryPhase_parametric`). Let `φ(x, y)` be real and
`C^∞` near `(0, 0) ∈ ℝ^m × ℝ^p`, with `∇ₓφ(0, 0) = 0` and `det ∂ₓ²φ(0, 0) ≠ 0`. Then there are
neighbourhoods `X ∋ 0` and `Y ∋ 0` and a `C^∞` map `xc : Y → X` with `xc(0) = 0` such that for
`y ∈ Y` the point `xc(y)` is the only critical point of `φ(·, y)` in `X`, and for every compact
`K ⊆ X × Y` and every `k` there is `C` with

```text
|∫ e^{iλφ(x,y)} u(x, y) dx − e^{iλφ(xc(y),y)} (2π/λ)^{m/2} |det ∂ₓ²φ(xc(y), y)|^{−1/2} e^{iπσ/4}
          ∑_{j<k} λ^{−j} criticalPointCoeff i φ(·, y) u(·, y) xc(y) j|  ≤  C S λ^{−k}
```

for `y ∈ Y`, `λ ≥ 1`, every `C^∞` amplitude `u` with support in `K` and every `S` bounding the
`x`-derivatives of `u` of order at most `2k`, where `σ` is the signature of `∂ₓ²φ(0, 0)`. Hörmander,
Theorem 7.7.6 (p. 222), for real `φ`. Route: Tau Ceti's critical section
`TauCeti.exists_vertical_critical_section_of_contDiffOn` with `n = ∞` (the implicit function
theorem applied to `∇ₓφ`; `det ∂ₓ²φ(0, 0) ≠ 0` makes the second derivative invertible) gives an
open `Y ∋ 0` and a map `xc`, `C^∞` on `Y`, with `xc(0) = 0`, `∇ₓφ(xc(y), y) = 0` for `y ∈ Y`, and
no other critical points of `φ(·, y)` near `(0, 0)`. Tau Ceti's critical-point continuation
`TauCeti.IsNondegenerateCriticalPoint.exists_contDiffAt_criticalPoint_continuation` (for a `C³`
family it returns a `C²` branch, which by local uniqueness agrees with `xc` near `0`) gives the
rest: the continued point is nondegenerate and its Morse index is locally constant, so the
signature `σ` is constant on `Y`, after shrinking `Y` (5.6). Hörmander's proof of Theorem 7.7.5
is uniform in `y`, because every constant in it depends only on bounds for finitely many
derivatives of `φ` and on a lower bound for `|det ∂ₓ²φ|`; the constant of weighted integration by
parts (6.3) is uniform in the phase for this reason, and so is that of Tau Ceti's
`TauCeti.exists_norm_integral_oscillation_le_of_fderiv_lower` away from `xc(y)`.
DispersiveHarmonicAnalysis §10.2 states the leading term uniformly in parameters; this subsection
adds the higher coefficients and the uniformity in the amplitude.

**Checks.**

- `φ(x, y) = (x − y)²/2` (`m = p = 1`): `xc(y) = y`, `σ = 1`, and for `u(x, y) = e^{−(x−y)²/2} χ(y)`
  (outside the compact-support hypothesis in `x`; a cutoff in `x` changes the integral by
  `O(λ^{−N})` for every `N`) the integral is `√(2π/(1 − iλ)) χ(y)`, whose expansion is the sum with
  leading term `√(2π/λ) e^{iπ/4} χ(y)`, the same for every `y`.
- `φ(x, y) = x²/2 + xy`: `xc(y) = −y`, `φ(xc(y), y) = −y²/2`, and the phase factor
  `e^{−iλy²/2}` of the leading term moves with `y`.
- The signature is that at `y = 0` only on a small `Y`: `φ(x, y) = (1 − y) x²/2` has signature
  `1` for `y < 1` and `−1` for `y > 1`, and is degenerate at `y = 1`.

*Needs:* 5.6, 6.3, 6.4; Tau Ceti `TauCeti.exists_vertical_critical_section_of_contDiffOn`,
`TauCeti.IsNondegenerateCriticalPoint.exists_contDiffAt_criticalPoint_continuation`,
`TauCeti.exists_norm_integral_oscillation_le_of_fderiv_lower`, `TauCeti.morseIndex` and
`Matrix.signature`.

### Examples

- 6.1 with `q(t) = e^{−t}` (`α_s = s + 1`, `c_s = (−1)^s/s!`):
  `∫₀^∞ e^{ixt} e^{−t} dt = (1 − ix)⁻¹`, whose expansion `−∑ (ix)^{−s−1}` is
  `∑ i^{s+1} (−1)^s x^{−s−1}`, as 6.1 gives.
- 6.1 with `q(t) = t^{α−1}e^{−t}`, `0 < Re α`: the leading term is
  `e^{iπα/2} Γ(α) x^{−α}`, and the exact value is `Γ(α)(1 − ix)^{−α}`.
- 6.2(d) with `a = 0`, `b = ∞`, `p(t) = t²`, `q = 1` (`μ = 2`, `λ = 1`): the Fresnel integral
  `∫₀^∞ e^{ixt²} dt = ½ √(π/x) e^{iπ/4}`, the single term with `b₀ = ½`.
- 6.2(c) with `p(t) = t` on `[0, 1]` and `q = 1`: `∫₀¹ e^{ixt} dt = (e^{ix} − 1)/(ix)`; the
  stationary-endpoint sum is `i/x` (`μ = λ = 1`, `b₀ = 1`, `b_s = 0` for `s ≥ 1`), and the
  `b`-sum is `−e^{ix} (i/x)` (`P₀ = 1`, `P_s = 0` for `s ≥ 1`).

### Dependencies

3.2, 3.3, 4.1, 5.1 and 5.2; Mathlib `descPochhammer`, integration by parts and change of
variables on intervals.

6.3–6.5: 1.1, 5.6 and 5.8; the quadratic phase of DispersiveHarmonicAnalysis §10.1; Tau Ceti's
non-stationary phase bound away from critical points, `Matrix.signature`, and the critical-point
continuation and critical section; Mathlib `SchwartzMap` and the measure-preserving equivalence
with `EuclideanSpace ℝ (Fin m)`.

## Layer 7: coalescing critical points

### 7.1 Bleistein's change of variables

DLMF 2.3.24–2.3.30. Let `k ∈ (0, ∞]`, `λ > 0`, and let `p(α, t)` and `q(α, t)` be defined for
`α ∈ [α₁, α₂]` (`α₁ ≤ 0 < α₂ ≤ k`) and `t` in an interval containing `[α₁, k)`, with `∂²p/∂t²`
and `q` continuous, `∂p/∂t (α, α) = 0`, `∂²p/∂t² (α, α) > 0` and `q(α, α) ≠ 0`, and with
`p(α, ·)` strictly decreasing to the left of `α` and strictly increasing to its right. Put
`a(α) = sgn(α) · (2p(α, 0) − 2p(α, α))^{1/2}` (with `sgn 0 = 0`) and
`w(α, t) = a(α) + sgn(t − α) (2p(α, t) − 2p(α, α))^{1/2}`. Prove that `w(α, ·)` is a strictly
increasing `C¹` function with `w(α, 0) = 0` and `w(α, α) = a(α)`, that its derivative is given by
2.3.28 away from `t = α` and is positive at `t = α`, and that `p(α, t) = ½w² − a w + p(α, 0)`.
The integral `I(α, x) = ∫₀^k e^{−x p(α, t)} q(α, t) t^{λ−1} dt` (2.3.24), where it converges,
equals the transformed integral 2.3.29 with `f` as in 2.3.30 and upper limit
`κ(α) = lim_{t→k} w(α, t)`. If `p(α, t) → ∞` as `t → k`, then `κ(α) = ∞`; `k = ∞` alone does
not give this. The sign of `a` is fixed by `w(α, 0) = 0`; DLMF 2.3.26 records its absolute
value.

*Needs:* Mathlib `HasStrictDerivAt.to_localInverse` and change of variables on intervals.

### 7.2 The uniform remainder bound and expansion

DLMF 2.3.31–2.3.33, `κ = ∞`. For `λ > 0`, `s, N ∈ ℕ` and real `y`, let

```text
F_s(y) = bleisteinF λ s y = ∫₀^∞ exp(−τ²/2 + yτ) (τ − y)^s τ^{λ−1} dτ     (2.3.33),
G_N(y) = bleisteinG λ N y = ∫₀^∞ exp(−τ²/2 + yτ) |τ − y|^N τ^{λ−1} dτ.
```

- **API**: for `λ > 0` both integrands are integrable on `(0, ∞)` for every real `y`; `G_N ≥ 0`
  and `|F_s| ≤ G_s`; `F_s` and `G_N` are continuous in `y`.
- **Bound** (`norm_bleistein_remainder_le`): if `f` is measurable on `(0, ∞)` and
  `|f(w) − ∑_{s<N} φ_s (w − a)^s| ≤ C_N |w − a|^N` for all `w > 0`, then for every `x > 0`

```text
| ∫₀^∞ exp(−x(w²/2 − a w)) f(w) w^{λ−1} dw − x^{−λ/2} ∑_{s<N} φ_s F_s(a√x) x^{−s/2} |
    ≤ C_N x^{−(N+λ)/2} G_N(a√x).
```

- **Uniform expansion 2.3.32**: assume the hypotheses of 7.1, that `p(α, t) → ∞` as `t → k` for
  every `α ∈ [α₁, α₂]` (so `κ = ∞`), and that the transformed amplitude `f(α, w)` of 2.3.30
  satisfies, for coefficients `φ_s(α)` and for every `N`, the bound
  `|f(α, w) − ∑_{s<N} φ_s(α)(w − a(α))^s| ≤ C_N |w − a(α)|^N` for all `w > 0` and all
  `α ∈ [α₁, α₂]`, with `C_N` independent of `α`. Then `I(α, x)` converges absolutely for
  `x > 0`, and for every `N`, `α ∈ [α₁, α₂]` and `x > 0`, with `a = a(α)`,

```text
| e^{x p(α,0)} I(α, x) − x^{−λ/2} ∑_{s<N} φ_s(α) F_s(a√x) x^{−s/2} | ≤ C_N x^{−(N+λ)/2} G_N(a√x).
```

  This is 2.3.32 with an explicit uniform remainder. Its hypothesis is on the transformed
  amplitude `f`; conditions on `p` and `q` that imply it are excluded (see
  [Excluded material](#excluded-material)).

**Checks.**

- `F₀(0) = G₀(0) = 2^{λ/2−1} Γ(λ/2)`, by `u = τ²/2`; and `G₀ = F₀` for every `y`.
- `F₁(y) = 1` for `λ = 1` and every `y`, since `(τ − y) e^{−τ²/2 + yτ}` is minus the derivative
  of `e^{−τ²/2 + yτ}`.
- `G_{2m} = F_{2m}` for every `m`, and `G_N(y) > 0` for every `y`.

*Needs:* 7.1; Mathlib's Gaussian integrals and dominated convergence.

### 7.3 The cubic normal form

DLMF 2.4.17–2.4.20; Chester, Friedman and Ursell. Let `p(α, t)` be holomorphic in `(α, t)` near
`(α̂, t̂)` with `∂p/∂t = ∂²p/∂t² = 0` and `∂³p/∂t³ ≠ 0` at `(α̂, t̂)`, and
`∂²p/∂α∂t (α̂, t̂) ≠ 0`. First prove the local description of the coalescing critical points:
there are `τ` holomorphic near `α̂` with `τ(α̂) = t̂` and `∂²p/∂t² (α, τ(α)) = 0`, and `c`, `U`
holomorphic near `α̂`, respectively `(α̂, 0)`, with `∂p/∂t (α, τ(α) + s) = c(α) + s² U(α, s)`,
`c(α̂) = 0`, `c′(α̂) = ∂²p/∂α∂t (α̂, t̂) ≠ 0` and `U(α̂, 0) = ½ ∂³p/∂t³ (α̂, t̂) ≠ 0`
(holomorphic implicit function theorem and Taylor's formula with holomorphic remainder). Then
there are `ζ`, `η` holomorphic near `α̂` with `ζ(α̂) = 0`, and `w(α, t)` holomorphic near
`(α̂, t̂)` with `w(α̂, t̂) = 0` and `∂w/∂t (α̂, t̂) ≠ 0`, such that `p(α, t) = w³/3 − ζ(α) w + η(α)`
(`exists_cubic_normal_form`). The two zeros of `∂p/∂t` near `t̂` are mapped to the two square
roots of `ζ(α)`, and `f(α, w) = q(α, t) dt/dw` (2.4.20) is holomorphic near `(α̂, 0)`. DLMF's
form `w³/3 + a w² + b w + c` (2.4.18) is the translate `w ↦ w + a`. "Holomorphic" in two
variables is `DifferentiableOn ℂ` on an open subset of `ℂ × ℂ`.

*Needs:* Mathlib `HasStrictFDerivAt.implicitFunction` and Taylor's formula for holomorphic
functions.

### Examples

- 7.3 for `p(α, t) = t³/3 − αt` at `(0, 0)`: `w = t`, `ζ(α) = α`, `η = 0`, and the critical
  points `t = ±√α` are the square roots of `ζ`.
- For `p(α, t) = t³/3 + α²t` the mixed derivative `∂²p/∂α∂t` vanishes at `(0, 0)`, so 7.3 does
  not apply: the critical points `t = ±iα` coalesce at the rate `α`, not `√α`.
- The checks of 7.2.

### Dependencies

Layer 1 and 5.1; Mathlib's implicit and inverse function theorems
(`HasStrictFDerivAt.implicitFunction`, `HasStrictDerivAt.to_localInverse`), Gaussian integrals.

## Layer 8: Mellin-transform methods

### 8.1 Parseval

DLMF 2.5.3–2.5.5. For `I(x) = ∫₀^∞ f(t) h(xt) dt`, `x > 0`: on a common strip of absolute
convergence of `𝓜f(1 − z)` and `𝓜h(z)`, `𝓜I(z) = 𝓜f(1 − z)𝓜h(z)`; and if
`y ↦ 𝓜f(1 − c − iy)𝓜h(c + iy)` is integrable for `c` in that strip, then
`I(x) = (2πi)⁻¹ ∫_{c−i∞}^{c+i∞} x^{−z} 𝓜f(1 − z)𝓜h(z) dz` (in Mathlib's form, `mellinInv`) at
every `x > 0` at which `I` is continuous. Mathlib's `mellinInv_mellin_eq` takes
`MellinConvergent`, `VerticalIntegrable` and `ContinuousAt`: the first follows from the strip
hypothesis by Tonelli, the second is the integrability hypothesis, and the third is the stated
restriction on `x` (it holds at every `x > 0` when, for example, `h` is bounded and continuous
and `f` is integrable on `(0, ∞)`).

*Needs:* Mathlib `mellin`, `mellinInv`, `mellinInv_mellin_eq`, `Complex.VerticalIntegrable` and
Tonelli.

### 8.2 Shifting the line

DLMF 2.5.6–2.5.7. Let `G` be holomorphic on a neighbourhood of the closed strip `d ≤ Re z ≤ c`
except at finitely many poles in `d < Re z < c`, with `sup_{d ≤ Re z ≤ c} |G(z)| → 0` as
`|Im z| → ∞` and `G` integrable on both lines. Then
`(2πi)⁻¹ ∫_{(c)} x^{−z} G = ∑ residue(x^{−z} G) + (2πi)⁻¹ ∫_{(d)} x^{−z} G` (residues by
`TauCeti.Contour.residue`), and the last term is `o(x^{−d})` as `x → 0+` by the Riemann–Lebesgue
lemma; symmetrically for a shift to the right as `x → +∞`.

Also prove the line-shift identity in the form used for Mellin–Barnes integrals
(`integral_vertical_sub_eq_two_pi_mul_sum_residue`). Let `F` be holomorphic on a neighbourhood of
`d ≤ Re t ≤ c` except at a finite set `P` of simple poles in `d < Re t < c`, with
`y ↦ F(d + iy)` and `y ↦ F(c + iy)` integrable, and with `∫_d^c F(x + iT) dx → 0` as `T → +∞`
and as `T → −∞`. Then `∫_ℝ F(c + iy) dy − ∫_ℝ F(d + iy) dy = 2π ∑_{p ∈ P} Res(F, p)`. Prove:
- **the residues:** near each `p`, `F(t) = φ(t)/(t − p)` with `φ` holomorphic, and
  `φ(p) = TauCeti.Contour.residue F p`. This covers removable singularities, where `φ(p) = 0`;
- **the iteration:** for decreasing lines `c₀ > c₁ > ⋯` with exactly one simple pole `p_n` in
  each strip `c_{n+1} < Re t < c_n`, each strip satisfying the hypotheses above, prove the
  partial-sum identity `∫_ℝ F(c₀ + iy) dy − ∫_ℝ F(c_N + iy) dy = 2π ∑_{n<N} Res(F, p_n)`. If the
  integrals on `c_N` tend to `0`, the partial residue sums tend to `(2π)⁻¹ ∫_ℝ F(c₀ + iy) dy`;
  when the residue series is summable, this is a `HasSum` statement.

The proof subtracts the finite principal parts and applies the rectangle Cauchy theorem to the
holomorphic remainder. Line integrals use `dy`; the contour integrals use `dt = i dy`, which
gives the factor `2πi`.

*Needs:* ContourIntegration `TauCeti.Contour.residue`; Mathlib's rectangle Cauchy theorem and the
Riemann–Lebesgue lemma.

### 8.3 Continued Mellin transforms

DLMF 2.5.17–2.5.28. Let `f` be locally integrable on `(0, ∞)`. For an expansion
`f(t) ∼ ∑ a_k t^{α_k}` at `0+` (strictly increasing `Re α_k`), define for `n ∈ ℕ`

```text
mellinContAtZero f a α n z = ∫₀¹ t^{z−1} (f(t) − ∑_{k<n} a_k t^{α_k}) dt + ∑_{k<n} a_k/(z + α_k)
                             + ∫₁^∞ t^{z−1} f(t) dt,
```

and for an expansion `f(t) ∼ ∑ b_k t^{−β_k}` at `+∞`,

```text
mellinContAtTop f b β n z = ∫₀¹ t^{z−1} f(t) dt + ∫₁^∞ t^{z−1} (f(t) − ∑_{k<n} b_k t^{−β_k}) dt
                            − ∑_{k<n} b_k/(z − β_k).
```

Prove (for `mellinContAtZero`, `mellinContAtZero_spec`): each is holomorphic on its domain
(`−Re α_n < Re z` with `Re z < b` for `f = O(t^{−b})` at `∞`, respectively `Re z < Re β_n` with
`Re z > −c` for `f = O(t^c)` at `0+`) away from the points `−α_k`, respectively `β_k`; it is
independent of `n` where two domains overlap; it equals `mellin f z` where that converges; and
`mellinContAtZero f a α n z − ∑_{k<n} a_k/(z + α_k)` is holomorphic on the whole domain, so the
principal parts are `a_k/(z + α_k)` (2.5.25) and `−b_k/(z − β_k)` (2.5.27) when the exponents are
distinct. When moreover `Re α_k → ∞` (respectively `Re β_k → ∞`), as in DLMF 2.5.17–2.5.18,
these functions define a single meromorphic continuation of `mellin f` to the half-plane
`Re z < b` (respectively `Re z > −c`); strict increase alone allows a bounded sequence of real
parts and a bounded domain of continuation.

**Checks.**

- `mellinContAtZero f a α 0 z = mellin f z` and `mellinContAtTop f b β 0 z = mellin f z` wherever
  the integral defining `mellin f z` converges absolutely.
- For `f(t) = e^{−t}`, `a_k = (−1)^k/k!`, `α_k = k`: `mellinContAtZero f a α n` is `Γ` on
  `−n < Re z` away from `0, −1, …, −(n − 1)`, with residue `(−1)^k/k!` at `−k`.
- For `f(t) = (1 + t)⁻¹`, `b_k = (−1)^k`, `β_k = k + 1`: `mellin f z = π/sin(πz)` on
  `0 < Re z < 1`, and `mellinContAtTop f b β n` continues it to `0 < Re z < n + 1` with
  principal part `−(−1)^k/(z − k − 1)` at `k + 1`, the residue `(−1)^{k+1}` of `π/sin(πz)`.

**Oscillatory tails** (DLMF 2.5.18 with `κ ≠ 0`). For real `κ ≠ 0` define the model integral
`oscTail κ w = i sgn(κ) e^{iκ} ∫₀^∞ (1 + i sgn(κ) y)^{w−1} e^{−|κ| y} dy` (the ray from `1`
rotated to the vertical). Prove that `oscTail κ` is entire and equals the improper integral
`lim_{T→∞} ∫₁^T u^{w−1} e^{iκu} du` for `Re w < 1` (`oscTail_spec`). Let `f` be locally
integrable on `[1, ∞)` with `f(t) − e^{iκt^p} ∑_{k<n} b_k t^{−β_k} = O(t^{−Re β_n})` as `t → ∞`
for every `n`, where `p > 0`, `Re β_k` is strictly increasing and `Re β_k → ∞`. Define

```text
mellinContOscTop f κ p b β n z = ∫₁^∞ t^{z−1} (f(t) − e^{iκt^p} ∑_{k<n} b_k t^{−β_k}) dt
                                 + p⁻¹ ∑_{k<n} b_k oscTail κ ((z − β_k)/p).
```

Prove that it is holomorphic on `Re z < Re β_n`, independent of `n` where two domains overlap,
and equal to `∫₁^∞ t^{z−1} f(t) dt` for `Re z < Re β₀`; hence this tail transform (DLMF's `𝓜h₂`
of 2.5.24, for `h = f`) continues to an entire function (`exists_entire_mellinContOscTop`). That
is a statement about the tail only: the full transform `∫₀¹ + ∫₁^∞` (2.5.28) is thereby continued
to the half-plane where `∫₀¹ t^{z−1} f(t) dt` converges, `Re z > −c` for `f = O(t^c)` at `0+`,
and its continuation further left depends on the behaviour of `f` at `0+` (`mellinContAtZero`).

**Checks.**

- `oscTail κ 1 = i e^{iκ}/κ = −e^{iκ}/(iκ)`, while the improper integral `∫₁^T e^{iκu} du` has no
  limit: the hypothesis `Re w < 1` of `oscTail_spec` is needed.
- `oscTail (−κ) (conj w) = conj (oscTail κ w)`: the sign of `κ` reflects the rotation.
- For `f(t) = e^{iκt}` (`p = 1`, `β_k = k`, `b₀ = 1` and `b_k = 0` for `k ≥ 1`):
  `mellinContOscTop f κ 1 b β n z = oscTail κ z` for every `n ≥ 1`.
- For `f(t) = e^{iκt}(t⁻¹ + t⁻²)` (`p = 1`, `β_k = k + 1`, `b₀ = b₁ = 1` and `b_k = 0` for
  `k ≥ 2`): at `n = 1` and at `n = 2`, `mellinContOscTop f κ 1 b β n z` is
  `oscTail κ (z − 1) + oscTail κ (z − 2)`, at `n = 1` through `oscTail_spec` on `Re z < 2`.
- For `p = 2` and `f(t) = e^{iκt²} t^{−3}` (`β₀ = 3`, `b₀ = 1` and `b_k = 0` for `k ≥ 1`):
  `mellinContOscTop f κ 2 b β n z = ½ oscTail κ ((z − 3)/2)` for every `n ≥ 1`, by `u = t²`; a
  definition without the factor `p⁻¹`, or with `z − β_k` in place of `(z − β_k)/p`, fails here.

*Needs:* 1.1; Mathlib `mellin`, `mellin_differentiableAt_of_isBigO_rpow` and the Cauchy theorem
for `oscTail`.

### 8.4 Handelsman–Lew

DLMF 2.5.29–2.5.36. Under 2.5.17–2.5.20 (with `f`, `h` locally integrable on `(0, ∞)` and
`Re α_s, Re β_s → ∞`), with the truncations 2.5.21–2.5.24 and the continuations of 8.3:
`I = ∑ I_{jk}`, `I₂₁(x) = 0` for `x ≥ 1`, and each pair `𝓜f_j(1 − z)`, `𝓜h_k(z)` converges
absolutely in the domain `D_{jk}` of DLMF Table 2.5.2. If `I_{jk}` has the Parseval
representation 2.5.33 at `p_{jk} ∈ D_{jk}` and 2.5.34 holds for some `q_{jk} > p_{jk}`, then
2.5.35 holds with `E_{jk}(x) = o(x^{−q_{jk}})` as `x → +∞`.

*Needs:* 8.1, 8.2, 8.3.

### 8.5 Laplace transforms with a small parameter

DLMF 2.5.37–2.5.44. Let `h` be locally integrable on `(0, ∞)` and satisfy 2.5.18 with `κ = 0`
(including `Re β_n → ∞`, so that the first sum below is finite) and 2.5.20 with `c > −1`, and
`𝓛h(ζ) = ∫₀^∞ h(t) e^{−ζt} dt`. Prove the exact identity 2.5.43 for every integer `l ≥ 2` and
sufficiently small `0<δ<1`, chosen so that the line `Re z = l-δ` contains no poles and all
poles occurring in the residue sums lie strictly to its left, with the residues computed by
`TauCeti.Contour.residue`, the continued transforms of 8.3, and the remainder `O(ζ^{l−δ−1})`
as `ζ → 0+`. If no `β_n` is a positive integer, deduce 2.5.44 in the form: for every real `L`,

```text
𝓛h(ζ) − ∑_{n : Re β_n < L + 1} b_n Γ(1 − β_n) ζ^{β_n − 1} − ∑_{n < L} (−ζ)ⁿ/n! · 𝓜h(n + 1)
    = O(ζ^L)    as ζ → 0+,
```

with `𝓜h(n + 1)` the continued transform.

*Needs:* 8.1, 8.2, 8.3; ZerosOfLFunctions §1.3 for the decay of `Γ` on vertical lines;
ContourIntegration `TauCeti.Contour.residue`; Mathlib `Complex.digamma`.

### 8.6 The Gamma function on vertical strips

For every real `u ≤ v` and `η > 0` there are `C > 0` and `K : ℕ` such that
`|Γ(x + iy)| ≤ C (1 + |y|)^K e^{−π|y|/2}` whenever `u ≤ x ≤ v` and `|x + iy + n| ≥ η` for every
`n : ℕ` (`exists_norm_Gamma_le`). Deduce the cases used elsewhere:
- all heights on a closed strip in `Re z > 0`;
- all heights on a fixed line `Re z = x` with `x ∉ {0, −1, −2, …}`;
- `|y| ≥ 1` on any bounded strip;
- `Complex.VerticalIntegrable` for `Γ` and for `Γ` times `e^{θ|y|}` with `θ < π/2`, on every
  line `Re z = x` with `x ∉ {0, −1, −2, …}`.

Route: ZerosOfLFunctions §1.3 (DLMF 5.11.9) for large `|y|`, after exponentiating its bounded
error; continuity of `Γ` off its poles and compactness for bounded `|y|`.

*Needs:* ZerosOfLFunctions §1.3; Mathlib `Complex.Gamma` and its continuity off the poles.

### 8.7 Exponential Mellin inversion

The Cahen–Mellin integral. For real `c > 0` and `Re w > 0`, `y ↦ Γ(c + iy) w^{−c−iy}` is
integrable and `∫_ℝ Γ(c + iy) w^{−c−iy} dy = 2π e^{−w}`, with the principal power
(`integral_Gamma_mul_cpow_neg`). Route: Mathlib's `mellinInv_mellin_eq` for `x ↦ e^{−x}` (with
`Complex.GammaIntegral_eq_mellin`) at real `w > 0`, then the identity theorem in `w`, with locally
uniform domination from 8.6 (`|w^{−iy}| = e^{y arg w}` and `|arg w| < π/2`).

*Needs:* 8.6; Mathlib `mellinInv_mellin_eq`, `Complex.GammaIntegral_eq_mellin` and the identity
theorem.

### Examples

- DLMF 2.5.45–2.5.48, for 8.5: for `h(t) = 1/(1 + t)`, the residues 2.5.46–2.5.47 and, for every
  `n`, `∫₀^∞ e^{−ζt}/(1 + t) dt − ∑_{k<n} (−log ζ + ψ(k + 1)) ζ^k/k! = O(ζⁿ log(1/ζ))` as
  `ζ → 0+`.
- 8.2 for `F(t) = 1/(t(1 − t))`, `c = ½`, `d = −½`: the only pole is `0`, with residue `1`; the
  integral on `Re t = ½` is `∫ dy/(¼ + y²) = 2π`, and the integral on `Re t = −½` is `0`
  (shift it to `−∞`, where `F = O(|t|^{−2})`, past no further poles).
- 8.6 on the line `x = ½`: `|Γ(½ + iy)|² = π/cosh(πy)`, so the bound holds with `K = 0` and
  `C = √(2π)`.
- 8.7 at `w = 1`: `∫_ℝ Γ(c + iy) dy = 2π/e` for every `c > 0`.
- The checks of 8.3.

### Dependencies

Layer 1 and 4.1; Mathlib `mellin`, `mellinInv`, `mellinInv_mellin_eq`,
`mellin_differentiableAt_of_isBigO_rpow`, `Complex.digamma`, the rectangle Cauchy theorem; the
residue API of ContourIntegration; ZerosOfLFunctions §1.3 (through 8.6) for the decay of `Γ` on
vertical lines.

## Layer 9: distributional methods

The results are stated intrinsically, as identities and bounds between integrals. The
distributions of DLMF §2.6 (the space of rapidly decreasing test functions and the distributions
2.6.11–2.6.16) are a proof route, not part of the statements.

### 9.1 The Beta-type integral

DLMF 2.6.4. For `Re α > 0`, `Re β > 0` and `x > 0`,
`∫₀^∞ t^{α−1}(x + t)^{−α−β} dt = Γ(α)Γ(β)/Γ(α+β) · x^{−β}`. The substitution `t = xu` reduces it
to `x = 1`, where the real case is Tau Ceti's `TauCeti.integral_rpow_mul_one_add_rpow`; the
identity theorem in `α` and `β` gives the complex case.

*Needs:* Tau Ceti `TauCeti.integral_rpow_mul_one_add_rpow`; Mathlib `Complex.betaIntegral`,
`Complex.Gamma` and the identity theorem.

### 9.2 Stieltjes transforms

DLMF 2.6.8–2.6.30. Let `f` be locally integrable on `[0, ∞)` with
`f(t) = ∑_{s<n} a_s t^{−s−α} + f_n(t)`, `f_n(t) = O(t^{−n−α})` as `t → ∞`, for every `n`, where
`0 < α ≤ 1`. For `z` in the slit plane:
- if `0 < α < 1`, the exact identity 2.6.27 holds (`stieltjes_eq`), with `R_n` as in 2.6.30 and
  `(s − 1)! c_s = (−1)^s 𝓜f(s)`, where `𝓜f(s) = mellinContAtTop f a (k ↦ k + α) n s`;
- if `α = 1`, the exact identity 2.6.28 holds, with
  `d̃_s = lim_{z→s+1} (𝓜f(z) + a_s/(z − s − 1))` (2.6.29), the continued transform of 8.3;
- `R_n(z) = O(|z|^{−n−α})` for `0 < α < 1`, and `O(|z|^{−n−1} log |z|)` for `α = 1`, as
  `z → ∞` in `|ph z| ≤ π − δ`.

*Needs:* 8.3, 9.1.

### 9.3 Fractional integrals

DLMF 2.6.33–2.6.47. With `I^μ f(x) = Γ(μ)⁻¹ ∫₀^x (x − t)^{μ−1} f(t) dt` (`μ > 0`), `f` as in 9.2
and moreover continuous on `(0, ∞)`, and the repeated integrals `f_{n,0} = f_n`,
`f_{n,j}(t) = (−1)^j/(j − 1)! · ∫_t^∞ (τ − t)^{j−1} f_n(τ) dτ` for `1 ≤ j ≤ n` (compare 2.6.15;
the decay `f_n = O(t^{−n−α})` guarantees convergence in this range and not beyond it, and this
is the range used by 2.6.47). Local integrability alone does not suffice: for `0 < μ < 1` a
locally integrable `f` with a singularity `|t − 1|^{−3/4}` makes `I^{1/4} f(1)` diverge. Under
these hypotheses the integrals `I^μ f(x)` and `I^μ(t^{n−j} f_{n,j})(x)` converge absolutely for
every `x > 0`, and the exact identities 2.6.45 (`0 < α < 1`) and 2.6.46 (`α = 1`) hold for every
`x > 0`, with `δ_n` as in 2.6.47 and `c_s`, `d_s` as in 9.2 and 2.6.21. Reciprocal Gamma factors
are `(Gamma _)⁻¹`, which vanish at the poles; with this reading the identities hold for every
`μ > 0`, integers included.

*Needs:* 8.3, 9.2; Mathlib Fubini.

### 9.4 Regularization

DLMF 2.6.54–2.6.62. Let `f` be locally integrable and `h` continuous on `(0, ∞)` (so that
`t ↦ f(t) h(xt)` is integrable on compact subsets of `(0, ∞)` for every `x > 0`; two locally
integrable functions need not have this property), with, for every `n`,
`f = ∑_{s<n} a_s t^{s+α−1} + f_n`, `f_n(t) = O(t^{n+α−1})` as `t → 0+`, and
`h = ∑_{s<n} b_s t^{−s−β} + h_n`, `h_n(t) = O(t^{−n−β})` as `t → ∞`, where `0 < α, β ≤ 1` and
`α ≠ β`; and with `h(t) = O(t^{−c})` as `t → 0+` for some `c < α`, and `f(t) = O(t^{−ρ})` as
`t → ∞` for some `ρ > 1 − β`. Then for every `x > 0` and `n` both integrals below converge
absolutely and

```text
∫₀^∞ f(t) h(xt) dt = ∑_{j<n} a_j 𝓜h(j + α) x^{−j−α} + ∑_{k<n} b_k 𝓜f(1 − k − β) x^{−k−β}
                     + ∫₀^∞ f_n(t) h_n(xt) dt,
```

with the continued transforms `𝓜h = mellinContAtTop h b (k ↦ k + β) n` and
`𝓜f = mellinContAtZero f a (k ↦ k + α − 1) n`; and the last integral is `O(x^{−n−min(α,β)})` as
`x → +∞`.

*Needs:* 8.3; Mathlib Fubini and integration by parts.

### Examples

- DLMF 2.6.1–2.6.7, for 9.2: for `f(t) = (1 + t)^{−1/3}` the expansion 2.6.7, including its
  second series, and the failure of the formal expansion 2.6.6.
- 9.1 at `α = β = 1`: `∫₀^∞ (x + t)^{−2} dt = x⁻¹`; at `α = β = ½`, `x = 1`:
  `∫₀^∞ t^{−1/2}(1 + t)⁻¹ dt = Γ(½)²/Γ(1) = π`.

### Dependencies

Layer 1 and 8.3; Tau Ceti `TauCeti.integral_rpow_mul_one_add_rpow`; Mathlib `Complex.betaIntegral`,
`Complex.Gamma`, Fubini and integration by parts.

## Layer 10: linear differential equations in the complex domain

The equation is `w″ + f(z) w′ + g(z) w = 0` (DLMF 2.7.1).

### 10.1 Volterra integral equations

Olver (1997), Chapter 6, §10. The existence and error-bound theorems of 10.4, 11.1 and 11.4 are
reductions to this result, which is stated for complex-valued functions of a real variable (in
the complex domain it is applied along paths parametrized by a real variable). Let
`−∞ ≤ a < b ≤ ∞`, let `K(x, v)` be continuous on `{a < x ≤ v < b}` with
`|K(x, v)| ≤ P(x) Q(v)` for continuous `P, Q ≥ 0`, and let `J`, `ψ` be continuous on `(a, b)`
with `Φ(x) = ∫_x^b Q|J|` and `Ψ(x) = ∫_x^b P Q |ψ|` finite for every `x ∈ (a, b)`. Then the
equation `h(x) = ∫_x^b K(x, v) (J(v) + ψ(v) h(v)) dv` has a continuous solution on `(a, b)` with
`|h(x)| ≤ P(x) Φ(x) e^{Ψ(x)}` (`exists_volterra_solution`, for `b = ∞`); it is the unique
continuous solution with `h = O(P)` on `[x, b)` for every `x`. If also `K(x, x) = 0` and
`∂K/∂x` is continuous with `|∂K/∂x (x, v)| ≤ P₁(x) Q(v)`, then `h` is `C¹` and
`|h′(x)| ≤ P₁(x) Φ(x) e^{Ψ(x)}`. When `J = ψ` and `P` is a constant `P₀`, the sharper bound
`|h(x)| ≤ e^{P₀ Φ(x)} − 1` holds. The proof is the Picard iteration, with `n`th difference
bounded by `P Φ Ψⁿ/n!`.

*Needs:* Mathlib interval integrals and dominated convergence.

### 10.2 Ordinary points

If `f` and `g` are holomorphic on the disc `|z − z₀| < r`, then for all `w₀`, `w₁` there is a
unique solution holomorphic on the disc with `w(z₀) = w₀`, `w′(z₀) = w₁`; its Taylor
coefficients satisfy the recursion obtained by equating coefficients, and the Taylor series
converges on the whole disc.

*Needs:* Mathlib `HasFPowerSeriesOnBall`, Cauchy estimates, `ODE_solution_unique` and
`IsPicardLindelof`.

### 10.3 Regular singularities

DLMF 2.7.2–2.7.6. Let `(z − z₀) f(z) = ∑ f_s (z − z₀)^s` and `(z − z₀)² g(z) = ∑ g_s (z − z₀)^s`
on `0 < |z − z₀| < r`, with indicial polynomial `Q(α) = α(α − 1) + f₀α + g₀` and roots `α₁`,
`α₂`, `Re α₁ ≥ Re α₂`. On the slit punctured disc (`z − z₀ ∈ slitPlane`, `|z − z₀| < r`,
principal powers and logarithm):
- for each root `ρ` with `Q(ρ + s) ≠ 0` for all `s ≥ 1` (always `ρ = α₁`, and `ρ = α₂` when
  `α₁ − α₂ ∉ ℕ`), the coefficients of 2.7.5 with `a₀ = 1` give a series convergent on
  `|z − z₀| < r` and the solution `(z − z₀)^ρ ∑ a_s (z − z₀)^s` (2.7.4;
  `regularSingular_solution`);
- if `α₁ − α₂ = N ∈ ℕ`, there is a solution of the form 2.7.6,
  `(z − z₀)^{α₂} ∑_{s≠N} b_s (z − z₀)^s + c w₁(z) log(z − z₀)`, with the series convergent on
  the disc, normalized by `c = 1` when `N = 0` and by `b₀ = 1` when `N ≥ 1` (the coefficient
  `b_N` is omitted); its coefficients are determined by the equation;
- the two solutions have nonvanishing Wronskian.

*Needs:* 10.2; Mathlib `HasFPowerSeriesOnBall`, Cauchy estimates and `Complex.log`.

### 10.4 Irregular singularity of rank one at infinity

DLMF 2.7.7–2.7.18. Let `f(z) = ∑ f_s z^{−s}`, `g(z) = ∑ g_s z^{−s}` converge for `|z| > a`, and
let the roots `λ₁ ≠ λ₂` of `λ² + f₀λ + g₀` (2.7.9), `μ_j` (2.7.10) and `a_{s,j}` (2.7.11,
`a_{0,j} = 1`) define the formal solutions 2.7.8. Work in logarithmic coordinates: a solution is
a function `W` on `{ζ | log a < Re ζ}` solving `W″ + (e^ζ f(e^ζ) − 1) W′ + e^{2ζ} g(e^ζ) W = 0`,
the equation of `w(e^ζ) = W(ζ)`. Fix `ℓ = Complex.log (λ₂ − λ₁)` and write
`((λ₂ − λ₁) z)^{μ_j} = exp(μ_j (ζ + ℓ))`. Prove:
- **existence and uniqueness** (2.7.14–2.7.16; `exists_rankOne_solution` for `j = 1`): there are
  unique solutions `W₁`, `W₂` with
  `W_j(ζ) ∼ exp(λ_j e^ζ) exp(μ_j(ζ + ℓ)) ∑ a_{s,j} e^{−sζ}`, the remainder after `N` terms being
  `O(|exp(λ_j e^ζ + μ_j(ζ + ℓ))| e^{−N Re ζ})`, as `Re ζ → ∞` with
  `−3π/2 + δ ≤ Im(ζ + ℓ) ≤ 3π/2 − δ` (`j = 1`), respectively `−π/2 + δ ≤ Im(ζ + ℓ) ≤ 5π/2 − δ`
  (`j = 2`), for every `δ > 0`; and they are linearly independent;
- **Stokes multipliers** (2.7.17): there are constants `C₁`, `C₂` with
  `W₁(ζ) = e^{2πiμ₁} W₁(ζ − 2πi) + C₁ W₂(ζ)` and `W₂(ζ) = e^{−2πiμ₂} W₂(ζ + 2πi) + C₂ W₁(ζ)`;
- **late coefficients** (2.7.12–2.7.13, 2.7.18): with `Λ₁ = −i e^{(μ₂−μ₁)πi} C₁/(2π)` and
  `Λ₂ = i C₂/(2π)`, for every `J`, as `s → ∞`,

```text
a_{s,1} − Λ₁ (λ₁ − λ₂)^{−s} ∑_{j<J} a_{j,2} (λ₁ − λ₂)^j Γ(s + μ₂ − μ₁ − j)
    = O(|λ₁ − λ₂|^{−s} |Γ(s + μ₂ − μ₁ − J)|),
```

  and symmetrically for `a_{s,2}`. Consequently, if `Λ₁ ≠ 0` then `a_{s,1}` grows factorially
  and `∑ a_{s,1} z^{−s}` diverges for every `z`, and if that series terminates then `Λ₁ = 0`;
  symmetrically for `j = 2`. When `Λ_j = 0` the estimate says only that `a_{s,j}` is smaller
  than every term of the factorial scale: the series may then converge without terminating, and
  nothing about termination follows.

*Needs:* 1.1, 10.1, 10.2; Mathlib's Cauchy integral formula and `Complex.Gamma`.

### 10.5 Fabry's transformation

DLMF 2.7.19. If `f₀² = 4g₀`, then `W(t) = e^{f₀t²/2} w(t²)` solves `W″ + F(t) W′ + G(t) W = 0`
on `|t| > √a`, with `F(t) = 2t (f(t²) − f₀) − 1/t` and
`G(t) = 4t² (g(t²) − ½ f₀ f(t²) + ¼ f₀²)`, both convergent series in `t^{−1}`; the constant terms
are `F₀ = 0`, `G₀ = 4g₁ − 2f₀f₁`, and `G₁ = 0`. Hence either `G₀ ≠ 0`, and the characteristic
equation `λ² + G₀ = 0` of the new equation has unequal roots, or `G₀ = 0`, and `t = ∞` is a
regular singularity of the new equation.

*Needs:* 10.3, 10.4.

### Examples

- 10.3 for `f = 0`, `g(z) = −2z^{−2}` at `z₀ = 0`: the indicial roots are `2` and `−1`
  (`N = 3`); the solution for `ρ = 2` is `z²` (all `a_s = 0` for `s ≥ 1`), and the second
  solution `z^{−1}` has `c = 0`.
- 10.4 for `f(z) = −1 + 2z^{−2}` and `g(z) = −z^{−2} − 2z^{−3} + z^{−4}`: the characteristic
  roots are `0` and `1`, `μ₁ = μ₂ = 0`, the solutions are `exp(1/z)` and `exp(z + 1/z)`, both
  normalized formal series are the convergent nonterminating series `∑ z^{−s}/s!`, and
  `C₁ = C₂ = 0`.
- 10.1 with `K = 0`: the solution is `h = 0`, and the bound is `0 ≤ P Φ e^Ψ`.

### Dependencies

Mathlib power series (`HasFPowerSeriesOnBall`), Cauchy estimates, `ODE_solution_unique` and
`IsPicardLindelof` (for 10.2, through the real parametrization of segments), `Complex.log`,
`Complex.Gamma`. The rank-one theory applies 10.1 to the Volterra equations of Olver (1997,
Chapter 7, §2) along progressive paths, and uses the Cauchy integral formula; the
late-coefficient theorem uses Olver (1994).

## Layer 11: the Liouville–Green approximation and equations with a large parameter

### 11.1 The Liouville–Green theorem

DLMF 2.7.20–2.7.25. On an open interval `(a₁, a₂)` with `−∞ ≤ a₁ < a₂ ≤ ∞`, let `f` be positive
and `C²`, `g` continuous, `c ∈ (a₁, a₂)`, and `ξ(x) = ∫_c^x f^{1/2}`. Put
`Φ = f^{−1/4} (f^{−1/4})″ − g f^{−1/2}` and `V_j(x) = |∫_{a_j}^x |Φ||` (2.7.25). If `Φ` is
integrable on `(a₁, x]` for every `x` (respectively on `[x, a₂)` for every `x`), there is a `C²`
solution `w₁` (respectively `w₂`) of `w″ = (f + g) w` of the form 2.7.21–2.7.22,
`w_{1,2}(x) = f^{−1/4}(x) exp(±ξ(x)) (1 + ε_{1,2}(x))`, with
`|ε_j(x)|, ½ f^{−1/2}(x) |ε_j′(x)| ≤ exp(½ V_j(x)) − 1` (2.7.23; `liouvilleGreen_recessive` for
`w₂` with `a₂ = ∞`).

*Needs:* 10.1; Mathlib's fundamental theorem of calculus.

### 11.2 Recessive and dominant solutions

DLMF 2.7.26–2.7.30. If `∫_{a₁}^{a₂} |Φ| < ∞`, then `w₁ ∼ f^{−1/4} e^{ξ}` as `x → a₁+` and
`w₂ ∼ f^{−1/4} e^{−ξ}` as `x → a₂−`. If `ξ → −∞` as `x → a₁+`, then `w₁` is the unique solution
with its property; if `ξ → +∞` as `x → a₂−`, then `w₂` is the unique solution with its property.
Without unboundedness there is no uniqueness: on `(0, 1)` with `f = 1`, `g = 0`, every
`e^{x−c} + C sinh x` is `∼ e^{x−c}` as `x → 0+`. If `ξ` is unbounded at both ends, there are
moreover solutions `w₃ ∼ f^{−1/4} e^{ξ}` as `x → a₂−` and `w₄ ∼ f^{−1/4} e^{−ξ}` as `x → a₁+`,
not unique, with `w₁/w₄ → 0` as `x → a₁+` (2.7.30) and `w₂/w₃ → 0` as `x → a₂−`.

*Needs:* 11.1; Tau Ceti `TauCeti.wronskian_eq_of_hasDerivAt`.

### 11.3 The Liouville transformation

DLMF 2.8.1–2.8.5. If `z = z(ξ)` is `C³` on an interval with `ż > 0` and `w` solves
`d²w/dz² = (u² f(z) + g(z)) w`, then `W = ż^{−1/2} w` solves 2.8.3 with `ψ` given by 2.8.4.
With `ż² f(z) = 1`, `ξ = ∫ f^{1/2}` (Case I, 2.8.5), the transformed equation is
`d²W/dξ² = (u² + ψ(ξ)) W` (2.8.10).

*Needs:* Mathlib's chain rule.

### 11.4 Case I: no transition points

DLMF 2.8.10–2.8.13, on a real interval `Δ = (b₁, b₂)` with `ψ` `C^∞` on `Δ` and `u → +∞`. Let
`A₀ = 1` and let `A_{s+1}` be any `C^∞` functions with `A_{s+1}′ = −½ A_s″ + ½ ψ A_s` (2.8.13,
the constants of integration being arbitrary). Fix `α₁, α₂ ∈ Δ`, and let `Δ₁ = [α₁, b₂)` and
`Δ₂ = (b₁, α₂]` (the regions `Δ_j(α_j)` of DLMF for real `ξ`). If `∫_{Δ_j} |A₁′|` and
`∫_{Δ_j} |A_n′|` are finite, there are solutions `W_{n,1}(u, ξ)` and `W_{n,2}(u, ξ)` with
`e^{−uξ} W_{n,1} − ∑_{s<n} A_s(ξ) u^{−s} = O(u^{−n})` uniformly for `ξ ∈ Δ₁`
(`exists_caseI_solution`), and `e^{uξ} W_{n,2} − ∑_{s<n} (−1)^s A_s(ξ) u^{−s} = O(u^{−n})`
uniformly for `ξ ∈ Δ₂`. The expansions differentiate:
`e^{−uξ} ∂_ξW_{n,1} − ∑_{s<n} (u A_s + A_s′) u^{−s} = O(u^{1−n})` uniformly on `Δ₁`, and
`e^{uξ} ∂_ξW_{n,2} − ∑_{s<n} (−1)^s (−u A_s + A_s′) u^{−s} = O(u^{1−n})` uniformly on `Δ₂`.
Uniformity is along `𝓟 Δ_j ×ˢ atTop`, as pinned.

*Needs:* 1.1, 10.1, 11.3; Mathlib Grönwall `norm_le_gronwallBound_of_norm_deriv_right_le`.

### Examples

- DLMF 2.7.31–2.7.34, for 11.2: on `(1, ∞)`, `w″ = (x + log x) w` has a recessive solution
  `w₂(x) ∼ x^{−1/4−√x} exp(2x^{1/2} − (2/3)x^{3/2})` and a dominant solution
  `w₃(x) ∼ x^{−1/4+√x} exp((2/3)x^{3/2} − 2x^{1/2})` as `x → +∞`.
- 11.1 for `f = 1`, `g = 0`: `Φ = 0`, `ε = 0`, and `w₂ = e^{−(x−c)}` exactly.
- 11.4 for `ψ = 0`: `A_s = 0` for `s ≥ 1` is admissible, and `W_{n,1} = e^{uξ}` exactly.

### Dependencies

Layer 1 and 10.1; Mathlib `ODE_solution_unique`, `IsPicardLindelof`, Grönwall's inequality
`norm_le_gronwallBound_of_norm_deriv_right_le`, and the fundamental theorem of calculus; Tau
Ceti's Wronskian lemmas `TauCeti.wronskian_eq_of_hasDerivAt`.

## Layer 12: difference equations

The equation is `w(n + 2) + f(n) w(n + 1) + g(n) w(n) = 0` for `n ∈ ℕ` (DLMF 2.9.1), with
`f(n) ∼ ∑ f_s n^{−s}` and `g(n) ∼ ∑ g_s n^{−s}` as `n → ∞` (Poincaré expansions along `atTop`
on `ℕ`) and `g₀ ≠ 0`. Solutions are sequences `ℕ → ℂ`; they form a two-dimensional space,
parametrized by `(w(0), w(1))`.

The asymptotic statements below assume in addition `g(n) ≠ 0` for every `n`, so that the
recurrence can also be run backwards and every solution on a tail `n ≥ n₀` extends uniquely to a
solution on `ℕ`. Without it they fail: for `f(0) = g(0) = 0` and `f(n) = −3`, `g(n) = 2` for
`n ≥ 1` (roots `1`, `2`), every solution has `w(2) = 0`, so no solution has a nonzero constant
tail, and `w = (1, 0, 0, …)` is a nonzero solution. The general case is the **tail form**: since
`g₀ ≠ 0` there is `n₀` with `g(n) ≠ 0` for `n ≥ n₀`, and every statement below holds for the
solutions of the equation for `n ≥ n₀` (sequences on `ℕ` satisfying it for `n ≥ n₀`, two of them
identified when they agree for `n ≥ n₀`); prove this form too, as the case of the shifted
equation `n ↦ n + n₀`, whose coefficients again have Poincaré expansions in `n^{−1}`.

The summation estimates are built here (Wong and Li 1992), as the discrete analogue of 10.1: for
`h(n) = ∑_{m>n} K(n, m) (J(m) + ψ(m) h(m))` with `|K(n, m)| ≤ P(n) Q(m)`,
`Φ(n) = ∑_{m>n} Q|J|` and `Ψ(n) = ∑_{m>n} P Q |ψ|` finite, there is a solution with
`|h(n)| ≤ P(n) Φ(n) e^{Ψ(n)}`, unique among solutions with `h = O(P)`.

### 12.1 Distinct characteristic roots

DLMF 2.9.3–2.9.8. If `f₀² ≠ 4g₀`, with `ρ_j` the roots of 2.9.5, `α_j` as in 2.9.6 and `a_{s,j}`
as in 2.9.7 (`a_{0,j} = 1`), there are solutions with
`w_j(n) − ρ_jⁿ n^{α_j} ∑_{s<N} a_{s,j} n^{−s} = O(|ρ_j|ⁿ n^{Re α_j − N})` for every `N`
(`exists_difference_solution`), and they are linearly independent. If `|ρ₂| > |ρ₁|`, or
`|ρ₂| = |ρ₁|` and `Re α₂ > Re α₁`, then `w₁` is recessive (`w₁/w → 0` for every solution `w`
independent of `w₁`) and is unique up to a constant factor; when `|ρ₁| = |ρ₂|` and
`Re α₁ = Re α₂`, both solutions are unique.

*Needs:* 1.1 and the summation estimates of this layer's introduction.

### 12.2 Coincident characteristic roots

DLMF 2.9.9–2.9.13. If `f₀² = 4g₀` with common root `ρ`: when `2g₁ ≠ f₀f₁`, there are solutions
2.9.9 with `κ` and `α` as in 2.9.10, `c₀ = 1` and the higher `c_s` determined by formal
substitution (the expansion is in powers of `n^{−1/2}`); when `2g₁ = f₀f₁`, with `α₁`, `α₂` the
roots of 2.9.11 labelled so that `Re α₁ ≤ Re α₂`, there are solutions 2.9.12 if `α₂ − α₁ ∉ ℤ`,
and solutions 2.9.12 (`j = 1`) and 2.9.13 if `α₂ − α₁ ∈ ℕ`, with the normalizations stated
there. With this labelling the two alternatives exhaust the case.

*Needs:* 12.1 and the summation estimates of this layer's introduction.

### Examples

- 12.1 for `w(n + 2) − 3w(n + 1) + 2w(n) = 0`: `ρ₁ = 1`, `ρ₂ = 2`, `α₁ = α₂ = 0` by 2.9.6, every
  `a_{s,j}` with `s ≥ 1` vanishes, and the solutions are `1` and `2ⁿ`; `w₁ = 1` is recessive.
- The counterexample above, for the hypothesis `g(n) ≠ 0`.

### Dependencies

Layer 1; Mathlib `Finset` sums, `Real.rpow`.

## Layer 13: sums and sequences

### 13.1 Euler–Maclaurin

DLMF 2.10.1. For integers `a < n`, `m ≥ 1` and `f` `C^{2m}` on `[a, n]`, with derivatives taken
within `[a, n]` (`sum_Icc_eq_eulerMaclaurin`):

```text
∑_{j=a}^n f(j) = ∫_a^n f + ½f(a) + ½f(n) + ∑_{s=1}^{m−1} B_{2s}/(2s)! (f^{(2s−1)}(n) − f^{(2s−1)}(a))
                 + ∫_a^n (B_{2m} − B̃_{2m}(x))/(2m)! f^{(2m)}(x) dx.
```

*Needs:* Mathlib `bernoulliFun`, `hasDerivAt_bernoulliFun`, `bernoulliFun_eq_integral` and
integration by parts.

### 13.2 Abel–Plana

DLMF 2.10.2. Let `a < n` be integers and let `f` be holomorphic on the open strip
`a < Re z < n` and continuous on its closure, with `f(z) = o(e^{2π|Im z|})` as `Im z → ±∞`
uniformly in the strip, `f` real on `[a, n]`, and `y ↦ Im f(a + iy)/(e^{2πy} − 1)` and
`y ↦ Im f(n + iy)/(e^{2πy} − 1)` integrable on `(0, ∞)`. Prove:
- the exact formula (`sum_Icc_eq_abelPlana`)

```text
∑_{j=a}^n f(j) = ∫_a^n f + ½f(a) + ½f(n) − 2 ∫₀^∞ Im f(a + iy)/(e^{2πy} − 1) dy
                 + 2 ∫₀^∞ Im f(n + iy)/(e^{2πy} − 1) dy;
```

- if moreover `f^{(2m)}` is continuous on the closed strip, the expansion of the last integral
  as `∑_{s=1}^m B_{2s}/(2s)! f^{(2s−1)}(n)` with remainder
  `2(−1)^m/(2m)! ∫₀^∞ Im f^{(2m)}(n + iϑ y) y^{2m}/(e^{2πy} − 1) dy`, where `ϑ = ϑ(y) ∈ (0, 1)`
  is the Lagrange intermediate point of Taylor's theorem in `y`; in particular the remainder is
  bounded by `2/(2m)! ∫₀^∞ sup_{0≤ϑ≤1} |Im f^{(2m)}(n + iϑy)| y^{2m}/(e^{2πy} − 1) dy`. Together
  these give DLMF 2.10.2.

*Needs:* Mathlib's Cauchy theorem on rectangles and Taylor's theorem.

### 13.3 Examples of Euler–Maclaurin

DLMF 2.10.3–2.10.8.
- **2.10.3–2.10.6**: for `S(n) = ∑_{j=1}^n j log j` and every `m ≥ 2`, the expansion 2.10.4 with
  `R_m` as in 2.10.5; `R_m(n)` has the sign of the `s = m` term of 2.10.4 and is bounded by it in
  absolute value; and `C = (γ + log 2π)/12 − ζ′(2)/(2π²) = 1/12 − ζ′(−1)`, with Mathlib's
  `riemannZeta` and `Real.eulerMascheroniConstant` (the limit form is `tendsto_sum_mul_log_sub`).
- **2.10.7**: for real `α ≠ −1`,
  `∑_{j=1}^{n−1} j^α ∼ ζ(−α) + n^{α+1}/(α+1) ∑ C(α+1, s) B_s n^{−s}`, a generalized expansion
  with respect to `n^{α+1−s}` and the constant term, with `C(α+1, s)` the binomial coefficient
  `Ring.choose`; when truncated at `s = 2m − 1` with `m ≥ (α + 1)/2`, the remainder is bounded by
  the first neglected term and has its sign.
- **2.10.8**: `∑_{j=1}^{n−1} 1/j ∼ log n + γ − 1/(2n) − ∑_{s≥1} B_{2s}/(2s) n^{−2s}`, with the
  same remainder property.

*Needs:* 1.1, 13.1; Mathlib `riemannZeta`, `riemannZeta_one_sub`, `Real.eulerMascheroniConstant`,
`Real.tendsto_harmonic_sub_log` and `Ring.choose`.

### 13.4 Summation by parts

DLMF 2.10.9–2.10.18. The identity 2.10.9–2.10.10 is Mathlib's `Finset.sum_range_by_parts`.
**Example**: for real `α` and `β` with `e^{iβ} ≠ 1`, prove 2.10.12–2.10.17 and the approximation
`∑_{j=1}^{n−1} e^{ijβ} j^α = e^{inβ}/(e^{iβ} − 1) · n^α + O(n^{α−1}) + O(1)` (2.10.18).

*Needs:* Mathlib `Finset.sum_range_by_parts`.

### 13.5 Entire functions defined by power series

DLMF 2.10.19–2.10.24. For the series `∑_j x^j/(j!)³`, prove the contour identities
2.10.20–2.10.23 and `∑_j x^j/(j!)³ ∼ exp(3x^{1/3}) / (2π √3 x^{1/3})` as `x → +∞`
(`IsEquivalent`). The series is written out; no hypergeometric function is introduced.

*Needs:* 5.4, 5.5; ZerosOfLFunctions §1.2; Mathlib `circleIntegral`.

### 13.6 Darboux's method

DLMF 2.10.25–2.10.32. For `f` holomorphic on `0 < |z| < r`, the Laurent coefficient is Tau
Ceti's `f_n = TauCeti.circleLaurentCoeff f 0 ρ n = (2πi)⁻¹ ∮_{|z|=ρ} z^{−n−1} f(z) dz` for any
`ρ ∈ (0, r)`, independent of `ρ` by
`TauCeti.circleLaurentCoeff_eq_of_differentiable_on_annulus_off_countable`. Let `g` be holomorphic
on `0 < |z| < r` (the comparison function).
- **2.10.29** (`tendsto_circleLaurentCoeff_sub`): if `f − g` extends continuously to `0 < |z| ≤ r`,
  then `f_n = g_n + o(r^{−n})` as `n → ±∞` (along `cofinite` on `ℤ`).
- **(b′), 2.10.30**: the same holds if `f − g` extends continuously to the circle `|z| = r`
  except at finitely many points `z_j`, near each of which `f − g = O(|z − z_j|^{σ_j − 1})` with
  `σ_j > 0`.
- **2.10.31–2.10.32**: if the extension of `f − g` is `m` times continuously differentiable on
  `|z| = r`, or if `f^{(m)} − g^{(m)} = O(|z − z_j|^{σ_j−1})` near finitely many exceptional
  points `z_j` (`σ_j > 0`) with the `m`-th derivative continuous elsewhere on the circle, then
  `f_n = g_n + o(r^{−n} |n|^{−m})`.

**Checks.**

- For `f(z) = 1/(1 − z)` on `0 < |z| < 1`: `TauCeti.circleLaurentCoeff f 0 ρ n = 1` for `n ≥ 0`
  and `0` for `n < 0`, for every `ρ ∈ (0, 1)`.
- For `f(z) = 1/(1 − z) + 1/(2 − z)`, `g(z) = 1/(1 − z)` and `r = 1`: `f − g = 1/(2 − z)` is
  continuous on `|z| ≤ 1`, and `f_n − g_n = 2^{−n−1}` for `n ≥ 0` and `0` for `n < 0`, which is
  `o(1)` as `n → ±∞`, as 2.10.29 says.

*Needs:* Tau Ceti's `TauCeti.circleLaurentCoeff` with
`TauCeti.circleLaurentCoeff_eq_of_differentiable_on_annulus_off_countable`,
`TauCeti.circleLaurentCoeff_add` and `TauCeti.norm_circleLaurentCoeff_le`; Mathlib's
Riemann–Lebesgue lemma `tendsto_integral_exp_inner_smul_cocompact`.

### 13.6a The meromorphic case

Flajolet and Sedgewick (2009), Theorem IV.10, p. 258.
Let `r > 0`, let `z_1, …, z_K` be distinct points with `0 < |z_i| < r`, and let `f` be holomorphic
on `|z| < r` except at the `z_i`, where it is meromorphic (`MeromorphicAt`) with a pole of order
`m_i ≥ 1` and principal part `∑_{j=1}^{m_i} c_{i,j} (z − z_i)^{−j}`. Let `g` be the sum of these
principal parts. Let `f_n = f^{(n)}(0)/n!` (`n ≥ 0`) be the Taylor coefficients of `f` at `0`;
they are the coefficients `TauCeti.circleLaurentCoeff f 0 ρ n` of 13.6 for
`0 < ρ < min_i |z_i|`. Prove that there are polynomials `Π_i` of degree `m_i − 1` such that for
every `r′ ∈ (0, r)` there is `M` with

```text
| f_n − ∑_{i=1}^K Π_i(n) z_i^{−n} | ≤ M r′^{−n}    (n ≥ 0),
```

the main term `∑_{i=1}^K Π_i(n) z_i^{−n}` being the `n`-th Taylor coefficient of `g` at `0`. This
is Darboux's method with `g` as comparison function when the singularities are poles strictly
inside the disc on which `f − g` is holomorphic: the error is `O(r′^{−n})` for every `r′ < r`,
whereas 13.6, applied on the circle of radius `d = min_i |z_i|` through the nearest pole, gives
`o(d^{−n})`.

Route: the principal part at each `z_i` is supplied by
`TauCeti.Contour.exists_laurent_data_of_meromorphicAt`. By removable singularities `f − g` extends
to a function holomorphic on `|z| < r`, and Cauchy's estimate on the circle `|z| = r′`
(`norm_cauchyPowerSeries_le`) bounds its `n`-th Taylor coefficient by `M r′^{−n}`. The `n`-th
Taylor coefficient of `g` at `0` is `∑_i Π_i(n) z_i^{−n}` with `Π_i` of degree `m_i − 1`, by the
binomial series, that is by `n` differentiations of the powers `(z − z_i)^{−j}` (`deriv_zpow`).

**Checks.**

- `f(z) = (z − w)^{−1}` with `0 < |w| < r`: `f_n = −w^{−n−1}`, so the bound holds with `M = 0`.
- `f(z) = (z − w)^{−2}`: `f_n = (n + 1) w^{−n−2}`, with `M = 0`; the factor of `w^{−n}` is a
  polynomial of degree `1 = m − 1` in `n`, not a constant.
- `f(z) = 1/(1 − z) + 1/(2 − z)`, the second check of 13.6, on `|z| < r` for any `r > 2`: the
  poles are `1` and `2`, each simple with `c_{i,1} = −1`; `f` is the sum of its principal parts,
  `f_n = 1 + 2^{−n−1}` and `M = 0`, while 13.6 with `r = 1` and `g(z) = 1/(1 − z)` gives
  `f_n − 1 = o(1)`.

*Needs:* Mathlib `norm_cauchyPowerSeries_le`, `deriv_zpow` and removable singularities; Tau Ceti
`TauCeti.Contour.exists_laurent_data_of_meromorphicAt` (the finite principal part at a meromorphic
point).

### Examples

- 13.1 for `f(x) = x²`, `a = 0`, `n = 1`, `m = 1`: both sides are `1`
  (`1/3 + 1/2 + ∫₀¹ (B₂ − B₂(x)) dx = 1/3 + 1/2 + 1/6`).
- 13.2 for `f(z) = z²`: `Im f(n + iy) = 2ny` and `∫₀^∞ y/(e^{2πy} − 1) dy = 1/24`, so the formula
  reads `∑_{j=a}^n j² = (n³ − a³)/3 + (a² + n²)/2 + (n − a)/6`.
- 13.2 for constant `f`: both integrals vanish and the formula is `n − a + 1 = (n − a) + 1`.
- The examples 13.3–13.5.

### Dependencies

Layer 1 and 5.4–5.5 (for 13.5); Tau Ceti `TauCeti.circleLaurentCoeff` and its lemmas (for
13.6); Tau Ceti `TauCeti.Contour.exists_laurent_data_of_meromorphicAt` and Mathlib
`norm_cauchyPowerSeries_le`, `deriv_zpow` and removable singularities (for 13.6a); Mathlib
`bernoulli`, `bernoulliFun` and its derivative and integral lemmas
(`hasDerivAt_bernoulliFun`, `bernoulliFun_eq_integral`), integration by parts, `riemannZeta`,
`riemannZeta_one_sub`, `Real.tendsto_harmonic_sub_log`, `circleIntegral`, the Riemann–Lebesgue
lemma; ZerosOfLFunctions §1.2 for 13.5.

## Downstream consumers

- **SpecialFunctionsParabolicCylinder** (DLMF Chapter 12) consumes Watson's lemma in sectors and
  along rotated rays with the gluing of the rotated integrals (3.3, 4.2, 4.3), the line shift with
  simple poles and its iteration (8.2), the pole-separated Gamma bound on vertical strips (8.6)
  and the exponential Mellin inversion (8.7), together with the expansion API of Layer 1. It keeps
  its particular Barnes kernels and the Gamma product identities.
- **SpecialFunctionsEiLiErfIncompleteGamma** (DLMF Chapters 6–8) consumes Layers 1–5, the Mellin
  tools of 8.1, 8.2, 8.6 and 8.7, and the difference equations of 12.1, and owns the identity
  2.5.49 and the generalized exponential integral of §2.11(ii).
- **DispersiveHarmonicAnalysis** consumes the Fourier analogue of Watson's lemma (6.1) for the
  Fourier decay of the sphere (its §5.2).
- Any special-function roadmap states its expansions through `HasAsymptoticExpansion` and takes
  its general methods from the layers here rather than restating them.

## Excluded material

The following material is not part of this roadmap; where another roadmap owns it, the owner is
named.
- **Asymptotics of named special functions**, owned by the special-function roadmaps, which
  consume this roadmap's methods. This includes the examples of DLMF Chapter 2 that are stated
  through named functions: the Bessel example 2.5.8–2.5.16, the hypergeometric remarks
  2.6.31–2.6.32 and 2.6.48–2.6.53, the Legendre example 2.10.33–2.10.36, and the identity 2.5.49
  with the exponential integral `E₁` and the generalized exponential integral of §2.11(ii)
  (2.11.5–2.11.7), which SpecialFunctionsEiLiErfIncompleteGamma owns.
- **Complex Stirling and the Gamma function on vertical lines** (DLMF 5.11), owned by
  ZerosOfLFunctions §§1.2–1.3.
- **Conditionally convergent Laplace integrals** in Watson's lemma and Laplace's method (see
  [Scope and ownership](#scope-and-ownership)).
- **Uniform expansions in terms of special functions**: the Airy-function expansions completing
  the Chester–Friedman–Ursell method (DLMF 2.4.21 and §9.12 Scorer functions), the turning-point
  and simple-pole cases and their error bounds (DLMF §§2.8(iii)–(vi)), transition points of
  difference equations (§2.9(iii)), and the coalescences of §2.4(vi) and DLMF Chapter 36.
- **Finite upper limits in Bleistein's method** (`κ < ∞` in DLMF 2.3.29), conditions on `p` and
  `q` (smoothness and growth) implying the uniform Taylor bounds on the transformed amplitude
  assumed in 7.2, and the asymptotics of Mellin transforms for large argument (§2.3(vi)).
- **Remainder theory** (DLMF §2.11): exponentially improved expansions, the Stokes phenomenon and
  Berry's error-function smoothing, hyperasymptotics, and the numerical acceleration and
  resummation of §2.11(vi).
- **Numerically satisfactory solutions** (DLMF §2.7(iv)), which is terminology rather than theorem.
- **Laplace-transform foundations** outside 4.4a: the Laplace-transform predicate and the rule for
  derivatives of primitives (ArithmeticDirichletSeriesPartII §§0.1–0.1a), pointwise inversion of
  two-sided Laplace and Mellin transforms (AnalyticNumberTheoryPartIII §7.3), and Laplace
  transforms of measures on `ℝ≥0` (Tau Ceti).
- **Neighbouring material on integrals over `ℝ^m`**: complex Gaussian integrals, the normalized
  multivariate Laplace limit under a uniform majorant and stationary phase for holomorphic phases
  on `ℂ^n` (RiemannHypothesisForDirichletLFunctions/PositivityOfDirichletSeriesWithKernels §§7.1
  and 8.1), `p`-adic stationary phase (the same roadmap, §8.2), oscillatory integrals defined by
  regularization (PseudodifferentialOperators §3.1), non-stationary phase with `L¹` norms
  (QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups §1.1, item 1.3(i)), and the quadratic
  phase on a finite-dimensional inner product space with the leading term of stationary phase and
  its uniform version (DispersiveHarmonicAnalysis §§10.1–10.2, of which 6.3 consumes §10.1).
  Degenerate critical points, Newton polyhedra and oscillation indices, and the decay of Fourier
  transforms of surface measures, are outside this roadmap.

## Prior formalization

B. Braams' [`lean-DLMF`](https://github.com/bjbraams/lean-DLMF) (Apache-2.0) formalizes DLMF on
top of Mathlib and Tau Ceti. Its directory `DLMF/AsymptoticApproximations/` states the Chapter 2
formulas, with some proofs open, and its sorry-free library `DLMFMathlib/Analysis/Asymptotics/`
provides the asymptotic-expansion API, Watson's lemma in sectors and on rotated rays, the algebra
and inversion of asymptotic power series, a Laplace saddle-point theorem, a cubic stationary point,
the Stieltjes remainder and power-sum asymptotics. This roadmap specifies the mathematics
intrinsically. It keeps that library's names `Asymptotics.IsAsymptoticScale` and
`Asymptotics.HasAsymptoticExpansion` and their argument order, so that the developments stay
interoperable. The following secondary provenance map records source counterparts.

| Layer | Counterpart in `lean-DLMF` |
|---|---|
| 1. Expansions | `DLMFMathlib/Analysis/Asymptotics/AsymptoticExpansion`, `AsymptoticInversion`; `DLMF/AsymptoticApproximations/Basics/Basic`, `Basics/OrderSymbols` |
| 2. Transcendental equations | `AsymptoticInversion`; `Basics/Transcendental` |
| 3–4. Laplace integrals | `Watson`, `WatsonSector`, `WatsonRotated`, `WatsonKernel`, `WatsonLog`; `Integrals/Basic`, `Integrals/Parts`, `Integrals/Watson` |
| 5. Laplace's method | `LaplaceSaddle`; `Integrals/Laplace` |
| 6. Stationary phase | `StationaryPhase`; `Integrals/StationaryPhase` |
| 7. Coalescing points | `Integrals/Coalescing` |
| 8. Mellin methods | `Mellin/Basic`, `Mellin/Transforms`, `Mellin/Residues`, `Mellin/SmallParameter` |
| 9. Distributions | `StieltjesRemainder`; `Distributional/Basic`, `Distributional/Stieltjes`, `Distributional/FractionalIntegrals` |
| 10–11. ODEs | `ODE/Basic`, `ODE/Singularities`, `ODE/LiouvilleGreen`, `ODE/Parameter` |
| 12. Difference equations | `ODE/Difference` |
| 13. Sums | `PowerSums`, `IntegralComparison`; `Sums/Basic`, `Sums/EulerMaclaurin`, `Sums/PowerSums`, `Sums/Darboux` |

For 4.4a, the sorry-free file `DLMF/AlgebraicAnalytic/Transforms/Laplace.lean` of `lean-DLMF`
(commit `621d29d1`) proves DLMF 1.14.20 (Bromwich inversion at points of continuity and local
bounded variation), 1.14.28 (derivatives with jumps), 1.14.31 (the convolution theorem) and the
uniqueness of continuous functions with equal transforms, all for functions of exponential growth.
4.4a assumes only absolute convergence of the Laplace integral at `σ`, states Lerch's theorem
almost everywhere and along a progression, and states the inversion at jumps.

## Scope and ownership

The roadmap is complete when Tau Ceti proves all of the following.

1. **Scales and expansions** (DLMF §2.1). The notions `IsAsymptoticScale` and
   `HasAsymptoticExpansion` with their API; Poincaré expansions at infinity and at a finite point;
   the characterization DLMF 2.1.15; uniform and generalized expansions; the algebra of asymptotic
   power series; integration (2.1.11–2.1.12) and Ritt's differentiation theorem; the Borel–Ritt
   existence theorem in sectors, also for coefficients in a complete normed space; the examples
   2.1.4–2.1.9 and 2.1.17.
2. **Transcendental equations** (DLMF 2.2.1–2.2.8), including Lagrange's reversion formula.
3. **Laplace and Fourier integrals of a real variable** (DLMF 2.3.1–2.3.12, with the example
   2.11.1–2.11.3).
4. **Laplace transforms of a complex variable** (DLMF 2.4.1–2.4.9): the holomorphy of the
   Laplace integral on its half-plane of absolute convergence, with the moment formula for its
   derivatives (Widder, Chapter II); Watson's lemma in sectors, its extension by rotation of the
   path, inverse Laplace transforms and Haar's method.
5. **Laplace's method and saddle points** (DLMF 2.3.13–2.3.18 and 2.4.10–2.4.16).
   **Laplace's method in several variables** at a nondegenerate interior minimum (5.6–5.9).
6. **Stationary phase** (DLMF 2.3.19–2.3.23).
   **Stationary phase in several variables** at a nondegenerate critical point: the higher
   coefficients and the remainder uniform in the amplitude, with parameters (6.4–6.5), and weighted
   integration by parts (6.3).
7. **Coalescing critical points** (DLMF 2.3.24–2.3.33 and 2.4.17–2.4.20): Bleistein's change of
   variables, the uniform remainder bound and the uniform expansion 2.3.32 under the hypotheses
   of 7.2, and the local cubic normal form.
8. **Mellin-transform methods** (DLMF 2.5.1–2.5.7 and 2.5.17–2.5.48).
9. **Distributional methods** (DLMF 2.6.1–2.6.30, 2.6.33–2.6.47 and 2.6.54–2.6.62).
10. **Linear differential equations in the complex domain** (DLMF 2.7.1–2.7.19), with the
    Volterra integral equations they rest on.
11. **The Liouville–Green approximation and equations with a large parameter**
    (DLMF 2.7.20–2.7.34 and 2.8.1–2.8.13).
12. **Difference equations** (DLMF 2.9.1–2.9.13).
13. **Sums and sequences** (DLMF 2.10.1–2.10.32), with the coefficient asymptotics of
    meromorphic functions (Flajolet and Sedgewick, Theorem IV.10).

The numbers are those of the layers above, and `k.n` names subsection `n` of Layer `k`.

Item 4 includes 4.4a, which takes from DLMF §1.14(iii) the convolution theorem and the rule for
derivatives with jumps (DLMF 1.14.28), and adds Lerch's uniqueness theorem, the rule for integrals
and the inversion integral at jumps, which that section states only for continuous functions or not
at all. For 4.4a this roadmap consumes the rule for derivatives of
ArithmeticDirichletSeriesPartII §0.1a and the pointwise inversion of AnalyticNumberTheoryPartIII
§7.3. Uniqueness and convolution are stated here because they complete the one-sided Laplace
transform of Layer 4 (Watson's lemma, inverse transforms and Haar's method) for arbitrary
functions; those two roadmaps develop the predicate, the derivative rule and the inversion for
their Tauberian arguments, and state neither theorem.

**What this roadmap owns:** the general theory listed above, the DLMF formulas named there with
the hypotheses and conventions specified in the layers, and the following auxiliary results,
which the layers need and which neither Mathlib nor Tau Ceti provides:

| Result | Target |
|---|---|
| `∫₀^∞ t^{s−1} e^{−zt} dt = Γ(s) z^{−s}` for `Re s > 0`, `Re z > 0` | 4.1 |
| Watson's lemma in sectors and along rotated rays, with the gluing of the rotated integrals | 4.2, 4.3 |
| The formal complex power of a power series | 1.4 |
| The Laplace coefficients `b_s` | 5.1 |
| The continued Mellin transforms through an expansion at `0+` or at `+∞`, and the entire model integral `oscTail` for oscillatory tails | 8.3 |
| `∫₀^∞ t^{α−1}(x+t)^{−α−β} dt = Γ(α)Γ(β)Γ(α+β)⁻¹ x^{−β}` (DLMF 2.6.4) for complex `α`, `β` with positive real parts and every `x > 0`, extending Tau Ceti's real case at `x = 1` | 9.1 |
| Volterra integral equations with separable kernel bounds, and their discrete analogue | 10.1, 12 |
| The line-shift identity with simple poles and vanishing horizontal connectors, and its iteration over infinitely many lines | 8.2 |
| The pole-separated bound `\|Γ(x + iy)\| ≤ C (1 + \|y\|)^K e^{−π\|y\|/2}` on vertical strips | 8.6 |
| The exponential Mellin inversion `∫_ℝ Γ(c + iy) w^{−c−iy} dy = 2π e^{−w}` | 8.7 |
| The Hessian matrix on `Fin m → ℝ`, the operator `quadDiffOp` and the coefficients `criticalPointCoeff` | 5.6 |
| The Gaussian integral `∫ exp(−½ xᵀHx + cᵀx) dx = (2π)^{m/2} (det H)^{−1/2} exp(½ cᵀH⁻¹c)` with a complex linear term `c ∈ ℂ^m` (the case `c ∈ iℝ^m` is Mathlib's characteristic function with Tau Ceti's Gaussian density, and `c ∈ ℝ^m` is Tau Ceti's moment generating function) | 5.7 |
| Weighted integration by parts against a real phase whose gradient may vanish | 6.3 |

These are general tools, and this roadmap is their only owner: the special-function roadmaps
consume them (see [Downstream consumers](#downstream-consumers)).

**What it does not own:**
- Asymptotics of particular special functions. The examples used as checks here are the only
  exceptions, and each is stated by an explicit integral or series, never through a named
  special function.
- Complex Stirling and the Gamma function on vertical lines (DLMF 5.11.1, 5.11.7, 5.11.9). They
  are consumed from ZerosOfLFunctions (see
  [Exact supplier contracts](#exact-supplier-contracts)), and the pole-separated bound of 8.6 is
  derived from them here.
- Bounds for particular Barnes kernels, and Gamma-function identities such as the product formula
  DLMF 5.8.3.
- Uniform expansions in terms of special functions. This covers the Airy-function expansions
  that complete the cubic change of variables of §2.4(v), the turning-point and Bessel-type
  cases of §§2.8(iii)–(vi), and the transition-point theory of §2.9(iii).
- The remainder theory of §2.11(ii)–(vi): exponentially improved expansions, the Stokes
  phenomenon, hyperasymptotics and numerical acceleration.
- Laplace integrals that converge only conditionally. DLMF assumes for 2.3.8 only that the
  integral converges for large `x`; here the Laplace integrals of Layers 3–5 are Lebesgue
  integrals, as in the `laplace` and `LaplaceConvergent` of Mathlib pull request
  [#40582](https://github.com/leanprover-community/mathlib4/pull/40582), so Watson's lemma (3.3, 4.2) and
  Laplace's method (5.2, 5.4) assume absolute convergence. The oscillatory integrals of 3.2 and
  Layer 6 are improper integrals under DLMF's own hypotheses.
- The Laplace-transform foundations that 4.4a consumes or borders. The Laplace-transform
  predicate with its value API and the rule for the transform of a derivative of a primitive
  (DLMF 1.14.27) are ArithmeticDirichletSeriesPartII §§0.1–0.1a, which Tau Ceti implements as
  `TauCeti.HasLaplace` and `TauCeti.hasLaplace_deriv_of_primitive`; 4.4a derives the rule with
  jumps from it. Pointwise inversion of two-sided Laplace and Mellin transforms at points of
  bounded variation and at Dini points, with the windowed error, is AnalyticNumberTheoryPartIII
  §7.3, whose Dini-point Laplace form is Tau Ceti's `TauCeti.tendsto_truncated_laplaceInv_of_dini`;
  4.4a states only its one-sided form at jumps. Laplace transforms of finite measures on `ℝ≥0`,
  their uniqueness and the transform of a convolution of measures are Tau Ceti's; 4.4a treats
  functions, and its Lerch theorem rests on that uniqueness. BorelSummabilityAndResurgence §4.2
  states the product formula for Laplace integrals, along a rotated ray, of segment convolutions
  of holomorphic germs, with the holomorphy and growth of the convolution; its product formula is
  the convolution theorem of 4.4a for the restrictions to the ray.
  FractionalCalculusAndMittagLeffler §1.3 states the Laplace rule of the Riemann–Liouville
  integral, the convolution with `t^{α−1}/Γ(α)`.
- The Morse lemma and the Hessian index, which Tau Ceti proves (see
  [Exact supplier contracts](#exact-supplier-contracts)), and the material on integrals over `ℝ^m`
  listed in [Excluded material](#excluded-material) under its owners. The integrals over `ℝ^m` of
  5.7–5.9 and 6.3–6.5 are Lebesgue integrals.
- The quadratic phase and the leading term of stationary phase, with its uniform version and the
  existence of the full expansion: [DispersiveHarmonicAnalysis §§10.1–10.2][dha-10].

[dha-10]: ../DispersiveHarmonicAnalysis/README.md#layer-10-stationary-phase-and-curved-hypersurfaces

[Excluded material](#excluded-material) lists these with their owners.

**The boundary in one sentence:** this roadmap owns the general asymptotic methods of the DLMF
subsections listed at the top (all within §§2.1–2.10), with the holomorphy of the Laplace integral
(4.1a) and the meromorphic case of Darboux's method (13.6a), stated for arbitrary functions under
explicit hypotheses; it consumes the Gamma asymptotics of ZerosOfLFunctions and the residue
theory of ContourIntegration, and it excludes expansions of named special functions, uniform
expansions in special functions, and the remainder and Stokes-phenomenon theory of §2.11.

Laplace's method and stationary phase in several variables at nondegenerate critical points (5.6–5.9
and 6.3–6.5) are part of the general methods owned here, with one boundary.
[DispersiveHarmonicAnalysis][dha-10] §10.1 states the quadratic phase on a finite-dimensional inner
product space, with an explicit remainder, and §10.2 the leading term of stationary phase with
remainder `O(t^{−d/2−1})` for a fixed amplitude, the existence of the full expansion with
coefficients determined by finitely many derivatives at the critical point, and the leading term
uniformly in parameters. 6.3 consumes §10.1 in coordinates and does not restate it. 6.4 and 6.5 add
what §10.2 does not state: the coefficients `criticalPointCoeff i` of every order, a remainder
`C S λ^{−m/2−k}` linear in a bound `S` for `2k + m + 1` derivatives of the amplitude and uniform
over amplitudes supported in a fixed compact set, and the same with parameters; the case `k = 1` of
6.4 on `ℝ^m` implies the leading-term bound of §10.2 there, which stays that roadmap's. Weighted
integration by parts (6.3) is not in §10. The needs form no cycle: DispersiveHarmonicAnalysis §5.2
consumes 6.1, and its §§10.1–10.2 rest only on Mathlib and Tau Ceti. For the material in several
variables the roadmap also consumes Tau Ceti's non-stationary phase bound
`TauCeti.exists_norm_integral_oscillation_le_of_fderiv_lower`, Morse lemma and matrix signature, and
the Gaussian laws of Mathlib and Tau Ceti. Neither 6.4 nor
RiemannHypothesisForDirichletLFunctions/PositivityOfDirichletSeriesWithKernels §8.1(c) contains the
other: §8.1(c) is the leading term for phases `Re(βg)` with `g` holomorphic on `ℂ^n`, uniform in
`g`, with Banach-valued amplitudes and `2n + 2` derivatives (Tau Ceti's
`TauCeti.stationaryPhase_leadingTerm`), while 6.4 at `k = 1` and `m = 2n` covers those phases
(signature `0`) with `2n + 3` derivatives, scalar amplitudes, no uniformity in the phase and every
real phase of any signature. Likewise the leading term of 5.9 and the normalized Laplace limit of
§7.1 of that roadmap (Tau Ceti's `TauCeti.laplaceMethod_multivariate`), which has an integer
parameter and a global majorant, are independent statements. Tau Ceti's non-stationary phase bounds
in `TauCeti/Analysis/Fourier/NonstationaryPhase/` (for instance
`TauCeti.exists_forall_abs_pow_mul_norm_integral_le`) have constants depending on the amplitude; the
bound in `TauCeti/Analysis/Fourier/StationaryPhase/AwayFromCritical.lean` named above has a constant
linear in a bound for finitely many derivatives of the amplitude and uniform over phases with
bounded derivatives, which is what 6.3–6.5 need.

## Exact supplier contracts

### From [ZerosOfLFunctions §1.2](../ZerosOfLFunctions/README.md#12-stirling-on-the-sector) and [§1.3](../ZerosOfLFunctions/README.md#13-vertical-strips)

- **Stirling's formula in the sector** `|ph s| ≤ π − δ`:
  `logGamma δ s = (s − ½) log s − s + ½ log 2π + O(1/|s|)` uniformly (DLMF 5.11.1). Consumed by
  13.5 for the example 2.10.19–2.10.24.
- **The Gamma function on vertical strips**, uniformly for real `x` in compact intervals as
  `|y| → ∞`: `log ‖Γ(x + iy)‖ = (x − ½) log |y| − π|y|/2 + ½ log 2π + O(1/|y|)` (DLMF 5.11.9).
  8.6 derives from it the pole-separated bound for `Γ` on vertical strips, which the rest of
  Layer 8 and the Mellin–Barnes integrals of the special-function roadmaps use.

No L-function theory is needed by this contract.

### From [ContourIntegration](../../Completed/ContourIntegration/README.md), implemented in Tau Ceti

Residues and the residue theorem, in `TauCeti/Analysis/Contour/Residue/`: `TauCeti.Contour.residue`
is the coefficient of `(z − z₀)⁻¹` of the Laurent expansion. 5.3 and Layer 8 compute these
residues and add the vertical-line shift with decay hypotheses; they define no new residue notion.
13.6a takes the finite principal part at a meromorphic point from
`TauCeti.Contour.exists_laurent_data_of_meromorphicAt`
(`TauCeti/Analysis/Contour/MeromorphicLaurent.lean`).

### From [ArithmeticDirichletSeriesPartII §0.1a][ads2-01a], implemented in Tau Ceti

- **The transform of a derivative of a primitive**: if `f, f′ : ℝ → ℂ` satisfy
  `f(t) = f(0) + ∫₀ᵗ f′(u) du` for every `t ≥ 0`, and `t ↦ e^{−zt} f(t)` and `t ↦ e^{−zt} f′(t)`
  are integrable on `(0, ∞)`, then `∫₀^∞ e^{−zt} f′(t) dt = z ∫₀^∞ e^{−zt} f(t) dt − f(0)`, for
  every complex `z`. It is `TauCeti.hasLaplace_deriv_of_primitive` in
  `TauCeti/Analysis/LaplaceTransform/Basic.lean`, stated with the predicate `TauCeti.HasLaplace`
  (integrability of `t ↦ e^{−zt} f(t)` on `(0, ∞)` and the value of its integral). 4.4a derives
  from it the rule for derivatives with jumps.

### From [AnalyticNumberTheoryPartIII §7.3][ant3-73]

- **Pointwise inversion at points of bounded variation, two-sided Laplace form**: for
  `g : ℝ → ℂ` and real `c` with `u ↦ e^{−cu} g(u)` integrable on `ℝ`, `G(c + iy)` its two-sided
  Laplace integral, and `g` of bounded variation on some `[u₀ − δ, u₀ + δ]` with `δ > 0`,
  `(2π)⁻¹ ∫_{−T}^{T} G(c + iy) e^{(c+iy)u₀} dy → (g(u₀−) + g(u₀+))/2` as `T → ∞`. 4.4a applies
  it to the zero extension of a locally piecewise `C¹` function. The Dini-point form of this
  inversion, with limit `g(u₀)`, is Tau Ceti's `TauCeti.tendsto_truncated_laplaceInv_of_dini`
  (`TauCeti/Analysis/LaplaceTransform/Dini.lean`); 4.4a cites it for 4.4.

### From [DispersiveHarmonicAnalysis §10.1][dha-101]

[dha-101]: ../DispersiveHarmonicAnalysis/README.md#101-quadratic-phases

- **The quadratic phase**: for a self-adjoint invertible linear map `Q` of a finite-dimensional
  real inner product space `E` of dimension `d`, a Schwartz function `a` on `E`, `t > 0` and
  `N ≥ 0`, `∫ e^{it⟨Qx, x⟩/2} a(x) dx` is
  `(2π/t)^{d/2} |det Q|^{−1/2} e^{iπ sgn Q/4} (∑_{j<N} (j!)⁻¹ (i/(2t))^j (Δ_Q^j a)(0) + R_N(t))`,
  with `Δ_Q = ∑_{k,l} q_{kl} ∂_k ∂_l` for the matrix `(q_{kl})` of `Q⁻¹` in orthonormal coordinates
  and `|R_N(t)| ≤ (N!)⁻¹ (2π² ‖Q⁻¹‖/t)^N ∫ |ξ|^{2N} |â(ξ)| dξ`. 6.3 transports it to `Fin m → ℝ`,
  and 6.4 evaluates with it the Taylor coefficients of Hörmander's interpolation.

### From Tau Ceti

- `TauCeti/Analysis/Complex/Laurent/Basic.lean` defines the Laurent coefficient
  `TauCeti.circleLaurentCoeff f c R n = (2πi)⁻¹ ∮_{|z−c|=R} (z − c)^{−n−1} f(z) dz` and proves its
  independence of the radius on an annulus of holomorphy
  (`TauCeti.circleLaurentCoeff_eq_of_differentiable_on_annulus_off_countable`), the monomial
  value (`TauCeti.circleLaurentCoeff_sub_zpow_smul`), additivity (`TauCeti.circleLaurentCoeff_add`)
  and the Cauchy estimate (`TauCeti.norm_circleLaurentCoeff_le`). 13.6 uses it for `f_n`.
- `TauCeti/Analysis/SpecialFunctions/Beta/Basic.lean` has Euler's second Beta integral
  `TauCeti.integral_rpow_mul_one_add_rpow`:
  `∫₀^∞ t^{a−1}(1 + t)^{−(a+b)} dt = B(a, b)` for real `a, b > 0`. 9.1 extends it.
- `TauCeti/Analysis/Asymptotics/` has general `IsBigO` and summation lemmas in the namespace
  `Asymptotics`; this roadmap adds to that namespace.
- `TauCeti/Analysis/LaplaceTransform/Truncated.lean` has, for `f : ℝ → ℂ` and the integrand
  `f t * cexp (-z * t)`: `TauCeti.differentiable_intervalIntegral_mul_cexp_neg_mul` (each
  truncated transform `z ↦ ∫ t in a..b, f t * cexp (-z * t)` is entire for interval-integrable
  `f`), `TauCeti.integrableOn_mul_cexp_neg_mul` (integrability on `[0, ∞)` for bounded measurable
  `f` and `0 < Re z`) and `TauCeti.differentiableOn_integral_mul_cexp_neg_mul` (holomorphy of the
  transform on `0 < Re z` for bounded measurable `f`). They cover bounded kernels:
  `TauCeti.differentiableOn_integral_mul_cexp_neg_mul` is the case of bounded `q` and `c = 0` of
  4.1a, which `TauCeti/Analysis/LaplaceTransform/Basic.lean` proves for every kernel `q`.
- `TauCeti/Analysis/LaplaceTransform/Basic.lean` defines `TauCeti.HasLaplace f s z`, for
  `f : ℝ → E` with `E` a complex normed space (with its default measure: `t ↦ cexp (-s * t) • f t`
  is integrable on `(0, ∞)` with integral `z`), and proves 4.1a:
  `TauCeti.HasLaplace.integrableOn_of_re_le` (convergence at `s₀` gives integrability for
  `Re s ≥ Re s₀`), `TauCeti.differentiableOn_of_hasLaplace_re_gt` (a function equal to the
  transform on `Re s > a` is holomorphic there), `TauCeti.hasLaplace_neg_pow_smul_iteratedDeriv`
  (if `F` is the transform near `s`, that of `t ↦ (−t)^n • f t` converges at `s` and equals
  `F^{(n)}(s)`) and `TauCeti.integral_laplace_conj` (conjugating kernel and parameter conjugates
  the integral).
- `TauCeti/Analysis/ODE/` treats real and Banach-space equations (Carathéodory solutions, Dyson
  series, Wronskians of `f″ = q f` with `TauCeti.wronskian_eq_of_hasDerivAt`, the
  stable-manifold theorem, the local Frobenius integrability theorem
  `TauCeti.IsFrobeniusIntegrableAt`). None of it treats analytic equations in the complex domain.
  The regular singular points of 10.3 are unrelated to that Frobenius theorem, and their names
  avoid the word `frobenius`.
- `TauCeti/Probability/Moments/LaplaceDeterminacy/Basic.lean` has
  `TauCeti.Measure.ext_of_forall_integral_exp_neg_natCast_mul_eq`: two finite measures `μ`, `ν` on
  `ℝ≥0` with `∫ e^{−nx} dμ(x) = ∫ e^{−nx} dν(x)` for every `n ∈ ℕ` are equal. 4.4a proves Lerch's
  theorem from it.
- `TauCeti/Analysis/Calculus/Morse/` has nondegenerate critical points
  `TauCeti.IsNondegenerateCriticalPoint` (`C²`, vanishing differential, invertible second
  derivative), with `TauCeti.isNondegenerateCriticalPoint_iff_separatingLeft`; the Hessian
  quadratic form `TauCeti.hessianQuadraticForm` with `TauCeti.hessianQuadraticForm_apply` and the
  chain rule at a critical point `TauCeti.hessianQuadraticForm_comp`; the Morse index
  `TauCeti.morseIndex` with `TauCeti.morseIndex_def` (it is `sigNeg` of the Hessian form); and the
  Morse lemma on a neighbourhood,
  `TauCeti.IsNondegenerateCriticalPoint.exists_morse_chart_of_contDiffOn`: a chart `ψ`, `C^n` in
  both directions, with `ψ(a) = 0` and `g = g(a) + ½ D²g(a)(ψ, ψ)` on its source. For the matrix
  of the second derivative in a basis (`LinearMap.BilinForm.toMatrix` of
  `ContinuousLinearMap.toBilinForm`) it proves symmetry
  (`TauCeti.isHermitian_toMatrix_toBilinForm_fderiv_fderiv`) and, at a nondegenerate critical
  point, invertibility
  (`TauCeti.IsNondegenerateCriticalPoint.isUnit_det_toMatrix_toBilinForm_fderiv_fderiv`) and the
  signature `dim − 2 · index`
  (`TauCeti.IsNondegenerateCriticalPoint.signature_toMatrix_toBilinForm_fderiv_fderiv`). 5.6 and
  5.8 use them. 6.5 uses the critical section
  `TauCeti.exists_vertical_critical_section_of_contDiffOn`: for a `C^{n+1}` family whose slice at
  `a` has a critical point `c` with invertible second derivative, a `C^n` map `h` on an open
  `U ∋ a` with `h(a) = c` whose values are critical points of the slices, and near `(a, c)` the
  only ones. It also uses the critical-point continuation
  `TauCeti.IsNondegenerateCriticalPoint.exists_contDiffAt_criticalPoint_continuation`: for a `C³`
  family with a nondegenerate critical point it gives a `C²` branch of critical points, locally the
  only one, nondegenerate, with locally constant Morse index.
- `TauCeti/Analysis/Fourier/StationaryPhase/AwayFromCritical.lean` has the non-stationary phase
  bound `TauCeti.exists_norm_integral_oscillation_le_of_fderiv_lower`: for a compact `K` in a
  finite-dimensional real normed space, `N ∈ ℕ`, `δ > 0` and `M`, there is `C ≥ 0` such that
  `‖∫ e^{iφ(x)/s} a(x) dx‖ ≤ C S |s|^N` for every `s ≠ 0`, every phase `φ` that is `C^{N+1}` on the
  whole space with `δ ≤ ‖Dφ‖` on `K` and derivatives of orders `1` to `N + 1` bounded by `M` on
  `K`, and every `C^N` amplitude `a` (with values in a complex normed space) vanishing off `K`
  whose derivatives of order at most `N` are bounded by `S ≥ 0` on `K`. 6.3–6.5 apply it with
  `s = 1/λ` away from the critical point, after a cutoff extends the phase from its open domain.
- `TauCeti/LinearAlgebra/Matrix/Signature.lean` defines the signature of a square matrix,
  `Matrix.signature A = sigPos A.toQuadraticForm' − sigNeg A.toQuadraticForm'`
  (`Matrix.signature_def`), with `Matrix.signature_diagonal`, `Matrix.signature_neg`,
  `Matrix.signature_add_transpose` and, for the matrix of a bilinear form in a basis,
  `LinearMap.BilinForm.signature_toMatrix` (`sigPos − sigNeg` of its quadratic form). 5.6 and
  6.3–6.5 use it for the phase factor `e^{iπ sgn H/4}`.
- `TauCeti/Probability/Distributions/Gaussian/` writes the multivariate Gaussian law with positive
  definite covariance as Lebesgue measure with a density,
  `TauCeti.Probability.multivariateGaussian_eq_withDensity` with
  `TauCeti.Probability.multivariateGaussianPDF`, and computes its moment generating function along
  a direction, `TauCeti.Probability.mgf_inner_multivariateGaussian`. 5.7 uses them.

### From Mathlib

- The order symbols `IsBigO`, `IsLittleO` and `IsEquivalent`, and their algebra. Mathlib has no
  notion of asymptotic expansion, asymptotic scale or asymptotic power series, and no Watson's
  lemma, Laplace's method, stationary phase, Euler–Maclaurin formula, Frobenius method,
  Liouville–Green approximation or theory of irregular singularities.
- `mellin`, `MellinConvergent`, `mellinInv` and `mellinInv_mellin_eq`.
- `Complex.Gamma`, `Complex.digamma`, `riemannZeta`, `riemannZeta_one_sub` and
  `Real.eulerMascheroniConstant`. Mathlib's Stirling formula covers `n!` only
  (`Stirling.factorial_isEquivalent_stirling`), and
  `Complex.integral_cpow_mul_exp_neg_mul_Ioi` evaluates `∫₀^∞ t^{s−1} e^{−rt} dt` for real
  `r > 0` only.
- `bernoulli`, `bernoulliFun` and `periodizedBernoulli`.
- `PowerSeries.subst`, `PowerSeries.binomialSeries`, `PowerSeries.substInvOfIsUnit` and
  `descPochhammer`.
- The Riemann–Lebesgue lemma `tendsto_integral_exp_inner_smul_cocompact`.
- `ProbabilityTheory.complexMGF X μ z = ∫ e^{z X} dμ`
  (`Mathlib/Probability/Moments/ComplexMGF.lean`), for real `X` and every measure `μ`, is
  holomorphic where `Re z` lies in the interior of
  `ProbabilityTheory.integrableExpSet X μ` (`ProbabilityTheory.differentiableOn_complexMGF`), with
  `k`-th derivative `∫ X^k e^{z X} dμ` (`ProbabilityTheory.iteratedDeriv_complexMGF`). With
  `X t = −t` and `μ = q(t) dt` on `(0, ∞)` this is 4.1a for `q ≥ 0`.
- `circleIntegral`, the Cauchy integral formula and the unbounded-rectangle Cauchy theorems of
  `Mathlib/Analysis/Complex/CauchyIntegral.lean`.
- Gaussian integrals over `ι → ℝ` with complex diagonal coefficients of positive real part and a
  linear term, `GaussianFourier.integral_cexp_neg_sum_mul_add`; the characteristic function of a
  multivariate Gaussian law `ProbabilityTheory.charFun_multivariateGaussian`, which with Tau Ceti's
  density is the Gaussian integral of a positive definite matrix with a purely imaginary linear
  term; and `PiLp.volume_preserving_ofLp` and
  `EuclideanSpace.volume_preserving_symm_measurableEquiv_toLp` to move integrals between
  `Fin m → ℝ` and `EuclideanSpace ℝ (Fin m)`. Mathlib has no Gaussian integral with a purely
  imaginary quadratic exponent.
- The indices of inertia `sigPos` and `sigNeg` (in the root namespace),
  `Matrix.toQuadraticForm'`, `Matrix.PosDef`, `Matrix.IsHermitian.spectral_theorem`,
  `LinearMap.BilinForm.nondegenerate_iff_det_ne_zero` and `LinearMap.BilinForm.toMatrix'_apply`;
  the symmetry of second derivatives `ContDiffAt.isSymmSndFDerivAt`.
- Schwartz functions `SchwartzMap`; the change of variables formula
  `MeasureTheory.integral_image_eq_integral_abs_det_fderiv_smul` and, for linear maps,
  `MeasureTheory.Measure.map_linearMap_addHaar_eq_smul_addHaar`; dominated convergence along a
  filter, `MeasureTheory.tendsto_integral_filter_of_dominated_convergence`; Taylor's formula with
  integral remainder `map_add_eq_sum_add_integral_iteratedFDeriv`; `ContDiffBump`. Mathlib has no
  Morse lemma (`Mathlib/RingTheory/Polynomial/Morse.lean` is unrelated).
- `Finset.sum_range_by_parts`.
- For 4.4a: `MeasureTheory.convolution`, with `MeasureTheory.Integrable.integrable_convolution`
  and `MeasureTheory.integral_convolution` (the integral of a convolution of integrable functions
  is the product of their integrals); `MeasureTheory.withDensity_eq_iff_of_sigmaFinite`,
  `MeasurableEmbedding.map_injective` and `MeasureTheory.Measure.eqOn_open_of_ae_eq`.
- `ODE_solution_unique` and the Picard–Lindelöf theorem `IsPicardLindelof`.
- **Mathlib pull request [#40582](https://github.com/leanprover-community/mathlib4/pull/40582)
  (Laplace transform)** defines
  `laplace f s = ∫ t, Complex.exp ((−s) * t) • f t ∂(volume.restrict (Ioi 0))` with
  `LaplaceConvergent` and `HasLaplace`. The layers write Laplace integrals out as
  `∫ t in Ioi 0, cexp (−(z * t)) • q t`, or with `*` for `•`, which is this shape up to `neg_mul`
  and `smul_eq_mul`, so that adopting that API when it lands is a rewrite by those two lemmas.
- Mathlib's `Mathlib/Tactic/ComputeAsymptotics/Multiseries/` (with pull request
  [#28291](https://github.com/leanprover-community/mathlib4/pull/28291)) implements real
  multiseries at `+∞` for the `compute_asymptotics` tactic. It is a decision procedure for
  expressions built from elementary functions, not an expansion API, and the notions here neither
  replace nor duplicate it. Pull request
  [#39429](https://github.com/leanprover-community/mathlib4/pull/39429) (`IsOfAsymptoticClassAt`)
  classifies the growth of a single function for integrability arguments; it defines no expansion
  or scale and does not overlap the notions here. Pull requests
  [#40572](https://github.com/leanprover-community/mathlib4/pull/40572) (first-order
  Euler–Maclaurin through `periodizedBernoulli1`) and
  [#44746](https://github.com/leanprover-community/mathlib4/pull/44746) (complex Stirling) are
  prior art.

## References

- NIST *Digital Library of Mathematical Functions*, Chapter 2 (F. W. J. Olver and R. Wong),
  <https://dlmf.nist.gov/2>.
- NIST *Digital Library of Mathematical Functions*, §1.14(iii), <https://dlmf.nist.gov/1.14>.
- F. W. J. Olver, *Asymptotics and Special Functions*, Academic Press, 1974; reprinted A K Peters,
  1997. Chapters 1–4 (expansions and integrals), 5–7 (differential equations), 8 (sums), 9
  (uniform methods) and 10 (equations with a large parameter).
- F. W. J. Olver, Asymptotic expansions of the coefficients in asymptotic series solutions of
  linear differential equations, *Methods Appl. Anal.* 1 (1994), 1–13.
- R. Wong, *Asymptotic Approximations of Integrals*, Academic Press, 1989; reprinted SIAM, 2001.
  Chapters 1–3 and 5–7; Chapters 8–9 (printed VIII–IX: double and higher-dimensional integrals) for
  5.8 and 5.9.
- L. Hörmander, *The Analysis of Linear Partial Differential Operators I*, Grundlehren 256,
  Springer, 1983. Sections 3.4, 7.6 and 7.7.
- M. Zworski, *Semiclassical Analysis*, Graduate Studies in Mathematics 138, AMS, 2012. Chapter 3.
- A. Grigis and J. Sjöstrand, *Microlocal Analysis for Differential Operators: An Introduction*,
  London Math. Soc. Lecture Note Series 196, Cambridge University Press, 1994. Chapter 2.
- W. Arendt, C. J. K. Batty, M. Hieber and F. Neubrander, *Vector-valued Laplace Transforms and
  Cauchy Problems*, 2nd ed., Birkhäuser, 2011. §§1.6–1.7.
- A. M. Cohen, *Numerical Methods for Laplace Transform Inversion*, Springer, 2007. §§2.1–2.2.
- W. Wasow, *Linear Turning Point Theory*, Applied Mathematical Sciences 54, Springer, 1985.
  Theorem 3.1-1, p. 38, for 1.6.
- R. Wong and H. Li, Asymptotic expansions for second-order linear difference equations,
  *J. Comput. Appl. Math.* 41 (1992), 65–94; and II, *Stud. Appl. Math.* 87 (1992), 289–324.
- N. Bleistein and R. A. Handelsman, *Asymptotic Expansions of Integrals*, Holt, Rinehart and
  Winston, 1975; reprinted Dover, 1986.
- C. Chester, B. Friedman and F. Ursell, An extension of the method of steepest descents,
  *Proc. Cambridge Philos. Soc.* 53 (1957), 599–611.
- R. A. Handelsman and J. S. Lew, Asymptotic expansion of Laplace transforms near the origin,
  *SIAM J. Math. Anal.* 1 (1970), 118–130.
- N. M. Temme, *Asymptotic Methods for Integrals*, World Scientific, 2015.
- D. V. Widder, *The Laplace Transform*, Princeton University Press, 1941. Chapter II
  (analyticity of the Laplace integral and differentiation under the integral sign).
- P. Flajolet and R. Sedgewick, *Analytic Combinatorics*, Cambridge University Press, 2009.
  Theorem IV.10, p. 258 (coefficient asymptotics of meromorphic functions).
