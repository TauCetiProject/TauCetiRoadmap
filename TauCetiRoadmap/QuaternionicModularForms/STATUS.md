<!--tauceti-status:v1 {"roadmap":"QuaternionicModularForms","to_sha":"1bdd5e16ef6a897e8ad9b7de873fcd610f6d9515","ts":"2026-12-22T04:43:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"GL_1(D) structure, local split models, adelic levels in D_f^x, norm character, S_v coset, section independence, Sigma_1, quaternionic class sets","state":"partial"},{"id":"Layer 1","remaining":"algebraic coefficient modules L_{n,v}(R) and splitting actions (§1.3); tensoring over several places (§1.4)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"theta on forms with Hecke compatibility, the partial determinant identity and small-slope classicality","state":"partial"}],"readme_sha":"08f7048f2b8a292974169e7e56f4575a6a918a3d57bbfb85ca72b4d2a1f3b39f","roadmap":"QuaternionicModularForms","to_sha":"1bdd5e16ef6a897e8ad9b7de873fcd610f6d9515"}-->
# Status: QuaternionicModularForms

This file documents the status of the QuaternionicModularForms roadmap up until `1bdd5e1` (2026-12-22T04:43:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The local and group-theoretic foundations are well advanced: the abstract class-set refinement of §0.3 is complete, the GL₂ levels and Hecke certificates exist locally, and the analytic weight actions and Bol's identity are proved on Tate algebras. Layer 0, Layer 1 and Layer 5 are partial. Nothing yet builds spaces of quaternionic forms, so Layers 2–4 have not begun.

### Named results

- **Totally definite quaternion algebras are division algebras** — over a totally real field, a quaternion algebra that becomes Hamilton's quaternions at every real embedding [is a domain](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Definite.html#TauCeti.QuaternionAlgebra.isDomain_of_isTotallyDefinite) and carries a [division ring structure](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Definite.html#TauCeti.QuaternionAlgebra.divisionRingOfIsTotallyDefinite).
- **Positivity of the reduced norm** — in such an algebra, [every nonzero element has positive reduced norm](https://taucetiproject.org/docs/TauCeti/Algebra/Quaternion/Definite.html#TauCeti.QuaternionAlgebra.IsHamiltonAtAllRealEmbeddings.normForm_pos) at every real embedding. The proof works directly from the Hamilton condition, not from AdelicAlgebraicGroups §4.6.
- **The refined class number formula** — #(Γ\G/U′) is [the sum of #(Γ_x\U/U′)](https://taucetiproject.org/docs/TauCeti/GroupTheory/DoubleCoset/Refinement.html#DoubleCoset.natCard_quotient_eq_finsum) over the classes in Γ\G/U. For normal U′ each fibre is [the quotient of U/U′ by the image of Γ_x](https://taucetiproject.org/docs/TauCeti/GroupTheory/DoubleCoset/Normal.html#DoubleCoset.rightRelEquivFiberOfKer), and its size is the index of that image.
- **The `U_v` and `T_v` certificates** — at levels K₀ and K₁ the double coset of diag(π, 1) is [a disjoint union of right cosets indexed by residues](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level/DoubleCoset.html#TauCeti.GL2K0.doubleCoset_diagGL_eq_iUnion_rightCoset_lowerTriRep). At full level it [adds one more coset, that of diag(1, π)](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeRing/GLn/LowerTriCosets.html#TauCeti.doubleCoset_diagGL_eq_iUnion_rightCoset_lowerTriRep_union_rightCoset).
- **Bol's identity for slash actions** — in a coordinate of classical shape n, the (n+1)-st partial derivative [intertwines the slash action with that of the shifted weight](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/Moebius/Bol.html#TauCeti.MvPowerSeries.RestrictedAutomorphyFactor.iterate_restrictedPDeriv_slash). This is §5.1's analytic Bol identity, and [it also holds on residue discs](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/Theta.html#TauCeti.MvPowerSeries.AnalyticWeight.iterate_restrictedPDeriv_automorphyFactor_discSlash).

### Notable definitions and infrastructure

- [Analytic weights](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/WeightCharacter.html#TauCeti.MvPowerSeries.AnalyticWeight), [twisted by a determinant character](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/DeterminantTwist.html#TauCeti.MvPowerSeries.AnalyticWeight.twistedAutomorphyFactor), act through the [slash action on the unit Tate algebra](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/AutomorphyFactor.html#TauCeti.MvPowerSeries.RestrictedAutomorphyFactor.slash) and on [families of functions on residue discs](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/DiscSlash.html#TauCeti.MvPowerSeries.RestrictedAutomorphyFactor.discSlash). These are the coefficient modules on which Layer 2's forms will take values.
- The local levels K₀(I) and K₁(I) in GL₂(A) come with their reduction quotients, [ℙ¹(A/I)](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level.html#TauCeti.GL2K0.rightCosetEquiv) and [unimodular rows](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level.html#TauCeti.GL2K1.rightCosetEquiv), and with the local index [q^{t−1}(q+1)](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level/Index/Local.html#TauCeti.GL2K0.card_residueField_mul_index) in cleared-denominator form.
- The monoid [Σ₀(I)](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Sigma0/Basic.html#TauCeti.Matrix.sigma0Submonoid) of integral matrices with c ∈ I and d a unit acts on 𝒪 by Möbius maps. It is the monoid that the weight actions use.

### Roadmap coverage

**Layer 0** is partial. In §0.1, the division theorem and positivity of the reduced norm are done. The structure of GL₁(D) and the local integral models D_fˣ → GL₂(F_v) have not landed. In §0.2, the local levels, their indices, the reduction quotients and the normality of K₁ in K₀ are done over general rings. The adelic levels in D_fˣ and the norm character |nrd|_f and c(g) are missing. §0.3 is done for abstract groups but has not been specialised to quaternionic class sets. §0.4 has the `U_v` and `T_v` certificates and Σ₀. It lacks the central `S_v` coset, independence of the residue section, Σ₁(t) and the quaternionic transfer.

**Layer 1** is partial. The analytic weights (§1.1), the slash action (§1.2) and the disc stages at one place (§1.4) exist. §1.3's algebraic modules L_{n,v}(R), the actions through splittings of D, and the tensoring over several places were not found.

**Layer 5** is partial: §5.1 is done, but theta on forms, its Hecke relations, the determinant identity and classicality all need forms.

**Layers 2, 3 and 4** are untouched. The tree has nonarchimedean Fredholm and property-(Pr) libraries, but no quaternionic form spaces, Hecke operators on them, or Fredholm series of such operators.

## The frontier

- **Quaternionic class sets** — specialise the §0.3 refinement to G = D_fˣ and Γ = Dˣ to compute #Cl(U′) from Cl(U). This needs AdelicAlgebraicGroups §5.3's finite class sets.
- **Adelic levels and the norm character** — assemble U₀(𝔫) and U₁(𝔫) in D_fˣ from the existing local levels, prove that they are compact and open, and define |nrd|_f together with c(g) and c(Dˣ) = 1.
- **Finishing the §0.4 certificates** — the one-coset `S_v` decomposition, independence of the residue section, the submonoid Σ₁(t), and the transfer to quaternionic levels U₀(π^t) and U₁(π^t).
- **Local split models and algebraic coefficients** — the local component maps D_fˣ → GL₂(F_v) and the modules L_{n,v}(R) with their splitting actions (§§0.1, 1.3). The forms of Layer 2 take their coefficients here.
- **Spaces of quaternionic forms (Layer 2)** — the Banach spaces M(U, A_{κ,r}) over the existing weight actions. Every later layer depends on them, including theta on forms in §5.2.
