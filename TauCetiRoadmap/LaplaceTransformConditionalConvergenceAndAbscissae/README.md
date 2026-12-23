# Roadmap: Integral Transforms: The Laplace Transform, Conditional Convergence and Abscissae

**Summary.** This roadmap builds the theory of the one-sided Laplace integral
`∫₀^∞ e^{−st} f(t) dt` as an improper integral, for a locally integrable function `f` on
`[0, ∞)` with values in a complex Banach space, without any growth hypothesis. Such an integral
may converge without converging absolutely: `sin t / t` at `s = 0`, `(1 + t)^{−1}` at `s = i`. The
roadmap defines the improper transform and shows that the absolutely convergent transform is the
improper one together with absolute convergence. If the integral converges at `s₀`, it converges
at every `s` with `Re s > Re s₀`, and there it equals `(s − s₀)` times the absolutely convergent
transform at `s − s₀` of the bounded primitive `∫₀^t e^{−s₀u} f(u) du`. Hence there is an
abscissa of convergence `σ_c ∈ [−∞, ∞]`, with convergence to its right and divergence to its left,
and an abscissa of absolute convergence `σ_a ≥ σ_c`, with equality for nonnegative `f`; an example
of Doetsch has `σ_c = −∞` and `σ_a = +∞`. The abscissa `σ_c` is the exponential growth bound of
`∫₀^t f` minus its limit when the limit exists, and of `∫₀^t f` itself otherwise. The transform is
holomorphic on `Re s > σ_c`, with derivatives the transforms of `(−t)ⁿ f(t)`, tends to `0` in
every sector `δ|s − z₀| ≤ Re(s − z₀)`, and is `o(|y|)` on vertical lines. The roadmap proves the
substitution rules (dilation, damping, delay, advance) as equivalences of convergence, the
transform of the primitive at points with `Re s > 0`, the transform of `n`-fold generalized
derivatives at real points `x₀ > 0`, and the convolution theorem when one factor converges
absolutely and the other only conditionally. It proves the integrated inversion formula for
`F(s)/s` on lines `Re s = x > x₀ ≥ 0`, the characterization of functions that vanish on `(h, ∞)`
by entire transforms of exponential type `h` to the left, inversion by residues when the
transform decays like a negative power, the Post–Widder formula at Lebesgue points, and the
one-sided Parseval formula. It ends with the pairs for `sin(at)` and `cos(at)` with complex `a`,
for `t^ν log t`, and for the Laguerre polynomials.

The roadmap is a synthesis of several sources: Doetsch's introduction for the conditional theory,
Arendt, Batty, Hieber and Neubrander for vector values, the growth characterization of the
abscissa and the Post–Widder formula, Schiff for inversion by residues, and the tables of
Oberhettinger and Badii for the pairs. It builds on the absolutely convergent transform of Tau Ceti
and its API in [ArithmeticDirichletSeriesPartII](../ArithmeticDirichletSeriesPartII/README.md)
§§0.1–0.1a, and it consumes the pointwise inversion at points of bounded variation of
[AnalyticNumberTheoryPartIII](../AnalyticNumberTheoryPartIII/README.md) §7.3. Landau's theorem
for nonnegative functions is
[PositivityOfDirichletSeriesWithKernels][pos]
Layer 6, the two-sided transform is
[ProbabilisticAndMetricNumberTheoryPartII](../ProbabilisticAndMetricNumberTheoryPartII/README.md)
§2.5, and Watson's lemma and the complex Gamma integral are
[AsymptoticExpansions](../AsymptoticExpansions/README.md) Layers 3–4, which treats absolutely
convergent Laplace integrals only. The abscissae, the half-plane theory, the operational rules and
uniqueness pass to AbelianAndTauberianTheoremsForLaplaceIntegrals and StieltjesTransform (see
*Downstream consumers*).

## How to read the build

Layer 1 is the foundation: the improper transform, the bridge to Tau Ceti's absolutely convergent
transform, the representation through the bounded primitive, the abscissae and their examples, the
growth characterization of `σ_c`, and holomorphy with the derivatives. Every later layer starts
from the representation of 1.2, which turns a conditionally convergent transform at `s` into an
absolutely convergent one at `s − s₀`. Layer 2 is the behaviour of the transform at infinity:
decay in sectors and the `o(|y|)` bound on vertical lines. Layer 3 is the operational calculus:
substitutions, integration and differentiation of the original, and the extended convolution
theorem. Layer 4 is inversion: the integrated inversion formula comes first and gives both the
characterization of functions vanishing on a half-line and uniqueness; inversion by residues and
the Post–Widder formula follow. Layer 5 is the one-sided Parseval formula, and Layer 6 the
elementary pairs, which need none of the earlier layers.

The layers are in build order: each layer needs only earlier layers and the suppliers.

## Conventions

- **Values.** `E` is a complex Banach space (`NormedAddCommGroup E`, `NormedSpace ℂ E`,
  `CompleteSpace E`), with the real structure obtained by restricting scalars. Completeness is
  needed because the Bochner integral is `0` on a space that is not complete. The integrated
  inversion formula 4.1, the Parseval formula 5.1 and the pairs of Layer 6 are stated for
  `f : ℝ → ℂ`, as are the nonnegative case and Doetsch's example in 1.3 and the absolutely
  convergent factor `f₁` of 3.4; the rest is stated for `E`-valued `f`. The uniqueness corollary
  of 4.1, the support theorem 4.2 and inversion by residues 4.3 are `E`-valued and reduce to the
  scalar case by continuous linear functionals.
- **The integrand** is `Complex.exp (-s * t) • f t`, the form of Tau Ceti's `TauCeti.HasLaplace`.
  Only the values of `f` on `[0, ∞)` enter.
- **The improper transform.** `HasImproperLaplace f s F` says that `f` is locally integrable on
  `[0, ∞)` and that the truncated integrals `∫₀^T e^{−st} f(t) dt` tend to `F` as `T → ∞`;
  `ImproperLaplaceConvergent f s` is `∃ F, HasImproperLaplace f s F`. The integrability conjunct
  is needed: the interval integrals of `t ↦ 1/t` are all the junk value `0`. `improperLaplace f s`
  is the limit of the truncated integrals (`limUnder`); its value where the integral diverges is
  unspecified, and no statement uses it there (`HasImproperLaplace.improperLaplace_eq` gives the
  value at a point of convergence, with its proof in `Suggested.lean`). The names differ from Tau
  Ceti's `TauCeti.HasLaplace`, which is the absolutely convergent transform as a Bochner integral.
- **Abscissae and growth bounds** are infima in `EReal` over sets of reals:
  `laplaceAbscissaOfConv f` over the real `x` at which the improper integral converges,
  `laplaceAbscissaOfAbsConv f` over the real `x` at which `e^{−xt} f(t)` is integrable on
  `(0, ∞)`, and `expGrowthBound g` over the real `ω` with `‖g(t)‖ ≤ C e^{ωt}` for `t ≥ 0`. The
  infimum of the empty set is `⊤`, which means "nowhere", and `⊥` means "everywhere"; there are no
  junk values.
- **Bromwich integrals** are truncated symmetrically: `(2π)⁻¹ ∫_{−T}^{T} e^{(x+iy)t} G(x + iy) dy`
  with `T → ∞`, which is `(2πi)⁻¹ ∫_{x−iT}^{x+iT} e^{ts} G(s) ds`.
- **Fourier normalization.** The Parseval formula is written on the line `s = x + 2πiξ`, the
  normalization `e^{−2πitξ}` of Mathlib's Fourier transform `𝓕`, so that no factor `2π` appears.
- **Powers and logarithms** are principal: `(t : ℂ) ^ ν` for `t > 0` is `exp(ν log t)`, and
  `Complex.log s` is the principal logarithm on `Re s > 0`. `Complex.digamma` is `Γ′/Γ`.
- **Laguerre polynomials** are Tau Ceti's generalized Laguerre polynomials `Polynomial.laguerre α n`
  (DLMF 18.5.12) at `α = 0`.

## Layer 1: the improper transform, its half-plane and its abscissae

### 1.1 The improper transform and the bridge

The definitions are in *Conventions*.

- **The bridge** (`hasLaplace_iff_hasImproperLaplace_and_integrableOn`): `TauCeti.HasLaplace f s F`
  holds exactly when `HasImproperLaplace f s F` holds and `t ↦ e^{−st} f(t)` is integrable on
  `(0, ∞)`.

*Proof route.* Forward: on `[0, T]` the factor `|e^{st}| ≤ e^{T|Re s|}` is bounded, so integrability
of `e^{−st} f` on `(0, ∞)` makes `f` integrable on bounded subsets of `[0, ∞)` (the point `0` is
null); the truncated integrals tend to the Bochner integral by Mathlib's
`MeasureTheory.intervalIntegral_tendsto_integral_Ioi`. Backward: the same lemma identifies the
Bochner integral with the limit `F`.

*Needs:* ArithmeticDirichletSeriesPartII §0.1 (Tau Ceti's `TauCeti.HasLaplace` and
`TauCeti.hasLaplace_iff`); Mathlib `MeasureTheory.intervalIntegral_tendsto_integral_Ioi`.

**Checks.**
- `HasImproperLaplace`, `(1 + t)^{−1}` at `s = i` (Arendt–Batty–Hieber–Neubrander,
  Example 1.4.2, p. 28): the integral converges, to
  `e^{i} E₁(i) ≈ 0.3433780 − 0.6214496i` (mpmath, both by oscillatory quadrature and by the closed
  form), while `∫₀^T |e^{−it}|/(1 + t) dt = log(1 + T)` is unbounded. So `HasImproperLaplace`
  holds and `TauCeti.HasLaplace` fails, as the bridge requires.
- `HasImproperLaplace`, `sin t / t` at `s = 0`: the improper integral is `π/2`, while
  `∫₀^{1000π} |sin t|/t dt ≈ 6.239` grows like `(2/π) log T`.
- `HasImproperLaplace`, `(1 + t)^{−1}` at `s = 0`: the truncated integrals are `log(1 + T)`, so
  the improper integral diverges there although it converges at every other point of the line
  `Re s = 0`.
- Negative control for the integrability conjunct of `HasImproperLaplace`: for `f(t) = 1/t`
  every interval integral `∫₀^T e^{−st} f(t) dt` is the junk value `0`, so without the conjunct
  `f` would have transform `0` at every `s`; `1/t` is not integrable near `0`, and the conjunct
  fails.
