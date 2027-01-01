<!--tauceti-status:v1 {"roadmap":"EnriquesSurfaces","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"surface Riemann–Roch with K and surface trace duality (0.1); lines-in-the-dual comparison (0.2); polarized isomorphism groupoids (0.3)","state":"partial"},{"id":"Layer 1","remaining":"canonical cover and Pic→Num kernel {O,K}, Witt lift, Picard specialization, marking of Num(S); half-fibres and Φ in 1.6","state":"partial"},{"id":"Layer 2","remaining":"hyperelliptic classification (2.1), double-cover trace/norm/discriminant API, embedded resolution of curves, plane models","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"reverse inclusions of Cossec–Dolgachev Prop. 1; tying primes of |Sp₈(F₂)| to tame characteristic; geometric nodal-congruence comparison","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"584447cbbb8ca37cc756902e44f1e0043432dd4700f300d81249361e74c972dd","roadmap":"EnriquesSurfaces","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: EnriquesSurfaces

This file documents the status of the EnriquesSurfaces roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 5's lattice and Coxeter theory is nearly complete. Its open items are the normal-closure half of Cossec–Dolgachev Proposition 1, the tie to a characteristic hypothesis, and the comparison with the geometric Reye family. Layers 0–2 have substantial surface theory and an Enriques-surface predicate, but none of the canonical-cover, lifting or double-plane theorems. Layers 3, 4, 6 and 7 have not begun.

### Named results

- **The Reye lattice normal form** — the span R of the ten T246 roots of an isotropic 10-sequence is isometric to U ⊕ E₇(−1) ⊕ ⟨−2⟩ ([`reyeLatticeIsometry`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Enriques/ReyeLattice.html#LinearMap.BilinForm.IsotropicTenSequence.reyeLatticeIsometry)).
- **The T246 Coxeter group as the reflection group of R** — by Tits' theorem, the simple generators map isomorphically onto the reflections in the βᵢ ([`reyeActionEquiv`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Reye/Lattice.html#LinearMap.BilinForm.IsotropicTenSequence.reyeActionEquiv)).
- **The image of W modulo two** — W maps onto the isometries of q on R/2R that fix the polar radical pointwise, a split extension of Sp₈(F₂) by 2⁸ shears ([`range_reyeReductionAction`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Reye/ReductionImage.html#TauCeti.range_reyeReductionAction)). It follows that [W : W(2)] = 2⁸·|Sp₈(F₂)|, with |Sp₈(F₂)| = 2¹⁶·3⁵·5²·7·17 ([`index_ker_reyeReductionAction`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Reye/Order.html#TauCeti.index_ker_reyeReductionAction)).
- **The extra reflection and its semidirect product** — the reflection in r = δ − 2f₁₀ lies outside W. Together with W it generates a group isomorphic to T246 extended by one node on an infinite edge ([`reyeExtendedActionEquiv`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Reye/ExtendedGroup.html#LinearMap.BilinForm.IsotropicTenSequence.reyeExtendedActionEquiv)). That group is the semidirect product of the normal closure of s_r by W ([`ker_reyeExtendedReflectionGroupRetraction`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Reye/ExtendedGroup.html#LinearMap.BilinForm.IsotropicTenSequence.ker_reyeExtendedReflectionGroupRetraction)).
- **Extension of isometries from R to M** — every isometry of R extends uniquely to the unimodular lattice M spanned by the sequence. This identifies O(R) with the stabilizer of R in O(M) ([`extendIsometryEquiv`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Reye/IsometryExtension.html#LinearMap.BilinForm.IsotropicTenSequence.extendIsometryEquiv)).

### Notable definitions and infrastructure

- The predicate [`IsEnriques`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EnriquesSurface/Basic.html#TauCeti.AlgebraicGeometry.IsEnriques) puts the general surface theory on an actual Enriques surface. It gives numerical triviality of K, adjunction, invariance under base change, and [the characterization of nodal curves](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EnriquesSurface/Basic.html#TauCeti.AlgebraicGeometry.IsEnriques.classIntersectionNumber_self_neg_iff_exists_iso_projectiveLine) as the smooth rational curves, of square −2.
- The [base ideal](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/BaseIdeal/Basic.html#TauCeti.AlgebraicGeometry.InvertibleSheaf.baseIdeal) of a family of sections, with its resolution on the blowup, is what the double-plane construction needs.
- The [parabolic retraction](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Parabolic/Retraction.html#CoxeterSystem.parabolicRetraction) of a Coxeter group kills the nodes that meet the rest only along even or infinite edges. With [faithfulness from a nonempty chamber](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Geometric/Chamber.html#CoxeterSystem.injective_of_forall_apply_pos), it handles reflection groups whose roots are linearly dependent.

### Roadmap coverage

**Layer 0 is partial.** §0.1 has point blowups, canonical discrepancy, adjunction, field-extension laws and Riemann–Roch without the canonical class. §0.2 has base ideals, zero schemes and resolution. Still missing: surface Riemann–Roch in its canonical-class form, surface trace duality, the lines-in-the-dual comparison and all of §0.3.

**Layer 1 is partial.** It has the Enriques predicate and the lattice-level nef-chamber reduction. On the lattice side, [every even unimodular lattice of signature (1,0,9) is isometric to U ⊕ E₈(−1)](https://taucetiproject.org/docs/TauCeti/NumberTheory/IntegralLattice/Unimodular/Enriques.html#TauCeti.IntegralLattice.nonempty_isometry_enriquesNumericalLattice). The canonical cover, the Pic→Num kernel {O, K}, the Witt lift, Picard specialization, the marking of Num(S) and the half-fibres and Φ of §1.6 are not found.

**Layer 2 is partial.** It has the branch transform, the square-root scheme and the degree of finite flat maps to the plane. It lacks the hyperelliptic classification, embedded resolution and the trace/norm/discriminant API.

**Layer 5 is partial but close.** §5.2 is now done, including the extra reflection in r. §5.1 is done except its comparison with the geometric nodal-congruence class. §5.3 is done except for the reverse inclusions of Proposition 1 and the link from the primes 2, 3, 5, 7, 17 to a tame characteristic condition. Extension of R-isometries to M is done.

**Layers 3, 4, 6 and 7 are untouched.** No Reye congruences, Coble transformations, presentation groupoids or Averbukh types were found.

## The frontier

- **Cossec–Dolgachev Proposition 1** — the normal closure of B and K is proved to lie in W(2). The reverse containment remains. Part (ii) should then follow from the full image, the shear G and the transitivity of Sp(V) on V* ∖ 0.
- **The tame-prime condition** — the primes dividing |Sp₈(F₂)| are computed ([`primeFactors_index_ker_reyeSymplecticAction`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Reye/Order.html#TauCeti.primeFactors_index_ker_reyeSymplecticAction)). Nothing yet ties them to a characteristic hypothesis on a surface.
- **Layer 1 integral marking** — the lattice classification is in place. The kernel {O, K} and Num(S) ≅ U ⊕ E₈(−1) still need the canonical cover, K3Surfaces K0.A and the Witt-vector lift of §1.1.
- **The rest of Layer 0** — surface Riemann–Roch with the canonical class, surface trace duality, the lines-in-the-dual comparison and the polarized groupoids of §0.3.
- **The square-four double plane (§§2.1–2.3)** — this needs the hyperelliptic classification, hence half-fibres and Φ from §1.6, plus embedded resolution and the double-cover discriminant.
