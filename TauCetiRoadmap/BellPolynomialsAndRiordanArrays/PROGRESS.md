# Progress log: BellPolynomialsAndRiordanArrays

An append-only record of what landed on the BellPolynomialsAndRiordanArrays roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"5e78ddf99086e9aff02efe585266b6ee8d93612d","prs":[61303],"roadmap":"BellPolynomialsAndRiordanArrays","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
## BellPolynomialsAndRiordanArrays: 2026-12-18 to 2026-12-19 (`5e78ddf` to `9c8134d`)

The roadmap opened with a single pull request (TauCeti#61303) that proves its first three layers, the whole Riordan-array half. The headline is [Rogers' theorem](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/RiordanArray/ASequence.html#TauCeti.exists_toMatrix_eq_iff_exists_aSequence): a lower triangular matrix with unit diagonal is a Riordan array exactly when it has an `A`-sequence. Beside it are the [uniqueness of the `Z`-sequence](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/RiordanArray/ASequence.html#TauCeti.existsUnique_zSequence) and, for a group element, the identities `h = t A(h)`, `A = t/h̄` and [`d (1 − t Z(h)) = d(0)`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/RiordanArray/ASequence.html#TauCeti.RiordanGroup.d_mul_one_sub_X_mul_subst).

Underneath sit the [Riordan array](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/RiordanArray/Basic.html#TauCeti.riordanArray) `(d, h)`, with [the fundamental theorem](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/RiordanArray/Basic.html#TauCeti.sum_riordanArray_mul_coeff) `∑ₖ d_{n,k} aₖ = [tⁿ] d A(h)`, the product law and Pascal's triangle. Above them sits the [Riordan group](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/RiordanArray/Group.html#TauCeti.RiordanGroup), built as a semidirect product of the units of `R⟦t⟧` by the opposite of the composition group of formal coordinates. The group has the explicit inverse `(1/d(h̄), h̄)`, a faithful matrix representation, and [truncations](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/RiordanArray/Group.html#TauCeti.RiordanGroup.submatrix_toMatrix_mul) to `N × N` blocks that multiply as the group does. The Appell, Lagrange and Bell subgroups come with it: the Appell subgroup is normal, the Lagrange subgroup is isomorphic to the composition group, and every element factors as Appell times Lagrange and as Appell times Bell.

Nothing has landed yet for the Bell-polynomial half: partial and complete Bell polynomials, Faà di Bruno, the moment–cumulant formula and exponential Riordan arrays are all still to come.
