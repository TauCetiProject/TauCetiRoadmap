<!--tauceti-status:v1 {"roadmap":"AxKochenErshov","to_sha":"70fb755e0776a053b84cda67f170d87bb5b361d8","ts":"2026-12-12T18:19:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"henselian theory, characterisation of L_val-embeddings, and the residue-field/value-group interpretations of 0.2","state":"partial"},{"id":"Layer 1","remaining":"divisible-hull value group of the algebraic closure, Theory.acvf, completions of ACVF, one-variable definable sets","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"good maps, the Equivalence Theorem, coarsening and all three AKE theorems; only the Witt-vector universal property of 5.5 exists","state":"partial"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"031b04ca8dc7a8f0bb6f52593058c7afc94da094d70888fa2b2037c699e4d4b6","roadmap":"AxKochenErshov","to_sha":"70fb755e0776a053b84cda67f170d87bb5b361d8"}-->
# Status: AxKochenErshov

This file documents the status of the AxKochenErshov roadmap up until `70fb755` (2026-12-12T18:19:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The groundwork is in place, but none of the AKE theorems is. The language of valued fields and its first-order theory are done, with the bridge to Mathlib's valuation subrings, and the fundamental inequality for finite extensions is proved. Kaplansky's theory, henselian uniqueness, cross-sections and the AKE theorems themselves (Layers 2–6) have not begun, apart from the Witt-vector universal property that Layer 5 relies on.

### Named results

- **The fundamental inequality** — for a finite extension of valued fields, the ramification index times the residue degree is at most the degree, `[Γ_L : Γ_K]·[k_L : k_K] ≤ [L : K]` (van den Dries Prop. 3.19; [`Valuation.HasExtension.ramificationIdx_mul_finrank_residueField_le_finrank`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Ramification/FundamentalInequality.html#Valuation.HasExtension.ramificationIdx_mul_finrank_residueField_le_finrank)). It rests on the fact that residually independent elements are [orthonormal](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/LinearIndependent.html#Valuation.HasExtension.map_sum_smul_eq_sup).
- **Valued fields are exactly the models of the theory of valued fields** — every field with a valuation subring [satisfies the theory](https://taucetiproject.org/docs/TauCeti/ModelTheory/Algebra/ValuedField/Theory.html#ValuationSubring.model_valuedField). Conversely, every model is a field whose [recovered valuation subring](https://taucetiproject.org/docs/TauCeti/ModelTheory/Algebra/ValuedField/Theory.html#TauCeti.valuationSubringOfModel) induces [exactly the given divisibility](https://taucetiproject.org/docs/TauCeti/ModelTheory/Algebra/ValuedField/Theory.html#TauCeti.relMap_valDvd_iff_exists) (van den Dries Lem. 3.27).
- **The Abhyankar inequality** — the rational rank of `Γ_L/Γ_K` plus the transcendence degree of `k_L/k_K` is at most `trdeg(L/K)` ([`Valuation.HasExtension.lift_rank_add_lift_trdeg_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Abhyankar.html#Valuation.HasExtension.lift_rank_add_lift_trdeg_le)). The README assigns it to LocalFieldsRamificationPartII, and Layer 1 uses it.
- **The universal property of Witt vectors** — for a perfect ring `k` of characteristic `p` and an `I`-adically complete ring `A` with `p ∈ I`, maps `𝕎 k → A` correspond to maps `k → A/I` ([`TauCeti.WittVector.adicLiftEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/AdicLift.html#TauCeti.WittVector.adicLiftEquiv)). It covers the strict-`p`-ring universal property of 5.5 (van den Dries Thm. 6.11).

### Notable definitions and infrastructure

- **The language `L_val` and the structure of a valued field** ([`TauCeti.valLang`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Algebra/ValuedField/Language.html#TauCeti.valLang), [`ValuationSubring.valStructure`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Algebra/ValuedField/Language.html#ValuationSubring.valStructure)). This is the one-sorted carrier in which every statement of Layers 1, 5 and 6 is to be phrased.
- **The theory of valued fields** ([`TauCeti.Theory.valuedField`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Algebra/ValuedField/Theory.html#TauCeti.Theory.valuedField)), the field axioms plus [five divisibility axioms](https://taucetiproject.org/docs/TauCeti/ModelTheory/Algebra/ValuedField/Theory.html#TauCeti.ValuedFieldAxiom). The henselian theory and ACVF are to be built on top of it.

### Roadmap coverage

Layer 0 is partial. 0.1 has the language, the structure, the theory and the two-way bridge, including the [valuative relation](https://taucetiproject.org/docs/TauCeti/ModelTheory/Algebra/ValuedField/Theory.html#TauCeti.valuativeRelOfModel) of a model. Three things from 0.1 are missing: the henselian theory and its `T_{0,0}`, `T_{0,p}`, `T_{0,p,e}` refinements, and the characterisation of `L_val`-embeddings as field embeddings `f` with `W.comap f = V`. The residue-field and value-group interpretations of 0.2 are also missing. Layer 1 is partial. The fundamental inequality is proved, and the residue field of an algebraically closed valued field is [algebraically closed](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Valued/ResidueField.html#Valued.instIsAlgClosedResidueField). Still missing: the divisible-hull half of Cor. 3.20, `Theory.acvf`, the completions of ACVF and the one-variable definable sets. Layers 2, 3, 4 and 6 are untouched: searches found no pseudo-Cauchy sequences, maximal or immediate extensions, cross-sections, angular components or theorems about `ℚ_p` and power series. Layer 5 is partial only in the sense that the Witt-vector universal property of 5.5 exists. Good maps, the Equivalence Theorem, coarsening and all three AKE theorems are absent.

## The frontier

- **Interpreting the residue field and value group (0.2)** — translate ring and ordered-group sentences into `L_val`-sentences that hold exactly when the residue field, respectively the value group, satisfies them. This rests only on what Layer 0 already has.
- **The rest of 0.1** — the henselian theory, one Hensel sentence per degree, and the characterisation of `L_val`-embeddings between valued fields. Both are needed before any elementary-equivalence statement can be stated cleanly.
- **Pseudo-Cauchy sequences (2.1)** — `IsPseudoCauchy`, `IsPseudoLimit` and van den Dries Lemmas 4.1–4.8. This is self-contained valuation theory that opens Kaplansky's theorems and maximal fields.
- **Algebraic closures (Cor. 3.20)** — the value group of `Kᵃ` is the divisible hull of `Γ_K`. The residue-field half is available in the `Valued` setting.
- **Completions of ACVF** — these need Robinson's quantifier elimination for ACVF, which the README takes from RigidAnalyticGeometry §8.2. A search of the tree found no such theorem, so this item is blocked on that supplier.
