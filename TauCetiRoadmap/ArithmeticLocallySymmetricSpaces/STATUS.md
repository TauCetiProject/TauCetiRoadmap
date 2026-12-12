<!--tauceti-status:v1 {"roadmap":"ArithmeticLocallySymmetricSpaces","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer ALS.F","remaining":"embedding independence and Mostow conjugation in F.1, the invariant-forms comparison in F.5, and F.2-F.4, F.6-F.7","state":"partial"},{"id":"Layer ALS.0","remaining":"Cartan existence and conjugacy, the split-centre X^G, X_K and its geometry, adelic neatness in 0.11, projective and Taylor-Wiles levels","state":"partial"},{"id":"Layer ALS.1","state":"untouched"},{"id":"Layer ALS.2","state":"untouched"},{"id":"Layer ALS.3","state":"untouched"},{"id":"Layer ALS.4","state":"untouched"},{"id":"Layer ALS.5a","state":"untouched"},{"id":"Layer ALS.5b","state":"untouched"},{"id":"Layer ALS.6","state":"untouched"}],"readme_sha":"8730c6c7aa64686efcb188f48fcbbd85c76432521791a0495252be2b6e50f860","roadmap":"ArithmeticLocallySymmetricSpaces","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: ArithmeticLocallySymmetricSpaces

This file documents the status of the ArithmeticLocallySymmetricSpaces roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the opening of the roadmap has begun, in ALS.F and ALS.0. What exists: Cartan involutions, the Cartan decomposition of transpose-stable matrix groups, Lie algebra cochains, congruence and Iwahori levels, and the two-prime neatness criterion for matrix groups. Nothing has started on the arithmetic quotients `X_K`, the Betti complexes or anything built on them (ALS.1 through ALS.6).

### Named results

