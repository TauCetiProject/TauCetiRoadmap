<!--tauceti-status:v1 {"roadmap":"StableLocalLimitTheorems","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"ac64c42632a51db34a963c50318dbcd16640128bbd84f74aa6fd2046d655ad0f","roadmap":"StableLocalLimitTheorems","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: StableLocalLimitTheorems

This file documents the status of the StableLocalLimitTheorems roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer is done. Gnedenko's lattice theorem and Stone's nonlattice theorem hold in every stable domain of attraction, assuming only that the normalised sums converge to a law that is not a point mass. The setting, the uniform bound, the first-passage estimate and the stable tree-size example are all proved. Nothing the README lists as a target remains open.

### Named results

- **Gnedenko's local limit theorem in a stable domain** — for integer summands of maximal span `d` on `c + dℤ`, `(aₙ/d) P(Sₙ = k) − g((k − bₙ)/aₙ) → 0` uniformly over `k ∈ nc + dℤ`, with `g = charFunDensity ν`, for any norming and centering ([`localLimit_stable_lattice`](https://taucetiproject.org/docs/TauCeti/Probability/LocalLimit/Stable/Lattice.html#ProbabilityTheory.iIndepFun.localLimit_stable_lattice)). It comes with a [real-lattice form](https://taucetiproject.org/docs/TauCeti/Probability/LocalLimit/Stable/Lattice.html#ProbabilityTheory.iIndepFun.localLimit_stable_lattice_real).
- **Stone's local limit theorem in a stable domain** — for nonlattice real summands, `aₙ P(Sₙ ∈ [x, x + h]) − h g((x − bₙ)/aₙ) → 0`, uniformly in `x` and also in `h ∈ [0, H]`, which is more than the roadmap asked ([`localLimit_stable_nonlattice`](https://taucetiproject.org/docs/TauCeti/Probability/LocalLimit/Stable/Nonlattice.html#ProbabilityTheory.iIndepFun.localLimit_stable_nonlattice)).
- **The uniform bound** — lattice or not, `|aₙ| P(x ≤ Sₙ ≤ x + h) ≤ C(1 + h)` for all `n`, `x` and `h ≥ 0` ([`exists_abs_mul_measureReal_Icc_le`](https://taucetiproject.org/docs/TauCeti/Probability/LocalLimit/UniformBound.html#ProbabilityTheory.iIndepFun.exists_abs_mul_measureReal_Icc_le)).
- **First passage of left-continuous walks in a stable domain** — for steps at least `−1` of maximal span `d`, `|(aₙ/d) n P(τₖ = n) − k g((−k − bₙ)/aₙ)| ≤ εk` for all large `n` and admissible `k`, with the recorded forms for `k ≤ A aₙ` and for fixed `k` ([`localLimit_firstHit_of_tendstoInDistribution`](https://taucetiproject.org/docs/TauCeti/Probability/LocalLimit/Stable/FirstHit.html#ProbabilityTheory.iIndepFun.localLimit_firstHit_of_tendstoInDistribution)).
- **The size of a critical BGW tree in a stable domain** — for offspring in the domain of a stable law of index `α ∈ (1, 2]`, `P(|T| = n) ∼ d/(α Γ(1 − 1/α)) · 1/(n^(1+1/α) L(n))` along `n ≡ 1 (mod d)`, with `L` the slowly varying factor of the norming and infinite variance allowed at `α = 2` ([`exists_isEquivalent_bgwLaw_vertexCount_of_isInDomainOfAttraction`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/LocalLimit/DomainOfAttraction.html#ProbabilityTheory.iIndepFun.exists_isEquivalent_bgwLaw_vertexCount_of_isInDomainOfAttraction)).

### Notable definitions and infrastructure

- **Maximal span `d`** ([`HasMaximalSpan`](https://taucetiproject.org/docs/TauCeti/Probability/LocalLimit/MaximalSpan/Basic.html#MeasureTheory.Measure.HasMaximalSpan)), with its reduction to span one, is the lattice hypothesis of every lattice statement here.
- **Every norming is regularly varying** ([`exists_isRegularlyVarying_zero_norming`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/DomainOfAttraction/Norming.html#ProbabilityTheory.iIndepFun.exists_isRegularlyVarying_zero_norming)): `aₙ = n^(1/α) L(n)` whatever the centering. Together with Potter's bounds and [the characteristic-function bound at the scale `aₙ`](https://taucetiproject.org/docs/TauCeti/Probability/LocalLimit/Stable/CharFun.html#ProbabilityTheory.iIndepFun.exists_norm_charFun_pow_le_exp), it replaces the Gaussian Taylor bound of the finite-variance proofs.
- **Esseen's concentration inequality for intervals** ([`measureReal_Icc_le_integral_norm_charFun`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/CharacteristicFunction/Esseen.html#MeasureTheory.Measure.measureReal_Icc_le_integral_norm_charFun)), with Pólya smoothing, carries the smoothing argument behind Stone's theorem.

### Roadmap coverage

All four layers are done. Layer 1 has the maximal span, the identification of the limit as [a stable law of positive scale](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Stable/Classification.html#ProbabilityTheory.iIndepFun.exists_eq_stableMeasure_of_tendstoInDistribution), the norming results, Potter's bounds and the characteristic-function bound. Layers 2 and 3 are the two theorems above. Their examples are in place: passage times of the simple random walk with a Lévy-density limit, power-tail laws of every index below `2` (lattice and nonlattice, with explicit drifts at index one), Pareto summands of index one, and the Gaussian domain with infinite variance. Layer 4 has 4.1, 4.2 and the example 4.3 in the generality the README states. The normal-attraction tree-size result of the previous report is now a special case.

## The frontier

- **Scaling limits of BGW trees in a stable domain.** This is the README's downstream consumer, outside this roadmap. Every input it names is now available: Gnedenko's theorem, the uniform bound, first passage at `k ≍ aₙ`, the norming representation and Potter's bounds. The index holds no contour-process limit theorem yet.
- **Beyond the roadmap's scope.** The README excludes rates of convergence, local theorems for densities in stable domains, the multidimensional case and local large deviations. These are the natural continuations, but none of them is a target here.
