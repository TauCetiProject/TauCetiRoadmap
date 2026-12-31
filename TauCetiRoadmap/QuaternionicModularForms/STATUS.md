<!--tauceti-status:v1 {"roadmap":"QuaternionicModularForms","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"GL_1(D), local split models, adelic levels in D_f^x, norm character and c(g), quaternionic class sets, S_v coset, section independence, quaternionic transfer","state":"partial"},{"id":"Layer 1","remaining":"actions of D_f^x on L_n through splittings (§1.3); tensoring over several places (§1.4)","state":"partial"},{"id":"Layer 2","remaining":"specialise level forms to D_f^x; classical, analytic and overconvergent spaces (§2.2) and §§2.3-2.9","state":"partial"},{"id":"Layer 3","remaining":"named Hecke operators on quaternionic forms with relations and norm bounds (§3.1), compactness (§3.3), Hermitian adjoints (§3.5)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"theta on forms with Hecke compatibility, the determinant identity and small-slope classicality","state":"partial"}],"readme_sha":"08f7048f2b8a292974169e7e56f4575a6a918a3d57bbfb85ca72b4d2a1f3b39f","roadmap":"QuaternionicModularForms","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: QuaternionicModularForms

This file documents the status of the QuaternionicModularForms roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The local, group-theoretic and coefficient foundations are well advanced. The class-set refinement of §0.3 and the certificate calculus of §3.2 are proved for abstract groups. The analytic and algebraic weight actions exist, and Bol's identity is proved on Tate algebras. Layers 0, 1, 2, 3 and 5 are partial. The pieces exist but are not yet assembled into spaces of quaternionic forms on D_fˣ. Layer 4 has not begun.

### Named results

- **Totally definite quaternion algebras are division algebras.** Over a totally real field, a quaternion algebra that is Hamilton's quaternions at every real embedding [is a domain](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Definite.html#TauCeti.QuaternionAlgebra.isDomain_of_isTotallyDefinite) and carries a [division ring structure](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Definite.html#TauCeti.QuaternionAlgebra.divisionRingOfIsTotallyDefinite). Its reduced norm is [positive on nonzero elements](https://taucetiproject.org/docs/TauCeti/Algebra/Quaternion/Definite.html#TauCeti.QuaternionAlgebra.IsHamiltonAtAllRealEmbeddings.normForm_pos).
- **The refined class number formula.** #(Γ\G/U′) is [the sum of #(Γ_x\U/U′)](https://taucetiproject.org/docs/TauCeti/GroupTheory/DoubleCoset/Refinement.html#DoubleCoset.natCard_quotient_eq_finsum) over the classes in Γ\G/U. For normal U′, each fibre is [a quotient of U/U′](https://taucetiproject.org/docs/TauCeti/GroupTheory/DoubleCoset/Normal.html#DoubleCoset.rightRelEquivFiberOfKer).
- **The `U_v` and `T_v` coset decompositions.** At levels K₀ and K₁, the double coset of diag(π, 1) is [a disjoint union of right cosets indexed by residues](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level/DoubleCoset.html#TauCeti.GL2K0.doubleCoset_diagGL_eq_iUnion_rightCoset_lowerTriRep). At full level it [gains the coset of diag(1, π)](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeRing/GLn/LowerTriCosets.html#TauCeti.doubleCoset_diagGL_eq_iUnion_rightCoset_lowerTriRep_union_rightCoset).
- **Hecke operators through certificates.** Given a certificate, the Hecke operator at a representative is [an explicit sum of slashed values](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LevelForms/Certificate.html#HeckeCoset.Certificate.levelFormsHecke_apply_eq_sum), equivalently a finite block matrix of slash operators. On stabiliser invariants that operator [does not depend on the certificate](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LevelForms/Certificate.html#HeckeCoset.Certificate.blockOperator_apply_eq_blockOperator_apply). This is §3.2, proved for abstract level forms.
- **Bol's identity for slash actions.** In a coordinate of classical shape n, the (n+1)-st partial derivative [intertwines the slash action with that of the shifted weight](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/Moebius/Bol.html#TauCeti.MvPowerSeries.RestrictedAutomorphyFactor.iterate_restrictedPDeriv_slash). It also holds on residue discs.

### Notable definitions and infrastructure

- [Analytic weights](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/WeightCharacter.html#TauCeti.MvPowerSeries.AnalyticWeight) act through the [slash action on the unit Tate algebra](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/AutomorphyFactor.html#TauCeti.MvPowerSeries.RestrictedAutomorphyFactor.slash). These are the overconvergent coefficients.
- The algebraic coefficient modules [L_n](https://taucetiproject.org/docs/TauCeti/NumberTheory/AlgebraicWeight/CoefficientModule.html#TauCeti.algWeightModule) carry the GL₂ slash and an [integral action of Σ₀(I)](https://taucetiproject.org/docs/TauCeti/NumberTheory/AlgebraicWeight/Sigma0.html#TauCeti.algWeightSigma0Action) with nebentypus, in the normalised convention. That action restricts the analytic one, which is what classicality will compare.
- The [Banach model of level forms](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LevelForms/Basic.html#Representation.levelFormsEquivPi) is the product of stabiliser invariants at representatives. It is [complete](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LevelForms/Norm.html#Representation.completeSpace_levelFormsPi), and it has the norm bounds for change of representatives, restriction and trace.

### Roadmap coverage

**Layer 0** is partial. The division theorem and the positivity of the norm are done. Also done: the local levels K₀ and K₁ with their indices and reduction quotients, §0.3 for abstract groups, Σ₀ and Σ₁ with K₀ and K₁ as their unit groups, and the `U_v` and `T_v` decompositions. Not found:
- GL₁(D) and the local integral models
- adelic levels in D_fˣ, |nrd|_f and c(g)
- quaternionic class sets
- the central `S_v` coset, independence of the residue section, and the transfer to quaternionic levels

**Layer 1** is partial. §§1.1–1.2 and the one-place disc stages are done, and so is most of §1.3: the algebraic modules, the integral Σ₀ action, the comparison of conventions, the symmetric-power dictionary and the inclusion into analytic coefficients. The actions of D_fˣ through splittings and the tensoring over several places are missing.

**Layers 2 and 3** are partial in the same way. The Banach structure of §2.1 and the certificates of §3.2 are proved for level forms on any group, but no space M(U, A) on D_fˣ, and no named Hecke operator on such a space, exists yet.

**Layer 4** is untouched.

**Layer 5** has §5.1 only.

## The frontier

- **Quaternionic form spaces.** Specialise the existing level forms to G = D_fˣ and Γ = Dˣ, then build the classical and overconvergent spaces of §2.2 over L_n and the analytic weights. This needs the adelic levels and AdelicAlgebraicGroups §5.3's finite class sets.
- **Adelic levels and the norm character.** Assemble U₀(𝔫) and U₁(𝔫) in D_fˣ from the local levels and prove that they are compact and open. Define |nrd|_f and c(g), and prove c(Dˣ) = 1.
- **Hecke operators on forms (§3.1).** U_v, T_v, S_v and the diamond operators on M(U, A), the relation T_v² = T_{v²} + (q_v+1)S_v, commutativity, and the norm bound max_t‖slash x_t‖. The certificate calculus is ready, but no operator norm bound for level-form Hecke operators was found.
- **Finishing §0.4.** The one-coset `S_v` decomposition, independence of the residue section, and the transfer to quaternionic levels.
- **Splittings and several places.** The local maps D_fˣ → GL₂(F_v), the L_n actions through ι_{v,σ}, and the tensoring of §1.4.
