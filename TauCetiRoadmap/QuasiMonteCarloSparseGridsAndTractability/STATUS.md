<!--tauceti-status:v1 {"roadmap":"QuasiMonteCarloSparseGridsAndTractability","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b","ts":"2026-12-25T16:43:08Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Vitali and Hardy–Krause variation, their agreement with smoothVariation, and the general Koksma–Hlawka inequality (1.3)","state":"partial"},{"id":"Layer 2","remaining":"the star-discrepancy bound for (t, s)-sequences (2.3) and the integration rates of 2.4","state":"partial"},{"id":"Layer 3","remaining":"one-variable identification of the anchored/unanchored spaces (3.1), randomly shifted lattice rules (3.3) and the CBC bounds (3.4)","state":"partial"},{"id":"Layer 4","remaining":"the tail-constant criterion (4.3) and singular values of Hilbert tensor products linking the 4.4 count to tensor power operators","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"hierarchical surplus and its bound (6.1), sparse-grid spaces and dimension (6.2), interpolation error bounds (6.3)","state":"partial"}],"readme_sha":"a096f65e0bd86a5fc0fd190740e5a9674109d1b5a3cba499fa1ff9de6642b387","roadmap":"QuasiMonteCarloSparseGridsAndTractability","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b"}-->
# Status: QuasiMonteCarloSparseGridsAndTractability

This file documents the status of the QuasiMonteCarloSparseGridsAndTractability roadmap up until `f4d86a5` (2026-12-25T16:43:08Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is finished. Layer 4 is closest: its compact-operator theory and tractability notions are complete, and the tensor-product theorems hold for the eigenvalue count. Layers 1 and 2 have their smooth Koksma–Hlawka inequality and all point-set discrepancy bounds except the one for `(t, s)`-sequences. Layers 3 and 6 have their definitions and first identities but not their main estimates, and Layer 5 has not begun.

### Named results

- **The Hlawka–Zaremba identity and the smooth Koksma–Hlawka inequality**: for `f` of class `C^s` on the closed cube, the quadrature error is a signed sum over upper faces of mixed derivatives integrated against the local discrepancy. Hence `|Qₙ(f) − I(f)| ≤ D*(P) V(f)` ([`hlawkaZaremba`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/QuasiMonteCarlo/HlawkaZaremba.html#TauCeti.hlawkaZaremba), [`koksmaHlawka_of_contDiffOn`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/QuasiMonteCarlo/HlawkaZaremba.html#TauCeti.koksmaHlawka_of_contDiffOn)).
- **Discrepancy of Halton, Hammersley and nets**: `D* ≤ C(s) (log n)^s / n` for the first `n` Halton points, and `D* ≤ C (log n)^{s−1} / n` for the Hammersley set and for `(t, m, s)`-nets ([`starDiscrepancy_halton_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/QuasiMonteCarlo/HaltonDiscrepancy.html#TauCeti.starDiscrepancy_halton_le), [`starDiscrepancy_hammersley_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/QuasiMonteCarlo/HaltonDiscrepancy.html#TauCeti.starDiscrepancy_hammersley_le), [`starDiscrepancy_net_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/QuasiMonteCarlo/NetDiscrepancy.html#TauCeti.starDiscrepancy_net_le)).
- **Optimal algorithms for compact operators**: on the unit ball, the minimal error equals the approximation number `aₙ(S)`, a linear algorithm attains it when `S` is compact, and `n(ε)` is the least `n` with `aₙ(S) ≤ ε` ([`exists_linear_algorithmError_eq_singularValue`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/InformationComplexity/CompactOperator.html#ContinuousLinearMap.exists_linear_algorithmError_eq_singularValue), [`informationComplexity_closedBall_eq`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/InformationComplexity/CompactOperator.html#ContinuousLinearMap.informationComplexity_closedBall_eq)).
- **Tractability of tensor-product eigenvalue counts**: with largest eigenvalue below one, polynomial and strong polynomial tractability coincide and are equivalent to polynomial eigenvalue decay (Novak–Woźniakowski, Theorem 5.5). With two eigenvalues at least one, the count is at least `2ᵈ` ([`isStronglyPolynomiallyTractable_tensorComplexity_iff`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/InformationComplexity/TensorComplexity.html#TauCeti.isStronglyPolynomiallyTractable_tensorComplexity_iff), [`two_pow_le_tensorComplexity`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/InformationComplexity/Tractability.html#TauCeti.two_pow_le_tensorComplexity)).
- **The squared worst-case error formula**: for an equal-weight rule in a reproducing kernel Hilbert space on the cube with continuous kernel, `e(P)²` is given by integrals of the kernel and the kernel matrix ([`worstCaseError_sq_eq`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/QuasiMonteCarlo/WorstCaseError.html#TauCeti.worstCaseError_sq_eq)).

### Notable definitions and infrastructure

- **Face derivatives and smooth variation**: [`faceDerivative`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/QuasiMonteCarlo/HlawkaZaremba.html#TauCeti.faceDerivative) and [`smoothVariation`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/QuasiMonteCarlo/HlawkaZaremba.html#TauCeti.smoothVariation) are the quantities that 1.3 must identify with the Hardy–Krause variation of a smooth function.
- **Tractability notions**: [`IsPolynomiallyTractable`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/InformationComplexity/Tractability.html#TauCeti.IsPolynomiallyTractable), its strong form and weak tractability. The 4.3 criteria and Layer 5's weighted-space characterizations will be stated against these.
- **Information complexity**: [`informationComplexity`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/InformationComplexity/Basic.html#TauCeti.informationComplexity) works for any class of functionals. With point evaluations, it gives Layer 5's integration problem.

### Roadmap coverage

- **Layer 1** is partial: 1.1–1.2 are done. 1.3 (Vitali and Hardy–Krause variation, the identification with `V(f)` and the general inequality) is untouched.
- **Layer 2** is partial: 2.1–2.2 are done. In 2.3 everything but the `(t, s)`-sequence bound is done. The 2.4 rates wait on the general Koksma–Hlawka inequality.
- **Layer 4** is partial: 4.1–4.2 are done. 4.4 has its count theorems, but not the singular values of Hilbert tensor products that connect them to tensor power operators. 4.3 is untouched.
- **Layer 3** is partial: it has the kernels with their positive semidefiniteness and the worst-case error formula (3.2). It lacks the one-variable identification of the spaces (3.1), shifted lattice rules (3.3) and CBC (3.4).
- **Layer 6** is partial: it has the hat functions, increments and their dimension, but not the hierarchical surplus, sparse-grid spaces or error bounds.
- **Layer 5** is untouched.

## The frontier

- **Discrepancy of `(t, s)`-sequences (2.3)**: `starDiscrepancy_tsSequence_le`. Its proof splits the first `n` points into nets by the base-`b` digits of `n`, and the net bound is already proved.
- **Hardy–Krause variation and the general Koksma–Hlawka inequality (1.3)**: the targets are `vitaliVariation`, `hardyKrauseVariation`, its agreement with `smoothVariation`, and `koksmaHlawka` by summation by parts against a refining grid. Each 2.4 rate would then be one application of it.
- **Singular values of tensor products (4.4)**: `encard_singularValue_completion_mapL`. The tree has the singular values of a completed operator but not this product formula.
- **The tail-constant criterion (4.3)**: `tailConstant`, `linearComplexity` and the polynomial and strong polynomial characterizations, for the `n(ε)` of 4.1.
- **Hierarchical surplus and sparse-grid spaces (6.1–6.2)**: the stencil surplus, its `|u|_{2,∞}` bound, and the dimension count built on `finrank_incrementSpace`.
