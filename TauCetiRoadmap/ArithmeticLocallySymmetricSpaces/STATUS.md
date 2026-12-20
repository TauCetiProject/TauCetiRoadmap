<!--tauceti-status:v1 {"roadmap":"ArithmeticLocallySymmetricSpaces","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer ALS.F","remaining":"embedding independence and Mostow conjugation in F.1, the invariant-forms comparison in F.5, and F.2-F.4, F.6-F.7","state":"partial"},{"id":"Layer ALS.0","remaining":"Cartan existence and conjugacy, X^G with split centre, X_K and its geometry, adelic neatness, Taylor-Wiles levels K_0(Q), K_1(Q), orientation","state":"partial"},{"id":"Layer ALS.1","state":"untouched"},{"id":"Layer ALS.2","state":"untouched"},{"id":"Layer ALS.3","state":"untouched"},{"id":"Layer ALS.4","state":"untouched"},{"id":"Layer ALS.5a","state":"untouched"},{"id":"Layer ALS.5b","state":"untouched"},{"id":"Layer ALS.6","state":"untouched"}],"readme_sha":"7ff263edbbae9dce741c299b55c11c5a5a0d7f4d25d1ec895d1634cb53d32bd3","roadmap":"ArithmeticLocallySymmetricSpaces","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: ArithmeticLocallySymmetricSpaces

This file documents the status of the ArithmeticLocallySymmetricSpaces roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has begun only in ALS.F and ALS.0, and both are partial. Cartan involutions, the Cartan decomposition of transpose-stable matrix groups, Lie algebra cochains, the local level subgroups and the matrix-group neatness criterion all exist. Nothing has started on the arithmetic quotients `X_K`, the Betti complexes or anything built on them (ALS.1 through ALS.6).

### Named results