- `improperLaplace`, `f = 1` at `s = 2`: the value is `1/2`; at `s = 0` the truncated integrals
  are `T`, and the value is unspecified.
- `improperLaplace`, `sin t / t` at `s = 0`: the value is `π/2`, while the Bochner integral of the
  non-integrable function `sin t / t` on `(0, ∞)` is the junk value `0`.
- `ImproperLaplaceConvergent`, `t ↦ e^{t²}`: false at every `s`, by 1.4: the primitive
  `Φ(t) = ∫₀^t e^{u²} du ≥ e^{(t−1)²}` for `t ≥ 1` has no limit and grows faster than every
  exponential, so `σ_c = ω(Φ) = ⊤`.
- `ImproperLaplaceConvergent`, `(1 + t)^{−1}`: true at `s = i`.
- `ImproperLaplaceConvergent`, `(1 + t)^{−1}`: false at `s = 0`.
- Negative control: by the two Checks above, on the line `Re s = σ_c = 0` convergence is not
  determined by `Re s` alone.
- `ImproperLaplaceConvergent`, `f = 1`: true at `s = 1` (value `1`) and false at `s = 0`, where
  the truncations equal `T`.
- `improperLaplace`, `(1 + t)^{−1}` at `s = i`: `e^{i} E₁(i) ≈ 0.3433780 − 0.6214496i`.

### 1.2 The representation through the bounded primitive

- **The fundamental representation** (`HasImproperLaplace.exists_hasLaplace_primitive`): if
  `HasImproperLaplace f s₀ F₀` and `Re s > Re s₀`, then with `φ(t) = ∫₀^t e^{−s₀u} f(u) du` there
  is `G` with `TauCeti.HasLaplace φ (s − s₀) G` and `HasImproperLaplace f s ((s − s₀) • G)`
  (Doetsch, Theorem 3.4, p. 16; Arendt–Batty–Hieber–Neubrander, Proposition 1.4.1, p. 28).

*Proof route.* `φ` is continuous on `[0, ∞)` and tends to `F₀`, so it is bounded there; hence
`e^{−(s−s₀)t} φ(t)` is integrable on `(0, ∞)` for `Re s > Re s₀`. On `[0, T]`, Fubini on the
triangle `0 ≤ u ≤ t ≤ T` gives
`∫₀^T e^{−st} f = e^{−(s−s₀)T} φ(T) + (s − s₀) ∫₀^T e^{−(s−s₀)t} φ(t) dt`, the integration by parts
against the absolutely continuous `φ`. The boundary term tends to `0` because `φ` is bounded and
`Re(s − s₀) > 0`, and the integral converges absolutely. Doetsch's supplementary remark to
Theorem 3.4 (p. 16) notes that boundedness of `φ` is all the argument uses.

*Needs:* 1.1; Mathlib `MeasureTheory.integral_integral_swap`.

**Checks.**
- `f = 1`, `s₀ = 1`: `φ(t) = 1 − e^{−t}`, whose transform at `s − 1` is `1/((s − 1) s)`, and
  `(s − 1)/((s − 1) s) = 1/s` is the transform of `1`.
- `f = (1 + t)^{−1}`, `s₀ = i`, `s = 1 + i`: `φ(t) = e^{i}(E₁(i) − E₁(i(1 + t)))`, and
  `(s − s₀) ∫₀^∞ e^{−(s−s₀)t} φ(t) dt` and `e^{1+i} E₁(1 + i)` agree to 50 digits, both
  `≈ 0.4105925 − 0.2627287i` (mpmath).
- Negative control: at `s = s₀` itself the integral of `e^{−(s−s₀)t} φ(t) = φ(t)` diverges
  whenever `F₀ ≠ 0`, so the strict inequality `Re s > Re s₀` cannot be weakened.

### 1.3 The abscissae

- **The half-plane of convergence** (`improperLaplaceConvergent_of_laplaceAbscissaOfConv_lt`,
  `not_improperLaplaceConvergent_of_lt_laplaceAbscissaOfConv`): the improper integral converges
  for `Re s > σ_c` and diverges for `Re s < σ_c` (Doetsch, Theorem 3.5, p. 17;
  Arendt–Batty–Hieber–Neubrander, Proposition 1.4.1, p. 28).
- **Comparison of the abscissae** (`laplaceAbscissaOfConv_le_laplaceAbscissaOfAbsConv`,
  `laplaceAbscissaOfConv_eq_laplaceAbscissaOfAbsConv_of_nonneg`): `σ_c ≤ σ_a`, with equality when
  `f` is real and nonnegative almost everywhere on `(0, ∞)` (Doetsch, §3, pp. 17–18, for the
  inequality; Arendt–Batty–Hieber–Neubrander, (1.10), p. 29, `abs(f) ≤ abs(‖f‖)`, for the
  equality, since the convergence abscissa of `‖f‖ = f` is `σ_a`).
- **Doetsch's example** (`abscissae_doetschExample`): the function `doetschExample`, which is `0`
  on `[0, log log 3)` and `(−1)ⁿ exp(eᵗ/2)` on `[log log n, log log(n + 1))` for `n ≥ 3`, has
  `σ_c = −∞` and `σ_a = +∞` (Doetsch, §3, p. 18).
- **Absolute convergence** (prose corollary): absolute convergence at `s₀` gives absolute
  convergence on `Re s ≥ Re s₀`, so the improper integral converges absolutely for `Re s > σ_a`
  and not for `Re s < σ_a` (Doetsch, Theorems 3.1–3.3, pp. 13–15). Route: Tau Ceti's
  `TauCeti.HasLaplace.integrableOn_of_re_le` and the definition of the infimum.

*Proof route.* Half-plane: by 1.2, convergence at a real `x` gives convergence on `Re s > x`;
for `σ_c < Re s` choose a real `x ∈ (σ_c, Re s)` of convergence, and if the integral converged at
`s` with `Re s < σ_c`, it would converge at every real `x > Re s`, against the definition. The
comparison is the bridge of 1.1. For real `f ≥ 0` and real `x`, the truncated integrals of
`e^{−xt} f(t) ≥ 0` increase, so convergence at real `x` is integrability. For Doetsch's example,
on the interval of `n` substitute `eᵗ = log v` to get the block
`I_n(x) = ∫_n^{n+1} (log v)^{−x−1} v^{−1/2} dv`; for every real `x` the blocks decrease to `0`
from some `n` on, so the alternating series converges (Leibniz), and between the endpoints
`log log n` the truncated integral lies between consecutive partial sums. Absolute divergence:
on the block of `n` the function `e^{−xt} exp(eᵗ/2)` is at least
`min((log n)^{−x}, (log(n + 1))^{−x}) n^{1/2}` while the block has length about `1/(n log n)`,
so the sum of the blocks diverges.

*Needs:* 1.1, 1.2; Tau Ceti `TauCeti.HasLaplace.integrableOn_of_re_le` (for the corollary).

**Checks.**
- `laplaceAbscissaOfConv`, `f(t) = eᵗ sin(eᵗ)`: `σ_c = 0`. The primitive
  `∫₀^t f = cos 1 − cos(eᵗ)` is bounded with no limit, so by 1.4 `σ_c = ω(Φ) = 0`; at `s = 0` the
  integral `∫₁^∞ sin v dv` diverges.
- `laplaceAbscissaOfAbsConv`, the same `f`: `σ_a = 1`, since
  `∫₀^∞ e^{−xt} |f(t)| dt = ∫₁^∞ v^{−x} |sin v| dv` is finite exactly for `x > 1`; at `x = 1` the
  partial integrals up to `1000π` reach `≈ 5.293` and grow like `(2/π) log`.
- Negative control: defining `σ_c` through absolute convergence would give `1` instead of `0` for
  this `f`.
- `laplaceAbscissaOfConv`, `e^{−t²}`: `⊥`.
- `laplaceAbscissaOfConv`, `e^{t²}`: `⊤` (empty set of convergence points).
- `laplaceAbscissaOfAbsConv`, `e^{2t}`: `2`.
- `laplaceAbscissaOfAbsConv`, `(1 + t)^{−1}`: `0`, equal to its `σ_c`, as the nonnegative case
  requires, although the integral converges at `s = i` and diverges at `s = 0`.
- `doetschExample`: `log log 3 ≈ 0.0940`; at `t = log log 4` (so `eᵗ = log 4`, `n = 4`) the value
  is `exp(log 4 / 2) = 2`, and just after `t = log log 5` it is `−√5`.
- `doetschExample`, the blocks at `x = 0` decrease from `n = 3`: `I_3 ≈ 0.432`, `I_10 ≈ 0.131`,
  `I_100 ≈ 0.0216`, `I_1000 ≈ 0.00458`; at `x = 5` they decrease faster.
- `doetschExample`, the blocks at `x = −5` behave like `(log n)⁴ n^{−1/2}`: they increase up to
  a maximum `≈ 75.02` at `n ≈ 2980` (where `log n ≈ 8`) and then decrease (`≈ 72.0` at
  `n = 1000` and at `n = 10⁴`) (mpmath).
- `doetschExample`, negative control for `σ_a`: at `x = 10` the blocks
  `∫_n^{n+1} (log v)^{−11} v^{−1/2} dv` behave like `(log n)^{−11} n^{−1/2}`, whose sum diverges.

### 1.4 The abscissa and the growth of the primitive

- **The abscissa as a growth bound** (`laplaceAbscissaOfConv_eq_expGrowthBound`): for `f` locally
  integrable on `[0, ∞)` and `Φ(t) = ∫₀^t f`: if `Φ(t) → c`, then `σ_c = ω(Φ − c)`; if `Φ` has no
  limit, then `σ_c = ω(Φ)` (Arendt–Batty–Hieber–Neubrander, Theorem 1.4.3, p. 29, with `ω`
  defined on p. 29).

