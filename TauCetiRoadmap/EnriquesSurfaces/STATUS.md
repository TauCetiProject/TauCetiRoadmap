<!--tauceti-status:v1 {"roadmap":"EnriquesSurfaces","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239","ts":"2026-12-21T15:16:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"surface Riemann–Roch with K and surface trace duality (0.1); lines-in-the-dual comparison (0.2); polarized isomorphism groupoids (0.3)","state":"partial"},{"id":"Layer 1","remaining":"canonical cover and Pic→Num kernel {O,K}, Witt lift, Picard specialization, integral marking; half-fibres and Φ in 1.6","state":"partial"},{"id":"Layer 2","remaining":"hyperelliptic classification (2.1), double-cover trace/norm/discriminant API, embedded resolution of curves, plane models","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"reverse inclusions of Cossec–Dolgachev Prop. 1; extra reflection in r; discriminant gluing into M; tying primes of |Sp₈(F₂)| to tame characteristic","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"584447cbbb8ca37cc756902e44f1e0043432dd4700f300d81249361e74c972dd","roadmap":"EnriquesSurfaces","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239"}-->
# Status: EnriquesSurfaces

This file documents the status of the EnriquesSurfaces roadmap up until `08f33bc` (2026-12-21T15:16:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 5's lattice and Coxeter theory is nearly complete. The full image of the T246 group modulo two, and the orders of its kernels, are proved. Layers 0–2 have substantial surface theory and now an actual Enriques-surface predicate, but none of the canonical-cover, lifting or double-plane theorems. Layers 3, 4, 6 and 7 have not begun.

### Named results

- **The Reye lattice normal form**: the span R of the ten T246 roots of an isotropic 10-sequence is isometric to U ⊕ E₇(−1) ⊕ ⟨−2⟩ ([`reyeLatticeIsometry`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Enriques/ReyeLattice.html#LinearMap.BilinForm.IsotropicTenSequence.reyeLatticeIsometry)).
- **The T246 Coxeter group as the reflection group of R**: by Tits' theorem, the simple generators map isomorphically onto the reflections in the βᵢ ([`reyeActionEquiv`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Reye/Lattice.html#LinearMap.BilinForm.IsotropicTenSequence.reyeActionEquiv)). The action [extends uniquely and faithfully](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Reye/Lattice.html#LinearMap.BilinForm.IsotropicTenSequence.eq_latticeAction_iff) to the lattice M spanned by the sequence.
- **The image of W modulo two**: W maps onto the isometries of q on R/2R that fix the polar radical pointwise, a split extension of Sp₈(F₂) by 2⁸ shears ([`range_reyeReductionAction`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Reye/ReductionImage.html#TauCeti.range_reyeReductionAction)). Surjectivity onto Sp₈(F₂) uses [transvection generation of the symplectic group](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Isometry/SymplecticGeneration.html#LinearMap.BilinForm.IsAlt.eq_top_of_symplecticTransvection_mem).
- **The indices of the congruence kernels**: [W : Wbar(2)] = |Sp₈(F₂)| = 2¹⁶·3⁵·5²·7·17 and [W : W(2)] = 2⁸|Sp₈(F₂)| ([`index_ker_reyeReductionAction`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Reye/Order.html#TauCeti.index_ker_reyeReductionAction)). Both rest on the general [order of a finite symplectic group](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SymplecticGroup/Card.html#LinearMap.BilinForm.IsAlt.card_isometryGroup).
- **Nodal curves on an Enriques surface**: over an algebraically closed field, a smooth connected curve has negative square exactly when it is a smooth rational curve, and then its square is −2 ([`classIntersectionNumber_self_neg_iff_exists_iso_projectiveLine`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EnriquesSurface/Basic.html#TauCeti.AlgebraicGeometry.IsEnriques.classIntersectionNumber_self_neg_iff_exists_iso_projectiveLine)).

### Notable definitions and infrastructure

- The predicate [`IsEnriques`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EnriquesSurface/Basic.html#TauCeti.AlgebraicGeometry.IsEnriques) puts the general surface theory on an actual Enriques surface. It already gives [numerical triviality of K](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EnriquesSurface/Basic.html#TauCeti.AlgebraicGeometry.IsEnriques.classIntersectionNumber_canonicalBundle_left_eq_zero), adjunction, and invariance under base change.
- The [base ideal](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/BaseIdeal/Basic.html#TauCeti.AlgebraicGeometry.InvertibleSheaf.baseIdeal) of a family of sections and its [resolved sections](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/BaseIdeal/Blowup.html#TauCeti.AlgebraicGeometry.InvertibleSheaf.resolvedSections) on the blowup resolve a linear system. This is the machinery the double-plane construction needs.
- The [scheme of square roots](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/VectorBundle/TotalSpace/SquareRoot.html#TauCeti.AlgebraicGeometry.squareRootScheme) of a section of E ⊗ E carries double covers branched along it.

### Roadmap coverage

**Layer 0 is partial.** §0.1 has point blowups and their Picard groups, the canonical discrepancy and field-extension laws. It also has [adjunction for smooth curves on a surface](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/SurfaceIntersection/Adjunction.html#AlgebraicGeometry.Scheme.IdealSheafData.IsEffectiveCartier.two_mul_genus_sub_two_eq_classIntersectionNumber) and [Riemann–Roch without the canonical class](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/SurfaceIntersection/EulerCharacteristic.html#TauCeti.AlgebraicGeometry.Chow.two_mul_eulerCharBelow). §0.2 has base ideals, zero schemes and resolution. Missing are surface Riemann–Roch in its canonical-class form, surface trace duality, the lines-in-the-dual comparison and all of §0.3.

**Layer 1 is partial.** There is an Enriques-surface predicate with numerically trivial K and nodal curves, and §1.6 has its lattice-level nef-chamber reduction. The canonical cover, the Pic→Num kernel {O, K}, the Witt lift, Picard specialization and the integral marking are not found.

**Layer 2 is partial.** It has the branch transform, the square-root scheme and the degree of finite flat maps to the plane. It lacks the hyperelliptic classification, embedded resolution and the trace/norm/discriminant API.

**Layer 5 is partial but close.** §5.1 is done. §5.2 lacks the extra reflection in r. §5.3 has the full reduction image, both quotient identifications and the kernel indices with their primes 2, 3, 5, 7, 17. It lacks the reverse inclusions of Proposition 1, general discriminant gluing of R-isometries into M, and the link from those primes to a tame characteristic condition.

**Layers 3, 4, 6 and 7 are untouched.**

## The frontier

- **Cossec–Dolgachev Proposition 1**: W(2) is proved to contain the normal closure of B and K. What remains is the reverse containment. With that in hand, part (ii) should follow from the full image, the shear G and the transitivity of Sp(V) on V* ∖ 0.
- **The rest of Layer 5**: the extra reflection in r and its chamber comparison, and discriminant gluing for R-isometries beyond W. The prime computation also has to be tied to the tame characteristic hypothesis.
- **The rest of Layer 0**: surface Riemann–Roch with the canonical class, surface trace duality, the lines-in-the-dual comparison and the polarized groupoids of §0.3.
- **Layer 1 integral marking**: the kernel {O, K} and Num(S) ≅ U ⊕ E₈(−1) would put the Layer 5 lattice on an actual surface. They need the canonical cover, K3Surfaces K0.A and the Witt-vector lift of §1.1.
- **The square-four double plane (§§2.1–2.3)**: this needs the hyperelliptic classification, which in turn needs half-fibres and Φ from §1.6. It also needs embedded resolution of curves and the double-cover trace and discriminant.
