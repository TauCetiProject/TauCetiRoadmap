<!--tauceti-status:v1 {"roadmap":"SubadditiveAndMultiplicativeErgodicTheorems","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","remaining":"the 3.2 targets: wedgeNorm_one, wedgeNorm_finrank (|det B|), log-concavity in k, and positivity for invertible B","state":"partial"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"}],"readme_sha":"e6affc06aadb6407dd6112049de8a7ca3ad5ac49dc6c9f43ff16a45e4d98c725","roadmap":"SubadditiveAndMultiplicativeErgodicTheorems","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: SubadditiveAndMultiplicativeErgodicTheorems

This file documents the status of the SubadditiveAndMultiplicativeErgodicTheorems roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The only work the supplied material records is two supporting lemmas on the volume growth `‖⋀ᵏ B‖` of a linear map, in Layer 3, so that layer is at best partial. This is the roadmap's first report, and it does not establish whether anything has landed for Fekete's lemma in `EReal`, Kingman's theorem, the Furstenberg–Kesten theorem, Oseledets' theorem, Furstenberg's positivity theorem or the applications.

### Notable definitions and infrastructure

- **The operator-norm bound on volume growth**: `‖⋀ᵏ B‖ ≤ ‖B‖ᵏ` gives `log⁺ ‖⋀ᵏ B‖ ≤ k log⁺ ‖B‖`, so the integrability hypotheses on a cocycle generator pass to every exterior power. Layer 4 needs exactly this before Kingman's theorem can be applied to `log ‖⋀ᵏ A_n‖` ([`wedgeNorm_le_norm_pow`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/ExteriorPower/WedgeNorm.html#ContinuousLinearMap.wedgeNorm_le_norm_pow)).
- **Vanishing above the dimension**: for `k` larger than the dimension of the source, `‖⋀ᵏ B‖ = 0` because the exterior power itself is zero. This is the README's check that the volume growth matches the empty tail of singular values ([`wedgeNorm_eq_zero_of_finrank_lt`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/ExteriorPower/WedgeNorm.html#ContinuousLinearMap.wedgeNorm_eq_zero_of_finrank_lt)).

### Roadmap coverage

Layer 3 (volume growth of linear maps) is partial. Two supporting facts about `wedgeNorm` are proved, but none of the four §3.2 targets appears in the supplied material: `‖⋀¹ B‖ = ‖B‖`, `‖⋀ᵈ B‖ = |det B|`, log-concavity in `k`, and positivity for invertible `B`. Layers 1, 2 and 4–7 (Fekete in `EReal`, Kingman, cocycles and Furstenberg–Kesten, the multiplicative ergodic theorem, random matrix products, and the Kesten–Spitzer–Whitman, first-passage and Chvátal–Sankoff applications) are unassessed. No earlier report exists for them, and nothing for them landed in this window.

## The frontier

- **Layer 3.2 consequences**: degree one, top degree as `|det B|`, log-concavity `‖⋀ᵏ B‖ ‖⋀ᵏ⁺² B‖ ≤ ‖⋀ᵏ⁺¹ B‖²`, and positivity for invertible `B` with `k ≤ d`. All four follow from the product formula over singular values, which the README takes from EigenvalueAndSingularValueInequalities §2.4.
- **Fekete's lemma in `EReal`** (Layer 1): convergence of `u n / n` to its infimum for a subadditive real sequence without a lower bound, possibly to `⊥`. It depends only on the library and is the entry point to Kingman's theorem.
- **Kingman's subadditive ergodic theorem** (Layer 2): the almost-everywhere, `L¹` and ergodic forms, with the limit in `[−∞, ∞)`. It needs Layer 1.
- **Furstenberg–Kesten for every exterior power** (Layer 4): it defines the Lyapunov exponents. It needs Kingman's theorem, Birkhoff's theorem in conditional-expectation form from ProbabilisticAndMetricNumberTheory, and the Layer 3 positivity and top-degree identities.
