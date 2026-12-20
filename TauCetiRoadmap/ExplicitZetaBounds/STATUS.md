<!--tauceti-status:v1 {"roadmap":"ExplicitZetaBounds","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the records of 0.4b other than Platt's two and Kalmynin's: Hiary, Patel, Yang, BMOR, Hiary-Leong-Yang, Leong, Brent-Platt-Trudgian, the L(1, chi) tables","state":"partial"},{"id":"Layer 1","remaining":"Ramanujan's sixth-root estimate (1.4), Diamond-Straub comparisons (1.5), Mortici's digamma-logarithm estimate (1.6)","state":"partial"},{"id":"Layer 2","remaining":"Lindelof's bound (2.2), Binet's formulas (2.4), Nemes' bound (2.6), Gamma quotients (2.8), N(T) = theta/pi + 1 + S(T)","state":"partial"},{"id":"Layer 3","remaining":"Rademacher's convexity bound (3.2), Backlund's strip bounds (3.3), the rest of 3.4, Poisson-Jensen (3.5)","state":"partial"},{"id":"Layer 4","remaining":"the limit b -\u003e infinity in the half-integer approximation, Kusmin-Landau, van der Corput tests, Riemann-Siegel with Gabcke's remainder, all line bounds","state":"partial"},{"id":"Layer 5","remaining":"the two-disc form of Backlund's lemma, the explicit Riemann-von Mangoldt formula, the zero-count predicate, Dirichlet zero counts, sums over zeros","state":"partial"},{"id":"Layer 6","remaining":"Landau's iterated Perron identity, the averaged Perron formula, majorants and Logan's bound, Preissmann's inequality, weighted large sieves, mean squares","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"07cf9330795cb5f2d522c86b415fcf7c44f1f486dbdeac9ab7e03d74a55e5821","roadmap":"ExplicitZetaBounds","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: ExplicitZetaBounds

This file documents the status of the ExplicitZetaBounds roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The explicit Gamma theory is largely in place. This includes Stieltjes' sector bound, Alzer's complete monotonicity, Brent's half-plane bound and now the modulus of `Γ` on vertical lines. Layer 0's language of explicit errors and bounded-height Riemann hypotheses is also in place, though most of its numerical records are not yet stated. Layers 3–6 are partial: the explicit Phragmén–Lindelöf principle is proved, while the approximation of `ζ` at a half-integer and Landau's iterated Perron identity each lack their last step. Zero-free regions, zero density and `L(1, χ)` (Layers 7–9) have not begun.

### Named results

- **The modulus of `Γ` on vertical lines**: two-sided explicit Stirling bounds pin `|Γ(σ + it)|` to within explicit factors of `√(2π) |s|^{σ−1/2} e^{−π|t|/2}` in the closed right half-plane off the real axis. This is the input for Backlund's and Rademacher's bounds on `ζ` ([`norm_Gamma_bounds`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Stirling/Modulus.html#TauCeti.norm_Gamma_bounds)).
- **Fiori's explicit Phragmén–Lindelöf principle**: on a vertical strip, edge bounds by products of powers of admissible factors interpolate linearly in the exponents. This is the gate to every pointwise bound for `ζ` in the strip ([`norm_le_prod_rpow_interp`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/PhragmenLindelof/ProductEdge.html#TauCeti.PhragmenLindelof.norm_le_prod_rpow_interp)).
- **The Riemann–Siegel theta bracket**: for `T ≥ e`, `ϑ(T)/π + 1` exceeds `(T/2π) log(T/(2πe))` by between `7/8` and `7/8 + 1/(40T)`. This is the main term of the explicit zero count ([`riemannSiegelTheta_div_pi_add_one_sub_bounds`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/RiemannZeta/RiemannSiegelTheta/Asymptotics.html#TauCeti.riemannSiegelTheta_div_pi_add_one_sub_bounds)).
- **Backlund's argument lemma**: along a horizontal segment, the continuous argument of a holomorphic function moves by at most `π` times one plus a ratio of logarithms controlled by its maximum on a disc ([`abs_sub_continuousArgument_le_backlund`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/BacklundArgument.html#TauCeti.abs_sub_continuousArgument_le_backlund)).
- **The explicit truncated Perron formula**: Cully-Hugill and Johnston's form with a free cut-off, stated as an `O*` identity that stays finite at integer `x`, with Ramaré's form alongside it ([`bigOStar_sum_truncatedPerron_LSeries_cutoff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticDirichletSeries/Perron/Explicit.html#TauCeti.bigOStar_sum_truncatedPerron_LSeries_cutoff)).

### Notable definitions and infrastructure

- [`BigOStar`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/BigOStar.html#TauCeti.BigOStar) is the predicate `a = b + O*(e)`. It comes with rules for combining errors, and every later theorem states its error this way.
- [`RiemannHypothesisUpTo`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ExplicitBounds/VerifiedZeros/Basic.html#TauCeti.RiemannHypothesisUpTo) and [`PlattRecord`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ExplicitBounds/VerifiedZeros/Platt.html#TauCeti.PlattRecord) let verified computations enter theorems as explicit hypotheses.
- [Holomorphic logarithms on a closed vertical strip](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/VerticalStrip/Log.html#DiffContOnCl.exists_eqOn_exp_comp_verticalClosedStrip) turn `|G|^α` into the modulus of a holomorphic function. This is what lets the Phragmén–Lindelöf principle take products of powers.

### Roadmap coverage

**Layer 0** is done apart from the numerical records. Of those in 0.4b, only Platt's two and Kalmynin's are stated. **Layer 1** is done through 1.3; Ramanujan, Diamond–Straub and Mortici remain.

**Layer 2** has 2.1, 2.3, 2.5, 2.7, the theta bracket of 2.9, and the positivity of `Re ξ` from 2.4. Still missing are Binet's formulas themselves, Lindelöf's bound (2.2), Nemes' bound (2.6), the Gamma quotients (2.8) and `N(T) = ϑ(T)/π + 1 + S(T)`.

**Layer 3** has 3.1, the linear bound 3.2a and parts of 3.4, including Kalmynin's lemma. Rademacher (3.2), Backlund (3.3), the rest of 3.4 and Poisson–Jensen (3.5) remain.

**Layer 4** has the first-derivative test, Hardy's function and the [half-integer approximation between two half-integers](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/RiemannZeta/DirichletCutoff.html#TauCeti.norm_dirichletSum_sub_cutoffIntegral_le), but not its limit to `ζ(s)`.

**Layer 5** has Backlund's lemma 5.1 and the argument record.

**Layer 6** has both forms of 6.1 and the halves of 6.1a. A [Gallagher mean-square inequality](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/LargeSieve/ShortSums.html#Finset.mul_setIntegral_norm_sum_fourierChar_sq_le_integral_norm_sum_filter_sq) is in the tree, but whether its constant is 6.3's `π²T²` is not established here.

**Layers 7, 8 and 9** are untouched.

## The frontier

- **Backlund's bounds in the strip (3.3)**: the roadmap's prerequisites, 2.5, 3.1 and Euler–Maclaurin, are all proved. What remains is the three bounds for `t ≥ 50`: on `σ ≥ 1`, on `0 ≤ σ ≤ 1` and on `−1/2 ≤ σ ≤ 0`.
- **The approximation of `ζ` at a half-integer (4.5c)**: the bound between half-integers `a < b` is proved. What remains is to let `b → ∞`.
- **Landau's iterated Perron identity (6.1a)**: the kernel evaluation and the elementary half are proved. What remains is to integrate the Dirichlet series term by term against the kernel and to apply Cauchy's formula for repeated integration.
- **Gamma quotients and Rademacher's convexity bound (2.8, 3.2)**: 2.5 and 3.1 are now available. The quotient bound `|Γ((1 − s + a)/2)/Γ((s + a)/2)| ≤ |(1 + s)/2|^{1/2−σ}` is the missing input for 3.2.
- **The explicit Riemann–von Mangoldt formula (5.2)**: this needs the two-disc form of Backlund's lemma, the zero-count predicate (5.2a), and `N(T) = ϑ(T)/π + 1 + S(T)`.
