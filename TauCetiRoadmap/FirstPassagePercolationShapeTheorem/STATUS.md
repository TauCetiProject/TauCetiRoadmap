<!--tauceti-status:v1 {"roadmap":"FirstPassagePercolationShapeTheorem","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"extension to ℝ^d as a seminorm with sign invariance (1.1), the dichotomy (1.2), and the L¹ and all-directions-at-once forms of 1.3","state":"partial"},{"id":"Layer 2","remaining":"Hammersley–Welsh μ(e₀) \u003c E τ (2.1) and positivity when (2d − 1) ν{0} \u003c 1 (2.2)","state":"untouched"},{"id":"Layer 3","remaining":"local bound, uniform convergence, both shape theorems and necessity of a moment (3.1–3.5)","state":"untouched"}],"readme_sha":"cdb93617367e49735331326eecef7c966ebfbdbc219f6cb440408a6ce00aaed3","roadmap":"FirstPassagePercolationShapeTheorem","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: FirstPassagePercolationShapeTheorem

This file documents the status of the FirstPassagePercolationShapeTheorem roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is partial. The time constant exists, with almost sure convergence, in every lattice direction, and it is subadditive, homogeneous and equal to the axial constant on every axis. Its extension to `ℝ^d` as a seminorm, the zero-or-norm dichotomy and the `L¹` limit are not there. Nothing in the bounds of Layer 2 or the shape theorem of Layer 3 has begun.

### Named results

- **The time constant of first-passage percolation** — for i.i.d. weights on `ℤ^d` with `E T(0, e₀) < ∞`, the axial constant is finite and `T(0, n e₀) / n` converges to it almost surely ([`tendsto_passageTime_div`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/TimeConstant.html#TauCeti.FirstPassage.tendsto_passageTime_div)).
- **Convergence along every lattice direction** — if `E T(0, z) < ∞`, then `T(0, n z) / n` converges almost surely to the deterministic constant `inf_{n ≥ 1} E T(0, n z) / n` ([`tendsto_passageTime_nsmul_div`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/TimeConstant.html#TauCeti.FirstPassage.tendsto_passageTime_nsmul_div)). This is the almost sure half of 1.3, one direction at a time.
- **Subadditivity of the directional time constant** — `μ(a + b) ≤ μ(a) + μ(b)` on lattice points with no moment hypothesis ([`timeConstantAt_add_le`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/TimeConstant.html#TauCeti.FirstPassage.timeConstantAt_add_le)). Together with homogeneity ([`timeConstantAt_nsmul`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/TimeConstant.html#TauCeti.FirstPassage.timeConstantAt_nsmul)), this is the core of step 3 of the route to 1.1.
- **Finiteness in every direction** — a finite mean passage time along one axis gives a finite mean in every direction ([`meanPassageTime_lt_top`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/TimeConstant.html#TauCeti.FirstPassage.meanPassageTime_lt_top)).

### Notable definitions and infrastructure

- **The directional time constant** [`timeConstantAt`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/TimeConstant.html#TauCeti.FirstPassage.timeConstantAt) is the roadmap's own `timeConstantAt`, built on the mean passage time [`meanPassageTime`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/TimeConstant.html#TauCeti.FirstPassage.meanPassageTime). Everything in 1.1 is to be stated in terms of it.
- **Passage times as a subadditive process.** [`isSubadditiveProcess_passageTime`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/TimeConstant.html#TauCeti.FirstPassage.isSubadditiveProcess_passageTime) works with [the ergodicity of translating i.i.d. weights](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/TimeConstant.html#TauCeti.FirstPassage.ergodic_translateWeights_infinitePi). This is the bridge to Kingman's theorem, and the `L¹` half of 1.3 should go through it too.
- **Symmetries of the law.** Reindexing coordinates preserves passage times and their means ([`passageTime_comp_equiv`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/FirstPassage.html#TauCeti.FirstPassage.passageTime_comp_equiv)), and so does reversing the displacement. Together these supply step 1 of the route to 1.1 for permutations, but not for sign changes of a single coordinate.

### Roadmap coverage

Layer 1 is partial. In 1.1, the lattice-point statements are done: finiteness, subadditivity, homogeneity, invariance under permutations and reversal, and agreement with the axial constant. The extension `timeConstantFun` to `ℝ^d`, the seminorm and single-coordinate sign invariance remain. Section 1.2 is not begun. In 1.3, almost sure convergence holds direction by direction, while the simultaneous statement and the `L¹` form remain. Layers 2 (Hammersley–Welsh, positivity) and 3 (local bound, uniform convergence, both shape theorems, necessity of a moment) are untouched: the index has no `timeConstantFun`, `limitShape` or `wetRegion`, and none of their target theorems.

## The frontier

- **The time constant on `ℝ^d` (1.1).** Remaining: the Lipschitz bound `|μ(a) − μ(b)| ≤ μ(e₀) ‖a − b‖₁` on lattice points, invariance under changing one coordinate's sign, the Cauchy argument defining `timeConstantFun`, and the seminorm. The lattice ingredients above are all in place.
- **Lattice directions in `L¹` (1.3).** Remaining: `L¹` convergence of `T(0, n x) / n` and the "for all `x` at once" form. The subadditive-process packaging already exists.
- **The Hammersley–Welsh inequality (2.1).** Independent of Layer 1, it needs only the axial constant and finite-product measure computations. This is the most self-contained target left.
- **Zero or a norm (1.2).** This is short once 1.1 lands: the sign invariance gives the lower bound and subadditivity the upper.
- **Positivity (2.2) and the Layer 3 targets not needing Layer 1 (3.1, 3.5).** Positivity needs the self-avoiding path count of BernoulliPercolation §5.1. I found the bound [`one_div_le_criticalProb`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/SelfAvoidingWalk.html#TauCeti.one_div_le_criticalProb) in the index, but not the count stated on its own as `card_isPath_length_le`. Sections 3.2–3.4 wait on Layer 1.
