<!--tauceti-status:v1 {"roadmap":"QuantumGroups","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.2's Temperley–Lieb comparison Φ_R; invariance of d(X) under unitary tensor equivalences not found","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"Plancherel completion, §3.3's pivotal map and d(u) = Tr F, analytic Tomita comparison","state":"partial"},{"id":"Layer 4","remaining":"reduced coproduct and cancellation, regular unitary, Kac-case bounded antipodes, completion comparisons, coamenability (§4.3)","state":"partial"},{"id":"Layer 5","remaining":"coefficient criterion, SU₁(2) ≅ C(SU(2)), d(u) ≤ ‖E‖²/|c| for A_o(F)","state":"partial"},{"id":"Layer 6","remaining":"Tannaka–Krein reconstruction (§§6.1–6.2), uniqueness, and tying §6.3's group recognition to abstract commutative CQGs","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"§8.6: monoidal equivalence with finite unitary SUq(2) corepresentations and the dimension comparison","state":"partial"}],"readme_sha":"29d6b581a687245f641c6bab01cf65c4ae7151a28b0c9efe4695ada190ead33a","roadmap":"QuantumGroups","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: QuantumGroups

This file documents the status of the QuantumGroups roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Generic U_q(sl₂) (Layer 8) is done except §8.6's comparison with SU_q(2). Layer 0's standard-solution theory (§0.1) is essentially complete, and algebraic compact type (§4.1) is proved. Compact-type cores have a full universal completion and a reduced completion still waiting for its coproduct. SU_q(2) and A_o(F) exist as C*-algebras with coproducts but are not yet packaged as compact matrix quantum groups. Layer 6 has only the commutative group-recognition step, and Layers 1, 2 and 7 are untouched.

### Named results

