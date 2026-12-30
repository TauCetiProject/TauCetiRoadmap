<!--tauceti-status:v1 {"roadmap":"GlobalQuadraticForms","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","remaining":"align the name Integral Lattices cites for 8.4 (equivalent_of_locallyEquivalent) with QuadraticForm.LocallyEquivalent.equivalent","state":"done"}],"readme_sha":"6611e03ebf7abd4261cc57287b962d61a6dbe7b3083d48131e833bd23dd7511d","roadmap":"GlobalQuadraticForms","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: GlobalQuadraticForms

This file documents the status of the GlobalQuadraticForms roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer is done. Hasse–Minkowski holds over every number field for isotropy, representation and isometry. Regular forms are classified by their local invariants, and the admissible systems are exactly the invariants that occur. The image of the global-to-local Witt map is now described through those systems. What remains is a naming mismatch with a downstream consumer.

### Named results

- **The complete invariant theorem** — two regular forms over a number field are isometric exactly when they have the same rank, discriminant, finite Hasse signs and real positive indices (O'Meara 66:5). On isometry classes, the system of invariants is [a bijection onto the admissible systems](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/CompleteInvariant.html#TauCeti.RegularFormClass.globalInvariantsEquiv) ([`QuadraticForm.equivalent_iff_globalInvariants_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/CompleteInvariant.html#QuadraticForm.equivalent_iff_globalInvariants_eq)).
- **The Hasse–Minkowski theorem** — a quadratic form over `K` is isotropic exactly when it is isotropic at every finite and every real place (O'Meara 66:1) ([`QuadraticForm.not_anisotropic_iff_isLocallyIsotropic`](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/Isotropy.html#QuadraticForm.not_anisotropic_iff_isLocallyIsotropic)).
- **Hasse–Minkowski for isometry** — two regular forms are isometric over `K` exactly when they are isometric at every finite and real place (O'Meara 66:4). It is deduced from the matching theorem for [representation of one form by another](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/Isometry.html#QuadraticForm.isRepresentedBy_iff_locallyRepresents) ([`QuadraticForm.equivalent_iff_locallyEquivalent`](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/Isometry.html#QuadraticForm.equivalent_iff_locallyEquivalent)).
- **Existence with prescribed local behaviour** — regular local forms of rank `n ≥ 1` are the localizations of one regular global form of discriminant `d` exactly when three conditions hold: their discriminants come from `d`, their Hasse signs have finite support, and the product formula holds (O'Meara 72:1) ([`exists_form_discr_eq_equivalent_at_all_places_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/Realization/LocalForms.html#TauCeti.NumberField.QuadraticForm.exists_form_discr_eq_equivalent_at_all_places_iff)).
- **The image of the global-to-local Witt map** — a family of local Witt classes comes from `K` exactly when its finite Witt invariants and real signatures match an admissible system of invariants. Together with [injectivity](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/WittLocalization.html#TauCeti.WittRing.globalToLocal_injective), this describes the global Witt ring inside the product of the local ones ([`TauCeti.WittRing.mem_range_globalToLocal_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/Realization/WittClasses.html#TauCeti.WittRing.mem_range_globalToLocal_iff)).

### Notable definitions and infrastructure

- **Local equivalence as equality of invariants** — two regular forms are isometric at every place exactly when their systems of invariants agree ([`QuadraticForm.locallyEquivalent_iff_globalInvariants_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/Classification.html#QuadraticForm.locallyEquivalent_iff_globalInvariants_eq)). Combined with the isometry theorem, this gives uniqueness and the complete invariant theorem.
- **Witt cancellation in equal rank** — regular forms of the same rank [have the same Witt class exactly when they are isometric](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Witt/Ring.html#TauCeti.wittClass_formClass_eq_iff_equivalent). This lets statements about forms and statements about Witt classes be traded at each place.
- **Transport along field isomorphisms** — forms, classes, Hilbert symbols and systems of invariants move along ring isomorphisms of number fields. The systems [reindex along the correspondences of places](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/Transport/Invariants.html#TauCeti.NumberField.QuadraticForm.GlobalFormInvariants.mapRingEquiv) and preserve admissibility.

### Roadmap coverage

All five layers are done.

- **Layer 4:** the global square theorem, the norm-form adapter and the transport bookkeeping of 4.1 are all done.
- **Layers 5 and 6:** done. This covers the binary, ternary and quaternary cases, Hasse–Minkowski isotropy, representation of scalars and of forms, and isometry.
- **Layers 7 and 8:** done. This covers existence from admissible data, uniqueness, the classification bijection, global hyperbolicity, and Witt injectivity together with the image of the Witt map. 8.4 is the reverse direction of 6.3.
- **Worked examples:** all are in place.
  - `⟨1, θ, θ⟩` over `ℚ(√5)`.
  - `⟨1, 1, −3⟩`, which is anisotropic exactly at `ℚ₂` and `ℚ₃`.
  - `⟨1, 1, −1⟩ ≅ ⟨1, 2, −2⟩`.
  - The Layer 8 example: the Witt class of `⟨1, 1, −3⟩ ⊥ ⟨−1, −1, 1⟩` over `ℚ` [is nonzero](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/WorkedExamples/WittClass.html#TauCeti.NumberField.QuadraticForm.wittClass_sumTwoSquaresSubThreeSq_prod_neg_sumTwoSquaresSubSq_ne_zero).

## The frontier

- **The name consumers cite for 8.4** — according to the README, Integral Lattices cites this result as `equivalent_of_locallyEquivalent`. The tree has no declaration of that name; the theorem is [`QuadraticForm.LocallyEquivalent.equivalent`](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/Isometry.html#QuadraticForm.LocallyEquivalent.equivalent). Either the consumer contract or an alias must change to match.
- **Universe generality of the classification** — the evidence here does not show whether the complete invariant theorem and its bijection are stated for number fields in every universe. Nothing in the roadmap blocks this.
