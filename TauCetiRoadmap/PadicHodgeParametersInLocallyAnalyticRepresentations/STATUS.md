<!--tauceti-status:v1 {"roadmap":"PadicHodgeParametersInLocallyAnalyticRepresentations","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"coset relation and block-permutation lemma of §0.1; block character directions, Levi-centre spanning and the refinement presentation (§§0.2–0.4)","state":"partial"},{"id":"Layer 1","remaining":"confirm §1.1 (kernel coefficient c_n); Ding's comparison theorem and its kernel need the supplier carriers for 𝔈, Q, ζ_w and κ_w","state":"unassessed"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"7abd1fbbf25e3fbc49ad9ebb6ed30bb7c4e903daf13dba754690ab260edd171e","roadmap":"PadicHodgeParametersInLocallyAnalyticRepresentations","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: PadicHodgeParametersInLocallyAnalyticRepresentations

This file documents the status of the PadicHodgeParametersInLocallyAnalyticRepresentations roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the combinatorial opening of Layer 0 has started: the endpoint refinement families are defined and counted, and the end family is identified as a point stabiliser. Nothing representation-theoretic has begun. Ding's comparison map t_D, the minimal representation π_min(D) and the recovery theorem all wait on carriers that the roadmap's own signature file records as missing from Mathlib and Tau Ceti.

### Notable definitions and infrastructure

- **The end and start refinement families** — the permutations w of {1,…,n} with w(n) = n and with w(n) = 1, the refinements that put φ_n last or first. These are the two families that Ding's inductive construction of t_D glues together. The end family is [the stabiliser of the last position](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/LocallyAnalyticRepresentations/Refinement.html#TauCeti.endFamily_eq_stabilizer). Restriction [identifies it with the symmetric group one rank down](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/LocallyAnalyticRepresentations/Refinement.html#TauCeti.endFamilyMulEquiv), which is the group-theoretic form of the induction on n.
- **Stabilisers in a permutation group** — a general isomorphism between [the stabiliser of a point and the permutations of the other points](https://taucetiproject.org/docs/TauCeti/GroupTheory/Perm/Subgroup.html#Equiv.Perm.stabilizerMulEquiv). It is placed outside the roadmap's own namespace so that it can be reused elsewhere.

### Roadmap coverage

Layer 0 is partial. In §0.1, both families have (n − 1)! elements ([end](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/LocallyAnalyticRepresentations/Refinement.html#TauCeti.card_endFamily), [start](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/LocallyAnalyticRepresentations/Refinement.html#TauCeti.ncard_startFamily)). They are disjoint in higher rank and [coincide exactly in rank one](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/LocallyAnalyticRepresentations/Refinement.html#TauCeti.coe_endFamily_eq_startFamily_iff). The rank-two checks hold. Not established here are the explicit coset relation S_start = c·S_end, the interior-position block-permutation lemma, and all of §§0.2–0.4: the block character directions, the Levi-centre spanning and the refinement presentation. Layer 1 is unassessed. A kernel-multiplicity module exists in the library, which suggests work on the coefficient c_n of §1.1, but its contents are not part of this report's evidence. The comparison theorem itself (§§1.2–1.6) cannot yet be stated. Layers 2, 3, 4 and 5 are untouched.

## The frontier

- **Finish §0.1** — prove that left multiplication by any c with c(n) = 1 carries the end family onto the start family. Also prove that for an interior value w(n) = i, the block transposition w_j moves w into one of the two endpoint families. The second lemma needs only `Equiv.Perm`.
- **Block character directions and Levi-centre spanning (§§0.2–0.3)** — this is pure linear algebra over an arbitrary abelian group. It covers the block tuples, the decomposition of every tuple as a constant plus block tuples, and the explicit failure of directness for n ≥ 2. That failure corrects Ding's printed (3.43) and is worth recording as a theorem, not as a remark.
- **The kernel multiplicity coefficient (§1.1)** — check the existing kernel-multiplicity module against the README's statements: c_n = 2^n − n(n+1)/2 − 1 as integers, the small values, and the recursion c_{n+1} = 2c_n + n(n−1)/2.
- **The refinement presentation and Ding's comparison theorem (§0.4, Layer 1)** — these are blocked on suppliers. They need the representation side from LocallyAnalyticRepresentationsOfLocalGroups (π_1(φ,h), the Ext groups 𝔈 and the maps ζ_w) and the (φ,Γ)-module side from TriangulineVarietyAndItsLocalModel (the quotient Q, the subspaces Q_w and the maps κ_w).
- **The Artinian algebra A_D (Layer 5)** — it depends only on Layer 1, except for its final step. It additionally needs deformation rings from LocalGaloisDeformationRings and a completed Bernstein centre from SmoothRepresentationsOfLocalGroups, so it is no nearer than the comparison theorem.
