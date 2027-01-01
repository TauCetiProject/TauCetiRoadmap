<!--tauceti-status:v1 {"roadmap":"EllAdicHomotopyTypesAndWeights","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the full subcategory of commutative DG algebras and its localization at quasi-isomorphisms; supplied commutativity predicates not found","state":"partial"},{"id":"Layer 1","remaining":"§1.2 t-grading; §1.3 base change Ω(σ,ℤ)⊗R≃Ω(σ,R) and the quotient-by-dt comparison; §1.4 pullbacks","state":"partial"},{"id":"Layer 2","remaining":"forms on simplicial sets, coefficient homotopy, the triangular cohomology theorem and rational stabilization","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","remaining":"admissible filtrations (§6.1–6.2), the eigenvalue grading on minimal models over K̄ (§6.3), and §6.4–6.6","state":"partial"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 8","state":"unassessed"}],"readme_sha":"fca33af16e5d47f5539a68dbb3d08064d3167fd221009678b31630995875f4ce","roadmap":"EllAdicHomotopyTypesAndWeights","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: EllAdicHomotopyTypesAndWeights

This file documents the status of the EllAdicHomotopyTypesAndWeights roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 now has its central object: the relative divided-power forms on a simplex are a differential graded algebra over every coefficient ring. The t-grading, base change and pullbacks are not there yet. Layer 0 has connectedness but not the localized category of commutative DG algebras. Layer 6 has only a general eigenvalue grading for algebras. Layers 2–4 have not begun, and the index does not show enough to judge Layers 5, 7 and 8. None of the four main theorems is close.

### Named results

- **The simplex forms are a DG algebra**: on Γ_R(R^σ)-forms with one-forms from R^σ/R·diag, the differential dγᵣ₊₁(xᵢ) = γᵣ(xᵢ)dxᵢ obeys the graded Leibniz rule and squares to zero in every characteristic, with t kept as a cycle rather than set to 1 ([`isDGAlgebra`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DividedPowerSimplex/Forms.html#TauCeti.DividedPowerSimplex.isDGAlgebra)).
- **Leibniz extension of a derivation to forms**: a derivation S → S⊗Q extends uniquely to the exterior algebra of S⊗Q, and the extension is an exterior derivative once it kills exact one-forms. This is the engine behind the simplex forms, and it also gives d² = 0 on Kähler de Rham forms in any characteristic ([`liftExterior_unique`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/LiftExterior.html#Derivation.liftExterior_unique)).
- **The integral model of the rank-one divided power algebra**: over ℤ it is the subring of ℚ[X] spanned by the Xⁿ/n!, and the γₙ are linearly independent over every ring, including rings where n! vanishes ([`intEquivIntegralForm`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowerAlgebra/RankOne.html#DividedPowerAlgebra.intEquivIntegralForm), [`linearIndependent_dp_at_one`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowerAlgebra/RankOne.html#DividedPowerAlgebra.linearIndependent_dp_at_one)).
- **Quasi-isomorphism invariance of connectedness**: a DG map that is bijective on H⁰, in particular any quasi-isomorphism, preserves and reflects connectedness ([`isCohomologicallyConnected_iff_of_bijective_cohomologyMap`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DG/Algebra/Connected.html#TauCeti.DGAlgHom.isCohomologicallyConnected_iff_of_bijective_cohomologyMap)).
- **Free algebras on positive generators are connected**: whatever the differential, so every Sullivan algebra is ([`isCohomologicallyConnected`](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/FreeGradedCommutative/DG.html#TauCeti.IsFreeGradedCommutative.isCohomologicallyConnected)).

### Notable definitions and infrastructure

- **The relative divided-power forms**: [`Forms`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DividedPowerSimplex/Forms.html#TauCeti.DividedPowerSimplex.Forms) is the exterior algebra over Γ_R(R^σ) of the scalar-extended quotient R^σ/R·(1,…,1). Its coordinates, divided powers and one-forms come with a uniqueness principle for algebra maps, so this is the carrier that the t-grading, pullbacks and Layer 2 will be built on.
- **Cohomological connectedness**: [`IsCohomologicallyConnected`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DG/Algebra/Connected.html#TauCeti.IsDGAlgebra.IsCohomologicallyConnected) asks that R → H⁰(A) be bijective and puts no condition on A⁰. This is the hypothesis a single minimal model needs, and it is stated over any commutative ring.
- **The generalized-eigenvalue grading**: [`gradedAlgebraEigenvalueGrading`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Eigenspace/Grading.html#AlgHom.gradedAlgebraEigenvalueGrading) grades an algebra by the generalized eigenspaces of an endomorphism, with products multiplying eigenvalues and commuting maps preserving degrees. It assumes no semisimplicity. This is the linear-algebraic core of §6.3's grading of minimal models.

### Roadmap coverage

Layer 0 is partial. Connectedness and the supplied Sullivan carriers are present. The index shows neither the full subcategory of commutative DG algebras nor its localization at quasi-isomorphisms, and the supplied strict-commutativity and odd-square predicates were not found under recognizable names. Layer 1 is partial. §1.1 is done. §1.3 is done except for two items: the comparison with the coordinate quotient by dt, and the base change Ω(σ,ℤ)⊗R ≃ Ω(σ,R). The t-grading of §1.2 and the pullbacks of §1.4 are absent. Layers 2–4 are untouched, because nothing yet puts forms on simplicial or pro-simplicial sets. Layer 6 is partial only in a weak sense. §6.3's eigenvalue grading exists for plain algebras, but admissible filtrations (§6.1–6.2), the minimal-model version of §6.3 and §6.4–6.6 are absent. Layers 5, 7 and 8 are not established here.

## The frontier

- **§1.2, the t-grading of the simplex forms**: put γᵣ(xᵢ) in t-degree r and dxᵢ in t-degree 1, check that d preserves t-degree and that products add it, and prove the triangular support Ω_n^p = 0 for p > n.
- **The rest of §1.3**: the isomorphism Ω(σ,ℤ)⊗R ≃ Ω(σ,R) and the identification with divided-power polynomial forms modulo the differential ideal of dt.
- **§1.4, pullback along arbitrary maps of finite sets**: this includes collapses, where γ₂(x₀+x₁) = γ₂(x₀) + x₀x₁ + γ₂(x₁). With §1.2 it gives the simplicial algebra on which Layer 2's triangular cohomology theorem rests.
- **The rest of Layer 0**: the full subcategory of nonnegative commutative DG algebras and its localization at cohomology isomorphisms, waiting on the commutativity predicates promised by DerivedDeRhamCohomology §2.21.
- **§6.3 on minimal models**: apply the eigenvalue grading to an automorphism of M⊗K̄ that preserves an admissible filtration, and show that d preserves eigenvalues. This needs §6.1's filtrations and Sullivan minimal models from RationalHomotopyModels.
