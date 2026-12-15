<!--tauceti-status:v1 {"roadmap":"RationalHomotopyModels","to_sha":"dfc51369fece4ab1f97325cd589e1cb30b9400b9","ts":"2026-12-10T13:41:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the splitting ΛV ⊗ ΛW ≅ Λ(V ⊕ W); Hirsch and relative Sullivan extensions","state":"partial"},{"id":"Layer 2","remaining":"ρ a quasi-isomorphism, transitivity of homotopy, relative lifting and uniqueness of lifts, homotopy classes (2.4), model structure (2.5)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"the forms dtᵢ and differential on A_PL(Δ•), filtration, Poincaré lemma, A_PL(X), the polynomial de Rham theorem","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"converse transport and zigzags for connected algebras, tensor products, the minimal-algebra criterion (7.2), the ddᶜ-lemma (7.3), Kähler formality (7.4)","state":"partial"}],"readme_sha":"a65c1476269e7285f571f07fa22e30ef6877cc443565aabc5c0eaa431637ad40","roadmap":"RationalHomotopyModels","to_sha":"dfc51369fece4ab1f97325cd589e1cb30b9400b9"}-->
# Status: RationalHomotopyModels

This file documents the status of the RationalHomotopyModels roadmap up until `dfc5136` (2026-12-10T13:41:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 has all three of its theorems, and only the tensor splitting and the Hirsch and relative extensions are missing. Layer 2 is partial: the interval, the lifting lemma and most of the homotopy relation are in, but transitivity, homotopy classes and the model structure are not. Layer 4 has started in degree zero, and Layer 7 now has its definition of formality. Minimal models, Quillen's side and spaces (Layers 3, 5 and 6) have not begun.

### Named results

- **The universal property of `ΛV`** — when `2` is invertible, choosing images of the generators in the right degrees determines a unique algebra map from a free graded-commutative algebra into any graded-commutative algebra ([`IsFreeGradedCommutative.existsUnique_algHom`](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/FreeGradedCommutative.html#TauCeti.IsFreeGradedCommutative.existsUnique_algHom)).
- **The indecomposables criterion for minimality** — a Sullivan algebra is minimal exactly when the differential it induces on `A⁺ ⧸ A⁺ · A⁺` vanishes ([`IsSullivanAlgebra.isMinimal_iff_indecomposables_map_eq_zero`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/RationalHomotopy/SullivanAlgebra.html#TauCeti.IsSullivanAlgebra.isMinimal_iff_indecomposables_map_eq_zero)).
- **The lifting lemma** — DG maps out of a free graded-commutative algebra lift along surjective quasi-isomorphisms when the generators are well-ordered and each differential lies in the subalgebra of the earlier generators ([`IsFreeGradedCommutative.exists_dgAlgHom_comp_eq`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/RationalHomotopy/Lifting.html#TauCeti.IsFreeGradedCommutative.exists_dgAlgHom_comp_eq)).
- **The interval is contractible** — in characteristic zero, integration from any point contracts `Λ(t, dt)` onto that point, so for every DG algebra `A` each evaluation `A ⊗ Λ(t, dt) → A` is a quasi-isomorphism ([`PolynomialInterval.tensorEval_cohomologyMap_bijective`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/RationalHomotopy/PathObject.html#TauCeti.PolynomialInterval.tensorEval_cohomologyMap_bijective)). This fails in characteristic `p`, where `t^(p−1) dt` is closed but not exact.
- **Homotopy invariance of cohomology** — in characteristic zero, maps joined by a polynomial homotopy `M → A ⊗ Λ(t, dt)` induce the same map on cohomology ([`DGAlgHom.Homotopic.cohomologyMap_eq`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/RationalHomotopy/PolynomialHomotopy.html#TauCeti.DGAlgHom.Homotopic.cohomologyMap_eq)).

### Notable definitions and infrastructure

- **Sullivan algebras and their inclusions** — [`IsSullivanAlgebra`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/RationalHomotopy/SullivanAlgebra.html#TauCeti.IsSullivanAlgebra) and [`IsMinimalSullivanAlgebra`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/RationalHomotopy/SullivanAlgebra.html#TauCeti.IsMinimalSullivanAlgebra) are what the Layer 3 theorems will be about. Lower sets of generators [give Sullivan subalgebras](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/RationalHomotopy/SullivanAlgebra.html#TauCeti.IsSullivanAlgebra.restrict), and the generators [carry an exhaustive ℕ-indexed filtration](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/RationalHomotopy/SullivanAlgebra/Filtration.html#TauCeti.IsSullivanAlgebra.exists_nat_filtration). Together they support induction over the generators.
- **Formality** — [`IsDGAlgebra.IsStrictCommFormal`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DG/Algebra/Formal.html#TauCeti.IsDGAlgebra.IsStrictCommFormal) asks for a graded-commutative DG algebra mapping by quasi-isomorphisms both to `A` and to `(H(A), 0)`, as in Deligne–Griffiths–Morgan–Sullivan. It holds for algebras with zero differential and is carried forward along quasi-isomorphisms, so the Layer 7 criteria have a target to prove.
- **Polynomial homotopy and the square** — [`DGAlgHom.Homotopic`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/RationalHomotopy/PolynomialHomotopy.html#TauCeti.DGAlgHom.Homotopic) relates the two ends of a DG map into `A ⊗ Λ(t, dt)`. The square `I ⊗ I` has its [diagonal](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/RationalHomotopy/Polynomial/Square.html#TauCeti.PolynomialInterval.diagonal) and [an extension of corner-compatible edge forms](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/RationalHomotopy/Polynomial/Square.html#TauCeti.PolynomialInterval.exists_tensorEval_eq_and_firstEval_eq), and transitivity needs both.

### Roadmap coverage

- **Layer 1 (partial):** 1.1, 1.2 and 1.3 are proved, along with restriction to a subset of generators, generator projections, Sullivan inclusions and the indecomposables. Missing: the splitting `ΛV ⊗ ΛW ≅ Λ(V ⊕ W)` and Hirsch and relative Sullivan extensions.
- **Layer 2 (partial):** for 2.1, the interval, its evaluations, the square's diagonal and the surjectivity of `ρ` are in. General facts on pullbacks and kernels of quasi-isomorphisms have also landed, but `ρ` is not yet shown to be a quasi-isomorphism. 2.2 is proved in the absolute case only. 2.3 is in except for transitivity. 2.4 and 2.5 have not started.
- **Layer 4 (partial):** only the degree-zero [simplicial algebra of polynomial coordinates](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/RationalHomotopy/PolynomialSimplex/Simplicial.html#TauCeti.PolynomialSimplex.simplicialAlgebra) from 4.1 is in. A functorial algebraic de Rham DG algebra of commutative algebras now exists, but it has not been connected to `A_PL(Δ•)`.
- **Layer 7 (partial):** the 7.1 definition is in, with the zero-differential check and forward transport along quasi-isomorphisms. Missing: the converse transport and zigzag description for connected algebras, tensor products, and 7.2–7.4.
- **Layers 3, 5 and 6 (untouched).**

## The frontier

- **Transitivity of homotopy (2.1, 2.3)** — show that the edge restriction `ρ : I ⊗ I → I ×_K I` is a quasi-isomorphism. The new kernel and pullback results cover the target side. Then lift the pair of homotopies through `id_A ⊗ ρ` and compose with the diagonal. Homotopy classes (2.4) wait on this.
- **The relative lifting lemma (2.2)** — state it as `IsSullivanAlgebra.exists_lift`, add the relative version for `A → A ⊗ ΛV`, and show that two lifts are homotopic relative to `A`.
- **The formality criterion for minimal algebras (7.2)** — its prerequisites, 1.2 and the 7.1 definition, are both in place.
- **Polynomial forms on simplices (4.1–4.2)** — extend the coordinate algebra to the DG algebra `A_PL(Δ•)` with the forms `dtᵢ`, then prove the polynomial Poincaré lemma and extendability.
- **Existence of minimal models (3.1)** — the Sullivan-inclusion and filtration API is in place. Hirsch extensions from 1.2 are still the missing prerequisite.
