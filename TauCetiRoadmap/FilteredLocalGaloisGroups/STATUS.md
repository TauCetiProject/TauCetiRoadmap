<!--tauceti-status:v1 {"roadmap":"FilteredLocalGaloisGroups","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"divisibility in profinite abelian groups, the prosolvable criterion and the passage of centre-freeness to G (0.6-0.8)","state":"partial"},{"id":"Layer 1","remaining":"quotient filtrations, Herbrand functions of an open subgroup and restriction to open subgroups (1.3-1.5)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"84207dc8cb8a89d766131a590bf6466aabf4f22487cb41e84d9f7f8bcb0ff1d1","roadmap":"FilteredLocalGaloisGroups","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: FilteredLocalGaloisGroups

This file documents the status of the FilteredLocalGaloisGroups roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The two group-theoretic layers are partly built. Layer 0 is done through the commutator formula for profinite groups (0.1–0.5), and Layer 1 has filtrations and filtered and outer isomorphisms (1.1–1.2). Nothing about local Galois groups has started: neither the upper filtration of Layer 2 nor the coordinates and centre-freeness of Layer 3.

### Named results

- **Hyeon's lemma on subgroups above `G^[m]`**: if a subgroup `H` contains `G^[m]`, then `G^[m+n] ≤ H^[n]`, with the derived series of `H` taken in `H` ([`closedDerivedSeries_add_le`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/DerivedSeries/Subgroup.html#TauCeti.closedDerivedSeries_add_le)). For compact `H` it follows that `H^n` is isomorphic to `H̄^n`, where `H̄` is the image of `H` in `G^{m+n}` ([`SolvableQuotient.subgroupMapEquiv`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/DerivedSeries/Subgroup.html#TauCeti.SolvableQuotient.subgroupMapEquiv)). This is the group-theoretic input to descent (2.3).
- **The recursion of the closed derived series**: `G^[n+1] = closure ⁅G^[n], G^[n]⁆`, proved from the definition as the closure of the abstract derived series ([`closedDerivedSeries_succ`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/DerivedSeries.html#TauCeti.closedDerivedSeries_succ)).
- **The universal property of the solvable quotient**: a closed normal subgroup `N` contains `G^[n]` exactly when `G ⧸ N` is `n`-step solvable, so `G^n` is the maximal such quotient ([`closedDerivedSeries_le_iff_derivedSeries_quotient_eq_bot`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/DerivedSeries.html#TauCeti.closedDerivedSeries_le_iff_derivedSeries_quotient_eq_bot)).
- **The closed commutator through finite quotients**: in a profinite group, the closure of `⁅A, B⁆` is the intersection, over open normal `U`, of the closures of `⁅A ⊔ U, B ⊔ U⁆` ([`Subgroup.topologicalClosure_commutator_eq_iInf`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/Commutator.html#Subgroup.topologicalClosure_commutator_eq_iInf)). This is the limit formula that centre-freeness (3.4) uses.

### Notable definitions and infrastructure

- **Solvable quotients of a topological group**: [`SolvableQuotient`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/DerivedSeries.html#TauCeti.SolvableQuotient) `G^n = G ⧸ G^[n]`. It is Mathlib's topological abelianization at `n = 1` by definition. It is functorial and has transition maps with [`(G^n)^m ≅ G^m`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/DerivedSeries/Quotient.html#TauCeti.SolvableQuotient.iteratedEquiv), which is the setting of every `m`-step statement downstream.
- **Filtrations of a topological group**: [`GroupFiltration`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Filtration/Basic.html#TauCeti.GroupFiltration), indexed by all of `ℝ`, with left and right limits and jumps. The upper filtration of Layer 2 will be packaged as one.
- **Outer filtered isomorphisms**: [`FilteredOut`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Filtration/Outer.html#TauCeti.FilteredOut), `S`-filtered isomorphisms modulo inner automorphisms of the target. For `G = G'` it is a group, identified with the image of the filtration-preserving automorphisms in the continuous outer automorphism group. This is the `Out_Filt` in which the anabelian theorems are stated.

### Roadmap coverage

**Layer 0** is partial. 0.1–0.5 are done: the definition and recursion, functoriality, quotients and transition maps, subgroups above `G^[m]`, and the profinite commutator formula. In 0.2, surjectivity is proved for closed continuous surjections and for quotient maps whose kernel lies in `G^[n]`. Whether 0.3's "profinite groups have profinite solvable quotients" has landed is not established here. Divisibility in profinite abelian groups (0.6), the prosolvable criterion (0.7) and the passage of centre-freeness to `G` (0.8) are untouched. **Layer 1** is partial: 1.1 and 1.2 are done, while quotient filtrations (1.3), Herbrand functions of an open subgroup (1.4) and restriction (1.5) are untouched. **Layers 2 and 3** are untouched.

## The frontier

- **Profinite divisibility and the prosolvable criterion (0.6–0.7)**: `⋂_n A^n = 1` for profinite abelian `A`, and `⋂_n G^[n] = 1` when every finite quotient is solvable. Both rest on describing closed subgroups through open normal subgroups, which is now available. 0.8, the passage of centre-freeness from every `G^m` to `G`, needs only 0.1.
- **Quotient filtrations (1.3)**: `(G/N)(u) = G(u)·N/N` for compact `G`, its transitivity, and induced filtered maps on `G^m` and on the maximal pro-`p` quotient. The functoriality of 0.2 it needs is in place.
- **Herbrand functions and restriction (1.4–1.5)**: `ψ_H` from the indices `[G : G(t)·H]`, its strict monotonicity, surjectivity and tower law, and then `F.restrict H` with its compatibility with quotients. These gate Layer 2's open-subgroup and descent statements.
- **Coordinates on `G_F^ab` (3.1)**: `𝒪_F^× × Ẑ ≅ G_F^ab` attached to a uniformizer. Layer 3 needs neither Layer 1 nor 2.1–2.4, but it depends on the supplier contracts from ClassFieldTheory, including injectivity of the Artin map in characteristic zero, and on 2.0 for 3.2.
- **The open-subgroup model and upper filtration on `G_K` (2.0–2.1)**: these need the absolute upper filtration from ClassFieldTheory Layer 7. Whether that supplier is ready is not established by the material here.