- **Cartan involutions of transpose-stable groups**: inverse transpose is a Cartan involution of `GL_n`, and it restricts to one on every closed subgroup of `GL_n` that is stable under transpose (Milne, Example 1.17(b)) ([`isCartanInvolution_inverseTransposeCoordinateIso`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralLinear/CartanInvolution.html#TauCeti.GeneralLinear.isCartanInvolution_inverseTransposeCoordinateIso), [`isCartanInvolution_inverseTransposeQuotientIso`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralLinear/CartanInvolution/Subgroup.html#TauCeti.GeneralLinear.isCartanInvolution_inverseTransposeQuotientIso)).
- **The Cartan decomposition and contractibility of `G(ℝ)/K`**: for transpose-stable `G`, `K = G(ℝ) ∩ O(n)` is a maximal compact subgroup, and `G(ℝ)/K` is homeomorphic to the symmetric part of `Lie(G)`, so it is contractible ([`quotientHomeomorph`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Cartan/Closed/SymmetricSpace.html#TauCeti.FiniteCartanMatrixModel.quotientHomeomorph), [`contractibleSpace_quotient`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Cartan/Closed/SymmetricSpace.html#TauCeti.FiniteCartanMatrixModel.contractibleSpace_quotient)).
- **Relative cochains are `Hom_H(⋀ⁿ(L/H), M)`**: the relative Chevalley–Eilenberg complex is identified with invariant alternating maps on the quotient ([`relativeCochainsEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Cohomology/Relative/Basic.html#TauCeti.LieModule.Cohomology.relativeCochainsEquiv)).
- **Neatness from congruences at two primes**: a subgroup of `GL_n(A)`, with `A` a subring of a field, is neat if its reductions in two distinct characteristics `q` and `q′` are a `q`-group and a `q′`-group ([`isNeat_toLin_map_of_isPGroup`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Neat/TwoPrimes.html#TauCeti.isNeat_toLin_map_of_isPGroup)). The element `(1, 1; −3, −2)` [shows that one prime does not suffice](https://taucetiproject.org/docs/TauCeti/Examples/LinearAlgebra/Matrix/Neat.html#TauCeti.exists_mem_upperUnitriangularCongruenceSubgroup_three_not_isNeat).
- **The quotient `K₀/K₁` is `(R/I)ˣ`**: if `I` lies in the Jacobson radical and `n ≥ 2`, the normalized determinant identifies the projective line-stabilizer level modulo the image of `K₁(I)` with `(R/I)ˣ`. Over `O_v` this is `K₀(v)/K₁(v) ≅ k_v^×` ([`quotientEquiv`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/ProjGenLinGroup/LineCongruence.html#TauCeti.ProjLineCongruenceSubgroup.quotientEquiv)).

### Notable definitions and infrastructure

- [`IsCartanInvolution`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/CartanInvolution.html#TauCeti.IsCartanInvolution): the ALS.0.1 predicate, defined on coordinate Hopf algebras by compactness of the twisted real points. It passes to stable closed subgroups and to products.
- **Real points of matrix groups as closed Lie subgroups**: the real points of a closed subgroup scheme of `GL_n` form a closed subgroup with finitely many components, and its Lie algebra is the algebraic one ([`linearLieSubalgebra_hopfIdealPointsSubgroup`](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/Subgroup/HopfIdeal.html#TauCeti.GeneralLinear.linearLieSubalgebra_hopfIdealPointsSubgroup)). This is the embedded core of ALS.F.1.
- **Congruence levels modulo an arbitrary ideal**: the upper-triangular and unitriangular levels ([`upperTriangularCongruenceSubgroup`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UpperTriangular/Congruence.html#TauCeti.upperTriangularCongruenceSubgroup)) give `Iw`, `Iw₁` and `Γ₀`. The line-stabilizer levels [`K_H(I)`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Block/LineCongruence.html#TauCeti.lineCongruenceSubgroupOf) give `K₀(v)`, `K₁(v)` and, for `n = 2`, the projective `Γ₁` and `Γ_p`.

### Roadmap coverage

ALS.F is partial:

- ALS.F.1 has the closed-subgroup, Lie algebra, finite-component and maximal-compact statements for transpose-stable embeddings.
- ALS.F.5 has the absolute and relative complexes, base change and degree zero.
- The index shows nothing for ALS.F.2–F.4 or F.6–F.7.

ALS.0 is partial:

- ALS.0.1 has the predicate and its `GL_n`, `SL_2`, product and transpose-stable cases.
- ALS.0.2, ALS.0.3 and ALS.0.5 hold only for transpose-stable matrix groups, without the split-centre correction.
- ALS.0.10 has all of its local levels: `Iw`, `Iw₁`, `Γ₀`, `Γ₁`, `Γ_p`, and `K₀(v) ⊃ K₁(v)` with its quotient. The global Taylor–Wiles levels are missing.
- ALS.0.11 holds for subgroups of `GL_n(A)`, not for adelic levels.
- ALS.0.4, ALS.0.6–0.9 and ALS.0.12–0.13 show nothing.

ALS.1, ALS.2, ALS.3, ALS.4, ALS.5a, ALS.5b and ALS.6 are untouched.

## The frontier

- **Taylor–Wiles levels (ALS.0.10)**: assemble `K₀(Q) ⊃ K₁(Q)` and `K_Δ(Q)` over a finite set `Q` of places, with quotient `∏_{v∈Q} k_v^×`, from the local `K₀(v)/K₁(v) ≅ k_v^×` now available. This also needs the roadmap's checks (the `(3, 1; 8, 3)` example, strictness of `Γ₁ ⊂ Γ_p` over `ZMod 7`) and the identification with parahoric group schemes.
- **Adelic neatness at two places (ALS.0.11)**: restate the matrix criterion for compact open `K = ∏_v K_v` of a group with a faithful representation, then prove the adjoint `PGL_2` level `K(5)K(13)` that ALS.0.13 relies on. The index has neat points of Hopf algebras tested in one faithful representation, but not this adelic statement.
- **Existence and conjugacy of Cartan involutions (ALS.0.1)**: for connected reductive real groups. The index has Mostow's lemma on Hermitian matrices, but not Mostow's conjugation into a transpose-stable embedding, which would reduce existence to the case already proved.
- **The symmetric space `X^G` with the split-centre correction (ALS.0.4–0.5)**: quotient `G(ℝ)/K` by `A_∞`, using the contractibility already proved. This needs the split central torus `A_G` from AdelicAlgebraicGroups.
- **Finishing ALS.F.1 and ALS.F.5**: show that the Lie group structure does not depend on the embedding, prove conjugacy of maximal compact subgroups beyond `GL_n`, and compare `H`-invariant forms on `H/K` with `C^•(𝔥, K; W)`.
