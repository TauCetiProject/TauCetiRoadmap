<!--tauceti-status:v1 {"roadmap":"SNumbers","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Part A","state":"done"},{"id":"Part B","state":"done"},{"id":"Part C","remaining":"stating the Gelfand and Kolmogorov index laws as IsAdditive/IsMultiplicative instances (SN-C17, SN-C18); the inequalities themselves are proved","state":"partial"},{"id":"Part D","state":"done"},{"id":"Part E","remaining":"Milestone E3: Hilbert numbers of the identity of ℓ₁^m and non-strictness (SN-E13), and non-multiplicativity of the Hilbert numbers (SN-E14)","state":"partial"}],"readme_sha":"dc9f4f51f3dc11bad12c5e463e7fb9690d27f9613741b09b9211937cd270d0fe","roadmap":"SNumbers","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: SNumbers

This file documents the status of the SNumbers roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Parts A, B and D are done. Part C is done except that the Gelfand and Kolmogorov index laws have not been stated as instances of the index-law predicates. Part E is done except for its last milestone, the Hilbert numbers of the identity of `ℓ₁^m` (`SN-E13`, `SN-E14`), which has not begun.

### Named results

- **The maximal difference theorem**: over ℝ or ℂ, [`aₙ(T) ≤ e (n+1) hₙ(T)`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/SNumbers/MaxDifference.html#ContinuousLinearMap.singularValue_le_exp_mul_hilbertNumber) for every operator between normed spaces. [It is sharp in order](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/SNumbers/InclusionL1Linfty.html#ContinuousLinearMap.exists_mul_hilbertNumber_lt_singularValue_inclusion): the inclusion `ℓ₁ → ℓ∞` violates any bound with a factor of order `o(n)`.
- **Equivalence of all s-number sequences**: over ℝ or ℂ, [any two s-number sequences satisfy `sₙ ≤ e (n+1) tₙ`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/SNumbers/Comparison.html#TauCeti.SNumbers.IsSNumberSequence.le_exp_mul). This includes the Mityagin–Henkin comparison `max (cₙ, dₙ) ≤ e (n+1) bₙ` and, through `hₙ ≤ 2 eₙ`, the comparison of every s-number sequence with the entropy numbers.
- **Uniqueness of s-numbers on Hilbert spaces**: between inner product spaces, [every s-number sequence equals the approximation numbers](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/SNumbers/Uniqueness.html#TauCeti.SNumbers.IsSNumberSequence.eq_singularValue).
- **Duality of Gelfand and Kolmogorov numbers**: over ℝ or ℂ, [`dₙ(T') = cₙ(T)`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/SNumbers/Duality.html#ContinuousLinearMap.kolmogorovNumber_precomp) for every operator, and [`cₙ(T') = dₙ(T)` for compact `T`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/SNumbers/Duality.html#ContinuousLinearMap.gelfandNumber_precomp_of_isCompactOperator).
- **The s-numbers of the inclusion `ℓ₁ → ℓ∞`**: on an infinite index type, [`hₙ = 1/(n+1)`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/SNumbers/InclusionL1Linfty.html#ContinuousLinearMap.hilbertNumber_inclusion_l1_linfty) while [`cₙ ≥ 1/2`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/SNumbers/InclusionL1Linfty.html#ContinuousLinearMap.half_le_gelfandNumber_inclusion). So the sandwich `hₙ ≤ sₙ ≤ aₙ` can be strict by a factor of order `n`.

### Notable definitions and infrastructure

- **Pietsch's axioms and their strict form**, [`IsSNumberSequence`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/SNumbers/Basic.html#TauCeti.SNumbers.IsSNumberSequence) and [`IsStrictSNumberSequence`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/SNumbers/Basic.html#TauCeti.SNumbers.IsStrictSNumberSequence). Every comparison theorem is stated against them, so it applies at once to any sequence that satisfies them.
- **The index-law predicates** [`IsAdditive`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/SNumbers/IndexLaws.html#TauCeti.SNumbers.IsAdditive) and [`IsMultiplicative`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/SNumbers/IndexLaws.html#TauCeti.SNumbers.IsMultiplicative). They reduce the perturbation and ideal axioms to mixed-index laws. The approximation numbers and [the Hilbert numbers](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/SNumbers/Hilbert.html#TauCeti.SNumbers.isAdditive_hilbert) are additive, and the Bernstein counterexamples are stated against these predicates.
- **Pietsch's formula for diagonal operators**, [`aₙ(D_σ : ℓ_q^m → ℓ_p^m)`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/SNumbers/PiLpDiagonal.html#TauCeti.singularValue_matrixCLM_diagonal_fin) as an `ℓ^r` tail of `σ` for `p ≤ q`. It gives the exact s-numbers of the test operators of Part E, the identities between `ℓ_p^m` spaces included.

### Roadmap coverage

**Parts A, B and D are done.**

**Part C is partial.** The projection bounds (C1), the maximal difference theorem and its corollaries (C2) and duality including the compact case (C3) are all done. In the index laws (C4), the predicates, the additivity of the Hilbert numbers and the Bernstein estimates and counterexamples (`SN-C20`–`SN-C22`) are done. For `SN-C17` and `SN-C18`, the Gelfand and Kolmogorov mixed-index inequalities are proved, [`c_{m+n}(S + T) ≤ cₘ(S) + cₙ(T)`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/SNumbers/Gelfand.html#ContinuousLinearMap.gelfandNumber_add_index_le) and its companions. However, the tree index has no declarations stating them as `IsAdditive` or `IsMultiplicative` instances.

**Part E is partial.** Milestone E1 (identities and diagonal operators between `ℓ_p^m` spaces) and Milestone E2 (the inclusion `ℓ₁ → ℓ∞`, `SN-E07`–`SN-E12`) are done. Milestone E3 has nothing in the tree index: no Hilbert-number bounds for the identity of `ℓ₁^m`, no proof that the Hilbert numbers are not strict, and no proof that they are not multiplicative.

## The frontier

- **Gelfand and Kolmogorov index laws as instances** (`SN-C17`, `SN-C18`): the inequalities exist, so only stating them as `IsAdditive` and `IsMultiplicative` remains. That would finish Part C.
- **Hilbert numbers of the identity of `ℓ₁^m`** (`SN-E13`): the bounds `(n+1)^{-1/2} ≤ hₙ ≤ κ_𝕜 (n+1)^{-1/2}`, and from them that the Hilbert numbers are not strict. The upper bound's main input, [Grothendieck's theorem](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/AbsolutelySumming/Grothendieck.html#ContinuousLinearMap.summingENorm_one_le_ofReal_sixteen_mul_norm) `π₁(T) ≤ 16 ‖T‖` on `L¹`, is already in the tree. So is the Ky Fan bound for Hilbert–Schmidt composites that `ℓ₁ → ℓ∞` used.
- **The Hilbert numbers are not multiplicative** (`SN-E14`): a short consequence of `SN-E13` and the predicate `IsMultiplicative`. Its only prerequisite is `SN-E13`.
