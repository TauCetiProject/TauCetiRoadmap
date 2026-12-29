<!--tauceti-status:v1 {"roadmap":"LocallyCompactAbelianGroups","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.5 continuous homomorphisms ℝⁿ → 𝕋^m and 𝕋ⁿ → 𝕋^m, and triviality of homomorphisms from compact groups to ℝⁿ","state":"partial"},{"id":"Layer 1","remaining":"general evalEquiv and prodEquiv; coannihilator; general LCA cases of §§1.4–1.6; §1.7 compact-subgroup limits; most of §1.8","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"§3.1 identity component and compact elements for general LCA groups; general cases of §3.2; §3.3","state":"partial"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"369d4296e7021279214c77097c0bec0630676bdb96af9224294ac7ce3bf7bec5","roadmap":"LocallyCompactAbelianGroups","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: LocallyCompactAbelianGroups

This file documents the status of the LocallyCompactAbelianGroups roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** One item of Layer 0 is left, the continuous homomorphisms between vector groups and tori (§0.5). Every other section of Layer 0, including all of the §0.6 splitting lemmas, is done. Layer 1 is partial. Duality is proved for profinite and discrete torsion groups, and exactness for nonarchimedean ones, but the general statements wait on the duality theorem. Layer 3 has its first torsion and divisibility results. Layers 2 and 4 have not begun.

### Named results

- **Groups locally isomorphic to a vector group** — if a commutative topological group has a discrete subgroup with quotient `ℝᵖ × 𝕋^q`, the group is `ℝᵃ × 𝕋ᵇ × Δ` with `Δ` discrete ([`Subgroup.exists_continuousMulEquiv_of_discrete_of_quotient`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Quotient/VectorGroup.html#Subgroup.exists_continuousMulEquiv_of_discrete_of_quotient)). The principal structure theorem (§2.2) applies it to the dual group.
- **Closed subgroups of `ℝⁿ`** — in a suitable basis, a closed subgroup of a finite-dimensional real space has arbitrary coordinates on some indices, integer coordinates on others and zero elsewhere. It is therefore `ℝᵃ × ℤᵇ`, with quotient `ℝᶜ × 𝕋ᵇ` ([`AddSubgroup.exists_continuousAddEquiv_quotient_of_isClosed`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ZLattice/ClosedSubgroup.html#AddSubgroup.exists_continuousAddEquiv_quotient_of_isClosed)).
- **A discrete free subgroup with compact quotient** — a compactly generated, weakly locally compact `T₁` commutative group has a discrete subgroup isomorphic to `ℤⁿ` with compact quotient ([`TauCeti.IsCompactlyGeneratedGroup.exists_discrete_free_subgroup_compactSpace_quotient`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/CompactlyGenerated/DiscreteFreeSubgroup.html#TauCeti.IsCompactlyGeneratedGroup.exists_discrete_free_subgroup_compactSpace_quotient)).
- **Pontryagin duality for profinite groups** — for a profinite abelian group, bidual evaluation is an isomorphism of topological groups ([`PontryaginDual.evalEquivOfProfinite`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/PontryaginDual/Profinite.html#PontryaginDual.evalEquivOfProfinite)).
- **Exactness of duality, nonarchimedean case** — the dual of a strict short exact sequence whose middle term is weakly locally compact and nonarchimedean is strict short exact in the reverse direction ([`TopologicalGroup.IsSES.pontryaginDualMap`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/PontryaginDual/Exact.html#TopologicalGroup.IsSES.pontryaginDualMap)).

### Notable definitions and infrastructure

- **Compactly generated groups**, [`TauCeti.IsCompactlyGeneratedGroup`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/CompactlyGenerated.html#TauCeti.IsCompactlyGeneratedGroup). Every locally compact group is the directed union of its open compactly generated subgroups, so later layers can reduce to this case.
- **The annihilator of a subgroup**, [`Subgroup.pontryaginAnnihilator`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/PontryaginDual.html#Subgroup.pontryaginAnnihilator). It identifies the dual of a quotient and carries the compact case of the bi-annihilator theorem.
- **Splitting tools for Layer 2.** Open divisible subgroups split off ([`Subgroup.exists_continuousMulEquiv_prod_of_isOpen_of_divisible`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Splitting.html#Subgroup.exists_continuousMulEquiv_prod_of_isOpen_of_divisible)), and so do discrete free quotients. Local homomorphisms on a star-convex neighbourhood in a vector space extend uniquely ([`StarConvex.existsUnique_continuousMonoidHom_extension`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/LocalHom/Extension.html#StarConvex.existsUnique_continuousMonoidHom_extension)).

### Roadmap coverage

- **Layer 0** is partial, and only one item is missing. §§0.1–0.4, 0.6 and 0.7 are done. §0.5 has the basis theorem with its readouts (discreteness, compactness of the quotient, the dimension of the largest linear subspace). Not found: continuous homomorphisms `ℝⁿ → 𝕋^m` as exponentials of linear maps, those `𝕋ⁿ → 𝕋^m` as integer matrices, and the triviality of homomorphisms from compact groups to `ℝⁿ`. Only the case `𝕋 → 𝕋` is in the tree ([`ContinuousMonoidHom.existsUnique_circle_eq_zpow`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/AddCircle.html#ContinuousMonoidHom.existsUnique_circle_eq_zpow)).
- **Layer 1** is partial. `evalEquiv` exists only in the profinite and discrete torsion cases, and `prodEquiv` is not found. §1.2 has annihilators but no coannihilator. The core of §1.3 is done. §§1.4–1.6 hold for nonarchimedean groups only. §1.7 lacks projective limits by compact subgroups. §1.8 has only the fact that the dual of a second-countable group is Polish.
- **Layer 3** is partial. Parts of the torsion–divisibility dictionary of §3.2 hold for discrete and profinite groups. The general identity component and compact elements of §3.1 are not found, and neither is §3.3.
- **Layers 2 and 4** are untouched. The tree has Weil's formula and Poisson summation only in special cases such as lattices, not in the framework of §4.1.

## The frontier

- **Homomorphisms between the standard groups (§0.5).** This is the last item of Layer 0. Continuous homomorphisms `ℝⁿ → 𝕋^m` are exponentials of linear maps, those `𝕋ⁿ → 𝕋^m` come from integer matrices, and those from compact groups to `ℝⁿ` are trivial.
- **The duality theorem in general (§1.1).** This is `evalEquiv` for an arbitrary LCA group. The general forms of §§1.2, 1.4–1.6 and 1.8 depend on it.
- **Coannihilators (§1.2).** This covers the coannihilator, the Galois connection, and how annihilators behave under maps.
- **Projective limits by compact subgroups (§1.7).** What remains is the closed embedding of `G` into `∀ i, G ⧸ K i`, and its duality with directed unions of open subgroups. The directed unions themselves are already done.
- **The principal structure theorem (§2.2).** The ingredients from §§0.6 and 0.7 are in place. The route applies §0.6 to the dual group, so it is blocked on the general duality theorem and the general dual of a subgroup (§1.4).
