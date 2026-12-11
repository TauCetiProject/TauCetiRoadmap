<!--tauceti-status:v1 {"roadmap":"GroupActionsOnRiemannSurfaces","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"0.5 surface-kernel correspondence, 0.6 quotients with Hurwitz sorting, 0.7 triangle-group and permutation-triple dictionary","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"the combinatorial Hurwitz bound 4.3 is now within reach from the 1/42 minimum","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"b708c136a3155066301a52646d8e74aeef738524fbfef618f59b5147276ffc55","roadmap":"GroupActionsOnRiemannSurfaces","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: GroupActionsOnRiemannSurfaces

This file documents the status of the GroupActionsOnRiemannSurfaces roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 0, the algebra of signatures and generating vectors, has started. Its first four sections (signatures, the carrier, the two actions, the signature group) are substantially in place. The surface-kernel correspondence, quotients of actions and the triangle dictionary are still missing. Nothing geometric (Layers 1–8) has begun.

### Named results

- **The 1/42 minimum of the Riemann–Hurwitz quantity.** Every hyperbolic signature has μ(σ) ≥ 1/42, with equality exactly for (0; 2, 3, 7). This is the input to the Hurwitz bound 84(g − 1). See [`one_div_forty_two_le_mu`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Signature.html#TauCeti.Signature.one_div_forty_two_le_mu) and [`mu_eq_one_div_forty_two_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Signature.html#TauCeti.Signature.mu_eq_one_div_forty_two_iff).
- **The Riemann–Hurwitz equation for a signature.** The rational genus g of an action of a group of order n satisfies 2g − 2 = nμ(σ). The genus exceeds 1 exactly when σ is hyperbolic. See [`two_mul_genusOfOrder_sub_two`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Signature.html#TauCeti.Signature.two_mul_genusOfOrder_sub_two).
- **The triangle trichotomy as the sign of μ.** For (0; a, b, c), μ is minus the orbifold Euler characteristic. Hence μ < 0, μ = 0 and μ > 0 are exactly the spherical, Euclidean and hyperbolic triangle signatures. See [`mu_eq_neg_orbifoldEulerChar`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Signature.html#TauCeti.Signature.mu_eq_neg_orbifoldEulerChar).
- **The universal property of the signature group.** Homomorphisms from Γ(σ) to G correspond to handle and peripheral tuples satisfying the surface relation and the power relations. In genus zero, Γ(σ) is a quotient of the free group of rank r − 1. See [`homEquiv`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/PresentedGroup.html#TauCeti.SignatureGroup.homEquiv) and [`lift_C_castLE_surjective_of_h_eq_zero`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/PresentedGroup.html#TauCeti.SignatureGroup.lift_C_castLE_surjective_of_h_eq_zero).

### Notable definitions and infrastructure

- **Signatures** ([`Signature`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Signature.html#TauCeti.Signature)) carry the rational quantity μ and the [hyperbolicity predicate](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Signature.html#TauCeti.Signature.IsHyperbolic). The README's hyperbolicity cases are proved, each settled by quotient genus and number of branch points. A sorting constructor from a list of periods supports the LMFDB-style comparison of signatures.
- **Generating vectors** ([`GenVector`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Basic.html#TauCeti.GenVector)) are the combinatorial side of the Riemann existence criterion. They come with the Aut(G)-action, simultaneous conjugation, and the [conjugation class](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Basic.html#TauCeti.GenVector.innClass) that the LMFDB counts. The basic emptiness criteria from §0.2 are also proved.
- **The signature group** ([`SignatureGroup`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/PresentedGroup.html#TauCeti.SignatureGroup)) is presented on handle generators A, B and peripheral generators C. It is the domain of the surface-kernel epimorphisms that §0.5 and Layer 2 need.

### Roadmap coverage

Layer 0 is partial. §§0.1–0.4 are essentially done. The recorded declarations do not settle every small item, such as finiteness of the vector type. §0.5 (generating vectors as surface-kernel epimorphisms), §0.6 (quotients of an action with Hurwitz sorting) and §0.7 (the triangle-group and permutation-triple dictionary) have not landed. Layers 1–8 are untouched: the geometric carriers (the automorphism group of a compact Riemann surface, the quotient surface, monodromy), the existence criterion, the braid and topological classes, the Hurwitz and Wiman bounds, Singerman's list, Macbeath, Eichler and the Jacobian decomposition, and the hgcwa record.

## The frontier

- **Surface-kernel correspondence (§0.5).** Restrict the universal property to surjective homomorphisms with exact peripheral orders, giving an equivalence with generating vectors that is evaluation on A, B, C. Its prerequisites, §§0.2–0.4, are now in place.
- **The Hurwitz bound, combinatorial form (§4.3).** |G| ≤ 84(g − 1) for a generating vector of hyperbolic signature, with equality only at (0; 2, 3, 7). Both inputs, the Riemann–Hurwitz equation and the 1/42 minimum, are proved. The geometric form needs the Layer 2 criterion.
- **Triangle dictionary (§0.7).** The isomorphism Γ(0; m₁, m₂, m₃) ≃* `TriangleGroup m₃ m₂ m₁` with the reversed assignment, and the passage to permutation triples. This needs only the existing triangle-group and permutation-triple APIs.
- **Quotients of an action (§0.6).** Projection along a surjection with Hurwitz-move sorting. It depends on the Hurwitz braid action of the inverse-Galois roadmap (IG.3.2).
- **Layer 1 carriers.** The automorphism group and the quotient Riemann surface. Finiteness of Aut X for g ≥ 2 is routed through the modular-forms (10B) and algebraic-curves (Layer 11) roadmaps, so it is blocked on them.
