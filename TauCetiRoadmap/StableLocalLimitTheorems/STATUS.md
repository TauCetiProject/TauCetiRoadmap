<!--tauceti-status:v1 {"roadmap":"StableLocalLimitTheorems","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2 identifying the limit with stableMeasure, 1.3 the regularly varying norming, 1.5 the bound |φ(t/aₙ)|ⁿ ≤ exp(−c|t|^(α/2))","state":"partial"},{"id":"Layer 2","remaining":"Gnedenko's lattice theorem localLimit_stable_lattice; needs 1.2, 1.3, 1.5","state":"untouched"},{"id":"Layer 3","remaining":"Stone's nonlattice theorem localLimit_stable_nonlattice; needs 1.2, 1.3, 1.5","state":"untouched"},{"id":"Layer 4","remaining":"the uniform bound (4.1) and the first-passage estimate localLimit_firstHit (4.2)","state":"untouched"}],"readme_sha":"ac64c42632a51db34a963c50318dbcd16640128bbd84f74aa6fd2046d655ad0f","roadmap":"StableLocalLimitTheorems","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: StableLocalLimitTheorems

This file documents the status of the StableLocalLimitTheorems roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the five items of Layer 1 are done: integer laws of maximal span `d` (1.1) and Potter's bounds (1.4). The link from the domain-of-attraction hypothesis to a stable limit (1.2), the norming sequence (1.3) and the characteristic-function bound (1.5) remain. None of the three local limit theorems, nor the uniform bound or the first-passage estimate, has begun.

### Named results

- **Potter's bounds** — a measurable function regularly varying with index `ρ` satisfies `U(y)/U(x) ≤ C max((y/x)^(ρ+ε), (y/x)^(ρ−ε))` for all large `x, y`, with any prescribed `C > 1` ([`IsRegularlyVarying.potter_bound`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/RegularVariation/Potter.html#TauCeti.IsRegularlyVarying.potter_bound)). The consequence that `U` eventually lies between `x^(ρ−ε)` and `x^(ρ+ε)` is also proved ([`eventually_rpow_le_and_le_rpow`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/RegularVariation/Potter.html#TauCeti.IsRegularlyVarying.eventually_rpow_le_and_le_rpow)).
- **Reduction to span one** — a law of maximal span `d` on `c + dℤ` is sent by `k ↦ (k − c)/d` to a law of maximal span one, which is the first step of Gnedenko's lattice theorem in a stable domain ([`HasMaximalSpan.hasMaximalSpanOne_map_sub_ediv`](https://taucetiproject.org/docs/TauCeti/Probability/LocalLimit/MaximalSpan/One.html#MeasureTheory.Measure.HasMaximalSpan.hasMaximalSpanOne_map_sub_ediv)).
- **The span is the gcd of differences** — a measure on `ℤ` has maximal span `d` on `c + dℤ` exactly when its atoms lie in `c + dℤ` and their differences generate `dℤ` ([`hasMaximalSpan_iff_closure_sub_eq_zmultiples`](https://taucetiproject.org/docs/TauCeti/Probability/LocalLimit/MaximalSpan/Basic.html#MeasureTheory.Measure.hasMaximalSpan_iff_closure_sub_eq_zmultiples)). The span is [unique](https://taucetiproject.org/docs/TauCeti/Probability/LocalLimit/MaximalSpan/Basic.html#MeasureTheory.Measure.HasMaximalSpan.unique), and the coset is unique modulo `d`.

### Notable definitions and infrastructure

- **Maximal span `d`** ([`HasMaximalSpan`](https://taucetiproject.org/docs/TauCeti/Probability/LocalLimit/MaximalSpan/Basic.html#MeasureTheory.Measure.HasMaximalSpan)) is the lattice hypothesis of Gnedenko's theorem and of the first-passage estimate. Bernoulli laws are computed exactly, and point masses are shown to have no span, as the README's negative control requires.

### Roadmap coverage

Layer 1 is partial. Items 1.1 and 1.4 are done. Items 1.2, 1.3 and 1.5 are not: the tree index holds no `exists_eq_stableMeasure`, `exists_isSlowlyVarying_norming` or `exists_norm_charFun_pow_le_exp`, nor any equivalent. Layers 2, 3 and 4 are untouched. The index has no `localLimit_stable_lattice`, `localLimit_stable_nonlattice`, `exists_mul_measureReal_Icc_le` or `localLimit_firstHit`. The finite-variance lattice theorems of LocalLimitTheorems are present, and they are the Gaussian case of 2.1.

## The frontier

- **The limit is a concrete stable law (1.2).** The classification suppliers are in place: [`IsInDomainOfAttraction.isStableLaw`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/DomainOfAttraction.html#TauCeti.IsInDomainOfAttraction.isStableLaw) and `IsStableLawWithIndex`. What remains is to rewrite (DA) on the sample space and to identify `ν` with `stableMeasure α β s m` of positive scale. The route reads the index and parameters from InfinitelyDivisibleLawsAndTriangularArrays 7.2's `IsStableLaw.exists_index`. The index contains no declaration by that name, which may block this item.
- **Every norming is regularly varying (1.3).** The statements `aₙ → ∞` and `aₙ = n^(1/α) L(n)` with `L` measurable and slowly varying are still to prove. They need 1.2, and the symmetrisation and convergence-of-types argument of the route.
- **The bound `|φ(t/aₙ)|ⁿ ≤ exp(−c|t|^(α/2))` (1.5).** Potter's bounds, the input from this roadmap, are now available. The route also needs the truncated second moment `truncSecondMoment` of InfinitelyDivisibleLawsAndTriangularArrays 6.3 and its regular variation (7.4). The index has neither a `truncSecondMoment` nor a `truncVar`, so that supplier is a real prerequisite.
- **Gnedenko's lattice theorem in a stable domain (2.1).** The reduction to span one is ready. The remaining argument splits the inversion integral into four pieces and waits on 1.2, 1.3 and 1.5.
- **Stone's nonlattice theorem (3.1).** It waits on the same three Layer 1 items and on the Pólya smoothing kernel of MathematicalStatisticsHigherOrderAndResampling. It is independent of Layer 2.
