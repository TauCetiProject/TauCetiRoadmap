<!--tauceti-status:v1 {"roadmap":"FilteredLocalGaloisGroups","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760","ts":"2026-12-14T02:32:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"divisibility in profinite abelian groups, the prosolvable criterion and the passage of centre-freeness to G (0.6-0.8)","state":"partial"},{"id":"Layer 1","remaining":"restriction to open subgroups and its compatibility with quotients (1.5), and the Herbrand tower law (1.4)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"84207dc8cb8a89d766131a590bf6466aabf4f22487cb41e84d9f7f8bcb0ff1d1","roadmap":"FilteredLocalGaloisGroups","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760"}-->
# Status: FilteredLocalGaloisGroups

This file documents the status of the FilteredLocalGaloisGroups roadmap up until `2255146` (2026-12-14T02:32:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The group-theoretic scaffolding is mostly built. Layer 0 is done through the profinite commutator formula (0.1–0.5). Layer 1 has filtrations, filtered and outer isomorphisms, quotient filtrations and Herbrand functions of a subgroup (1.1–1.4), but it lacks the tower law and restriction to open subgroups. Nothing about local Galois groups has started: neither the upper filtration of Layer 2 nor the coordinates and centre-freeness of Layer 3.

### Named results

- **Hyeon's lemma on subgroups above `G^[m]`** — if a subgroup `H` contains `G^[m]`, then `G^[m+n] ≤ H^[n]` ([`closedDerivedSeries_add_le`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/DerivedSeries/Subgroup.html#TauCeti.closedDerivedSeries_add_le)). For compact `H`, this gives `H^n ≅ H̄^n` ([`SolvableQuotient.subgroupMapEquiv`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/DerivedSeries/Subgroup.html#TauCeti.SolvableQuotient.subgroupMapEquiv)), the group theory behind descent (2.3).
- **The Herbrand function is an order automorphism of `ℝ`** — for `H` of finite index, `ψ_H` is continuous, strictly increasing with slope between `1` and `[G : H]/f_H`, and surjective, so it has an inverse `φ_H` ([`herbrandPsiOrderIso`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Filtration/Herbrand.html#TauCeti.GroupFiltration.herbrandPsiOrderIso)).
- **Filtered isomorphisms preserve Herbrand functions** — an isomorphism carrying `G(t)` onto `G'(t)` for `t ≥ 0` and `H` onto `H'` gives `ψ_{H'} = ψ_H` ([`IsFiltered.herbrandPsi_eq`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Filtration/Herbrand.html#TauCeti.IsFiltered.herbrandPsi_eq)). This is the first half of the restriction statement in 1.5.
- **Transitivity of quotient filtrations** — for `N ≤ M`, the third isomorphism theorem `(G/N)/(M/N) ≅ G/M` is filtered ([`isFiltered_quotientQuotientContinuousMulEquiv`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Filtration/Quotient.html#TauCeti.GroupFiltration.isFiltered_quotientQuotientContinuousMulEquiv)).
- **The closed commutator through finite quotients** — in a profinite group, the closure of `⁅A, B⁆` is the intersection, over open normal `U`, of the closures of `⁅A ⊔ U, B ⊔ U⁆` ([`Subgroup.topologicalClosure_commutator_eq_iInf`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/Commutator.html#Subgroup.topologicalClosure_commutator_eq_iInf)). Centre-freeness (3.4) needs this limit formula.

### Notable definitions and infrastructure

- **Solvable quotients of a topological group**: [`SolvableQuotient`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/DerivedSeries.html#TauCeti.SolvableQuotient) `G^n = G ⧸ G^[n]`, functorial, with transition maps and `(G^n)^m ≅ G^m`. Every `m`-step statement downstream lives here.
- **Outer filtered isomorphisms**: [`FilteredOut`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Filtration/Outer.html#TauCeti.FilteredOut), the `Out_Filt` in which the anabelian theorems are stated. It now maps to `Out_Filt` of every solvable quotient ([`FilteredOut.solvableQuotientMap`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Filtration/Quotient.html#TauCeti.FilteredOut.solvableQuotientMap)) and of the maximal pro-`p` quotient. These maps are compatible with composition, and they are homomorphisms when source and target agree.
- **Quotient filtrations**: [`GroupFiltration.quotient`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Filtration/Quotient.html#TauCeti.GroupFiltration.quotient), the image filtration on `G ⧸ N`. Layer 2 will put the upper filtration on `G_K^m` and `G_K(p)` this way.

### Roadmap coverage

**Layer 0** is partial. 0.1–0.5 are done, but divisibility in profinite abelian groups (0.6), the prosolvable criterion `⋂_n G^[n] = 1` (0.7) and the passage of centre-freeness from every `G^m` to `G` (0.8) do not appear in the tree. **Layer 1** is partial. 1.1–1.3 are done. 1.4 is done except for the tower law. Restriction `F.restrict H` and its compatibility with quotients (1.5) are absent. **Layers 2 and 3** are untouched: no upper filtration is packaged as a `GroupFiltration`, and neither the Artin coordinates on `G_F^ab` nor any centre statement for `G_K^m` appears in the tree.

## The frontier

- **Restriction to an open subgroup (1.5)**: `H(w) = G(φ_H(w)) ∩ H`, its compatibility with quotients, and the restriction of a `[0, ∞)`-filtered isomorphism. With `φ_H` and the invariance of `ψ_H` under filtered isomorphisms now in place, what remains is the restricted filtration and the modular-law computation.
- **The Herbrand tower law (1.4)**: `ψ_{H'} = ψ^H_{H'} ∘ ψ_H` for open `H' ≤ H`. It is stated through the restricted filtration, so it waits on 1.5.
- **Profinite divisibility, the prosolvable criterion and centre-freeness in the limit (0.6–0.8)**: these are short arguments on top of the open-normal-subgroup description of closed subgroups, which is available, and 0.8 needs only 0.1.
- **The upper filtration on `G_K` and the open-subgroup model (2.0–2.1)**: these package ClassFieldTheory Layer 7's absolute upper filtration as a `GroupFiltration` and identify the image of `G_L` with `L.fixingSubgroup`. The quotient filtrations they need are now ready. Whether the Layer 7 supplier is complete is not established here.
- **Coordinates on `G_F^ab` (3.1)**: `𝒪_F^× × Ẑ ≅ G_F^ab` attached to a uniformizer. It needs neither Layer 1 nor 2.1–2.4, only the ClassFieldTheory supplier contracts.
