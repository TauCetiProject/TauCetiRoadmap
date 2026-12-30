<!--tauceti-status:v1 {"roadmap":"ArithmeticLocallySymmetricSpaces","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer ALS.F","remaining":"embedding independence in F.1, the invariant-forms comparison in F.5, automorphic forms in F.6 beyond Z(g)-finiteness, and F.2-F.4, F.7","state":"partial"},{"id":"Layer ALS.0","remaining":"Cartan existence and conjugacy, X^G for general A_infinity, X_K and its geometry (0.6-0.9), PGL_n Taylor-Wiles levels, orientation (0.12) and ALS.0.13","state":"partial"},{"id":"Layer ALS.1","state":"untouched"},{"id":"Layer ALS.2","state":"untouched"},{"id":"Layer ALS.3","state":"untouched"},{"id":"Layer ALS.4","state":"untouched"},{"id":"Layer ALS.5a","state":"untouched"},{"id":"Layer ALS.5b","state":"untouched"},{"id":"Layer ALS.6","state":"untouched"}],"readme_sha":"ff0b09cda75097ae7342b53409d366289f4f64cc6f1452e179aa88f9a52d5a9d","roadmap":"ArithmeticLocallySymmetricSpaces","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: ArithmeticLocallySymmetricSpaces

This file documents the status of the ArithmeticLocallySymmetricSpaces roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work exists only in ALS.F and ALS.0, and both are partial. The matrix-group side of ALS.0 is largely in place: Cartan involutions, the symmetric space `G(ℝ)/K·ℝ_{>0}` and its contractibility, the standard and Taylor–Wiles levels with their `Γ_p` checks, and the two-place neatness criterion for adelic levels. Nothing has started on the arithmetic quotient `X_K`, or on anything built on it (ALS.1 through ALS.6).

### Named results

