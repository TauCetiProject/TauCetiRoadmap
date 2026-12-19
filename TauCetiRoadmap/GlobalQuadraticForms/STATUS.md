<!--tauceti-status:v1 {"roadmap":"GlobalQuadraticForms","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 4","remaining":"4.1 item 2: reindexing records along the correspondences of places, preserving admissibility, and transporting local realizations","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"}],"readme_sha":"6611e03ebf7abd4261cc57287b962d61a6dbe7b3083d48131e833bd23dd7511d","roadmap":"GlobalQuadraticForms","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: GlobalQuadraticForms

This file documents the status of the GlobalQuadraticForms roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The summit is reached. Hasse–Minkowski holds over every number field for isotropy, representation and isometry, and regular forms are now classified by their local invariants, with the admissible systems as exactly the invariants that occur. Layers 5 to 8 are done. Only the record-level part of the transport bookkeeping in 4.1 is still open.

### Named results

- **The complete invariant theorem** — two regular forms over a number field are isometric exactly when they have the same rank, discriminant, finite Hasse signs and real positive indices (O'Meara 66:5). On isometry classes, the system of invariants is [a bijection onto the admissible systems](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/CompleteInvariant.html#TauCeti.RegularFormClass.globalInvariantsEquiv) ([`QuadraticForm.equivalent_iff_globalInvariants_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/CompleteInvariant.html#QuadraticForm.equivalent_iff_globalInvariants_eq)).
- **The Hasse–Minkowski theorem** — a quadratic form over `K` is isotropic exactly when it is isotropic at every finite and every real place (O'Meara 66:1) ([`QuadraticForm.not_anisotropic_iff_isLocallyIsotropic`](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/Isotropy.html#QuadraticForm.not_anisotropic_iff_isLocallyIsotropic)).
- **Hasse–Minkowski for isometry** — two regular forms are isometric over `K` exactly when they are isometric at every finite and real place (O'Meara 66:4). It is deduced from the matching theorem for [representation of one form by another](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/Isometry.html#QuadraticForm.isRepresentedBy_iff_locallyRepresents) ([`QuadraticForm.equivalent_iff_locallyEquivalent`](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/Isometry.html#QuadraticForm.equivalent_iff_locallyEquivalent)).
- **Existence with prescribed local behaviour** — regular local forms of rank `n ≥ 1` are the localizations of one regular global form of discriminant `d` exactly when their discriminants come from `d`, their Hasse signs have finite support, and the product formula holds (O'Meara 72:1) ([`exists_form_discr_eq_equivalent_at_all_places_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/Realization/LocalForms.html#TauCeti.NumberField.QuadraticForm.exists_form_discr_eq_equivalent_at_all_places_iff)).
- **The global square theorem** — a unit of `K` that is a square in `K_v` at every finite place outside a finite set is a square in `K`, with nothing assumed at the real places (O'Meara 65:15) ([`Units.isSquare_of_isSquare_unitAtFinitePlace_of_notMem`](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/Squares.html#Units.isSquare_of_isSquare_unitAtFinitePlace_of_notMem)).

### Notable definitions and infrastructure

- **Local equivalence as equality of records** — two regular forms are isometric at every place exactly when their records agree ([`QuadraticForm.locallyEquivalent_iff_globalInvariants_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/Classification.html#QuadraticForm.locallyEquivalent_iff_globalInvariants_eq)). Combined with the isometry theorem, this gives uniqueness and the complete invariant theorem.
- **Hilbert symbols as cohomological invariants** — at every finite and real place the Hilbert symbol is [the sign of the cohomological invariant](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/CohomologicalSymbol.html#TauCeti.hilbertSymbol_unitAtFinitePlace_eq_neg_one_uzpow). The product of the local symbols therefore reads as a cohomological reciprocity sum.
- **Transport along field isomorphisms** — forms, isometry classes, local Hasse invariants, Hilbert symbols and the local predicates [transport along ring isomorphisms of number fields](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/RegularFormClass/Transport.html#TauCeti.RegularFormClass.mapRingEquiv). This is the machinery 4.1 uses to move results between universes.

### Roadmap coverage

Layers 5 to 8 are done.

- **Layers 5 and 6:** the binary, ternary and quaternary cases, Hasse–Minkowski isotropy (5.5), and scalar representation, form representation and isometry (6.1 to 6.3).
- **Layer 7:** 7.2 and 7.3 are done, 7.3 also at the level of [classes](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/CompleteInvariant.html#TauCeti.NumberField.QuadraticForm.GlobalFormInvariants.isAdmissible_iff_exists_regularFormClass). Uniqueness (7.4) is [`QuadraticForm.equivalent_of_globalInvariants_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/CompleteInvariant.html#QuadraticForm.equivalent_of_globalInvariants_eq).
- **Layer 8:** 8.1, with its bijection, is done, and so are global hyperbolicity (8.2), [Witt injectivity](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/WittLocalization.html#TauCeti.WittRing.globalToLocal_injective) (8.3) and 8.4, which is the reverse direction of 6.3.
- **Layer 4:** partial. The global square theorem (4.2) and the norm-form adapter (4.3) are done. 4.1, item 2, covers forms, classes, local Hasse invariants, Hilbert symbols, square classes, norm equations and local predicates. Two pieces are missing: records reindexed along the correspondences of places, and transported local realizations.

## The frontier

- **The `ℚ(√5)` worked example** — no declaration identifies the form that 7.3 produces for this record with `⟨1, θ, θ⟩`. Both [its invariants](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/WorkedExamples/Sqrt5.html#TauCeti.NumberField.QuadraticForm.Sqrt5.globalInvariants_weightedSumSquares_one_self_self) and the complete invariant theorem are in place, so this should now be a short corollary.
- **The rest of 4.1, item 2** — reindex records along the correspondences of places, preserving admissibility, and transport families of local realizations. The evidence does not establish whether the new classification theorems already hold for number fields in every universe.
- **The name consumers cite for 8.4** — according to the README, Integral Lattices cites this result as `equivalent_of_locallyEquivalent`. That name does not appear in the tree; the theorem is `QuadraticForm.LocallyEquivalent.equivalent`. The consumer contract or an alias needs to be brought into line.
