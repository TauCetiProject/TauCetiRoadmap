<!--tauceti-status:v1 {"roadmap":"PoissonApproximation","to_sha":"56ba3b759ecb58aa601ae69eb88ca290a115dca3","ts":"2026-12-17T14:40:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the Stein characterization of Po(r) (2.1) and the bound |f_A(k)| ≤ min(1, r^(−1/2)) of 2.3","state":"partial"},{"id":"Layer 3","remaining":"the monotone-coupling theorem tvDist_le_of_monotoneCoupling (3.4)","state":"partial"},{"id":"Layer 4","remaining":"the birthday problem (4.1, via 3.1) and empty boxes (4.3, via 3.4)","state":"partial"}],"readme_sha":"ab9b891a1a63bd6971b5d7270345250cdd92cf2aa39bf09f44770753196ca4ba","roadmap":"PoissonApproximation","to_sha":"56ba3b759ecb58aa601ae69eb88ca290a115dca3"}-->
# Status: PoissonApproximation

This file documents the status of the PoissonApproximation roadmap up until `56ba3b7` (2026-12-17T14:40:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. Layer 3 is done apart from the theorem on monotone couplings: it has the local dependence theorem, the bound of Barbour and Hall and Le Cam's inequality. Layer 2 has everything those bounds use but lacks the Stein characterization and the size bound on the Stein solution. Layer 4 has the matching problem but neither the birthday count nor the empty-box count.

### Named results

- **The local dependence theorem of Arratia, Goldstein and Gordon.** A count of events, each independent of the events outside its dependency neighbourhood, is within `2 (1 − e^(−λ))/λ · (b₁ + b₂)` of the Poisson law of the same mean ([`tvDist_le_of_dependencyNeighbourhoods`](https://taucetiproject.org/docs/TauCeti/Probability/Approximation/Poisson/LocalDependence.html#TauCeti.Probability.tvDist_le_of_dependencyNeighbourhoods)).
- **The bound of Barbour and Hall.** A sum of independent indicators is within `2 (1 − e^(−λ))/λ · ∑ pᵢ²` of `Po(λ)`. This is the case of singleton neighbourhoods ([`tvDist_poissonBinomialMeasure_le`](https://taucetiproject.org/docs/TauCeti/Probability/Approximation/Poisson/LocalDependence.html#TauCeti.Probability.tvDist_poissonBinomialMeasure_le)).
- **Le Cam's inequality.** The same distance is at most `2 ∑ pᵢ²`, proved by coupling each indicator with a Poisson variable ([`tvDist_poissonBinomialMeasure_le_two_mul_sum_sq`](https://taucetiproject.org/docs/TauCeti/Probability/Approximation/Poisson/LeCam.html#TauCeti.Probability.tvDist_poissonBinomialMeasure_le_two_mul_sum_sq)).
- **The matching problem.** The number of fixed points of a uniform random permutation of `n` elements has a law within `2^(n+1)/(n + 1)!` of `Po(1)`. Like the rest of 4.2, it needs no other layer ([`tvDist_fixedPoints_le`](https://taucetiproject.org/docs/TauCeti/Probability/Approximation/Poisson/FixedPoints.html#TauCeti.Probability.tvDist_fixedPoints_le)).
- **The Stein-factor bound.** Ross's solution `f_A` of the Poisson Stein equation has increments at most `(1 − e^(−r))/r`, a constant attained at `A = {0}`. It is the source of the factor `(1 − e^(−λ))/λ` in every Layer 3 bound ([`abs_poissonSteinSolution_succ_sub_le`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Poisson/Stein.html#TauCeti.Probability.abs_poissonSteinSolution_succ_sub_le)).

### Notable definitions and infrastructure

- **The Poisson Stein solution.** [`poissonSteinSolution`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Poisson/Stein.html#TauCeti.Probability.poissonSteinSolution) solves the Stein equation and is the unique solution vanishing at `0`. It turns `ξ(W ∈ A) − Po(λ)(A)` into an expectation that the Layer 3 proofs bound. It is also [Lipschitz with the Stein factor as constant](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Poisson/Stein.html#TauCeti.Probability.abs_poissonSteinSolution_sub_le).
- **Counts and intensities of indicator families.** [`occurrences`](https://taucetiproject.org/docs/TauCeti/Probability/Approximation/Poisson/LocalDependence.html#TauCeti.Probability.occurrences) and [`intensity`](https://taucetiproject.org/docs/TauCeti/Probability/Approximation/Poisson/LocalDependence.html#TauCeti.Probability.intensity) are the roadmap's language for a family of events given by its joint law on `ι → Bool`. The monotone-coupling theorem and both remaining applications will be stated in it.
- **The Bernoulli–Poisson coupling.** [`bernoulliPoissonCoupling`](https://taucetiproject.org/docs/TauCeti/Probability/Approximation/Poisson/Basic.html#TauCeti.Probability.bernoulliPoissonCoupling) is the optimal coupling of a Bernoulli law with `Po(p)`. Combined with [the product-coupling bound](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/TotalVariation/Coupling.html#TauCeti.tvDist_pi_le_two_mul_sum_measureReal_ne), it gives the coupling proof of Le Cam's inequality.

### Roadmap coverage

Layer 1 is done. The coupling of 1.1 is built, and [the exact distance between a Bernoulli law and the Poisson law with the same mean](https://taucetiproject.org/docs/TauCeti/Probability/Approximation/Poisson/LeCam.html#TauCeti.Probability.tvDist_bernoulliMeasure_poissonMeasure) is proved. The cited coupling characterization of total variation is now in Tau Ceti as [the coupling inequality](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/TotalVariation/Coupling.html#TauCeti.IsCoupling.tvDist_le_two_mul_measureReal_ne). Layer 2 is partial. The explicit solution, its uniqueness (2.2) and the increment bound of 2.3 are done. The Stein characterization (2.1) and the bound `|f_A(k)| ≤ min(1, r^(−1/2))` are missing. Layer 3 is partial: 3.1, 3.2 and 3.3 are done, but the monotone-coupling theorem (3.4) is missing. Layer 4 is partial: fixed points (4.2) are done, but the birthday problem (4.1) and empty boxes (4.3) are missing.

## The frontier

- **The birthday problem (4.1).** All that remains is to apply the local dependence theorem to the indicators of pairs, with neighbourhoods given by the pairs that meet a given pair. That means computing `b₁`, `b₂` and the size of each neighbourhood to reach the bound `2 (1 − e^(−λ))(4n − 7)/d`. Every prerequisite has landed.
- **Monotone couplings (3.4).** This theorem is not yet stated. Its route needs only the Stein solution and its increment bound, both available, together with conditioning and the variance of the count. Nothing blocks it.
- **Empty boxes (4.3).** This remains. It needs 3.4, plus the coupling that moves the balls out of a given box and the second factorial moment of the number of empty boxes.
- **The rest of Layer 2 (2.1 and the second half of 2.3).** Two results remain: the characterization of `Po(r)` by `∫ (r f(k + 1) − k f(k)) dμ = 0` for bounded `f`, and the bound `|f_A(k)| ≤ min(1, r^(−1/2))`. No later layer's route uses either.
