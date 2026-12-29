<!--tauceti-status:v1 {"roadmap":"LocallyCompactAbelianGroups","to_sha":"4deea3d41f597524d7b6cdd6b61674423567a762","ts":"2026-12-27T22:52:40Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.5 continuous homomorphisms between ℝⁿ and tori; §0.6 groups locally isomorphic to a vector group, L ≃ ℝᵃ × 𝕋ᵇ × Δ","state":"partial"},{"id":"Layer 1","remaining":"general evalEquiv and prodEquiv; coannihilator; general LCA cases of §§1.4–1.6; §1.7 compact-subgroup limits; most of §1.8","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"§3.1 identity component and compact elements for general LCA groups; general cases of §3.2; §3.3","state":"partial"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"3b82060c662399b8952431be1124fbc48698b273a27aa5f67d161d7f10f99947","roadmap":"LocallyCompactAbelianGroups","to_sha":"4deea3d41f597524d7b6cdd6b61674423567a762"}-->
# Status: LocallyCompactAbelianGroups

This file documents the status of the LocallyCompactAbelianGroups roadmap up until `4deea3d` (2026-12-27T22:52:40Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is nearly done: two items remain, the continuous homomorphisms between vector groups and tori (§0.5) and the splitting of groups locally isomorphic to a vector group (§0.6). Layer 1 is partial. Duality is proved for profinite and discrete torsion groups, and exactness for nonarchimedean ones, but the general statements wait on the duality theorem. Layer 3 has its first torsion and divisibility results. Layers 2 and 4 have not begun.

### Named results

- **Closed subgroups of `ℝⁿ`** — in a suitable basis, a closed subgroup of a finite-dimensional real space has arbitrary coordinates on some indices, integer coordinates on others and zero elsewhere. It is therefore `ℝᵃ × ℤᵇ`, with quotient `ℝᶜ × 𝕋ᵇ` ([`AddSubgroup.exists_continuousAddEquiv_quotient_of_isClosed`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ZLattice/ClosedSubgroup.html#AddSubgroup.exists_continuousAddEquiv_quotient_of_isClosed)).
- **A discrete free subgroup with compact quotient** — a compactly generated, weakly locally compact `T₁` commutative group has a discrete subgroup isomorphic to `ℤⁿ` with compact quotient ([`TauCeti.IsCompactlyGeneratedGroup.exists_discrete_free_subgroup_compactSpace_quotient`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/CompactlyGenerated/DiscreteFreeSubgroup.html#TauCeti.IsCompactlyGeneratedGroup.exists_discrete_free_subgroup_compactSpace_quotient)).
- **Weil's lemma** — in a weakly locally compact `T₁` group, an element either generates a cyclic subgroup with compact closure, or its powers embed `ℤ` as a closed discrete subgroup ([`TauCeti.isCompact_closedZpowers_or_isClosedEmbedding_zpow`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Monothetic.html#TauCeti.isCompact_closedZpowers_or_isClosedEmbedding_zpow)).
- **Pontryagin duality for profinite groups** — for a profinite abelian group, bidual evaluation is an isomorphism of topological groups ([`PontryaginDual.evalEquivOfProfinite`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/PontryaginDual/Profinite.html#PontryaginDual.evalEquivOfProfinite)), and dually for discrete torsion groups.
- **Exactness of duality, nonarchimedean case** — the dual of a strict short exact sequence whose middle term is weakly locally compact and nonarchimedean is strict short exact in the reverse direction ([`TopologicalGroup.IsSES.pontryaginDualMap`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/PontryaginDual/Exact.html#TopologicalGroup.IsSES.pontryaginDualMap)).

### Notable definitions and infrastructure

- **Compactly generated groups**, [`TauCeti.IsCompactlyGeneratedGroup`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/CompactlyGenerated.html#TauCeti.IsCompactlyGeneratedGroup). Every locally compact group is the directed union of its open compactly generated subgroups, so later layers can reduce to this case.
- **The annihilator of a subgroup**, [`Subgroup.pontryaginAnnihilator`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/PontryaginDual.html#Subgroup.pontryaginAnnihilator). It identifies the dual of a quotient and carries the compact case of the bi-annihilator theorem.
- **Splitting and lifting tools for §2.2.** Open divisible subgroups split off ([`Subgroup.exists_continuousMulEquiv_prod_of_isOpen_of_divisible`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Splitting.html#Subgroup.exists_continuousMulEquiv_prod_of_isOpen_of_divisible)), and so do discrete free quotients. Local homomorphisms on a star-convex neighbourhood in a vector space extend uniquely ([`StarConvex.existsUnique_continuousMonoidHom_extension`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/LocalHom/Extension.html#StarConvex.existsUnique_continuousMonoidHom_extension)). The covering `ℝ^(p+q) → ℝᵖ × 𝕋^q` lifts through `G → G ⧸ D` for discrete `D` ([`Subgroup.exists_lift_circleExp`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Quotient/RealTorus.html#Subgroup.exists_lift_circleExp)).

### Roadmap coverage

- **Layer 0** is partial. §§0.1–0.4 and 0.7 are done. §0.4 includes discrete quotients, arbitrary products and Lie groups. §0.5 has the basis theorem with its readouts (discreteness, compactness of the quotient, the dimension of the largest linear subspace), but the description of continuous homomorphisms `ℝⁿ → 𝕋^m` and `𝕋ⁿ → 𝕋^m`, and the triviality of homomorphisms from compact groups to `ℝⁿ`, are not found. §0.6 has three of its four items. The decomposition `L ≃ₜ* ℝᵃ × 𝕋ᵇ × Δ` is not found.
- **Layer 1** is partial. `evalEquiv` exists only in the profinite and discrete torsion cases, and `prodEquiv` is not found. §1.2 has annihilators but no coannihilator. The core of §1.3 is done. §§1.4–1.6 hold for nonarchimedean groups only. §1.7 lacks projective limits by compact subgroups. §1.8 has only the fact that the dual of a second-countable group is Polish.
- **Layer 3** is partial. Parts of the torsion–divisibility dictionary of §3.2 hold for discrete and profinite groups. The general identity component and compact elements of §3.1, and §3.3, are not found.
- **Layers 2 and 4** are untouched. The tree has Weil's formula and Poisson summation only in special cases such as lattices and discrete subgroups, not in the framework of §4.1.

## The frontier

- **Groups locally isomorphic to a vector group (§0.6).** The lift of the covering is in place. What remains: its range is an open subgroup isomorphic to `ℝᵃ × 𝕋ᵇ` (by §0.5), and that subgroup is divisible, so it splits off.
- **Homomorphisms between the standard groups (§0.5).** Continuous homomorphisms `ℝⁿ → 𝕋^m` are exponentials of linear maps, those `𝕋ⁿ → 𝕋^m` come from integer matrices, and those from compact groups to `ℝⁿ` are trivial.
- **The duality theorem in general (§1.1).** This is `evalEquiv` for an arbitrary LCA group. The general forms of §§1.2, 1.4–1.6 and 1.8 depend on it.
- **Coannihilators (§1.2).** This covers the coannihilator, the Galois connection, and how annihilators behave under maps.
- **Projective limits by compact subgroups (§1.7).** The closed embedding of `G` into `∀ i, G ⧸ K i`, and its duality with directed unions of open subgroups, which are already done.
