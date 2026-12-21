<!--tauceti-status:v1 {"roadmap":"ArithmeticLocallySymmetricSpaces","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer ALS.F","remaining":"embedding independence and Mostow conjugation in F.1, the invariant-forms comparison in F.5, and F.2-F.4, F.6-F.7","state":"partial"},{"id":"Layer ALS.0","remaining":"Cartan existence and conjugacy, X^G with split centre, X_K and its geometry, adelic neatness, Taylor-Wiles levels, orientation and ALS.0.13","state":"partial"},{"id":"Layer ALS.1","state":"untouched"},{"id":"Layer ALS.2","state":"untouched"},{"id":"Layer ALS.3","state":"untouched"},{"id":"Layer ALS.4","state":"untouched"},{"id":"Layer ALS.5a","state":"untouched"},{"id":"Layer ALS.5b","state":"untouched"},{"id":"Layer ALS.6","state":"untouched"}],"readme_sha":"942239315b708b0741e32bdcb682c28354afb9087404bd9aa2dda942a0d46927","roadmap":"ArithmeticLocallySymmetricSpaces","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: ArithmeticLocallySymmetricSpaces

This file documents the status of the ArithmeticLocallySymmetricSpaces roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has started only in ALS.F and ALS.0, and both are partial. The following exist: Cartan involutions, the Cartan decomposition of transpose-stable matrix groups, Lie algebra cochains, the local level subgroups, and the two-prime neatness criterion for `GL_n` and for adjoint `PGL_n`. Nothing has started on the arithmetic quotients `X_K`, the Betti complexes, or anything built on them (ALS.1 through ALS.6).

### Named results

