<!--tauceti-status:v1 {"roadmap":"HeightsAndUnits","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4","ts":"2026-12-06T04:36:03Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"6564cc5c09856f1d9e8b487ff22abd4b22336d2cbd85db45b99995dcea055903","roadmap":"HeightsAndUnits","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4"}-->
# Status: HeightsAndUnits

This file documents the status of the HeightsAndUnits roadmap up until `c84fe6f` (2026-12-06T04:36:03Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer is done. The height estimates, the Northcott instances and Kronecker's theorem, the lattice bases and Bombieri–Vaaler in the sup norm, the heights of units against the regulator, and the `S`-unit theorem with its lattice and `S`-regulator are all proved. Recent work has revised and supplemented these results without changing what the roadmap covers.

### Named results

- **The integral kernel basis** — an integer matrix `A` with independent rows has a `ℤ`-basis of its whole integral kernel whose sup norms have product at most `k!/2^{k−1} · √det(A Aᵀ)/minorGcd A`, where `k` is the kernel's dimension ([`exists_basis_ker_mulVecLin_prod_norm_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/Arakelov/BombieriVaaler.html#Matrix.exists_basis_ker_mulVecLin_prod_norm_le)).
- **Bombieri–Vaaler's Siegel lemma** — for `p < n`, the system `A x = 0` has a nonzero integer solution of sup norm at most `(√det(A Aᵀ)/minorGcd A)^{1/(n−p)}` ([`exists_ne_zero_mulVec_eq_zero_norm_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/Arakelov/SiegelsLemma.html#Matrix.exists_ne_zero_mulVec_eq_zero_norm_le)).
- **The reduced fundamental system** (Bugeaud–Győry, Lemma 1) — every number field has a fundamental system of units whose absolute heights have product at most `(r!)²/(2^{r−1} d^r)` times the regulator ([`exists_fundSystem_prod_absLogHeight₁_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Units/FundamentalSystem.html#TauCeti.NumberField.Units.exists_fundSystem_prod_absLogHeight₁_le)). Together with Hadamard's bound, this pins the regulator between products of heights.
- **Minkowski's second theorem** — the product of the successive minima of a lattice with respect to a symmetric convex body, times the body's volume, is at most `2ⁿ` times the covolume ([`prod_successiveMin_mul_measure_le_two_pow_mul_covolume`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/MinkowskiSecond.html#ZLattice.prod_successiveMin_mul_measure_le_two_pow_mul_covolume)) and at least `2ⁿ/n!` times it ([`two_pow_div_factorial_mul_covolume_le_prod_successiveMin_mul_measureReal`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/MinkowskiSecond.html#ZLattice.two_pow_div_factorial_mul_covolume_le_prod_successiveMin_mul_measureReal)).
- **The determinant formula for the `S`-regulator** — for any fundamental system of `S`-units and any omitted infinite place, the `S`-regulator is the absolute determinant of the matrix of weighted logarithms ([`regulator_eq_abs_det`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/SUnits/Regulator.html#TauCeti.NumberField.SUnit.regulator_eq_abs_det)).

### Notable definitions and infrastructure

- **Successive minima** ([`successiveMin`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ZLattice/SuccessiveMinima.html#ZLattice.successiveMin)) with the basis lemma in minima form ([`exists_basis_mem_smul_successiveMin`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ZLattice/SuccessiveMinima.html#ZLattice.exists_basis_mem_smul_successiveMin)). The lemma turns bounds on the minima into bases at the cost `n!/2^{n−1}`.
- **The minor gcd** ([`minorGcd`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaximalMinor.html#Matrix.minorGcd)), with the integral kernel lattice of covolume `√det(A Aᵀ)/minorGcd A` ([`covolume_intLattice_ker_mulVecLin`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/Arakelov/IntMatrix.html#Matrix.covolume_intLattice_ker_mulVecLin)). This lets the kernel results be stated either for a matrix or for a rational subspace with its height.
- **The `S`-units modulo torsion as a lattice** ([`logEmbeddingEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/SUnits/Lattice.html#TauCeti.NumberField.SUnit.logEmbeddingEquiv)), so fundamental systems of `S`-units and lattice bases are the same thing.

### Roadmap coverage

All five layers are done, and nothing recorded since has reopened any of them. Layer 0 has the affine heights and the value and determinant bounds. Layer 1 has the projective and subspace Northcott instances and Kronecker's theorem, whose scalar form says an algebraic number has height one exactly when it is zero or a root of unity ([`absMulHeight₁_eq_one_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/FiniteOrder.html#NumberField.absMulHeight₁_eq_one_iff)). Layer 2 has the lattice bases from the minima, Bombieri–Vaaler's two theorems and the integral kernel basis. Layer 3 has units and the regulator, and Layer 4 has `S`-units and the `S`-regulator. Recent additions are supporting: primitive integral points of a rational subspace have coprime coordinates ([`gcd_eq_one_of_mem_intPoints`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ZLattice/RationalSubspace.html#Submodule.gcd_eq_one_of_mem_intPoints)), and the Euclidean-to-sup height comparison now has logarithmic forms.

## The frontier

- **Nothing remains inside this roadmap.** Every milestone the README sets is proved.
- **Number-field versions of the kernel results**: the Siegel lemma and kernel basis here are over `ℤ` in the sup norm. The README leaves the general number-field Siegel theorem, effective lower bounds for heights and `S`-unit equations to other roadmaps.
