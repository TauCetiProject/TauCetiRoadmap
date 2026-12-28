<!--tauceti-status:v1 {"roadmap":"FilteredLocalGaloisGroups","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"divisibility in profinite abelian groups, the prosolvable criterion and the passage of centre-freeness to G (0.6-0.8)","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"restriction equals the upper filtration of G_L (2.2), descent (2.3), and outer classes of field isomorphisms (2.4)","state":"partial"},{"id":"Layer 3","remaining":"Galois action in coordinates (3.2), the centre of G_K^{m+1} (3.3) and centre-freeness of G_K^m for m \u003e= 2 (3.4)","state":"partial"}],"readme_sha":"84207dc8cb8a89d766131a590bf6466aabf4f22487cb41e84d9f7f8bcb0ff1d1","roadmap":"FilteredLocalGaloisGroups","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: FilteredLocalGaloisGroups

This file documents the status of the FilteredLocalGaloisGroups roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The pure group theory is mostly done: Layer 1 is complete, and Layer 0 is done through the profinite commutator formula (0.1–0.5). The arithmetic layers have started. Layer 2 has the upper filtration on `G_K` and the open-subgroup model (2.0–2.1), and Layer 3 has the Artin coordinates on `G_K^ab` (3.1). Three things have not begun: matching restriction with the upper numbering of `L`, descent, and centre-freeness of `G_K^m`.

### Named results

- **Local reciprocity in coordinates** — for a uniformizer `ϖ` of a local field of characteristic zero, `(u, a) ↦ Art_K(u)·Art_K(ϖ)^a` is an isomorphism of topological groups `𝒪_K^× × Ẑ ≅ G_K^ab` ([`artinCoordinateEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Local/Coordinates.html#TauCeti.ClassFieldTheory.artinCoordinateEquiv)).
- **The Herbrand tower law** — for `H' ≤ H` with every `G(t)·H'` of finite index, `ψ_{H'} = ψ^H_{H'} ∘ ψ_H`, where `ψ^H_{H'}` is computed for the restricted filtration of `H` ([`herbrandPsi_restrict_herbrandPsi`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Filtration/Tower.html#TauCeti.GroupFiltration.herbrandPsi_restrict_herbrandPsi)).
- **Filtered isomorphisms restrict to subgroups** — an isomorphism that is filtered on `S ⊇ [0, ∞)` and carries `H` onto `H'` restricts to an isomorphism `H ≃ₜ* H'` filtered on `ψ_H(S)` ([`IsFiltered.restrict`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Filtration/Restrict.html#TauCeti.IsFiltered.restrict)). This is the group-theoretic core of passing to finite extensions.
- **Quotients of the upper filtration** — for a normal, possibly infinite, `M`, the quotient of `F_K` on `Gal(M/K)` is the inverse limit of the finite upper ramification groups ([`map_quotient_localAbsoluteUpperFiltration`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Herbrand/UpperFiltration.html#TauCeti.map_quotient_localAbsoluteUpperFiltration)).
- **Hyeon's lemma on subgroups above `G^[m]`** — if `H` contains `G^[m]`, then `G^[m+n] ≤ H^[n]` ([`closedDerivedSeries_add_le`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/DerivedSeries/Subgroup.html#TauCeti.closedDerivedSeries_add_le)). Descent (2.3) rests on this.

### Notable definitions and infrastructure

- **The upper filtration `F_K`**: [`localAbsoluteUpperFiltration`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Herbrand/UpperFiltration.html#TauCeti.localAbsoluteUpperFiltration) is the absolute upper filtration of `G_K` as a `GroupFiltration`. It is separated, it is inertia at `0` and its right limit at `0` is wild inertia. It is what lets quotient filtrations and restriction act on local Galois groups.
- **The open-subgroup model of `G_L`**: the image of `G_L` in `G_K` [is the fixing subgroup of `L`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/AbsoluteGaloisGroup/Map.html#TauCeti.range_absoluteGaloisGroup_mapOfAlgebra_eq_fixingSubgroup), and Mathlib's map and Tau Ceti's model [differ by an inner automorphism](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/AbsoluteGaloisGroup/Extension.html#TauCeti.exists_mem_fixingSubgroup_absoluteGaloisGroup_mapOfAlgebra_eq_conj). As a result, statements about normal subgroups of `G_L` do not depend on the model.
- **Outer filtered isomorphisms**: [`FilteredOut`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Filtration/Outer.html#TauCeti.FilteredOut) is the `Out_Filt` in which the anabelian theorems are stated. It comes with maps to `Out_Filt` of every solvable quotient and of the maximal pro-`p` quotient.

### Roadmap coverage

**Layer 1** is done: filtrations, filtered and outer isomorphisms, quotient filtrations, Herbrand functions with the tower law, and restriction with its compatibility with quotients. Restriction is stated for subgroups with every `G(t)·H` of finite index, which covers open `H`. **Layer 0** is partial. 0.1–0.5 are done, but the tree has nothing for divisibility in profinite abelian groups (0.6), the prosolvable criterion (0.7) or the passage of centre-freeness to `G` (0.8). **Layer 2** is partial. 2.0 and 2.1 are done. Nothing yet identifies `F_K.restrict G_L` with the upper filtration of `L` or `ψ_H` with `ψ_{L/K}` (2.2), and descent (2.3) is absent. For 2.4, only the transport of the upper filtration along field isomorphisms is in place. **Layer 3** is partial. 3.1 is done. The naturality and norm functoriality of the Artin map that 3.2 reads through 2.0 exist, but the tree has no centre statement for `G_K^{m+1}` (3.3) and no centre-freeness of `G_K^m` (3.4).

## The frontier

- **Restriction is the upper numbering (2.2)**: prove `f_H = f(L/K)`, `ψ_H = ψ_{L/K}` and `F_K.restrict G_L` equal to the upper filtration of `G_L`. These need the integral formula and open-subgroup identity of RamificationOfCompleteDiscretelyValuedFields §4a.2. Whether that supplier is complete is not established here.
- **Outer classes of field isomorphisms (2.4)**: the map from continuous `K ≃+* K'` to `Out_Filt(G_K, G_{K'}; [0, ∞))`. The [transport of the upper filtration](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Herbrand/AbsoluteFiltration.html#TauCeti.comap_absoluteGaloisGroup_mapOfAlgebra_localAbsoluteUpperRamificationGroup) and the comparison of models are in place. What remains is independence of the chosen extension and the composites to `G_K^m` and `G_K(p)`.
- **Profinite divisibility and the limit statements (0.6–0.8)**: short arguments on top of the open-normal-subgroup description of closed subgroups, which exists. 0.6 is needed for 3.4.
- **The centre lies in the top layer (3.3)**: `Z(G_K^{m+1}) ≤ G_K^[m]/G_K^[m+1]`, from 3.2 and injectivity of the Artin map. Centre-freeness of `G_K^m` for `m ≥ 2` (3.4) then also needs 0.5, 0.6 and the coordinates of 3.1.
- **Descent along solvable extensions (2.3)**: Hyeon's lemma and restriction are ready, but this waits on 2.2.
