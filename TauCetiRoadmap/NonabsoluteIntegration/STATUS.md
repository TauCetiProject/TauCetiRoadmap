<!--tauceti-status:v1 {"roadmap":"NonabsoluteIntegration","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Hake's theorem at the right endpoint and the two-sided improper-integral form","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"sums and closures in §3.1; Denjoy–Lusin, ACG* = VBG* + (N), uniqueness, and the descriptive characterization","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"565c8df6e1849b55d17dc7ae813f3d2ea3cebf58ff8d6879a4259940a8504c7b","roadmap":"NonabsoluteIntegration","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: NonabsoluteIntegration

This file documents the status of the NonabsoluteIntegration roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the basic theory of the indefinite integral, is done except for Hake's theorem at the right endpoint and the two-sided improper form that follows from it. Layer 3 has its four restricted variation classes and their first comparisons, but no theorem on differentiability, property (N) or the descriptive characterization. The comparison with Lebesgue integration (Layer 2), the Perron integral (Layer 4) and multipliers (Layer 5) have not begun.

### Named results

- **The Saks–Henstock lemma** — for a primitive `F` of `f` on `[a, b]`, every ε > 0 has a gauge for which the absolute discrepancies `|f(tⱼ)(dⱼ − cⱼ) − (F(dⱼ) − F(cⱼ))|` over any subordinate Henstock prepartition sum to at most ε ([`sum_abs_sub_le_of_hasHenstockIntervalIntegral`](https://taucetiproject.org/docs/TauCeti/Analysis/BoxIntegral/Oriented/SaksHenstock.html#TauCeti.BoxIntegral.sum_abs_sub_le_of_hasHenstockIntervalIntegral)).
- **Hake's theorem at the left endpoint** — `f` integrates to `y` on `[a, b]` exactly when its integrals over `[c, b]` tend to `y` as `c → a⁺`, so the integral contains its own improper extensions at that end ([`hasHenstockIntervalIntegral_iff_tendsto_left`](https://taucetiproject.org/docs/TauCeti/Analysis/BoxIntegral/Oriented/Hake.html#TauCeti.BoxIntegral.hasHenstockIntervalIntegral_iff_tendsto_left)).
- **Differentiability of the primitive** — the primitive is continuous on `[a, b]` and has derivative `f x` at every interior point where `f` is continuous ([`hasDerivAt_henstockPrimitive_of_continuousAt`](https://taucetiproject.org/docs/TauCeti/Analysis/BoxIntegral/Oriented/Primitive.html#TauCeti.BoxIntegral.hasDerivAt_henstockPrimitive_of_continuousAt), with continuity in [`continuousOn_henstockPrimitive`](https://taucetiproject.org/docs/TauCeti/Analysis/BoxIntegral/Oriented/Primitive.html#TauCeti.BoxIntegral.continuousOn_henstockPrimitive)).
- **Monotonicity of the integral** — if `f ≤ g` almost everywhere on `[a, b]`, then their integrals satisfy the same inequality ([`HasHenstockIntervalIntegral.le_of_ae_le`](https://taucetiproject.org/docs/TauCeti/Analysis/BoxIntegral/Oriented/Basic.html#TauCeti.BoxIntegral.HasHenstockIntervalIntegral.le_of_ae_le)).
- **AC* on intervals** — on a closed interval, AC* coincides with Mathlib's absolute continuity ([`absContStarOn_Icc_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/BoxIntegral/Descriptive/RestrictedVariation.html#TauCeti.absContStarOn_Icc_iff)). On an arbitrary subset of `[a, b]`, a continuous AC* function has finite restricted variation ([`AbsContStarOn.eVariationStarOn_ne_top`](https://taucetiproject.org/docs/TauCeti/Analysis/BoxIntegral/Descriptive/RestrictedVariation.html#TauCeti.AbsContStarOn.eVariationStarOn_ne_top)).

### Notable definitions and infrastructure

- **Restricted variation** ([`eVariationStarOn`](https://taucetiproject.org/docs/TauCeti/Analysis/BoxIntegral/Descriptive/RestrictedVariation.html#TauCeti.eVariationStarOn)) — an `ℝ≥0∞`-valued supremum of oscillation sums over interval families with endpoints in a set. It defines VB*, and through countable covers [VBG*](https://taucetiproject.org/docs/TauCeti/Analysis/BoxIntegral/Descriptive/RestrictedVariation.html#TauCeti.IsVBGStarOn), the class the Denjoy–Lusin theorem is about.
- **AC* and ACG*** ([`AbsContStarOn`](https://taucetiproject.org/docs/TauCeti/Analysis/BoxIntegral/Descriptive/RestrictedVariation.html#TauCeti.AbsContStarOn), [`IsACGStarOn`](https://taucetiproject.org/docs/TauCeti/Analysis/BoxIntegral/Descriptive/RestrictedVariation.html#TauCeti.IsACGStarOn)) — absolute continuity measured by oscillations on whole intervals rather than by values on the set alone. A spike counterexample ([`not_absContStarOn_spikes`](https://taucetiproject.org/docs/TauCeti/Analysis/BoxIntegral/Descriptive/RestrictedVariation.html#TauCeti.not_absContStarOn_spikes)) confirms that distinction. ACG* is the class that the descriptive characterization identifies with the primitives.
- **Gauge patching** ([`exists_gauge_norm_sum_le_of_tsum_le`](https://taucetiproject.org/docs/TauCeti/Analysis/BoxIntegral/HenstockPartition.html#TauCeti.BoxIntegral.exists_gauge_norm_sum_le_of_tsum_le)) — this combines local gauge estimates on countably many boxes into one global estimate. It drives the left-endpoint Hake theorem and should serve the right-endpoint one equally.

### Roadmap coverage

Layer 1 is partial. The Saks–Henstock lemma, continuity and differentiability of the primitive, monotonicity, and Hake's theorem at the left endpoint are proved. Hake's theorem at the right endpoint and the two-sided improper-integral corollary are not. Layer 3 is partial and confined to §3.1: the four classes are defined, each passes to subsets, the restricted variation is monotone in the set, and AC* agrees with absolute continuity on intervals and implies VB*. Closure of VBG* and ACG* under sums, passage of AC* and VB* to the closure of the set, and all of §§3.2–3.3 remain. Layers 2, 4 and 5 are untouched.

## The frontier

- **Hake's theorem at the right endpoint** — the mirror of the left-endpoint theorem, with integrals over `[a, c]` and `c → b⁻`. Together with subdivision it then gives the two-sided improper form and with it the inclusion of the improper Riemann integral. This finishes Layer 1.
- **The rest of §3.1** — VBG* and ACG* closed under sums, and AC* and VB* passing to the closure of the set for continuous `F`. These need nothing outside this roadmap, and the descriptive characterization's proof uses the closure statement.
- **The derivative of the primitive almost everywhere, and measurability** — the entry point to Layer 2. Its Layer 1 prerequisites (the Saks–Henstock lemma and continuity of the primitive) are in place, and it also uses Mathlib's Vitali covering theorem. Every comparison and convergence theorem of Layer 2 depends on it.
- **The Denjoy–Lusin theorem and ACG* as VBG* with property (N)** — the core of §3.2. These consume property (N) and the image estimates of the roadmap on real functions, derivatives and variation, so they wait on that roadmap's §§3.1 and 4.3.
- **Perron major and minor functions** — the definitions and monotonicity without continuity open Layer 4. They need that roadmap's Dini derivatives. The equality with the Henstock–Kurzweil integral then needs only Layer 1 in addition.
