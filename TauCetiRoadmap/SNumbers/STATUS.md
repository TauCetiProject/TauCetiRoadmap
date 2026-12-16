<!--tauceti-status:v1 {"roadmap":"SNumbers","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6","ts":"2026-12-14T14:53:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Part A","state":"done"},{"id":"Part B","state":"done"},{"id":"Part C","remaining":"duality SN-C13–C15, the Additive/Multiplicative predicates SN-C16, Hilbert additivity SN-C19 and the Bernstein counterexamples SN-C20–C22","state":"partial"},{"id":"Part D","state":"done"},{"id":"Part E","remaining":"SN-E02, E05, E06 (identities and diagonals across exponents), the ℓ₁ → ℓ∞ inclusion E08–E12, and the ℓ₁^m identity E13–E14","state":"partial"}],"readme_sha":"dc9f4f51f3dc11bad12c5e463e7fb9690d27f9613741b09b9211937cd270d0fe","roadmap":"SNumbers","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6"}-->
# Status: SNumbers

This file documents the status of the SNumbers roadmap up until `12b6876` (2026-12-14T14:53:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Parts A, B and D are done. Part C is done apart from duality and the index-law packaging: both projection bounds and the maximal difference theorem with all its corollaries are proved. Part E has only its first examples. The `ℓ₁ → ℓ∞` inclusion and the `ℓ₁^m` identity have not begun.

### Named results

- **The maximal difference theorem** — over ℝ or ℂ, [`aₙ(T) ≤ e (n+1) hₙ(T)`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/SNumbers/MaxDifference.html#ContinuousLinearMap.singularValue_le_exp_mul_hilbertNumber) for every operator between normed spaces. It is deduced from a [sharp form](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/SNumbers/MaxDifference.html#ContinuousLinearMap.singularValue_le_pow_div_pow_mul_hilbertNumber) with factor `(n+1)^{n+1}/nⁿ` (TauCeti#42766).
- **Equivalence of all s-number sequences** — over ℝ or ℂ, [any two s-number sequences satisfy `sₙ ≤ e (n+1) tₙ`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/SNumbers/Comparison.html#TauCeti.SNumbers.IsSNumberSequence.le_exp_mul). In particular [`max (cₙ, dₙ) ≤ e (n+1) bₙ`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/SNumbers/Comparison.html#ContinuousLinearMap.max_gelfandNumber_kolmogorovNumber_le), the comparison behind the Mityagin–Henkin conjecture.
- **Entropy numbers dominate s-numbers** — [every s-number sequence is at most `2e (n+1)` times the entropy numbers](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/SNumbers/Entropy/Comparison.html#TauCeti.SNumbers.IsSNumberSequence.le_two_exp_mul_entropyNumber). This combines the equivalence above with `hₙ ≤ 2 eₙ`.
- **The projection bounds** — over ℝ or ℂ and without completeness assumptions, [`aₙ ≤ (1 + √n) min (cₙ, dₙ)`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/SNumbers/Projection.html#ContinuousLinearMap.singularValue_le_sqrt_mul_min_gelfandNumber_kolmogorovNumber).
- **Uniqueness of s-numbers on Hilbert spaces** — between inner product spaces, [every s-number sequence equals the approximation numbers](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/SNumbers/Uniqueness.html#TauCeti.SNumbers.IsSNumberSequence.eq_singularValue). Together with the extremal bounds, this gives the sandwich `hₙ ≤ sₙ ≤ aₙ`.

### Notable definitions and infrastructure

- **Pietsch's axioms and their strict form**: [`IsSNumberSequence`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/SNumbers/Basic.html#TauCeti.SNumbers.IsSNumberSequence) and [`IsStrictSNumberSequence`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/SNumbers/Basic.html#TauCeti.SNumbers.IsStrictSNumberSequence). Every comparison theorem is stated against them, so each one applies at once to any new sequence that satisfies the axioms.
- **The determinant quantities** [`Δₙ`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/SNumbers/MaxDifference.html#ContinuousLinearMap.detNumber): the supremum of `|det (B T A)|` over contractions through `ℓ₂ⁿ`. The maximal difference theorem comes from cancelling their two recursions against each other.
- **Metric injections and surjections** ([`IsMetricInjection`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/MetricMaps.html#ContinuousLinearMap.IsMetricInjection), [`IsMetricSurjection`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/MetricMaps.html#ContinuousLinearMap.IsMetricSurjection)), which are behind Pietsch's lifting identity for the Kolmogorov numbers and the minimality of the Bernstein numbers among injective strict s-numbers.

### Roadmap coverage

**Parts A, B and D are done.** Part D now includes `SN-D14`, its last milestone, alongside the entropy-number calculus and the compactness criterion. **Part C is partial.** Milestone C1 (`SN-C01`–`SN-C03`) and Milestone C2 (`SN-C04`–`SN-C12`) are done. Milestone C3 (duality, `SN-C13`–`SN-C15`) is untouched. In Milestone C4, the mixed-index laws of `SN-C17`/`SN-C18` exist as inequalities, but the `Additive`/`Multiplicative` predicates of `SN-C16` do not. The Hilbert numbers have only a perturbative triangle bound, not the additivity of `SN-C19`, and the Bernstein counterexamples `SN-C20`–`SN-C22` are absent. **Part E is partial.** It has the norm of `id : ℓ_q^m → ℓ_p^m`, strict sequences on `ℓ_p^m`, same-exponent diagonal operators and sign averaging (`SN-E01`, `E03`, `E04`, `E07`). The tree index has no declarations for `SN-E02`, `E05`, `E06` or `E08`–`E14`.

## The frontier

- **Duality** (`SN-C13`–`SN-C15`) — `dₙ(T') = cₙ(T)`, `cₙ(T') ≤ dₙ(T)`, and equality for compact `T`. The prerequisites the roadmap names are all in the tree index, including the annihilator–dual isometries, the norm of the dual operator and [the principle of local reflexivity](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/Dual/LocalReflexivity.html#LinearIsometry.exists_continuousLinearMap_of_doubleDual). Nothing blocks it.
- **Index laws** (`SN-C16`, `SN-C19`) — package the existing mixed-index inequalities for `aₙ`, `cₙ` and `dₙ` as the `Additive`/`Multiplicative` predicates, and prove `h_{m+n}(S + T) ≤ h_m(S) + h_n(T)`.
- **Bernstein counterexamples** (`SN-C20`–`SN-C22`) — the `ℓ₂^N`/`ℓ∞^N` Bernstein estimates come first. The non-multiplicativity and non-additivity examples on `ℓ₂³` and `ℓ₂⁷¹ × ℓ∞⁷¹` follow from them.
- **The inclusion `ℓ₁ → ℓ∞`** (`SN-E08`–`SN-E12`) — `cₙ(I) ≥ 1/2` and `hₙ(I) = 1/(n+1)`, showing that the factor `n+1` in the maximal difference theorem has the right order. Sign averaging is already in place.
- **Identities and diagonal operators across exponents** (`SN-E02`, `SN-E05`, `SN-E06`), and the `ℓ₁^m` identity that shows the Hilbert numbers are not multiplicative (`SN-E13`, `SN-E14`).
