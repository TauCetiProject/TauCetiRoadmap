<!--tauceti-status:v1 {"roadmap":"ArtinRepresentations","to_sha":"faebe01bee4552a699d4676eca129a782bc73317","ts":"2026-12-07T10:52:47Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"operations (§1.4), restriction/induction (§1.5), character field and Brauer expression (§1.6); explicit decomposition into irreducibles (§1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"local polynomials (§3.1) and everything after; only a polynomial-level abelian zeta factorization exists","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"aecedf78ed35a79207046eb10b040f3b125ca4535d8c8c5d4cb41533ed4ac059","roadmap":"ArtinRepresentations","to_sha":"faebe01bee4552a699d4676eca129a782bc73317"}-->
# Status: ArtinRepresentations

This file documents the status of the ArtinRepresentations roadmap up until `faebe01` (2026-12-07T10:52:47Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is past its midpoint. The carrier, finite image and passage to finite level (§§1.1–1.2) are in place, and so is the character theory of §1.3: semisimplicity, and the character determining the representation. Operations, induction and the character field have not begun. Of the arithmetic layers, only Layer 3 has started, with a polynomial-level abelian zeta factorization.

### Named results

- **Character determination** — every Artin representation is semisimple ([`isSemisimpleRepresentation`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArtinRepresentation/Semisimple.html#TauCeti.ArtinRep.isSemisimpleRepresentation)), and two are equivalent exactly when their characters agree ([`nonempty_equiv_iff_character_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArtinRepresentation/Semisimple.html#TauCeti.ArtinRep.nonempty_equiv_iff_character_eq)). As a result, the LMFDB's storage of a representation by its character table is faithful.
- **Intertwiners from the character pairing** — the intertwiners between two Artin representations form a space whose dimension is the pairing of their characters on a finite Galois group ([`finrank_intertwiningMap_eq_characterPairing`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArtinRepresentation/Semisimple.html#TauCeti.ArtinRep.finrank_intertwiningMap_eq_characterPairing)). The irreducibility criterion follows: a representation is irreducible exactly when its character has self-pairing one ([`isIrreducible_iff_characterPairing_eq_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArtinRepresentation/Semisimple.html#TauCeti.ArtinRep.isIrreducible_iff_characterPairing_eq_one)).
- **Artin representations have finite image** — the kernel is an open normal subgroup of the absolute Galois group ([`isOpen_ker`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArtinRepresentation/Basic.html#TauCeti.ArtinRep.isOpen_ker)). This rests on the general criterion that a representation of a profinite group on a real or complex normed space is continuous exactly when its kernel is open ([`ContRepresentation.continuous_iff_isOpen_ker`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Hom.html#ContRepresentation.continuous_iff_isOpen_ker)).
- **Finite-level factorization** — an Artin representation is inflated from a finite normal subextension exactly when that subextension contains its Artin field, and the finite-level representation is then unique ([`exists_ofFinite_eq_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArtinRepresentation/FiniteLevel.html#TauCeti.ArtinRep.exists_ofFinite_eq_iff)). The degree of the Artin field is the order of the image ([`finrank_artinField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArtinRepresentation/ArtinField.html#TauCeti.ArtinRep.finrank_artinField)).
- **The local abelian zeta factorization** — at every prime of an abelian extension of number fields, the Dedekind zeta Euler polynomial is the product of the linear Euler polynomials of the characters trivial on inertia ([`prod_primesOverFinset_one_sub_X_pow_eq_finprod_inertia_le_ker`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArtinRepresentation/LocalAbelianEulerFactor.html#IsDedekindDomain.HeightOneSpectrum.prod_primesOverFinset_one_sub_X_pow_eq_finprod_inertia_le_ker)). It is stated for characters of the finite Galois group, not yet for Artin L-series.

### Notable definitions and infrastructure

- **The carrier** [`ArtinRep`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArtinRepresentation/Basic.html#TauCeti.ArtinRep) is a continuous representation of the absolute Galois group on a finite-dimensional complex normed space. It comes with comparisons to jointly continuous representations, so it can be exchanged with the étale-cohomology carrier.
- **The Artin field** [`artinField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArtinRepresentation/ArtinField.html#TauCeti.ArtinRep.artinField) is the separable part of the kernel's fixed field. It is correct in positive characteristic, and it can be [read off the character](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArtinRepresentation/ArtinField.html#TauCeti.ArtinRep.mem_artinField_iff_character).
- **Inflation and descent**, [`ofFinite`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArtinRepresentation/FiniteLevel.html#TauCeti.ArtinRep.ofFinite) and [`toFinite`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArtinRepresentation/FiniteLevel.html#TauCeti.ArtinRep.toFinite), move statements to a finite Galois group. Equivalence, irreducibility and intertwiner dimensions are now known to pass through the descent, which is how §1.3 was proved.

### Roadmap coverage

Layer 1 is partial:

- §1.1 is done except for the constructors that depend on later operations.
- §1.2 is done except for the compatibility of inflation with sums, tensor products and duals.
- §1.3 is done in substance: semisimplicity, character determination (under a different name from the acceptance file's `iso_iff_character_eq`), the irreducibility criterion, and the dimension of the invariants. Only the explicit decomposition into a direct sum of irreducibles, with multiplicities, is not stated as such.
- §§1.4–1.6 are untouched.

Layer 3 is partial only in a narrow sense. The abelian zeta factorization holds prime by prime for polynomials, but none of §3's own objects exist yet: local polynomials, ramification predicates, archimedean data, the Artin L-series and conductors. Layers 2 and 4–9 are untouched.

## The frontier

- **Operations and their characters (§1.4)** — direct sum, tensor product, dual, determinant, twist, and symmetric and exterior squares, with their characters. This also closes the open items of §§1.1–1.2 and makes the decomposition into irreducibles statable.
- **Restriction and induction (§1.5)** — induction from an open subgroup, Frobenius reciprocity, and the Artin field of an induced representation. §§3.2 and 7.7 need this section.
- **Inertia invariants and ramification predicates (§2.1)** — this depends only on Layer 1 and local inertia subgroups, and it is the prerequisite for §3.1.
- **Local polynomials of a global representation (§3.1)** — define the local polynomial on inertia invariants at a Frobenius. The abelian factorization can then be restated for Artin representations and fed into §3.4's zeta factorization. This needs Layer 2.2 and the artin-local-factors target of AdelicAlgebraicGroups.
- **The character field and virtual representations (§1.6)** — the Brauer-induction expression consumed by Layer 4's continuation. With §1.3 in place, it now waits only on §§1.4–1.5.
