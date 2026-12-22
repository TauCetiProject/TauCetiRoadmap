<!--tauceti-status:v1 {"roadmap":"QuasiMonteCarloSparseGridsAndTractability","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"face derivatives and variations, the Hlawka–Zaremba identity, Hardy–Krause variation and the Koksma–Hlawka inequality (1.2–1.3)","state":"partial"},{"id":"Layer 2","remaining":"the star-discrepancy bounds for Halton, Hammersley and (t, s)-sequences (2.3) and the rates of 2.4","state":"partial"},{"id":"Layer 3","remaining":"one-variable identification of the anchored/unanchored spaces (3.1), randomly shifted lattice rules (3.3) and the CBC bounds (3.4)","state":"partial"},{"id":"Layer 4","remaining":"the tail-constant criterion (4.3) and singular values of Hilbert tensor products linking the 4.4 count to tensor power operators","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"hierarchical surplus and its bound (6.1), sparse-grid spaces and dimension (6.2), interpolation error bounds (6.3)","state":"partial"}],"readme_sha":"a096f65e0bd86a5fc0fd190740e5a9674109d1b5a3cba499fa1ff9de6642b387","roadmap":"QuasiMonteCarloSparseGridsAndTractability","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: QuasiMonteCarloSparseGridsAndTractability

This file documents the status of the QuasiMonteCarloSparseGridsAndTractability roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is finished, but Layer 4 is close. Its compact-operator theory and tractability notions are complete, and the tensor product theorems hold for the eigenvalue count. Layer 2 has its first discrepancy bound, for nets. Layers 1, 3 and 6 have their definitions and first identities, but not their main estimates. Layer 5 has not begun.

### Named results

- **Optimal algorithms for compact operators**: for a compact operator from an inner product space, some linear algorithm attains the approximation number `aₙ(S)` on the unit ball. The information complexity `n(ε)` is the least `n` with `aₙ(S) ≤ ε`, and the minimal error equals `aₙ(S)` even without compactness ([`exists_linear_algorithmError_eq_singularValue`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/InformationComplexity/CompactOperator.html#ContinuousLinearMap.exists_linear_algorithmError_eq_singularValue), [`informationComplexity_closedBall_eq`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/InformationComplexity/CompactOperator.html#ContinuousLinearMap.informationComplexity_closedBall_eq), [`minimalError_closedBall_eq_singularValue`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/InformationComplexity/MinimalError.html#ContinuousLinearMap.minimalError_closedBall_eq_singularValue)).
- **Tractability of tensor products with largest eigenvalue below one**: polynomial and strong polynomial tractability of the eigenvalue count coincide, and both are equivalent to polynomial decay `lam j ≤ C (j + 1)^{−r}` (Novak–Woźniakowski, Theorem 5.5) ([`isPolynomiallyTractable_tensorComplexity_iff`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/InformationComplexity/TensorComplexity.html#TauCeti.isPolynomiallyTractable_tensorComplexity_iff), [`isStronglyPolynomiallyTractable_tensorComplexity_iff`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/InformationComplexity/TensorComplexity.html#TauCeti.isStronglyPolynomiallyTractable_tensorComplexity_iff)).
- **The curse of dimensionality for tensor products**: if two eigenvalues are at least `1`, the count is at least `2ᵈ`, so the problem is not weakly tractable ([`two_pow_le_tensorComplexity`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/InformationComplexity/Tractability.html#TauCeti.two_pow_le_tensorComplexity)).
- **Discrepancy of nets**: a `(t, m, s)`-net in base `b` has `D* ≤ (m + 1)^{s−1} b^{t+s−1} / bᵐ`, so `D* ≤ C (log n)^{s−1} / n` ([`starDiscrepancy_net_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/QuasiMonteCarlo/NetDiscrepancy.html#TauCeti.starDiscrepancy_net_le)).
- **The squared worst-case error formula**: for an equal-weight rule in a reproducing kernel Hilbert space on the cube with a continuous kernel, `e(P)²` is given by the kernel's double integral, the integrals of `k(tᵢ, ·)` and the kernel matrix ([`worstCaseError_sq_eq`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/QuasiMonteCarlo/WorstCaseError.html#TauCeti.worstCaseError_sq_eq)).

### Notable definitions and infrastructure

- **Tractability notions**: [`IsPolynomiallyTractable`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/InformationComplexity/Tractability.html#TauCeti.IsPolynomiallyTractable), its strong form, and weak tractability in exponential form, which rejects the complexity `⊤`. These are the targets that 4.3 and Layer 5's weighted-space characterizations will be stated against.
- **Algorithms, minimal errors and information complexity**: [`informationComplexity`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/InformationComplexity/Basic.html#TauCeti.informationComplexity) and its companions work for any class of functionals. With point evaluations, they give Layer 5's integration problem.
- **Elementary boxes and the radical inverse**: [`elementaryBox`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/QuasiMonteCarlo/Nets.html#TauCeti.elementaryBox) comes with its volume and a digit characterization of membership. Together with the residue-class lemma for [`radicalInverse`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/QuasiMonteCarlo/Nets.html#TauCeti.radicalInverse), this is the decomposition the remaining §2.3 bounds need.

### Roadmap coverage

- **Layer 4** is partial.
  - 4.1 and 4.2 are done.
  - 4.4 has the count, the curse of dimensionality and the `lam 0 < 1` equivalence. It lacks the singular values of a Hilbert tensor product, so these are not yet theorems about tensor power operators.
  - 4.3 is untouched.
- **Layer 2** is partial.
  - 2.1–2.2 are done.
  - In 2.3, only the net bound is proved.
  - 2.4 waits on Koksma–Hlawka.
- **Layer 1** is partial: only 1.1 is done.
- **Layer 3** is partial.
  - 3.1 has the kernels and their positive semidefiniteness, but not the one-variable identification of the spaces.
  - 3.2 is done.
  - 3.3–3.4 are untouched.
- **Layer 6** is partial: in 6.1 the hat functions, increments and their dimension are done, but the hierarchical surplus is not. 6.2–6.3 are untouched.
- **Layer 5** is untouched.

## The frontier

- **Singular values of tensor products (4.4)**: the target is `encard_singularValue_completion_mapL`, the singular values of `S ⊗ T` on the completed tensor product as products. That would turn the count theorems into statements about tensor power operators. The tree has completed tensor products of maps and the singular values of a completed operator, but not this theorem.
- **The tail-constant criterion (4.3)**: `tailConstant` and the polynomial and strong polynomial characterizations. These follow the same counting route as the new Chebyshev bound for the tensor count, applied to `n(ε)` from 4.1.
- **Discrepancy of Halton, Hammersley and `(t, s)`-sequences (2.3)**: the `(t, s)`-sequence bound needs only the net bound and splitting the first `n` points into nets. Halton and Hammersley need the residue-class counting, which uses the Chinese remainder theorem.
- **Hierarchical surplus and sparse-grid spaces (6.1–6.2)**: the stencil surplus, its bound in terms of `|u|_{2,∞}`, and the dimension count from `finrank_incrementSpace`.
- **Randomly shifted lattice rules (3.3)**: these reduce to the proved worst-case error formula. Layer 5's upper bounds and the Koksma–Hlawka inequality (1.2–1.3) are further off. Face derivatives and Hardy–Krause variation are not in the tree.
