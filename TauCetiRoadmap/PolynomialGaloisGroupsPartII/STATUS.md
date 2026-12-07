<!--tauceti-status:v1 {"roadmap":"PolynomialGaloisGroupsPartII","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.3 the bad-transitive set and its conjugation/relabelling API; possibly the per-cycle statement of §0.4","state":"partial"},{"id":"Layer 1","remaining":"§1.2 fibre size as root multiplicity and §1.3 the ramified merging specialization theorem","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"cddeacdd1806e922533862b2bf53636f062c1130b3e580ed6f92614e628df798","roadmap":"PolynomialGaloisGroupsPartII","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: PolynomialGaloisGroupsPartII

This file documents the status of the PolynomialGaloisGroupsPartII roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The combinatorics of bounded equal-part merging (Layer 0) is mostly in place, along with the maximum-factor-multiplicity half of Layer 1. The bad-transitive set and the ramified merging theorem are still missing. Higher irreducibility, the partition law, minimum support, the group exclusions and the Łuczak–Pyber criterion (Layers 2–6) have not begun.

### Named results

- **Cycles above a single cycle merge equal parts.** If a map whose fibres all have m points intertwines σ with a permutation that is a single d-cycle, then the full cycle type of σ is an m-merging of m copies of d ([`Function.Semiconj.equalPartMerging_replicate_fullCycleType`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Perm/EqualPartMerging.html#Function.Semiconj.equalPartMerging_replicate_fullCycleType)). This is the merging conclusion of §0.4 and the combinatorial core of the ramified Frobenius comparison.
- **Selecting occurrence blocks.** If b is a y-merging of a and v ≤ b, the blocks that produce v flatten to some u ≤ a that merges into v, and the remaining blocks merge a − u into b − v ([`TauCeti.EqualPartMerging.exists_le_of_le`](https://taucetiproject.org/docs/TauCeti/Data/Multiset/EqualPartMerging.html#TauCeti.EqualPartMerging.exists_le_of_le)). Later block-arithmetic arguments will need this.
- **Squarefreeness via maximum multiplicity.** A nonzero nonunit has maximum factor multiplicity one exactly when it is squarefree ([`UniqueFactorizationMonoid.maxFactorMultiplicity_eq_one_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/UniqueFactorizationDomain/MaxFactorMultiplicity.html#UniqueFactorizationMonoid.maxFactorMultiplicity_eq_one_iff)). So squarefree reduction gives merging bound 1, where merging is just equality of the two multisets.

### Notable definitions and infrastructure

- **Bounded equal-part merging** ([`TauCeti.EqualPartMerging`](https://taucetiproject.org/docs/TauCeti/Data/Multiset/EqualPartMerging.html#TauCeti.EqualPartMerging)): the relation in which b lists the sums of blocks of equal entries of a, each block having at most y entries. Its blocks characterisation, monotonicity, sum conservation and additivity under sums of mergings let every later layer build merging witnesses factor by factor.
- **Merged permutations** ([`TauCeti.mergePerms`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Perm/EqualPartMerging.html#TauCeti.mergePerms)): permutations whose full cycle type, fixed points included, is a y-merging of a partition. Invariance under conjugation and relabelling lets a Galois image be moved to `Fin n` for the criterion.
- **Maximum factor multiplicity** ([`UniqueFactorizationMonoid.maxFactorMultiplicity`](https://taucetiproject.org/docs/TauCeti/RingTheory/UniqueFactorizationDomain/MaxFactorMultiplicity.html#UniqueFactorizationMonoid.maxFactorMultiplicity)): stated for any unique factorization monoid, so it applies directly to reductions modulo p. It is also characterised as the greatest exponent of an irreducible power dividing the element.

### Roadmap coverage

Layer 0 is partial. §0.1 (occurrence blocks) and §0.2 (merged full cycle types) are done with the API the README asks for. §0.4 has its merging conclusion. Whether the per-cycle description is also stated (each cycle of length d·mᵢ, meeting every fibre in mᵢ points) is not established here. §0.3, the bad-transitive set, has not landed. Layer 1 is partial: §1.1 is done, while §1.2 (fibre size as root multiplicity) and §1.3 (the specialization theorem) remain. Layers 2, 3, 4, 5 and 6 are untouched.

## The frontier

- **The bad-transitive set (§0.3).** Define the union of transitive subgroups other than A_Ω and S_Ω, with the membership characterisation, conjugation invariance and relabelling invariance. It needs only finite permutation groups and is required by both 6.1 and 6.2.
- **Fibre size is root multiplicity (§1.2).** Show that the root multiplicity of z in ∏(X − r x) counts the x with r x = z, with no injectivity assumption on r. This is self-contained polynomial algebra.
- **Ramified Frobenius merging (§1.3).** Every prime yields a Galois element whose full cycle type is an M-merging of the factor degrees modulo p. The cycle-fibre merging step and maximum factor multiplicity are in place. The proof still needs §1.2, the arithmetic Frobenius lift supplier and assembly of witnesses over the distinct factors.
- **Higher irreducibility (Layer 2).** Tuple-generated fields, the remaining-root quotient, the k-fold irreducibility to k-transitivity adapter and the (n−2)-fold recognition of A_n. This layer is independent of everything above and can start now.
- **The partition law and its anatomy (Layer 3).** The three-premise law and the five failure estimates are needed before the criterion. They rely on the exact Mertens product from AnalyticNumberTheoryPartI and the divisor bound from ErdosProgressionPowers. Whether those suppliers are available is not established here.
