# Roadmap: Borel summability and resurgence

**Summary.** A divergent power series `∑ aₙ xⁿ` with `|aₙ| ≤ C Aⁿ (n!)^s` (a Gevrey series of order
`s = 1/k`) can often be given a sum: a holomorphic function, defined on a sector at `0`, that is
asymptotic to the series with remainders `C A^N (N!)^s |x|^N` after `N` terms. On a sector of
opening larger than `π/k` such a function is unique (Watson's lemma), and when it exists the series
is called `k`-summable in the direction of the sector. The Borel–Laplace method produces it: the
Borel transform `∑ aₙ ξⁿ / Γ(1 + n/k)` converges near `ξ = 0`, and if it continues along a ray with
growth `exp(A |ξ|^k)`, its Laplace transform of level `k` along that ray is the sum. Nevanlinna's
theorem says that this is the only way a `k`-sum can arise. The Euler series `∑ (−1)ⁿ n! xⁿ⁺¹`,
which solves `x² y′ + y = x`, is the model: its Borel transform at level one has the minor
`1/(1 + ξ)`, it is `1`-summable in every direction except `π`, and the two lateral sums across the
pole `ξ = −1` differ by the exponentially small `2πi e^(1/x)` (a Stokes jump). Series with several
levels, such as the Ramis–Sibuya series (Euler plus the Leroy series `∑ (−1)ⁿ n! x²ⁿ⁺²`), are
summable at no single level; they are multisummable, which here means split into pieces summable at
the separate levels after a ramification `x = t^r`. Resurgence studies minors that continue along
every path avoiding a discrete set `Ω`; this roadmap defines them and proves that convolution with
an entire germ preserves them, and leaves Écalle's convolution theorem (`Ω ∪ (Ω + Ω)`) to *Beyond
this roadmap*.

The roadmap is a synthesis of Loday-Richaud (*Divergent Series, Summability and Resurgence II*,
Chapters 1, 5 and 7) and Delabaere (*Divergent Series, Summability and Resurgence III*, Chapters 3
and 4); see [References](#references). The nearest roadmaps are these.
[AsymptoticExpansions](../AsymptoticExpansions/README.md) owns Poincaré asymptotic expansions, the
Borel–Ritt theorem for them (§1.6), Watson's lemma for Laplace integrals (§§3.3, 4.2), the Laplace
integral along a rotated ray with the gluing of neighbouring rays (§4.3), and rank-one irregular
singular points with their Stokes multipliers and late coefficients (§10.4); it excludes the
remainder theory of DLMF §2.11. This roadmap consumes its §4.3: the level-one Laplace integral of
Layer 4 is its `rayLaplace`, and the gluing step of §3.2 is its gluing theorem. Its Watson's lemma
(an expansion of a Laplace integral) is a different theorem from the uniqueness lemma of §2.5. The
sibling roadmap on irregular singularities of linear systems consumes §§2.1, 2.6 and 3.1, uses §§4.3
and 4.4 in its Checks, and owns the applications to linear systems: formal structure, sectorial
existence, the single-level summability of formal solutions and Stokes matrices; the
multisummability of formal solutions of linear systems with several levels is beyond both roadmaps.
The roadmap on fractional calculus and Mittag-Leffler functions owns the Mittag-Leffler function and
its Laplace rules; the Laplace transforms of level `k` here are defined directly and do not use
them. The roadmap on analytic combinatorics owns coefficient asymptotics from singularities of
convergent generating functions; §4.5 here goes the other way, from a singularity of the minor to
the growth of the coefficients of a divergent series.

[Suggested.lean](Suggested.lean) states, against the pinned Mathlib and Tau Ceti and each with
`sorry`, the headlines below that carry a Lean name, each with every conclusion this README attaches
to it, together with the definitions their statements need. It is not an exhaustive acceptance test:
the other headlines of this README are targets of the same standing, stated in prose with their
locators or proof routes.

Suggested home: `TauCeti/Analysis/Complex/Summability/` (Layers 1–5) and
`TauCeti/Analysis/Complex/Resurgence.lean` (Layer 6).

## How to read the build

Layer 1 defines Gevrey series and the formal Borel transform. Layer 2 defines sectors, Gevrey
asymptotics and exponential flatness and proves their basic theory: algebra, flat equals
exponentially flat, optimal truncation, the Gevrey Borel–Ritt theorem, Watson's lemma and the
Ramis–Sibuya theorem. Layer 3 defines `k`-summability (Ramis's definition through Layer 2) and
connects it with the Borel–Laplace method; it ends with the Tauberian theorems. Layer 4 is level
one: minors, convolution, the Laplace integral along a ray, the lateral jump across a simple pole
and the Euler series. Layer 5 builds multisummability from Layers 2–3 and Layer 6 builds resurgence
from Layer 4. Each subsection has bold headlines, most with a Lean name, a locator with its printed
page or a proof route, and a *Needs:* line; each layer ends with **Checks.** and *Dependencies*.

## Conventions

- **Logarithmic coordinates.** The singular point is `x = 0`. A sector `α < arg x < β`,
  `0 < |x| < ρ`, possibly of opening larger than `2π` and then on the Riemann surface of the
  logarithm, is described in the coordinate `x = exp ζ` as the half-strip
  `logSector α β ρ = {ζ | Re ζ < log ρ, α < Im ζ < β}`. A function on the sector is a function
  `f : ℂ → E` of `ζ`, the term `aₙ xⁿ` is `exp(n ζ) aₙ`, `|x| = exp(Re ζ)`, and `d/dx` is
  `exp(−ζ) d/dζ`. Functions take values in a complex normed space `E` (complete where integrals or
  sums are formed); products are over `ℂ`.
- **Proper subsectors.** Loday-Richaud's asymptotic conditions hold "on every proper subsector"
  (Definition 1.0.2, p. 2): `α < α′`, `β′ < β` and `0 < ρ′ < ρ`, with the closed conditions
  `Re ζ ≤ log ρ′` and `α′ ≤ Im ζ ≤ β′`. The condition `0 < ρ′` matters: Lean's logarithm is
  `log |ρ′|` for negative `ρ′`.
- **Arcs and directions.** `k`-summability on a closed arc `[α, β]` asks for a sum on an open
  sector containing it; in a direction `θ` it means on the closed arc of length `π/k` bisected by
  `θ` (Loday-Richaud, Definition 5.1.6 and the remark after Notation 5.1.7, p. 137). Only closed
  arcs are used; an open arc of length `> π/k` contains a closed one of length `≥ π/k`.
- **Borel transforms.** At level `k` the Borel transform is `xⁿ ↦ ξⁿ / Γ(1 + n/k)` (Balser's
  normalization; his book is not used here), a power series in `ξ`, and the Laplace transform
  `kLaplace` is its inverse on monomials. Loday-Richaud's `k`-Borel transform `xⁿ ↦ ξⁿ⁻ᵏ / Γ(n/k)`
  (Definition 5.3.5, p. 151) is the derivative of this one with respect to `ξ^k`; continuation with
  exponential growth of order `k` is the same condition for both. At level one the minor
  `xⁿ⁺¹ ↦ ξⁿ / n!` of Loday-Richaud (Definition 5.3.1, p. 145) and Delabaere (Definition 3.4, p. 38)
  is used, with the constant term kept apart. Its Laplace integral along the ray of argument `θ` is
  `rayLaplace (minor) θ z` of AsymptoticExpansions §4.3, taken in that roadmap's coordinate `z` with
  `exp z = 1/x`, that is `z = −ζ`; the level-one sum is `a₀ + rayLaplace (minor) θ (−ζ)`, and
  `kLaplace 1 θ ϕ ζ = exp(−ζ) rayLaplace ϕ θ (−ζ)`.
- **Junk values.** `kLaplace` and `rayLaplace` are Bochner integrals and are `0` where the
  integrand is not integrable; every theorem that evaluates them states the half-plane of
  convergence. `borelTransform k` uses `Real.Gamma (1 + n/k)`, positive for `k > 0`; for `k ≤ 0` it
  is junk and every theorem assumes `0 < k`. `IsGevrey` quantifies over real `C` and `A`; negative
  values only make the condition harder, so it is the usual one.
- **Namespace.** Implementations live in the `TauCeti` namespace; `Suggested.lean` states the
  prototypes in `TauCetiRoadmap.BorelSummabilityAndResurgence`.

## Layer 1: Gevrey series and the formal Borel transform

### 1.1 Gevrey series

**Definition** (`IsGevrey`): `IsGevrey s a` holds when `‖aₙ‖ ≤ C Aⁿ (n!)^s` for all `n`, for some
constants `C` and `A` (Loday-Richaud, Definition 1.2.1, p. 14). Order `0` is convergence with a
positive radius.

- **Products and derivatives** (`isGevrey_mul_deriv`): for every real `s`, if `a` and `b` are
  Gevrey of order `s`, so are the Cauchy product `∑_{i ≤ n} aᵢ b_{n−i}` and the derivative
  `(n + 1) a_{n+1}` (Loday-Richaud, Proposition 1.2.4, pp. 14–16).
- **Composition** (prose target): for `s ≥ 0`, if `f` and `g` are Gevrey of order `s` and `g` has
  no constant term, then `f ∘ g` is Gevrey of order `s` (Loday-Richaud, Proposition 1.2.4, pp.
  14–16, by Faà di Bruno's formula).

*Needs:* Mathlib's factorial bounds (`i! j! ≤ n!` for `i + j = n`, and `binomial ≤ 2ⁿ` for negative
`s`).

### 1.2 The formal Borel transform

**Definition** (`borelTransform`): `borelTransform k a n = aₙ / Γ(1 + n/k)`, with `Real.Gamma`.

- **Gevrey order and Borel radius** (`isGevrey_iff_radius_borelTransform_pos`): for `k > 0`, a
  complex series is Gevrey of order `1/k` exactly when the series `∑ borelTransform k a n ξⁿ` has a
  positive radius of convergence (Loday-Richaud, Definition 5.3.3 (i), p. 148, at level one, and
  Definition 5.3.6 (i), p. 152).

*Proof route.* `Γ(1 + n/k)` and `(n!)^(1/k)` agree up to factors `Bⁿ` and powers of `n`, by
Stirling's formula for both or by log-convexity of `Γ` (`Real.Gamma_nat_eq_factorial`); the radius
is then the Cauchy–Hadamard radius.

*Needs:* Mathlib's `Real.Gamma`, `FormalMultilinearSeries.ofScalars` and
`FormalMultilinearSeries.radius`, `Stirling.factorial_isEquivalent_stirling`.

**Checks.**
- The Euler series `eulerCoeff` is Gevrey of order `1`: `|aₙ|/n! = 1/n` (`0.2, 0.1, 0.05` at
  `n = 5, 10, 20`).
- Negative control: the Euler series is not Gevrey of order `1/2`: `|aₙ|/(n!)^(1/2)` is `190.5` at
  `n = 10` and `2.26·10²²` at `n = 40`.
- The Borel transform of the Euler series at level one is `∑ (−1)ⁿ⁻¹ ξⁿ/n = log(1 + ξ)`; at
  `ξ = 0.4` both sides are `0.33647223662121293`.
- `aₙ = (n!)^(1/2)`: the level-`2` transform has `|bₙ|^(1/n)` equal to `1.384, 1.396, 1.404` at
  `n = 50, 100, 200` (bounded, positive radius).
- Negative control for the level: for the same `aₙ` at level `3` the values are `2.30, 2.60, 2.93`
  and grow without bound (radius `0`), as `(n!)^(1/2)` is not Gevrey of order `1/3`.
- Negative control for the range of `s` in the composition target: `f = exp` and `g = eˣ − 1` are
  Gevrey of order `−1`, but `exp(eˣ − 1)` has coefficients `Bₙ/n!` (Bell numbers) with `Bₙ^(1/n)`
  equal to `3.21, 4.85, 7.58, 12.23` at `n = 10, 20, 40, 80`, unbounded.
- `aₙ = 2ⁿ` is Gevrey of order `0` (`C = 1`, `A = 2`), hence of every order `s ≥ 0`; `aₙ = 1/n!` is
  Gevrey of order `−1`, and its Cauchy square `2ⁿ/n!` is again of order `−1` (`A = 2`): no sign
  condition on `s` is needed for products.

### Dependencies

Mathlib only.

## Layer 2: Gevrey asymptotics on sectors

### 2.1 Sectors, Gevrey asymptotics and flatness

**Definition** (`logSector`): `logSector α β ρ = {ζ | Re ζ < log ρ ∧ α < Im ζ < β}`.

**Definition** (`IsGevreyAsymp`): `IsGevreyAsymp s a f α β ρ` holds when `f` is holomorphic on
`logSector α β ρ` and on every proper subsector there are `C` and `A` with
`‖f(ζ) − ∑_{n<N} exp(nζ) aₙ‖ ≤ C A^N (N!)^s exp(N Re ζ)` for all `N` (Loday-Richaud, Definition
1.2.7 and (1.13), p. 16).

**Definition** (`IsExpFlat`): `IsExpFlat k f α β ρ` holds when on every proper subsector there are
`K` and `A > 0` with `‖f(ζ)‖ ≤ K exp(−A exp(−k Re ζ))`, that is `K exp(−A/|x|^k)` (Loday-Richaud,
Definition 1.2.15, p. 20).

- **Gevrey asymptotic series are Gevrey** (`IsGevreyAsymp.isGevrey`): for `α < β` and `ρ > 0`
  (Loday-Richaud, Proposition 1.2.10, p. 17).
- **Agreement with Poincaré expansions** (prose target): for `α < β` and `ρ > 0`,
  `IsGevreyAsymp s a f α β ρ` gives, on each closed substrip `α′ ≤ Im ζ ≤ β′` and along
  `Re ζ → −∞`, the Poincaré expansion of AsymptoticExpansions §1.3 in the scale `exp(nζ)`, with
  coefficients `a` (fix `N` in the defining bound).
- **Derivative criterion** (prose target): for `α < β` and `ρ > 0`, `f` holomorphic on the
  sector is Gevrey asymptotic of order `s` to some series exactly when on every proper subsector
  `|f^(N)(x)| ≤ C (N!)^(s+1) A^N` for all `N` (Loday-Richaud, Proposition 1.2.11, p. 18).

*Proof route.* For 1.2.10, apply the defining bound at `N` and `N + 1` and subtract: `aₙ xᴺ` is the
difference of two remainders; divide by `|x|ᴺ` at a fixed point of the subsector.

*Needs:* Mathlib's argument function and Cauchy estimates.

### 2.2 Algebra

- **Products and derivatives** (`isGevreyAsymp_mul_deriv`): for `s ≥ 0`, if `f` and `g` are Gevrey
  asymptotic of order `s` to `a` and `b` on a sector, then `f g` is Gevrey asymptotic to the Cauchy
  product and `exp(−ζ) f′(ζ)` (the `x`-derivative) to `(n + 1) a_{n+1}`, on the same sector
  (Loday-Richaud, Proposition 1.2.12, pp. 18–19).

*Proof route.* The product: split the product of remainders as in Loday-Richaud's proof, using
Proposition 1.2.10 for the coefficients. The derivative: Cauchy's formula on discs of radius `c |x|`
inside a slightly larger proper subsector turns the bound for `N + 1` into one for the derivative at
`N`.

*Needs:* 2.1.

### 2.3 Flatness and optimal truncation

- **Flat equals exponentially flat** (`isGevreyAsymp_zero_iff`): for `s > 0`, `f` is Gevrey
  asymptotic of order `s` to the zero series exactly when it is holomorphic and exponentially flat
  of order `1/s` (Loday-Richaud, Proposition 1.2.17, pp. 20–21).
- **Optimal truncation** (`IsGevreyAsymp.optimal_truncation`): for `s > 0` and every proper
  subsector there are `C` and `B > 0` such that truncating after `⌊(B |x|)^(−1/s)⌋` terms leaves a
  remainder at most `C exp(−(B |x|)^(−1/s))`.

*Proof route.* For the forward direction of 1.2.17 and for truncation, `(N!)^s ≤ N^(sN)` gives
`C A^N (N!)^s r^N ≤ C (A r N^s)^N`, and with `N = ⌊(e A r)^(−1/s)⌋` this is at most
`C e^(−N) ≤ C e exp(−(e A r)^(−1/s))`; so `B = e A` after replacing `A` by `max A 1`. For the
converse of 1.2.17, `sup_u u^(N/k) e^(−A u) = (N/(k A e))^(N/k)` is at most `C′ A′^N (N!)^(1/k)`.

*Needs:* 2.1; Mathlib's `Nat.factorial_le_pow`.

### 2.4 The Gevrey Borel–Ritt theorem

- **Gevrey Borel–Ritt** (`exists_isGevreyAsymp`): for `k > 0`, a sector `logSector α β ρ` with
  `0 < β − α ≤ π/k` and `ρ > 0`, and a Gevrey series `a` of order `1/k` in a complete space, there
  is `f` Gevrey asymptotic of order `1/k` to `a` on the sector (Loday-Richaud, Theorem 1.3.1 (ii),
  p. 22, proof pp. 22–25).

*Proof route.* Rotate to `α = −β`. The Borel transform converges on a disc of radius `R₀` (§1.2);
the truncated Laplace integral `∫₀^(R₀/2)` of level `k` along the bisecting ray is holomorphic on
the sector, and splitting the Borel series at `N` bounds the remainder by `C A^N Γ(1 + N/k) |x|^N`
on every proper subsector, because the opening is at most `π/k`.

*Needs:* 1.2, 2.1; Mathlib's `Real.Gamma_eq_integral`.

### 2.5 Watson's lemma

- **Watson's lemma** (`watson_lemma`): for `k > 0`, `ρ > 0` and `A > 0`, a function holomorphic on
  `logSector θ (θ + π/k) ρ`, a sector of opening exactly `π/k`, with the global bound
  `‖f(ζ)‖ ≤ K exp(−A exp(−k Re ζ))` on the whole sector, vanishes there (Loday-Richaud, Theorem
  5.1.3, p. 136).
- **Watson uniqueness** (`isGevreyAsymp_unique`): for `k > 0`, `ρ > 0` and a sector of opening
  `β − α > π/k`, two functions Gevrey asymptotic of order `1/k` to the same series on it are equal
  on it (Loday-Richaud, Corollary 5.1.4, p. 136).

*Proof route.* Watson's lemma: the change of variable `W = exp(−k(ζ − iθ − iπ/(2k)))` maps the
sector onto `{Re W > 0, |W| > ρ^(−k)}` and the bound to `K e^(−A|W|)`. On a half-plane `Re W > W₀`
inside it, map to the unit disc by a Möbius map `t` centred at any point `W₁`; Jensen's formula
gives `log |F(W₁)| ≤` the average of `log |F|` on the circle `|t| = r`, and that average is at most
`log K − A` times the average of `|W|`, which tends to `+∞` as `r → 1` (the integral of
`1/|1 − r e^(iφ)|` diverges). So `F(W₁) = 0`. For `E`-valued `f`, apply each continuous linear
functional `ℓ` (the bound becomes `‖ℓ‖ K e^(−A|W|)`) and conclude with
`SeparatingDual.eq_zero_of_forall_dual_eq_zero`; `K ≤ 0` forces `f = 0` directly. Loday-Richaud
refers to Malgrange and Balser for a proof, which are not used here. Uniqueness: by 2.3 the
difference is exponentially flat of order `k` on every proper subsector; a closed subsector of
opening exactly `π/k` inside gives a global bound there, so the difference vanishes on an open set
and, by the identity theorem (`AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`), on the
connected sector.

*Needs:* 2.3; Mathlib's Jensen formula `AnalyticOnNhd.circleAverage_log_norm`, identity theorem and
`SeparatingDual.eq_zero_of_forall_dual_eq_zero`.

### 2.6 The Cauchy–Heine and Ramis–Sibuya theorems

- **Cauchy–Heine** (prose target): for `ϕ` holomorphic and flat on a sector of opening less than
  `2π` and a point `x₀` in it, the integral `(2πi)⁻¹ ∫_(]0, x₀]) ϕ(t)/(t − x) dt` continues to the
  sector of opening increased by `2π`, has an asymptotic expansion there with coefficients
  `(2πi)⁻¹ ∫ ϕ(t) t^(−n−1) dt`, has variation `f(x) − f(x e^(2πi)) = ϕ(x)`, and is Gevrey asymptotic
  of order `1/k` when `ϕ` is exponentially flat of order `k` (Loday-Richaud, Definition 1.4.1, p.
  26, and Theorem 1.4.2, p. 27, proof pp. 27–29).
- **Ramis–Sibuya** (`ramis_sibuya`): in a complete space, let `k > 0`, `ρ > 0` and `p ≥ 2` sectors
  `logSector αⱼ βⱼ ρ` of opening less than `2π` form a cyclic chain covering a full turn
  (`αⱼ < αⱼ₊₁ < βⱼ < βⱼ₊₁` for consecutive sectors, and the last sector overlaps the first shifted
  by `2π`; one sector cannot, being shorter than `2π`). If `fⱼ` is holomorphic on the `j`-th sector
  and bounded on each of its proper subsectors, and every consecutive difference, including
  `f₀(ζ − 2πi) − f_{p−1}(ζ)` across the wrap, is exponentially flat of order `k` on the overlap,
  then there is a Gevrey series `a` of order `1/k` to which every `fⱼ` is Gevrey asymptotic of order
  `1/k` on its sector (adapted from Loday-Richaud, Theorem 5.2.1, p. 140, with the remark after it:
  there the `fⱼ` have asymptotic expansions, Definition 1.1.1, p. 2, which makes them bounded on
  proper subsectors, and that is all the proof uses).

*Proof route.* Cauchy–Heine: Loday-Richaud's proof, pp. 27–29: deform the segment for the
continuation, expand `1/(t − x)` geometrically for the expansion, and use the residue theorem for
the variation; the estimate `∫ exp(−A/|t|^k) |t|^(−N−1) |dt| ≤ C A^(−N/k) Γ(N/k)` gives the Gevrey
bound. Ramis–Sibuya: the `E`-valued Cauchy–Heine integrals of the flat differences give `gⱼ`,
bounded on proper subsectors and Gevrey asymptotic of order `1/k`, with the same differences. The
continuation, the expansion and the Gevrey bound are norm estimates of the `E`-valued integrals.
The variation is reduced to the scalar residue theorem as in 2.5: each continuous linear
functional `ℓ` commutes with the integral (`ContinuousLinearMap.intervalIntegral_comp_comm`), so
`ℓ ∘ gⱼ` is the Cauchy–Heine integral of `ℓ` applied to the flat difference, its variation is
that scalar difference, and `SeparatingDual.eq_zero_of_forall_dual_eq_zero` gives the variation of
`gⱼ`. Then `fⱼ − gⱼ` glue to a holomorphic function on a punctured disc, bounded near `0` because
the closed proper subsectors still cover a full turn (the chain inequalities are strict), which
extends over `0` by the removable singularity theorem
(`Complex.differentiableOn_update_limUnder_of_bddAbove`), hence is Gevrey asymptotic of every order
to its Taylor series.

*Needs:* 2.1, 2.2; the residue theorem `TauCeti.Contour.classicalResidueTheorem_starConvex`;
Mathlib's removable singularity theorem, `ContinuousLinearMap.intervalIntegral_comp_comm` and
`SeparatingDual.eq_zero_of_forall_dual_eq_zero`.

**Checks.**
- `logSector 0 1 1` contains `−1 + 0.5i` (`Re = −1 < log 1 = 0`) and not `−1 + 1.5i`.
- `logSector α β ρ` is empty when `β ≤ α`. Negative control for `ρ > 0`: `logSector 0 1 0` is the
  non-empty `{Re ζ < 0, 0 < Im ζ < 1}` (Lean's `log 0 = 0`) while it has no proper subsector, so
  `IsGevreyAsymp` there says only that `f` is holomorphic; the theorems that conclude something on
  the sector assume `ρ > 0`.
- Opening beyond `2π`: `logSector (−3π/2) (3π/2) 1` contains `ζ` and `ζ + 2πi` for `Im ζ = −π`, two
  points over the same `x`; the Euler function has different values there (§4.4).
- The Euler function `E(x) = ∫₀^∞ e^(−ξ/x)/(1 + ξ) dξ` satisfies the defining bound of
  `IsGevreyAsymp 1` on `0 < x ≤ 1` with `C = A = 1`: at `N = 0`, `E(x) ≤ x ≤ 1`, and for `N ≥ 1`,
  `|R_N| ≤ (N − 1)! x^N ≤ N! x^N` (Loday-Richaud, Example 1.1.4, pp. 4–5). Negative control for the
  restriction `x ≤ 1`: `E(10) = 2.0146 > 1`.
- `exp(−1/x)` is exponentially flat of order `1` on `|arg x| < π/4` with `A = cos(π/4)`: at
  `r = 0.01` and `arg x = 0` it is `3.7·10⁻⁴⁴ ≤ 1.95·10⁻³¹`, with equality at `arg x = π/4`.
- Negative control for `0 < A` in `IsExpFlat`: with `A = 0` the condition says only that `f` is
  bounded, which `f = 1` satisfies; `1` is not Gevrey asymptotic to the zero series.
- Negative control for proper subsectors: `exp(−1/x)` on `|arg x| < π/2` is Gevrey asymptotic of
  order `1` to `0` on every proper subsector but not uniformly on the whole half-plane, where
  `|exp(−1/x)| → 1` along the boundary as `|x| → 0`.
- Optimal truncation for the Euler series on `x > 0` (`C = A = 1`, `B = e`): at
  `x = 0.1, 0.05, 0.02`, `N = 3, 7, 18` and the error is `1.56·10⁻³, 4.20·10⁻⁷, 6.88·10⁻¹⁷`, below
  `e·exp(−1/(e x)) = 0.0686, 1.73·10⁻³, 2.79·10⁻⁸`.
- Watson negative control (opening): `exp(−1/x)` on `|arg x| < π/4`, opening `π/2 < π`, satisfies
  the global bound with `k = 1` and `A = cos(π/4)` and is not zero; the opening `π/k` is needed.
- Watson negative control (global bound): `exp(−1/x)` on `|arg x| < π/2`, opening exactly `π`, is
  not zero and is exponentially flat on every proper subsector; the bound must be global.
- Borel–Ritt negative control (opening): the Euler series is Gevrey of order `1` but has no Gevrey
  asymptotic function on the sector `π/2 − ε < arg x < 3π/2 + ε` of opening `π + 2ε`, by §4.4.

### Dependencies

Layer 1; Mathlib (Cauchy estimates, Jensen's formula, removable singularities, identity theorem);
Tau Ceti (residue theorem on star-shaped domains).

## Layer 3: `k`-summability

### 3.1 Ramis's definition

**Definition** (`IsKSumOn`): `f` is a `k`-sum of `a` on the closed arc `[α, β]` when the arc is
`k`-wide, `β − α ≥ π/k`, and `f` is Gevrey asymptotic of order `1/k` to `a` on `logSector α′ β′ ρ`
for some `α′ < α`, `β′ > β` and `ρ > 0` (Loday-Richaud, Definitions 5.1.2, p. 135, and 5.1.6, p.
137).

**Definition** (`IsKSummableOn`): some `k`-sum on `[α, β]` exists.

**Definition** (`IsKSummable`): `IsKSummable k θ a` is `IsKSummableOn` on the arc
`[θ − π/(2k), θ + π/(2k)]`.

- **Algebra and ramification** (prose target): for `k > 0` and a closed arc of length `≥ π/k`, the
  `k`-summable series on it form a differential algebra and the `k`-sum is an isomorphism onto the
  sums (Loday-Richaud, Proposition 5.1.10, p. 138); `a` is `k`-summable on `[α, β]` exactly when
  `ramify r a` is `r k`-summable on `[α/r, β/r]`, with sum `f(r ζ)` (Proposition 5.1.11, p. 138).
  The algebra follows from 2.2 and 2.5.

*Needs:* 2.1, 2.2, 2.5.

### 3.2 The Borel–Laplace theorem

**Definition** (`rayNbhd`): `rayNbhd θ δ = {ξ ≠ 0 | |arg(ξ e^(−iθ))| < δ}`.

**Definition** (`kLaplace`): `kLaplace k θ ϕ ζ` is the integral over `r > 0` of
`k r^(k−1) W exp(−r^k W) ϕ(r e^(iθ))` with `W = exp(k(iθ − ζ)) = (e^(iθ)/x)^k`, that is
`∫ exp(−(ξ/x)^k) ϕ(ξ) d(ξ^k)/x^k` along the ray of argument `θ` (Loday-Richaud, Definition 5.3.5, p.
151, in the normalization `ξⁿ / Γ(1 + n/k)` of the Conventions).

**Definition** (`IsKBorelSummable`): the Borel transform of level `k` converges on a disc `|ξ| < R`
to `ϕ`, which continues holomorphically to `rayNbhd θ δ` for some `δ > 0` with
`‖ϕ(ξ)‖ ≤ K exp(A |ξ|^k)` there (Loday-Richaud, Definition 5.3.6, p. 152).

- **Borel–Laplace theorem** (`exists_isGevreyAsymp_kLaplace`): for `k > 0` in a complete space, if
  the Borel transform converges on `|ξ| < R` to `ϕ`, holomorphic on the disc and on `rayNbhd θ δ`
  with `‖ϕ(ξ)‖ ≤ K exp(A |ξ|^k)` there, then there is `f` such that (i) `f(ζ) = kLaplace k θ ϕ ζ`
  wherever `|k(Im ζ − θ)| < π/2` and `A < cos(k(Im ζ − θ)) exp(−k Re ζ)` (the half-plane `Re W > A`
  of convergence), and (ii) for every `δ′ ∈ (0, δ)` there is `ρ > 0` with `f` Gevrey asymptotic of
  order `1/k` to `a` on `logSector (θ − π/(2k) − δ′) (θ + π/(2k) + δ′) ρ`. In particular `a` is
  `k`-summable in the direction `θ` (Loday-Richaud, Proposition 5.3.7, pp. 152–153, and Theorem
  5.3.9, (ii) from (i), pp. 156–158).

*Proof route.* Gluing (Proposition 5.3.7): rotate so that `θ = 0` and take `δ < π/k`. The
substitution `u = r^k` gives `kLaplace k θ′ ϕ ζ = exp(−kζ) rayLaplace q (kθ′) (−kζ)` with
`q(t) = ϕ(t^(1/k))`, holomorphic on `|arg t| < kδ`, of growth `exp(A|t|)`, and with the expansion
`∑ bₙ t^(n/k)` at `0` (exponents `n/k + 1` in the notation of AsymptoticExpansions §4.3). So
AsymptoticExpansions' gluing theorem `rayLaplace_differentiableOn_and_eqOn`, with
`α₁ = −min(kδ, π)`, `α₂ = min(kδ, π)` and `σ = max(A, 0)`, gives holomorphy and agreement of the
Laplace integrals in directions `θ′ ∈ (−δ, δ)`; they glue to `f`. That theorem is scalar
(`q : ℂ → ℂ`): for `E`-valued `ϕ` apply it to `ℓ ∘ ϕ` for each continuous linear functional `ℓ`,
which commutes with the Bochner integral where it converges, and conclude with
`SeparatingDual.eq_zero_of_forall_dual_eq_zero`, as in 2.5. On the subsector about `θ′` of opening
`π/k` the Gevrey bound is Nevanlinna's estimate (5.3): split `ϕ` into its Taylor polynomial of
degree `N − 1` and the remainder, bound the remainder by `C A^N |ξ|^N / Γ(1 + N/k)` on the ray
(Cauchy estimates on the disc, the growth bound beyond it), and integrate against `|exp(−r^k W)|`.

*Needs:* 1.2, 2.1; AsymptoticExpansions §4.3; Mathlib's `Real.Gamma_eq_integral`.

### 3.3 Nevanlinna's theorem

- **Summability equals Borel–Laplace summability** (`isKSummable_iff_isKBorelSummable`): for
  `k > 0`, in a complete space, `a` is `k`-summable in the direction `θ` exactly when it is
  `k`-Borel–Laplace summable in that direction (Loday-Richaud, Proposition 5.3.12, p. 165, with
  Theorem 5.3.9, (i) from (ii), pp. 158–163).

*Proof route.* "If" is 3.2. "Only if": the sum is Gevrey asymptotic on a closed sector of opening
`> π/k` bisected by `θ`, which contains a Fatou petal on which Nevanlinna's global estimate (5.3)
holds; in `Z = 1/x^k` the inverse Laplace integral `(2πi)⁻¹ ∫ f(u) exp((ξ/u)^k) d(u^(−k))` along a
vertical line `Re Z = κ` defines the continuation of the Borel sum to a neighbourhood of the ray,
with the growth bound, as in Loday-Richaud, pp. 158–163; translate Loday-Richaud's normalization by
the derivative in `ξ^k` (Conventions).

*Needs:* 3.2.

### 3.4 Tauberian theorems

- **Second Martinet–Ramis Tauberian theorem** (`isGevrey_zero_of_isKSummable_of_isGevrey`): for
  `0 < k₁ < k₂`, a series `k₁`-summable in every direction outside finitely many classes modulo `2π`
  and Gevrey of order `1/k₂` is convergent (`IsGevrey 0`) (Loday-Richaud, Corollary 5.3.16, p. 174).
- **Pre-Tauberian theorem** (prose target): for `0 < k₁ < k₂` and `1/κ₁ = 1/k₁ − 1/k₂`, a series is
  `k₁`-summable on a closed arc `I₁` of length `π/k₁` exactly when the power series
  `borelTransform k₂ a` is `κ₁`-summable on the concentric arc of length `π/κ₁` and its `κ₁`-sum `ϕ`
  continues to an unbounded open sector containing that arc with `‖ϕ(ξ)‖ ≤ K exp(A |ξ|^k₂)`; the
  `k₁`-sum is then `kLaplace k₂ θ ϕ` in the bisecting direction `θ` and the directions near it
  (adapted from Loday-Richaud, Theorem 5.3.14, pp. 166–167, proof pp. 167–173).
- **First Martinet–Ramis Tauberian theorem** (`isKSumOn_of_isGevrey_of_isKSumOn`): in a complete
  space, for `0 < k₁ < k₂` and closed arcs `[α₁, β₁] ⊇ [α₂, β₂]` with `π/k₂ ≤ β₂ − α₂`, if `f` is a
  `k₁`-sum of a series Gevrey of order `1/k₂` on `[α₁, β₁]` (`IsKSumOn k₁ α₁ β₁ a f`), then the same
  `f` is a `k₂`-sum of it on `[α₂, β₂]` (Loday-Richaud, Corollary 5.3.15, p. 173).

*Proof route.* The pre-Tauberian theorem as in Loday-Richaud, by Nevanlinna-type estimates
(5.8)–(5.14), pp. 167–173, done there in full for `1/k₁ < 2/k₂`; the other case is reduced in the
text by splitting the sector into finitely many subsectors (p. 170), and ramification does not help
since it preserves `k₂/k₁`. Loday-Richaud's transform `∑ aₙ ξ^(n−k₂)/Γ(n/k₂)` is `(1/k₂) ξ^(1−k₂)`
times the `ξ`-derivative of `borelTransform k₂ a`; `κ₁`-summability and the growth bound pass
through `ξ d/dξ` and through its inverse `∫₀^ξ (·)(t)/t dt` on series without constant term (3.1 and
Cauchy estimates), so the statement transfers to this normalization. Corollary 5.3.15 from it, p.
173. Corollary 5.3.16: every closed arc of length `π/k₂` lies in an arc of length `π/k₁` on which
the series is `k₁`-summable, so by 5.3.15 it is `k₂`-summable in every direction, and a series
`k₂`-summable in every direction converges (Remark 5.1.8, p. 138).

*Needs:* 3.2, 3.3.

**Checks.**
- `kLaplace k θ` of `ξⁿ / Γ(1 + n/k)` is `exp(n ζ)`: errors below `10⁻⁵¹` at
  `(k, n) = (1, 3), (2, 5), (1/2, 2), (3, 4)` with `|k(Im ζ − θ)| < π/2`.
- Negative control for the normalization: inserting Loday-Richaud's `ξⁿ⁻ᵏ / Γ(n/k)` into `kLaplace`
  at `k = 2`, `n = 5`, `ζ = −0.7 + 0.3i` gives `0.0761 + 0.0959i`, not `x⁵ = 0.00214 + 0.0301i`.
- At level one, `kLaplace 1 θ` of the Borel transform `log(1 + ξ)` of the Euler series at `ζ`
  equals `rayLaplace (1/(1 + ξ)) θ (−ζ)`: `0.1733684399605435 + 0.2558426971328540i` at
  `ζ = −1 + 1.2i` on both sides, for `θ = 0` and for `θ = 0.5` (integration by parts).
- `kLaplace 1 θ ϕ ζ = exp(−ζ) rayLaplace ϕ θ (−ζ)`: for `ϕ = e^(−ξ)/(2 + ξ)`, `θ = 0.3`,
  `ζ = −1 + 1.2i` both sides are `0.355017306187434 − 0.145260021993111i`.
- `rayNbhd 0 (π/4)` contains `1 + 0.5i` and not `i`; negative control: it never contains `0`, where
  `arg 0 = 0` would otherwise admit it.
- `IsKSummable 1 0` holds for the Euler series (§4.4); negative control: `IsKSummable 1 π` fails
  (§4.4), and `IsKSummable 2 θ` fails for every `θ`, since the Euler series is not Gevrey of order
  `1/2` (Proposition 1.2.10).
- `IsKSummableOn k α β a` for a convergent `a` holds on every arc with `β − α ≥ π/k` (the sum is
  analytic at `0`).
- Negative control for the width condition in `IsKSumOn`: without it, the Euler series would be
  "`1`-summable" on `[π − 0.1, π + 0.1]` by the Gevrey Borel–Ritt theorem 2.4 (opening
  `0.2 + ε < π`), although it is not `1`-summable in the direction `π`.
- `IsKBorelSummable 1 0` holds for the Euler series with `ϕ = log(1 + ξ)`, `R = 1`, `δ = π/2` and
  any `A > 0`; negative control: with `θ = π` the ray meets the branch point `ξ = −1`.
- A convergent series is `IsKBorelSummable k θ` for every `k > 0` and `θ`: its Borel transform of
  level `k` is entire with growth `K exp(A |ξ|^k)`.
- Tauberian negative control: the Leroy series is Gevrey of order `1/2` and `1`-summable only in
  the directions `|θ| < π/4` modulo `π` (Loday-Richaud, Example 5.3.17, p. 174), not in all but
  finitely many, and it diverges; so the hypothesis "all but finitely many" cannot be weakened to an
  open set of directions.

### Dependencies

Layers 1–2; AsymptoticExpansions §4.3; Tau Ceti (Cauchy's theorem); Mathlib's Gamma integral.

## Layer 4: level one: minors, convolution, Stokes jumps and the Euler series

### 4.1 Minors and convolution

**Definition** (`minor`): `minor a n = a_{n+1} / n!`.

**Definition** (`borelConv`): `borelConv ϕ ψ ξ = ∫₀¹ ξ ϕ(t ξ) ψ((1 − t) ξ) dt`, the convolution
`∫₀^ξ ϕ(η) ψ(ξ − η) dη` along the segment (Delabaere, Proposition 3.4, p. 38).

- **Minor of a product** (`hasSum_minor_mul`): if the minors of `a` and `b` converge to `ϕ` and `ψ`
  on `|ξ| < R`, the minor of the Cauchy product converges there to `a₀ ψ + b₀ ϕ + borelConv ϕ ψ`
  (Delabaere, Definition 3.5 and Proposition 3.4, p. 38; Loday-Richaud, p. 147).

*Proof route.* Coefficientwise, `∫₀¹ tⁱ (1 − t)ʲ dt = i! j!/(i + j + 1)!` (Hurwitz's formula of
Delabaere, Definition 3.5); sum the absolutely convergent double series.

*Needs:* Mathlib's Beta integral and interval integrals.

### 4.2 Laplace integrals along a ray

The Laplace integral of a minor along the ray of argument `θ` is
`rayLaplace ϕ θ z = e^(iθ) ∫₀^∞ exp(−e^(z+iθ) r) ϕ(r e^(iθ)) dr`, the definition of
AsymptoticExpansions §4.3 (consumed; a verbatim local copy is in `Suggested.lean`), taken at
`exp z = 1/x`; it is `∫₀^(∞ e^(iθ)) e^(−ξ/x) ϕ(ξ) dξ` (Loday-Richaud, Definition 5.3.1 (ii), p. 146;
Delabaere, Definition 3.8, p. 39).

- **Convolution and Laplace** (`rayLaplace_borelConv`): if `ϕ` and `ψ` are holomorphic on `|ξ| < R`
  and on `rayNbhd θ δ`, with `|ϕ|, |ψ| ≤ K exp(A |ξ|)` there, then `borelConv ϕ ψ` is holomorphic on
  the same set, satisfies `|borelConv ϕ ψ| ≤ K′ exp(A′ |ξ|)` on `rayNbhd θ δ` for every `A′ > A`,
  and `rayLaplace (borelConv ϕ ψ) θ z = rayLaplace ϕ θ z · rayLaplace ψ θ z` whenever
  `Re(e^(z+iθ)) > A` (Delabaere, Lemma 3.3, p. 43, and Proposition 3.4, p. 38).
- **Summability algebra at level one** (prose target): products of `1`-Borel–Laplace summable
  series in a direction are summable, with the product of the sums; this is 3.1 at `k = 1`, or
  directly 4.1 with the convolution bound above.

*Proof route.* The domain is star-shaped about `0`, so the segment `[0, ξ]` stays in it and the
convolution is holomorphic (differentiation under the integral); the bound is `|ξ| K² exp(A|ξ|)`.
The product formula is Fubini (`MeasureTheory.integral_prod`) with the substitution `ξ = η + η′` on
the ray.

*Needs:* 4.1, 3.2 (`rayNbhd`); AsymptoticExpansions §4.3 (`rayLaplace`).

### 4.3 Lateral sums and the Stokes jump

- **Jump across a simple pole** (`rayLaplace_sub_rayLaplace_of_simplePole`): let `0 < ε < δ ≤ π/2`,
  `R > 0`, `A₀ > 0` and `ω = A₀ e^(iθ)`. If `ϕ(ξ) = c/(ξ − ω) + h(ξ)` on `{|ξ| < R} ∪ rayNbhd θ δ`
  minus `ω`, with `h` holomorphic there and `|h(ξ)| ≤ K exp(B|ξ|)` on `rayNbhd θ δ`, then for every
  `z` with `Re(e^(z+i(θ ± ε))) > max(B, 0)`,
  `rayLaplace ϕ (θ − ε) z − rayLaplace ϕ (θ + ε) z = 2πi c exp(−ω e^z)`, that is `2πi c exp(−ω/x)`
  at `exp z = 1/x` (the Euler case is Loday-Richaud, (1.3), p. 5, and Comment 5.1.1, p. 135).

*Proof route.* The two rays and an arc of radius `T` bound a sector containing `ω`, traversed
counterclockwise; the arc integral tends to `0` because `Re(e^(z+iθ′)) > B` for every `θ′` between
`θ − ε` and `θ + ε` (the set of such `θ′` is an arc of length less than `π` containing both ends,
and `2ε < π`); the residue theorem gives `2πi c exp(−ω/x)`.

*Needs:* 4.2; `TauCeti.Contour.classicalResidueTheorem_starConvex`.

### 4.4 The Euler series

**Definition** (`eulerCoeff`): `eulerCoeff 0 = 0` and `eulerCoeff n = (−1)ⁿ⁻¹ (n − 1)!` for `n ≥ 1`,
the coefficients of `∑ (−1)ⁿ n! xⁿ⁺¹` (Loday-Richaud, Example 1.1.4, p. 4).

- **Summability** (`euler_isKSummable`): the Euler series is `1`-summable in every direction
  `θ ∈ (−π, π)` and not in the direction `π` (Loday-Richaud, Example 1.1.4, pp. 4–5, Comments 5.1.5,
  p. 137, and 5.1.9, p. 138).
- **The Euler equation** (`euler_rayLaplace_ode`): for `θ ∈ (−π, π)` and `Re(e^(z+iθ)) > 0`, the
  function `E = rayLaplace (1/(1 + ξ)) θ` satisfies `E(z) − e^(−z) E′(z) = e^(−z)`, which is
  `x² dE/dx + E = x` at `exp z = 1/x` (Loday-Richaud, Example 1.1.4, (1.1), p. 4).

*Proof route.* The Borel transform at level one is `log(1 + ξ)`, holomorphic on `rayNbhd θ δ` for
`|θ| + δ < π` and of growth below `exp(A|ξ|)` for every `A > 0`; apply 3.2 (and `kLaplace 1` of it
is `rayLaplace` of the minor `1/(1 + ξ)` at `−ζ`, by integration by parts). Not in the direction
`π`: a sum there would agree, by 2.5, with the sums from directions just below and just above `π`,
so the jump of 4.3 (`c = 1`, `ω = −1`) would be `0`; but `2πi e^(1/x) ≠ 0`. The equation:
differentiate under the integral (in `x`: `x² dE/dx = ∫ e^(−ξ/x) ξ/(1 + ξ) dξ`) and use
`ξ/(1 + ξ) = 1 − 1/(1 + ξ)`.

*Needs:* 3.2, 4.2, 4.3.

### 4.5 Late terms

- **Late terms from a simple pole** (prose target): if the minor is `c/(ξ − ω) + h(ξ)` with `h`
  holomorphic on `|ξ| < |ω| + η` for some `η > 0`, then for every `η′ < η`,
  `aₙ = −c (n − 1)! ω^(−n) + O((n − 1)! (|ω| + η′)^(−n))` (the Cauchy estimate for `h`, since
  `aₙ₊₁ = n! minor a n` and `c/(ξ − ω)` has coefficients `−c ω^(−n−1)`).

*Needs:* 4.1.

**Checks.**
- `minor eulerCoeff n = (−1)ⁿ`, the Taylor coefficients of `1/(1 + ξ)`.
- `borelConv (1/(1 + ξ)) (1/(1 + ξ)) = 2 log(1 + ξ)/(2 + ξ)`; at `ξ = 0.3` both are
  `0.22814283866738352`, and the first `12` coefficients of the minor of the square of the Euler
  series match the Taylor coefficients `0, 1, −1, 5/6, −2/3, …` of `2 log(1 + ξ)/(2 + ξ)`.
- `hasSum_minor_mul` with nonzero constant terms: the coefficient identity holds exactly for
  integer test sequences, `n < 8`; negative control: without the terms `a₀ ψ + b₀ ϕ` it fails for
  `a = b = (1, 1, 0, …)` (minor of the product `1 + 2x + x²` is `2, 1`; the convolution of the
  minors `1` and `1` is `ξ`).
- `rayLaplace (borelConv ϕ ψ) 0.2 z = rayLaplace ϕ 0.2 z · rayLaplace ψ 0.2 z` for `ϕ = 1/(1 + ξ)`,
  `ψ = e^(−ξ)/(2 + ξ)`, `exp z = 1/(0.3 + 0.1i)`: both sides are
  `0.02442063208814 + 0.01293667840101i`.
- Lateral jump for the Euler minor (`θ = π`, `ω = −1`, `c = 1`): at `z = log 2 + iπ` (`x = −0.5`),
  `ε = 0.2` the jump is `0.85033666317527i = 2πi e^(−2)`; at `z = 0.9 + 2.9i`, `ε = 0.3`, it is
  `−0.32015859179267 + 0.47976395418627i`, equal to `2πi exp(e^z)`; the same values in `x`
  (`x = −0.5` and `x = −0.4 + 0.1i`) were checked with the integral written in `x`.
- Negative control for orientation: `rayLaplace ϕ (θ + ε) z − rayLaplace ϕ (θ − ε) z` gives
  `−2πi c exp(−ω e^z)`.
- No junk point: `rayLaplace` is used in the coordinate `z`, where `x = 0` does not occur; at
  `A < 0` the hypothesis of `rayLaplace_borelConv` admits `Re(e^(z+iθ)) ≤ 0`, where the identity
  still holds (both sides are absolutely convergent integrals along the ray and Fubini applies).
- The Euler equation: residuals below `10⁻⁴¹` at `(θ, z)` equal to `(0, 1.2)`, `(0.5, 1.5 − 0.4i)`
  and `(2.5, 1 − 2.3i)`, and below `10⁻⁵¹` in the `x` form at `(0, 0.3)`, `(0.5, 0.2 + 0.1i)` and
  `(2.5, −0.3 + 0.25i)`.
- `eulerCoeff` is `0, 1, −1, 2, −6, 24` at `n = 0, …, 5`, and it satisfies the Euler equation
  formally: the coefficients of `x² y′ + y` are `0, 1, 0, 0, …`.
- Late terms: `−c (n − 1)! ω^(−n)` with `c = 1`, `ω = −1` is `1, −1, 2, −6, 24, −120` for
  `n = 1, …, 6`, exactly `eulerCoeff`; negative control: with `+c` the signs are all wrong.

### Dependencies

Layer 3; AsymptoticExpansions §4.3; Mathlib (Beta integral, Fubini); Tau Ceti (residue theorem).

## Layer 5: multisummability

### 5.1 Multi-levels and multisums

**Definition** (`ramify`): `ramify r a m = a_{m/r}` when `r ∣ m` and `0` otherwise, the coefficients
of `∑ aₙ t^(rn)`.

**Definition** (`IsMultiArc`): levels `0 < k₀ < k₁ < ⋯ < k_ν` and closed arcs `[αⱼ, βⱼ]` nested
decreasingly with `βⱼ − αⱼ ≥ π/kⱼ` (Loday-Richaud, Definition 7.2.9, p. 205).

**Definition** (`IsMultisum`): `F` is a multisum of `a` on the multi-arc when, for some `r ≥ 1` with
`r k₀ > 1/2`, `ramify r a` is the sum of series `bⱼ` with `bⱼ` `r kⱼ`-summable on `[αⱼ/r, βⱼ/r]`
with sum `gⱼ`, and `F(ζ) = ∑ⱼ gⱼ(ζ/r)` on a sector containing the last arc (Loday-Richaud,
Definitions 7.5.2, p. 220, and 7.5.5, p. 222).

The ramification is needed: when `1/k₀ − 1/k₁ ≥ 2` a multisummable series need not split into pieces
in integer powers of `x` (Loday-Richaud, Proposition 7.5.7, p. 223).

*Needs:* 3.1.

### 5.2 Uniqueness

- **Uniqueness** (`IsMultisum.eventuallyEq`): in a complete space, two multisums of one series on
  one multi-arc agree on a sector containing the last arc (Loday-Richaud, Proposition 7.5.1, pp.
  219–220, and the uniqueness argument after Definition 7.5.5, p. 222).

*Proof route.* Pass to a common ramification `R = lcm(r, r′)` (Definition 7.5.5). The difference of
the two splittings is a sum `u = v₀ + ⋯ + v_m` with `vⱼ` `kⱼ`-summable on the `j`-th arc and `u` the
difference of the last pieces, Gevrey of order `1/k_(m+1)`. Loday-Richaud proves Proposition 7.5.1
with the multi-level Tauberian Theorem 7.7.5, p. 233, proved in a framework (the sheaf spaces of
wild analytic continuation of Loday-Richaud, §3.6.2, p. 116) not built here; here use induction with
the first Tauberian theorem 3.4 instead: `v₀ = u − (v₁ + ⋯ + v_m)` is Gevrey of order `1/k₁`, so 3.4
makes it `k₁`-summable on the arc of level `1`, with the same sum there; merge it into `v₁` and
repeat. The sums then agree on the last arc by Watson uniqueness 2.5.

*Needs:* 2.5, 3.1, 3.4, 5.1.

### 5.3 The cochain characterization

- **Malgrange–Ramis characterization** (prose target): for a multi-arc with `k₀ > 1/2` and
  `β₀ − α₀ < 2π` (arcs of the circle, as in the source, whose arcs are arcs of `S¹`), `a` has a
  multisum `F` exactly when there is a finite covering of a full turn by sectors and holomorphic
  functions `fᵢ` on them, each asymptotic to `a` on its sector (Poincaré asymptotics suffices: with
  the flat differences, 2.6 makes each `fᵢ` Gevrey asymptotic of order `1/k₀` to `a`) and bounded on
  proper subsectors, every consecutive difference exponentially flat of order `k₀`, the differences
  on sectors meeting `[αⱼ, βⱼ]` flat of order `kⱼ₊₁` (`j < ν`) and no difference on the sectors
  meeting the last arc; then `F` is the function given there (Loday-Richaud, Definitions 7.2.10, p.
  206, and 7.3.1, p. 209, Remark 7.2.11, p. 206, Proposition 7.3.2, p. 209, and Theorem 7.5.3, p.
  220).
- **Single levels are multisummable** (prose target): a series `kⱼ`-summable on `[αⱼ, βⱼ]` is
  multisummable on the multi-arc with sum its `kⱼ`-sum (Loday-Richaud, Proposition 7.2.14 (ii), p.
  207).
- **Products** (`IsMultisum.mul`): the multisum of a Cauchy product is the product of the multisums
  (Loday-Richaud, Proposition 7.2.14 (i), p. 207, transported by Theorem 7.5.3, p. 220).

The characterization and the single levels are the forms in which formal solutions of linear systems
are proved multisummable (Loday-Richaud, Theorem 7.3.5, p. 210); that theorem rests on the main
asymptotic existence theorem and is beyond both this roadmap and the sibling roadmap on irregular
singularities.

*Proof route.* Proposition 7.3.2 by the Ramis–Sibuya theorem 2.6 (one direction) and Borel–Ritt 2.4
(the other); Theorem 7.5.3 as in Loday-Richaud, pp. 220–222, with the Malgrange–Ramis Lemma 7.2.3,
p. 202. Products: in the cochain form the product of two 0-cochains has differences
`f g − f′ g′ = f (g − g′) + (f − f′) g′`, flat of the same orders since the factors are bounded on
proper subsectors (Proposition 7.2.14 (i)); translate back by Theorem 7.5.3.

*Needs:* 2.4, 2.6, 5.2.

### 5.4 The Ramis–Sibuya series

**Definition** (`rsCoeff`): the coefficients of the Euler series plus the Leroy series
`∑ (−1)ⁿ n! x²ⁿ⁺²` (Loday-Richaud, Example 7.1.1, p. 198).

- **No single level, but multisummable** (`ramisSibuya_series`): the Ramis–Sibuya series is
  `k`-summable for no `k > 0` in the direction `π/2`, and it has a multisum on the multi-level
  `(1, 2)` with arcs `[0, π] ⊇ [0, π/2]` (Loday-Richaud, Example 7.1.1, pp. 198–199, and Example
  7.2.8, p. 205).

*Proof route.* Not `k`-summable: for `k > 1` it is not Gevrey of order `1/k`; for `k = 1` the
direction `π/2` is outside `(−π/4, π/4)` modulo `π`, where the Leroy series is `1`-summable only;
for `k < 1` the first Tauberian theorem 3.4 would make it `1`-summable there. Multisummable: with
`r = 1` split into the Euler series, `1`-summable on `[0, π]` (§4.4), and the Leroy series,
`2`-summable on `[0, π/2]` (its `2`-sum is the Euler sum at `x²`, by 3.1 with `r = 2`).

*Needs:* 3.1, 3.4, 4.4, 5.1.

**Checks.**
- `ramify 2 a` is `a₀, 0, a₁, 0, a₂, …`.
- `ramify 1 a = a`.
- Negative control: `ramify 0 a m` is `a₀` at `m = 0` and `0` elsewhere (`0 ∣ m` only for `m = 0`,
  and `m/0 = 0`), which is why `IsMultisum` demands `r > 0`.
- `IsMultiArc ![1, 2] ![0, 0] ![π, π/2]` holds: `π ≥ π/1`, `π/2 ≥ π/2`, `[0, π/2] ⊆ [0, π]`.
- Negative control for `IsMultiArc`: `![2, 1]` (decreasing levels) fails `StrictMono`, and the arcs
  `[0, π/2] ⊆ [0, π]` in the order `![π/2, π]` fail the nesting.
- With `ν = 0`, `k > 1/2` and `β − α ≥ π/k`, `IsMultisum ![k] ![α] ![β] a F` with `r = 1` is the
  `k`-summability of `a` on `[α, β]` with sum `F` (one piece, `b₀ = a`).
- `rsCoeff` is `0, 1, 0, 2, −7, 24, −118, 720, −5046` at `n = 0, …, 8`.
- The Ramis–Sibuya equation: with `RS = x⁵(2 − x) d²/dx² + x²(4 + 5x² − 2x³) d/dx + 2(2 − x + x²)`,
  the coefficients of `RS` applied to the formal series are `0, 4, 2, 10, −3, 0, 0, …` up to degree
  `30` (Loday-Richaud, Example 7.1.1, p. 198); the Leroy equation `x³ y′ + 2y = 2x²` holds formally.
- Negative control for multisummability: the arc `[π/2 − ε, 3π/2 + ε]` as the level-`0` arc
  (Loday-Richaud's `I₁`) contains the Stokes arc `[π/2, 3π/2]` of the Euler series, and the
  Ramis–Sibuya series is not `(1, 2)`-summable on such a multi-arc (Loday-Richaud, Example 7.2.8, p.
  205).

### Dependencies

Layers 2–4.

## Layer 6: resurgence

### 6.1 Continuable germs

**Definition** (`IsOmegaContinuable`): `ϕ` is holomorphic on a disc `|ξ| < r` that meets `Ω` at most
in `0`, and continues analytically (`TauCeti.ContinuesAlong`) along every continuous path
`c : [0, 1] → ℂ \ Ω` that starts in that disc (Delabaere, Definition 3.7, p. 39).

*Needs:* Tau Ceti's continuation along paths (`TauCeti.ContinuesAlong`,
`TauCeti.IsAnalyticContinuationAlong`), with its uniqueness lemmas and the monodromy theorem
(`TauCeti/Analysis/Complex/Conformal/Monodromy.lean`).

### 6.2 Convolution with an entire germ

- **Entire germs act on continuable germs** (`isOmegaContinuable_borelConv_of_differentiable`): the
  convolution of an entire function `ϕ` with an `Ω`-continuable germ `ψ` is `Ω`-continuable.

*Proof route.* Write `borelConv ϕ ψ ξ = ∫₀^ξ ψ(η) ϕ(ξ − η) dη`. Along a path `c` in `ℂ \ Ω` starting
at `c(0)` in the disc, let `ψ_t` be the continuation of `ψ` along `c` up to time `t` and define, for
`ξ` near `c(t)`, the integral of `ψ(η) ϕ(ξ − η)` along the segment from `0` to `c(0)`, then along
`c` up to time `t` (with the elements `ψ_s`), then along the segment from `c(t)` to `ξ` (with
`ψ_t`). This is holomorphic in `ξ` (`ϕ` is entire), equals the convolution for `t = 0` by Cauchy's
theorem in the disc (`TauCeti.Contour.cauchyTheorem_starConvex`), and its germs are locally constant
in `t` by Cauchy's theorem in the small discs on which `ψ_s` is defined. The general convolution
theorem, with both factors continuable, is in *Beyond this roadmap*.

*Needs:* 4.1, 6.1; `TauCeti.Contour.cauchyTheorem_starConvex`.

**Checks.**
- `1/(1 − ξ)` is `{1}`-continuable and not `∅`-continuable.
- `log(1 − ξ)` is `{1}`-continuable; its continuation around `1` changes it by `2πi`, so it is not
  the restriction of a function on `ℂ \ {1}`.
- Negative control for the disc condition: with `Ω = {1/2}` and `ϕ = 1/(1 − ξ)`, the radius must be
  at most `1/2` although `ϕ` is holomorphic on `|ξ| < 1`; with `r = 1` the disjointness fails.
- Negative control for the paths: `ϕ = 1/(1 − ξ)` is not `{2}`-continuable, since the path
  `c(t) = 3t/2` avoids `2` but no function element is analytic at `c(2/3) = 1`.
- `6.2` at `ϕ = exp`, `ψ = 1/(1 − ξ)`: `borelConv` is `e^ξ ∫₀^ξ e^(−s)/(1 − s) ds`
  (`0.41227039380346451` at `ξ = 0.3` both ways), which is `{1}`-continuable.
- Negative control for an entire factor:
  `borelConv (1/(1 − ξ)) (1/(1 − ξ)) = −2 log(1 − ξ)/(2 − ξ)` (`0.63853202970748835` at `ξ = 0.4`
  both ways); every path from the disc to `2` avoiding `1` reaches `2` with
  `log(1 − 2) = ±iπ + 2πim`, so the continuation has a pole at `2` with residue `2 log(1 − 2) ≠ 0`:
  the convolution of two `{1}`-continuable germs is `{1, 2}`-continuable but not `{1}`-continuable,
  which is why the general theorem needs `Ω₁ + Ω₂`.

### Dependencies

Layer 4; Tau Ceti (continuation along paths, Cauchy's theorem).

## Downstream consumers

The sibling roadmap on irregular singularities of linear systems consumes §2.1 (`logSector` and
Gevrey asymptotics), §2.6 (Cauchy–Heine, and Ramis–Sibuya for its Gevrey bound) and §3.1
(`k`-summability) for the summability of formal solutions, and checks its examples against the jump
of §4.3 and the Euler series of §4.4. Natural further consumers are the exact WKB analysis and the
resurgence of Painlevé transcendents (Beyond).

## Scope and ownership

The roadmap is complete when every target below is a theorem of the `TauCeti` namespace with the
hypotheses stated here, every owned definition has the API its Checks name, and every statement in
`Suggested.lean` is proved.

Owned here:
- Gevrey series `IsGevrey` and the Borel transform `borelTransform` (Layer 1);
- sectors `logSector`, Gevrey asymptotics `IsGevreyAsymp`, exponential flatness `IsExpFlat`, their
  algebra, flatness, optimal truncation, the Gevrey Borel–Ritt theorem, Watson's lemma and
  uniqueness, the Cauchy–Heine and Ramis–Sibuya theorems (Layer 2);
- `k`-summability `IsKSumOn`, `IsKSummableOn`, `IsKSummable`, the Laplace transform `kLaplace`,
  `rayNbhd`, `IsKBorelSummable`, the Borel–Laplace and Nevanlinna theorems and the Martinet–Ramis
  Tauberian theorems (Layer 3);
- `minor`, `borelConv`, the convolution and Laplace product, the lateral jump, the Euler series
  `eulerCoeff` and the late-terms law (Layer 4);
- `ramify`, `IsMultiArc`, `IsMultisum`, uniqueness, products, the cochain characterization and the
  Ramis–Sibuya series `rsCoeff` (Layer 5);
- `IsOmegaContinuable` and the action of entire germs by convolution (Layer 6).

**Not owned here.**
- Poincaré asymptotic expansions and their Borel–Ritt theorem are owned by
  [AsymptoticExpansions](../AsymptoticExpansions/README.md) §§1.3–1.6, and its Watson's lemma
  (§§3.3, 4.2) is the expansion of a Laplace integral, a different theorem from §2.5 here. Its §4.3
  owns `rayLaplace` and the gluing of Laplace integrals over neighbouring rays, consumed here in
  §§3.2 and 4.2–4.4. Its §10.4 owns the solutions at an irregular singularity of rank one with their
  Stokes multipliers (DLMF 2.7.17) and late coefficients (DLMF 2.7.12–2.7.18), the
  differential-equation counterpart of §4.5; it excludes only the remainder theory of DLMF §2.11,
  and §4.3 here is the Stokes jump of Borel sums.
- Écalle's convolution theorem for two continuable germs and the resurgent algebra are in *Beyond
  this roadmap*, with Sauzin's volume I cited by title.
- Linear differential systems at irregular singular points: formal structure, sectorial existence,
  the summability of their formal solutions at a single level (Loday-Richaud, Theorem 5.2.5, p. 142)
  and their Stokes matrices belong to the sibling roadmap on irregular singularities of linear
  systems; the multisummability of their formal solutions (Theorem 7.3.5, p. 210) is beyond both
  roadmaps.
- The Mittag-Leffler function and the Laplace rules of fractional calculus belong to the roadmap on
  fractional calculus and Mittag-Leffler functions; nothing here uses them.
- Coefficient asymptotics from singularities of convergent generating functions belong to
  [AsymptoticExpansions](../AsymptoticExpansions/README.md) §13.6 (Darboux) and to the roadmap on
  analytic combinatorics; §4.5 here concerns minors of divergent series.
- The formal Borel transform of `E`- and `G`-functions in
  [DiophantineApproximationAndTranscendence](../DiophantineApproximationAndTranscendence/README.md)
  and the Borel transform of measures in
  [SelfAdjointSpectralTheory](../OperatorTheory/SelfAdjointSpectralTheory/README.md) are unrelated
  notions with the same name.

## Exact supplier contracts

### From [AsymptoticExpansions](../AsymptoticExpansions/README.md)

- §4.3: `rayLaplace q θ ζ = e^(iθ) ∫₀^∞ exp(−e^(ζ+iθ) r) q(r e^(iθ)) dr` and its strip
  `rayLaplaceDomain σ θ` (verbatim local copies in `Suggested.lean`, with docstrings naming the
  owner), and its theorem `rayLaplace_differentiableOn_and_eqOn`: for `−π < α₁ < 0 < α₂ < π`, `q`
  holomorphic on `α₁ < arg t < α₂` with a power-type expansion at `0` and growth `O(e^(σ|t|))`,
  `σ ≥ 0`, on closed subsectors, each `rayLaplace q θ` (`θ ∈ (α₁, α₂)`) is holomorphic on its strip
  and any two agree on the overlap of their strips. Used in §3.2 (gluing) and §§4.2–4.4 (the
  level-one Laplace integral).

### From Tau Ceti

- `TauCeti.Contour.cauchyTheorem_starConvex` (`TauCeti/Analysis/Contour/StarConvex.lean`,
  imported): Cauchy's theorem for closed piecewise `C¹` curves in a star-shaped open set. Used in
  §6.2 (change of path).
- `TauCeti.Contour.classicalResidueTheorem_starConvex` (same file): the residue theorem with
  winding numbers on a star-shaped open set. Used in §§2.6 (Cauchy–Heine variation) and 4.3.
- `TauCeti.ContinuesAlong` and `TauCeti.IsAnalyticContinuationAlong`
  (`TauCeti/Analysis/Complex/Conformal/Continuation/Basic.lean`, imported): a germ carried along a
  path `c : [0, 1] → ℂ` by function elements analytic at `c(t)` and locally constant as germs in
  `t`. Used in `IsOmegaContinuable` (§6.1) and §6.2.

### From Mathlib

- `Real.Gamma`, `Real.Gamma_pos_of_pos`, `Real.Gamma_nat_eq_factorial`, `Real.Gamma_eq_integral`:
  the Borel transform (§1.2) and the Gamma integrals of §§2.4, 3.2 and the Checks.
- `FormalMultilinearSeries.ofScalars`, `FormalMultilinearSeries.radius`: §1.2.
- `Stirling.factorial_isEquivalent_stirling`: the route of §1.2.
- `AnalyticOnNhd.circleAverage_log_norm` (Jensen's formula): §2.5.
- `AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq` (identity theorem): §§2.5, 5.2.
- `Complex.differentiableOn_update_limUnder_of_bddAbove` (removable singularities): §2.6.
- `MeasureTheory.integral_prod` (Fubini): §4.2.
- `SeparatingDual.eq_zero_of_forall_dual_eq_zero`: the reduction to scalars in §§2.5, 2.6, 3.2.
- `ContinuousLinearMap.intervalIntegral_comp_comm`: the reduction to scalars in §2.6.
- `Nat.factorial_le_pow`: §2.3.

## Beyond this roadmap (a roadmap for a roadmap; do not implement)

- **Berry smoothing and hyperasymptotics**: the error-function smoothing of the Stokes jump across
  a Stokes line and the re-expansion of remainders at optimal truncation; sources by title: Paris,
  *Hadamard Expansions and Hyperasymptotic Evaluation*; Olver, *Asymptotics and Special Functions*.
- **Exact WKB analysis**: Borel summability and Voros connection formulas for Schrödinger equations
  with a large parameter; source by title: Iwaki and Nakanishi, *Exact WKB analysis and cluster
  algebras*.
- **Écalle's convolution theorem and the resurgent algebra**: for closed discrete `Ω₁`, `Ω₂` with
  `Ω₁ ∪ Ω₂ ∪ (Ω₁ + Ω₂)` closed and discrete, the convolution of an `Ω₁`-continuable and an
  `Ω₂`-continuable germ is continuable off that set (stated in Delabaere, Theorem 3.2, p. 39, as a
  reminder, where the display of `Ω₁ + Ω₂` misprints `ω₂ ∈ Ω₁` for `ω₂ ∈ Ω₂`; Delabaere proves the
  case of `ℤ` on the first sheets, §4.3 and Theorem 4.1, pp. 79–87, by a symmetric homotopy whose
  construction is partly left to the reader); hence, for `Ω + Ω ⊆ Ω`, the `Ω`-resurgent series form
  an algebra. The proof is in Sauzin, *Divergent Series, Summability and Resurgence I*, cited by
  title.
- **Alien calculus**: alien derivations, the bridge equation and Stokes automorphisms (Écalle;
  Sauzin, *Divergent Series, Summability and Resurgence I*, by title).
- **Resurgent composition and nonlinear equations**: stability of resurgent series under
  substitution and inversion, and the summability of formal solutions of nonlinear equations
  (Braaksma; Delabaere's treatment of Painlevé I in volume III, chapters 5–6).
- **Further approaches to multisummability**: Écalle's acceleration, Balser–Tougeron iterated
  Laplace integrals (Loday-Richaud, Definition 7.4.4 and Theorem 7.4.5, p. 218), the relative Watson
  lemma (Loday-Richaud, Theorem 7.2.1, p. 200, proved there only through the Tauberian theorem), and
  `k`-fine summability (Definition 5.3.11, p. 164).

## Prior formalization

- **[lean-CKMA](https://github.com/bjbraams/lean-CKMA)** (the author's project, Apache 2.0, commit
  f2c08ab): its synopsis file `SYNOPSIS50.md` lists Gevrey asymptotics, Borel–Laplace summation,
  multisummability and resurgence as entries 50.42–50.56 and 50.72 (covered by Layers 1–6 here, with
  50.48, 50.53, 50.54, 50.56 and 50.72 in Beyond). Of these only 50.45 is begun in Lean, at level
  one, in `CKMA/Analysis/Asymptotics/BorelLaplace.lean`: a Borel transform continued with
  exponential growth to a sector of opening less than `π` about a ray is summed by the Laplace
  integral along that ray on sectors of opening between `π` and `π` plus that opening (§3.2 here at
  `k = 1`); the holomorphy of the Laplace integral and a first-order remainder bound are proved, and
  the summation theorem itself is stated with `sorry`.
- Formalized in Tau Ceti, outside the pinned revision, and named here only: the formal Borel
  transform of power series, the purely algebraic map `xⁿ ↦ xⁿ/n!`, under which the Cauchy product
  of transforms is the binomial (Hurwitz) product of coefficients. It has no analytic Borel sum.

## References

- E. Delabaere, *Divergent Series, Summability and Resurgence III. Resurgent Methods and the First
  Painlevé Equation*, Lecture Notes in Mathematics 2155, Springer, 2016. Used: Definitions 3.4 and
  3.5 and Proposition 3.4, p. 38; Definitions 3.7 and 3.8 and Theorem 3.2, p. 39; Lemma 3.3, p. 43;
  §4.3, pp. 79–84; Definition 4.20 and Theorem 4.1, pp. 85–87.
- M. Loday-Richaud, *Divergent Series, Summability and Resurgence II. Simple and Multiple
  Summability*, Lecture Notes in Mathematics 2154, Springer, 2016. Used: Definitions 1.0.2 and
  1.1.1, p. 2; Example 1.1.4 and (1.1)–(1.3), pp. 4–5; Definition 1.2.1, p. 14; Proposition 1.2.4,
  pp. 14–16; Definition 1.2.7 and (1.13), p. 16; Proposition 1.2.10, p. 17; Proposition 1.2.11, p.
  18; Proposition 1.2.12, pp. 18–19; Definition 1.2.15, p. 20; Proposition 1.2.17, pp. 20–21;
  Theorem 1.3.1, p. 22, proof pp. 22–25; Definition 1.4.1, p. 26; Theorem 1.4.2, p. 27, proof pp.
  27–29; Comment 5.1.1 and Definition 5.1.2, p. 135; Theorem 5.1.3 and Corollary 5.1.4, p. 136;
  Comments 5.1.5, Definition 5.1.6 and Notation 5.1.7, p. 137; Remark 5.1.8, Comment 5.1.9 and
  Propositions 5.1.10–5.1.11, p. 138; Theorem 5.2.1, p. 140; Theorem 5.2.5, p. 142; Definition
  5.3.1, pp. 145–146; p. 147; Definition 5.3.3, p. 148; Definition 5.3.5, p. 151; Definition 5.3.6,
  p. 152; Proposition 5.3.7, pp. 152–153; Theorem 5.3.9, pp. 156–163; Definition 5.3.11, p. 164;
  Proposition 5.3.12, p. 165; Theorem 5.3.14, pp. 166–173; Corollary 5.3.15, p. 173; Corollary
  5.3.16 and Example 5.3.17, p. 174; Example 7.1.1, pp. 198–199; Theorem 7.2.1, p. 200; Lemma 7.2.3,
  p. 202; Example 7.2.8, p. 205; Definition 7.2.9, p. 205; Definition 7.2.10, Remark 7.2.11, p. 206;
  Proposition 7.2.14, p. 207; Definition 7.3.1, Proposition 7.3.2, p. 209; Theorem 7.3.5, p. 210;
  Definition 7.4.4 and Theorem 7.4.5, p. 218; Proposition 7.5.1, pp. 219–220; Definition 7.5.2 and
  Theorem 7.5.3, p. 220; Definition 7.5.5, p. 222; Proposition 7.5.7, p. 223; Theorem 7.7.5, p. 233.
- K. Iwaki and T. Nakanishi, Exact WKB analysis and cluster algebras, *J. Phys. A* 47 (2014). Cited
  by title in *Beyond this roadmap* only.
- F. W. J. Olver, *Asymptotics and Special Functions*, A K Peters, 1997. Cited by title in *Beyond
  this roadmap* only.
- R. B. Paris, *Hadamard Expansions and Hyperasymptotic Evaluation*, Cambridge University Press,
  2011. Cited by title in *Beyond this roadmap* only.
- D. Sauzin, *Divergent Series, Summability and Resurgence I*, Lecture Notes in Mathematics 2153,
  Springer, 2016. Cited by title in *Beyond this roadmap* only.