*Proof route* (Arendt–Batty–Hieber–Neubrander, pp. 29–30). If `‖Φ(t) − c‖ ≤ C e^{ωt}`, integrate
by parts against `Φ − c` (Fubini on the triangle, as in 1.2) to get convergence for real
`x > max(ω, 0)` when `ω ≥ 0`, and for `x > ω` when `ω < 0` and `c` is the limit; so
`σ_c ≤ ω(Φ − c)`. Conversely, for real `x₀ > σ_c` write `Φ(t) = ∫₀^t e^{x₀u} dφ(u)` with `φ` of
1.2 at `s₀ = x₀` and integrate by parts: `Φ(t) = e^{x₀t} φ(t) − x₀ ∫₀^t e^{x₀u} φ(u) du`, which is
`O(e^{x₀t})` for `x₀ > 0`; for `x₀ < 0` the same identity with `φ − φ(∞)` shows that `Φ` has a
limit `c` and `Φ − c = O(e^{x₀t})`. If `Φ` has no limit, then `σ_c ≥ 0` and `ω(Φ) ≥ 0`.

*Needs:* 1.2, 1.3.

**Checks.**
- `expGrowthBound`, `g(t) = t`: `0`, an infimum that is not attained (`t ≤ C` fails for every
  `C`).
- `expGrowthBound`, `g(t) = e^{−t}`: `−1`.
- `expGrowthBound`, `g = 0`: `⊥`.
- `expGrowthBound`, `g(t) = e^{t²}`: `⊤`.
- Negative control for the constant `C`: requiring `‖g t‖ ≤ e^{ωt}` without `C` gives `⊤`
  instead of `0` for `g = 2`, since `2 ≤ e^{ωt}` fails at `t = 0` for every `ω`.
- `f = e^{−t}`: `Φ = 1 − e^{−t} → 1`, and `σ_c = −1 = ω(Φ − 1)`. Negative control: `ω(Φ) = 0`,
  so the limit must be subtracted.
- `f = cos t`: `Φ = sin t` has no limit, and `σ_c = 0 = ω(Φ)`.
- `f = 1`: `Φ = t`, `σ_c = 0 = ω(Φ)`.

### 1.5 Holomorphy and differentiation of the transform

- **Holomorphy** (`differentiableOn_improperLaplace`): `improperLaplace f` is holomorphic on
  `Re s > σ_c` (Doetsch, Theorem 6.1, p. 26; Arendt–Batty–Hieber–Neubrander, Theorem 1.5.1,
  p. 32).
- **The derivatives** (`hasImproperLaplace_neg_pow_smul_iteratedDeriv`): for `Re s > σ_c` and
  every `n`, the improper integral of `(−t)ⁿ f(t)` converges at `s` to the `n`-th derivative of
  `improperLaplace f` at `s` (same locators).
- **Compact support** (prose corollary): if `f = 0` a.e. on `(T, ∞)`, the transform converges
  everywhere and is entire (Doetsch, Theorem 6.2, p. 28). Route: the truncations are constant
  for `T ≥ T₀`, so the improper integral converges at every `s` and `σ_c = ⊥`; then
  `differentiableOn_improperLaplace`.

*Proof route.* Fix a real `x₀ ∈ (σ_c, Re s)`. By 1.2 the transform is
`(s − x₀) · 𝓛φ(s − x₀)` with `φ` bounded, an absolutely convergent transform, which is
holomorphic with derivatives `𝓛[(−t)ⁿ φ]` by Tau Ceti's
`TauCeti.differentiableOn_of_hasLaplace_re_gt` and `TauCeti.hasLaplace_neg_pow_smul_iteratedDeriv`.
For the derivatives as improper integrals, the truncated transforms are entire and converge locally
uniformly on `Re s > x₀` (the tail is `e^{−(s−x₀)T} φ(T)` plus an absolutely convergent tail,
uniformly small on compact sets), so their derivatives converge locally uniformly to those of the
limit (Mathlib `TendstoLocallyUniformlyOn.deriv`); the derivatives of the truncations are the
truncated integrals of `(−t)ⁿ f(t)`.

*Needs:* 1.2, 1.3; Tau Ceti `TauCeti.differentiableOn_of_hasLaplace_re_gt`,
`TauCeti.hasLaplace_neg_pow_smul_iteratedDeriv`; Mathlib
`TendstoLocallyUniformlyOn.differentiableOn`, `TendstoLocallyUniformlyOn.deriv`.

**Checks.**
- `f = sin t / t`: the transform is `arctan(1/s)`, at `s = 1/2` equal to `arctan 2 ≈ 1.107149`
  (mpmath); its derivative `−1/(1 + s²) = −0.8` at `s = 1/2` is minus the transform of `sin`,
  that is the transform of `(−t) f(t)`.
- `f = 1`: `1/s` with `n`-th derivative `(−1)ⁿ n!/s^{n+1}`, the transform of `(−t)ⁿ`.
- Negative control for the sign `(−t)ⁿ`: the transform of `t · 1` is `1/s² = −(1/s)′`, so with
  `tⁿ` in place of `(−t)ⁿ` the rule fails for every odd `n`.

## Layer 2: behaviour at infinity

### 2.1 Decay in sectors

- **Decay in sectors** (`ImproperLaplaceConvergent.tendsto_improperLaplace_sector`): if the
  improper integral converges at some `s₀`, then `improperLaplace f s → 0` as `|s| → ∞` in every
  sector `δ |s − z₀| ≤ Re(s − z₀)` with `δ > 0` and arbitrary vertex `z₀` (Doetsch,
  Theorem 23.2 and its Supplement, p. 141).
- **Absolutely convergent transforms** (prose corollary): if `e^{−x₀t} f(t)` is integrable, the
  transform tends to `0` as `|s| → ∞` in the whole half-plane `Re s ≥ x₀` (Doetsch,
  Theorem 23.6, p. 145, and Theorem 23.7, p. 146). Route: Tau Ceti's decay theorem
  `TauCeti.tendsto_integral_Ici_smul_cexp_neg_mul_cocompact` (for `g` integrable on `[0, ∞)`,
  `∫_{[0,∞)} e^{−zt} g(t) dt → 0` along `cocompact ℂ ⊓ 𝓟 {z | 0 ≤ Re z}`), applied to
  `g(t) = e^{−x₀t} f(t)` and shifted by `x₀`.
- **Polynomials** (prose corollary): a polynomial that agrees with the transform on a right
  half-plane is `0`. Route: the sector limit along the positive real axis.

*Proof route* (differs from Doetsch's proof of Theorem 23.2, which splits `∫ e^{−st} f` itself
and uses the uniform convergence of Theorem 23.1). By 1.2 at a point `s₁` of convergence,
`F(s) = (s − s₁) ∫₀^∞ e^{−(s−s₁)t} φ(t) dt` with `φ` bounded and `φ(t) → F(s₁)`; split the
integral at `T₁` and `T₂`. The piece on `[0, T₁]` is small because `φ` is small near `0`; the
piece on `[T₂, ∞)` is close to `F(s₁) e^{−(s−s₁)T₂}` with an error bounded by the oscillation of
`φ` beyond `T₂` times `|s − s₁| / Re(s − s₁)`, which the sector bounds; the middle piece tends to
`0` as `Re s → ∞`. A sector with vertex `z₀` lies, beyond some abscissa, inside a sector with
vertex at a point of convergence and a slightly larger opening (the Supplement).

*Needs:* 1.2, 1.3; Tau Ceti `TauCeti.tendsto_integral_Ici_smul_cexp_neg_mul_cocompact` (for the
decay corollary).

**Checks.**
- `f = 1`: `1/s → 0` in every sector, and also along `Re s = 1`.
- `f(t) = eᵗ sin(eᵗ)` (`σ_c = 0`): the transform is `∫₁^∞ v^{−s} sin v dv`. On the line
  `Re s = 0.1` its modulus is `≈ 7.91, 13.77, 23.97, 41.74` at `y = 100, 400, 1600, 6400`, within
  `0.01%` of `(2π)^{1/2} y^{0.4} / 2` (mpmath, incomplete Gamma closed form cross-checked by
  quadrature at `s = 0.6 + 3i`). Negative control: the transform does not tend to `0` along
  vertical lines, so the sector cannot be replaced by a half-plane for conditionally convergent
  transforms.

### 2.2 Growth on vertical lines

- **The `o(|y|)` bound** (`ImproperLaplaceConvergent.norm_improperLaplace_le_mul_abs_im`): if the
  improper integral converges at `s₀`, then for every `ε > 0` and `η > 0` there is `Y` with
  `‖F(s)‖ ≤ η |Im s|` whenever `Re s ≥ Re s₀ + ε` and `|Im s| ≥ Y` (Doetsch, Theorem 23.8,
  p. 147, there with `σ_c + ε`; taking `s₀` real and close to `σ_c` gives that form).

*Proof route* (Doetsch, p. 147). In the sector `|arg(s − s₁)| ≤ π/6` with `s₁ = Re s₀ + ε/2`
the transform is bounded by 2.1. In the rest of the half-plane use 1.2 at `s₁`:
`F(s) = (s − s₁) ∫₀^∞ e^{−(s−s₁)t} φ(t) dt`; the integral is an absolutely convergent transform
of a bounded function, which tends to `0` as `|Im s| → ∞` uniformly for `Re s ≥ Re s₀ + ε`: Tau
Ceti's `TauCeti.tendsto_integral_Ici_smul_cexp_neg_mul_cocompact`, applied to the integrable
function `e^{−εt/2} φ(t)`, gives the limit `0` along `cocompact ℂ` in the closed half-plane
`Re(s − s₁) ≥ ε/2`, which is that uniformity; and `|s − s₁| ≤ C |Im s|` there.

*Needs:* 1.2, 2.1; Tau Ceti `TauCeti.tendsto_integral_Ici_smul_cexp_neg_mul_cocompact`.

**Checks.**
- `f = 1`: `|1/s| ≤ 1/|Im s|`, far below `η |Im s|`.
- `f(t) = eᵗ sin(eᵗ)` on `Re s = 0.1`: the growth `≈ y^{0.4}` of 2.1 is `o(|y|)`, as the theorem
  requires.
- Negative control: `F(s) = s` is `O(|y|)` but not `o(|y|)`; by the theorem it is the transform of
  no function.

## Layer 3: operational rules

### 3.1 Linear substitutions

Each rule is an equivalence: the left integral converges exactly when the right one does.

- **Dilation** (`hasImproperLaplace_comp_mul_left_iff`): for `a > 0`, the transform of `f(at)` is
  `a⁻¹ F(s/a)` (Doetsch, Theorem 7.1, p. 31).
