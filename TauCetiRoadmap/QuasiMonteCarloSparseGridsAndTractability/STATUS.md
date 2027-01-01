<!--tauceti-status:v1 {"roadmap":"QuasiMonteCarloSparseGridsAndTractability","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"agreement of Hardy–Krause with the smooth variation and the general Koksma–Hlawka inequality (1.3)","state":"partial"},{"id":"Layer 2","remaining":"the integration rates of 2.4, which wait on the general Koksma–Hlawka inequality","state":"partial"},{"id":"Layer 3","remaining":"one-variable identification of the anchored/unanchored spaces (3.1) and the CBC construction and bounds (3.4)","state":"partial"},{"id":"Layer 4","remaining":"singular values of Hilbert tensor products and the complexity of tensor powers (4.4)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"hierarchical surplus and its bound (6.1), interpolant and asymptotic dimension (6.2), interpolation error bounds (6.3)","state":"partial"}],"readme_sha":"a096f65e0bd86a5fc0fd190740e5a9674109d1b5a3cba499fa1ff9de6642b387","roadmap":"QuasiMonteCarloSparseGridsAndTractability","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: QuasiMonteCarloSparseGridsAndTractability

This file documents the status of the QuasiMonteCarloSparseGridsAndTractability roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is finished. All discrepancy bounds of Layer 2 are proved, and Layer 4 has everything but the tensor-product operator theory. Layers 1, 3 and 6 are each missing their main estimate: the general Koksma–Hlawka inequality, the component-by-component bound and the sparse-grid error bounds. Layer 5 has not begun.

### Named results

