<!--tauceti-status:v1 {"roadmap":"RationalHomotopyModels","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"restriction and splitting ΛV ⊗ ΛW ≅ Λ(V ⊕ W), Sullivan-inclusion API, Hirsch and relative Sullivan extensions","state":"partial"},{"id":"Layer 2","remaining":"the square I ⊗ I and diagonal, transitivity of homotopy, relative lifting, homotopy classes (2.4), model structure (2.5)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"3da09df2e144bb1c615560865a9ce0ce3d0579d99f5d5bb6fdffd66472c34317","roadmap":"RationalHomotopyModels","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: RationalHomotopyModels

This file documents the status of the RationalHomotopyModels roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 has all three of its theorems: free graded-commutative algebras, Sullivan algebras with minimality, and maps out of free algebras. A few pieces of its API are still missing. Layer 2 is partial: the polynomial interval, the lifting lemma, and most of the homotopy relation are in, but transitivity, homotopy classes and the model structure are not. Minimal models, polynomial forms, Quillen's side, spaces and formality (Layers 3–7) have not begun.

### Named results

- **The universal property of `ΛV`** — when `2` is invertible, an algebra map from a free graded-commutative algebra into any graded-commutative algebra is fixed by choosing images of the generators in the right degrees, and every such choice gives one ([`IsFreeGradedCommutative.existsUnique_algHom`](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/FreeGradedCommutative.html#TauCeti.IsFreeGradedCommutative.existsUnique_algHom)).
- **The indecomposables criterion for minimality** — a Sullivan algebra is minimal exactly when the differential it induces on `A⁺ ⧸ A⁺ · A⁺` vanishes ([`IsSullivanAlgebra.isMinimal_iff_indecomposables_map_eq_zero`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/RationalHomotopy/SullivanAlgebra.html#TauCeti.IsSullivanAlgebra.isMinimal_iff_indecomposables_map_eq_zero)). The classes of the generators form a basis of that quotient ([`IsFreeGradedCommutative.indecomposablesBasis`](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/FreeGradedCommutative.html#TauCeti.IsFreeGradedCommutative.indecomposablesBasis)).
- **The lifting lemma** — DG maps out of a free graded-commutative algebra on well-ordered generators, each with differential in the subalgebra of the earlier ones, lift along surjective quasi-isomorphisms ([`IsFreeGradedCommutative.exists_dgAlgHom_comp_eq`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/RationalHomotopy/Lifting.html#TauCeti.IsFreeGradedCommutative.exists_dgAlgHom_comp_eq)).
- **Acyclicity of the polynomial interval** — in characteristic zero the unit `K → Λ(t, dt)` is a quasi-isomorphism, so each evaluation `t ↦ a` is one too. In characteristic `p` it fails, because `t^(p−1) dt` is closed but not exact ([`PolynomialInterval.unitHom_cohomologyMap_bijective`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/RationalHomotopy/PolynomialInterval.html#TauCeti.PolynomialInterval.unitHom_cohomologyMap_bijective)).
- **Homotopy invariance of cohomology** — in characteristic zero, maps joined by a polynomial homotopy `M → A ⊗ Λ(t, dt)` induce the same map on cohomology. The proof goes through the homotopy formula for integration along the fibre ([`DGAlgHom.Homotopic.cohomologyMap_eq`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/RationalHomotopy/PolynomialHomotopy.html#TauCeti.DGAlgHom.Homotopic.cohomologyMap_eq)).

### Notable definitions and infrastructure

- **Free graded-commutative algebras by standard monomials** — [`IsFreeGradedCommutative`](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/FreeGradedCommutative.html#TauCeti.IsFreeGradedCommutative) asks that the generators commute up to the Koszul sign and that the standard monomials form a basis. Extensionality, degree bookkeeping and the universal property are all built on it.
- **Sullivan and minimal Sullivan algebras** — [`IsSullivanAlgebra`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/RationalHomotopy/SullivanAlgebra.html#TauCeti.IsSullivanAlgebra) and [`IsMinimalSullivanAlgebra`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/RationalHomotopy/SullivanAlgebra.html#TauCeti.IsMinimalSullivanAlgebra) are the objects that the existence and rigidity theorems of Layer 3 are about. The functor `Q` of [indecomposables](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/PositivePart.html#TauCeti.Indecomposables) is ready for the rigidity argument.
- **Polynomial homotopy** — [`DGAlgHom.Homotopic`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/RationalHomotopy/PolynomialHomotopy.html#TauCeti.DGAlgHom.Homotopic) relates maps that are the two ends of a DG map into `A ⊗ Λ(t, dt)`. The interval itself is built as the square-zero extension `K[t] ⊕ K[t] dt`, not as a free algebra on `t` and `dt`.

### Roadmap coverage

Layer 1 has all three named results (1.1 universal property, 1.2 minimality criterion, 1.3 maps out of generated DG algebras). The supplied material does not show the restriction and splitting `ΛV ⊗ ΛW ≅ Λ(V ⊕ W)`, the Sullivan-inclusion API, or Hirsch and relative extensions. Layer 2 is partial:

- **2.1:** the interval and its evaluations are in. The square `I ⊗ I → I ×_K I` and the diagonal are missing.
- **2.2:** the lifting lemma is in for free algebras with triangular differential. The relative form and the homotopy uniqueness of lifts are missing.
- **2.3:** reflexivity, symmetry, compatibility with composition and invariance on cohomology are in. Transitivity is missing.
- **2.4 and 2.5:** not started.

Nothing for Layers 3 through 7 appears in the supplied material.

## The frontier

- **Transitivity of homotopy (2.1, 2.3)** — build the square `ρ : I ⊗ I → I ×_K I` and the diagonal `δ`, and show that `ρ` is a surjective quasi-isomorphism. The existing lifting lemma then turns two homotopies into one.
- **The lifting lemma in the roadmap's form (2.2)** — state it as `IsSullivanAlgebra.exists_lift`, add the relative version for `A → A ⊗ ΛV`, and show that two lifts are homotopic relative to `A`.
- **Homotopy classes (2.4)** — show that composing with a quasi-isomorphism is a bijection on homotopy classes of maps out of a Sullivan algebra. This needs transitivity first.
- **Existence of minimal models (3.1)** — every connected graded-commutative DG algebra in nonnegative degrees has a minimal Sullivan model. The definitions and lifting are in place. The Hirsch-extension API from 1.2 is the missing prerequisite.
- **Polynomial forms on simplices (4.1–4.2)** — `A_PL(Δⁿ)` and the polynomial Poincaré lemma. The interval `Λ(t, dt)` is the case `n = 1`, and its acyclicity proof is the model for the general case.
