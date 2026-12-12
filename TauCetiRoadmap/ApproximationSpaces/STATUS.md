<!--tauceti-status:v1 {"roadmap":"ApproximationSpaces","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Part A","remaining":"ℓ_q instances of AS-A01; AS-A04–AS-A17: best-approximation error, approximation spaces, Jackson/Bernstein, blocks, n-term, Besov spaces of schemes","state":"partial"},{"id":"Part B","remaining":"AS-B01–AS-B10: quasi-normed couples, K-method, Holmstedt, reiteration, E-functional, representation theorems, moduli","state":"untouched"}],"readme_sha":"465f1168d0d6e5cb2a0783fab8c8db3ff6b6b941de7500530f8df547d06eaf6a","roadmap":"ApproximationSpaces","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: ApproximationSpaces

This file documents the status of the ApproximationSpaces roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Milestone A1 is essentially complete: quasi-normed groups with the Aoki–Rolewicz theorem, and the discrete Hardy inequalities. Approximation schemes and their complexity also exist. Nothing that measures approximation has started: no error of best approximation, no approximation space and no Besov space. Part B, the real interpolation of quasi-normed couples, is untouched.

### Named results

- **The Aoki–Rolewicz theorem**: every quasi-norm with quasi-triangle constant `K` is equivalent to a `ρ`-norm `N'`, with `ρ = (1 + log₂ K)⁻¹` and `N' ≤ N ≤ 4K² N'`. This is what lets later arguments sum infinitely many terms in a quasi-normed group ([`exists_isRhoNorm_aokiRolewiczExponent_le_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/QuasiENorm/AokiRolewicz.html#TauCeti.QuasiENorm.exists_isRhoNorm_aokiRolewiczExponent_le_le); for a prescribed `ρ`, [`exists_isRhoNorm_le_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/QuasiENorm/AokiRolewicz.html#TauCeti.QuasiENorm.exists_isRhoNorm_le_le)).
- **The discrete Hardy inequalities with geometric weights**: for `s, ρ > 0` and every exponent `q`, the weighted `ρ`-sums of tails and of partial sums of a sequence are controlled in `ℓ_q` by the weighted sequence itself. This is the estimate behind the dyadic quasi-norms and block decompositions ([tails](https://taucetiproject.org/docs/TauCeti/Analysis/MeanInequalities/DiscreteHardy.html#TauCeti.exists_eLpNorm_two_rpow_mul_rpow_tsum_le), [partial sums](https://taucetiproject.org/docs/TauCeti/Analysis/MeanInequalities/DiscreteHardy.html#TauCeti.exists_eLpNorm_two_rpow_neg_mul_rpow_sum_range_le)).
- **Boundedness of the two-sided geometric maximal function**: `b ↦ (sup_j 2^{-c|k−j|} b_j)_k` is bounded on `ℓ_q` for every `c > 0` and every `q`. Both Hardy inequalities are derived from it ([`exists_eLpNorm_iSup_two_rpow_neg_mul_abs_sub_mul_le`](https://taucetiproject.org/docs/TauCeti/Analysis/MeanInequalities/DiscreteHardy.html#TauCeti.exists_eLpNorm_iSup_two_rpow_neg_mul_abs_sub_mul_le)).
- **The `ρ`-triangle inequality of `Lᵖ`**: the `Lᵖ` quasi-norm is a `min(1, p)`-norm, so its quasi-triangle constant is at most Mathlib's `LpAddConst p` ([`isRhoNorm_lpQuasiENorm`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/QuasiENorm/Lp.html#TauCeti.isRhoNorm_lpQuasiENorm), [`K_lpQuasiENorm_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/QuasiENorm/Lp.html#TauCeti.K_lpQuasiENorm_le)).

### Notable definitions and infrastructure

- **Quasi-norms as data**: an `ℝ≥0∞`-valued homogeneous function with a quasi-triangle inequality. Its [quasi-triangle constant](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/QuasiENorm/Basic.html#TauCeti.QuasiENorm.K) is the least admissible `K`. Instances cover normed spaces and every `Lᵖ`. Because a quasi-norm is data rather than a class, one group can carry the two quasi-norms of a Part B couple ([`QuasiENorm`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/QuasiENorm/Basic.html#TauCeti.QuasiENorm), [`lpQuasiENorm`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/QuasiENorm/Lp.html#TauCeti.lpQuasiENorm)).
- **Approximation schemes with their complexity**: nested levels of finite-quasi-norm elements. The [complexity](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/ApproximationScheme/Basic.html#TauCeti.ApproximationScheme.complexity) of an element, the first level containing it, vanishes only at zero, is subadditive and is invariant under negation and nonzero scalars. That is exactly the input the E-functional of AS-B05 asks for ([`ApproximationScheme`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/ApproximationScheme/Basic.html#TauCeti.ApproximationScheme)).

### Roadmap coverage

**Part A is partial.**
- AS-A01 is done for normed spaces and `Lᵖ`. No `ℓ_q` or `ℓ_q(X)` instance appears among the recorded declarations, although that record is incomplete for the quasi-norm work.
- AS-A02 is done for the full range of `q`.
- AS-A03 is done.
- AS-A04–AS-A17 are untouched: the error of best approximation, the approximation quasi-norms and spaces, Jackson and Bernstein inequalities, lifting, block decompositions, `n`-term approximation, and schemes of functions with their Besov spaces.

**Part B is untouched**, AS-B01–AS-B10.

## The frontier

- **Error of best approximation (AS-A04)**: define `E_n(f)` and prove its basic identities, including the `ρ`-triangle version and the closure characterisation. Everything it needs is in place.
- **Sequence-space instances (AS-A01)**: `ℓ_q` and `ℓ_q(X)` as quasi-normed groups for every `0 < q ≤ ∞`. If these exist, they are not among the recorded declarations.
- **Approximation quasi-norms and spaces (AS-A05–AS-A07)**: Pietsch's and the dyadic quasi-norm, their equivalence for `s ≥ 0`, then the space with its embeddings. The Hardy inequalities supply the key estimate; AS-A04 is the prerequisite.
- **Block decompositions in `ρ`-normed groups (AS-A12)**: the `ρ`-triangle inequality and the Hardy inequalities are ready. This waits on AS-A05.
- **Quasi-normed couples and the K-method (AS-B01)**: this needs only AS-A01 from this roadmap. Agreement with the Banach-couple K-method needs Tau Ceti's `CompatibleCouple` API, which the README says is newer than this roadmap repository's Tau Ceti pin.