- **Damping** (`hasImproperLaplace_cexp_mul_smul_iff`): for complex `w`, the transform of
  `e^{wt} f(t)` at `s` is the transform of `f` at `s − w` (Doetsch, Theorem 7.7, p. 36).
- **Delay** (`hasImproperLaplace_indicator_comp_sub_iff`): for `b ≥ 0`, the transform of
  `1_{[b,∞)}(t) f(t − b)` is `e^{−sb} F(s)` (Doetsch, Theorem 7.2, p. 32).
- **Advance** (`hasImproperLaplace_comp_add_iff`): for `b ≥ 0` and `f` integrable on `[0, b]`,
  the transform of `f(t + b)` is `e^{sb}(F(s) − ∫₀^b e^{−st} f(t) dt)` (Doetsch, Theorem 7.5,
  p. 35).

*Proof route.* Substitute in the truncated integrals (Mathlib
`intervalIntegral.integral_comp_mul_left`, `intervalIntegral.integral_comp_add_right`): the
truncation at `T` on one side is the truncation at `aT`, at `T − b` or at `T + b` on the other, up
to the constant factors and, for the advance, the fixed integral over `[0, b]`; local
integrability transfers in both directions. The absolutely convergent versions are Tau Ceti's
`TauCeti.hasLaplace_comp_mul_left_iff`, `TauCeti.hasLaplace_cexp_mul_smul_iff` and
`TauCeti.HasLaplace.indicator_Ici_comp_sub_right`.

*Needs:* Layer 1 definitions; Mathlib `intervalIntegral.integral_comp_mul_left`,
`intervalIntegral.integral_comp_add_right`.

**Checks.**
- Advance, `f = 1`, `b = 1`: `e^{s}(1/s − (1 − e^{−s})/s) = 1/s`, the transform of `1`.
- Damping, `f = 1`, `w = a`: `1/(s − a)`, the transform of `e^{at}`, for `Re s > Re a`.
- Delay, `f = 1`, `b = 2`: `e^{−2s}/s`.
- Dilation, `f = e^{−t}`, `a = 2`: `2⁻¹ · 1/(s/2 + 1) = 1/(s + 2)`, the transform of `e^{−2t}`.
- Negative control for the sign of the advance: `e^{−sb}(F(s) − ∫₀^b …)` gives `e^{−2s}/s ≠ 1/s`
  for `f = 1`, `b = 1`.

### 3.2 Integration of the original

- **The transform of the primitive** (`HasImproperLaplace.primitive`): if
  `HasImproperLaplace f s F` with `Re s > 0`, then the improper integral of `Φ(t) = ∫₀^t f`
  converges at `s` to `F/s` (Doetsch, Theorem 8.1, pp. 36–37, at real points `x₀ > 0`; here
  adapted to complex `s` with `Re s > 0`).
- **Growth of the primitive** (prose corollary): in the same situation
  `Φ(t) = o(e^{Re(s) t})`, and the transform of `Φ` converges absolutely on `Re z > Re s`
  (Doetsch, Theorem 8.1, p. 37). Route: steps of the route below.

*Proof route.* With `g(T) = ∫₀^T e^{−su} f(u) du → F`, integration by parts gives
`Φ(T) = e^{sT} g(T) − s ∫₀^T e^{su} g(u) du`, so
`e^{−sT} Φ(T) = g(T) − s ∫₀^T e^{−s(T−u)} g(u) du`. The kernel `s e^{−s(T−u)}` on `[0, T]` has
integral `1 − e^{−sT} → 1` and total variation mass at most `|s|/Re s`, so the last term tends to
`F` (an Abelian average, which needs `Re s > 0`) and `e^{−sT} Φ(T) → 0`. Then
`∫₀^T e^{−st} Φ(t) dt = −e^{−sT} Φ(T)/s + s⁻¹ ∫₀^T e^{−st} f(t) dt → F/s`. The `o` bound gives
absolute convergence to the right.

*Needs:* 1.2, 1.3.

**Checks.**
- `f = cos t`, `s = 1`: `Φ = sin t`, and `1/2 = (1/2)/1`.
- `f = sin t / t`, `s = 1/2`: `F = arctan 2`, and the transform of `Si(t)` at `1/2` is
  `2 arctan 2`.
- Negative control: `Re s > 0` cannot be dropped. For `f = 1_{[0,1]}` at `s = 0` the transform is
  `1`, but `Φ = min(t, 1)` has no convergent integral; Doetsch's remark on p. 37 says the theorem
  may fail for `x₀ ≤ 0`.

### 3.3 Differentiation of the original

- **The differentiation rule** (`improperLaplace_eq_pow_smul_sub_sum`): let `n ≥ 0`, let
  `g 0, …, g n` satisfy `g k t = g k u + ∫_u^t g (k + 1)` for `0 < u ≤ t` and `k < n`, and let the
  improper integral of `g n` converge at a real `x₀ > 0`. Then the limits `c k = g k (0+)` exist
  for `k < n`, the improper integral of `g 0` converges at `x₀` and on `Re s > x₀`, and there
  `𝓛(g n)(s) = sⁿ 𝓛(g 0)(s) − ∑_{k<n} s^{n−1−k} c k` (Doetsch, Theorem 9.1, p. 40, Theorem 9.2,
  p. 41, Theorem 9.3, p. 42, with the generalized derivatives of the footnote to Theorem 9.3).

*Proof route* (Doetsch, pp. 40–42). For `n = 1`: by 3.2 at `x₀`, `∫₀^t g 1` has a convergent
transform with `o(e^{x₀t})` growth; `g 0(t) = g 0(u) + ∫_u^t g 1`, and the convergence of
`∫₀^1 g 1` (local integrability of `g 1` at `0`, part of `HasImproperLaplace`) gives the limit
`g 0(0+)`. Then `g 0 = g 0(0+) + ∫₀^t g 1` on `(0, ∞)`, and 3.2 with the transform `1/s` of the
constant gives the rule at `x₀` and, by 1.3, on `Re s > x₀`. Induct on `n`, applying the case
`n = 1` to `g (n − 1), g n`, and so on downwards. The absolutely convergent rule is
[ArithmeticDirichletSeriesPartII §0.1a](../ArithmeticDirichletSeriesPartII/README.md), Tau Ceti's
`TauCeti.hasLaplace_deriv_of_primitive`.

*Needs:* 1.3, 3.2; Tau Ceti `TauCeti.hasLaplace_const` (the transform of a constant);
ArithmeticDirichletSeriesPartII §0.1a (for comparison only).

**Checks.**
- `n = 1`, `g 0 = cos`, `g 1 = −sin`, `x₀ = 1`: `−1/2 = 1 · 1/2 − 1`.
- `n = 2`, `g 0 = sin`, `g 1 = cos`, `g 2 = −sin`, `s = 2`: `−1/5 = 4 · 1/5 − 2 · 0 − 1`.
- Negative control: `x₀ > 0` cannot be dropped. For `g 0 = Si`, `g 1 = sin t / t` at `x₀ = 0`
  the transform of `g 1` converges to `π/2`, but `Si(t) → π/2` has no convergent transform at `0`.

### 3.4 Convolution

- **The extended convolution theorem** (`HasImproperLaplace.posConvolution`): if
  `TauCeti.HasLaplace f₁ s F₁` and `HasImproperLaplace f₂ s F₂`, then the improper integral of
  the convolution `(f₁ ∗ f₂)(t) = ∫₀^t f₁(u) f₂(t − u) du` (Mathlib's
  `MeasureTheory.posConvolution` with the scalar action) converges at `s` to `F₁ F₂` (Doetsch,
  Theorem 10.4, p. 50; for `Re z > Re s` it follows from 1.3).
- **Both factors conditional** (Check): convergence of both transforms at `s` is not enough
  (Doetsch, p. 56).