- **Cartan involutions of transpose-stable groups**: inverse transpose is a Cartan involution of `GL_n`, and it restricts to one on every closed subgroup of `GL_n` that is stable under transpose (Milne, Example 1.17(b)) ([`isCartanInvolution_inverseTransposeCoordinateIso`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralLinear/CartanInvolution.html#TauCeti.GeneralLinear.isCartanInvolution_inverseTransposeCoordinateIso), [`isCartanInvolution_inverseTransposeQuotientIso`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralLinear/CartanInvolution/Subgroup.html#TauCeti.GeneralLinear.isCartanInvolution_inverseTransposeQuotientIso)).
- **The Cartan decomposition and contractibility of `G(ℝ)/K`**: for transpose-stable `G`, `K = G(ℝ) ∩ O(n)` is a maximal compact subgroup. `G(ℝ)/K` is homeomorphic to the symmetric part of `Lie(G)`, so it is contractible ([`quotientHomeomorph`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Cartan/Closed/SymmetricSpace.html#TauCeti.FiniteCartanMatrixModel.quotientHomeomorph), [`contractibleSpace_quotient`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Cartan/Closed/SymmetricSpace.html#TauCeti.FiniteCartanMatrixModel.contractibleSpace_quotient)).
- **Neatness from congruences at two primes**: let `A` be a subring of a field. A subgroup of `GL_n(A)` is neat if its reductions in two distinct characteristics `q` and `q′` are a `q`-group and a `q′`-group ([`isNeat_toLin_map_of_isPGroup`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Neat/TwoPrimes.html#TauCeti.isNeat_toLin_map_of_isPGroup)). The same holds for a subgroup of `PGL_n(A)` acting by conjugation on `M_n` ([`isNeat_ofLinearEquiv_innerAut_map_of_isPGroup`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Neat/InnerAut.html#TauCeti.isNeat_ofLinearEquiv_innerAut_map_of_isPGroup)). In both settings, examples show that one prime does not suffice.
- **The quotient `K₀/K₁` is `(R/I)ˣ`**: suppose `I` lies in the Jacobson radical and `n ≥ 2`. Then the normalized determinant identifies the projective line-stabilizer level, modulo the image of `K₁(I)`, with `(R/I)ˣ`. Over `O_v` this is `K₀(v)/K₁(v) ≅ k_v^×` ([`quotientEquiv`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/ProjGenLinGroup/LineCongruence.html#TauCeti.ProjLineCongruenceSubgroup.quotientEquiv)).
- **Relative cochains are `Hom_H(⋀ⁿ(L/H), M)`**: the relative Chevalley–Eilenberg complex is identified with invariant alternating maps on the quotient ([`relativeCochainsEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Cohomology/Relative/Basic.html#TauCeti.LieModule.Cohomology.relativeCochainsEquiv)).

### Notable definitions and infrastructure

- [`IsCartanInvolution`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/CartanInvolution.html#TauCeti.IsCartanInvolution): the ALS.0.1 predicate, defined on coordinate Hopf algebras by compactness of the twisted real points. It passes to stable closed subgroups and to products.
- **Real points of matrix groups as closed Lie subgroups**: the real points of a closed subgroup scheme of `GL_n` form a closed subgroup with finitely many components, and its Lie algebra is the algebraic one ([`linearLieSubalgebra_hopfIdealPointsSubgroup`](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/Subgroup/HopfIdeal.html#TauCeti.GeneralLinear.linearLieSubalgebra_hopfIdealPointsSubgroup)). This is the embedded core of ALS.F.1.
- **Congruence levels modulo an arbitrary ideal**: the upper-triangular and unitriangular levels ([`upperTriangularCongruenceSubgroup`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UpperTriangular/Congruence.html#TauCeti.upperTriangularCongruenceSubgroup)) give `Iw`, `Iw₁` and `Γ₀`. The line-stabilizer levels [`K_H(I)`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Block/LineCongruence.html#TauCeti.lineCongruenceSubgroupOf) give `K₀(v)` and `K₁(v)`, and for `n = 2` the projective `Γ₁` and `Γ_p`.

### Roadmap coverage

ALS.F is partial:

- ALS.F.1 has the closed-subgroup, Lie algebra, finite-component and maximal-compact statements for transpose-stable embeddings.
- ALS.F.5 has the absolute and relative complexes, base change and degree zero.
- The index shows nothing for ALS.F.2–F.4 or F.6–F.7.

ALS.0 is partial:

- ALS.0.1 has the predicate and its `GL_n`, `SL_2`, product and transpose-stable cases.
- ALS.0.2, ALS.0.3 and ALS.0.5 hold only for transpose-stable matrix groups, without the split-centre correction.
- ALS.0.10 has all of its local levels and the quotient `K₀(v)/K₁(v)`. The global Taylor–Wiles levels are missing.
- ALS.0.11 holds for subgroups of `GL_n(A)` and of adjoint `PGL_n(A)`, and all three of its checks are proved for the rational points. Adelic levels are missing.
- ALS.0.13 has only its neatness check: [the class of `(57, 455; 455, 3632)` is neat](https://taucetiproject.org/docs/TauCeti/Examples/LinearAlgebra/Matrix/Neat.html#TauCeti.isNeat_ofLinearEquiv_innerAut_map_mk_fiveThirteen).
- ALS.0.4, ALS.0.6–0.9 and ALS.0.12 show nothing.

ALS.1, ALS.2, ALS.3, ALS.4, ALS.5a, ALS.5b and ALS.6 are untouched.

## The frontier

- **Adelic neatness at two places (ALS.0.11)**: both matrix cases the roadmap names, standard `GL_n` and adjoint `PGL_2`, are now proved. What remains is the statement for a compact open `K = ∏_v K_v` of a group with a faithful representation, derived from them. The `IsNeatLevel` in the index concerns signed frames for CM unitary groups and is not this statement.
- **Taylor–Wiles levels (ALS.0.10)**: assemble `K₀(Q) ⊃ K₁(Q)` and `K_Δ(Q)` over a finite set `Q` of places, with quotient `∏_{v∈Q} k_v^×`, from the local `K₀(v)/K₁(v) ≅ k_v^×`. The roadmap's `Γ_p` checks are also outstanding.
- **Existence and conjugacy of Cartan involutions (ALS.0.1)**: for connected reductive real groups. The index has Mostow's lemma on Hermitian matrices and Cartan involutions of Lie algebras, but not Mostow's conjugation into a transpose-stable embedding. That conjugation would reduce existence to the case already proved.
- **The symmetric space `X^G` with the split-centre correction (ALS.0.4–0.5)**: quotient `G(ℝ)/K` by `A_∞`, using the contractibility already proved. This needs the split central torus `A_G` from AdelicAlgebraicGroups, and it opens the way to `X_K` (ALS.0.6–0.9), on which ALS.0.12–0.13 wait.
- **Finishing ALS.F.1 and ALS.F.5**: show that the Lie group structure does not depend on the embedding. Prove conjugacy of maximal compact subgroups beyond `GL_n`. Compare `H`-invariant forms on `H/K` with `C^•(𝔥, K; W)`.
