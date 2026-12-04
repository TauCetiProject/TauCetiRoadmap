<!--tauceti-status:v1 {"roadmap":"ExplicitZetaBounds","to_sha":"296190d733c671064f8c8d43af27e0cb62562f2f","ts":"2026-12-02T20:09:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the records of 0.4b other than Platt's two and Kalmynin's: Hiary, Patel, Yang, BMOR, Hiary-Leong-Yang, Leong, Brent-Platt-Trudgian, the L(1, chi) tables, ZetaLogDeriv","state":"partial"},{"id":"Layer 1","remaining":"Ramanujan's sixth-root estimate (1.4), Diamond-Straub comparisons (1.5), Mortici's digamma-logarithm estimate (1.6)","state":"partial"},{"id":"Layer 2","remaining":"Lindelof's bound, Binet's formulas, the modulus of Gamma on vertical lines, Nemes' bound, Gamma quotients, and N(T) = theta/pi + 1 + S(T)","state":"partial"},{"id":"Layer 3","remaining":"explicit Phragmen-Lindelof (3.1), Rademacher (3.2), Backlund (3.3), the rest of 3.4, Poisson-Jensen (3.5)","state":"partial"},{"id":"Layer 4","remaining":"Kusmin-Landau, van der Corput tests, Riemann-Siegel with Gabcke's remainder, the half-integer approximation, all line bounds","state":"partial"},{"id":"Layer 5","remaining":"Backlund's argument lemma, the explicit Riemann-von Mangoldt formula, ZetaZeroCountBound, Dirichlet zero counts, sums over zeros","state":"partial"},{"id":"Layer 6","remaining":"the contour evaluation in Landau's iterated Perron identity, the averaged Perron formula, majorants, large sieves, mean squares","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"2bcb41cff80d08199fc24e919fa4bfc26d43ee97a04c3b824f1d69f3e12d8772","roadmap":"ExplicitZetaBounds","to_sha":"296190d733c671064f8c8d43af27e0cb62562f2f"}-->
# Status: ExplicitZetaBounds

This file documents the status of the ExplicitZetaBounds roadmap up until `296190d` (2026-12-02T20:09:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The explicit Gamma theory (Layers 1–2) is largely in place. So is Layer 0's language of explicit errors and bounded-height Riemann hypotheses, although most of the numerical records are still unstated. Layers 3–6 have only isolated pieces. The headline results, zero-free regions, zero density and `L(1, χ)` (Layers 7–9), have not begun.

### Named results

- **Stieltjes' sector bound for Stirling's series** — on the slit plane the remainder after `n − 1` terms is smaller than the first omitted term times `sec^{2n}(arg z/2)`, and the same holds for all derivatives. It is proved from Olver's periodic-Bernoulli integral for the remainder ([`norm_stirlingSeriesRemainder_lt`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Stirling/Sector.html#TauCeti.norm_stirlingSeriesRemainder_lt)).
- **Alzer's complete monotonicity theorem** — on `(0, ∞)` the alternate Stirling remainders are completely monotone. This gives the enveloping property, the digamma brackets and Alzer's polygamma brackets ([`isCompletelyMonotoneOnIoi_realStirlingSeriesRemainder_odd`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Stirling/Envelope.html#TauCeti.isCompletelyMonotoneOnIoi_realStirlingSeriesRemainder_odd)).
- **The Riemann–Siegel theta bracket** — for `T ≥ e`, `ϑ(T)/π + 1` exceeds `(T/2π) log(T/(2πe))` by between `7/8` and `7/8 + 1/(40T)`. This is the main-term input for the explicit Riemann–von Mangoldt formula ([`riemannSiegelTheta_div_pi_add_one_sub_bounds`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/RiemannZeta/RiemannSiegelTheta/Asymptotics.html#TauCeti.riemannSiegelTheta_div_pi_add_one_sub_bounds)).
- **Kalmynin's lemma** — given his numerical record and no zeros up to height `4`, the coefficients of the expansion of `−ζ′/ζ − 1/(s − 1)` at `1` alternate in sign, and the series converges on `|s − 1| < 3` ([`neg_logDeriv_riemannZeta_laurent`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ExplicitBounds/Convexity/LogDerivLaurent.html#TauCeti.neg_logDeriv_riemannZeta_laurent)).
- **The explicit truncated Perron formula** — Cully-Hugill and Johnston's free-cut-off form, stated as an `O*` identity that stays finite at integer `x`, with Ramaré's form beside it ([`bigOStar_sum_truncatedPerron_LSeries_cutoff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticDirichletSeries/Perron/Explicit.html#TauCeti.bigOStar_sum_truncatedPerron_LSeries_cutoff)).

### Notable definitions and infrastructure

- [`BigOStar`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/BigOStar.html#TauCeti.BigOStar), the predicate `‖a − b‖ ≤ e` written `a = b + O*(e)`, with the calculus of errors under sums, scaling and integrals. Every later theorem states its error this way.
- [`RiemannHypothesisUpTo`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ExplicitBounds/VerifiedZeros/Basic.html#TauCeti.RiemannHypothesisUpTo) and [`DirichletGRHUpTo`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ExplicitBounds/VerifiedZeros/Basic.html#TauCeti.DirichletGRHUpTo), linked to certified zeros and to imprimitive characters. Platt's verification is the record [`PlattRecord`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ExplicitBounds/VerifiedZeros/Platt.html#TauCeti.PlattRecord), so verified computations can enter theorems as explicit hypotheses. One consequence already proved is that [no `L(s, χ)` of conductor up to `400 000` vanishes on `(0, 1)`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ExplicitBounds/VerifiedZeros/Platt.html#TauCeti.LFunction_ne_zero_of_platt).
- [`riemannSiegelTheta`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/RiemannZeta/RiemannSiegelTheta/Basic.html#TauCeti.riemannSiegelTheta), defined as an integral of digamma and identified with the continuous argument of `Γ(1/4 + iT/2)`. Through it, [Hardy's function is `e^{iϑ(t)} ζ(1/2 + it)`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/RiemannZeta/RiemannSiegelTheta/HardyZ.html#TauCeti.ofReal_hardyZ_eq_exp_riemannSiegelTheta_mul).

### Roadmap coverage

**Layer 0** is done apart from records. The explicit-error calculus, bounded-height RH and GRH, Platt's corollaries, the theta function, admissible cosine polynomials, Euler–Maclaurin and the continuation of `ζ` are all proved. Of the records in 0.4b, only Platt's two and Kalmynin's are stated.

**Layer 1** is done through 1.3: Stirling's series, the enveloping property and the polygamma brackets. Ramanujan's sixth-root estimate, Diamond–Straub and Mortici remain.

**Layer 2** has Stieltjes' bound (2.1), Brent's bound (2.3), the real-part digamma estimate (2.7), and the theta identification with its `7/8` bracket (2.9). Still missing are Lindelöf's bound, Binet's formulas, `|Γ|` on vertical lines, Nemes' bound, Rademacher's gamma quotients, and the relation `N(T) = ϑ(T)/π + 1 + S(T)`.

**Layers 3–6** are partial:
- **Layer 3** has the linear bound 3.2a and parts of 3.4: Kalmynin's lemma, monotonicity of `ζ` on `(1, ∞)` and `ζ(σ) < 1 + 1/(σ − 1)`.
- **Layer 4** has the first-derivative test and Hardy's function through `ϑ`.
- **Layer 5** has only the reading of the argument record as a count bound below its height.
- **Layer 6** has both forms of 6.1 and the elementary half of Landau's iterated identity.

**Layers 7, 8 and 9** are untouched.

## The frontier

- **`|Γ|` on vertical lines (2.5)** — the two-sided bound `√(2π)|s|^{σ−1/2}e^{−π|t|/2}` times explicit factors. Stieltjes' bound is ready. The positivity of `Re ξ` from Binet's formula (2.4) is the missing input, and 2.5 in turn feeds Backlund (3.3) and Rademacher (2.8, 3.2).
- **The remaining records of 0.4b** — Hiary, Patel, Yang, Brent–Platt–Trudgian, Leong, the `L(1, χ)` tables and the others are statements only. Writing them down unblocks the hypotheses of Layers 4–9.
- **The explicit Phragmén–Lindelöf principle (3.1)** — Fiori's interpolation with product factors. It is the gate to every pointwise bound for `ζ` in the strip.
- **The zero-count predicate and `N(T) = ϑ(T)/π + 1 + S(T)`** — 2.9's second item and 5.2a. These need the argument principle on rectangles from `ZerosOfLFunctions`.
- **The approximation of `ζ` at a half-integer (4.5c)** — the first-derivative test and the paired reciprocal-power bound are in place. The partial-fraction expansions of `π/sin πz` and the final assembly remain.
