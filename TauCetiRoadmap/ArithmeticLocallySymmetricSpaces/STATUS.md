<!--tauceti-status:v1 {"roadmap":"ArithmeticLocallySymmetricSpaces","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer ALS.F","remaining":"embedding independence and Mostow conjugation in F.1, the invariant-forms comparison in F.5, and F.2-F.4, F.6-F.7","state":"partial"},{"id":"Layer ALS.0","remaining":"Cartan existence and conjugacy, X^G with split centre, X_K and its geometry, adelic neatness, PGL_n Taylor-Wiles levels, Gamma_p checks, orientation and ALS.0.13","state":"partial"},{"id":"Layer ALS.1","state":"untouched"},{"id":"Layer ALS.2","state":"untouched"},{"id":"Layer ALS.3","state":"untouched"},{"id":"Layer ALS.4","state":"untouched"},{"id":"Layer ALS.5a","state":"untouched"},{"id":"Layer ALS.5b","state":"untouched"},{"id":"Layer ALS.6","state":"untouched"}],"readme_sha":"ff0b09cda75097ae7342b53409d366289f4f64cc6f1452e179aa88f9a52d5a9d","roadmap":"ArithmeticLocallySymmetricSpaces","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: ArithmeticLocallySymmetricSpaces

This file documents the status of the ArithmeticLocallySymmetricSpaces roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has started only in ALS.F and ALS.0, and both are partial. The following exist: Cartan involutions and the Cartan decomposition of transpose-stable matrix groups, Lie algebra cochains, the standard level subgroups up to the global Taylor–Wiles levels, and the two-prime neatness criterion for `GL_n` and for adjoint `PGL_n`. Nothing has started on the arithmetic quotients `X_K`, the Betti complexes, or anything built on them (ALS.1 through ALS.6).

### Named results

