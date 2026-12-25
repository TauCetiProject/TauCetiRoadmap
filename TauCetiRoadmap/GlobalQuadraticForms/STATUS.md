<!--tauceti-status:v1 {"roadmap":"GlobalQuadraticForms","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"}],"readme_sha":"6611e03ebf7abd4261cc57287b962d61a6dbe7b3083d48131e833bd23dd7511d","roadmap":"GlobalQuadraticForms","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: GlobalQuadraticForms

This file documents the status of the GlobalQuadraticForms roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer is done. Hasse–Minkowski holds over every number field for isotropy, representation and isometry, and regular forms are classified by their local invariants, with the admissible systems exactly the invariants that occur. The transport of systems of invariants along field isomorphisms, the last open part of Layer 4, is now in place, and the `ℚ(√5)` worked example is closed. What remains is a naming mismatch with a downstream consumer.

### Named results

- **The complete invariant theorem** — two regular forms over a number field are isometric exactly when they have the same rank, discriminant, finite Hasse signs and real positive indices (O'Meara 66:5). On isometry classes, the system of invariants is [a bijection onto the admissible systems](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/CompleteInvariant.html#TauCeti.RegularFormClass.globalInvariantsEquiv) ([`QuadraticForm.equivalent_iff_globalInvariants_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/CompleteInvariant.html#QuadraticForm.equivalent_iff_globalInvariants_eq)).
- **The Hasse–Minkowski theorem** — a quadratic form over `K` is isotropic exactly when it is isotropic at every finite and every real place (O'Meara 66:1) ([`QuadraticForm.not_anisotropic_iff_isLocallyIsotropic`](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/Isotropy.html#QuadraticForm.not_anisotropic_iff_isLocallyIsotropic)).
- **Hasse–Minkowski for isometry** — two regular forms are isometric over `K` exactly when they are isometric at every finite and real place (O'Meara 66:4). It is deduced from the matching theorem for [representation of one form by another](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/Isometry.html#QuadraticForm.isRepresentedBy_iff_locallyRepresents) ([`QuadraticForm.equivalent_iff_locallyEquivalent`](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/Isometry.html#QuadraticForm.equivalent_iff_locallyEquivalent)).
- **Existence with prescribed local behaviour** — regular local forms of rank `n ≥ 1` are the localizations of one regular global form of discriminant `d` exactly when their discriminants come from `d`, their Hasse signs have finite support, and the product formula holds (O'Meara 72:1) ([`exists_form_discr_eq_equivalent_at_all_places_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/Realization/LocalForms.html#TauCeti.NumberField.QuadraticForm.exists_form_discr_eq_equivalent_at_all_places_iff)).
- **The global square theorem** — a unit of `K` that is a square in `K_v` at every finite place outside a finite set is a square in `K`, with nothing assumed at the real places (O'Meara 65:15) ([`Units.isSquare_of_isSquare_unitAtFinitePlace_of_notMem`](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/Squares.html#Units.isSquare_of_isSquare_unitAtFinitePlace_of_notMem)).

### Notable definitions and infrastructure

- **Local equivalence as equality of invariants** — two regular forms are isometric at every place exactly when their systems of invariants agree ([`QuadraticForm.locallyEquivalent_iff_globalInvariants_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/Classification.html#QuadraticForm.locallyEquivalent_iff_globalInvariants_eq)). Combined with the isometry theorem, this gives uniqueness and the complete invariant theorem.
- **Hilbert symbols as cohomological invariants** — at every finite and real place the Hilbert symbol is [the sign of the cohomological invariant](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/CohomologicalSymbol.html#TauCeti.hilbertSymbol_unitAtFinitePlace_eq_neg_one_uzpow), so the product of the local symbols reads as a cohomological reciprocity sum.
- **Transport along field isomorphisms** — forms, classes, Hilbert symbols and the local predicates move along ring isomorphisms of number fields. Systems of invariants now [reindex along the correspondences of places](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/Transport/Invariants.html#TauCeti.NumberField.QuadraticForm.GlobalFormInvariants.mapRingEquiv), preserving admissibility and carrying [local realizations](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/Transport/Invariants.html#TauCeti.NumberField.QuadraticForm.GlobalFormInvariants.IsLocalRealization.mapRingEquiv) with them. Section 4.1 uses this machinery to move results between universes.

### Roadmap coverage

All five layers are done.

- **Layer 4:** the global square theorem (4.2) and the norm-form adapter (4.3) are done. Section 4.1 is now complete: the reindexing of systems of invariants and the transport of local realizations closed its item 2.
- **Layers 5 and 6:** the binary, ternary and quaternary cases, Hasse–Minkowski isotropy, and representation of scalars and of forms, together with isometry.
- **Layers 7 and 8:** existence from admissible data and uniqueness, with the classification bijection, global hyperbolicity, [Witt injectivity](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/WittLocalization.html#TauCeti.WittRing.globalToLocal_injective), and 8.4 as the reverse direction of 6.3.
- **Worked examples:** these are in place.
  - [`⟨1, θ, θ⟩` over `ℚ(√5)` is characterized by its invariants](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/WorkedExamples/Sqrt5.html#TauCeti.NumberField.QuadraticForm.Sqrt5.equivalent_weightedSumSquares_one_self_self_iff).
  - `⟨1, 1, −3⟩` is anisotropic exactly at `ℚ₂` and `ℚ₃`.
  - `⟨1, 1, −1⟩ ≅ ⟨1, 2, −2⟩` holds both explicitly and through equal invariants.

## The frontier

- **The name consumers cite for 8.4** — according to the README, Integral Lattices cites this result as `equivalent_of_locallyEquivalent`. No declaration of that name appears in the tree; the theorem is [`QuadraticForm.LocallyEquivalent.equivalent`](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/Isometry.html#QuadraticForm.LocallyEquivalent.equivalent). Either the consumer contract or an alias must change to match.
- **Universe generality of the classification** — the evidence here does not show whether the complete invariant theorem and its bijection are stated for number fields in every universe. With the reindexing of systems now in place, nothing in 4.1 blocks this.
