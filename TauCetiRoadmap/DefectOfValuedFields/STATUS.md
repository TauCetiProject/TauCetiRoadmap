<!--tauceti-status:v1 {"roadmap":"DefectOfValuedFields","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31","ts":"2026-12-23T15:06:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"residue-degree tower law; Ideal.inertiaDeg = f; Place.ramificationIdx comparison; PadicallyClosedFields and RD.0.47 comparisons","state":"partial"},{"id":"Layer 1","remaining":"the defect, the summed fundamental inequality, Ostrowski's lemma, towers, tame lifting, coarsening; §1.6 beyond linear disjointness","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"distances and ∼_K (§3.2) onward: immediate extensions via distances, extremal polynomials, approximation in the henselization","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"74de3123fd6bd6c1454ff9dc8606d2d8a1b77b6c57c4b030890b39574841f5a4","roadmap":"DefectOfValuedFields","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31"}-->
# Status: DefectOfValuedFields

This file documents the status of the DefectOfValuedFields roadmap up until `ab545a0` (2026-12-23T15:06:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is nearly done. The ramification index, the initial index and valuation bases are in place, with the single-prolongation fundamental inequality and its equality case. What remains there are a few comparisons and the residue-degree tower law. Layer 3 has its first section, on cuts. Layer 1 has one piece of immediate base change, but the defect itself has not been defined. Layers 2 and 4–10 have not begun.

### Named results

- **The fundamental inequality for one prolongation**: for a finite extension of valued fields, `[Γ_L : Γ_K]·[κ_L : κ_K] ≤ [L : K]` ([`ramificationIdx_mul_finrank_residueField_le_finrank`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Ramification/FundamentalInequality.html#Valuation.HasExtension.ramificationIdx_mul_finrank_residueField_le_finrank)). The form summed over all prolongations (§1.1) is not in the tree.
- **The valuation-basis criterion** (BCK Proposition 3.1): equality `e·f = [L : K]` holds exactly when `L` has a valuation independent `K`-basis ([`ramificationIdx_mul_finrank_residueField_eq_finrank_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Ramification/ValuationBasis.html#Valuation.HasExtension.ramificationIdx_mul_finrank_residueField_eq_finrank_iff)). In that case a standard basis of value-coset representatives times residually independent units exists ([`exists_basis_mul_of_ramificationIdx_mul_finrank_residueField_eq_finrank`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Ramification/ValuationBasis.html#Valuation.HasExtension.exists_basis_mul_of_ramificationIdx_mul_finrank_residueField_eq_finrank)).
- **Mathlib's ramification index is the initial index**: at the valuation rings of an extension, Mathlib's `Ideal.ramificationIdx`, the length of `𝒪_L/𝔪_K𝒪_L`, equals `ε(Γ_L|Γ_K)` and not `e` ([`initialIndex_eq_ideal_ramificationIdx`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Ramification/InitialIndex.html#Valuation.initialIndex_eq_ideal_ramificationIdx)).
- **Cutkosky–Novacoski's comparison of `ε` and `e`**: `1 ≤ ε ≤ e`, and equality holds exactly when every class of `Γ_L/Γ_K` has an initial value ([`initialIndex_eq_ramificationIdx_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Ramification/InitialIndex.html#Valuation.initialIndex_eq_ramificationIdx_iff)). Further, `ε = 1` over a densely ordered `Γ_K` and `ε = e` over a cyclic one.
- **Kuhlmann's lemma on idempotent cuts** (K10a Lemma 2.14): in an ordered abelian group where every element is a square, a cut is idempotent exactly when it is `H⁺` or `H⁻` for a convex subgroup `H` ([`isIdempotentElem_iff_exists_convexSubgroup`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Group/Pointwise/IdempotentLowerSet.html#LowerSet.isIdempotentElem_iff_exists_convexSubgroup)).

### Notable definitions and infrastructure

- **The value-group ramification index** [`Valuation.ramificationIdx`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Ramification/Idx.html#Valuation.ramificationIdx), the roadmap's `e(W/V)` for arbitrary Krull valuations. It is multiplicative in towers and agrees with the local-field and discrete-valuation indices.
- **The initial index** [`Valuation.initialIndex`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Ramification/InitialIndex.html#Valuation.initialIndex) is built on a group-theoretic initial index of a subgroup. Layer 10's finiteness criteria for integral closures compare it with `e`.
- **Valuation independence** [`Valuation.ValuationIndependent`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/ValuationIndependent.html#Valuation.ValuationIndependent). It is stable under reindexing and scaling, and persists under immediate extensions. It feeds immediate base change (§1.6) and, later, standard valuation transcendence bases (§8.1).

### Roadmap coverage

**Layer 0** is partial:
- §0.1 is in, except the residue-degree tower law and the comparisons with `Ideal.inertiaDeg` and with `TauCeti.Place.ramificationIdx`, which I found nowhere in the tree.
- §0.2 is in, except the `Ideal.inertiaDeg = f` half of the Mathlib agreement and the comparison with PadicallyClosedFields' initial index.
- §0.3 is in, including persistence over immediate extensions, except the height-one comparison with §RD.0.47.

**Layer 1** is partial only in the narrow sense that the linear-disjointness part of §1.6 is in ([`linearDisjoint`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Ramification/Immediate.html#Valuation.ValuationIndependent.linearDisjoint)). The tree index has no defect, no summed fundamental inequality and no Ostrowski lemma.

**Layer 3** is partial. §3.1 is done: cuts as lower sets, the left sum, extension along order embeddings, `nΛ = Λ` for idempotents and Lemma 2.14. Distances and everything after them are absent.

**Layers 2 and 4–10** are untouched. The tree index has no declarations for defectless or algebraically maximal fields, completions of arbitrary height, independent defect, deeply ramified fields or transcendence defect.

## The frontier

- **The rest of Layer 0**: the tower law for the residue degree, `Ideal.inertiaDeg = f(W/V)`, and an explicit comparison of `Valuation.ramificationIdx` with `TauCeti.Place.ramificationIdx`. The PadicallyClosedFields and §RD.0.47 comparisons can follow.
- **Distances (§§3.2–3.3)**: define `v(z − K)`, `dist(z, K)` and `∼_K` on top of the new cuts, and prove Kaplansky's description of immediate extensions through distances. The cuts need the divisible hull `Γ̃_K`.
- **The rest of immediate base change (§1.6)**: linear disjointness and persistence of valuation bases are in. What remains is the uniqueness of the prolongation to `L` and to `F·L`, that `F·L/F` is defectless of degree `[L : K]`, and that `F·L/L` is immediate. The chain `[F·L : F] ≥ e·f = [L : K]` should give most of it.
- **The defect and the summed fundamental inequality (§1.1)**: these need a henselization of an arbitrary valued field with its tensor decomposition, from LocalFieldsRamificationPartII. The tree index has henselizations of local rings and schemes, but I found none for valued fields. This remains the blocker for Layer 1 proper and everything above it.
- **Ostrowski's lemma (§1.4)**: the defect is a power of the residue characteristic exponent. It waits on §1.1 and on the tame closure of §1.3.