- **The Hlawka–Zaremba identity and the smooth Koksma–Hlawka inequality** — for `f` of class `C^s` on the closed cube, the quadrature error is a signed sum over upper faces of mixed derivatives integrated against the local discrepancy, so `|Qₙ(f) − I(f)| ≤ D*(P) V(f)` ([`hlawkaZaremba`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/QuasiMonteCarlo/HlawkaZaremba.html#TauCeti.hlawkaZaremba), [`koksmaHlawka_of_contDiffOn`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/QuasiMonteCarlo/HlawkaZaremba.html#TauCeti.koksmaHlawka_of_contDiffOn)).
- **Star-discrepancy bounds for the classical constructions** — `D* ≤ C (log n)^s / n` for the Halton sequence and for every `(t, s)`-sequence, and `D* ≤ C (log n)^{s−1} / n` for the Hammersley set and for `(t, m, s)`-nets ([`starDiscrepancy_halton_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/QuasiMonteCarlo/HaltonDiscrepancy.html#TauCeti.starDiscrepancy_halton_le), [`starDiscrepancy_tsSequence_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/QuasiMonteCarlo/SequenceDiscrepancy.html#TauCeti.starDiscrepancy_tsSequence_le), [`starDiscrepancy_net_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/QuasiMonteCarlo/NetDiscrepancy.html#TauCeti.starDiscrepancy_net_le)).
- **The shift-averaged error of a lattice rule** — in the unanchored weighted space, with any weights, the squared shift-averaged worst-case error of a rank-one lattice rule is the explicit lattice criterion in `B₂` ([`shiftAveragedError_latticePoints_sq`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/QuasiMonteCarlo/LatticeRule.html#TauCeti.shiftAveragedError_latticePoints_sq)).
- **The tail-constant criterion for linear problems** — polynomial and strong polynomial tractability are equivalent to a finite tail constant of the squared approximation numbers, with the explicit complexity bound (Novak–Woźniakowski, Theorem 5.1) ([`isPolynomiallyTractable_iff_tailConstant`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/InformationComplexity/LinearProblems.html#TauCeti.isPolynomiallyTractable_iff_tailConstant), [`linearComplexity_le_of_tailConstant`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/InformationComplexity/LinearProblems.html#TauCeti.linearComplexity_le_of_tailConstant)).
- **Tractability of tensor-product eigenvalue counts** — with largest eigenvalue below one, polynomial and strong polynomial tractability coincide and are equivalent to polynomial eigenvalue decay (Novak–Woźniakowski, Theorem 5.5). With two eigenvalues equal to one, the count is at least `2ᵈ` ([`isStronglyPolynomiallyTractable_tensorComplexity_iff`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/InformationComplexity/TensorComplexity.html#TauCeti.isStronglyPolynomiallyTractable_tensorComplexity_iff), [`two_pow_le_tensorComplexity`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/InformationComplexity/Tractability.html#TauCeti.two_pow_le_tensorComplexity)).

### Notable definitions and infrastructure

- **Hardy–Krause variation**: [`hardyKrauseVariation`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/QuasiMonteCarlo/HardyKrause.html#TauCeti.hardyKrauseVariation) is the sum over faces of Vitali variations, and it already reduces to total variation in one dimension. The general Koksma–Hlawka inequality is to be stated against it.
- **Sparse-grid spaces**: [`sparseGridSpace`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/SparseGrid/Space.html#TauCeti.sparseGridSpace) is the direct sum of hierarchical increments over `|l|₁ ≤ n + d − 1`. [Its dimension](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/SparseGrid/Space.html#TauCeti.finrank_sparseGridSpace) is known, which gives the interpolant of 6.2 and the error bounds of 6.3 a home.
- **Information complexity and tractability notions**: [`informationComplexity`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/InformationComplexity/Basic.html#TauCeti.informationComplexity) works for any class of functionals, and [`IsPolynomiallyTractable`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/InformationComplexity/Tractability.html#TauCeti.IsPolynomiallyTractable) comes with its strong and weak forms. Layer 5's characterizations will be stated against these, with point evaluations as information.

### Roadmap coverage

- **Layer 1** is partial. 1.1–1.2 are done. 1.3 has Vitali and Hardy–Krause variation and the one-variable case, but not their agreement with the smooth variation or the general inequality.
- **Layer 2** is partial. 2.1–2.3 are done. The 2.4 rates carry no Lean name and wait on the general Koksma–Hlawka inequality.
- **Layer 3** is partial. 3.2 and 3.3 are done, including the mean-square bound for shifted rules. 3.1 has the kernels and their positive semidefiniteness but not the one-variable identification of the spaces. 3.4 (CBC) is untouched.
- **Layer 4** is partial. 4.1–4.3 are done, and 4.4 has its count theorems. It lacks the singular values of Hilbert tensor products and the complexity of tensor powers that connect the count to actual operators.
- **Layer 6** is partial. It has the hat functions, increments, sparse- and full-grid spaces and both dimension formulas. The hierarchical surplus and its bound, the interpolant, the asymptotic dimension and the 6.3 error bounds are missing.
- **Layer 5** is untouched.

## The frontier

- **The general Koksma–Hlawka inequality (1.3)**: `hardyKrauseVariation_eq_smoothVariation` and `koksmaHlawka` remain, by summation by parts against a refining grid. Each 2.4 rate is then one application of it to a bound that is already proved.
- **The component-by-component bound (3.4)**: `truncateWeights`, `IsCBC`, `latticeCriterion_le_of_isCBC` and the prime-`n` and dimension-independent rates remain. The lattice criterion they bound is now identified with the shift-averaged error.
- **Hierarchical surplus and sparse-grid interpolation (6.1–6.3)**: the stencil surplus and its `|u|_{2,∞}` bound, `sparseGridInterpolant`, the asymptotic dimension `isBigO_finrank_sparseGridSpace`, and the `L^∞` and `L²` error bounds remain.
- **Singular values of tensor products (4.4)**: `encard_singularValue_completion_mapL` remains. The tree has the approximation numbers of a completed operator and completed tensor maps, but not this product formula, so the Theorem 5.5 results still concern only the eigenvalue count.
- **Integration in weighted spaces (Layer 5)**: nothing exists yet for the integration complexity with function values or the product-weight characterizations. The upper bounds would build on the worst-case error formula of 3.2.
