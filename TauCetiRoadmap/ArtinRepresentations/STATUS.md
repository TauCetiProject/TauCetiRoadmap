<!--tauceti-status:v1 {"roadmap":"ArtinRepresentations","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"operations (§1.4), semisimplicity and iso_iff_character_eq (§1.3), restriction/induction (§1.5), character field and Brauer expression (§1.6)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"c65ced079b6cd431248b8a558f0ec26d5d72e14726161d1f78121b005cafaab2","roadmap":"ArtinRepresentations","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: ArtinRepresentations

This file documents the status of the ArtinRepresentations roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The foundations of Layer 1 are in place: the carrier, open kernels and finite image (§1.1) and the Artin field with the passage to finite level (§1.2) are largely proved. The operations, semisimplicity and character theory, induction and the Galois action that make up the rest of Layer 1 have not begun. No arithmetic layer (Layers 2–9) has started.

### Named results

- **Artin representations have finite image** — the kernel of any Artin representation is an open normal subgroup of the absolute Galois group, so only finitely many operators occur ([`isOpen_ker`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArtinRepresentation/Basic.html#TauCeti.ArtinRep.isOpen_ker), [`finite_range`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArtinRepresentation/Basic.html#TauCeti.ArtinRep.finite_range)).
- **The open-kernel criterion for continuity** — a representation of a profinite group on a normed space over a field such as ℝ or ℂ is continuous exactly when its kernel is open. It is stated on the bare continuous representation, so continuity is the only condition the Artin carrier adds ([`ContRepresentation.continuous_iff_isOpen_ker`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Hom.html#ContRepresentation.continuous_iff_isOpen_ker)).
- **The degree of the Artin field is the order of the image** — the Artin field is finite Galois over the base, its fixing subgroup is the kernel, and its degree equals the size of the image ([`finrank_artinField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArtinRepresentation/ArtinField.html#TauCeti.ArtinRep.finrank_artinField)).
- **Finite-level factorization** — an Artin representation is inflated from a finite normal subextension exactly when that subextension contains its Artin field, and the representation of the finite Galois group is then unique ([`exists_ofFinite_eq_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArtinRepresentation/FiniteLevel.html#TauCeti.ArtinRep.exists_ofFinite_eq_iff)). The descent to the Artin field itself is faithful.
- **The Artin field from the character** — the Artin field is the separable part of the field fixed by the elements where the character takes the value of the dimension. This makes the LMFDB's computation of the Artin field from a character table a theorem ([`mem_artinField_iff_character`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArtinRepresentation/ArtinField.html#TauCeti.ArtinRep.mem_artinField_iff_character)).

### Notable definitions and infrastructure

- **The carrier** [`ArtinRep`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArtinRepresentation/Basic.html#TauCeti.ArtinRep) is a continuous representation of the absolute Galois group on a finite-dimensional complex normed space, following the roadmap's convention. It comes with the comparison to jointly continuous representations in both directions, so the étale-cohomology carrier and this one are interchangeable.
- **The Artin field** [`artinField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArtinRepresentation/ArtinField.html#TauCeti.ArtinRep.artinField) is the separable part of the kernel's fixed field inside the algebraic closure. It is correct in positive characteristic, where the fixed field in the algebraic closure alone would be inseparable.
- **Inflation and descent**, [`ofFinite`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArtinRepresentation/FiniteLevel.html#TauCeti.ArtinRep.ofFinite) and [`toFinite`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArtinRepresentation/FiniteLevel.html#TauCeti.ArtinRep.toFinite), are the roadmap's mechanism for proving everything about a specific representation on a finite Galois group. Characters and kernels are known to commute with both.

### Roadmap coverage

Layer 1 is partial. §1.1 is done except for the constructors that depend on later sections (direct sum, tensor product, dual, conjugation, restriction, induction) and an isomorphism notion specific to Artin representations; continuity of algebraic equivalences is already proved for general continuous representations ([`ContRepresentation.equivOfEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Intertwining.html#ContRepresentation.equivOfEquiv)). §1.2 is done except for the compatibility of inflation with direct sums, tensor products and duals. §§1.3–1.6 are untouched. The acceptance file's finite-Galois and factorization statements are covered in substance under other names; its semisimplicity and character-isomorphism statements are not. Layers 2 through 9 are untouched.

## The frontier

- **Operations and their characters (§1.4)** — direct sum, tensor product, dual, determinant, twist, and symmetric and exterior squares, with their characters and their compatibility with inflation. This also closes the last open item of §1.2.
- **Semisimplicity and character determination (§1.3)** — both are acceptance targets: every Artin representation is semisimple, and two are isomorphic iff their characters agree. This first needs an isomorphism notion for `ArtinRep`. The proof route is transport through the faithful descent to the Artin field, which is now available.
- **Restriction and induction (§1.5)** — restriction to an open subgroup, induction, Frobenius reciprocity, and the Artin field of an induced representation as a Galois closure. The supporting lemma that the subgroup fixing a normal closure is the normal core ([`IntermediateField.fixingSubgroup_normalClosure`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/GaloisClosure.html#IntermediateField.fixingSubgroup_normalClosure)) is already in place. §§3.2 and 7.7 need this section.
- **Inertia invariants and ramification predicates (§2.1)** — Layer 2 depends only on Layer 1 and the local-field inertia subgroups, so its first section can begin now.
- **The character field and virtual representations (§1.6)** — this is the Brauer-induction expression that Layer 4's continuation consumes. It needs §§1.3–1.5 first.