- **Classification and complete reducibility for U_q(sl₂)** — at a generic parameter every finite-dimensional simple module is [exactly one signed ladder module L_m^ε](https://taucetiproject.org/docs/TauCeti/QuantumGroups/UqSl2/SimpleClassification.html#TauCeti.UqSl2.existsUnique_linearEquiv_ladderModule), and every finite-dimensional module is [semisimple](https://taucetiproject.org/docs/TauCeti/QuantumGroups/UqSl2/CompleteReducibility.html#TauCeti.UqSl2.isSemisimpleModule_of_finiteDimensional).
- **The Biedenharn–Elliott pentagon identity** — the 6j recouplings of the explicit quantum Clebsch–Gordan isomorphism [satisfy the pentagon](https://taucetiproject.org/docs/TauCeti/QuantumGroups/UqSl2/ClebschGordan/Pentagon.html#TauCeti.UqSl2.sixJ_pentagon) under the actual associator.
- **Existence of standard solutions and multiplicativity of intrinsic dimension** — in a C*-tensor category with unitary splittings and scalar unit endomorphisms, [every object with a right dual has standard solutions](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Standard/Existence.html#CategoryTheory.ExactPairing.exists_isStandard), and [d(X ⊗ Y) = d(X)d(Y)](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Standard/Existence.html#TauCeti.intrinsicDimension_tensor).
- **The Dijkhuizen–Koornwinder compact-type equivalence** — a complex Hopf *-algebra [admits an algebraic Haar functional exactly when its finite unitary comodule coefficients span it](https://taucetiproject.org/docs/TauCeti/Algebra/HopfAlgebra/Integral/CompactType.html#TauCeti.compactType_iff).
- **Compact groups from commutative coproducts** — a coproduct on C(X) [comes from a unique topological group structure exactly when it is coassociative with both cancellation spans dense](https://taucetiproject.org/docs/TauCeti/QuantumGroups/Commutative/Cancellation.html#AlgHom.existsUnique_group_iff). This is the core of §6.3's commutative case.

### Notable definitions and infrastructure

- **The universal and reduced completions.** [A_u](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/UniversalSeminorm/Completion.html#TauCeti.CStarAlgebra.UniversalCompletion) has the universal extension property, a counit, a coassociative coproduct and both cancellation conditions. [A_r](https://taucetiproject.org/docs/TauCeti/Algebra/HopfAlgebra/Integral/Reduced/Basic.html#TauCeti.AlgebraicHaar.reducedAlgebra) contains the core faithfully, carries a faithful Haar state and is a quotient of A_u.
- **SU_q(2) and A_o(F) as C*-algebras.** [SU_q(2)](https://taucetiproject.org/docs/TauCeti/QuantumGroups/OqSL2/Completion.html#TauCeti.SUq2) and [A_o(F)](https://taucetiproject.org/docs/TauCeti/QuantumGroups/FreeOrthogonal/Completion.html#TauCeti.FreeOrthogonal) are universal C*-completions of their compact-type cores. Their unitary fundamental matrices generate them, and their universal properties are stated in generators and relations.
- **Woronowicz characters and matrices.** The [characters f_z](https://taucetiproject.org/docs/TauCeti/Algebra/HopfAlgebra/Integral/WoronowiczCharacter.html#TauCeti.AlgebraicHaar.woronowiczCharacter) implement the modular automorphism and S². Their [matrices F_w](https://taucetiproject.org/docs/TauCeti/Algebra/HopfAlgebra/Integral/CorepresentationMatrix.html#TauCeti.AlgebraicHaar.woronowiczMatrix) on all finite comodules are positive, block diagonal on sums and Kronecker on tensor products.

### Roadmap coverage

- **Layer 8** is done except §8.6. [Every positive ladder module has a finite comodule realization](https://taucetiproject.org/docs/TauCeti/QuantumGroups/OqSL2/LadderComodule.html#TauCeti.UqSl2.nonempty_ladderComodule) whose coefficients pair to the ladder matrices. The monoidal equivalence with finite unitary SU_q(2) corepresentations and the dimension comparison are missing.
- **Layer 0**: §0.1 has standard solutions, their uniqueness up to unitary transport, additivity and multiplicativity of d(X), the invertibility criterion, a [spherical unitary dual functor](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Standard/DualFunctor.html#TauCeti.exists_spherical_unitaryDualFunctor), signed self-dualities with a unique sign on simple objects, and the fiber-functor bound. I found no invariance of d(X) under unitary tensor equivalences. §0.2's comparison functor Φ_R from Temperley–Lieb is absent.
- **Layer 3** has §3.1's orthogonality and §3.2's modular characters, now with F_w on reducible objects and the Kac criterion F_w = 1. Missing: the Plancherel completion, §3.3's pivotal map with d(u) = Tr F, and the analytic Tomita comparison.
- **Layer 4**: §4.1 is done and A_u is done except the Kac-case bounded antipode. A_r lacks its coproduct and cancellation, the regular unitary and the intermediate-completion comparisons. §4.3 is absent.
- **Layer 5**: both examples are completed, with coproduct, unitary fundamental matrix and invertible conjugate. Missing: the general coefficient criterion, SU₁(2) ≅ C(SU(2)) and d(u) ≤ ‖E‖²/|c|.
- **Layer 6** has only §6.3's commutative group recognition, not yet tied to abstract commutative compact quantum groups. Tannaka–Krein reconstruction (§§6.1–6.2) is absent.
- **Layers 1, 2 and 7** are untouched.

## The frontier

- **The reduced coproduct and regular unitary (§4.2).** A_r exists with faithful Haar. Still needed: Δ_r with cancellation, the unitary U(Λa ⊗ Λb) = (Λ⊗Λ)(Δ(a)(1⊗b)) with its pentagon, and the Kac-case antipodes. Coamenability (§4.3) waits on this.
- **SU_q(2) and A_o(F) as compact matrix quantum groups (§§5.1–5.2).** The C*-algebras and coproducts are in place. What remains is the coefficient criterion, SU₁(2) ≅ C(SU(2)), and d(u) ≤ ‖E‖²/|c| for A_o(F).
- **The SU_q(2) comparison (§8.6).** The ladder comodules exist. Still needed: functoriality and monoidality of the realization, unitarity in the invariant metric, and the comparison of pivotal and intrinsic dimensions.
- **Pivots and d(u) = Tr F (§3.3).** With F_w now available on every finite comodule, the pivotal map j, its traces tr(Ff) and tr(F⁻¹f), and d(u) = Tr F come next.
- **The Temperley–Lieb comparison (§0.2).** Signed cups and the Temperley–Lieb lift are available. The functor Φ_R, its kernel as the trace radical, and the Jones–Wenzl decomposition under fullness remain.
