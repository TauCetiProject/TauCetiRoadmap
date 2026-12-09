<!--tauceti-status:v1 {"roadmap":"CompactOperators","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"the §1.7 check that diag(p^i X^i) over the Tate algebra Q_p{X} specialises at X = 0 to determinant 1 - T","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the unit-root part M_(=0) of §4.5 and its equality with M_(≤0) when the operator norm is at most one","state":"partial"}],"readme_sha":"c19874a6f722dc05223afe0804e00e846c6f82c7e7f433bb306fc105c5e0ba0b","roadmap":"CompactOperators","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: CompactOperators

This file documents the status of the CompactOperators roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0, 2 and 3 are done: the compactness comparisons, determinants, resolvent, spectrum, both kinds of spectral projector and Coleman's spectral mapping theorem. Layer 1 now transports determinants through completed base change on (Pr) modules, and Layer 4 has its finite-slope projectors. Each lacks one item: in Layer 1 a single base-change check, in Layer 4 the unit-root part `M_(=0)`.

### Named results

- **The Riesz–Coleman decomposition** — if `H_u = QS` with `Q` a polynomial, `Q(0) = 1`, unit leading coefficient and `S` entire and coprime to `Q`, then a row-compact `u` has a unique projector splitting off `ker Q*(u)`, finite projective of constant rank `deg Q` with Fredholm series `Q`, while the complement carries `S`. This holds on model spaces ([`isRieszColemanProjection_rieszColemanProjection`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/Nonarchimedean/RieszColeman/Decomposition.html#ContinuousLinearMap.IsRowCompact.isRieszColemanProjection_rieszColemanProjection)) and on (Pr) modules ([`exists_isRieszColemanProjection`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/Nonarchimedean/RieszColeman/PrModule.html#ContinuousLinearMap.IsPrCompact.exists_isRieszColemanProjection)).
- **The finite-slope decomposition** — over a complete ultrametric field, a (Pr)-compact `u` splits off a finite-dimensional summand `M_(≤h)` carrying the slopes at most `h`. These summands are nested in `h` and split into pure-slope pieces ([`exists_isRieszColemanProjection_finiteSlope`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/Nonarchimedean/RieszColeman/FiniteSlope.html#ContinuousLinearMap.IsPrCompact.exists_isRieszColemanProjection_finiteSlope)).
- **Slopes are valuations of eigenvalues** — over a complete algebraically closed field, the multiplicity of a slope of the Fredholm polygon is the total algebraic multiplicity of the eigenvalues of that valuation ([`newtonSlopeMultiplicity_charPowerSeries_eq_finsum_finrank`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/Nonarchimedean/Slopes.html#ContinuousLinearMap.IsPrCompact.newtonSlopeMultiplicity_charPowerSeries_eq_finsum_finrank)).
- **Coleman's spectral mapping theorem** — for row-compact `u` and entire `B` with `B(0) = 0`, the Fredholm series of `B(u)` is Coleman's transform of `H_u` ([`charPowerSeries_eq_colemanDEntire`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/Nonarchimedean/FunctionalCalculus.html#ContinuousLinearMap.IsRowCompact.charPowerSeries_eq_colemanDEntire)).
- **The invertibility criterion** — `1 − au` is invertible exactly when `H_u(a)` is a unit ([`isUnit_one_sub_smul_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/Nonarchimedean/Spectrum.html#ContinuousLinearMap.IsRowCompact.isUnit_one_sub_smul_iff)), and over a field `1 − u` is Fredholm of index zero for every completely continuous `u` ([`isFredholm_one_sub`](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/CompletelyContinuous.html#ContinuousLinearMap.IsCompletelyContinuous.isFredholm_one_sub)).

### Notable definitions and infrastructure

- **Row compactness** ([`IsRowCompact`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/RowCompact.html#ContinuousLinearMap.IsRowCompact)) is the working notion of compact operator. It agrees with complete continuity on `c₀` model spaces, and its idempotents have finite projective range, which is what makes every spectral summand finite.
- **Riesz–Coleman projections** ([`IsRieszColemanProjection`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/Nonarchimedean/RieszColeman/Basic.html#ContinuousLinearMap.IsRieszColemanProjection)) are the single interface behind every spectral summand: good zeros, coprime factors and slope cutoffs alike. They commute with everything commuting with `u`, and they pass through retracts and base change.
- **Completed base change of operators** ([`completedBaseChange`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/Nonarchimedean/PrModule/BaseChange.html#ContinuousLinearMap.completedBaseChange)) extends a map on a (Pr) module to `S ⊗̂_R M`, with no flatness or common ground field required. Fredholm series [transport along it](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/Nonarchimedean/PrModule/BaseChange.html#ContinuousLinearMap.IsPrCompact.charPowerSeries_completedBaseChange).

### Roadmap coverage

**Layers 2 and 3** are done. **Layer 0** is now done as well. The revised §0.1 asks for lattice norms instead of a Huber comparison, and the source has the scalar lattice gauges, the discrete-rounding bounds, the lattice criterion for complete continuity and the trivial-norm check. The finite-chart radius improvement of §0.3 also landed. **Layer 1** is done except for one check in §1.7. The abstract transport is in place: identity and composition laws, retract transport, polynomial factors, spectral projectors and the `ℚ_p × 𝔽_p((t))` example. The `ℚ_p⟨X⟩` specialisation check of `diag(pⁱXⁱ)` was not located. **Layer 4** is partial. §§4.1–4.4 are done, and §4.4 now includes the exact case from dominant minors. In §4.5, finite summands are identified with `M_(≤h)`, but the unit-root part has not been located.

## The frontier

- **The unit-root part (§4.5)**: define `M_(=0)`, prove that it equals `M_(≤0)` when `‖u‖ ≤ 1`, and run the `diag(p^(−1), 1, p, …)` check showing that the two differ without the norm bound. All the inputs from §4.3 are now available.
- **Specialisation check (§1.7)**: over `ℚ_p⟨X⟩`, show that `diag(pⁱXⁱ)` has determinant `∏ (1 − pⁱXⁱT)` and specialises at `X = 0` to `1 − T`.
- **Finite-slope checks (§4.3)**: confirm the `diag(pⁱ)` example, where `M_(≤h)` is spanned by the `eᵢ` with `i ≤ h`. It was not checked here whether this has been written down.