- **Cartan involutions of transpose-stable groups** — inverse transpose is a Cartan involution of `GL_n`, and it restricts to one on every closed subgroup of `GL_n` that is stable under transpose (Milne, Example 1.17(b)). Its fixed points are the orthogonal points ([`isCartanInvolution_inverseTransposeCoordinateIso`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralLinear/CartanInvolution.html#TauCeti.GeneralLinear.isCartanInvolution_inverseTransposeCoordinateIso), [`isCartanInvolution_inverseTransposeQuotientIso`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralLinear/CartanInvolution/Subgroup.html#TauCeti.GeneralLinear.isCartanInvolution_inverseTransposeQuotientIso)).
- **Cartan involutions of a product** — `θ₁ × θ₂` is a Cartan involution exactly when both factors are ([`isCartanInvolution_tensorProductCongr_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/CartanInvolution.html#TauCeti.isCartanInvolution_tensorProductCongr_iff)).
- **The Cartan decomposition and contractibility of `G(ℝ)/K`** — for transpose-stable `G`, `K = G(ℝ) ∩ O(n)` is a maximal compact subgroup that meets every component. `G(ℝ)/K` is homeomorphic to the symmetric part of `Lie(G)`, so it is contractible ([`quotientHomeomorph`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Cartan/Closed/SymmetricSpace.html#TauCeti.FiniteCartanMatrixModel.quotientHomeomorph), [`contractibleSpace_quotient`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Cartan/Closed/SymmetricSpace.html#TauCeti.FiniteCartanMatrixModel.contractibleSpace_quotient)).
- **Relative cochains are `Hom_H(⋀ⁿ(L/H), M)`** — the relative Chevalley–Eilenberg complex is identified with invariant alternating maps on the quotient, and its `H⁰` with the invariants ([`relativeCochainsEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Cohomology/Relative/Basic.html#TauCeti.LieModule.Cohomology.relativeCochainsEquiv)).
- **Neatness from congruences at two primes** — take a subgroup of `GL_n(A)`, for `A` a subring of a field. If its reductions in two distinct prime characteristics `q` and `q′` are a `q`-group and a `q′`-group, the subgroup is neat ([`isNeat_toLin_map_of_isPGroup`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Neat/TwoPrimes.html#TauCeti.isNeat_toLin_map_of_isPGroup)). In particular, elements of `GL_n(ℤ)` that are unitriangular modulo 2 and modulo 3 are [neat](https://taucetiproject.org/docs/TauCeti/Examples/LinearAlgebra/Matrix/Neat.html#TauCeti.isNeat_toLin_map_of_mem_upperUnitriangularCongruenceSubgroup_two_three). The element `(1, 1; −3, −2)` [shows that one prime does not suffice](https://taucetiproject.org/docs/TauCeti/Examples/LinearAlgebra/Matrix/Neat.html#TauCeti.exists_mem_upperUnitriangularCongruenceSubgroup_three_not_isNeat).

### Notable definitions and infrastructure

- [`IsCartanInvolution`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/CartanInvolution.html#TauCeti.IsCartanInvolution) — the ALS.0.1 predicate. It is defined on coordinate Hopf algebras by compactness of the [twisted real points](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/CartanInvolution.html#TauCeti.twistedRealPoints), and it passes to stable closed subgroups ([`IsCartanInvolution.quotient`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/CartanInvolution/Quotient.html#TauCeti.IsCartanInvolution.quotient)).
- **Real points of matrix groups as closed Lie subgroups** — the real points of a closed subgroup scheme of `GL_n` form a [closed subgroup](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralLinear/HopfIdealPoints/Topology.html#TauCeti.GeneralLinear.isClosed_hopfIdealPointsSubgroup) with finitely many components. Its Lie algebra is the algebraic one ([`linearLieSubalgebra_hopfIdealPointsSubgroup`](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/Subgroup/HopfIdeal.html#TauCeti.GeneralLinear.linearLieSubalgebra_hopfIdealPointsSubgroup)). This is the embedded core of ALS.F.1.
- [`upperTriangularCongruenceSubgroup`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UpperTriangular/Congruence.html#TauCeti.upperTriangularCongruenceSubgroup) — congruence levels modulo any ideal, with their indices and diagonal quotients. They recover `Γ₀(N)` in `SL_2(ℤ)` and the Iwahori subgroup of `GL_2(ℤ_p)`, of [index `p + 1`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/GeneralLinearGroup/Iwahori.html#TauCeti.index_iwahori_fin_two_padicInt).

### Roadmap coverage

ALS.F is partial:

- ALS.F.1 has the closed-subgroup, Lie algebra, finite-component and maximal-compact statements for transpose-stable embeddings. Still missing: independence of the embedding, Mostow conjugation into a transpose-stable embedding, and conjugacy of maximal compact subgroups.
- ALS.F.5 has the absolute and relative complexes, base change and degree zero, but not the invariant-forms comparison.
- ALS.F.2–F.4 and F.6–F.7 show nothing in the evidence.

ALS.0 is partial:

- ALS.0.1 has the predicate and its `GL_n`, `SL_2`, product and transpose-stable cases, but not existence, conjugacy or the Killing-form criterion.
- ALS.0.3 and ALS.0.5 hold only for transpose-stable matrix groups and without the split-centre correction.
- ALS.0.10 has `Iw`, `Iw₁` and `Γ₀`, but not the projective `Γ₁`, `Γ_p` or Taylor–Wiles levels.
- ALS.0.11 has its eigenvalue argument and both `GL_n` checks for subgroups of `GL_n(A)`. It does not have the adelic statement for levels `K = ∏_v K_v` or the `PGL_2` check.
- ALS.0.4, ALS.0.6–0.9 and ALS.0.12–0.13 are untouched.

ALS.1, ALS.2, ALS.3, ALS.4, ALS.5a, ALS.5b and ALS.6 are untouched.

## The frontier

- **Existence and conjugacy of Cartan involutions (ALS.0.1)** — these are the two `sorry`-stated targets in `Suggested.lean`, for connected reductive real groups. Conjugating into a transpose-stable embedding (Mostow) would reduce existence to the transpose-stable case already proved.
- **Adelic neatness at two places (ALS.0.11)** — restate the matrix criterion for compact open `K = ∏_v K_v` of a group with a faithful representation, measured by AdelicAlgebraicGroups §4.3's neat-level predicate. Then do the adjoint `PGL_2` level `K(5)K(13)` that ALS.0.13 relies on.
- **The symmetric space `X^G` with the split-centre correction (ALS.0.4–0.5)** — also quotient `G(ℝ)/K` by `A_∞`, using the contractibility now available for `G(ℝ)/K`. This needs the split central torus `A_G` from AdelicAlgebraicGroups.
- **Finishing ALS.F.1 and ALS.F.5** — show that the Lie group structure on `G(ℝ)` does not depend on the embedding, and prove conjugacy of maximal compact subgroups. Also compare `H`-invariant forms on `H/K` with `C^•(𝔥, K; W)`, which needs differential forms on homogeneous spaces from DifferentialGeometry.
- **The remaining level subgroups (ALS.0.10)** — the projective `Γ₁(v^c)` and `Γ_p(v^c)` in `PGL_2(O_v)` and the Taylor–Wiles levels `K_0(Q) ⊃ K_1(Q)`, building on the existing congruence subgroups.
