<!--tauceti-status:v1 {"roadmap":"LocallyCompactAbelianGroups","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93","ts":"2026-12-14T05:33:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.4 discrete-quotient invariance and circle case; §0.5 closed subgroups of ℝⁿ; §0.6 splitting lemmas; §0.7 discrete free cocompact subgroup","state":"partial"},{"id":"Layer 1","remaining":"§1.1 evalEquiv and prodEquiv; §1.2 coannihilator and bi-annihilator; §1.3 non-Hausdorff corollary; §§1.4–1.8","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"85cb0a30b377e060fef2fd434342c789b0ba56f8145156977d863de736172ea5","roadmap":"LocallyCompactAbelianGroups","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93"}-->
# Status: LocallyCompactAbelianGroups

This file documents the status of the LocallyCompactAbelianGroups roadmap up until `b38e00e` (2026-12-14T05:33:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done through §0.3: strict homomorphisms, compactly generated groups, compact elements and Weil's lemma. Groups with no small subgroups (§0.4) are mostly done, and §§0.5–0.7 are open. Layer 1 has begun with the dual of a quotient, and Layers 2 to 4 are untouched.

### Named results

- **Weil's lemma** — in a weakly locally compact `T₁` group, each element either generates a cyclic subgroup with compact closure, or its powers embed `ℤ` as a closed discrete subgroup ([`TauCeti.isCompact_closedZpowers_or_isClosedEmbedding_zpow`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Monothetic.html#TauCeti.isCompact_closedZpowers_or_isClosedEmbedding_zpow)). This is the key input for the discrete free cocompact subgroup of §0.7.
- **Locally compact monothetic groups** — such a group, if `T₁`, is either compact or isomorphic to `ℤ` ([`TauCeti.compactSpace_or_nonempty_continuousMulEquiv_of_closedZpowers_eq_top`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Monothetic.html#TauCeti.compactSpace_or_nonempty_continuousMulEquiv_of_closedZpowers_eq_top)).
- **The dual of a quotient** — the characters of `G ⧸ H` are, as a topological group, the characters of `G` trivial on `H` ([`Subgroup.pontryaginDualQuotientEquivAnnihilator`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/PontryaginDual.html#Subgroup.pontryaginDualQuotientEquivAnnihilator)). It is stated under the hypothesis that compact sets in the quotient lift, which [`QuotientGroup.exists_isCompact_subset_image_mk`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Quotient/Compact.html#QuotientGroup.exists_isCompact_subset_image_mk) supplies for weakly locally compact groups.
- **The open mapping theorem** — a continuous homomorphism with closed range from a σ-compact group to a locally compact Hausdorff group is open onto its range ([`MonoidHom.isStrictMap_of_sigmaCompact_of_isClosed_range`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Strict.html#MonoidHom.isStrictMap_of_sigmaCompact_of_isClosed_range)).
- **Exhaustion by compactly generated subgroups** — a locally compact group is the directed union of its open compactly generated subgroups ([`TauCeti.iSup_openSubgroup_isCompactlyGeneratedGroup`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/CompactlyGenerated.html#TauCeti.iSup_openSubgroup_isCompactlyGeneratedGroup)). Later layers use it to reduce to the compactly generated case.

### Notable definitions and infrastructure

- **Compactly generated groups**, [`TauCeti.IsCompactlyGeneratedGroup`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/CompactlyGenerated.html#TauCeti.IsCompactlyGeneratedGroup), are the hypothesis of the principal structure theorem. They are stable under quotients and extensions, and every connected locally compact group is one.
- **Groups with no small subgroups**, [`TauCeti.HasNoSmallSubgroups`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/NoSmallSubgroups.html#TauCeti.HasNoSmallSubgroups), have the closure properties §0.4 asks for, and every finite-dimensional real Lie group is one ([`TauCeti.Lie.hasNoSmallSubgroups_of_lieGroup`](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/NoSmallSubgroups.html#TauCeti.Lie.hasNoSmallSubgroups_of_lieGroup)). This is the notion behind the characterisation in §2.5 of groups whose dual is compactly generated.
- **The annihilator of a subgroup**, [`Subgroup.pontryaginAnnihilator`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/PontryaginDual.html#Subgroup.pontryaginAnnihilator), is always closed and is open for a compact subgroup. It is the starting point for the duality between closed subgroups in §1.2.

### Roadmap coverage

- **Layer 0** is partial. §§0.1–0.3 are done. The earlier gap in §0.1 is closed: the tree has the properness of the quotient map by a compact subgroup ([`QuotientGroup.isProperMap_mk_of_isCompact`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Cocompact.html#QuotientGroup.isProperMap_mk_of_isCompact)). In §0.4, invariance under quotients by a discrete normal subgroup is not found, and the circle and torus cases are not stated on their own. §0.5 has only preliminaries, such as the criterion that a closed subgroup of a finite-dimensional real space is discrete exactly when it contains no line ([`AddSubgroup.discreteTopology_iff_forall_smul_mem_imp_eq_zero`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ZLattice/DenseSubgroup.html#AddSubgroup.discreteTopology_iff_forall_smul_mem_imp_eq_zero)). The splitting lemmas of §0.6 and the theorem of §0.7 are not found.
- **Layer 1** is partial. The core of §1.3 is done. §1.2 has the annihilator of a subgroup but no coannihilator and no bi-annihilator theorem. §1.1 (`evalEquiv`, `prodEquiv`) and §§1.4–1.8 are not found.
- **Layers 2, 3 and 4** are untouched. None of their named targets appear in the tree index.

## The frontier

- **A discrete free cocompact subgroup (§0.7)** — a compactly generated LCA group has a discrete subgroup isomorphic to `ℤⁿ` with compact quotient. Weil's lemma and the §0.2 inputs are now both in place, so nothing upstream blocks it. It gates the principal structure theorem.
- **Annihilators (§1.2)** — the coannihilator, the Galois connection, and how annihilators behave under maps all need no structure theory. The bi-annihilator theorem also needs point separation and the duality theorem from VonNeumannAlgebras Layer 11.
- **Finishing §1.3** — every character of `G` is trivial on the closure of the identity, so the dual of the Hausdorff quotient is the dual of `G`.
- **No small subgroups under discrete quotients (§0.4)** — `G` has no small subgroups exactly when `G ⧸ D` has none, for a discrete normal subgroup `D`. This and the explicit circle and torus cases are what §0.4 still needs.
- **Closed subgroups of `ℝⁿ` and the splitting lemmas (§§0.5–0.6)** — the basis theorem for closed subgroups, which the discreteness criterion now prepares, and then the descriptions of homomorphisms between the standard groups. After that come the splittings of open divisible subgroups and of groups locally isomorphic to a vector group.
