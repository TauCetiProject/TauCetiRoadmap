<!--tauceti-status:v1 {"roadmap":"ExplicitZetaBounds","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008","ts":"2026-12-07T14:32:33Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the records of 0.4b other than Platt's two and Kalmynin's: Hiary, Patel, Yang, BMOR, Hiary-Leong-Yang, Leong, Brent-Platt-Trudgian, the L(1, chi) tables, ZetaLogDeriv","state":"partial"},{"id":"Layer 1","remaining":"Ramanujan's sixth-root estimate (1.4), Diamond-Straub comparisons (1.5), Mortici's digamma-logarithm estimate (1.6)","state":"partial"},{"id":"Layer 2","remaining":"Lindelof's bound, Binet's formulas, the modulus of Gamma on vertical lines, Nemes' bound, Gamma quotients, and N(T) = theta/pi + 1 + S(T)","state":"partial"},{"id":"Layer 3","remaining":"explicit Phragmen-Lindelof (3.1), Rademacher (3.2), Backlund's strip bounds (3.3), the rest of 3.4, Poisson-Jensen (3.5)","state":"partial"},{"id":"Layer 4","remaining":"the limit b -\u003e infinity in the half-integer approximation, Kusmin-Landau, van der Corput tests, Riemann-Siegel with Gabcke's remainder, all line bounds","state":"partial"},{"id":"Layer 5","remaining":"the two-disc form of Backlund's lemma, the explicit Riemann-von Mangoldt formula, the zero-count predicate, Dirichlet zero counts, sums over zeros","state":"partial"},{"id":"Layer 6","remaining":"assembling Landau's iterated Perron identity from its kernel, the averaged Perron formula, majorants, large sieves, mean squares","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"2bcb41cff80d08199fc24e919fa4bfc26d43ee97a04c3b824f1d69f3e12d8772","roadmap":"ExplicitZetaBounds","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008"}-->
# Status: ExplicitZetaBounds

This file documents the status of the ExplicitZetaBounds roadmap up until `f98bd9c` (2026-12-07T14:32:33Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The explicit Gamma theory (Layers 1–2) is largely in place. So is Layer 0's language of explicit errors and bounded-height Riemann hypotheses, although most of the numerical records have not been stated yet. Layers 3–6 are partial. The approximation of `ζ` at a half-integer and Landau's iterated Perron identity each lack only their last step, and Backlund's argument lemma has started the work on zero counting. The headline results have not begun: zero-free regions, zero density and `L(1, χ)` (Layers 7–9).

### Named results

- **Stieltjes' sector bound for Stirling's series**: on the slit plane, the remainder after `n − 1` terms is smaller than the first omitted term times `sec^{2n}(arg z/2)`, and the same holds for all derivatives ([`norm_stirlingSeriesRemainder_lt`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Stirling/Sector.html#TauCeti.norm_stirlingSeriesRemainder_lt)).
- **Alzer's complete monotonicity theorem**: on `(0, ∞)`, every second Stirling remainder is completely monotone. This gives the enveloping property and the polygamma brackets ([`isCompletelyMonotoneOnIoi_realStirlingSeriesRemainder_odd`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Stirling/Envelope.html#TauCeti.isCompletelyMonotoneOnIoi_realStirlingSeriesRemainder_odd)).
- **The Riemann–Siegel theta bracket**: for `T ≥ e`, `ϑ(T)/π + 1` exceeds `(T/2π) log(T/(2πe))` by between `7/8` and `7/8 + 1/(40T)`. This is the main term of the explicit zero count ([`riemannSiegelTheta_div_pi_add_one_sub_bounds`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/RiemannZeta/RiemannSiegelTheta/Asymptotics.html#TauCeti.riemannSiegelTheta_div_pi_add_one_sub_bounds)).
- **Backlund's argument lemma**: along a horizontal segment, the continuous argument of a holomorphic function varies by at most `π` times one plus a ratio of logarithms controlled by its maximum on a disc ([`abs_sub_continuousArgument_le_backlund`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/BacklundArgument.html#TauCeti.abs_sub_continuousArgument_le_backlund)).
- **The explicit truncated Perron formula**: Cully-Hugill and Johnston's form with a free cut-off, stated as an `O*` identity that stays finite at integer `x`. Ramaré's form is proved alongside it ([`bigOStar_sum_truncatedPerron_LSeries_cutoff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticDirichletSeries/Perron/Explicit.html#TauCeti.bigOStar_sum_truncatedPerron_LSeries_cutoff)).

### Notable definitions and infrastructure

- [`BigOStar`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/BigOStar.html#TauCeti.BigOStar) is the predicate `a = b + O*(e)`, meaning `‖a − b‖ ≤ e`. It comes with rules for combining errors under sums, scaling and integrals, and every later theorem states its error this way.
- [`RiemannHypothesisUpTo`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ExplicitBounds/VerifiedZeros/Basic.html#TauCeti.RiemannHypothesisUpTo) and [`PlattRecord`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ExplicitBounds/VerifiedZeros/Platt.html#TauCeti.PlattRecord) let verified computations enter theorems as explicit hypotheses.
- The paired partial-fraction expansions of [`π/sin πz`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/PartialFraction.html#TauCeti.pi_div_sin_eq_one_div_add_tsum) and [`π²/sin² πz`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/PartialFraction.html#TauCeti.pi_sq_div_sin_sq_eq_tsum) converge locally uniformly off `ℤ`. They sum the boundary terms in the half-integer approximation, and the same partial-fraction technique is needed again in Layer 7.

### Roadmap coverage

**Layer 0** is done apart from the numerical records: of those in 0.4b, only Platt's two and Kalmynin's are stated. **Layer 1** is done through 1.3, but Ramanujan, Diamond–Straub and Mortici remain. **Layer 2** has 2.1, 2.3, 2.7 and the theta bracket of 2.9, but not Lindelöf, Binet, `|Γ|` on vertical lines, Nemes or the Gamma quotients.

Layers 3–6 are partial:
- **Layer 3** has the linear bound 3.2a and parts of 3.4, including Kalmynin's lemma.
- **Layer 4** has the first-derivative test, Hardy's function through `ϑ`, the partial fractions of 4.5c, and the [half-integer approximation between two half-integers](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/RiemannZeta/DirichletCutoff.html#TauCeti.norm_dirichletSum_sub_cutoffIntegral_le). It does not yet have the limit to `ζ(s)` itself.
- **Layer 5** has Backlund's lemma 5.1 and the argument record read as a bound on the zero count.
- **Layer 6** has both forms of 6.1. Of 6.1a it has the elementary half and the [kernel's contour integral](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticDirichletSeries/Riesz/Inversion.html#TauCeti.inv_mul_integral_iteratedPerronKernel), but not the full identity.

**Layers 7, 8 and 9** are untouched.

## The frontier

- **The approximation of `ζ` at a half-integer (4.5c)**: the bound between half-integers `a < b` is proved. What remains is to let `b → ∞` using 0.5b at `b`. Whether the cotangent expansion in `ζ(2n)` exists is not established here.
- **Landau's iterated Perron identity (6.1a)**: the kernel evaluation and the elementary half are proved. What remains is to integrate the Dirichlet series term by term against the kernel and to apply Cauchy's formula for repeated integration.
- **The modulus of `Γ` on vertical lines (2.5)**: this is blocked on Binet's formula and the sign of `Re ξ` (2.4). Once proved, it feeds Backlund's strip bounds (3.3) and Rademacher's bounds (2.8, 3.2).
- **The explicit Riemann–von Mangoldt formula (5.2)**: this needs the two-disc form of Backlund's lemma with a convexity bound, the zero-count predicate (5.2a), and `N(T) = ϑ(T)/π + 1 + S(T)` from the argument principle on rectangles.
- **The explicit Phragmén–Lindelöf principle (3.1)**: this is the gate to every pointwise bound for `ζ` in the strip, and nothing of it has landed.