*Proof route.* Reduce to `s = 0` by damping (3.1 and Tau Ceti's absolute damping rule), as Doetsch
does. With `g₂(t) = ∫₀^t f₂ → F₂` and Fubini on the triangle,
`∫₀^T (f₁ ∗ f₂) = ∫₀^T f₁(u) g₂(T − u) du`. Write `g₂(T − u) = F₂ + (g₂(T − u) − F₂)`; the first
part tends to `F₁ F₂` and the second to `0` by dominated convergence, since `g₂` is bounded and
`f₁` is integrable. Local integrability of `f₁ ∗ f₂` is Fubini on `[0, T]²`.

*Needs:* 1.1, 3.1; Tau Ceti `TauCeti.hasLaplace_cexp_mul_smul_iff`; Mathlib
`MeasureTheory.posConvolution`, `MeasureTheory.integral_posConvolution`,
`MeasureTheory.integral_integral_swap`.

**Checks.**
- `f₁ = e^{−t}` (absolute at `s = 0`), `f₂ = sin t / t` (conditional at `0`): `F₁ F₂ = π/2`.
- `(J₀ ∗ J₀)(t) = sin t`; at `t = 2.5` the convolution integral and `sin 2.5 ≈ 0.598472` agree to
  50 digits (mpmath). Negative control: `∫₀^∞ J₀ = 1` converges conditionally, but the transform
  of `J₀ ∗ J₀ = sin` diverges at `s = 0`, so the absolute convergence of one factor cannot be
  dropped.

## Layer 4: inversion and uniqueness

### 4.1 The integrated inversion formula

- **Integrated inversion** (`ImproperLaplaceConvergent.tendsto_bromwich_div`): if the improper
  integral of `f : ℝ → ℂ` converges at a real `x₀ ≥ 0` and `x > x₀`, then
  `(2π)⁻¹ ∫_{−T}^{T} e^{(x+iy)t} F(x + iy)/(x + iy) dy` tends to `∫₀^t f` for `t ≥ 0` and to `0`
  for `t < 0` (Doetsch, Theorem 27.1, p. 179).
- **Uniqueness** (prose corollary): if the improper transforms of `f, g : ℝ → E` converge and
  agree on a half-plane `Re s > x₁`, then `f = g` almost everywhere on `(0, ∞)`. Route: for each
  continuous linear functional `ℓ` on `E`, `ℓ ∘ f` has improper transform `ℓ ∘ 𝓛f` wherever `f`
  converges (`ℓ` commutes with interval integrals, `ContinuousLinearMap.intervalIntegral_comp_comm`,
  and with limits). Integrated inversion for `ℓ ∘ f` and `ℓ ∘ g` on a line `Re s = x > max(x₁, 0)`
  gives `ℓ(∫₀^t f) = ℓ(∫₀^t g)` for every `t`, so `∫₀^t f = ∫₀^t g` for every `t`, since the dual
  separates points (`SeparatingDual.eq_iff_forall_dual_eq`); then Mathlib's
  `MeasureTheory.ae_eq_zero_of_forall_setIntegral_eq_of_sigmaFinite` applied on intervals. The
  exceptional null set does not depend on `ℓ`, because the argument passes through the primitives.

*Proof route* (Doetsch, p. 179). Let `Φ(t) = ∫₀^t f` for `t ≥ 0` and `Φ = 0` for `t < 0`.
By 1.4, `σ_c ≤ x₀` gives `Φ = O(e^{x′t})` for every `x′ > x₀` (with `x′ > 0`), so `e^{−xt} Φ(t)`
is integrable; by 3.2 at `s = x + iy` (convergent by 1.3), the transform of `Φ` on the line is
`F(s)/s`. `Φ` is continuous, vanishes at `0`, and is absolutely continuous, hence of bounded
variation, on every bounded interval. The pointwise inversion at points of bounded variation of
[AnalyticNumberTheoryPartIII §7.3](../AnalyticNumberTheoryPartIII/README.md), in its two-sided
Laplace form, applied to `Φ` with `c = x` and `u₀ = t`, gives the limit
`(Φ(t⁻) + Φ(t⁺))/2 = Φ(t)`.

*Needs:* 1.3, 1.4, 3.2; AnalyticNumberTheoryPartIII §7.3; Mathlib
`ContinuousLinearMap.intervalIntegral_comp_comm`, `SeparatingDual.eq_iff_forall_dual_eq`,
`MeasureTheory.ae_eq_zero_of_forall_setIntegral_eq_of_sigmaFinite` (for the corollary).

**Checks.**
- `f = sin t / t`, `x₀ = 0`, `x = 1`, `t = 2`: `F(s) = arctan(1/s)`; the truncated Bromwich
  integrals at `T = 100, 1000, 10000` are `≈ 1.605515, 1.605412, 1.605413` and approach
  `Si(2) ≈ 1.605413` (mpmath); at `t = −1` and `T = 1000` the value is `≈ −1 · 10⁻⁷`.
- `f = 1`, `x = 1`: `(2π)⁻¹ ∫ e^{(1+iy)t}/(1 + iy)² dy = t` for `t ≥ 0` (residue of `e^{ts}/s²`
  at `0`).
- Negative control: the line must lie to the right of `0` even when `σ_c < 0`. For `f = e^{−t}`
  (`σ_c = −1`) and `x = −1/2`, closing the contour to the left of the line picks up no residue at
  `s = 0`, and the integral is `−e^{−t}` for `t > 0`, not `∫₀^t f = 1 − e^{−t}`: the two differ by
  the residue `1` of `e^{ts}F(s)/s` at `0`.

### 4.2 Functions vanishing on a half-line

- **Support in `[0, h]`** (`ae_eq_zero_Ioi_iff_exists_entire`): let the improper integral of
  `f : ℝ → E` converge at some `s₀` and let `h ≥ 0`. Then `f = 0` a.e. on `(h, ∞)` if and only if
  there are an entire `G : ℂ → E` equal to `improperLaplace f` on `Re s > σ_c` and a constant `C`
  with `‖G(x + iy)‖ ≤ C` and `‖G(−x + iy)‖ ≤ C e^{hx}` for all `x ≥ 0` and real `y` (Doetsch,
  Theorem 27.3, p. 181).

*Proof route* (Doetsch, pp. 181–183, for scalar `f`). Necessity: `G(s) = ∫₀^h e^{−st} f(t) dt` is
entire (1.5, compact support) with the two bounds by `|e^{−st}| ≤ 1` and `≤ e^{hx}`. Sufficiency,
first for `E = ℂ`: take a real
`x₀ ≥ 0` of convergence (1.3) and `x > x₀`; by 4.1, `∫₀^t f` is the limit of the truncated
Bromwich integrals of `G(s)/s`. Close the segment `[x − iω, x + iω]` by horizontal segments and the
left semicircle of radius `ω` about `0`; Cauchy's theorem gives `G(0)` for the closed contour. For
`t > h` the integrand on the horizontal pieces, which run over `0 ≤ u ≤ x`, is at most
`C e^{tx}/ω`, so they are `O(1/ω)`; on the semicircle Jordan's inequality
`sin φ ≥ 2φ/π` bounds the integral by `π C / ((t − h) ω)` (Doetsch, (5) and (6), pp. 182–183); so
`∫₀^t f = G(0)` for every `t > h`; hence `∫_h^t f = 0` for `t > h`, and `f = 0` a.e. on `(h, ∞)`
by the uniqueness of 4.1. For `E`-valued `f` and a continuous linear functional `ℓ`, `ℓ ∘ G` is
entire with the two bounds (constant `‖ℓ‖ C`) and equals the transform of `ℓ ∘ f` on
`Re s > σ_c(f)`, hence on `Re s > σ_c(ℓ ∘ f)` by the identity theorem (both sides are holomorphic
there by 1.5); the scalar case gives `ℓ(∫_h^t f) = 0` for all `t > h` and all `ℓ`, so
`∫_h^t f = 0`, and `f = 0` a.e. on `(h, ∞)` as before.

*Needs:* 1.3, 1.5, 4.1; Mathlib `SeparatingDual.eq_iff_forall_dual_eq`,
`AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`,
`Complex.integral_boundary_rect_eq_zero_of_differentiable_on_off_countable`,
`Complex.two_pi_I_inv_smul_circleIntegral_sub_inv_smul_of_differentiable_on_off_countable`,
`PhragmenLindelof.right_half_plane_of_tendsto_zero_on_real` (an alternative route through
Phragmén–Lindelöf and Liouville for the function `e^{hs}(G(s) − ∫₀^h e^{−st} f)`).

**Checks.**
- `f = 1_{[0,1]}`, `h = 1`: `G(s) = (1 − e^{−s})/s`, entire; `|G(−x)| e^{−x} = (1 − e^{−x})/x`
  stays bounded (`≈ 0.199, 0.100, 0.050` at `x = 5, 10, 20`).
- Negative control, the same `f` with `h = 1/2`: `|G(−x)| e^{−x/2} = (e^{x/2} − e^{−x/2})/x` is
  unbounded (`≈ 2.42, 14.8, 1101` at `x = 5, 10, 20`), as it must be since `f ≠ 0` on `(1/2, 1)`.
- `f = e^{−t}` (`h` arbitrary): `G(s) = 1/(s + 1)` has a pole at `−1`, so there is no entire
  `G`, and indeed `f` vanishes on no half-line.

### 4.3 Inversion by residues

- **Residue form** (`eq_sum_circleIntegral_of_hasLaplace`): let `f : ℝ → E` have absolutely
  convergent transform `F(s)` on `Re s > x₀`; let `F` extend holomorphically to the complement of
  a finite set `Z`, with `‖F(s)‖ ≤ M ‖s‖^{−p}` for `‖s‖ ≥ R` and some `p > 0`. If `t > 0`, `f` is
  continuous at `t` and of bounded variation on `[t − δ, t + δ]` with `0 < δ < t`, then
  `f(t) = ∑_{w ∈ Z} (2πi)⁻¹ ∮_{|u−w|=r} e^{tu} F(u) du` for every `r > 0` for which the closed
  discs of radius `r` about the points of `Z` are disjoint (Schiff, Theorem 4.3, p. 157, for `f`
  continuous with piecewise continuous derivative and of exponential order; Doetsch,
  Theorem 24.4, pp. 157–158, for the inversion at points of bounded variation; Doetsch, §26, (2)
  and (3), pp. 170–171, for meromorphic `F` under his hypotheses H1 and H2 on the closing
  curves).

*Proof route.* The pointwise inversion of AnalyticNumberTheoryPartIII §7.3 (two-sided Laplace
form, applied to `1_{(0,∞)} f` with `c = x > max(x₀, 0)`) gives
`f(t) = lim_T (2π)⁻¹ ∫_{−T}^{T} e^{(x+iy)t} F(x + iy) dy`. Close the segment by the left arc
`|s| = ρ_T` through `x ± iT` (Schiff, pp. 155–156): on the arc `|F| ≤ M ρ_T^{−p}`, and Jordan's
inequality bounds `∫ |e^{ts}| |ds|` over the left part by `π/t`, so the arc contributes
`O(ρ_T^{−p})`, and the two short pieces right of the imaginary axis contribute
`O(e^{xt} ρ_T^{−p})`. Cauchy's theorem for the region inside the closed curve minus the small
discs (Mathlib's rectangle and circle forms) turns the closed integral into the sum of the circle
integrals. This is the scalar case. For `E`-valued `f`, apply it to `ℓ ∘ f` and `ℓ ∘ F` for each
continuous linear functional `ℓ`: absolute convergence passes by Tau Ceti's
`ContinuousLinearMap.hasLaplace`, holomorphy and the bound (with `‖ℓ‖ M`) pass directly,
continuity at `t` and bounded variation pass because `ℓ` is Lipschitz
(`LipschitzOnWith.comp_boundedVariationOn`), and `ℓ` commutes with the circle integrals
(`ContinuousLinearMap.intervalIntegral_comp_comm`); the dual separates points.

*Needs:* AnalyticNumberTheoryPartIII §7.3; Tau Ceti `ContinuousLinearMap.hasLaplace`; Mathlib
`Complex.integral_boundary_rect_eq_zero_of_differentiable_on_off_countable`,
`Complex.two_pi_I_inv_smul_circleIntegral_sub_inv_smul_of_differentiable_on_off_countable`,
`LipschitzOnWith.comp_boundedVariationOn`, `ContinuousLinearMap.intervalIntegral_comp_comm`,
`SeparatingDual.eq_iff_forall_dual_eq`.

**Checks.**
- `F(s) = 1/(s(s − a))`, `a = 1/2`, `p = 2`, `t = 1`, `r = 1/10`: the circle integrals are `−2`
  and `2e^{1/2} ≈ 3.297443`, with sum `≈ 1.297443 = (e^{1/2} − 1)/(1/2) = f(1)` (mpmath).
- `F(s) = 1/(s² + 1)`, `f = sin`: residues `e^{it}/(2i)` and `−e^{−it}/(2i)`, sum `sin t`.
- Negative control for the growth hypothesis: `F(s) = e^{−s}/s` is the transform of `1_{[1,∞)}`;
  its only singularity is `0`, with residue `1` for `e^{ts}F(s)`, but `f(1/2) = 0`. The bound
  `‖F(s)‖ ≤ M ‖s‖^{−p}` fails on the left, where `|F(−x)| = e^{x}/x`.

### 4.4 Real inversion (Post–Widder)

- **The Post–Widder formula** (`ImproperLaplaceConvergent.tendsto_postWidder`): if the improper
  integral of `f` converges at some `s₀`, then at every `t > 0` with
  `h⁻¹ ∫_t^{t+h} ‖f(u) − f(t)‖ du → 0` as `h → 0`,
  `f(t) = lim_{k→∞} (−1)ᵏ/k! (k/t)^{k+1} F^{(k)}(k/t)`, where `F` is the transform restricted to
  real arguments (Arendt–Batty–Hieber–Neubrander, Theorem 1.7.7, p. 42, with the Lebesgue points
  of p. 16).
- **Almost everywhere** (prose corollary): the limit holds for almost every `t > 0`. Route: almost
  every point is a Lebesgue point (Mathlib's Lebesgue differentiation theorem
  `IsUnifLocDoublingMeasure.ae_tendsto_average_norm_sub`, on intervals `[t − h, t + h]`, which
  dominate the one-sided averages).

*Proof route* (Arendt–Batty–Hieber–Neubrander, pp. 42–44). By 1.5,
`(−1)ᵏ/k! (k/t)^{k+1} F^{(k)}(k/t) = ∫₀^∞ ρ_k(u) f(u) du` as an improper integral, with the Gamma
density `ρ_k(u) = (k/t)^{k+1} u^k e^{−ku/t}/k!`, an approximate identity at `u = t` of width
`t/√k`. For bounded continuous `f` this is the standard approximate-identity estimate. In general
fix `ω > max(σ_c, 0)`, so that `Φ = ∫₀^· f` is `O(e^{ωu})` by 1.4, and for `k > ωt` integrate by
parts against `G(u) = ∫_t^u (f − f(t))`, which is `o(|u − t|)` at the Lebesgue point; the boundary
terms vanish and the remaining integral is split near and away from `t`. For `f` Lipschitz on
`(0, ∞)` with absolutely convergent transform, Tau Ceti's
`TauCeti.norm_smul_iteratedDeriv_sub_le_of_hasLaplace` bounds the error at `(k + 1)/a` by
`K √(k + 1)/a`.

*Needs:* 1.4, 1.5; Mathlib `IsUnifLocDoublingMeasure.ae_tendsto_average_norm_sub` (for the
corollary).

**Checks.**
- `f = sin`, `t = 1`: `F(x) = 1/(1 + x²)` and the `k`-th approximant is
  `((1 − i/k)^{−k−1} − (1 + i/k)^{−k−1})/(2i)`, equal to `≈ 0.84217, 0.84255, 0.84159, 0.84148` at
  `k = 10, 100, 1000, 10000`, tending to `sin 1 ≈ 0.841471`; at `k = 10` the closed form agrees
  with direct differentiation of `1/(1 + x²)` (mpmath).
- `f = 1`: `F^{(k)}(x) = (−1)ᵏ k!/x^{k+1}`, and every approximant equals `1`.
- Negative control for the exponent `k + 1`: with `(k/t)^k` in place of `(k/t)^{k+1}`, the
  approximants for `f = 1` are `t/k → 0`, not `1`.
- At the jump `t = 1` of `f = 1_{[0,1]}`, which is not a Lebesgue point, the approximants are the
  probability that a Gamma variable of shape `k + 1` and rate `k` is at most `1`, which tends to
  `1/2`; the theorem says nothing there.

## Layer 5: the Parseval formula

### 5.1 The one-sided Parseval formula

- **Parseval** (`integral_norm_sq_laplace`): let `f : ℝ → ℂ` be a.e. strongly measurable on
  `(0, ∞)` with `e^{−2x₂t} |f(t)|²` integrable there, and let `x > x₂`. Then the transform
  `F(x + 2πiξ)` converges absolutely for every real `ξ`, `ξ ↦ |F(x + 2πiξ)|²` is integrable, and
  `∫₀^∞ e^{−2xt} |f(t)|² dt = ∫_ℝ |F(x + 2πiξ)|² dξ` (Doetsch, Theorem 31.8, p. 212, with the
  absolute convergence from the Cauchy–Schwarz estimate on p. 212; Theorem 31.7, pp. 210–211, is
  the two-sided form in the variable `y = 2πξ`, with the factor `(2π)⁻¹`).
- **Two-sided form** (prose corollary): the same identity for the two-sided transform of `f` on
  `ℝ` when `e^{−xt} f(t)` is integrable and square integrable on `ℝ`. Route: Tau Ceti's Plancherel
  theorem (`‖𝓕g‖₂ = ‖g‖₂` for `g ∈ L¹ ∩ L²`) applied to `g(t) = e^{−xt} f(t)`, with Tau Ceti's
  identification of the transform on the line as a Fourier transform, and the two-sided
  predicate of [ProbabilisticAndMetricNumberTheoryPartII §2.5][pmnt2].

*Proof route.* Absolute convergence: for `x > x₂`, by Cauchy–Schwarz,
`∫₀^∞ e^{−xt}|f| ≤ (∫₀^∞ e^{−2(x−x₂)t})^{1/2} (∫₀^∞ e^{−2x₂t}|f|²)^{1/2}`. Then
`g = 1_{(0,∞)} e^{−xt} f` is in `L¹ ∩ L²`, `F(x + 2πiξ) = 𝓕g(ξ)`, and Plancherel for
`L¹ ∩ L²` (the Tau Ceti theorem named above) gives the identity.

*Needs:* 1.1; Tau Ceti `MeasureTheory.Integrable.eLpNorm_fourier_two_eq` (Plancherel on
`L¹ ∩ L²`), `TauCeti.HasLaplace.fourierIntegral_probChar_eq` (the transform on a line as a Fourier
integral); ProbabilisticAndMetricNumberTheoryPartII §2.5 (for the two-sided corollary).

**Checks.**
- `f = e^{−t}`, `x = 0`: `∫₀^∞ e^{−2t} dt = 1/2` and `∫ dξ/(1 + 4π²ξ²) = 1/2` (mpmath).
- `f = 1_{[0,1]}`, `x = 0`: `1 = ∫ (sin πξ/(πξ))² dξ` (mpmath gives `0.999995` with its
  oscillatory tail truncated).
- Negative control for the normalization: with the factor `(2π)⁻¹` of the `y` variable kept in
  the `ξ` variable the right side for `f = e^{−t}` would be `1/(4π) ≈ 0.0796`.

## Layer 6: elementary pairs

The pairs are stated for the absolutely convergent transform `TauCeti.HasLaplace`; the improper
forms follow from the bridge of 1.1.

### 6.1 Sine and cosine

- **Sine and cosine** (`hasLaplace_sin`, `hasLaplace_cos`): for complex `a` and `|Im a| < Re s`,
  the transforms of `sin(at)` and `cos(at)` are `a/(s² + a²)` and `s/(s² + a²)` (Oberhettinger–
  Badii, 7.1–7.2, p. 54; Doetsch, table no. 19, p. 319, for `cos`). The denominator does not
  vanish: `s² + a² = (s − ia)(s + ia)` and `Re(s ∓ ia) = Re s ± Im a > 0`.
- **Hyperbolic functions** (prose corollary): for `|Re a| < Re s` the transforms of `sinh(at)`
  and `cosh(at)` are `a/(s² − a²)` and `s/(s² − a²)`. Route: `sinh(at) = −i sin(iat)`,
  `cosh(at) = cos(iat)`, and `|Im(ia)| = |Re a|`.

*Proof route.* `sin(at) = (e^{iat} − e^{−iat})/(2i)`; the exponential pair `1/(s − w)` for
`Re s > Re w` (Tau Ceti's exponential pair `TauCeti.hasLaplace_cexp_mul`) at `w = ±ia`, linearity
(the additivity of ArithmeticDirichletSeriesPartII §0.1), and
`1/(s − ia) − 1/(s + ia) = 2ia/(s² + a²)`.

*Needs:* ArithmeticDirichletSeriesPartII §0.1; Tau Ceti `TauCeti.hasLaplace_cexp_mul`.

**Checks.**
- `a = 0.7 + 0.3i`, `s = 1.5 + 0.8i`: numerical integration and `a/(s² + a²)` agree to 50
  digits, at `≈ 0.187867 − 0.114321i`; for `cos` both are `≈ 0.439525 − 0.218637i` (mpmath).
- `a = 1`, `s = 1`: `1/2` and `1/2`.
- Negative control for `|Im a| < Re s`: at `a = 2i`, `s = 1` the formula gives `2i/(1 − 4)`, but
  `sin(2it) = i sinh(2t)` and `∫₀^{10} e^{−t} sinh(2t) dt ≈ 1.10 · 10⁴` grows like `e^{10}/2`: the
  transform does not exist.

### 6.2 Logarithms

All three statements of this section are prose corollaries of results in the pinned Tau Ceti and
in AsymptoticExpansions §4.1.

- **Powers times logarithms at complex rate**: for `Re ν > −1` and `Re s > 0`, the transform of
  `t^ν log t` is `Γ(ν + 1) s^{−ν−1} (ψ(ν + 1) − log s)` with principal powers and logarithm
  (Oberhettinger–Badii, 6.37, p. 53). Route: at real `s > 0` this is Tau Ceti's logarithmic Gamma
  moment `Complex.integral_cpow_mul_log_mul_exp_neg_mul_Ioi`,
  `∫₀^∞ t^{z−1} log t e^{−xt} dt = (Γ′(z) − Γ(z) log x) x^{−z}` at `z = ν + 1`, with `Γ′ = Γψ`; both
  sides are holomorphic in `s` on `Re s > 0` (the left by the integrability of `t^ν log t e^{−st}`,
  `Complex.integrableOn_cpow_mul_log_pow_mul_exp_neg_mul_Ioi`, and
  `TauCeti.differentiableOn_of_hasLaplace_re_gt`), so they agree there by the identity theorem.
- **The logarithm**: the transform of `log t` is `−(γ + log s)/s` for `Re s > 0`, with Euler's
  constant `γ` (Oberhettinger–Badii, 6.37, p. 53, with their exponent `v = 1`; Doetsch, table
  no. 37, p. 320; Schiff, (2.6), p. 44). Route: `ν = 0`, `Γ(1) = 1` and `ψ(1) = −γ` (Mathlib
  `Complex.digamma_one`).
- **Powers and exponentials**: for `Re ν > −1` and `Re s > Re a`, the transform of `t^ν e^{at}` is
  `Γ(ν + 1)(s − a)^{−ν−1}` (Oberhettinger–Badii, 3.3, p. 21, for `t^ν`; Doetsch, corollary to
  Theorem 7.7, p. 36, for real exponents). Route: the complex Gamma integral of
  [AsymptoticExpansions §4.1](../AsymptoticExpansions/README.md) with Tau Ceti's damping rule
  `TauCeti.hasLaplace_cexp_mul_smul_iff`.

*Needs:* AsymptoticExpansions §4.1; Tau Ceti `Complex.integral_cpow_mul_log_mul_exp_neg_mul_Ioi`,
`Complex.integrableOn_cpow_mul_log_pow_mul_exp_neg_mul_Ioi`,
`TauCeti.differentiableOn_of_hasLaplace_re_gt`,
`TauCeti.hasLaplace_cexp_mul_smul_iff`; Mathlib `Complex.digamma`, `Complex.digamma_one`.

**Checks.**
- `ν = 0.5 + 0.2i`, `s = 1.5 + 0.8i`: numerical integration and the formula agree to 50 digits,
  at `≈ −0.236780 + 0.064195i` (mpmath).
- `ν = 0`, `s = 1`: `∫₀^∞ log t e^{−t} dt = −γ ≈ −0.577216`; at `s = 2` both sides are
  `≈ −0.635181`.
- Negative control for the sign of `log s`: `Γ(ν + 1) s^{−ν−1} (ψ(ν + 1) + log s)` is
  `≈ 0.386106 + 0.009804i` at `ν = 0.5 + 0.2i`, `s = 1.5 + 0.8i`, not the value of the integral.

### 6.3 Laguerre polynomials

- **Laguerre** (`hasLaplace_laguerre`): for `n ≥ 0` and `Re s > 0`, the transform of the Laguerre
  polynomial `Lₙ(t)` (Tau Ceti's `Polynomial.laguerre` at `α = 0`) is `(s − 1)ⁿ/s^{n+1}`
  (Oberhettinger–Badii, 11.40, p. 109; Doetsch, table no. 25, p. 319).

*Proof route.* Expand `Lₙ(t) = ∑_k (−1)ᵏ C(n, k) tᵏ/k!`, use `𝓛[tᵏ](s) = k!/s^{k+1}`, and sum:
`∑_k C(n, k) (−1)ᵏ s^{n−k}/s^{n+1} = (s − 1)ⁿ/s^{n+1}`.

*Needs:* Tau Ceti `Polynomial.laguerre`, `TauCeti.hasLaplace_pow` (the power pair).

**Checks.**
- `n = 0, 1, 2, 5` at `s = 2`: `1/2, 1/4, 1/8, 1/64`, matched by numerical integration
  (mpmath).
- `n = 5` at `s = 1.5 + 0.8i`: numerical integration and `(s − 1)⁵/s⁶` agree.
- Negative control for the parameter: `L₂^{(1)}(t) = 3 − 3t + t²/2` has transform `7/8` at
  `s = 2`, not `1/8`.

## Downstream consumers

- AbelianAndTauberianTheoremsForLaplaceIntegrals uses the improper transform, its abscissae and
  holomorphy (1.1–1.5), the sector decay (2.1), the operational rules (3.1–3.4) and the support
  theorem 4.2 at `h = 0`, for `E`-valued functions, for the conditional and function forms of the
  initial- and final-value theorems and for the Widder isometry.
- StieltjesTransform uses the improper transform (1.1), the representation through the primitive
  (1.2), the growth characterization (1.4), holomorphy (1.5) and the uniqueness corollary of 4.1,
  since the Stieltjes transform is an iterated Laplace transform.

## Scope and ownership

The roadmap is complete when every target is a theorem of the `TauCeti` namespace with the
hypotheses stated here and every statement of `Suggested.lean` is proved
(`HasImproperLaplace.improperLaplace_eq` is proved there).

Owned here: the improper transform and the bridge (1.1), the representation through the primitive
(1.2), the abscissae with their half-planes and Doetsch's example (1.3), the growth
characterization (1.4), holomorphy and the derivatives of the improper transform (1.5), decay in
sectors and the `o(|y|)` bound (2.1–2.2), the four substitution rules for the improper transform
(3.1), integration and differentiation of the original under conditional convergence (3.2–3.3),
the extended convolution theorem (3.4), the integrated inversion formula and the conditional
uniqueness corollary for `E`-valued functions (4.1), the support theorem (4.2) and inversion by
residues (4.3) for `E`-valued functions, the Post–Widder
formula (4.4), the one-sided Parseval formula (5.1), and the pairs of Layer 6.

**Not owned here.**
- The absolutely convergent transform `TauCeti.HasLaplace` and its API are in the pinned Tau
  Ceti. [ArithmeticDirichletSeriesPartII](../ArithmeticDirichletSeriesPartII/README.md) §0.1
  states its convergence, value, uniqueness, a.e. congruence, additivity, scalar multiplication
  and positive dilation, and §0.1a the transform of a derivative; damping, delay, holomorphy on
  open half-planes and the derivatives of the transform are in Tau Ceti only. This roadmap
  consumes them and adds the improper forms.
- The elementary pairs at real rate and the Gamma moments are in the pinned Tau Ceti: the
  exponential and power pairs (`TauCeti.hasLaplace_cexp_mul`, `TauCeti.hasLaplace_pow`), the sine
  pair at real rate (`TauCeti.integral_Ioi_exp_neg_mul_mul_sin`), and the logarithmic Gamma moment
  at real rate (`Complex.integral_cpow_mul_log_mul_exp_neg_mul_Ioi`), whose case of
  rate `1` is the integral for `Γ′` of [SpecialFunctionsGamma](../SpecialFunctionsGamma/README.md)
  §3.4 (DLMF 5.9.19). Layer 6 consumes them and owns only the complex-rate and complex-parameter
  forms.
- Newman's theorem (a bounded function whose transform continues across `Re s = 0` has a
  convergent improper integral at `0`) is
  [TauberianBoundaryConvergence](../TauberianBoundaryConvergence/README.md) N1; it is a theorem on
  improper convergence on the boundary line, which 1.3 does not decide.
- Landau's theorem (a transform of a nonnegative function is singular at the real point `σ_c`)
  and its windowed forms are
  [PositivityOfDirichletSeriesWithKernels][pos]
  Layer 6 (§§6.1–6.4 for the classical form); the equality `σ_c = σ_a` for nonnegative `f` in 1.3
  is the elementary companion it does not state.
- The two-sided transform and its splitting, translation and Mellin adapters are
  [ProbabilisticAndMetricNumberTheoryPartII](../ProbabilisticAndMetricNumberTheoryPartII/README.md)
  §2.5.
- The pointwise inversion of absolutely convergent transforms at points of bounded variation is
  [AnalyticNumberTheoryPartIII](../AnalyticNumberTheoryPartIII/README.md) §7.3, consumed by 4.1
  and 4.3; its Dini-point form is in the pinned Tau Ceti.
- Watson's lemma, the complex Gamma integral and inverse Laplace transforms in the absolutely
  convergent setting are [AsymptoticExpansions](../AsymptoticExpansions/README.md) §§3.3, 4.1, 4.2
  and 4.4, which excludes conditionally convergent Laplace integrals. The extension of
  AsymptoticExpansions by Lerch's theorem, its §4.4a, has Lerch's uniqueness theorem on
  arithmetic progressions, the convolution theorem and the integration rule for
  absolutely convergent transforms, the rule for derivatives with jumps, uniqueness on
  half-planes for absolutely convergent transforms, and inversion at jumps. This roadmap does not
  use it: its conditional uniqueness (4.1) and support theorem (4.2) go through the integrated
  inversion formula, and its integration and convolution rules (3.2, 3.4) are the conditional
  forms.
- Abelian and Tauberian theorems for Laplace integrals are
  AbelianAndTauberianTheoremsForLaplaceIntegrals, the Mellin transform is
  MellinTransformOnWeightedSpaces, and the Stieltjes transform is StieltjesTransform (see
  *Downstream consumers*). The Kontorovich–Lebedev transform is outside this roadmap.

## Exact supplier contracts

### From Mathlib

- `MeasureTheory.intervalIntegral_tendsto_integral_Ioi`: truncated integrals of an integrable
  function tend to the integral (1.1).
- `MeasureTheory.integral_integral_swap`: Fubini on the triangle (1.2, 1.4, 3.4).
- `TendstoLocallyUniformlyOn.differentiableOn`, `TendstoLocallyUniformlyOn.deriv`: locally uniform
  limits of holomorphic functions and of their derivatives (1.5).
- `intervalIntegral.integral_comp_mul_left`, `intervalIntegral.integral_comp_add_right`:
  substitutions in interval integrals (3.1).
- `MeasureTheory.posConvolution`, `MeasureTheory.integral_posConvolution`: the one-sided
  convolution and its integral (3.4).
- `MeasureTheory.ae_eq_zero_of_forall_setIntegral_eq_of_sigmaFinite`: a function with vanishing
  integrals over all measurable sets of finite measure vanishes a.e. (4.1, 4.2).
- `ContinuousLinearMap.intervalIntegral_comp_comm`, `SeparatingDual.eq_iff_forall_dual_eq`,
  `LipschitzOnWith.comp_boundedVariationOn`: continuous linear functionals commute with interval
  integrals, separate points, and preserve bounded variation (4.1, 4.2, 4.3).
- `AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`: the identity theorem (4.2).
- `Complex.integral_boundary_rect_eq_zero_of_differentiable_on_off_countable`,
  `Complex.two_pi_I_inv_smul_circleIntegral_sub_inv_smul_of_differentiable_on_off_countable`,
  `PhragmenLindelof.right_half_plane_of_tendsto_zero_on_real`: Cauchy's theorem for rectangles
  and circles, and Phragmén–Lindelöf (4.2, 4.3).
- `IsUnifLocDoublingMeasure.ae_tendsto_average_norm_sub`: Lebesgue differentiation (4.4).
- `Complex.digamma`, `Complex.digamma_one`: `ψ = Γ′/Γ` and `ψ(1) = −γ` (6.2).

### From Tau Ceti

- `TauCeti.HasLaplace`, `TauCeti.hasLaplace_iff`, `TauCeti.HasLaplace.unique`
  (`TauCeti/Analysis/LaplaceTransform/Basic.lean`): the absolutely convergent transform (1.1,
  Layer 6).
- `TauCeti.HasLaplace.integrableOn_of_re_le`: absolute convergence persists to the right (1.3).
- `TauCeti.differentiableOn_of_hasLaplace_re_gt`, `TauCeti.hasLaplace_neg_pow_smul_iteratedDeriv`:
  holomorphy and derivatives of the absolutely convergent transform on open half-planes (1.5).
- `TauCeti.hasLaplace_comp_mul_left_iff`, `TauCeti.hasLaplace_cexp_mul_smul_iff`,
  `TauCeti.HasLaplace.indicator_Ici_comp_sub_right`: dilation, damping and delay of the absolutely
  convergent transform (3.1, 3.4, 6.2).
- `TauCeti.hasLaplace_deriv_of_primitive`: the transform of a derivative (3.3, for comparison).
- `ContinuousLinearMap.hasLaplace`: continuous linear maps commute with the absolutely
  convergent transform (4.3).
- `TauCeti.hasLaplace_const`, `TauCeti.hasLaplace_cexp_mul`, `TauCeti.hasLaplace_pow`
  (`TauCeti/Analysis/LaplaceTransform/Elementary.lean`): the transforms of a constant, of `e^{wt}`
  for `Re w < Re s`, and of `tᵏ` for `Re s > 0` (3.3, 6.1, 6.3).
- `TauCeti.tendsto_integral_Ici_smul_cexp_neg_mul_cocompact`
  (`TauCeti/Analysis/LaplaceTransform/Decay.lean`): for `g` integrable on `[0, ∞)`,
  `∫_{[0,∞)} e^{−zt} g(t) dt → 0` along `cocompact ℂ ⊓ 𝓟 {z | 0 ≤ Re z}`, that is, as `|z| → ∞` in
  the closed right half-plane (2.1, 2.2).
- `TauCeti.norm_smul_iteratedDeriv_sub_le_of_hasLaplace`
  (`TauCeti/Analysis/LaplaceTransform/PostWidder.lean`): the Post–Widder error bound for Lipschitz
  `f` (4.4, for comparison).
- `TauCeti.HasLaplace.fourierIntegral_probChar_eq`
  (`TauCeti/Analysis/LaplaceTransform/Fourier.lean`): the transform at `s + iy` is the Fourier
  integral at `y` of `e^{−st} f(t)` (5.1).
- `MeasureTheory.Integrable.eLpNorm_fourier_two_eq` (`TauCeti/Analysis/Fourier/LpSpace.lean`):
  Plancherel on `L¹ ∩ L²` (5.1).
- `Complex.integral_cpow_mul_log_mul_exp_neg_mul_Ioi`,
  `Complex.integrableOn_cpow_mul_log_pow_mul_exp_neg_mul_Ioi`
  (`TauCeti/Analysis/SpecialFunctions/Gamma/IntegralComplexRate.lean`): for `Re z > 0` and real
  `x > 0`, `∫₀^∞ t^{z−1} log t e^{−xt} dt = (Γ′(z) − Γ(z) log x) x^{−z}`, and the integrability
  of `t^{z} (log t)ᵏ e^{−wt}` on `(0, ∞)` for `Re z > −1`, `Re w > 0` (6.2).
- `TauCeti.integral_Ioi_exp_neg_mul_mul_sin` (`TauCeti/MeasureTheory/Integral/RpowLaplace.lean`):
  the sine pair at real rate (Layer 6, for comparison).
- `Polynomial.laguerre` (`TauCeti/RingTheory/Polynomial/Laguerre/Basic.lean`): the generalized
  Laguerre polynomials (6.3).

### From [ArithmeticDirichletSeriesPartII](../ArithmeticDirichletSeriesPartII/README.md)

- §0.1: the predicate `TauCeti.HasLaplace` with its API: convergence, value, uniqueness, a.e.
  congruence and additivity (1.1, 6.1).
- §0.1a: the transform of a derivative for absolutely convergent transforms (3.3, for
  comparison).

### From [AnalyticNumberTheoryPartIII](../AnalyticNumberTheoryPartIII/README.md)

- §7.3: pointwise inversion, two-sided Laplace form: for `g : ℝ → ℂ` with `e^{−cu} g(u)`
  integrable and `g` of bounded variation on `[u₀ − δ, u₀ + δ]`,
  `(2π)⁻¹ ∫_{−T}^{T} G(c + iy) e^{(c+iy)u₀} dy → (g(u₀⁻) + g(u₀⁺))/2` (4.1, 4.3).

### From [ProbabilisticAndMetricNumberTheoryPartII][pmnt2]

- §2.5: the two-sided transform as `TauCeti.HasLaplace f s z volume`, its splitting and zero
  extension (5.1, for the two-sided corollary).

### From [AsymptoticExpansions](../AsymptoticExpansions/README.md)

- §4.1: `∫₀^∞ t^{s−1} e^{−zt} dt = Γ(s) z^{−s}` for `Re s > 0`, `Re z > 0`, principal power (6.2).

## Beyond this roadmap

- The Laplace–Stieltjes transform `∫ e^{−st} dα(t)` of functions of bounded variation, with its
  abscissae and the representation theorems for completely monotone functions (Widder, *The
  Laplace Transform*, cited by title); the pinned Tau Ceti has the transform of a measure at real
  points.
- Inversion at jump points for conditionally convergent transforms, and the Phragmén–Doetsch
  inversion formula (cited by title).
- Inversion by residues for meromorphic `F` with infinitely many poles (Doetsch, §26, (3),
  p. 171, under his hypotheses H1 and H2); 4.3 is the case of finitely many poles.
- The integrated inversion formula 4.1 for `E`-valued `f`: continuous linear functionals give
  only weak convergence of the truncated Bromwich integrals, and the scalar supplier of
  AnalyticNumberTheoryPartIII §7.3 does not give norm convergence. Arendt–Batty–Hieber–Neubrander,
  Theorem 2.3.4, p. 75, with the remark on `Lip_ω` in §2.4, p. 79, is the `E`-valued complex
  inversion formula for the Laplace–Stieltjes transform of a function `G` with
  `‖G(t + h) − G(t)‖ ≤ M ∫_t^{t+h} e^{ωr} dr`; it covers `f` with `‖f(t)‖ ≤ M e^{ωt}`, not the
  conditionally convergent case.
- The asymptotic theory of conditionally convergent Laplace integrals (Watson's lemma under
  conditional convergence), which AsymptoticExpansions excludes and
  AbelianAndTauberianTheoremsForLaplaceIntegrals takes up in its conditional forms.

## Prior formalization

The Lean project [lean-SFIT](https://github.com/bjbraams/lean-SFIT) (Apache 2.0), commit
`33d8c89`, formalizes the improper transform under the name `HasLaplace` of its own namespace
(the same definition, with the integrand written `e^{−(st)} f(t)`), and proves without `sorry`:

- 1.2: `SFIT/Laplace/Basic/Primitive.lean` (the representation through the primitive).
- 1.3: `SFIT/Laplace/Basic/Abscissa.lean` (the half-plane of convergence, `σ_c ≤ σ_a` and the
  nonnegative case); `SFIT/Laplace/HalfPlane.lean` (the Checks for `(1 + t)^{−1}`, and
  absolute convergence for `(1 + t²)^{−1}` on the imaginary axis);
  `SFIT/Laplace/ExpSinExp.lean` (the abscissa of `eᵗ sin(eᵗ)`).
- 1.5: `SFIT/Laplace/Analyticity.lean` (holomorphy on `Re s > σ_c`, and the compact-support
  corollary).
- 2.1–2.2: `SFIT/Laplace/Growth.lean` (sector decay, the decay of absolutely convergent
  transforms, the `o(|y|)` bound and the polynomial corollary).
- 3.1: `SFIT/Laplace/Substitution.lean` (all four substitution rules).
- 3.2: `SFIT/Laplace/Operational.lean` (the integration rule at real `x₀ > 0`).
- 5.1: `SFIT/Laplace/TwoSidedFourier.lean` (one- and two-sided Parseval).
- Layer 6: `SFIT/Laplace/Pairs.lean` (sine, cosine, hyperbolic functions, `t^ν log t`, `log t`,
  powers and exponentials, Laguerre).

The project [lean-DLMF](https://github.com/bjbraams/lean-DLMF) (Apache 2.0), commit `0347ccb2`,
proves without `sorry`, for continuous or locally integrable `f : ℝ → ℂ` of exponential growth
(so for absolutely convergent transforms only), in `DLMF/AlgebraicAnalytic/Transforms/Laplace.lean`
holomorphy and the derivatives of the transform, pointwise inversion at points of bounded
variation for continuous `f`, the transforms of derivatives, convolution and uniqueness for
continuous functions, and in `DLMF/AlgebraicAnalytic/Transforms/LaplaceTable.lean` the pairs for
`sin`, `cos`, `sinh` and `cosh` with complex `a`.

## References

The locators refer to these editions; page numbers are printed page numbers.

- W. Arendt, C. J. K. Batty, M. Hieber and F. Neubrander, *Vector-Valued Laplace Transforms and
  Cauchy Problems*, 2nd ed., Monographs in Mathematics 96, Birkhäuser, 2011.
- G. Doetsch, *Introduction to the Theory and Application of the Laplace Transformation*,
  Springer, 1974 (English translation by W. Nader).
- F. Oberhettinger and L. Badii, *Tables of Laplace Transforms*, Springer, 1973.
- J. L. Schiff, *The Laplace Transform: Theory and Applications*, Undergraduate Texts in
  Mathematics, Springer, 1999.

[pos]: ../RiemannHypothesisForDirichletLFunctions/PositivityOfDirichletSeriesWithKernels/README.md
[pmnt2]: ../ProbabilisticAndMetricNumberTheoryPartII/README.md
