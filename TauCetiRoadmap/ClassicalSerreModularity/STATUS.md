<!--tauceti-status:v1 {"roadmap":"ClassicalSerreModularity","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer I","remaining":"Moret-Bailly and soluble base change (I.0), then Skinner-Wiles and the I.1 Hecke algebras","state":"untouched"},{"id":"Layer R26.1","remaining":"Boeckle's presentation of minimal deformation rings, after I.2","state":"untouched"},{"id":"Layer R27.1","remaining":"non-solvability in Lemma 6.3(i), Lemma 6.3(ii) propagation, and the Lemma 8.2 positive-density theorem","state":"partial"},{"id":"Layer R33.1","remaining":"irreducibility for unitary rank-two forms, the globalisation and twist-two H2 vanishing","state":"untouched"}],"readme_sha":"d78db94a61cbcd7ac3dcd8fbe3cc62b511f80c541a37fffc04c0a1e2ae9ac1d2","roadmap":"ClassicalSerreModularity","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: ClassicalSerreModularity

This file documents the status of the ClassicalSerreModularity roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has started in Layer R27.1 only. The good-dihedral definition is in place with all the checks the roadmap asks for, and the image half of Lemma 6.3 is done short of non-solvability. Lemma 8.2 has its first Chebotarev inputs but not its density statement. Nothing has landed for the lifting and potential-modularity results of Layer I, for Böckle's presentation (R26.1), or for the unitary and twist-two results of R33.1.

### Named results

- **Irreducibility at a good-dihedral prime** — if `q` is good-dihedral for `ρ` and some element acts on inertia at `q` through the `q`-th power, as Frobenius does on tame inertia, then `ρ` stays irreducible after any extension of scalars to a field ([`MonoidHom.IsGoodDihedralAt.isIrreducible_ofGL_map`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/GoodDihedral/Image.html#MonoidHom.IsGoodDihedralAt.isIrreducible_ofGL_map)).
- **The projective image at a good-dihedral prime is large** — it contains an element whose order is divisible by the prime `t` of the definition, so it is not isomorphic to any group whose order has only prime factors at most `max(Q(N/q²), 5, p)` ([`MonoidHom.IsGoodDihedralAt.not_nonempty_mulEquiv_projectiveImage`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/GoodDihedral/Image.html#MonoidHom.IsGoodDihedralAt.not_nonempty_mulEquiv_projectiveImage)). In particular it is not `A₅` ([`MonoidHom.IsGoodDihedralAt.not_nonempty_mulEquiv_alternatingGroup_five`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/GoodDihedral/Image.html#MonoidHom.IsGoodDihedralAt.not_nonempty_mulEquiv_alternatingGroup_five)), nor `A₄` or `S₄`.
- **Frobenius elements avoiding a finite set generate** — for a finite Galois extension of number fields and any finite set of primes, finitely many unramified primes outside that set have Frobenius elements generating the Galois group ([`NumberField.Chebotarev.exists_finset_closure_isArithFrobAt_eq_top`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebotarev/LinearDisjoint.html#NumberField.Chebotarev.exists_finset_closure_isArithFrobAt_eq_top)).
- **Complete splitting forces linear disjointness** — an extension in which a set of Frobenius-generating primes of a Galois extension `D/K` splits completely is linearly disjoint from `D` ([`IntermediateField.linearDisjoint_of_closure_isArithFrobAt_eq_top`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/SplitsCompletely/LinearDisjoint.html#IntermediateField.linearDisjoint_of_closure_isArithFrobAt_eq_top)).

### Notable definitions and infrastructure

- **Good-dihedral primes** ([`MonoidHom.IsGoodDihedralAt`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/GoodDihedral/Basic.html#MonoidHom.IsGoodDihedralAt)) and **local good-dihedrality** ([`MonoidHom.IsLocallyGoodDihedral`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/GoodDihedral/Basic.html#MonoidHom.IsLocallyGoodDihedral)) — Khare and Wintenberger's Definition 2.1, stated as the roadmap suggests: algebraically, for any group with chosen inertia maps, characteristic and conductor. The extraction lemmas, conjugation invariance and the roadmap's checks are all proved, including the dihedral example at `41` over `𝔽₈` and the failures at `13` and `241`.
- **Spanning image gives absolute irreducibility** ([`MonoidHom.isIrreducible_ofGL_map_of_span_range_eq_top`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Irreducible/Spanning.html#MonoidHom.isIrreducible_ofGL_map_of_span_range_eq_top)) — if the matrices `ρ(g)` span `M_n(R)`, every reduction to a field is irreducible. This links the roadmap's span criterion for absolute irreducibility to the ordinary irreducibility predicate the roadmap uses.

### Roadmap coverage

R27.1 is partial. Its good-dihedral definition target is done. In Lemma 6.3, part (i) is proved in its irreducibility and "not `A₅`" content, for the algebraic predicate and with the Frobenius-like element taken as a hypothesis. Non-solvability of the image and part (ii), propagation along compatible systems, are open. Lemma 8.2 has Chebotarev groundwork but no density theorem. The Dickson package is owned by neighbouring roadmaps and is not established here. Layers I, R26.1 and R33.1 are untouched.

## The frontier

- **Non-solvable image at a good-dihedral prime** — finish Lemma 6.3(i). Combine the exclusion of `A₄` and `S₄` with Dickson's classification so that a solvable image would be dihedral, induced from a quadratic field, then use the congruence conditions to make `q` split or ramify there. This needs Dickson from ArithmeticGaloisRepresentations Layer 4.
- **Lemma 8.2, positive density of auxiliary primes** — the `lemma_8_2` statement of `Suggested.lean`. It remains to compute the intersection of the projective field with the cyclotomic field `C`, show the conditions cut out a nonempty union of conjugacy classes, and apply Chebotarev density.
- **Galois specialisation of good-dihedrality** — instantiate the algebraic predicate at actual inertia groups and the actual conductor. Prove that niveau-two inertia forces `q² | N(ρ̄)`, and supply the Frobenius element that the irreducibility theorem takes as a hypothesis.
- **Lemma 6.3(ii), propagation** — good-dihedrality passes to every residual representation of characteristic at most `max(Q(N/q²), p)` met along a compatible system with a minimal lift at `q`. This depends on the I.3 compatible-system notions, which have not started.
- **Layer I and R26.1** — Moret-Bailly's theorem and soluble base change (I.0) come first in the roadmap's build order. Böckle's presentation waits on I.2.
