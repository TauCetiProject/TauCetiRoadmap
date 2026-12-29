<!--tauceti-status:v1 {"roadmap":"RationalHomotopyModels","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac","ts":"2026-12-26T16:54:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Hirsch and relative Sullivan extensions; the induced map Q(f) on indecomposables and its functoriality","state":"partial"},{"id":"Layer 2","remaining":"relative lifting and uniqueness of lifts up to homotopy (2.2), homotopy classes (2.4), the model structure (2.5)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"simplex filtration, Poincaré lemma and extendability, A_PL(X), the polynomial de Rham theorem","state":"partial"},{"id":"Layer 5","remaining":"homology as a graded Lie algebra, free graded Lie algebras, Chevalley–Eilenberg cochains (5.2), homotopy Lie algebra (5.3), Quillen's functors (5.4)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"converse transport for connected algebras and tensor products (7.1), compact Kähler formality (7.4)","state":"partial"}],"readme_sha":"a65c1476269e7285f571f07fa22e30ef6877cc443565aabc5c0eaa431637ad40","roadmap":"RationalHomotopyModels","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac"}-->
# Status: RationalHomotopyModels

This file documents the status of the RationalHomotopyModels roadmap up until `7e5df54` (2026-12-26T16:54:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 has its three theorems. Layer 2 now has homotopy as an equivalence relation, and Layer 7 has the formality conclusion of the `ddᶜ`-lemma. Both still miss their later sections: homotopy classes and the model structure in Layer 2, and the Kähler application in Layer 7. Layer 4 has the simplicial DG algebra `A_PL(Δ•)` but no Poincaré lemma, and Layer 5 has only definitions. Minimal models (Layer 3) and spaces (Layer 6) have not begun.

### Named results

- **The universal property of `ΛV`.** When `2` is invertible, any choice of generator images in the right degrees extends to a unique algebra map from a free graded-commutative algebra into any graded-commutative algebra ([`IsFreeGradedCommutative.existsUnique_algHom`](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/FreeGradedCommutative.html#TauCeti.IsFreeGradedCommutative.existsUnique_algHom)).
- **The lifting lemma.** DG maps out of a free graded-commutative algebra lift along surjective quasi-isomorphisms, provided each generator's differential involves only earlier generators ([`IsFreeGradedCommutative.exists_dgAlgHom_comp_eq`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/RationalHomotopy/Lifting.html#TauCeti.IsFreeGradedCommutative.exists_dgAlgHom_comp_eq)).
- **Homotopy is an equivalence relation.** In characteristic zero, polynomial homotopy of DG maps from a Sullivan algebra into a graded-commutative algebra is reflexive, symmetric and transitive ([`IsSullivanAlgebra.equivalence_homotopic`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/RationalHomotopy/Polynomial/Transitivity.html#TauCeti.IsSullivanAlgebra.equivalence_homotopic)). Homotopic maps also [agree on cohomology](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/RationalHomotopy/Polynomial/Homotopy.html#TauCeti.DGAlgHom.Homotopic.cohomologyMap_eq).
- **The Deligne–Griffiths–Morgan–Sullivan formality criterion.** A free graded-commutative DG algebra is formal when its generators split into closed parts and a complement whose ideal contains no closed element that is not exact ([`IsFreeGradedCommutative.isStrictCommFormal_of_complement`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/RationalHomotopy/Formality.html#TauCeti.IsFreeGradedCommutative.isStrictCommFormal_of_complement)). This is the "if" half.
- **The `ddᶜ`-lemma implies formality.** A graded-commutative DG algebra with an anticommuting second differential `dᶜ` that satisfies the `ddᶜ`-lemma is formal, through `(A, d) ← (ker dᶜ, d) → (H_{dᶜ}(A), 0)` ([`IsDGAlgebra.isStrictCommFormal_of_hasDDcLemma`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DG/Algebra/DDcLemma.html#TauCeti.IsDGAlgebra.isStrictCommFormal_of_hasDDcLemma)).

### Notable definitions and infrastructure

- **Sullivan algebras.** [`IsSullivanAlgebra`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/RationalHomotopy/SullivanAlgebra.html#TauCeti.IsSullivanAlgebra) and its minimal variant are the objects the Layer 3 theorems will be about. They are closed under restriction to lower sets of generators and under [tensor products](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/RationalHomotopy/SullivanAlgebra/TensorProduct.html#TauCeti.IsSullivanAlgebra.gradedTensorProduct). Minimality is detected on indecomposables.
- **Polynomial forms on simplices.** [`A_PL(Δ•)`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/RationalHomotopy/PolynomialSimplex/Forms.html#TauCeti.PolynomialSimplex.simplicialDGAlgebra) is a simplicial DG algebra, and each `A_PL(Δⁿ)` is [free graded-commutative on the `tᵢ` and `dtᵢ`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/RationalHomotopy/PolynomialSimplex/Forms.html#TauCeti.PolynomialSimplex.isFreeGradedCommutative). This is the input for the Poincaré lemma and for `A_PL(X)`.
- **Fibre products of DG algebras.** [`DGAlgHom.pullback`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DG/Algebra/Pullback.html#TauCeti.DGAlgHom.pullback) has its universal property, and surjective quasi-isomorphisms are stable under it. Together with the lifting lemma, this is the tool behind transitivity, and it will serve again for homotopy classes.

### Roadmap coverage

- **Layer 1 (partial):** 1.1–1.3 are proved, with the tensor splitting `ΛV ⊗ ΛW ≅ Λ(V ⊕ W)`. Missing: Hirsch and relative Sullivan extensions, and the induced map `Q(f)` on indecomposables with its functoriality.
- **Layer 2 (partial):** 2.1 and 2.3 are done, including the square's edge restriction `ρ` as a surjective quasi-isomorphism and the diagonal. 2.2 is proved in the absolute case only: the relative form and uniqueness of lifts up to homotopy are missing. 2.4 and 2.5 have not started.
- **Layer 4 (partial):** 4.1 is done except for the simplex filtration `F_k`. The circle's `H¹ = K` is computed directly. 4.2–4.5 (Poincaré lemma, extendability, `A_PL(X)`, the de Rham theorem) are missing.
- **Layer 5 (partial):** the 5.1 definitions, morphisms and sign laws are in. Missing: the homology Lie algebra, free graded Lie algebras, and 5.2–5.4.
- **Layer 7 (partial):** 7.2 and 7.3 are done, and 7.1 is done apart from the converse transport for connected algebras and tensor products. 7.4 has not started.
- **Layers 3 and 6 (untouched).**

## The frontier

- **Homotopy classes (2.4).** With homotopy now an equivalence relation, what remains is to show that a quasi-isomorphism `ψ` induces a bijection `[M, A] → [M, B]`. This needs uniqueness of lifts up to homotopy from 2.2.
- **Hirsch and relative Sullivan extensions (1.2).** Only tensor products with `d(W) = 0` are covered. `B ⊗ ΛW` with `d(W) ⊆ B` is what minimal models (3.1) and the relative lifting lemma both need.
- **The polynomial Poincaré lemma (4.2).** Now that `A_PL(Δ•)` exists, the next steps are `H(A_PL(Δⁿ)) = K`, extendability along `∂Δⁿ` and the simplex filtration.
- **The homology Lie algebra (5.1).** The bracket of two cycles is a cycle. It remains to show that the bracket descends to a graded Lie bracket on homology, functorially, and to build `𝕃(V)`.
- **Formality of compact Kähler manifolds (7.4).** The algebraic `ddᶜ` theorem is in place. The smooth de Rham forms `Ω(M)` are not yet assembled into a DG algebra, and the Kähler `ddᶜ`-lemma depends on ComplexKahlerGeometry.
