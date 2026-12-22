<!--tauceti-status:v1 {"roadmap":"SuccessiveMinima","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"}],"readme_sha":"308aa87325fcef0c73781bf9488bd5198678e957ccc7576a32870fee6d90b867","roadmap":"SuccessiveMinima","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: SuccessiveMinima

This file documents the status of the SuccessiveMinima roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer is done. The end theorem, the lower half of Minkowski's second theorem, is proved for an arbitrary additive Haar measure. So are the sharpness of both halves, the linear forms theorem, Hadamard's inequality and the Gram bounds, the full successive-minima calculus and Minkowski's first theorem on minima. Since then the work has gone into weakening hypotheses and filling in the foundational API that Mathlib's proposal will supply.

### Named results

- **Minkowski's second theorem, lower half** — for a discrete full lattice `L`, any additive Haar measure `μ` and a symmetric convex body `K` with `0` in its interior, `(2^d/d!)·covolume(L,μ) ≤ (∏ λ_i)·μ(K)`. This is the roadmap's `minkowski_second_lower`: [`ZLattice.two_pow_div_factorial_mul_covolume_le_prod_successiveMin_mul_measureReal`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/MinkowskiSecond.html#ZLattice.two_pow_div_factorial_mul_covolume_le_prod_successiveMin_mul_measureReal).
- **Sharpness of Minkowski's second theorem** — the minima of a weighted box or cross-polytope with nondecreasing weights are exactly the weights. The cross-polytope attains [equality in the lower bound](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/BoxMinima.html#ZLattice.prod_successiveMin_mul_measureReal_crosspolytope) and the box attains [equality in the upper bound](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/BoxMinima.html#ZLattice.prod_successiveMin_mul_measureReal_box).
- **Minkowski's linear forms theorem** — for an invertible real matrix `A` and bounds `a_i ≥ 0` with `∏ a_i ≥ |det A|`, some nonzero integer vector satisfies every `|(A x)_i| ≤ a_i`: [`Matrix.exists_ne_zero_int_abs_sum_mul_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/LinearForms.html#Matrix.exists_ne_zero_int_abs_sum_mul_le).
- **Hadamard's inequality** — a determinant in orthonormal coordinates has norm at most the product of the column norms, [`OrthonormalBasis.norm_det_le_prod_norm`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Gram/Hadamard.html#OrthonormalBasis.norm_det_le_prod_norm). Its Gram-determinant forms hold over any `RCLike` field.
- **Minkowski's first theorem on successive minima** — `λ₀^d·μ(K) ≤ 2^d·covolume(L,μ)` for a symmetric convex body in positive dimension. It holds trivially when the body has empty interior: [`ZLattice.successiveMin_pow_mul_measureReal_le_two_pow_mul_covolume`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/MinkowskiSecond.html#ZLattice.successiveMin_pow_mul_measureReal_le_two_pow_mul_covolume).

### Notable definitions and infrastructure

- **The foundational successive minima** — [`MeasureTheory.successiveMin`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Group/GeometryOfNumbers/SuccessiveMinima.html#MeasureTheory.successiveMin) follows the name and definition of Mathlib's proposal, for an arbitrary set and lattices of any rank. It comes with that proposal's lemmas and now has its own [scaling law](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Group/GeometryOfNumbers/SuccessiveMinima.html#MeasureTheory.successiveMin_smul). [`MeasureTheory.coe_successiveMin`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ZLattice/SuccessiveMinima.html#MeasureTheory.coe_successiveMin) identifies it with Tau Ceti's body minima without any hypothesis on the lattice, the body or the space.
- **Bases adapted to the minima** — [`ZLattice.exists_basis_mem_flag_of_gauge_lt_successiveMin`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ZLattice/SuccessiveMinima.html#ZLattice.exists_basis_mem_flag_of_gauge_lt_successiveMin) gives an integral basis whose flag contains the strict sublevels (Cassels VIII, Lemma 2), even for bodies that are not symmetric. [`ZLattice.exists_basis_gauge_eq_successiveMin`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ZLattice/SuccessiveMinima.html#ZLattice.exists_basis_gauge_eq_successiveMin) gives a real basis of lattice vectors attaining every minimum. Together they drive the lower half.
- **Degenerate cases made trivial** — [a compact set of positive Haar measure](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Haar/NormedSpace.html#MeasureTheory.Measure.finiteDimensional_of_isCompact_measure_ne_zero) forces a normed space to be finite-dimensional. Because of this, the upper inequality and the first theorem need no finite-dimensionality or interior hypotheses: when either fails, the body has measure zero.

### Roadmap coverage

All four layers are done.

- **Layer 0** (0.1–0.2): the coordinate and hermitian Hadamard bounds, the uniform Gram bound and the same-flag integral basis.
- **Layer 1** (1.1–1.11): the foundational minima with the proposal's lemmas, the rank thresholds, monotonicity in the body and the lattice, [scaling](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ZLattice/SuccessiveMinima.html#ZLattice.successiveMin_smul), transport along linear maps, the attaining real basis and the integral minimum flag.
- **Layer 2** (2.1–2.2): the lower inequality, the box and cross-polytope minima, and the linear forms theorem.
- **Layer 3** (3.1–3.4): the translate-volume lemmas, the upper inequality and Minkowski's first theorem on minima.

## The frontier

- **Adopting Mathlib's successive-minima proposal** — `MeasureTheory.successiveMin` and its lemmas, now including scaling, were built to be replaced by an import if the proposal lands. This is the only remaining work the roadmap itself anticipates.
- **Downstream consumers** — Siegel's lemma, Bombieri–Vaaler and lattice heights belong to the DiophantineApproximationAndTranscendence and HeightsAndUnits roadmaps. The comparison with the squared-norm minima of IntegralLattices belongs to GeometryOfNumbersAndQuadraticArithmetic. The number-field form of the upper bound (Bombieri–Gubler C.2.11), [`Submodule.prod_successiveMinimum_pow_mul_measure_le_two_pow_mul_covolume`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CanonicalEmbedding/SuccessiveMinima.html#Submodule.prod_successiveMinimum_pow_mul_measure_le_two_pow_mul_covolume), also exists, but this roadmap owns none of these.
