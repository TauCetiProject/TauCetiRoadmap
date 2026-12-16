# Progress log: DefectOfValuedFields

An append-only record of what landed on the DefectOfValuedFields roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"9ec926ac2f022ec6e72af9fa61715f3fe9c7f851","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#15740"],"roadmap":"DefectOfValuedFields","to_sha":"c3634970602cfda496efbee292a0eebe0784534c"}-->
## DefectOfValuedFields: 2026-12-15 to 2026-12-15 (`9ec926a` to `c363497`)

This first window adds one piece of the roadmap's first layer: in an algebraic extension of valued fields, both invariants that the defect will be measured against are controlled (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/15740). The value-group quotient `Γ_L/Γ_K` is a torsion group ([`isMulTorsion_quotient_valueGroup`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Ramification/Idx.html#Valuation.isMulTorsion_quotient_valueGroup)), since the value of an algebraic element has finite order modulo the base value group ([`isOfFinOrder_mk_valueGroup_of_isAlgebraic`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Ramification/Idx.html#Valuation.isOfFinOrder_mk_valueGroup_of_isAlgebraic)). The residue field extension is algebraic, recorded as an [instance](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Ramification/FundamentalInequality.html#Valuation.HasExtension.isAlgebraic_residueField) and built from the elementwise statement that [residues of algebraic elements are algebraic](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Ramification/FundamentalInequality.html#Valuation.HasExtension.isAlgebraic_residue).

Together with results already in the tree, this covers most of the first section of Layer 0. Those results are the value-group ramification index, its multiplicativity in towers, its agreement with the local-field and discrete-valuation indices, and the single-prolongation bound `e·f ≤ [L : K]`. Work has not yet begun on the initial index, valuation bases or the defect itself.
