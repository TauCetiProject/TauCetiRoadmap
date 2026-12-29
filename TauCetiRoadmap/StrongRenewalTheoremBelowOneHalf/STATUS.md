<!--tauceti-status:v1 {"roadmap":"StrongRenewalTheoremBelowOneHalf","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the truncated local bound §1.2, exists_measureReal_sum_mem_Icc_max_le; it needs the uniform stable local bound","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"55e2b32941b1c3fa761b75b0b7437e75e8cef3839a5994ee4f4ad4c0519cc21b","roadmap":"StrongRenewalTheoremBelowOneHalf","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: StrongRenewalTheoremBelowOneHalf

This file documents the status of the StrongRenewalTheoremBelowOneHalf roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the first milestone has landed: the Fuk–Nagaev inequality for nonnegative gaps (§1.1), together with its corollary for regularly varying tails. The truncated local bound (§1.2) and everything from Layer 2 on (the reformulation, the big- and no-big-jump bounds, the Caravenna–Doney criterion, the explicit conditions and the counterexamples) have not begun. None of the roadmap's own definitions is in the tree yet.

### Named results

- **The Fuk–Nagaev inequality for nonnegative summands.** For independent nonnegative variables, `0 ≤ t ≤ 1` and `M` the sum of the truncated moments `E[X^t; X ≤ y]`, the probability that the sum reaches `x` while every summand is at most `y` is at most `e^{x/y} (M/(x y^{t-1}))^{x/y}`. This is the README's §1.1, proved here without assuming identical distribution: [`measureReal_sum_ge_le_fukNagaev`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/FukNagaev.html#ProbabilityTheory.iIndepFun.measureReal_sum_ge_le_fukNagaev), with the i.i.d. form [`measureReal_sum_range_ge_le_fukNagaev`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/FukNagaev.html#ProbabilityTheory.iIndepFun.measureReal_sum_range_ge_le_fukNagaev).
- **The Fuk–Nagaev inequality for a regularly varying tail.** If `F̄` is regularly varying with index `-α`, `α < 1`, then for each `γ` there is `K` such that `P(Sₙ ≥ x, every gap ≤ γx) ≤ e^{1/γ} (K n F̄(x))^{1/γ}` for all `n` and `x > 0`. This is the corollary the truncated local bound of §1.2 consumes: [`exists_measureReal_sum_range_ge_le_tailFn`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/FukNagaev.html#ProbabilityTheory.iIndepFun.exists_measureReal_sum_range_ge_le_tailFn).

### Notable definitions and infrastructure

- **Truncated moments of regularly varying tails.** If `F̄` is regularly varying with index `-α` and `t > α`, then `∫_{u ≤ y} u^t dF ≤ K y^t F̄(y)` for all `y > 0`. It is derived from a general [layer-cake bound](https://taucetiproject.org/docs/TauCeti/Analysis/CompletelyMonotone/Laplace/TailFunction.html#TauCeti.setIntegral_rpow_le_mul_integral_tailFn) and Karamata's theorem: [`exists_setIntegral_rpow_le_mul_tailFn`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/RegularVariation/TailFunction.html#TauCeti.exists_setIntegral_rpow_le_mul_tailFn).
- **Suppliers already in the tree.** [Potter's bounds](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/RegularVariation/Potter.html#TauCeti.IsRegularlyVarying.potter_bound), [Karamata's theorem](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/RegularVariation/Karamata.html#TauCeti.IsRegularlyVarying.integral) and [the stable limit of the sums with a quantile norming](https://taucetiproject.org/docs/TauCeti/Probability/Renewal/StableLimit.html#TauCeti.Probability.exists_norming_tendstoInDistribution) are all present. These are the prerequisites the README names for the normings (N2)–(N4) and for several later sections.

### Roadmap coverage

Layer 1 is partial. §1.1 and its corollary are done, but the truncated local bound §1.2 (`exists_measureReal_sum_mem_Icc_max_le`) is not in the tree. Layers 2–6 are untouched. A search of the tree index found nothing that realises the middle range or the reformulation (§§2.1–2.2), the big- and no-big-jump bounds (§§3.1–3.2), necessity, sufficiency or the criterion (§§4.1–4.3), the smoothed criterion, the window conditions or the class at one half (§§5.1–5.3), or the counterexamples (§§6.1–6.3). It also found none of the definitions `IsRenewalWindow`, `HasStrongRenewal`, `smallIndexSum`, `IsAsymptoticallyNegligible`, `bigJumpIntegral` or `smoothedBigJumpIntegral`.

## The frontier

- **The roadmap's definitions.** `IsRenewalWindow`, `HasStrongRenewal`, `IsAsymptoticallyNegligible`, `smallIndexSum`, `bigJumpIntegral` and `smoothedBigJumpIntegral` all still need to be written down. Every statement from Layer 2 on is phrased in them, and the README fixes their exact form in its Conventions.
- **The smoothed criterion (§5.1).** Comparing `Ĩ₁⁺` with `I₁⁺` needs only Fubini and Potter's bounds, and Potter's bounds are already present. Once the definitions exist, this is the most self-contained target.
- **Atoms close to the tail (§6.1).** This is the construction of a law with `A F̄ → 1` and atoms of mass `≥ εₙ/A(xₙ)`. It uses only regular variation and Potter's bounds, so it can proceed independently of the criterion.
- **The truncated local bound (§1.2).** It combines the new Fuk–Nagaev corollary with the uniform local bound `C/aₙ` (StableLocalLimitTheorems §4.1) and the untruncated bound (RenewalTheoryInInfiniteMean §3.1). A search of the tree index under the names the README gives for those two suppliers found neither, so they appear to be the blocker.
- **The big-jump bound (§3.1).** It needs the same uniform local bound, plus the sums over normings (N4), which follow from Potter's bounds.
