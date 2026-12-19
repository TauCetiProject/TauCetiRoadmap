<!--tauceti-status:v1 {"roadmap":"ApproximationSpaces","to_sha":"8e79718bb615237855c8662226bfb51ab981f149","ts":"2026-12-14T18:33:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Part A","remaining":"ℓ_q instances of AS-A01; AS-A05–AS-A17: approximation quasi-norms and spaces, Jackson/Bernstein, blocks, n-term, Besov spaces of schemes","state":"partial"},{"id":"Part B","remaining":"AS-B01–AS-B10: quasi-normed couples, K-method, Holmstedt, reiteration, E-functional, representation theorems, moduli","state":"untouched"}],"readme_sha":"465f1168d0d6e5cb2a0783fab8c8db3ff6b6b941de7500530f8df547d06eaf6a","roadmap":"ApproximationSpaces","to_sha":"8e79718bb615237855c8662226bfb51ab981f149"}-->
# Status: ApproximationSpaces

This file documents the status of the ApproximationSpaces roadmap up until `8e79718` (2026-12-14T18:33:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The foundations of Part A are in place. These are quasi-normed groups with the Aoki–Rolewicz theorem, the discrete Hardy inequalities, approximation schemes, and now the error of best approximation, so AS-A01 to AS-A04 are done apart from the `ℓ_q` instances. Nothing has been built on `E_n` yet: there are no approximation quasi-norms, approximation spaces, Jackson–Bernstein theory or Besov spaces of a scheme. Part B, the real interpolation of quasi-normed couples, is untouched.

### Named results

- **The Aoki–Rolewicz theorem**: every quasi-norm with quasi-triangle constant `K` is equivalent to a `ρ`-norm `N'`, with `ρ = (1 + log₂ K)⁻¹` and `N' ≤ N ≤ 4K² N'`. This is what lets later arguments sum infinitely many terms in a quasi-normed group ([`exists_isRhoNorm_aokiRolewiczExponent_le_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/QuasiENorm/AokiRolewicz.html#TauCeti.QuasiENorm.exists_isRhoNorm_aokiRolewiczExponent_le_le)).
- **The discrete Hardy inequalities with geometric weights**: for `s, ρ > 0` and every exponent `q`, the weighted `ρ`-sums of the tails and of the partial sums of a sequence are controlled in `ℓ_q` by the weighted sequence itself. This is the estimate behind the dyadic quasi-norms and the block decompositions ([tails](https://taucetiproject.org/docs/TauCeti/Analysis/MeanInequalities/DiscreteHardy.html#TauCeti.exists_eLpNorm_two_rpow_mul_rpow_tsum_le), [partial sums](https://taucetiproject.org/docs/TauCeti/Analysis/MeanInequalities/DiscreteHardy.html#TauCeti.exists_eLpNorm_two_rpow_neg_mul_rpow_sum_range_le)).
- **Boundedness of the two-sided geometric maximal function**: `b ↦ (sup_j 2^{-c|k−j|} b_j)_k` is bounded on `ℓ_q` for every `c > 0` and every `q`, and both Hardy inequalities are derived from it ([`exists_eLpNorm_iSup_two_rpow_neg_mul_abs_sub_mul_le`](https://taucetiproject.org/docs/TauCeti/Analysis/MeanInequalities/DiscreteHardy.html#TauCeti.exists_eLpNorm_iSup_two_rpow_neg_mul_abs_sub_mul_le)).
- **The `ρ`-triangle inequality of `Lᵖ`**: the `Lᵖ` quasi-norm is a `min(1, p)`-norm, so its quasi-triangle constant is at most Mathlib's `LpAddConst p` ([`isRhoNorm_lpQuasiENorm`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/QuasiENorm/Lp.html#TauCeti.isRhoNorm_lpQuasiENorm)).
- **The density criterion for best approximation**: `E_n(f) → 0` exactly when `f` lies in the closure of the union of the levels. In general this is stated as approximability in the quasi-norm, and for a seminormed space as topological closure ([`tendsto_approxError_atTop_zero_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/ApproximationScheme/ApproxError.html#TauCeti.ApproximationScheme.tendsto_approxError_atTop_zero_iff), [`tendsto_approxError_atTop_zero_iff_mem_closure`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/ApproximationScheme/ApproxError.html#TauCeti.ApproximationScheme.tendsto_approxError_atTop_zero_iff_mem_closure)).

### Notable definitions and infrastructure

- **Quasi-norms as data**: an `ℝ≥0∞`-valued homogeneous function with a quasi-triangle inequality and a least admissible constant `K`, with instances for normed spaces and every `Lᵖ`. Because a quasi-norm is data rather than a class, one group can carry both quasi-norms of a Part B couple ([`QuasiENorm`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/QuasiENorm/Basic.html#TauCeti.QuasiENorm)).
- **Approximation schemes with their complexity**: nested levels of elements of finite quasi-norm, together with the first level containing an element. This complexity is subadditive and vanishes only at zero, which is the input the E-functional of AS-B05 needs ([`ApproximationScheme`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/ApproximationScheme/Basic.html#TauCeti.ApproximationScheme)).
- **The error of best approximation** `E_n(f) = inf_{a ∈ A_n} N(f − a)`. Its quasi-triangle inequality `E_{m+n}(f + g) ≤ K (E_m(f) + E_n(g))`, the constant-free `ρ`-norm version and the perturbation bound `E_n(f) ≤ K (E_n(g) + N(f − g))` are what the approximation quasi-norms of AS-A05 will be built from ([`approxError`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/ApproximationScheme/ApproxError.html#TauCeti.ApproximationScheme.approxError)).

### Roadmap coverage

**Part A is partial.**
- Milestone A1 is done except for the sequence spaces. AS-A01 covers normed spaces and `Lᵖ` but has no `ℓ_q` or `ℓ_q(X)` instance in the tree, and AS-A02 is done for the full range of `q`.
- In Milestone A2, AS-A03 and AS-A04 are done. AS-A05 to AS-A08 are untouched: the approximation quasi-norms, the approximation space, embeddings and functoriality.
- Milestones A3 and A4 (AS-A09 to AS-A17) are untouched: Jackson and Bernstein inequalities, lifting, block decompositions, `n`-term approximation, and schemes of functions with their Besov spaces.

**Part B is untouched** (AS-B01 to AS-B10). Tau Ceti's Banach-couple K-method under `CompatibleCouple` exists, but there is nothing for quasi-normed couples.

## The frontier

- **Approximation quasi-norms (AS-A05)**: define Pietsch's quasi-norm and the dyadic one, and prove that they are equivalent for `s ≥ 0`. Both prerequisites, the Hardy inequalities and `E_n`, are now in place.
- **Sequence-space instances (AS-A01)**: `ℓ_q` and `ℓ_q(X)` as quasi-normed groups for every `0 < q ≤ ∞`. No such instance appears in the tree.
- **The approximation space and its embeddings (AS-A06 to AS-A08)**: the space `A^s_q` as a complete quasi-normed subgroup, its embeddings, and functoriality. These wait on AS-A05.
- **Block decompositions in `ρ`-normed groups (AS-A12)**: the `ρ`-triangle inequalities for `N` and for `E_n` and the Hardy inequalities are ready. This waits on AS-A05.
- **Quasi-normed couples and the K-method (AS-B01)**: from this roadmap it needs only AS-A01. Agreement with the Banach-couple K-method needs Tau Ceti's `CompatibleCouple` API, which the README says is newer than this roadmap repository's Tau Ceti pin.
