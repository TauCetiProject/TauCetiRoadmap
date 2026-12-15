# Roadmap: Integral Transforms: Stieltjes Transform

**Summary.** This roadmap builds the generalized Stieltjes transform
`S_ρ f (s) = ∫₀^∞ (s + t)^{−ρ} f(t) dt`, `ρ > 0`, of a locally integrable function `f` on `[0, ∞)`
with values in a complex Banach space, as an improper integral on the plane cut along the negative
real axis. Such an integral may converge without converging absolutely: `sin(√t)/(s + t)` is an
example. Convergence at one point of the cut plane gives convergence at every point, locally
uniformly, so the transform is holomorphic there; its derivatives are the transforms of order
`ρ + k`. Convergence forces `∫₀^t f = o(t^ρ)`, and `∫₀^t f = O(t^{ρ−δ})` is enough for it. The
transform of order `1` of a nonnegative measure whose support contains `0` is singular at the
origin. The transform is an iterated Laplace transform, absolutely under a growth hypothesis and,
for `ρ = 1`, under conditional convergence alone; through this form a transform that vanishes on an
arithmetic progression vanishes identically. Three inversion formulas follow: the jump across the
cut at points where `f` has one-sided limits, Widder's real inversion operator at Lebesgue points,
and the Hilbert transform of `f` as the mean of the two boundary values on the cut. The roadmap then
proves the Abelian theorem in Widder's `limsup` form at infinity and at the origin, the Tauberian
theorem of Hardy and Littlewood for real `f` bounded below by `−K/t`, and the expansion in moments
with an explicit remainder bound. It ends with the pairs for powers, `1/(t² + a²)`, `sin(k√t)`,
`cos(k√t)/√t` and `e^{−at}`.

The roadmap is a synthesis of several sources: Widder's chapter on the Stieltjes transform for
the convergence theory, the iterated Laplace form, uniqueness, the singularity at the origin and
both inversion formulas, and his chapter on Tauberian theorems for the Abelian and Tauberian
theorems; Zayed for the generalized transform and the iterated Laplace form of order `ρ`; King
for the relation with the Hilbert transform and the moment expansion; and Debnath and Bhatta for
the pairs. It consumes the improper Laplace transform of
LaplaceTransformConditionalConvergenceAndAbscissae, the principal value of
HilbertTransformOnTheLine, the Gamma and Beta integrals and the Stieltjes expansions of
[AsymptoticExpansions](../AsymptoticExpansions/README.md), Karamata's theorem of
[InfinitelyDivisibleLawsAndTriangularArrays][idl], and Tau Ceti's Stieltjes transform of
measures. Headlines that restate a source result cite a
theorem, definition, section or equation number with its printed page; corollaries and
adaptations carry a proof route.

`Suggested.lean` states, against the pinned Mathlib and Tau Ceti, the headlines below that carry
a Lean name, each with every conclusion the README attaches to it, and the definitions those
statements need. It is not an exhaustive acceptance test; the headlines without a Lean name are
targets of the same standing, stated in prose.

Suggested home: `TauCeti/Analysis/StieltjesTransform/`.

## How to read the build

Layer 1 is the foundation: the improper transform, convergence on the cut plane from a single
point, holomorphy with the derivatives, the growth of the primitive `∫₀^t f`, and the singularity
at the origin. Every later layer starts from 1.2, which rewrites the transform at `s` through the
bounded primitive `∫₀^t (s₀ + u)^{−ρ} f(u) du` as an absolutely convergent integral. Layer 2 is
the iterated Laplace form and the uniqueness theorem it gives. Layer 3 is inversion: the jump
across the cut, the Hilbert transform as a boundary value, and Widder's real inversion operator.
Layer 4 is asymptotics: the Abelian and Tauberian theorems and the expansion in moments. Layer 5
is the pairs, which need only Layer 1.

The layers are in build order: each layer needs only earlier layers and the suppliers.

## Conventions

- **Values.** `E` is a complex Banach space (`NormedAddCommGroup E`, `NormedSpace ℂ E`,
  `CompleteSpace E`), with the real structure obtained by restricting scalars. Completeness is
  needed because the Bochner integral is `0` on a space that is not complete. Section 4.2 and
  Layer 5 are stated for real or complex `f`; the rest for `E`-valued `f`.
- **Order.** `ρ` is real, and the roadmap is about `ρ > 0`; statements that hold for every real
  `ρ` (1.1–1.3) carry no hypothesis on `ρ`. Sections 2.1 (second bullet), 2.2, Layer 3, 4.2 and
  4.3 are for `ρ = 1`, written `S f`. Complex order is beyond this roadmap.
- **The cut plane** is Mathlib's `Complex.slitPlane`, the complement of `(−∞, 0]`. Powers are
  principal: `(s + t) ^ (-(ρ : ℂ))` for `s` in the cut plane and `t ≥ 0`, where `s + t` stays in
  the cut plane. Logarithms and square roots (`z ^ (1/2 : ℂ)`) are principal.
- **The improper transform.** `HasStieltjesTransform ρ f s L` says that `f` is locally integrable
  on `[0, ∞)` and that the truncated integrals `∫₀^R (s + t)^{−ρ} f(t) dt` tend to `L` as
  `R → ∞`; `StieltjesConvergent ρ f s` is `∃ L, HasStieltjesTransform ρ f s L`. The integrability
  conjunct is needed: the interval integrals of `t ↦ 1/t` are all the junk value `0`.
  `stieltjesTransform ρ f s` is the limit of the truncated integrals (`limUnder`); its value where
  the integral diverges is unspecified, and no statement uses it there
  (`HasStieltjesTransform.stieltjesTransform_eq`, proved in `Suggested.lean`, gives the value at a
  point of convergence and is to be moved as it stands). The form is that of the improper Laplace
  transform of LaplaceTransformConditionalConvergenceAndAbscissae §1.1, whose definitions
  `HasImproperLaplace`, `ImproperLaplaceConvergent` and `improperLaplace` are copied verbatim into
  `Suggested.lean`.
- **The Hilbert transform** has kernel `π⁻¹ (x − y)⁻¹`: `hilbertTruncated f ε x` and
  `HasHilbertTransformAt f L x` are copied verbatim from HilbertTransformOnTheLine §1.1.
- **Measures.** For a measure `μ` on `ℝ≥0` the transform of order `1` is Tau Ceti's
  `TauCeti.stieltjesExtension μ 0 0`, `z ↦ ∫ (z + x)⁻¹ dμ(x)`, under the integrability of
  `TauCeti.stieltjesWeight`, `x ↦ (1 + x)⁻¹`. This roadmap owns the measure form only in 1.5.
- **Lebesgue points.** `x` is a Lebesgue point of `f` when the average of `‖f y − f x‖` over the
  closed ball of radius `r` about `x` tends to `0` as `r → 0+`.
- **Asymptotic bounds** are in `ℝ≥0∞` where a supremum or `limsup` may be infinite (4.1), and use
  an explicit real bound `C` otherwise (4.3).

## Layer 1: the improper transform on the cut plane

### 1.1 The improper transform

Sources: Widder, Chapter VIII, §2, p. 326 (the transform `∫₀^∞ dα(t)/(s + t)` as an improper
Stieltjes integral, here with `α(t) = ∫₀^t f`); Zayed, (8.1), p. 175 (order `ρ`).

The definitions are in *Conventions*.

- **Absolute convergence** (`hasStieltjesTransform_integral_of_integrableOn`): if `s` is in the
  cut plane and `t ↦ (s + t)^{−ρ} f(t)` is integrable on `(0, ∞)`, the improper transform
  converges to the Bochner integral.
- **Nonnegative functions** (prose corollary). For `f ≥ 0` and real `s > 0`, convergence is
  integrability of `f(t)/(1 + t)^ρ` on `(0, ∞)`.
- **Measures** (prose corollary). For `f ≥ 0` with `f(t)/(1 + t)` integrable on `(0, ∞)`, the
  transform of order `1` of `f` on the cut plane is `TauCeti.stieltjesExtension μ 0 0`, where `μ`
  is the measure on `ℝ≥0` with density `f`.

