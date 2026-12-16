<!--tauceti-status:v1 {"roadmap":"DefectOfValuedFields","to_sha":"c3634970602cfda496efbee292a0eebe0784534c","ts":"2026-12-15T19:26:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the initial index ε and its agreement with Ideal.ramificationIdx (§0.2); valuation bases (§0.3); residue-degree tower law and inertiaDeg/place comparisons","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"74de3123fd6bd6c1454ff9dc8606d2d8a1b77b6c57c4b030890b39574841f5a4","roadmap":"DefectOfValuedFields","to_sha":"c3634970602cfda496efbee292a0eebe0784534c"}-->
# Status: DefectOfValuedFields

This file documents the status of the DefectOfValuedFields roadmap up until `c363497` (2026-12-15T19:26:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the base of Layer 0 exists so far. The ramification index of a prolongation and the bound `e·f ≤ [L : K]` for a single prolongation are in the tree, as are the torsion and algebraicity statements for algebraic extensions. The initial index and valuation bases (the rest of Layer 0) are missing, and Layers 1–10, from the defect itself onward, have not begun.

### Named results

- **The fundamental inequality for one prolongation**: for a finite extension of valued fields, the value-group index times the residue degree is at most the degree, `[Γ_L : Γ_K]·[κ_L : κ_K] ≤ [L : K]` ([`ramificationIdx_mul_finrank_residueField_le_finrank`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Ramification/FundamentalInequality.html#Valuation.HasExtension.ramificationIdx_mul_finrank_residueField_le_finrank)). The roadmap's §1.1 form, summed over all prolongations, is not in the tree.
- **Algebraic extensions have torsion value-group quotient**: if `L/K` is algebraic, `Γ_L/Γ_K` is a torsion group ([`isMulTorsion_quotient_valueGroup`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Ramification/Idx.html#Valuation.isMulTorsion_quotient_valueGroup)).
- **Algebraic extensions have algebraic residue field extensions**: `κ_L/κ_K` is algebraic whenever `L/K` is ([`isAlgebraic_residueField`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Ramification/FundamentalInequality.html#Valuation.HasExtension.isAlgebraic_residueField)).
- **Multiplicativity of the ramification index in towers**: for `M/L/K` with compatible valuations, the value-group indices multiply ([`ramificationIdx_tower`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Ramification/Idx.html#Valuation.ramificationIdx_tower)).
- **Agreement with the classical indices**: for rank-one discrete valuations, the value-group index is Mathlib's ideal-theoretic ramification index ([`ramificationIdx_eq_ideal_ramificationIdx`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Discrete/HasExtension.html#Valuation.ramificationIdx_eq_ideal_ramificationIdx)). For nonarchimedean local fields, it is Tau Ceti's `ramificationIndex` ([`ramificationIdx_valuation_eq_ramificationIndex`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/DiscreteValuation.html#TauCeti.ramificationIdx_valuation_eq_ramificationIndex)).

### Notable definitions and infrastructure

- **The value-group ramification index** [`Valuation.ramificationIdx`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Ramification/Idx.html#Valuation.ramificationIdx), the relative index `[Γ_w : Γ_{w|_K}]`, zero when infinite. This is the roadmap's `e(W/V)`, defined for arbitrary Krull valuations. Every later defect computation divides by it.
- **Value-coset representatives times residually independent elements are linearly independent** ([`linearIndependent_mul_of_linearIndependent_residue`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Ramification/FundamentalInequality.html#Valuation.HasExtension.linearIndependent_mul_of_linearIndependent_residue)). This is the independence half of the route to standard valuation bases in §0.3.

### Roadmap coverage

Layer 0 is partial. Most of §0.1 is in place: `e` and `f`, the tower law for `e`, the single-prolongation bound, the algebraic case and the comparisons with local fields and discrete valuation rings. §0.2, the initial index `ε`, is absent: the tree index has no initial-index declaration and no comparison identifying Mathlib's `Ideal.ramificationIdx` with `ε`. §0.3, valuation bases and their equivalence with `[L : K] = e·f`, is also absent. Layers 1 through 10 are untouched. The tree index has no declarations for the defect, defectless or algebraically maximal fields, distances, independent defect, deeply ramified fields, transcendence defect or the integral-closure criteria. The fundamental inequality summed over prolongations exists only for places of algebraic function fields ([`TauCeti.Place.sum_ramificationIdx_mul_relativeDegree_le_finrank`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Place/Extension/Fibre.html#TauCeti.Place.sum_ramificationIdx_mul_relativeDegree_le_finrank)), not for general valued fields.

## The frontier

- **The initial index (§0.2)**: define `ε(W/V)`, prove `1 ≤ ε ≤ e` and `ε = 1` when `Γ_K` has no least positive element, and identify Mathlib's `Ideal.ramificationIdx` at a valuation ring with `ε`. The counting lemma [`ncard_range_inter_Ico_le_ramificationIdx`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Ramification/Idx.html#Valuation.ncard_range_inter_Ico_le_ramificationIdx), which bounds the number of values in `[w a, 1)` by `e`, is already close to the inequality `ε ≤ e`.
- **Valuation bases (§0.3)**: the predicate and the equivalence between `[L : K] = e·f` and the existence of a (standard) valuation basis. Linear independence of the standard products is already in the tree. What remains is the valuation-independence statement and the converse bound.
- **The rest of §0.1**: residue degree multiplicative in towers, and the comparisons with `Ideal.inertiaDeg` and with `TauCeti.Place.ramificationIdx` for function-field places, stated explicitly for `Valuation.ramificationIdx`.
- **The defect and the full fundamental inequality (§1.1)**: the degree formula `[L : K] = Σ [L_Wʰ : Kʰ]` and the definition of `d(W/V)`. These need a henselization of an arbitrary valued field with its tensor decomposition, from LocalFieldsRamificationPartII. I found no such henselization in the tree index, so this is the main blocker for Layer 1 and everything above it.
- **Ostrowski's lemma (§1.4)**: that the defect is a power of the residue characteristic exponent. It waits on §1.1 and on the tame closure of §1.3.
