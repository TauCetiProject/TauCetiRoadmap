<!--tauceti-status:v1 {"roadmap":"HeightsAndUnits","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93","ts":"2026-12-14T05:33:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"6564cc5c09856f1d9e8b487ff22abd4b22336d2cbd85db45b99995dcea055903","roadmap":"HeightsAndUnits","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93"}-->
# Status: HeightsAndUnits

This file documents the status of the HeightsAndUnits roadmap up until `b38e00e` (2026-12-14T05:33:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer is done. That covers the height estimates, the Northcott instances and Kronecker's theorem, the lattice bases and Bombieri–Vaaler in the sup norm, the heights of units against the regulator, and the `S`-unit theorem with its lattice and `S`-regulator. Later work has added supporting results around these without changing what the roadmap covers.

### Named results

- **The integral kernel basis** — an integer matrix `A` with independent rows has a `ℤ`-basis of its whole integral kernel whose sup norms have product at most `k!/2^{k−1} · √det(A Aᵀ)/minorGcd A`, where `k` is the kernel's dimension ([`exists_basis_ker_mulVecLin_prod_norm_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/Arakelov/BombieriVaaler.html#Matrix.exists_basis_ker_mulVecLin_prod_norm_le)).
- **Bombieri–Vaaler's Siegel lemma** — for `p < n`, the system `A x = 0` has a nonzero integer solution of sup norm at most `(√det(A Aᵀ)/minorGcd A)^{1/(n−p)}` ([`exists_ne_zero_mulVec_eq_zero_norm_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/Arakelov/SiegelsLemma.html#Matrix.exists_ne_zero_mulVec_eq_zero_norm_le)).
- **The reduced fundamental system** (Bugeaud–Győry, Lemma 1) — every number field has a fundamental system of units whose absolute heights have product at most `(r!)²/(2^{r−1} d^r)` times the regulator ([`exists_fundSystem_prod_absLogHeight₁_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Units/FundamentalSystem.html#TauCeti.NumberField.Units.exists_fundSystem_prod_absLogHeight₁_le)). Together with Hadamard's bound, this places the regulator between constant multiples of products of heights.
- **Minkowski's second theorem** — for a lattice and a symmetric convex body, the product of the successive minima times the body's volume is at most `2ⁿ` times the covolume ([`prod_successiveMin_mul_measure_le_two_pow_mul_covolume`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/MinkowskiSecond.html#ZLattice.prod_successiveMin_mul_measure_le_two_pow_mul_covolume)) and at least `2ⁿ/n!` times it ([`two_pow_div_factorial_mul_covolume_le_prod_successiveMin_mul_measureReal`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/MinkowskiSecond.html#ZLattice.two_pow_div_factorial_mul_covolume_le_prod_successiveMin_mul_measureReal)).
- **The determinant formula for the `S`-regulator** — for any fundamental system of `S`-units and any omitted infinite place, the `S`-regulator is the absolute value of the determinant of the matrix of weighted logarithms ([`regulator_eq_abs_det`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/SUnits/Regulator.html#TauCeti.NumberField.SUnit.regulator_eq_abs_det)).

### Notable definitions and infrastructure

- **Successive minima** ([`successiveMin`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ZLattice/SuccessiveMinima.html#ZLattice.successiveMin)), with the basis lemma in minima form ([`exists_basis_mem_smul_successiveMin`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ZLattice/SuccessiveMinima.html#ZLattice.exists_basis_mem_smul_successiveMin)). The lemma turns bounds on the minima into a basis at a cost of `n!/2^{n−1}`.
- **The minor gcd** ([`minorGcd`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaximalMinor.html#Matrix.minorGcd)), together with the integral kernel lattice of covolume `√det(A Aᵀ)/minorGcd A` ([`covolume_intLattice_ker_mulVecLin`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/Arakelov/IntMatrix.html#Matrix.covolume_intLattice_ker_mulVecLin)). With these, the kernel results can be stated either for a matrix or for a rational subspace and its height.
- **The `S`-units modulo torsion as a lattice** ([`logEmbeddingEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/SUnits/Lattice.html#TauCeti.NumberField.SUnit.logEmbeddingEquiv)), which makes fundamental systems of `S`-units and lattice bases the same thing.

### Roadmap coverage

All five layers are done, and nothing recorded since has reopened any of them. Layer 0 has the affine heights and the value and determinant bounds. Layer 1 has the projective and subspace Northcott instances and Kronecker's theorem. Layer 2 has the lattice bases from the minima, both Bombieri–Vaaler theorems and the integral kernel basis. Layer 3 has units and the regulator, and Layer 4 has `S`-units and the `S`-regulator. The latest supporting work concerns units of rank-one fields. Except for its value at a real place where it exceeds `1`, every conjugate of such a unit has absolute value at most `1` ([`norm_le_one_of_mem_roots_erase`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Units/Conjugate.html#TauCeti.NumberField.Units.norm_le_one_of_mem_roots_erase)). As a result, the minimal polynomial of a generating unit with a real value in `(1, B]` lies in an explicit finite candidate list ([`minpoly_mem_unitCandidates_of_adjoin_eq_top`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Units/Candidates.html#TauCeti.NumberField.Units.minpoly_mem_unitCandidates_of_adjoin_eq_top)).

## The frontier

- **Nothing remains inside this roadmap.** Every milestone the README sets is proved.
- **Beyond the roadmap's scope.** The Siegel lemma and the kernel basis here are stated over `ℤ` in the sup norm. A Siegel lemma relative to an extension of number fields (Bombieri–Gubler 2.9.19) is now in the tree ([`exists_ne_zero_mulVec_algebraMap_eq_zero_absHeight_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/Arakelov/RelativeSiegel.html#Matrix.exists_ne_zero_mulVec_algebraMap_eq_zero_absHeight_le)). The README leaves that theorem, effective lower bounds for heights and `S`-unit equations to other roadmaps.