*Proof route.* The kernel `(s + t)^{−ρ}` is continuous and nonvanishing on `[0, ∞)`, so
integrability of the product gives local integrability of `f`; Mathlib's
`MeasureTheory.intervalIntegral_tendsto_integral_Ioi` identifies the limit. For `f ≥ 0` the
truncations increase, and `(s + t)^{−ρ}` is comparable to `(1 + t)^{−ρ}` on `[0, ∞)`.

*Needs:* Mathlib `MeasureTheory.intervalIntegral_tendsto_integral_Ioi`; Tau Ceti
`TauCeti.stieltjesExtension`.

**Checks.**
- `HasStieltjesTransform`, `f = 1`, `ρ = 2`, `s = 2`: the truncations are `1/2 − 1/(2 + R)`, and
  the transform is `1/2 = 1/s`.
- `HasStieltjesTransform`, `f(t) = sin √t`, `s = 1`: the improper integral is
  `π/e ≈ 1.1557273` (mpmath, oscillatory quadrature after `t = u²`), while
  `∫₀^R |sin √t|/(1 + t) dt ≈ 7.469` at `R = 10⁴π²` and grows like `(2/π) log R`; the transform
  converges and the Bochner integral of the non-integrable integrand is the junk value `0`.
- `HasStieltjesTransform`, `f = cos`, `s = 1`: the value is
  `−Ci(1) cos 1 − (Si(1) − π/2) sin 1 ≈ 0.3433780` (mpmath, both ways).
- Negative control for the integrability conjunct: for `f(t) = 1/t` every interval integral
  `∫₀^R (s + t)^{−1} f(t) dt` is the junk value `0`, so without the conjunct `f` would have
  transform `0`; `1/t` is not integrable near `0`, and the conjunct fails.
- `StieltjesConvergent`, `f = 1`, `ρ = 2`: true at every `s` of the cut plane.
- `StieltjesConvergent`, `f = 1`, `ρ = 1`: false at every `s` of the cut plane, since the
  truncations `log((s + R)/s)` diverge. On the cut, at `s = −1/2`, the truncations for `R > 1/2` are
  the junk value `0`, which is why the statements assume a point of the cut plane.
- `StieltjesConvergent`, `f(t) = e^{−t}`: true at `s = 1`, with value `e E₁(1) ≈ 0.5963474`.
- Negative control for `StieltjesConvergent`: the convergence does not depend on `Re s`, unlike
  the Laplace integral; `f = 1` with `ρ = 1` diverges at `s = 1` although `f` is bounded.
- `stieltjesTransform`, `f(t) = 1/(1 + t)²`, `ρ = 1`, `s = 1`: `∫₀^∞ (1 + t)^{−3} dt = 1/2`.
- `stieltjesTransform`, `f(t) = 1/(1 + t)`, `ρ = 1`, `s = 1`: `∫₀^∞ (1 + t)^{−2} dt = 1`.
- `stieltjesTransform`, `f = 1`, `ρ = 1`: the truncations diverge and the value is unspecified;
  no statement uses it.
- `stieltjesTransform`, `f = sin √t`, `s = 1`: the value is `π/e ≈ 1.1557273`, while the Bochner
  integral of the integrand on `(0, ∞)` is the junk value `0`.

### 1.2 Convergence on the cut plane

Sources: Widder, Chapter VIII, Theorems 2a–2c, pp. 326–328 (order `1`, `α` of bounded variation);
Zayed, Theorem 8.1, p. 177.

- **Convergence from one point** (`HasStieltjesTransform.exists_of_mem_slitPlane`): if the
  transform of order `ρ > 0` converges at `s₀` in the cut plane, it converges at every `s` in the
  cut plane, and the truncated integrals converge locally uniformly on the cut plane. No
  hypothesis on `ρ` is needed.

