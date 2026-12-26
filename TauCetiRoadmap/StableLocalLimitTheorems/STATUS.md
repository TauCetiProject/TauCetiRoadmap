<!--tauceti-status:v1 {"roadmap":"StableLocalLimitTheorems","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267","ts":"2026-12-25T09:01:30Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"state localLimit_stable_lattice under (DA) alone, combining localLimit_lattice_of_tendstoInDistribution with tendsto_norming_atTop and exists_norm_charFun_pow_le_exp","state":"partial"},{"id":"Layer 3","remaining":"Stone's nonlattice theorem localLimit_stable_nonlattice; the nonlattice bound and the Pólya law are available","state":"untouched"},{"id":"Layer 4","remaining":"unconditional localLimit_firstHit (4.2) once 2.1 is stated, and the stable BGW tree-size example (4.3)","state":"partial"}],"readme_sha":"ac64c42632a51db34a963c50318dbcd16640128bbd84f74aa6fd2046d655ad0f","roadmap":"StableLocalLimitTheorems","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267"}-->
# Status: StableLocalLimitTheorems

This file documents the status of the StableLocalLimitTheorems roadmap up until `faa3720` (2026-12-25T09:01:30Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the setting, is done. Gnedenko's lattice theorem is proved under an integrable-domination hypothesis that Layer 1 now supplies, and outright for normal attraction, but it is not yet stated under the domain-of-attraction hypothesis alone. The uniform bound is done. The first-passage estimate is reduced to a lattice local limit theorem and proved in the Gaussian case. Stone's nonlattice theorem has not begun.

### Named results

- **The lattice local limit theorem with a general norming** — for integer summands of maximal span `d` with `(Sₙ − bₙ)/aₙ → ν`, `aₙ → ∞` and `|φ(t/aₙ)|ⁿ` dominated by an integrable function on `|t| ≤ δ aₙ`, `(aₙ/d) P(Sₙ = k) − g((k − bₙ)/aₙ) → 0` uniformly over admissible `k`, with `g = charFunDensity ν` ([`localLimit_lattice_of_tendstoInDistribution`](https://taucetiproject.org/docs/TauCeti/Probability/LocalLimit/Norming.html#ProbabilityTheory.iIndepFun.localLimit_lattice_of_tendstoInDistribution)).
- **Gnedenko's theorem under normal attraction** — if the characteristic function of an integer law of span `d` agrees with that of `stableMeasure α β s m` up to `o(|t|^α)`, the lattice local limit theorem holds with norming `n^(1/α)` and explicit stable centering ([`localLimit_lattice_of_isLittleO_sub_charFun_stableMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/LocalLimit/Stable/NormalAttraction.html#ProbabilityTheory.iIndepFun.localLimit_lattice_of_isLittleO_sub_charFun_stableMeasure)).
- **The uniform bound** — under the domain-of-attraction hypothesis, lattice or not, `|aₙ| P(x ≤ Sₙ ≤ x + h) ≤ C(1 + h)` for all `n`, `x` and `h ≥ 0`, which is uniform in `h` as well ([`exists_abs_mul_measureReal_Icc_le`](https://taucetiproject.org/docs/TauCeti/Probability/LocalLimit/UniformBound.html#ProbabilityTheory.iIndepFun.exists_abs_mul_measureReal_Icc_le)).
- **Every norming is regularly varying** — `aₙ = n^(1/α) L(n)` for `n ≥ 1`, with `L` measurable and slowly varying, for every norming and centering ([`exists_isRegularlyVarying_zero_norming`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/DomainOfAttraction/Norming.html#ProbabilityTheory.iIndepFun.exists_isRegularlyVarying_zero_norming)).
- **The characteristic function at the scale `aₙ`** — for every `θ < 1`, `|φ(t/aₙ)|ⁿ ≤ exp(−c|t|^(θα))` on `1 ≤ |t| ≤ δ|aₙ|` for large `n`. This is stronger than the exponent `α/2` the roadmap asked for ([`exists_norm_charFun_pow_le_exp`](https://taucetiproject.org/docs/TauCeti/Probability/LocalLimit/Stable/CharFun.html#ProbabilityTheory.iIndepFun.exists_norm_charFun_pow_le_exp)).

### Notable definitions and infrastructure

- **Maximal span `d`** ([`HasMaximalSpan`](https://taucetiproject.org/docs/TauCeti/Probability/LocalLimit/MaximalSpan/Basic.html#MeasureTheory.Measure.HasMaximalSpan)), with the reduction to span one, is the lattice hypothesis of every lattice statement here.
- **The stable centering constants** ([`stableCentering`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Stable/Sum.html#TauCeti.Probability.stableCentering)), logarithmic at `α = 1`, make the stability relation explicit. They are what lets [normal attraction](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Stable/NormalAttraction.html#ProbabilityTheory.iIndepFun.tendstoInDistribution_of_isLittleO_sub_charFun_stableMeasure) be stated with a concrete centering.
- **The first-passage transfer** ([`localLimit_firstHit_of_localLimit`](https://taucetiproject.org/docs/TauCeti/Probability/LocalLimit/FirstHit.html#ProbabilityTheory.iIndepFun.localLimit_firstHit_of_localLimit)) uses the hitting-time theorem to turn a lattice local limit theorem for a left-continuous walk into the estimate `|(aₙ/d) n P(τₖ = n) − k g((−k − bₙ)/aₙ)| ≤ εk`.

### Roadmap coverage

Layer 1 is done. 1.1 and 1.4 (Potter's bounds) were done earlier. 1.2 is [`exists_eq_stableMeasure_of_tendstoInDistribution`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Stable/Classification.html#ProbabilityTheory.iIndepFun.exists_eq_stableMeasure_of_tendstoInDistribution), which says the limit is `stableMeasure α β s m` with `0 < α ≤ 2`, `|β| ≤ 1` and `s > 0`. 1.3 and 1.5 are the results above, together with [`tendsto_norming_atTop`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/DomainOfAttraction/Norming.html#ProbabilityTheory.iIndepFun.tendsto_norming_atTop).

Layer 2 is partial. The general-norming theorem has hypotheses that 1.3 and 1.5 supply, but the index holds no `localLimit_stable_lattice` or equivalent that assumes the domain-of-attraction hypothesis alone.

Layer 3 is untouched. The index has no nonlattice local limit theorem, although its suppliers are present: the [nonlattice bound](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/CharacteristicFunction/Lattice/Law.html#MeasureTheory.Measure.exists_lt_one_norm_charFun_le_of_not_isLatticeLaw) and the [Pólya law](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Polya.html#TauCeti.Probability.polyaMeasure).

Layer 4 is partial. 4.1 is done. 4.2 is proved conditionally on a lattice local limit theorem, and unconditionally only at the scale `√n` ([`localLimit_firstHit_gaussianPDFReal`](https://taucetiproject.org/docs/TauCeti/Probability/LocalLimit/FirstHit.html#ProbabilityTheory.iIndepFun.localLimit_firstHit_gaussianPDFReal)). The stable tree-size example of 4.3 is absent; only the finite-variance size asymptotics are in the index.

## The frontier

- **Gnedenko's theorem in a stable domain (2.1).** What remains is to assemble the theorem. `tendsto_norming_atTop` gives `aₙ → ∞`, and `exists_norm_charFun_pow_le_exp` together with `|φ| ≤ 1` on `|t| ≤ 1` gives the integrable dominating function. Feeding both into `localLimit_lattice_of_tendstoInDistribution` gives `localLimit_stable_lattice`.
- **First passage in a stable domain (4.2).** Once 2.1 is stated, `localLimit_firstHit_of_localLimit` gives `localLimit_firstHit` directly. Its recorded consequences for fixed `k` and for `k ≤ A aₙ` are already proved under the same conditional hypothesis.
- **The size of a BGW tree in a stable domain (4.3).** After 4.2, apply it at `k = 1` through the tree-to-walk identity [`natCast_mul_bgwLaw_vertexCount`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/VertexCount.html#MeasureTheory.Measure.natCast_mul_bgwLaw_vertexCount) and the span [`offspringSpan`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Kernel.html#MeasureTheory.Measure.offspringSpan).
- **Stone's nonlattice theorem (3.1).** Layer 1 and the suppliers are in place. The route is the smoothing argument: a Pólya kernel with a continuous density, the passage from smoothed expectations to intervals, and Riemann–Lebesgue for `y = ±∞`. None of it has been written.
