<!--tauceti-status:v1 {"roadmap":"PadicallyClosedFields","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"type-(e, f) predicate and characterization, formally p-adic fields, coarse valuation and core field (0.2), basic criterion over non-discrete bases (0.3)","state":"partial"},{"id":"Layer 1","remaining":"IsPadicallyClosed and its characterization, p-adic closures, the remaining steps of Lem. 3.5, radical structure and embedding theorems","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"fe66294879691285b759954df9a9927e36d6a87b46cb9171b0972aed20c101f5","roadmap":"PadicallyClosedFields","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: PadicallyClosedFields

This file documents the status of the PadicallyClosedFields roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is well advanced. p-valuations are defined, `d = e·f` and the prime element are proved, finite extensions of `ℚ_p` are p-valued, and henselization preserves the p-rank. The type-`(e, f)` condition, the coarse valuation and the general extension criterion are still open. Layer 1 has only the Teichmüller step of its algebraic-closure lemma. Layers 2–7 have not begun.

### Named results

- **Finite extensions of `ℚ_p` are p-valued** — the valuation ring of a finite extension `F` of `ℚ_p` prolonging `ℤ_p` is unique, and it is a p-valuation of p-rank `[F : ℚ_p]` ([`TauCeti.Padic.existsUnique_comap_eq_isPValuation`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/PValuation.html#TauCeti.Padic.existsUnique_comap_eq_isPValuation)).
- **The p-rank of a finite extension of a henselian discrete p-valued field** — over a henselian base in which every ideal is principal, a prolongation to `L` has p-rank `d·[L : K]` ([`TauCeti.IsPValuation.of_comap_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/PValuation/Henselian.html#TauCeti.IsPValuation.of_comap_eq)).
- **Henselization preserves the p-rank** — `V` is a p-valuation of p-rank `d` exactly when its henselization is, which is the last claim of README §0.3 ([`TauCeti.isPValuation_henselization_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/PValuation/Henselization.html#TauCeti.isPValuation_henselization_iff)).
- **The identity `d = e·f`** — if `O/(a)` has `q^d` elements and the residue field has `q^f`, then the number `e` of values in `[v a, 1)` satisfies `e·f = d` ([`Valuation.ncard_range_inter_Ico_mul_eq_of_natCard_quotient_eq_pow`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/QuotientCard.html#Valuation.ncard_range_inter_Ico_mul_eq_of_natCard_quotient_eq_pow)).
- **Teichmüller representatives** — in a henselian local ring whose residue field has order `q`, the roots of `X^q − X` map bijectively onto the residue field. This is the first step of Lemma 3.5 ([`TauCeti.bijOn_residue_setOf_pow_card_residueField_eq_self`](https://taucetiproject.org/docs/TauCeti/RingTheory/Henselian/Teichmuller/Basic.html#TauCeti.bijOn_residue_setOf_pow_card_residueField_eq_self)).

### Notable definitions and infrastructure

- **The p-valuation predicate** ([`TauCeti.IsPValuation`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/PValuation/Basic.html#TauCeti.IsPValuation)) fixes the p-rank by the order of `O/pO`. Its API gives a finite residue field of order `p^f` and [a prime element generating the maximal ideal](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/PValuation/Basic.html#TauCeti.IsPValuation.exists_prime_span_eq_maximalIdeal). Every later layer will be stated in terms of this predicate.
- **The henselization of a valued field** ([`ValuationSubring.henselization`](https://taucetiproject.org/docs/TauCeti/RingTheory/Henselization/ValuedField.html#ValuationSubring.henselization)) is a valuation subring of the field `Kʰ`, and it leaves the order of every principal quotient unchanged. This is what Layer 1's uniqueness of p-adic closures will need.
- **The p-rank of an extension** ([`Valuation.natCard_quotient_span_singleton_eq_natCard_comap_pow`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/QuotientCard.html#Valuation.natCard_quotient_span_singleton_eq_natCard_comap_pow)) is computed for a base with a principal maximal ideal, together with multiplicativity of ramification indices. This is the discrete case of README §0.3's formulas.

### Roadmap coverage

**Layer 0** is partial. Of 0.1, the following are proved: the definition `IsPValuation`, `d = e·f`, the prime element and the finiteness converse. Two checks are done: finite extensions of `ℚ_p`, and the Gauss extension to `ℚ_p(X)`, which is [not a p-valuation](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/PValuation/GaussExtension.html#Valuation.not_isPValuation_gaussRatFunc). For `ℚ` with `ℤ_(p)`, only the count `#(ℤ_(p)/p) = p` is in place. Still missing from 0.1 are formally p-adic fields and the type-`(e, f)` predicate with its characterization. Nothing realizes 0.2, the coarse valuation and core field. In 0.3, the henselization statement is done and the discrete case of the extension formulas is done. The initial-index formulation, Lemmas 2.8–2.9 over non-discrete bases and the basic criterion are not done.

**Layer 1** is partial only through the Teichmüller step of Lemma 3.5. `IsPadicallyClosed`, the characterization, p-adic closures, radical structure and the embedding theorems are absent.

**Layers 2–7** are untouched: the embedding theorem, model theory, quantifier elimination, the Kochen operator, function fields and Galois groups.

## The frontier

- **The type-`(e, f)` predicate** — define `IsPValuationOfType p e f V` and prove that it is equivalent to `|p| < 1`, at most `e` values in `[|p|, 1)`, and `x^(p^f) = x` on the residue field. The counting API already supplies the ingredients. Layer 5's Kochen operator needs this.
- **The coarse valuation and core field (0.2)** — coarsen by the convex subgroup generated by `|p|`, and show that the core field is p-valued with the same `e`, `f` and `d`. This depends on the coarsening that AxKochenErshov and LocalFieldsRamificationPartII §5.1 supply.
- **The basic criterion (Cor. 2.10)** — extend the discrete-base extension results to arbitrary henselian p-valued bases: `[L : K] = [Γ_L : Γ_K]·[k_L : k_K]` and the criterion on the coarse value groups. This needs 0.2.
- **p-adically closed fields (1.1)** — define `IsPadicallyClosed` and prove the characterization as henselian with a `ℤ`-group as value group. `IsPresburgerGroup` is already in the tree ([`TauCeti.IsPresburgerGroup`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Group/Presburger.html#TauCeti.IsPresburgerGroup)). Once the definition exists, finite extensions of `ℚ_p` should follow from the p-rank result above together with completeness.
- **The rest of Lemma 3.5** — the Eisenstein prime-element step and the radical-lifting step, which build on the Teichmüller representatives now available.
