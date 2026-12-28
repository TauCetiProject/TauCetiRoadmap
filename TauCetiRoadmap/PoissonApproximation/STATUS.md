<!--tauceti-status:v1 {"roadmap":"PoissonApproximation","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267","ts":"2026-12-25T09:01:30Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the bound |f_A(k)| ≤ min(1, r^(−1/2)) on the Stein solution (second half of 2.3)","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the birthday problem (4.1, via 3.1) and empty boxes (4.3, via 3.4)","state":"partial"}],"readme_sha":"ab9b891a1a63bd6971b5d7270345250cdd92cf2aa39bf09f44770753196ca4ba","roadmap":"PoissonApproximation","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267"}-->
# Status: PoissonApproximation

This file documents the status of the PoissonApproximation roadmap up until `faa3720` (2026-12-25T09:01:30Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 3 are done. All four general bounds for counts of events are proved: the local dependence theorem, the bound of Barbour and Hall, Le Cam's inequality and the monotone-coupling theorem. Layer 2 lacks only the size bound `|f_A(k)| ≤ min(1, r^(−1/2))` on the Stein solution. Layer 4 has the matching problem but neither the birthday count nor the empty-box count.

### Named results

- **The local dependence theorem of Arratia, Goldstein and Gordon** — a count of events, each independent of the events outside its dependency neighbourhood, is within `2 (1 − e^(−λ))/λ · (b₁ + b₂)` of the Poisson law of the same mean ([`tvDist_le_of_dependencyNeighbourhoods`](https://taucetiproject.org/docs/TauCeti/Probability/Approximation/Poisson/LocalDependence.html#TauCeti.Probability.tvDist_le_of_dependencyNeighbourhoods)). Its case of independent indicators is [the bound of Barbour and Hall](https://taucetiproject.org/docs/TauCeti/Probability/Approximation/Poisson/LocalDependence.html#TauCeti.Probability.tvDist_poissonBinomialMeasure_le).
- **Poisson approximation under monotone couplings** — if, for each `i`, the family can be coupled with the family conditioned on the `i`-th event so that no other indicator increases, the count is close to the Poisson law of the same mean, by a bound in terms of the variance of the count ([`tvDist_le_of_monotoneCoupling`](https://taucetiproject.org/docs/TauCeti/Probability/Approximation/Poisson/MonotoneCoupling.html#TauCeti.Probability.tvDist_le_of_monotoneCoupling)).
- **Le Cam's inequality** — a sum of independent indicators is within `2 ∑ pᵢ²` of `Po(∑ pᵢ)`, proved by coupling each indicator with a Poisson variable ([`tvDist_poissonBinomialMeasure_le_two_mul_sum_sq`](https://taucetiproject.org/docs/TauCeti/Probability/Approximation/Poisson/LeCam.html#TauCeti.Probability.tvDist_poissonBinomialMeasure_le_two_mul_sum_sq)).
- **The matching problem** — the number of fixed points of a uniform random permutation of `n` elements has a law within `2^(n+1)/(n + 1)!` of `Po(1)` ([`tvDist_fixedPoints_le`](https://taucetiproject.org/docs/TauCeti/Probability/Approximation/Poisson/FixedPoints.html#TauCeti.Probability.tvDist_fixedPoints_le)).
- **Stein's characterization of the Poisson law** — a probability law on `ℕ` is `Po(r)` exactly when `∫ (r f(k + 1) − k f(k)) dμ = 0` for every bounded `f`, including at rate `0` ([`eq_poissonMeasure_iff_integral_stein`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Poisson/Stein/Characterization.html#TauCeti.Probability.eq_poissonMeasure_iff_integral_stein)).

### Notable definitions and infrastructure

- **The Poisson Stein solution and the Stein factor.** [`poissonSteinSolution`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Poisson/Stein/Basic.html#TauCeti.Probability.poissonSteinSolution) is Ross's `f_A`, the unique solution of the Stein equation vanishing at `0`. Its [increments are at most `(1 − e^(−r))/r`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Poisson/Stein/Basic.html#TauCeti.Probability.abs_poissonSteinSolution_succ_sub_le), a constant attained at `A = {0}`. This bound is the source of the factor `(1 − e^(−λ))/λ` in every Layer 3 bound.
- **The Chen-Stein reduction.** [`tvDist_le_of_abs_integral_stein_le`](https://taucetiproject.org/docs/TauCeti/Probability/Approximation/Poisson/ChenStein.html#TauCeti.Probability.tvDist_le_of_abs_integral_stein_le) turns a bound on the Stein expectation `E[λ f(W + 1) − W f(W)]` into a bound in total variation. Both general theorems of Layer 3 go through it, and a new bound only has to control that expectation.
- **Counts and intensities of indicator families.** [`occurrences`](https://taucetiproject.org/docs/TauCeti/Probability/Approximation/Poisson/ChenStein.html#TauCeti.Probability.occurrences) and [`intensity`](https://taucetiproject.org/docs/TauCeti/Probability/Approximation/Poisson/ChenStein.html#TauCeti.Probability.intensity) describe a family of events by its joint law on `ι → Bool`. The two remaining applications are to be stated in this language.

### Roadmap coverage

Layer 1 is done: the Bernoulli–Poisson coupling and [the exact distance between a Bernoulli law and the Poisson law with the same mean](https://taucetiproject.org/docs/TauCeti/Probability/Approximation/Poisson/LeCam.html#TauCeti.Probability.tvDist_bernoulliMeasure_poissonMeasure) are proved. Layer 2 is partial. The characterization (2.1), the explicit solution and its uniqueness (2.2), and the increment bound of 2.3 are done. A search of the tree finds no bound `|f_A(k)| ≤ min(1, r^(−1/2))`, the second half of 2.3. Layer 3 is done, 3.1 through 3.4. Layer 4 is partial: fixed points (4.2) are done, and the tree has no birthday (4.1) or empty-box (4.3) theorem.

## The frontier

- **The birthday problem (4.1).** All that remains is to apply the local dependence theorem to the indicators of pairs, taking as neighbourhoods the pairs that meet a given pair. That means computing `b₁`, `b₂` and the neighbourhood sizes to reach `2 (1 − e^(−λ))(4n − 7)/d`. Every prerequisite is in place.
- **Empty boxes (4.3).** The monotone-coupling theorem it needs has now landed. What remains is the coupling that moves the balls out of a given box, and the second factorial moment of the number of empty boxes.
- **The size bound on the Stein solution (second half of 2.3).** The bound `|f_A(k)| ≤ min(1, r^(−1/2))` remains, which Ross refers to Barbour, Holst and Janson. No later layer's route uses it.
