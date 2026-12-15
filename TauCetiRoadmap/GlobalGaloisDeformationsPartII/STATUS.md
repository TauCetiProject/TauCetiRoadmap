<!--tauceti-status:v1 {"roadmap":"GlobalGaloisDeformationsPartII","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93","ts":"2026-12-14T05:33:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the lifting datum, oddness, C1–C4 and trivial primes of §§0.1–0.4, and the K-or-degree-p-layer dichotomy of §0.7","state":"partial"},{"id":"Layer 1","remaining":"the Lie U comparison in §1.4 and the residual-image criteria of §§1.1–1.2, 1.5–1.12","state":"partial"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 8","state":"unassessed"},{"id":"Layer 9","state":"unassessed"},{"id":"Layer 10","state":"unassessed"}],"readme_sha":"4e10add217ad7ce16ac7aaa1a4ad94ee1960aee531af6c237ec7c4530ae5b15a","roadmap":"GlobalGaloisDeformationsPartII","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93"}-->
# Status: GlobalGaloisDeformationsPartII

This file documents the status of the GlobalGaloisDeformationsPartII roadmap up until `b38e00e` (2026-12-14T05:33:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The field-theoretic part of Layer 0 is nearly finished. Strong linear disjointness, cocycle fields (§0.5) and trivial conjugation on an abelian compositum (§0.6) are done, and so is the no-trivial-quotient half of §0.7. On the group side, Jordan–Hölder for central Γ-series (§§1.3–1.4, abstract part) is proved. Nothing yet touches the lifting datum, the residual conditions C1–C4, Selmer images or the lifting theorems themselves. The README notes that those lifting headlines cannot yet be stated against the current dependency pins.

### Named results

- **Disjointness of a cocycle field from an abelian compositum** — if the values of a class have no nonzero quotient on which Gal(Ω/F) acts trivially, then any field lying in both K_x and K·A is K itself, for every abelian normal A/F. This is the main assertion of §0.7 (FKP22 §3) ([`eq_bot_of_le_cocycleField_of_le_sup`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/CocycleField.html#IntermediateField.eq_bot_of_le_cocycleField_of_le_sup)).
- **The Galois group of a cocycle field** — restriction identifies Gal(K_x/K) with the image of x on Gal(Ω/K), and conjugation acts on that image through the module action ([`cocycleFieldGalEquiv`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/CocycleField.html#IntermediateField.cocycleFieldGalEquiv)).
- **Jordan–Hölder for Γ-chief series** — two Γ-chief series of a group with the same endpoints have the same length, and their factors correspond under Γ-equivariant isomorphisms ([`StableChiefSeries.exists_equiv_factorIso`](https://taucetiproject.org/docs/TauCeti/GroupTheory/NormalSubgroup/StableChiefSeries.html#TauCeti.StableChiefSeries.exists_equiv_factorIso)).
- **The degree criterion for strong linear disjointness** — finitely many finite Galois subextensions are strongly linearly disjoint exactly when the degree of their compositum is the product of their degrees ([`stronglyLinearDisjoint_iff_finrank_eq`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/StronglyLinearDisjoint.html#IntermediateField.stronglyLinearDisjoint_iff_finrank_eq)).
- **Trivial conjugation on an abelian compositum** — for normal L/F and abelian normal A/F, automorphisms of LA over L commute with every automorphism of LA over F (FKP22, Lemma 2.1) ([`commutatorElement_sup_restrictScalars_eq_one`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/Abelian/Compositum.html#IntermediateField.commutatorElement_sup_restrictScalars_eq_one)).

### Notable definitions and infrastructure

- **Cocycle fields** ([`IntermediateField.cocycleField`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/CocycleField.html#IntermediateField.cocycleField)) are defined from a class in continuous H¹, so they are independent of the cocycle representative. They come with a universal property, a degree formula and the fact that an exponent of V kills their Galois group. These are the fields to which the ramification classes of Layer 2 and the doubling arguments of Layer 3 will be applied.
- **Strong linear disjointness** ([`IntermediateField.StronglyLinearDisjoint`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/StronglyLinearDisjoint.html#IntermediateField.StronglyLinearDisjoint)) asks that restriction be an isomorphism onto the product of the Galois groups. It reduces to finite subfamilies and lets one prescribe automorphisms on the members independently. §§2.8–2.9 rely on these facts.
- **The lattice of Γ-stable normal subgroups** ([`TauCeti.stableNormalSubgroups`](https://taucetiproject.org/docs/TauCeti/GroupTheory/NormalSubgroup/StableChiefSeries.html#TauCeti.stableNormalSubgroups)) is a complete modular lattice with equivariant factor isomorphisms. Mathlib's Jordan–Hölder theorem is applied to it.

### Roadmap coverage

Layer 0 is partial. §§0.5 and 0.6 are done. §0.7 has its no-trivial-quotient criterion, stated for any abelian compositum, but not the dichotomy that K_z ∩ K∞ is K or the degree-p layer K(μ_{p^{D+1}}). A search of the tree index found nothing realising the lifting datum, oddness, C1–C4 or trivial primes (§§0.1–0.4). Layer 1 is partial. §1.3 is essentially done, and §1.4 has the Jordan–Hölder comparison but not the Lie U comparison. Searches found no residual-image criteria from §§1.1–1.2 or §§1.5–1.12. Targeted searches found nothing for Layers 2–10 either: ramification classes, inertia-generated disjointness, relative Selmer images, auxiliary primes, the §4.4 uniform-torsion theorems, lifts, and the modularity, function-field and symplectic applications. Those searches were not exhaustive, so these layers stay unassessed.

## The frontier

- **The cyclotomic dichotomy (§0.7)** — show that a cocycle field killed by p meets K∞ either in K or in the degree-p layer. The exponent lemma and the abelian-compositum criterion are in place. What remains is the procyclic structure of Gal(K∞/K), including the function-field case.
- **Inertia-generated disjointness (§2.8)** — derive strong linear disjointness from inertia generation, using the restriction-isomorphism API, now applied to cocycle fields. §2.9 is only claimed conditionally, since the README records an arithmetic obstruction to the source's unconditional statement.
- **The lifting datum and residual conditions (§§0.1–0.4)** — the fixed-multiplier datum, oddness, C1–C4 and trivial primes with chosen local generators. These depend on suppliers outside this roadmap (GlobalGaloisDeformations, ReductiveGroups).
- **The Lie-algebra half of §1.4** — central factors of a subgroup of U(k) normalized by P(k) are F_p[Γ]-subquotients of Lie U, for large p. This is blocked on the large-prime unipotent exponential contract from ReductiveGroupsPartII RG2.1.
- **Uniform torsion in compact Lie-group cohomology (§4.4)** — the degree-one and all-degree statements are written in `Suggested.lean` and need only proofs. These are the deep results the README marks as statable now.
