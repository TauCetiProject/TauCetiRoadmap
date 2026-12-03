<!--tauceti-status:v1 {"roadmap":"GeometryOfNumbersAndQuadraticArithmetic","to_sha":"296190d733c671064f8c8d43af27e0cb62562f2f","ts":"2026-12-02T20:09:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"biorthogonal Gram determinants 0.2.4, the orthogonal intersection basis 0.2.6 and the primitive orthogonal covolume 0.3.3","state":"partial"},{"id":"Layer 1","remaining":"the elementary ordered-product and ball-volume bounds of 1.1","state":"partial"},{"id":"Layer 2","remaining":"completion descent 2.2.5, field and Z-lattice comparisons, genus and spinor genus, invariant factors, hermitian and quaternionic lattices","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"nondivergence, Ratner's theorems, Oppenheim and Duke, transference, star bodies, Siegel mean value; only entropy, Kac and theta inputs exist","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"all hermitian K-theory of exact categories; of 6.8 only the finite-field Arf Lagrangian criterion is present","state":"partial"}],"readme_sha":"0d22adfd607b2ad08c8b755e8a6f1f9d6da68199e2c73c0b2e373eae8bd184a2","roadmap":"GeometryOfNumbersAndQuadraticArithmetic","to_sha":"296190d733c671064f8c8d43af27e0cb62562f2f"}-->
# Status: GeometryOfNumbersAndQuadraticArithmetic

This file documents the status of the GeometryOfNumbersAndQuadraticArithmetic roadmap up until `296190d` (2026-12-02T20:09:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The headlines of Layers 0, 1 and 2 are proved: the covolume of a projected lattice, the squared-norm minima comparison and the atomic normal form. Each of those layers still has open targets. Layer 4 has inputs for Ratner's and Duke's theorems but none of its theorems, and Layer 6 has only the finite-field Arf criterion. Layers 3 and 5 have not begun.

### Named results

- **The covolume of a projected lattice** — if a lattice Δ meets a subspace W in a lattice spanning W, its orthogonal projection off W is a lattice of covolume covol(Δ)/covol(Δ ∩ W) ([`ZLattice.covolume_map_orthogonalProjectionOnto`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ZLattice/Projection.html#ZLattice.covolume_map_orthogonalProjectionOnto)).
- **The atomic normal form** — every quadratic form on a finite projective module over a discrete valuation ring, in any characteristic, is an orthogonal sum of scaled unary and dyadic binary atomic blocks and a zero part ([`QuadraticMap.exists_atomic_normal_form`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Atomic.html#QuadraticMap.exists_atomic_normal_form)).
- **Squared-norm minima are squared real minima** — for a positive definite integral lattice, the i-th natural-valued squared-norm minimum is the square of the i-th Euclidean successive minimum of its real model ([`successiveMinimum_eq_successiveMin_realModel_sq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/PosDef/RealModelMinima.html#TauCeti.IntegralLattice.IsPosDef.successiveMinimum_eq_successiveMin_realModel_sq)).
- **Jacobi's product formula** — Σₖ(−1)ᵏq^{k²} = ∏ₙ(1−qⁿ)/(1+qⁿ) for |q| < 1 in any complete normed field. This is the specialization the three-squares bridge to Duke's theorem asks for ([`tsum_neg_one_zpow_mul_zpow_sq_eq_tprod_div`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTripleProduct.html#TauCeti.tsum_neg_one_zpow_mul_zpow_sq_eq_tprod_div)).
- **The Arf Lagrangian criterion over finite fields** — over a finite field of characteristic two, a nonsingular quadratic form vanishes on a half-dimensional subspace exactly when its absolute-trace Arf invariant is zero ([`traceArf_eq_zero_iff_exists_isTotallyIsotropic_two_mul_finrank_eq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Arf/FiniteField.html#QuadraticMap.traceArf_eq_zero_iff_exists_isTotallyIsotropic_two_mul_finrank_eq)). This is in the library, though it was not built under this roadmap.

### Notable definitions and infrastructure

- [`IntegralQuadraticLattice`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/IntegralLattice/Basic.html#TauCeti.IntegralQuadraticLattice) is a full lattice over a Dedekind domain on which the quadratic map is integral, with no basis stored. It comes with [localisation](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/IntegralLattice/Localization.html#TauCeti.IntegralQuadraticLattice.localize) and the local–global tests for membership, containment and equality. This is the carrier the genus and density theory of Layers 2–3 will use.
- [Conditional entropy over standard Borel labels](https://taucetiproject.org/docs/TauCeti/InformationTheory/ConditionalLabelEntropy.html#TauCeti.conditionalLabelEntropy) has its chain rule and agrees with the countable formula. Together with [subordinate partitions](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/Action/SubordinatePartition.html#TauCeti.SubordinatePartition) and Kac's return-time identity, it is what the entropy step of Ratner's measure classification consumes.
- The [theta automorphy factor](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/JacobiTheta/Multiplier.html#TauCeti.thetaAutomorphy_sq_of_mem_Gamma0) on Γ₀(4) has its cocycle and square laws, and θ(2τ) is written as an eta quotient. This is the multiplier for the half-integral cusp forms of §4.3.

### Roadmap coverage

- **Partial (Layer 0).** The adapted bases (0.2.1, 0.2.7), the projected basis (0.2.2), the Gram splitting (0.2.3), the dual of a projection (0.2.5), the lower-rank dual covolume (0.3.2) and the projection covolume (0.3.1) are proved. Biorthogonal Gram determinants (0.2.4), the orthogonal intersection basis (0.2.6) and the primitive orthogonal covolume (0.3.3) are not.
- **Partial (Layer 1).** The 1.2.14 headline is proved; the elementary product and ball-volume bounds of 1.1 were not found.
- **Partial (Layer 2).** §2.2 is in place apart from the completion bijection 2.2.5, which is not established here. §2.6 is done. Genus and spinor genus, invariant factors, and the hermitian and quaternionic lattices have not started.
- **Partial (Layer 4).** It has the inputs above. Nondivergence, Ratner's three theorems, Oppenheim, Duke, transference, star bodies and Siegel's mean value theorem are all open.
- **Partial (Layer 6).** Only the Arf criterion is present; the hermitian K-theory has not started.
- **Untouched (Layers 3 and 5).**

## The frontier

- **Primitive orthogonal covolume (0.3.3)** — needs the orthogonal intersection basis 0.2.6 for a self-dual lattice. Its inputs (0.2.1, 0.2.2, 0.2.5, 0.3.1, 0.3.2) are all proved, so this closes Layer 0 with 0.2.4.
- **Elementary volume bounds (1.1)** — the ordered-product root bound and the intrinsic ball lower bound (2/√n)ⁿ ≤ vol(B). These are self-contained and close Layer 1.
- **Arf isometry classification (§6.8)** — nonsingular forms of equal dimension over a finite field of characteristic two are isometric exactly when their Arf invariants agree. Invariance under isometry and the Lagrangian criterion are already proved.
- **LLL short-vector bound (5.1.4)** — `‖b₀‖² ≤ 2^(n−1)‖x‖²` for an LLL-reduced basis. The layer needs nothing beyond Gram–Schmidt and has not started.
- **The entropy step of Ratner's theorem** — `contracting_subordinate_entropy` is next on the §4.2 route. It still needs local horospherical boxes, recurrence and standard-Borel leaf disintegration.
