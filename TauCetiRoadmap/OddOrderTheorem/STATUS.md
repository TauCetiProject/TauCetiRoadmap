<!--tauceti-status:v1 {"roadmap":"OddOrderTheorem","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"upper p-series and coprime-action Hall theorem in 1.1; Fitting subgroup, coprime action, p-groups and the odd-order local theorems of 1.2-1.10","state":"partial"},{"id":"Layer 2","remaining":"Peterfalvi 1 preliminaries, the Dade isometry and its comparison with induction, coherence and the cyclic TI isometry (2.1, 2.3-2.8)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"3e837c52033bfe246df11fea5bf0843094505a12561fd8de38a771ed333b6a30","roadmap":"OddOrderTheorem","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: OddOrderTheorem

This file documents the status of the OddOrderTheorem roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0, the reduction to a minimal odd simple group, is done. Layer 1 has its first section partly built (the `π`-cores), and Layer 2 has the Dade data of Peterfalvi §2 but not yet the Dade isometry. Nothing has landed for Layers 3–6, so the odd order theorem itself is still open.

### Named results

- **The three forms of the odd order theorem are equivalent** — "no minimal odd simple group exists", "every finite group of odd order is solvable" and "every nonabelian simple group has even order" are proved equivalent for groups in a fixed universe, which fixes the final target as the first of these ([`not_isMinimalOddSimple_tfae`](https://taucetiproject.org/docs/TauCeti/GroupTheory/OddOrder/MinimalOddSimple.html#TauCeti.not_isMinimalOddSimple_tfae)).
- **Reduction to minimal odd simple groups** — a nonsolvable group of odd order has a section, a quotient of a subgroup, that is a minimal odd simple group ([`exists_isMinimalOddSimple_quotient_of_not_isSolvable`](https://taucetiproject.org/docs/TauCeti/GroupTheory/OddOrder/MinimalOddSimple.html#TauCeti.exists_isMinimalOddSimple_quotient_of_not_isSolvable)).
- **Maximal subgroups of a nonabelian simple group are self-normalizing** — proved in general, not just in the odd-order case, and then specialised to minimal odd simple groups along with trivial centre and perfectness ([`IsSimpleGroup.normalizer_eq_self_of_isCoatom`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Subgroup/Simple.html#IsSimpleGroup.normalizer_eq_self_of_isCoatom)).
- **Disjointness of Dade supports** — for Dade data, the supports at two points of `A` are disjoint unless the points are `L`-conjugate, and then they coincide (Peterfalvi (2.4)(b)). This is the well-definedness input for the Dade isometry ([`DadeDatum.disjoint_conjugatesOfSet_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Dade/Basic.html#TauCeti.DadeDatum.disjoint_conjugatesOfSet_iff)).
- **`O_p(G)` is the intersection of the Sylow `p`-subgroups** — the bridge between the `π`-core and Sylow theory that the local analysis uses throughout ([`piCore_singleton_eq_iInf_sylow`](https://taucetiproject.org/docs/TauCeti/GroupTheory/PiCore.html#TauCeti.piCore_singleton_eq_iInf_sylow)).

### Notable definitions and infrastructure

- **Minimal odd simple groups** ([`IsMinimalOddSimple`](https://taucetiproject.org/docs/TauCeti/GroupTheory/OddOrder/MinimalOddSimple.html#TauCeti.IsMinimalOddSimple)) are the hypothesis under which all of Layers 3–5 will run, as the roadmap's conventions require.
- **Dade data** ([`DadeDatum`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Dade/Basic.html#TauCeti.DadeDatum)), together with the [Dade support](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Dade/Basic.html#TauCeti.dadeSupport) and the space `CF(L, A)` of class functions supported on `A`, provide everything the construction of the Dade isometry needs as input. They include the fact that the data determine each complement `H a`, and the match between trivial-intersection sets and Dade data with trivial complements.
- **`π`-cores** ([`piCore`](https://taucetiproject.org/docs/TauCeti/GroupTheory/PiCore.html#TauCeti.piCore)) and **`π`-groups** ([`IsPiGroup`](https://taucetiproject.org/docs/TauCeti/GroupTheory/PiCore.html#TauCeti.IsPiGroup)) come with their closure properties under subgroups, quotients, extensions and homomorphisms. These are the `O_π`, `O_p` and `O_{p'}` that Layers 1 and 3 are written in.

### Roadmap coverage

Layer 0 is done: the reduction, the equivalence of the three public forms, and the elementary properties of a minimal odd simple group (§0.3) are all proved. Layer 1 is partial. Within §1.1, the `π`-core and its listed properties are proved (characteristic, maximal among normal `π`-subgroups, trivial on the quotient, compatible with normal subgroups and surjections, and the Sylow description of `O_p`). The upper `p`-series `O_{p',p}`, `O_{p',p,p'}` and the coprime-action Hall theorem (Proposition 1.5) are missing, and §1.2–§1.10 have not been started. Layer 2 is partial: §2.2 is complete, including (2.4)(a)–(c), the uniqueness of complements and the dimension of `CF(L, A)`. The §2.1 preliminaries, the Dade isometry and its comparison with induction (§2.3–§2.4), and coherence (§2.5–§2.8) have not been started. Layers 3, 4, 5 and 6 are untouched.

## The frontier

- **The Dade isometry (§2.3).** The next step on top of the Dade data: construct `T` on `CF(L, A)`, prove that it is an isometry and integral, and prove the uniqueness argument. Then give the comparison with ordinary induction when the complements are trivial (§2.4). Layer 2 depends on no other layer, so nothing blocks this.
- **Peterfalvi §1 preliminaries (§2.1).** The real-character criterion for odd order, the norm-two decomposition (1.4) and the degree bound (1.8). These need InductionRestriction's Frobenius reciprocity and Clifford theory.
- **The rest of §1.1.** The upper `p`-series and the coprime-action form of Hall's theorem (Proposition 1.5). This rests on FiniteGroupInvariants §2.1 (Hall subgroups of solvable groups) and InverseGaloisAndArithmeticFundamentalGroups IG.3.4 (conjugacy of coprime complements).
- **Fitting subgroup facts (§1.2).** `F(G)` as the product of the `O_p(G)`, `C_G(F(G)) ≤ F(G)` for solvable `G`, and the chief-factor characterisation. These now have the `π`-cores they need, but they wait on the Fitting subgroup from InverseGaloisAndArithmeticFundamentalGroups IG.4.3 and on chief series from FiniteGroupInvariants.
- **Coprime action and `p`-groups (§1.3–§1.4).** This is the remaining general local group theory that Layer 3 consumes, and none of it has been started.