- **Cartan involutions of transpose-stable groups**: inverse transpose is a Cartan involution of `GL_n`, and it restricts to one on every transpose-stable closed subgroup ([`isCartanInvolution_inverseTransposeQuotientIso`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralLinear/CartanInvolution/Subgroup.html#TauCeti.GeneralLinear.isCartanInvolution_inverseTransposeQuotientIso)). The predicate itself is [`IsCartanInvolution`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/CartanInvolution.html#TauCeti.IsCartanInvolution).
- **The symmetric space is a vector space**: for transpose-stable `G`, `G(ℝ)/K` is homeomorphic to the symmetric part of `Lie(G)` ([`contractibleSpace_quotient`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Cartan/Closed/SymmetricSpace.html#TauCeti.FiniteCartanMatrixModel.contractibleSpace_quotient)). If `G` contains the positive scalars, the split-centre-corrected quotient `G(ℝ)/K·ℝ_{>0}` is homeomorphic to its traceless part ([`similitudeQuotientHomeomorph`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Cartan/Closed/SymmetricSpace/Conformal.html#TauCeti.FiniteCartanMatrixModel.similitudeQuotientHomeomorph)). Both quotients are contractible.
- **The upper half-plane is the symmetric space of `GL(2, ℝ)`**: the orbit map `g ↦ g·i` induces an equivariant homeomorphism `GL(2, ℝ)/ℝ^×·O(2) ≅ ℍ` ([`symmetricSpaceHomeomorph`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/SymmetricSpace.html#TauCeti.UpperHalfPlane.symmetricSpaceHomeomorph)).
- **Neatness from two places of distinct residue characteristic**: suppose a level is pro-`q` at one place and pro-`q′` at another, with `q ≠ q′`, in a faithful representation. Then the level is neat ([`isNeatLevel_of_isPGroup`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/AdelicPoints/NeatLevel/Basic.html#TauCeti.AdelicPoints.isNeatLevel_of_isPGroup)), and it is adelically neat in the sense of Boxer–Calegari–Gee–Pilloni ([`isAdelicallyNeatSubgroup_of_isPGroup`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/AdelicPoints/Neat.html#TauCeti.AdelicPoints.isAdelicallyNeatSubgroup_of_isPGroup)). One prime does not suffice.
- **The Taylor–Wiles quotient `K₀(Q)/K₁(Q) ≅ ∏_{v∈Q} k_vˣ`**: this is the normalized determinant, for levels of `GL_n` over the finite adeles with `n ≥ 2` ([`quotientEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/FiniteAdeleRing/CongruenceLevel/TaylorWiles.html#IsDedekindDomain.FiniteAdeleRing.TaylorWilesLevel.quotientEquiv)). Locally, [`[Γ_p(v) : Γ₁(v)]` is the `p`-part of `q_v − 1`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/ProjGenLinGroup/LineCongruence.html#TauCeti.relIndex_projLineCongruenceSubgroupOf_bot_primaryComponent_of_isMaximal).

### Notable definitions and infrastructure

- **Real points of matrix groups as closed Lie subgroups**: the real points of a closed subgroup scheme of `GL_n` form a closed subgroup with finitely many components, and its Lie algebra is the algebraic one ([`linearLieSubalgebra_hopfIdealPointsSubgroup`](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/Subgroup/HopfIdeal.html#TauCeti.GeneralLinear.linearLieSubalgebra_hopfIdealPointsSubgroup)). This is the embedded core of ALS.F.1.
- **Relative Lie algebra cochains**: the relative Chevalley–Eilenberg complex is identified with `Hom_H(⋀ⁿ(L/H), M)` ([`relativeCochainsEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Cohomology/Relative/Basic.html#TauCeti.LieModule.Cohomology.relativeCochainsEquiv)). This is the algebraic side of ALS.F.5.
- **Line-stabilizer levels**: [`K_H(I)`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Block/LineCongruence.html#TauCeti.lineCongruenceSubgroupOf) and their adelic versions [`K_H(Q)`](https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/FiniteAdeleRing/CongruenceLevel/TaylorWiles.html#IsDedekindDomain.FiniteAdeleRing.taylorWilesLevelOf) give `Γ₀`, `Γ₁`, `Γ_p` and `K₀(Q) ⊃ K_Δ(Q) ⊃ K₁(Q)` in one family, and the level determines `H`.

### Roadmap coverage

**ALS.F is partial.**

- ALS.F.1 has the closed-subgroup, Lie algebra, finite-component and maximal-compact statements for transpose-stable embeddings. Independence of the embedding is missing.
- ALS.F.5 has the absolute and relative complexes.
- ALS.F.6 has only the `Z(𝔤)`-finiteness predicate [`IsCenterFinite`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/UniversalEnveloping/InfinitesimalCharacter/CenterFinite.html#TauCeti.UniversalEnvelopingAlgebra.IsCenterFinite).
- The index shows nothing for ALS.F.2–F.4 or F.7.

**ALS.0 is partial.**

- ALS.0.1–0.3 and ALS.0.5 hold for transpose-stable matrix groups.
- ALS.0.4 has `G(ℝ)/K·ℝ_{>0}` and the `GL_{2,ℚ}` check, but not `X^G` for general `A_∞`.
- ALS.0.10 is complete locally, and its Taylor–Wiles levels are stated for `GL_n` rather than `PGL_n`.
- ALS.0.11 is done, with the roadmap's `PGL_2` check `K(5)K(13)` proved in matrix form.
- ALS.0.6–0.9, ALS.0.12 and the rest of ALS.0.13 show nothing, and neither do `Y_0(Q)`, `Y_1(Q)` and `Y_Δ(Q)`.

**ALS.1–ALS.6 are untouched.**

## The frontier

- **The arithmetic quotient `X_K` (ALS.0.6–0.9)**: define `G(F)\(X^G × G(𝔸^∞)/K)`, decompose it into finitely many `Γ\X^G`, and prove proper discontinuity and the `K(Γ, 1)` property at neat level. The neatness input is ready. Every later layer, as well as ALS.0.12–0.13 and the Taylor–Wiles spaces, waits on this.
- **`X^G` in general (ALS.0.4)**: replace the positive scalars by `A_∞`, the split part of the centre of `Res_{F/ℚ} G`. Then prove the dimension formula and the `GL_1` and `SL_2` checks.
- **Taylor–Wiles levels for `PGL_n` (ALS.0.10)**: transport the adelic `GL_n` levels and their quotient `Δ_Q` to `PGL_n`, where the roadmap states them.
- **Existence and conjugacy of Cartan involutions (ALS.0.1)**: Mostow's conjugation into a transpose-stable embedding would reduce general connected reductive groups to the case already proved. The index shows nothing for it.
- **Finishing ALS.F.1 and ALS.F.5**: prove that the Lie group structure is independent of the embedding. Compare `H`-invariant forms on `H/K` with `C^•(𝔥, K; W)`.