- **Cartan involutions of transpose-stable groups**: inverse transpose is a Cartan involution of `GL_n`, and it restricts to one on every closed subgroup of `GL_n` that is stable under transpose (Milne, Example 1.17(b)) ([`isCartanInvolution_inverseTransposeCoordinateIso`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralLinear/CartanInvolution.html#TauCeti.GeneralLinear.isCartanInvolution_inverseTransposeCoordinateIso), [`isCartanInvolution_inverseTransposeQuotientIso`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralLinear/CartanInvolution/Subgroup.html#TauCeti.GeneralLinear.isCartanInvolution_inverseTransposeQuotientIso)).
- **The Cartan decomposition and contractibility of `G(ℝ)/K`**: for transpose-stable `G`, `K = G(ℝ) ∩ O(n)` is a maximal compact subgroup. `G(ℝ)/K` is homeomorphic to the symmetric part of `Lie(G)`, so it is contractible ([`contractibleSpace_quotient`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Cartan/Closed/SymmetricSpace.html#TauCeti.FiniteCartanMatrixModel.contractibleSpace_quotient)).
- **Neatness from congruences at two primes**: let `A` be a subring of a field. A subgroup of `GL_n(A)` is neat if its reductions in two distinct characteristics `q` and `q′` are a `q`-group and a `q′`-group ([`isNeat_toLin_map_of_isPGroup`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Neat/TwoPrimes.html#TauCeti.isNeat_toLin_map_of_isPGroup)). The same holds for a subgroup of `PGL_n(A)` acting on `M_n` by conjugation ([`isNeat_ofLinearEquiv_innerAut_map_of_isPGroup`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Neat/InnerAut.html#TauCeti.isNeat_ofLinearEquiv_innerAut_map_of_isPGroup)). One prime does not suffice in either case.
- **The Taylor–Wiles quotient `K₀(Q)/K₁(Q) ≅ ∏_{v∈Q} k_vˣ`**: suppose a subgroup `U` of `GL_n` over the finite adeles contains `∏_{v∈Q} GL_n(𝒪_v)`, and `n ≥ 2`. Then the normalized determinant identifies the quotient of the Taylor–Wiles level by `K₁(Q)` with the product of the residue-field unit groups ([`quotientEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/FiniteAdeleRing/CongruenceLevel/TaylorWiles.html#IsDedekindDomain.FiniteAdeleRing.TaylorWilesLevel.quotientEquiv)). The local case is [`K₀(v)/K₁(v) ≅ k_vˣ`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/ProjGenLinGroup/LineCongruence.html#TauCeti.ProjLineCongruenceSubgroup.quotientEquiv).
- **Relative cochains are `Hom_H(⋀ⁿ(L/H), M)`**: the relative Chevalley–Eilenberg complex is identified with invariant alternating maps on the quotient ([`relativeCochainsEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Cohomology/Relative/Basic.html#TauCeti.LieModule.Cohomology.relativeCochainsEquiv)).

### Notable definitions and infrastructure

- [`IsCartanInvolution`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/CartanInvolution.html#TauCeti.IsCartanInvolution): the ALS.0.1 predicate, defined by compactness of the twisted real points. It passes to stable closed subgroups and to products.
- **Real points of matrix groups as closed Lie subgroups**: the real points of a closed subgroup scheme of `GL_n` form a closed subgroup with finitely many components, and its Lie algebra is the algebraic one ([`linearLieSubalgebra_hopfIdealPointsSubgroup`](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/Subgroup/HopfIdeal.html#TauCeti.GeneralLinear.linearLieSubalgebra_hopfIdealPointsSubgroup)). This is the embedded core of ALS.F.1.
- **Congruence and Taylor–Wiles levels**: congruence subgroups modulo an arbitrary ideal give `Iw`, `Iw₁`, `Γ₀`, `Γ₁` and `Γ_p`. The line-stabilizer levels [`K_H(I)`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Block/LineCongruence.html#TauCeti.lineCongruenceSubgroupOf) assemble into the adelic levels [`K_H(Q)`](https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/FiniteAdeleRing/CongruenceLevel/TaylorWiles.html#IsDedekindDomain.FiniteAdeleRing.taylorWilesLevelOf). These give the roadmap's `K₀(Q) ⊃ K_Δ(Q) ⊃ K₁(Q)`, and `[K_H(Q) : K₁(Q)] = |H|`.

### Roadmap coverage

ALS.F is partial:

- ALS.F.1 has the closed-subgroup, Lie algebra, finite-component and maximal-compact statements for transpose-stable embeddings.
- ALS.F.5 has the absolute and relative complexes, base change and degree zero.
- The index shows nothing for ALS.F.2–F.4 or F.6–F.7.

ALS.0 is partial:

- ALS.0.1 has the predicate and its `GL_n`, `SL_2`, product and transpose-stable cases.
- ALS.0.2, ALS.0.3 and ALS.0.5 hold only for transpose-stable matrix groups, without the split-centre correction.
- ALS.0.10 has its local levels and the global Taylor–Wiles levels with quotient `Δ_Q`, stated for `GL_n` rather than `PGL_n`. Still missing are the `Γ_p` index checks and the spaces `Y_0(Q)`, `Y_1(Q)` and `Y_Δ(Q)`, which need `X_K`.
- ALS.0.11 holds for subgroups of `GL_n(A)` and of adjoint `PGL_n(A)`, but not yet for adelic levels.
- ALS.0.13 has only its neatness check.
- ALS.0.4, ALS.0.6–0.9 and ALS.0.12 show nothing.

ALS.1, ALS.2, ALS.3, ALS.4, ALS.5a, ALS.5b and ALS.6 are untouched.

## The frontier

- **Adelic neatness at two places (ALS.0.11)**: derive the statement for a compact open `K = ∏_v K_v` from the matrix cases already proved. The index now has the adelic [`IsNeatLevel`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/AdelicPoints/NeatLevel.html#TauCeti.AdelicPoints.IsNeatLevel) predicate this should target, but no two-place criterion for it.
- **Finishing ALS.0.10**: transport the Taylor–Wiles levels from `GL_n` to `PGL_n`, where the roadmap states them. Prove the `Γ_p` checks: `[Γ_p(v) : Γ_1(v)]` is the `p`-primary part of `q_v − 1`, with the `ZMod 5` and `ZMod 7` witnesses.
- **Existence and conjugacy of Cartan involutions (ALS.0.1)**: for connected reductive real groups. The index has Cartan involutions of Lie algebras, but not Mostow's conjugation into a transpose-stable embedding. That conjugation would reduce existence to the case already proved.
- **The symmetric space `X^G` and `X_K` (ALS.0.4–0.9)**: quotient `G(ℝ)/K` by `A_∞`, using the contractibility already proved. Then build `X_K`, on which ALS.0.12–0.13, the Taylor–Wiles spaces and every later layer wait.
- **Finishing ALS.F.1 and ALS.F.5**: show that the Lie group structure does not depend on the embedding. Prove conjugacy of maximal compact subgroups beyond `GL_n`. Compare `H`-invariant forms on `H/K` with `C^•(𝔥, K; W)`.
