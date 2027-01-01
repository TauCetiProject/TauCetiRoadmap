<!--tauceti-status:v1 {"roadmap":"RenewalTheoryInInfiniteMean","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the lattice and nonlattice strong renewal theorems (§§4.1, 4.2) and the local arcsine law (§4.3); they need the stable local limit theorems","state":"partial"}],"readme_sha":"52bf81498924a7d9ff6a2725e30e977f3e1317e5f68fe98471ca75373ed714c2","roadmap":"RenewalTheoryInInfiniteMean","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: RenewalTheoryInInfiniteMean

This file documents the status of the RenewalTheoryInInfiniteMean roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 2 and 3 are done: the Abelian estimate, the stable limit of the sums, the integrated renewal theorem, the Dynkin–Lamperti theorem with the generalized arcsine law, the local large deviation bound and the small-index estimate are all proved. Layer 4 is genuinely partial. Its three theorems are not proved: the strong renewal theorem, lattice and nonlattice, and the local arcsine law. Only two pieces of the route are in place, and the strong renewal asymptotic is checked for the Sibuya laws.

### Named results

- **The integrated renewal theorem** — if the gap tail `F̄` is regularly varying with index `−α`, `α < 1`, then `U([0, x]) F̄(x) → 1/(Γ(1 + α) Γ(1 − α))`, the growth rate of the renewal function in infinite mean ([`MeasureTheory.Measure.tendsto_renewalMeasure_real_Iic_mul_tailFn`](https://taucetiproject.org/docs/TauCeti/Probability/Renewal/Integrated.html#MeasureTheory.Measure.tendsto_renewalMeasure_real_Iic_mul_tailFn)).
- **The stable limit of the sums** — a quantile norming `n F̄(aₙ) → 1` exists, and `Sₙ/aₙ` converges in distribution, without centering, to the law with Laplace transform `exp(−Γ(1 − α) λ^α)` ([`TauCeti.Probability.exists_norming_tendstoInDistribution`](https://taucetiproject.org/docs/TauCeti/Probability/Renewal/StableLimit.html#TauCeti.Probability.exists_norming_tendstoInDistribution)).
- **The Dynkin–Lamperti theorem** — `P(G_t ≤ s t, R_t > v t) → (sin πα/π) ∫₀ˢ w^(α−1) (1 + v − w)^(−α) dw`, the joint limit law of the last renewal and the excess ([`TauCeti.Probability.tendsto_measureReal_lastRenewal_le_lt_renewalExcess`](https://taucetiproject.org/docs/TauCeti/Probability/Renewal/DynkinLamperti.html#TauCeti.Probability.tendsto_measureReal_lastRenewal_le_lt_renewalExcess)).
- **The generalized arcsine law** — `G_t/t` converges in distribution to the Beta law `B(α, 1 − α)`, and at `α = 1/2` to the arcsine law ([`TauCeti.Probability.tendstoInDistribution_lastRenewal_div`](https://taucetiproject.org/docs/TauCeti/Probability/Renewal/DynkinLamperti.html#TauCeti.Probability.tendstoInDistribution_lastRenewal_div)).
- **The local large deviation bound of Caravenna–Doney** — for a quantile norming, `F^{∗n}([x, x + h]) ≤ C n F̄(x)/aₙ` for every `n` and all large `x` ([`MeasureTheory.Measure.exists_measureReal_convolutionPower_Icc_le`](https://taucetiproject.org/docs/TauCeti/Probability/Renewal/LargeDeviation.html#MeasureTheory.Measure.exists_measureReal_convolutionPower_Icc_le)).

### Notable definitions and infrastructure

- **The tail function** `x ↦ F((x, ∞))` on the real line, with its monotonicity, right-continuity and integrability. It is the object every theorem here is stated in ([`TauCeti.tailFn`](https://taucetiproject.org/docs/TauCeti/Analysis/CompletelyMonotone/Laplace/TailFunction.html#TauCeti.tailFn)).
- **The positive stable law** with transform `exp(−c λ^α)`, carried by `[0, ∞)`. It is the limit law in the stable limit theorem, defined through Tau Ceti's general stable laws ([`TauCeti.Probability.positiveStableMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Stable/Positive.html#TauCeti.Probability.positiveStableMeasure)).
- **The uniform window bound for convolution powers** — `F^{∗n}` gives every window of fixed length mass `O(1/aₙ)`. The README's route for §3.1 takes this estimate from StableLocalLimitTheorems §4.1; here it is proved directly for laws on the half-line ([`MeasureTheory.Measure.exists_mul_measureReal_convolutionPower_Icc_le`](https://taucetiproject.org/docs/TauCeti/Probability/Renewal/LargeDeviation.html#MeasureTheory.Measure.exists_mul_measureReal_convolutionPower_Icc_le)).

### Roadmap coverage

Layers 1, 2 and 3 are done, and so is the decomposition at the last renewal (§2.1), which is not a target; it is proved as [`TauCeti.Probability.measureReal_lastRenewal_le_lt_renewalExcess`](https://taucetiproject.org/docs/TauCeti/Probability/Renewal/Excess/LastRenewal.html#TauCeti.Probability.measureReal_lastRenewal_le_lt_renewalExcess). The [negligibility of small indices for `α > 1/2`](https://taucetiproject.org/docs/TauCeti/Probability/Renewal/SmallIndices.html#MeasureTheory.Measure.exists_sum_convolutionPower_Icc_le) closes Layer 3. Layer 4 is partial. The [bound on large indices](https://taucetiproject.org/docs/TauCeti/Probability/Renewal/TailSum.html#MeasureTheory.Measure.exists_mul_tsum_convolutionPower_real_Icc_le) covers the outer range of the strong renewal argument, and the Sibuya check `n U({n}) F̄(n) → sin(πα)/π` is [proved for that family](https://taucetiproject.org/docs/TauCeti/Probability/Renewal/Sibuya.html#TauCeti.Probability.tendsto_mul_renewalMeasure_map_natCast_sibuyaMeasure). A search of the tree finds no general lattice or nonlattice strong renewal theorem and no local arcsine law.

## The frontier

- **The arithmetic strong renewal theorem (§4.1).** Both outer index ranges are controlled, so what remains is the middle range and the constant. The middle range is a Riemann sum of the stable density against the lattice local limit theorem, and the constant is identified through the integrated renewal theorem. The blocker is the lattice local limit theorem in a stable domain (StableLocalLimitTheorems §2.1), which a search of the tree does not find.
- **The local arcsine law (§4.3).** It follows directly once §4.1 is proved: the [point masses of the last renewal](https://taucetiproject.org/docs/TauCeti/Probability/Renewal/Excess/LastRenewal.html#TauCeti.Probability.measureReal_lastRenewal_eq) are already in the tree, and the rest is the uniform convergence theorem.
- **The nonlattice strong renewal theorem (§4.2).** It needs Stone's nonlattice local limit theorem in a stable domain (StableLocalLimitTheorems §3.1), which is not in the tree, together with the lattice theorem for laws carried by an irrational coset. The unique ergodicity of irrational rotations that handles the coset case is available ([`TauCeti.uniquelyErgodic_add_left_of_denseRange_zsmul`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/RotationUniquelyErgodic.html#TauCeti.uniquelyErgodic_add_left_of_denseRange_zsmul)).
