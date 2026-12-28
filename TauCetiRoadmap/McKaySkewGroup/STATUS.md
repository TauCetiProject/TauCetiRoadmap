<!--tauceti-status:v1 {"roadmap":"McKaySkewGroup","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"tetrahedral, octahedral and A5 conjugacies; Hermitian averaging and the SL2(C) classification and conjugacy theorems; binary icosahedral perfectness","state":"partial"},{"id":"Layer 1","remaining":"cyclic/reducible branch, highest-root lemma and affine-type comparison, named-subgroup table, and the McKay labelling of 1.2","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"right-module comparison for 3.1, and relative quadratic Koszul duality for Sym(V) ⋊ Γ with dual Λ(V*) ⋊ Γ (3.3)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"98dd36389b71857c0e7f3745be49a3f8b2ae3eddee1fe0f11bb9264f673cc205","roadmap":"McKaySkewGroup","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: McKaySkewGroup

This file documents the status of the McKaySkewGroup roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 has all five concrete finite subgroups of SU(2) and the cyclic and binary dihedral cases of Klein's classification. The exceptional conjugacies and everything over SL₂(ℂ) are still missing. Layer 1 now has the McKay matrix and its positivity theory, as far as finite type for the diagram with one vertex deleted, but not the affine ADE identification. Layer 3 has its first two steps. Layers 2 and 4–7 have not begun.

### Named results

- **The McKay form of a finite subgroup of SU(2)** — 2·1 − M is [positive semidefinite](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/McKay.html#Subgroup.posSemidef_two_smul_one_sub_mcKayMatrix_su2DefiningRepresentation), and its [kernel is exactly the line through the degree vector δ](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/McKay.html#Subgroup.two_smul_one_sub_mcKayMatrix_su2DefiningRepresentation_mulVec_eq_zero_iff).
- **The deleted McKay diagram is of finite type** — with one vertex removed, the McKay form is [positive definite](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/McKay.html#Subgroup.posDef_submatrix_two_smul_one_sub_mcKayMatrix_su2DefiningRepresentation). If no other vertex carries a loop, it is a simply-laced Cartan matrix [of finite type](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/McKay.html#Subgroup.isFiniteType_submatrix_two_smul_one_sub_mcKayMatrix_su2DefiningRepresentation). When Γ acts irreducibly it [contains −1](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/McKay.html#Subgroup.SU2_center_le_of_isIrreducible_su2DefiningRepresentation), and its graph is then loop-free and [bipartite](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/McKay.html#Subgroup.mcKayMatrix_su2DefiningRepresentation_eq_zero_of_apply_eq_one_iff).
- **The pole-orbit equation** — for a finite group of rotations of ℝ³, the pole orbits satisfy [Σ(1 − 1/m) = 2 − 2/|K|](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SpecialOrthogonalGroup/Pole.html#TauCeti.Matrix.SpecialOrthogonalGroup.finsum_one_sub_inv_cardStabilizerOnOrbit_poles_eq_two_sub_two_div_card). So there are two orbits, or three with stabilizer orders (2,2,n), (2,3,3), (2,3,4) or (2,3,5).
- **The axial case of Klein's classification** — a finite subgroup of SU(2) whose rotations have [an orbit of at most two poles](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/InvariantAxis.html#Subgroup.exists_conj_smul_eq_SU2_cyclicSubgroup_or_binaryDihedralSubgroup_of_natCard_orbit_le_two) is conjugate to a cyclic or binary dihedral model. Separately, one of odd order is conjugate to the cyclic model.
- **Equivariant modules over a skew-group algebra** — Γ-equivariant A-modules are [equivalent to left modules over A ⋊ Γ](https://taucetiproject.org/docs/TauCeti/Algebra/Category/EquivariantModuleCat/Basic.html#TauCeti.EquivariantModuleCat.equivalenceModuleSkewMonoidAlgebra).

### Notable definitions and infrastructure

- **The McKay matrix** — the [McKay matrix](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/McKay/Matrix.html#Representation.mcKayMatrix) of any representation, indexed by CharacterTheory's irreducibles. Its powers count multiplicities in tensor powers. Layers 2, 4 and 7 all build on it.
- **The five models** — the cyclic, binary dihedral, tetrahedral, octahedral and [binary icosahedral](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/BinaryIcosahedral.html#TauCeti.SU2.binaryIcosahedralSubgroup) subgroups of SU(2), with orders, generators and coordinates.
- **Group actions on Sym, Λ and T** — [`symmetricAlgebraAut`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SymmetricAlgebra/Basic.html#Representation.symmetricAlgebraAut) and its exterior and tensor counterparts make Sym(V) ⋊ Γ, Λ(V) ⋊ Γ and T(V) ⋊ Γ into k-algebras, ready for the corner theorems.

### Roadmap coverage

Layer 0 is partial. The models of 0.1 are complete. In 0.2 the rotation-group numerics, the odd-order case and the cyclic and binary dihedral conjugacies are proved. The tetrahedral, octahedral and icosahedral conjugacies are not, nor the A₅ identification, the averaged Hermitian form, the SL₂(ℂ) theorems or the perfectness of the binary icosahedral group.

Layer 1 is partial. Much of 1.1 is proved: the matrix and its powers, symmetry, Mδ = 2δ, connectivity, kernel ℝδ, −1 ∈ Γ in the irreducible case with the resulting loop and bipartite facts, and positive definiteness and finite simply-laced type of the deleted matrix. Burnside–Brauer tensor generation is available from CharacterTheory ([`exists_pos_finrank_hom_tensorPower`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/TensorGeneration.html#FDRep.exists_pos_finrank_hom_tensorPower)). Still missing in 1.1 are the reducible, cyclic branch, the highest-root lemma with the marked extension to the native affine type, and the named-subgroup table; all of 1.2 is missing too.

Layer 3 is partial: the left-module equivalence of 3.1 and the actions of 3.2 are done, but the right-module comparison and the relative Koszul duality of 3.3 are not. Layers 2, 4, 5, 6 and 7 are untouched.

## The frontier

- **The affine ADE identification (end of 1.1)** — derive loop-freeness from −1 ∈ Γ inside the finite-type statement. Then show that θ = Σ δᵢαᵢ on the deleted diagram is its highest root, and build the marked extension matched to the native `AffineDynkinType`. The library has a [highest root](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/HighestRoot/Basic.html#RootPairing.Base.highestRoot) for root pairings, but not the roadmap's norm-two-shell lemma.
- **The cyclic branch and the named table (1.1)** — handle reducible V through the circle, including the Ã₁ double edge and the n = 1 singleton. Then compute the five named graphs and marks.
- **The McKay labelling (1.2)** — `exists_isMcKayLabelling` and its converse over the five models. Needs the two items above and RootSystems Layers 4–5.
- **The representation ring (Layer 2)** — the class identities [V][ρᵢ] = Σ aⱼᵢ[ρⱼ] and [V][ℂ[Γ]] = 2[ℂ[Γ]] can now be read off the McKay matrix. On the lattice side, the [radical quotient of the affine root lattice](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/RootLattice/Affine.html#TauCeti.AffineDynkinType.radicalQuotientIsometry) is already identified with the finite root lattice. The headline isomorphism waits on 1.2.
- **Exceptional conjugacies and Klein over SL₂(ℂ) (0.2)** — turn the (2,3,3), (2,3,4) and (2,3,5) pole data into conjugacies with the rotation models, and lift them. The averaged Hermitian form and the SL₂(ℂ) theorems also remain.
