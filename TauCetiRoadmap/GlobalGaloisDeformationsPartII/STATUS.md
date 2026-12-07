<!--tauceti-status:v1 {"roadmap":"GlobalGaloisDeformationsPartII","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"cocycle fields of §0.5, the lifting datum and interfaces of §§0.1–0.4, and the cyclotomic-layer intersection of §0.7","state":"partial"},{"id":"Layer 1","remaining":"the Lie U comparison in §1.4 and the residual-image criteria of §§1.1–1.2, 1.5–1.12","state":"partial"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 8","state":"unassessed"},{"id":"Layer 9","state":"unassessed"},{"id":"Layer 10","state":"unassessed"}],"readme_sha":"4e10add217ad7ce16ac7aaa1a4ad94ee1960aee531af6c237ec7c4530ae5b15a","roadmap":"GlobalGaloisDeformationsPartII","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: GlobalGaloisDeformationsPartII

This file documents the status of the GlobalGaloisDeformationsPartII roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The first group-theoretic and field-theoretic foundations are in. Jordan–Hölder for central Γ-series (§§1.3–1.4, abstract part), strong linear disjointness (§0.5, without cocycle fields) and trivial conjugation on an abelian compositum (§0.6) are proved. Nothing yet touches the lifting datum, Selmer images or the lifting theorems themselves. The README notes that those lifting headlines cannot yet be stated against the current dependency pins.

### Named results

- **Jordan–Hölder for Γ-chief series** — two Γ-chief series of a group with the same endpoints have the same length, and their factors correspond under Γ-equivariant isomorphisms ([`StableChiefSeries.exists_equiv_factorIso`](https://taucetiproject.org/docs/TauCeti/GroupTheory/NormalSubgroup/StableChiefSeries.html#TauCeti.StableChiefSeries.exists_equiv_factorIso)).
- **Chief factors of a nilpotent p-group** — each step of a Γ-chief series of a nilpotent p-group is central with a Γ-simple factor killed by p, which is the elementary-abelian simple factor that §1.3 asks for ([`pow_mem_of_covBy`](https://taucetiproject.org/docs/TauCeti/GroupTheory/PGroup/StableChiefSeries.html#TauCeti.StableNormalSubgroup.pow_mem_of_covBy), [`eq_bot_or_eq_top_of_covBy`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Nilpotent/StableChiefSeries.html#TauCeti.StableNormalSubgroup.eq_bot_or_eq_top_of_covBy)).
- **The degree criterion for strong linear disjointness** — finitely many finite Galois subextensions are strongly linearly disjoint exactly when their compositum has degree equal to the product of their degrees. This is how the README separates the three quadratic subfields of a biquadratic field from a genuinely independent family ([`stronglyLinearDisjoint_iff_finrank_eq`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/StronglyLinearDisjoint.html#IntermediateField.stronglyLinearDisjoint_iff_finrank_eq)).
- **Trivial conjugation on an abelian compositum** — for normal L/F and abelian normal A/F, automorphisms of LA over L commute with every automorphism of LA over F (FKP22, Lemma 2.1) ([`commutatorElement_sup_restrictScalars_eq_one`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/Abelian/Compositum.html#IntermediateField.commutatorElement_sup_restrictScalars_eq_one)).

### Notable definitions and infrastructure

- **Strong linear disjointness** ([`IntermediateField.StronglyLinearDisjoint`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/StronglyLinearDisjoint.html#IntermediateField.StronglyLinearDisjoint)) requires restriction to be an isomorphism onto the product of the Galois groups, which is stronger than pairwise disjointness. It reduces to finite subfamilies, and within an ambient normal extension it lets one prescribe automorphisms on the members independently. These are the facts that §§2.8–2.9 and the doubling arguments of Layer 3 rely on.
- **The lattice of Γ-stable normal subgroups** ([`TauCeti.stableNormalSubgroups`](https://taucetiproject.org/docs/TauCeti/GroupTheory/NormalSubgroup/StableChiefSeries.html#TauCeti.stableNormalSubgroups)) is a complete modular lattice with Γ-equivariant factor isomorphisms. Mathlib's composition-series Jordan–Hölder theorem is applied to this lattice.

### Roadmap coverage

Layer 0 is partial. §0.6 is done. In §0.5 the strong-disjointness half is done, including the finite-subfamily equivalence, but cocycle fields K_z and the identification of Gal(K_z/K) with the image of a cocycle are absent. §§0.1–0.4 and §0.7 are not established here. Layer 1 is partial. §1.3 is essentially done, with existence for finite groups, central and Γ-simple steps, exponent p and transport along equivariant isomorphisms. §1.4 has the Jordan–Hölder comparison but not the Lie U comparison for subgroups of U(k). The residual-image criteria §§1.1–1.2 and §§1.5–1.12 are not established. The supplied material does not show the state of Layers 2–10 (ramification classes, doubling, relative Selmer images, auxiliary primes, finitely ramified lifts, Levi-valued reductions and the modularity, function-field and symplectic applications), so they are left unassessed. The only Layer 4 statements the README marks as statable at the pins are the §4.4 uniform-torsion theorems in `Suggested.lean`.

## The frontier

- **Cocycle fields (§0.5)** — define K_z as the field cut out by a class restricted to Γ_K, show that its Galois group is equivariantly the additive image and that it is invariant under coboundaries. The strong-disjointness API is ready to receive it.
- **The first cyclotomic layer in a cocycle field (§0.7)** — K_z ∩ K∞ is K or the degree-p layer, and it is K when there is no trivial quotient. This needs the cocycle fields. The abelian-compositum input of §0.6 is now available.
- **Inertia-generated disjointness (§2.8)** — derive strong linear disjointness from inertia generation, using the new definition and the restriction-isomorphism API. §2.9 is only claimed conditionally, since the README records an arithmetic obstruction to the source's unconditional statement.
- **Lie-algebra half of §1.4** — central factors of a subgroup of U(k) normalized by P(k) are F_p[Γ]-subquotients of Lie U, for large p. This is blocked on the large-prime unipotent exponential contract from ReductiveGroupsPartII RG2.1.
- **Uniform torsion in compact Lie-group cohomology (§4.4)** — the degree-one and all-degree statements are already written in `Suggested.lean` and need only proofs. These are the deep results the README marks as statable now.
