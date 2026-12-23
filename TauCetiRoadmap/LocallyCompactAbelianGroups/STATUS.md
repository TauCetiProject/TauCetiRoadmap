<!--tauceti-status:v1 {"roadmap":"LocallyCompactAbelianGroups","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e","ts":"2026-12-22T14:26:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.4 discrete-quotient invariance; §0.5 basis theorem for closed subgroups of ℝⁿ; §0.6 local-homomorphism extension and vector-group local isomorphisms","state":"partial"},{"id":"Layer 1","remaining":"general evalEquiv and prodEquiv; coannihilator; general LCA cases of §§1.4–1.6; §1.7 compact-subgroup limits; §1.8","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"§3.1 identity component and compact elements for general LCA groups; compact case of §3.2; §3.3","state":"partial"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"85cb0a30b377e060fef2fd434342c789b0ba56f8145156977d863de736172ea5","roadmap":"LocallyCompactAbelianGroups","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e"}-->
# Status: LocallyCompactAbelianGroups

This file documents the status of the LocallyCompactAbelianGroups roadmap up until `205ff03` (2026-12-22T14:26:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done except for closed subgroups of `ℝⁿ` (§0.5), half of the splitting lemmas (§0.6), and one closure property in §0.4. The discrete free cocompact subgroup that the principal structure theorem needs is now proved. Layer 1 is substantially partial: duality is proved for profinite and discrete torsion groups, and exactness for nonarchimedean ones, but the general LCA statements still wait on the duality theorem. Layer 3 has its first torsion and divisibility results. Layers 2 and 4 have not begun.

### Named results

- **A discrete free subgroup with compact quotient** — a compactly generated, weakly locally compact `T₁` commutative group has a discrete subgroup isomorphic to `ℤⁿ` with compact quotient ([`TauCeti.IsCompactlyGeneratedGroup.exists_discrete_free_subgroup_compactSpace_quotient`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/CompactlyGenerated/DiscreteFreeSubgroup.html#TauCeti.IsCompactlyGeneratedGroup.exists_discrete_free_subgroup_compactSpace_quotient)). It is the first step of the principal structure theorem.
- **Weil's lemma** — in a weakly locally compact `T₁` group, an element either generates a cyclic subgroup with compact closure, or its powers embed `ℤ` as a closed discrete subgroup ([`TauCeti.isCompact_closedZpowers_or_isClosedEmbedding_zpow`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Monothetic.html#TauCeti.isCompact_closedZpowers_or_isClosedEmbedding_zpow)).
- **Pontryagin duality for profinite groups** — bidual evaluation is an isomorphism of topological groups for a profinite abelian group ([`PontryaginDual.evalEquivOfProfinite`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/PontryaginDual/Profinite.html#PontryaginDual.evalEquivOfProfinite)), and dually for a discrete torsion group ([`IsMulTorsion.pontryaginDualEvalEquivOfDiscrete`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/PontryaginDual/Profinite.html#IsMulTorsion.pontryaginDualEvalEquivOfDiscrete)).
- **Exactness of duality, nonarchimedean case** — the dual of a strict short exact sequence with a weakly locally compact nonarchimedean middle term is strict short exact in the reverse direction ([`TopologicalGroup.IsSES.pontryaginDualMap`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/PontryaginDual/Exact.html#TopologicalGroup.IsSES.pontryaginDualMap)).
- **The dual of a quotient** — the characters of `G ⧸ H` are, as a topological group, the characters of `G` trivial on `H`, given that compact sets in the quotient lift ([`Subgroup.pontryaginDualQuotientEquivAnnihilator`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/PontryaginDual.html#Subgroup.pontryaginDualQuotientEquivAnnihilator)).

### Notable definitions and infrastructure

- **Compactly generated groups**, [`TauCeti.IsCompactlyGeneratedGroup`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/CompactlyGenerated.html#TauCeti.IsCompactlyGeneratedGroup). Every locally compact group is the directed union of its open compactly generated subgroups, which lets later layers reduce to this case.
- **The annihilator of a subgroup**, [`Subgroup.pontryaginAnnihilator`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/PontryaginDual.html#Subgroup.pontryaginAnnihilator), is closed, open for a compact subgroup and compact for an open one. In a compact group a closed subgroup is the common kernel of its annihilator ([`Subgroup.mem_iff_forall_mem_pontryaginAnnihilator_apply_eq_one`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Pontryagin/ClosedSubgroup.html#Subgroup.mem_iff_forall_mem_pontryaginAnnihilator_apply_eq_one)), the compact case of the bi-annihilator theorem.
- **The splitting lemmas**: an open divisible subgroup splits off as a direct factor ([`Subgroup.exists_continuousMulEquiv_prod_of_isOpen_of_divisible`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Splitting.html#Subgroup.exists_continuousMulEquiv_prod_of_isOpen_of_divisible)), and so does a discrete free quotient. With §0.7 they feed the argument of §2.2.

### Roadmap coverage

- **Layer 0** is partial. §§0.1–0.3 and 0.7 are done. §0.4 is done, including the circle ([`Circle.hasNoSmallSubgroups`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Circle/Basic.html#Circle.hasNoSmallSubgroups)), except invariance under quotients by a discrete normal subgroup, which is not found; the torus is not stated separately. §0.5 has only preliminaries such as the discreteness criterion for closed subgroups. §0.6 has the two splittings, and is missing the extension of local homomorphisms and groups locally isomorphic to a vector group.
- **Layer 1** is partial. §1.1 has evaluation with its naturality, the dual of an isomorphism, and equal orders for finite groups and their duals; `evalEquiv` exists only in the profinite and discrete torsion cases, and `prodEquiv` is not found. §1.2 has annihilators and the compact case of the bi-annihilator theorem, but no coannihilator. The core of §1.3 is done, though its corollary on the Hausdorff quotient is not found. §§1.4–1.6 hold for nonarchimedean groups only. §1.7 is done except for projective limits by compact subgroups and the duality between the two kinds of limit. §1.8 is not found.
- **Layer 3** is partial. For discrete groups, divisible means the dual is torsion-free, and torsion means the dual is totally disconnected. For profinite groups, torsion-free means the dual is divisible. The identity component and compact elements of §3.1 in general, and §3.3, are not found.
- **Layers 2 and 4** are untouched.

## The frontier

- **The duality theorem in general (§1.1)** — `evalEquiv` for an arbitrary LCA group. It packages VonNeumannAlgebras Layer 11; the general forms of §§1.2, 1.4–1.6 and 1.8 depend on it.
- **The remaining splitting lemmas (§0.6)** — extending local homomorphisms from a convex neighbourhood in a vector space, and then splitting a group locally isomorphic to `ℝᵖ × 𝕋^q`. These need the basis theorem for closed subgroups of `ℝⁿ` (§0.5), which is also open.
- **Coannihilators (§1.2)** — the coannihilator, the Galois connection and the behaviour of annihilators under maps need no structure theory.
- **Projective limits by compact subgroups (§1.7)** — the closed embedding of `G` into `∀ i, G ⧸ K i`, and its duality with directed unions of open subgroups, which are already in place.
- **No small subgroups under discrete quotients (§0.4)** — `G` has none exactly when `G ⧸ D` has none, for a discrete normal subgroup `D`.
