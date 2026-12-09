<!--tauceti-status:v1 {"roadmap":"RationalHomotopyModels","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the splitting ΛV ⊗ ΛW ≅ Λ(V ⊕ W); Hirsch and relative Sullivan extensions","state":"partial"},{"id":"Layer 2","remaining":"ρ a quasi-isomorphism, transitivity of homotopy, relative lifting and uniqueness of lifts, homotopy classes (2.4), model structure (2.5)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"the forms dtᵢ and differential on A_PL(Δ•), filtration, Poincaré lemma, A_PL(X), the polynomial de Rham theorem","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"a65c1476269e7285f571f07fa22e30ef6877cc443565aabc5c0eaa431637ad40","roadmap":"RationalHomotopyModels","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: RationalHomotopyModels

This file documents the status of the RationalHomotopyModels roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 has all three of its theorems and most of its API. Only the tensor splitting and the Hirsch and relative extensions are missing. Layer 2 is partial: the interval, the lifting lemma and most of the homotopy relation are in, but transitivity, homotopy classes and the model structure are not. Layer 4 has begun, with polynomial coordinates on simplices in degree zero. Minimal models, Quillen's side, spaces and formality (Layers 3, 5, 6 and 7) have not begun.

### Named results

- **The universal property of `ΛV`** — when `2` is invertible, choosing images of the generators in the right degrees determines a unique algebra map from a free graded-commutative algebra into any graded-commutative algebra ([`IsFreeGradedCommutative.existsUnique_algHom`](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/FreeGradedCommutative.html#TauCeti.IsFreeGradedCommutative.existsUnique_algHom)).
- **The indecomposables criterion for minimality** — a Sullivan algebra is minimal exactly when the differential it induces on `A⁺ ⧸ A⁺ · A⁺` vanishes ([`IsSullivanAlgebra.isMinimal_iff_indecomposables_map_eq_zero`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/RationalHomotopy/SullivanAlgebra.html#TauCeti.IsSullivanAlgebra.isMinimal_iff_indecomposables_map_eq_zero)).
- **The lifting lemma** — DG maps out of a free graded-commutative algebra on well-ordered generators, each with differential in the subalgebra of the earlier ones, lift along surjective quasi-isomorphisms ([`IsFreeGradedCommutative.exists_dgAlgHom_comp_eq`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/RationalHomotopy/Lifting.html#TauCeti.IsFreeGradedCommutative.exists_dgAlgHom_comp_eq)).
- **The interval is contractible** — in characteristic zero, integration from any point contracts `Λ(t, dt)` onto that point. Consequently, for every DG algebra `A`, each evaluation `A ⊗ Λ(t, dt) → A` is a quasi-isomorphism ([`PolynomialInterval.tensorEval_cohomologyMap_bijective`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/RationalHomotopy/PathObject.html#TauCeti.PolynomialInterval.tensorEval_cohomologyMap_bijective)). In characteristic `p` this fails, because `t^(p−1) dt` is closed but not exact.
- **Homotopy invariance of cohomology** — in characteristic zero, maps joined by a polynomial homotopy `M → A ⊗ Λ(t, dt)` induce the same map on cohomology ([`DGAlgHom.Homotopic.cohomologyMap_eq`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/RationalHomotopy/PolynomialHomotopy.html#TauCeti.DGAlgHom.Homotopic.cohomologyMap_eq)).

### Notable definitions and infrastructure

- **Sullivan algebras and their inclusions** — [`IsSullivanAlgebra`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/RationalHomotopy/SullivanAlgebra.html#TauCeti.IsSullivanAlgebra) and [`IsMinimalSullivanAlgebra`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/RationalHomotopy/SullivanAlgebra.html#TauCeti.IsMinimalSullivanAlgebra) are what the Layer 3 theorems are about. The subalgebra on any lower set of the generators [is again Sullivan](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/RationalHomotopy/SullivanAlgebra.html#TauCeti.IsSullivanAlgebra.restrict), which supports generator-by-generator induction.
- **Polynomial homotopy and the square** — [`DGAlgHom.Homotopic`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/RationalHomotopy/PolynomialHomotopy.html#TauCeti.DGAlgHom.Homotopic) relates the two ends of a DG map into `A ⊗ Λ(t, dt)`. The square `I ⊗ I` already has its [diagonal](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/RationalHomotopy/Polynomial/Square.html#TauCeti.PolynomialInterval.diagonal) and [the extension of corner-compatible edge forms](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/RationalHomotopy/Polynomial/Square.html#TauCeti.PolynomialInterval.exists_tensorEval_eq_and_firstEval_eq), both of which transitivity needs.
- **Polynomial coordinates on simplices** — [`PolynomialSimplex.simplicialAlgebra`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/RationalHomotopy/PolynomialSimplex/Simplicial.html#TauCeti.PolynomialSimplex.simplicialAlgebra) assembles the barycentric coordinate rings into a simplicial algebra, with vertex maps acting by fibre sums. It is the degree-zero part of `A_PL(Δ•)`.

### Roadmap coverage

- **Layer 1 (partial):** 1.1, 1.2 and 1.3 are proved, along with restriction to a subset of generators, Sullivan inclusions and the indecomposables. Missing: the splitting `ΛV ⊗ ΛW ≅ Λ(V ⊕ W)` and Hirsch and relative Sullivan extensions.
- **Layer 2 (partial):**
  - **2.1:** the interval, its evaluations, the square's diagonal and the surjectivity of `ρ` are in. That `ρ` is a quasi-isomorphism is not yet stated.
  - **2.2:** proved in the absolute case. The relative form and the homotopy uniqueness of lifts are missing.
  - **2.3:** everything except transitivity is in.
  - **2.4 and 2.5:** not started.
- **Layer 4 (partial):** only the simplicial structure on degree-zero coordinates from 4.1 is in. The forms `dtᵢ`, the differential, the filtration, the Poincaré lemma, `A_PL(X)` and the de Rham theorem are missing.
- **Layers 3, 5, 6 and 7 (untouched):** nothing has landed.

## The frontier

- **Transitivity of homotopy (2.1, 2.3)** — show that the edge restriction `ρ : I ⊗ I → I ×_K I` is a quasi-isomorphism, using the new contraction and Künneth. Then lift the pair of homotopies through `id_A ⊗ ρ` with the lifting lemma, and compose with the diagonal.
- **The relative lifting lemma (2.2)** — state it as `IsSullivanAlgebra.exists_lift`, add the relative version for `A → A ⊗ ΛV`, and show that two lifts are homotopic relative to `A`.
- **Homotopy classes (2.4)** — show that composing with a quasi-isomorphism is a bijection on homotopy classes of maps out of a Sullivan algebra. This needs transitivity first.
- **Polynomial forms on simplices (4.1–4.2)** — extend the coordinate simplicial algebra to the DG algebra `A_PL(Δ•)` with the forms `dtᵢ`, then prove the polynomial Poincaré lemma and extendability. The interval contraction is the model for the `n = 1` case.
- **Existence of minimal models (3.1)** — the Sullivan-inclusion API is now in place. Hirsch extensions from 1.2 are still the missing prerequisite.