*Proof route* (Widder's proof of Theorem 2a, for order `ρ` and complex `s`). Let
`γ(t) = ∫₀^t (s₀ + u)^{−ρ} f(u) du`, bounded and convergent to `L`. With
`φ(t) = (s₀ + t)^ρ (s + t)^{−ρ}`, integration by parts gives
`∫₀^R (s + t)^{−ρ} f = γ(R) φ(R) − ∫₀^R γ(t) φ′(t) dt`, and
`φ′(t) = ρ (s − s₀) (s₀ + t)^{ρ−1} (s + t)^{−ρ−1}` is `O(t^{−2})` uniformly for `s` in a compact
subset of the cut plane; dominated convergence gives convergence and the local uniformity.

*Needs:* Mathlib `intervalIntegral.integral_mul_deriv_eq_deriv_mul`.

**Checks.**
- The convergence may be conditional (Widder, p. 327): `sin √t` at `s = 1`, as in 1.1.
- Negative control for "in the cut plane": for `f = 1_{[0,1]}` and `s₀ = −1/2` the integrand
  `(t − 1/2)⁻¹` is not integrable on `[0, R]` for `R > 1/2`, so every such truncation is the junk
  value `0` and `HasStieltjesTransform 1 f (−1/2) 0` holds; but the transform on the cut plane is
  `log((s + 1)/s)`, not `0`. A base point on the cut proves nothing.

### 1.3 Holomorphy and derivatives

Sources: Widder, Chapter VIII, Corollaries 2b.1–2b.2, p. 328; Zayed, §8.3, p. 178.

- **Holomorphy** (`differentiableOn_stieltjesTransform`): if the transform converges at a point
  of the cut plane, `stieltjesTransform ρ f` is holomorphic on the cut plane.
- **Derivatives** (`iteratedDeriv_stieltjesTransform`): the transform of order `ρ + k` converges
  on the cut plane, and the `k`-th derivative of `S_ρ f` is `(−1)^k (ρ)_k S_{ρ+k} f`, with
  `(ρ)_k = ρ(ρ + 1)⋯(ρ + k − 1)`.

*Proof route.* By 1.2 the truncations converge locally uniformly on the open cut plane; each is
holomorphic, so Mathlib's `TendstoLocallyUniformlyOn.differentiableOn` gives holomorphy and
`TendstoLocallyUniformlyOn.deriv` the derivatives, after differentiating
`(s + t)^{−ρ}` under the interval integral. Convergence of order `ρ + k` follows from 1.2 applied
to the bounded primitive.

*Needs:* 1.2; Mathlib `TendstoLocallyUniformlyOn.differentiableOn`,
`TendstoLocallyUniformlyOn.deriv`.

**Checks.**
- `f(t) = e^{−t}`, `ρ = 1`, `s = 1 + i`: the derivative of `e^{s} E₁(s)` is
  `−0.0894075 + 0.2372713i`, equal to `−S₂ f (s)` (mpmath, numerical differentiation against
  quadrature).
- `f = 1_{[0,1]}`, `ρ = 1/2`, `k = 2`, `s = 0.7 + 0.4i`: the second derivative is
  `0.2878872 − 0.4115193i`, equal to `(1/2)(3/2) S_{5/2} f (s)`.
- Negative control for the sign: `(ρ)_k S_{ρ+k} f` without `(−1)^k` has the opposite sign for odd
  `k`; at `k = 1` the derivative of the positive decreasing function `S f` on `(0, ∞)` for `f ≥ 0`
  must be negative.

### 1.4 The growth of the primitive

Sources: Widder, Chapter VIII, Theorem 3a, p. 329, and Corollary 3a.3, p. 330; Theorem 3b,
p. 330.

- **Necessary growth** (`HasStieltjesTransform.isLittleO_primitive`): if the transform of order
  `ρ > 0` converges at a point of the cut plane, `∫₀^t f = o(t^ρ)` as `t → ∞`.
- **Sufficient growth** (`exists_hasStieltjesTransform_of_isBigO`): if `∫₀^t f = O(t^{ρ−δ})` as
  `t → ∞` for some `δ > 0`, the transform of order `ρ` converges at every point of the cut plane.

*Proof route.* Necessity: write `∫₀^t f = ∫₀^t (s₀ + u)^ρ dγ(u)` with `γ` as in 1.2 and integrate
by parts; `γ(t) → L` and the kernel `(s₀ + u)^ρ` grows like `u^ρ`. Sufficiency: integrate by
parts against `(s + t)^{−ρ}`, whose derivative is `O(t^{−ρ−1})`, so the boundary term is
`O(t^{−δ})` and the integral converges absolutely.

*Needs:* 1.2.

**Checks.**
- `f = 1`, `ρ = 2`: `∫₀^t f = t = o(t²)` and `= O(t^{2−1})`, and the transform `1/s` converges.
- Negative control: the hypothesis `δ > 0` cannot be dropped. Widder's example (p. 330),
  `∫₀^t f = ∫₀^t du/log(u + 2) ∼ t/log t`, is `o(t)`, but the transform of order `1` at `s = 2`
  diverges: the truncations are `≈ 1.8980, 2.5869, 3.2800` at `R = 10², 10⁴, 10⁸`, growing like
  `log log R`.

### 1.5 The singularity at the origin

Sources: Widder, Chapter VIII, Theorem 6, p. 337 (order `1`, `α` nondecreasing with `0` a point
of increase), with the examples on pp. 336–337; Zayed, Theorem 8.3, p. 178.

- **Singularity at the origin** (`not_exists_analyticAt_stieltjesExtension`): if `μ` is a measure
  on `ℝ≥0` with `(1 + x)⁻¹` integrable and `μ([0, ε)) > 0` for every `ε > 0`, then no function
  analytic at `0` agrees with `TauCeti.stieltjesExtension μ 0 0` on the cut plane near `0`.

*Proof route* (Widder's proof). If `g` were analytic at `0`, its Taylor series at `1` would
converge at `−ε` for some `ε > 0`; the derivatives at `1` are
`(−1)^n n! ∫ (1 + x)^{−n−1} dμ` (Tau Ceti's
`TauCeti.iteratedDeriv_integral_inv_add`), and Tonelli turns the series into
`∫ ∑ₙ (1 + ε)^n (1 + x)^{−n−1} dμ(x)`. The inner sum is `(x − ε)⁻¹` for `x > ε` and `+∞` on
`[0, ε]`, so convergence of the series forces `μ([0, ε]) = 0`, which contradicts
`μ([0, ε)) > 0`.

*Needs:* Tau Ceti `TauCeti.analyticOnNhd_stieltjesExtension`,
`TauCeti.iteratedDeriv_integral_inv_add`
(`TauCeti/Analysis/CompletelyMonotone/Stieltjes/CompletelyMonotone.lean`).

**Checks.**
- `μ = δ₀`: the transform is `1/z`, singular at `0`. In the route, the series at `−ε` is
  `∑ₙ (1 + ε)^n = ∞`, while the integral of `(x − ε)⁻¹` over `x > ε` alone is `0`.
- `μ` Lebesgue measure on `[0, 1]`: the transform `log((z + 1)/z)` is unbounded at `0`
  (`≈ 4.6151` at `z = 0.01`).
- Negative control for the hypothesis on the support: for `μ` Lebesgue measure on `[1, 2]` the
  transform `log((z + 2)/(z + 1))` is analytic at `0` (value `log 3 ≈ 1.0986123` at `z = −1/2`).
- The cut can be a natural boundary (Widder, pp. 336–337, after Goursat): `∑ βₙ/(z + aₙ)` with
  `∑ |βₙ| < ∞` and `aₙ` dense in `[0, ∞)`.

## Layer 2: the iterated Laplace transform and uniqueness

### 2.1 The iterated Laplace form

Sources: Zayed, (8.4) and the sufficient condition after it, pp. 180–181, with Zayed's order
`ρ + 1` written `ρ`; Debnath–Bhatta, (9.7.1)–(9.7.2), p. 419 (order `1`, formal); Widder,
Chapter VIII, Theorem 4a, p. 334, and Theorem 4c, p. 335.

- **Absolute form** (`hasStieltjesTransform_integral_laplace`): if `f = O(t^a)` at infinity with
  `a < ρ − 1`, then for `Re s > 0`
  `S_ρ f (s) = Γ(ρ)⁻¹ ∫₀^∞ x^{ρ−1} e^{−sx} (∫₀^∞ e^{−xt} f(t) dt) dx`.
- **Conditional form, order 1** (`HasStieltjesTransform.tendsto_integral_improperLaplace`): if the
  transform of order `1` converges at a point of the cut plane, the improper Laplace integral of
  `f` converges at every `x > 0`, and for real `s > 0` the transform is
  `∫ e^{−sx} improperLaplace f x dx` as an integral improper at both ends (the limit over
  `ε → 0+` and `R → ∞` of `∫_ε^R`).
- **Converse** (prose; Widder, Theorem 4c, p. 335): if `∫₀^∞ f` converges, the right side of the
  conditional form converges for `Re s > 0` and equals there the transform of order `1` of `f`,
  which is holomorphic on the cut plane (1.3). It adds to 1.4 and the conditional form only the
  passage from real `s` to `Re s > 0`.

*Proof route.* Absolute form: `Γ(ρ)(s + t)^{−ρ} = ∫₀^∞ x^{ρ−1} e^{−(s+t)x} dx` for
`Re (s + t) > 0` (AsymptoticExpansions §4.1), then Fubini; the hypothesis `a < ρ − 1` makes
`x^{ρ−1} |e^{−sx}| ∫ e^{−xt} |f(t)| dt` integrable near `x = 0`, where the inner integral is
`O(x^{−a−1})` for `a > −1`. Conditional form (Widder's proof): by 1.4, `∫₀^t f = o(t)`, so the
Laplace integral converges for every `x > 0` (LaplaceTransformConditionalConvergenceAndAbscissae
§1.4: the abscissa is the growth bound of the primitive, here `≤ 0`). The convergence is uniform
for `x` in `[ε, R]`; this estimate is proved here from the representation through the bounded
primitive at a base point `x₀ < ε` (§1.2 there), whose tail `e^{−(x−x₀)T} φ(T)` plus an
absolutely convergent integral is uniformly small. The function `x ↦ improperLaplace f x` is
continuous on `(0, ∞)` (§1.5 there). Interchange on `[ε, R]` and let `ε → 0+`, `R → ∞` using
`e^{−εu}/(s + u) − e^{−Ru}/(s + u)`.

*Needs:* 1.2, 1.4; LaplaceTransformConditionalConvergenceAndAbscissae §§1.1, 1.2, 1.4, 1.5;
AsymptoticExpansions §4.1; Mathlib `MeasureTheory.integral_integral_swap`.

**Checks.**
- `f(t) = e^{−t}`, `ρ = 2`, `s = 1`: both sides are `1 − e E₁(1) ≈ 0.4036526`, the inner integral
  being `1/(1 + x)`.
- `f(t) = e^{−t}`, `ρ = 5/2`, `s = 1.5 + 0.8i`: both sides are `0.0687911 − 0.1037690i`.
- `f = sin` (conditional form), `s = 1`:
  `∫₀^∞ sin t/(1 + t) dt = ∫₀^∞ e^{−x}/(1 + x²) dx ≈ 0.6214496`.
- Negative control for the half-plane of the converse: `f(t) = e^{−t}` has the transform `e^s E₁(s)`
  on the cut plane, but its right side `∫₀^∞ e^{−sx}/(1 + x) dx` diverges for `Re s < 0`.
- Negative control for `a < ρ − 1`: `ρ = 1`, `f = 1`, `a = 0` violates it; the inner integral is
  `1/x`, the outer integral diverges at `0`, and so does the transform.

### 2.2 Uniqueness

Sources: Widder, Chapter VIII, Theorem 5a and Theorem 5b, p. 336; Zayed, §8.2.2, p. 177.

- **Vanishing on a progression** (`HasStieltjesTransform.ae_eq_zero_of_eq_zero_arith`): if the
  transform of order `1` converges at a point of the cut plane and vanishes at `s + nh`,
  `n = 0, 1, 2, …`, for some `s > 0` and `h > 0`, then `f = 0` almost everywhere on `(0, ∞)`.
- **Uniqueness** (prose corollary; Widder, Theorem 5b): two functions whose transforms of order
  `1` converge and agree on `(0, ∞)` agree almost everywhere on `(0, ∞)`.

*Proof route* (Widder's proof). By 2.1, `g(x) = improperLaplace f x` is continuous on `(0, ∞)`
and `∫ e^{−(s + nh)x} g(x) dx = 0` for all `n`, improper at both ends. The substitution
`y = e^{−hx}` turns this into vanishing moments `∫₀¹ yⁿ G(y) dy` of a function whose primitive
from `1` is continuous on `[0, 1]`; integrating by parts and Weierstrass approximation
(`polynomialFunctions.topologicalClosure`) give `g = 0` on `(0, ∞)`. By the holomorphy of the
improper Laplace transform on `Re s > 0` (LaplaceTransformConditionalConvergenceAndAbscissae
§1.5) and the identity theorem (`AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`), `g = 0` on
the half-plane `Re s > 0`. The uniqueness corollary of §4.1 there, for functions with values in
`E`, gives `f = 0` almost everywhere on `(0, ∞)`.

*Needs:* 2.1; LaplaceTransformConditionalConvergenceAndAbscissae §§1.5, 4.1; Mathlib
`polynomialFunctions.topologicalClosure`, `AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`.

**Checks.**
- Negative control for the progression: `f = 1_{[0,1]} − c 1_{[1,2]}` with
  `c = log 2/log(3/2) ≈ 1.7095113` has `S f (1) = 0` but `S f (2) ≈ −0.0863306`; a single zero
  does not force `f = 0`.
- `f = 1_{[0,1]}` has `S f (x) = log(1 + 1/x) > 0` on `(0, ∞)`, so no progression of zeros.

## Layer 3: inversion

### 3.1 The jump across the cut

Sources: Widder, Chapter VIII, Theorem 7b, p. 340; Debnath–Bhatta, Theorem 9.7.1, p. 420;
Zayed, Theorem 8.5, p. 183.

- **Jump inversion** (`HasStieltjesTransform.tendsto_jump`): if the transform of order `1`
  converges at a point of the cut plane and `f` has a left limit `a` and a right limit `b` at
  `x > 0`, then `(2πi)⁻¹ (S f (−x − iη) − S f (−x + iη)) → (a + b)/2` as `η → 0+`.

*Proof route* (Widder's proof). The difference is `π⁻¹ ∫₀^∞ η f(t)/((t − x)² + η²) dt`, the Poisson
integral of `f` extended by `0`; split at `x`, integrate by parts against the bounded primitive of
1.2 on `[R, ∞)`, and apply Widder's Lemmas 7.1–7.2 (p. 338) on `[0, R]`. Under absolute convergence
of `f(t)/(1 + t)`, for scalar `f` and at a Lebesgue point, the limit is the boundary value of a
Poisson integral, Tau Ceti's Fatou theorem at Lebesgue points (module
`TauCeti/Analysis/Complex/UpperHalfPlane/Nontangential/Fatou/Basic.lean`, with `h = 1_{[0, ∞)} f`);
the headline adds conditional convergence and one-sided limits.

*Needs:* 1.2.

**Checks.**
- `f = 1_{[0,1]}`, `S f (z) = log((z + 1)/z)`: at `x = 1/2` and `η = 10⁻⁶` the quotient is
  `0.9999987`; at the jump `x = 1` it is `0.4999997`, the mean of the one-sided limits `1` and `0`.
- `f = sin √t`, `S f (z) = π e^{−√z}`: at `x = 1` and `η = 10⁻¹⁰` the quotient is `0.8414710`,
  `sin 1` to seven digits.
- Negative control for the factor `1/2`: at the jump of `1_{[0,1]}` the limit is `1/2`, neither
  value of `f`.

### 3.2 The Hilbert transform as a boundary value

Sources: King, (5.79)–(5.82), pp. 265–266 (the relations of the Stieltjes and Hilbert
transforms of functions vanishing on `(−∞, 0)`, stated formally there); the iff at a Lebesgue
point under integrability of `f(t)/(1 + t)` is an adaptation.

- **Boundary value** (`hasHilbertTransformAt_iff_tendsto_stieltjesTransform`): let `f` vanish on
  `(−∞, 0)`, let `f(t)/(1 + t)` be integrable on `(0, ∞)`, and let `x > 0` be a Lebesgue point of
  `f`. Then `H f (x)` exists and equals `L` exactly when
  `−(2π)⁻¹ (S f (−x + iε) + S f (−x − iε)) → L` as `ε → 0+`.
- **Off the support** (prose corollary): for such `f` and `x > 0`,
  `S f (x) = −π H f (−x)`, both sides absolutely convergent.

*Proof route.* The mean of the two boundary values is the conjugate Poisson integral
`π⁻¹ ∫ f(t) (x − t)/((x − t)² + ε²) dt`. Its difference from `hilbertTruncated f ε x` is
`∫ f(t) ε⁻¹ ψ((x − t)/ε) dt` with `ψ(u) = u/(u² + 1) − 1_{|u|>1}/u`, which is odd, integrable,
bounded by `C/(1 + u²)` and has `∫₀^∞ ψ = 0` (the same kernel as in the route of
HilbertTransformOnTheLine §2.1, whose statements are for `f ∈ Lᵖ` and are not used). The
pointwise estimate is this roadmap's own, on the model of Tau Ceti's Fatou theorem at Lebesgue
points (`TauCeti/Analysis/Complex/UpperHalfPlane/Nontangential/Fatou/Basic.lean`). Since `ψ` is
odd, `f(t)` may be replaced by `f(t) − f(x)`. Near part `|x − t| < δ`: the radially decreasing
majorant `C/(1 + u²)` bounds the contribution by `C` times the supremum over `r < δ` of the
averages of `‖f − f(x)‖` on balls of radius `r` about `x`, small at a Lebesgue point. Far part
`|x − t| ≥ δ`: there `|ε⁻¹ ψ((x − t)/ε)| ≤ ε/(x − t)²` once `ε < δ`, which is at most
`C_δ ε/(1 + t)` times `1/(1 + t)` on `t ≥ 0`, so the contribution is `O(ε)` by the integrability
of `f(t)/(1 + t)` (and `f(x)` contributes nothing, `ψ` being odd on the symmetric far part). The
corollary is a definition chase: for `x > 0` the point `−x` is off the support, and no truncation
is needed.

*Needs:* HilbertTransformOnTheLine §1.1; Tau Ceti's Fatou theorem (as a model only).

**Checks.**
- `f = 1_{[0, ∞)}/(t² + 4)`, `x = 1`: the boundary mean at `ε = 10⁻¹²` and the principal value
  are both `0.0058728800`, equal to `(π/4 + log(1/2))/(5π)` from the pair of 5.2.
- Off the support: `f = 1_{[0,1]}`, `x = 1`: `S f (1) = log 2 ≈ 0.6931472` and
  `−π H f (−1) = −∫₀¹ dy/(−1 − y) = log 2`.
- Negative control for the sign: the opposite Hilbert convention (kernel `(y − x)⁻¹`) gives
  `−0.0058728800` for the first Check.
- The Mellin form of the relation (the transform of `f(t)/(x + t)` is `π/sin(πs)` times a
  reflected transform, and the one-sided Hilbert multiplier `π cot(πs)`) is
  MellinTransformOnWeightedSpaces §5.1 and §5.2; this roadmap does not restate it.

### 3.3 Widder's real inversion operator

Sources: Widder, Chapter VIII, Definition 9 and Theorem 9, p. 345, with Corollaries 9.1–9.3,
p. 346; Zayed, Theorem 8.6, p. 183; Debnath–Bhatta, Theorem 9.9.1, p. 424.

- **The operator** (`widderOperator`): for `k ≥ 2` and `t > 0`,
  `L_{k,t}[F] = (−t)^{k−1}/(k! (k − 2)!) · d^{2k−1}/dt^{2k−1} [t^k F(t)]`.
- **The kernel form** (`HasStieltjesTransform.tendsto_integral_widderKernel`): if the transform
  of order `1` converges at a point of the cut plane, then for `k ≥ 2` and `t > 0`
  `L_{k,t}[S f] = (2k − 1)! t^{k−1}/(k! (k − 2)!) · ∫₀^∞ u^k f(u)/(t + u)^{2k} du`, the integral
  improper at infinity.
- **Inversion** (`HasStieltjesTransform.tendsto_widderOperator`): `L_{k,t}[S f] → f(t)` as
  `k → ∞` at every Lebesgue point `t > 0` of `f`.
- **Continuity points** (prose corollary; Widder, Corollaries 9.1–9.2, p. 346): the limit holds
  almost everywhere and at every point of continuity.

*Proof route.* Kernel form: polynomial division gives
`(−1)^{k−1} d^{2k−1}/dt^{2k−1} [t^k/(t + u)] = (2k − 1)! u^k/(t + u)^{2k}`; differentiate under
the integral using the locally uniform convergence of 1.2 and its derivatives (1.3). Inversion
(Widder's proof through his Theorem 8c, pp. 343–344): the kernel has mass `1` by the Beta
integral `B(k + 1, k − 1)`, and it concentrates at `u = t` with width `O(t/√k)`; at a Lebesgue
point the standard approximate-identity estimate applies, and the tail is controlled by the
bounded primitive.

*Needs:* 1.2, 1.3; Mathlib `Complex.betaIntegral`,
`IsUnifLocDoublingMeasure.ae_tendsto_average_norm_sub` (for the almost-everywhere corollary).

**Checks.**
- `widderOperator`, `F(x) = (x + a)⁻¹` (the transform of a unit mass at `a`), `a = 2`, `k = 3`,
  `t = 1.3`: differentiation gives `0.2093741`, equal to Widder's closed form
  `(2k − 1)! t^{k−1} a^k/(k! (k − 2)! (t + a)^{2k})` (p. 345).
- `widderOperator`, kernel mass: `(2k − 1)!/(k! (k − 2)!) · B(k + 1, k − 1) = 1` at
  `k = 2, 5, 50, 1000` (mpmath).
- `widderOperator`, `f = 1_{[0,1]}`, `t = 1/2`: the values at `k = 2, 5, 20, 100` are
  `0.2962963, 0.6503074, 0.9666703, 0.9999987`, tending to `f(1/2) = 1`.
- `widderOperator`, `f = 1_{[0,1]}`, `t = 2`: the values at `k = 2, 5, 20, 100` are
  `0.0370370, 0.0424224, 0.0065795, 3.0 · 10⁻⁷`, tending to `f(2) = 0`.
- Negative control for the normalization: with `(k − 1)!` in place of `(k − 2)!` the kernel mass is
  `1/(k − 1)`, `0.25` at `k = 5`, and the limit would be `0`.
- Negative control for the Lebesgue-point hypothesis: at the jump `t = 1` of `1_{[0,1]}` the values
  at `k = 100, 400, 1600` are `0.4436515, 0.4717993, 0.4858964`, tending to `1/2` and not to
  `f(1) = 1`.

## Layer 4: Abelian and Tauberian theorems, and the moment expansion

### 4.1 The Abelian theorem

Sources: Widder, Chapter V, Theorem 2a, pp. 183–184; Zayed, Theorem 8.7, p. 184.

- **Abelian theorem** (`limsup_enorm_rpow_smul_stieltjesTransform_sub_le`): let the transform of
  order `ρ` converge at a point of the cut plane, let `0 < γ ≤ ρ`, and let
  `c = Γ(ρ)/(Γ(γ) Γ(ρ − γ + 1))`. For every `A`,
  `limsup_{s→∞} ‖s^γ S_ρ f (s) − A‖ ≤ limsup_{t→∞} ‖(c t^{ρ−γ})⁻¹ ∫₀^t f − A‖`, and the same with
  `s → 0+` and `t → 0+`, both sides in `ℝ≥0∞`.
- **Limit form** (prose corollary): `∫₀^t f ∼ A c t^{ρ−γ}` (as `t → ∞`, or `t → 0+`) implies
  `s^γ S_ρ f (s) → A` (as `s → ∞`, or `s → 0+`).
- **Derivatives** (prose corollary; Widder, Chapter VIII, Theorem 3c, p. 331; Zayed, §8.7,
  p. 184): the same for `d^k/ds^k S_ρ f = (−1)^k (ρ)_k S_{ρ+k} f` with `ρ + k` in place of `ρ`.

*Proof route* (Widder's proof). Integration by parts gives
`S_ρ f (s) = ρ ∫₀^∞ (s + t)^{−ρ−1} α(t) dt` with `α(t) = ∫₀^t f`, valid by 1.4. Write
`α(t) = A c t^{ρ−γ} + (α(t) − A c t^{ρ−γ})`; the main term gives exactly `A s^{−γ}` by the Beta
integral, and the remainder is split at `T`, the part on `[0, T]` vanishing in the limit
(Widder's Lemma 2, p. 183). The derivative corollary is 1.3 followed by the theorem of order
`ρ + k`.

*Needs:* 1.3, 1.4; Mathlib `Complex.Gamma_mul_Gamma_eq_betaIntegral`.

**Checks.**
- `f(t) = t^{β−1}`, `β = 0.4`, `ρ = 1.5`, `γ = ρ − β = 1.1`:
  `α(t)/(c t^{ρ−γ}) = 1/(β c) ≈ 2.3811596`, and `s^γ S_ρ f (s)` is
  `Γ(β)Γ(ρ − β)/Γ(ρ) ≈ 2.3811596` for every `s` (at `s = 7` by quadrature).
- `f(t) = (1 + t)^{−2}`, `ρ = γ = 1`, `c = 1`: `α(t) → 1` and `s S f (s) ≈ 0.9991788` at
  `s = 10⁴`.
- Negative control for the constant: with `c = 1` the first Check would predict `1/β = 2.5`.
- The `limsup` form when neither limit exists: `f = 1_{[1, ∞)} (1 + cos log t)`, `ρ = 2`,
  `γ = 1`, `c = 1`, `A = 1`. The right side is `limsup |α(t)/t − 1| = 1/√2 ≈ 0.7071068`; the
  left side is `π/sinh π ≈ 0.2720291` (the amplitude of `s S₂ f (s) − 1` as `s → ∞`; `≈ 0.2715`
  on a 25-point grid over one period at `s ≈ 10⁶`). The inequality is strict.
- Negative control for the direction: in the previous Check the reverse inequality
  `0.7071068 ≤ 0.2720291` fails.

### 4.2 The Tauberian theorem

Sources: Widder, Chapter V, Theorem 5a, p. 199 (after Hardy and Littlewood), with its proof on
pp. 198–201; Zayed, Theorem 8.8, p. 185.

- **Tauberian theorem** (`tendsto_integral_of_stieltjes_tauberian`): let `f` be real, let the
  transform of order `1` converge at a point of the cut plane, let `f(t) ≥ −K/t` for `t > 0`, and
  let `s S f (s) → A` as `s → ∞`. Then `∫₀^∞ f` converges as an improper integral to `A`.

- **Landau's lemma** (prose target; Widder, Chapter V, Theorem 4.4, p. 193, after Hardy and
  Littlewood and Landau): if `F` is twice differentiable on `(0, ∞)`, `F(x) = o(x^α)` and
  `F″(x) ≥ −C x^{α−2}`, as `x → 0+` (respectively as `x → ∞`), then `F′(x) = o(x^{α−1})` in the
  same limit.
- **The lemma of Hardy and Littlewood** (prose target; Widder, Chapter V, Lemma 5, p. 198): if the
  transform of order `1` of `f` converges, `∫₀^t u f(u) du = o(t)` as `t → ∞`, and `s S f (s) → A`
  as `s → ∞`, then `∫₀^∞ f` converges to `A`.

*Proof route* (Widder, pp. 199–201). Landau's lemma: Taylor's theorem on `[x, x(1 + δ)]` with the
lower bound on `F″`, then `δ → 0`. The lemma of Hardy and Littlewood: write `∫₀^R f − s S f (s)`
through `∫₀^t u f(u) du` and integrate by parts; the two remainders are bounded by `log 2` times the
`limsup` of `t⁻¹ ∫₀^t u f`, which is `0`. The theorem: let `G(s) = s² S f (s)`; then `G(s) ∼ A s`
and the lower bound gives `G″(s) ≥ −C/s`, so Landau's lemma (with `α = 1` at infinity) gives
`G′(s) → A`, that is `∫₀^∞ t f(t)/(s + t)² dt = o(1/s)` as `s → ∞`. By Fubini (valid by the lower
bound) this integral is `∫₀^∞ e^{−su} u ψ(u) du` with `ψ(u) = ∫₀^∞ e^{−ut} t f(t) dt`, and
`u ψ(u) ≥ −K`. Karamata's theorem in its form at the origin
(InfinitelyDivisibleLawsAndTriangularArrays §6.4, the prose target "the form at the origin", with
`ρ = 1`, constant `L` and `c = K`, applied to the positive measure `(u ψ(u) + K) du`) gives
`∫₀^u w ψ(w) dw = o(u)` as `u → 0+`. The function `H(u) = ψ(u) + K/u` is the Laplace transform of
`t f(t) + K ≥ 0`, so it is nonincreasing, and `∫₀^u w H(w) dw ∼ K u`. For `λ > 1`, comparison on
`[u, λu]` and on `[u/λ, u]` gives `2K/(λ + 1) ≤ liminf u H(u)` and `limsup u H(u) ≤ 2λK/(λ + 1)`;
with `λ → 1`, `u H(u) → K`, that is `ψ(u) = o(1/u)` as `u → 0+`. Karamata's theorem in its headline
form at `s ↓ 0` (same section, applied to the positive measure `(t f(t) + K) dt`) gives
`∫₀^t u f(u) du = o(t)` as `t → ∞`, and the lemma of Hardy and Littlewood concludes. This is
Widder's chain through his Theorems 4.4 and 4.6 (Karamata, p. 197) and Lemma 5, with the comparison
of `H` in place of his second use of Theorem 4.4.

*Needs:* InfinitelyDivisibleLawsAndTriangularArrays §6.4 (Karamata's Tauberian theorem at
`s ↓ 0` and its prose target at the origin); Mathlib
`MeasureTheory.integral_integral_swap`.

**Checks.**
- `f(t) = sin t/t`: `f ≥ −1/t`, and `s S f (s) ≈ 1.4726053, 1.5607983, 1.5697963` at
  `s = 10, 100, 1000`, tending to `π/2 = ∫₀^∞ f`.
- Negative control for the lower bound: `f = cos` has `s S f (s) ≈ 0.0948854, 0.0099940, 0.0010000`
  at `s = 10, 100, 1000`, tending to `0`, but `∫₀^R cos` diverges; `cos t ≥ −K/t` fails for large
  `t`.

### 4.3 The expansion in moments

Sources: King, (8.7)–(8.12), pp. 420–421; Debnath–Bhatta, (9.10.2)–(9.10.3), p. 427.

- **Moment expansion** (`norm_stieltjesTransform_sub_sum_le`): if `‖∫₀^R t^n f(t) dt‖ ≤ C` for
  all `R ≥ 0`, then the moments `m_k = ∫₀^∞ t^k f` of order `k < n` converge as improper
  integrals, the transform of order `1` converges at every `x > 0`, and
  `‖S f (x) − ∑_{k<n} (−1)^k m_k x^{−k−1}‖ ≤ C x^{−n−1}`.

*Proof route.* Expand `(x + t)⁻¹ = ∑_{k<n} (−1)^k t^k x^{−k−1} + (−1)^n t^n x^{−n} (x + t)⁻¹`. With
`M(t) = ∫₀^t u^n f(u) du`, integration by parts gives the convergence of the lower moments and
`∫₀^∞ t^n f(t)/(x + t) dt = ∫₀^∞ M(t)/(x + t)² dt`, of norm at most `C/x`.

*Needs:* Mathlib `intervalIntegral.integral_mul_deriv_eq_deriv_mul`.

**Checks.**
- `f(t) = e^{−t}`, `n = 2`, `x = 5`, `C = 2`: `S f (5) = e⁵ E₁(5) ≈ 0.1704222`, the remainder
  after `1/x − 1/x²` is `≈ 0.0104222 ≤ 2/125 = 0.016`.
- `n = 1`: the remainder `≈ −0.0295778` has norm at most `1/25 = 0.04`.
- Negative control for real `x > 0`: for complex `z` near the cut the bound fails; for
  `f = 1_{[0,1]}`, `n = 0`, `C = 1` and `z = −1 + 0.01i`, `|S f (z)| ≈ 4.8625` while
  `C/|z| ≈ 0.99995`.

## Layer 5: pairs

Sources: Debnath–Bhatta, (9.7.7)–(9.7.8), p. 420, Example 9.7.3, p. 421, and (9.11.3)–(9.11.4),
p. 430; King, (5.85), p. 266.

### 5.1 Powers and rational functions

- **Powers** (`hasStieltjesTransform_cpow`): for `0 < Re β < ρ` and `z` in the cut plane,
  `S_ρ [t^{β−1}] (z) = Γ(β) Γ(ρ − β)/Γ(ρ) · z^{β−ρ}` (Debnath–Bhatta, (9.11.3), p. 430); for
  `ρ = 1` the constant is `π/sin(πβ)` (Debnath–Bhatta, (9.7.8), p. 420).
- **`1/(t + a)`** (prose corollary): `S [1/(t + a)] (z) = log(z/a)/(z − a)` for `a > 0`, with
  value `1/a` at `z = a` (Debnath–Bhatta, (9.7.7), p. 420).

*Proof route.* Powers: for real `z > 0` the identity is Tau Ceti's shifted Beta integral
`Complex.integral_cpow_mul_add_cpow` (DLMF 2.6.4, for complex exponents) at `a = β`, `b = ρ − β`;
both sides are holomorphic on the cut plane (1.3), and the identity theorem
(`AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`) extends it. The case `ρ = 1` with real
`β ∈ (0, 1)` is Tau Ceti's `Complex.integral_cpow_neg_mul_inv_add`,
`∫ t^{−α} (t + z)⁻¹ dt = π/sin(πα) · z^{−α}` on the cut plane, with `α = 1 − β`. Both are in
`TauCeti/Analysis/SpecialFunctions/Beta/Complex.lean`. The bridge 1.1 turns
each absolutely convergent integral into the improper transform. `1/(t + a)`: partial fractions, or
Tau Ceti's half-line rational integral
(`TauCeti/Analysis/SpecialFunctions/Integrals/HalfLineRational.lean`) after the shift `t ↦ t − a`.

*Needs:* 1.1, 1.3; Tau Ceti `Complex.integral_cpow_mul_add_cpow`,
`Complex.integral_cpow_neg_mul_inv_add`; Mathlib
`AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`.

**Checks.**
- `β = 0.3 + 0.4i`, `ρ = 1.7`, `z = 0.5 + 2i`: both sides are `−0.2600380 − 0.1803875i`.
- `β = 1/2`, `ρ = 1`, `z = 1`: `∫₀^∞ t^{−1/2}/(1 + t) dt = π`.
- `1/(t + 2)` at `z = 1 + i`: both sides are `0.5659859 − 0.2194123i`.
- `1/(t + 2)` at `z = 2`: both sides are `1/2`, the value `1/a` of the removable singularity.
- Debnath–Bhatta (9.7.7) prints `log|a/z|`, which is real and wrong off the positive axis; the
  value is `log(z/a)/(z − a)` (the same Check).
- Negative control for `Re β < ρ`: `β = ρ` gives `t^{ρ−1}(z + t)^{−ρ} ∼ t⁻¹`, and the integral
  diverges; `Γ(ρ − β)` has a pole there.

### 5.2 The Poisson-type pair

- **`1/(t² + a²)`** (`hasStieltjesTransform_inv_sq_add_sq`): for `a > 0` and `z` in the cut plane
  with `z² + a² ≠ 0`, `S [1/(t² + a²)] (z) = (π z/(2a) − log(z/a))/(z² + a²)` (King, (5.85),
  p. 266).

*Proof route.* Partial fractions in `t` with the poles `±ia`, and the pair `1/(t + w)` of 5.1 for
complex `w` off the cut.

*Needs:* 5.1.

**Checks.**
- `a = 2`, `z = 1 + i`: both sides are `0.2263944 − 0.1131972i`.
- The singularity at `z = ia` is removable: at `z = 2i(1 + 10⁻⁸)` the formula gives
  `0.1250000 − 0.1963495i`, and the integral at `z = 2i` is `0.125 − 0.1963495i`; the headline
  excludes `z = ±ia` only because the formula divides by `0` there.

### 5.3 Oscillatory pairs

- **`sin(k√t)` and `cos(k√t)/√t`** (`hasStieltjesTransform_sin_sqrt`): for `k > 0` and `z` in the
  cut plane, `S [sin(k√t)] (z) = π e^{−k√z}` and `S [cos(k√t)/√t] (z) = π e^{−k√z}/√z`
  (Debnath–Bhatta, Example 9.7.3, p. 421, for the first). The first integral converges only
  conditionally.

*Proof route.* The substitution `t = u²` gives `2 ∫₀^∞ u sin(ku)/(u² + z) du` and
`2 ∫₀^∞ cos(ku)/(u² + z) du`, the sine transform of `u/(u² + z)` and the cosine transform of
`1/(u² + z)`; for `z > 0` these are the classical `π e^{−k√z}` and `π e^{−k√z}/√z`, and the
identity theorem extends them to the cut plane. The conditional convergence of the first is
handled by 1.2.

*Needs:* 1.2, 1.3; Mathlib `AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`.

**Checks.**
- `k = 1.5`, `z = 2 + i`: `S [sin(k√t)] (z) = 0.3080759 − 0.1744918i` and
  `S [cos(k√t)/√t] (z) = 0.1737017 − 0.1609025i`, both by oscillatory quadrature and the closed
  forms.
- Negative control for the branch: `π e^{+k√z}` at the same point is `24.2552 + 13.7380i`.

### 5.4 Exponentials

- **`e^{−at}`** (`hasStieltjesTransform_exp_neg`): for `ρ > 0`, `a > 0` and `z` in the cut plane,
  `S_ρ [e^{−at}] (z) = a^{ρ−1} e^{az} Γ(1 − ρ, az)` with Tau Ceti's principal upper incomplete Gamma
  function `Complex.upperIncompleteGamma` (Debnath–Bhatta, (9.11.4), p. 430, corrected).
- **Order 1** (prose corollary): `S [e^{−at}] (z) = e^{az} E₁(az)`, through Tau Ceti's
  exponential integral `E_p`
  (`TauCeti/Analysis/SpecialFunctions/IncompleteGamma/ExpIntegralE.lean`).

*Proof route.* The substitution `t = u/a` in Tau Ceti's defining integral
`Γ(b, w) = e^{−w} ∫₀^∞ (w + u)^{b−1} e^{−u} du`, with `(a(z + t))^{−ρ} = a^{−ρ} (z + t)^{−ρ}` for
`a > 0`, and the bridge 1.1.

*Needs:* 1.1; Tau Ceti `Complex.upperIncompleteGamma`.

**Checks.**
- `a = 2`, `ρ = 1`, `z = 1 + i`: both sides are `0.2287982 − 0.1696841i`.
- `a = 2`, `ρ = 0.6`, `z = 1 + i`: both sides are `0.3305980 − 0.1312144i`.
- Debnath–Bhatta (9.11.4) prints `Γ(1 − ρ)` for the incomplete `Γ(1 − ρ, az)`; at the same point
  that value is `−5.1691 + 11.2947i`, a negative control.

## Downstream consumers

- ConjugateFunctionAndFiniteHilbertTransform may use the boundary-value relation of 3.2 and the
  pairs of Layer 5.
- Spectral theory and random matrices use the measure form of the transform; they consume Tau
  Ceti's resolvent and Stieltjes transforms of measures, and the inversion of 3.1 is the function
  form of the same formula.

## Scope and ownership

The roadmap is complete when every target is a theorem of the `TauCeti` namespace with the
hypotheses stated here and every statement of `Suggested.lean` is proved
(`HasStieltjesTransform.stieltjesTransform_eq` is proved there).

Owned here: the improper generalized Stieltjes transform of functions (1.1), convergence on the
cut plane (1.2), holomorphy and derivatives (1.3), the growth of the primitive (1.4), the
singularity at the origin (1.5), the iterated Laplace forms (2.1), uniqueness (2.2), jump
inversion for functions (3.1), the Hilbert transform as a boundary value (3.2), Widder's real
inversion operator (3.3), the Abelian and Tauberian theorems (4.1–4.2), the moment expansion with
its remainder bound (4.3), and the pairs of Layer 5.

**Not owned here.**
- The Stieltjes transform of measures on `ℝ≥0` (`TauCeti.stieltjesExtension`), its holomorphy,
  derivatives, inversion through `f(1/t)/t`, uniqueness, the iterated Laplace form for positive
  measures and the characterization of Stieltjes functions by complete monotonicity are in Tau
  Ceti (`TauCeti/Analysis/CompletelyMonotone/Stieltjes/`). This roadmap consumes them in 1.5 and
  adds the improper function form.
- The resolvent transform of finite measures on `ℝ` (Mathlib `MeasureTheory.resolventTransform`),
  with Stieltjes inversion over intervals, atoms, densities, uniqueness and the moment expansion,
  is Tau Ceti's (`TauCeti/MeasureTheory/Measure/ResolventTransform/`); the Cauchy transform of
  [FreeProbability](../FreeProbability/README.md) §5.3 and the transforms of
  [RandomMatrices](../RandomMatrices/README.md) §3.1 are its consumers. Herglotz and Pick
  functions are Tau Ceti's (`TauCeti/Analysis/Complex/Herglotz/`, `TauCeti/Analysis/Complex/Pick/`),
  consumed by [NevanlinnaPickInterpolation](../NevanlinnaPickInterpolation/README.md) and by
  [OperatorMonotoneFunctionsAndMatrixMeans](../OperatorMonotoneFunctionsAndMatrixMeans/README.md)
  §4.3 (the half-line representation). None of them is restated here.
- Stieltjes's moment theorem is
  [HankelFormsAndRealMomentProblems](../HankelFormsAndRealMomentProblems/README.md) §3.1.
- The Beta-type integral (DLMF 2.6.4) and the complete asymptotic expansion of Stieltjes transforms
  (DLMF 2.6.8–2.6.30) are [AsymptoticExpansions](../AsymptoticExpansions/README.md) §§9.1–9.2, with
  Tau Ceti's `TauCeti/Analysis/MellinTransform/Stieltjes.lean`. 5.1 takes the Beta-type integral
  from Tau Ceti; §9.2 is the complete expansion at infinity for `f(t) ∼ ∑ a_k t^{−k−α}`,
  `0 < α ≤ 1`, which 4.3 complements with the finite expansion in moments and does not restate.
- The improper Laplace transform, its abscissae, holomorphy and uniqueness are
  LaplaceTransformConditionalConvergenceAndAbscissae (§§1.1, 1.2, 1.4, 1.5, 4.1). The one-sided
  Tauberian theorem for Laplace integrals is AbelianAndTauberianTheoremsForLaplaceIntegrals §3.5;
  4.2 follows Widder's own chain and does not use it.
- Boundary values of Poisson integrals at Lebesgue points (Tau Ceti's Fatou theorem, module
  `TauCeti/Analysis/Complex/UpperHalfPlane/Nontangential/Fatou/Basic.lean`) and density recovery
  for the resolvent transform (`TauCeti/MeasureTheory/Measure/ResolventTransform/Density.lean`)
  are Tau Ceti's. Under absolute convergence, for scalar `f` and at Lebesgue points, the jump
  inversion of 3.1 is the first of them; 3.1 owns the conditionally convergent form at points
  with one-sided limits.
- The Mellin transform of the Stieltjes kernel and the one-sided Hilbert multiplier are
  MellinTransformOnWeightedSpaces §§5.1–5.2.
- The principal value on the line and the conjugate Poisson kernel are HilbertTransformOnTheLine
  §§1.1, 2.1; its §2.1 statements are for `f ∈ Lᵖ`, and 3.2 proves its pointwise estimate here.
- Completely monotone functions and the Hausdorff–Bernstein–Widder theorem are Tau Ceti's, used by
  [HeatEquationOnTheLineAndWidder](../HeatEquationOnTheLineAndWidder/README.md); Widder's
  representation theorems for Stieltjes transforms are beyond this roadmap.

## Exact supplier contracts

### From Mathlib

- `Complex.slitPlane`: the cut plane (all layers).
- `MeasureTheory.intervalIntegral_tendsto_integral_Ioi`: truncated integrals of an integrable
  function tend to the integral (1.1).
- `intervalIntegral.integral_mul_deriv_eq_deriv_mul`: integration by parts (1.2, 1.4, 4.3).
- `TendstoLocallyUniformlyOn.differentiableOn`, `TendstoLocallyUniformlyOn.deriv`: locally uniform
  limits of holomorphic functions and of their derivatives (1.3).
- `MeasureTheory.integral_integral_swap`: Fubini (2.1, 4.2).
- `polynomialFunctions.topologicalClosure`: Weierstrass approximation (2.2).
- `IsUnifLocDoublingMeasure.ae_tendsto_average_norm_sub`: Lebesgue differentiation (3.3).
- `Complex.betaIntegral`, `Complex.Gamma_mul_Gamma_eq_betaIntegral`: the Beta integral (3.3, 4.1).
- `AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`: the identity theorem (2.2, 5.1, 5.3).
- `MeasureTheory.resolventTransform`: named in *Scope and ownership*.

### From Tau Ceti

- `TauCeti.stieltjesExtension`, `TauCeti.stieltjesWeight`,
  `TauCeti.analyticOnNhd_stieltjesExtension`, `TauCeti.hasDerivAt_stieltjesExtension`
  (`TauCeti/Analysis/CompletelyMonotone/Stieltjes/Holomorphic.lean`): the transform of a measure,
  its holomorphy and its derivative (1.1, 1.5).
- `TauCeti.iteratedDeriv_integral_inv_add`
  (`TauCeti/Analysis/CompletelyMonotone/Stieltjes/CompletelyMonotone.lean`): the derivatives of all
  orders of the transform of a measure at `t > 0` (1.5).
- `Complex.upperIncompleteGamma` (`TauCeti/Analysis/SpecialFunctions/IncompleteGamma/Upper.lean`):
  the principal upper incomplete Gamma function (5.4).
- `TauCeti/Analysis/SpecialFunctions/IncompleteGamma/ExpIntegralE.lean`: `E_p` and `E₁` through
  the incomplete Gamma function (5.4).
- `Complex.integral_cpow_mul_add_cpow` and `Complex.integral_cpow_neg_mul_inv_add`
  (`TauCeti/Analysis/SpecialFunctions/Beta/Complex.lean`): the shifted Beta integral for real
  `x > 0` and `∫ t^{−α}(t + z)⁻¹ dt = π/sin(πα) · z^{−α}` on the cut plane (5.1).
- `TauCeti/Analysis/SpecialFunctions/Integrals/HalfLineRational.lean`: the integral of
  `t⁻¹ (t + z)⁻¹` over `(c, ∞)` (5.1).
- `TauCeti/Analysis/Complex/UpperHalfPlane/Nontangential/Fatou/Basic.lean`: the Poisson integral at
  Lebesgue points (the model of the estimate in 3.2; named in 3.1).

### From LaplaceTransformConditionalConvergenceAndAbscissae

- §1.1: the definitions `HasImproperLaplace`, `ImproperLaplaceConvergent` and `improperLaplace`,
  copied verbatim (2.1, 2.2).
- §1.2: the representation through the bounded primitive,
  `HasImproperLaplace f s ((s − s₀) • G)` with `G` the absolutely convergent transform at
  `s − s₀` of the bounded primitive (2.1; the uniformity on `[ε, R]` is proved here).
- §1.4: the abscissa of convergence is the growth bound of the primitive (2.1).
- §1.5: holomorphy of the improper transform on `Re s > σ_c` (2.1, 2.2).
- §4.1: the uniqueness corollary of the integrated inversion formula, for `f : ℝ → E` and
  transforms that agree on a half-plane (2.2).

### From HilbertTransformOnTheLine

- §1.1: the definitions `hilbertTruncated` and `HasHilbertTransformAt`, copied verbatim (3.2).

### From [AsymptoticExpansions](../AsymptoticExpansions/README.md)

- §4.1: `∫₀^∞ t^{s−1} e^{−zt} dt = Γ(s) z^{−s}` for `Re s > 0`, `Re z > 0` (2.1).

### From [InfinitelyDivisibleLawsAndTriangularArrays][idl]

- §6.4: Karamata's Tauberian theorem for measures on `ℝ≥0`, in its headline form at `s ↓ 0`
  and in its prose target at the origin (`s → ∞`), with constant slowly varying factor (4.2).

## Beyond this roadmap

- The Stieltjes–Stieltjes transform `∫ dα(t)/(s + t)` for `α` of bounded variation on every finite
  interval, and its order-`ρ` form (Widder, Chapter VIII, §2, the general case); the
  Laplace–Stieltjes transform it iterates is also beyond
  LaplaceTransformConditionalConvergenceAndAbscissae.
- The conditional iterated Laplace form of order `ρ`, `S_ρ f (s) = ∫₀^∞ x^{ρ−1} g(x) e^{−sx} dx`
  with `g = Γ(ρ)⁻¹ improperLaplace f`, and its converse (Zayed, Theorem 8.4, p. 181); 2.1 states
  the order-`1` case.
- Complex order `ρ`.
- Widder's representation theorems for Stieltjes transforms (Widder, Chapter VIII, §§12–21) and
  the jump operator of §11.
- The operational rules (dilation, shift, multiplication by `t`, division by `t + a`, inversion
  `t ↦ a/t`, derivatives and primitives of the original) for the improper transform.
- Further entries of the tables of Stieltjes transforms (Erdélyi et al., vol. II, Chapter XIV,
  §§14.1–14.3, pp. 215–232) and of generalized Stieltjes transforms (§14.4, pp. 233–236), and
  the Bessel pair `J_ν(t)²`.

## Prior formalization

The Lean project [lean-SFIT](https://github.com/bjbraams/lean-SFIT) (Apache 2.0), commit
`33d8c89`, formalizes the transform for complex order without the integrability conjunct
(`SFIT/Stieltjes/Basic/Transform.lean`), and proves without `sorry`:

- 1.1: `SFIT/Stieltjes/Basic/Transform.lean` (the transform under absolute convergence and its
  measure version).
- 1.2, 1.4: `SFIT/Stieltjes/Convergence.lean` (convergence on the cut plane from one point, the
  `o(t^ρ)` necessity and the `O(t^{ρ−δ})` sufficiency, for real order).
- 1.3: `SFIT/Stieltjes/Analytic.lean` (holomorphy and the iterated derivatives).
- 2.1: `SFIT/Stieltjes/LaplaceIntegral.lean` (the absolute iterated Laplace form).
- 3.1: `SFIT/Stieltjes/Inversion.lean` (jump inversion under absolute convergence of
  `f(t)/(1 + t)`) and the moment bound of 4.3 in `ℝ≥0∞`.
- 3.2: `SFIT/Stieltjes/Relations.lean` (the relation off the support).
- Layer 5: `SFIT/Stieltjes/Pairs.lean` (powers, `1/(t + a)`, `e^{−at}` for order `1` and order
  `ρ`, and `1/(t² + a²)`).

The project [lean-DLMF](https://github.com/bjbraams/lean-DLMF) (Apache 2.0), commit `6f46232b`,
proves without `sorry`, for transforms that converge absolutely, in
`DLMF/AlgebraicAnalytic/Transforms/MellinHilbertStieltjes.lean` holomorphy, the derivatives, jump
inversion under integrability of `f(t)/(1 + t)` and the iterated Laplace form, and in
`DLMF/AlgebraicAnalytic/Transforms/StieltjesPower.lean` the power pair for order `1`.

## References

The locators refer to these editions; page numbers are printed page numbers.

- L. Debnath and D. Bhatta, *Integral Transforms and Their Applications*, 3rd ed., CRC Press,
  2015.
- A. Erdélyi, W. Magnus, F. Oberhettinger and F. G. Tricomi, *Tables of Integral Transforms*,
  vol. II, McGraw-Hill, 1954.
- F. W. King, *Hilbert Transforms*, vol. 1, Encyclopedia of Mathematics and its Applications 124,
  Cambridge University Press, 2009.
- D. V. Widder, *The Laplace Transform*, Princeton University Press, 1946 (second printing).
- A. I. Zayed, *Handbook of Function and Generalized Function Transformations*, CRC Press, 1996.

[idl]: ../InfinitelyDivisibleLawsAndTriangularArrays/README.md
