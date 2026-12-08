<!--tauceti-status:v1 {"roadmap":"ParametricApproximationAndModelReduction","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.3: the product inequality, greedy errors bounded by widths, and the polynomial and exponential rate transfers","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"4329f634fd18eba1e283ee9fc48f4736afd606bda3b3776d0bc5de1091dc49c5","roadmap":"ParametricApproximationAndModelReduction","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: ParametricApproximationAndModelReduction

This file documents the status of the ParametricApproximationAndModelReduction roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The definitions that start Layer 1 are in place. Kolmogorov widths and weak greedy sequences are defined, with their elementary properties and existence, but the greedy rate theorems that are the point of the layer have not landed. Layers 2 through 8 have not begun.

### Named results

- **Elementary properties of Kolmogorov widths**: for a compact set the n-widths are nonnegative and nonincreasing, the 0-width is the largest norm on the set, and the widths tend to zero ([`kolmogorovWidth_spec`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/KolmogorovWidth.html#TauCeti.kolmogorovWidth_spec)). The limit statement also holds for totally bounded sets ([`tendsto_kolmogorovWidth`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/KolmogorovWidth.html#TauCeti.tendsto_kolmogorovWidth)).
- **Existence of weak greedy sequences**: every nonempty compact set has a weak greedy sequence for every constant γ ≤ 1 ([`exists_isWeakGreedy`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/KolmogorovWidth.html#TauCeti.exists_isWeakGreedy)).
- **Monotonicity of greedy errors**: for a compact set and any sequence, the greedy errors are nonincreasing, start at the 0-width, and bound the widths from above ([`greedyError_spec`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/KolmogorovWidth.html#TauCeti.greedyError_spec)).

### Notable definitions and infrastructure

- **The Kolmogorov n-width** ([`kolmogorovWidth`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/KolmogorovWidth.html#TauCeti.kolmogorovWidth)) is an infimum over subspaces of `Module.rank` at most n, so infinite-dimensional subspaces are correctly excluded from rank zero. It is the yardstick against which every greedy rate in §1.3, and the width decay that Layer 2 is meant to explain, will be measured.
- **Greedy spaces, greedy errors and the weak greedy predicate** ([`greedySpace`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/KolmogorovWidth.html#TauCeti.greedySpace), [`greedyError`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/KolmogorovWidth.html#TauCeti.greedyError), [`IsWeakGreedy`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/KolmogorovWidth.html#TauCeti.IsWeakGreedy)) follow the roadmap's zero-based conventions. The rank bound on greedy spaces and the pointwise distance bounds are exactly what the product inequality needs as input.

### Roadmap coverage

Layer 1 is partial. §1.1 (widths) and §1.2 (the weak greedy algorithm) are done as stated, but nothing from §1.3 has landed: not the product inequality, the comparison of greedy errors with widths, or the polynomial and exponential rates. The ellipsoid computation dₙ(K) = aₙ among the §1.1 Checks has not been established either. Layers 2 (holomorphy and sparse Taylor approximation), 3 (proper orthogonal decomposition), 4 (empirical interpolation), 5 (balanced truncation), 6 (rational interpolation by projection), 7 (stochastic Galerkin) and 8 (deep ReLU approximation) are untouched.

## The frontier

- **The product inequality (§1.3)**: the DeVore-Petrova-Wojtaszczyk bound on products of squared greedy errors in a real Hilbert space, from which the comparison with widths and the polynomial and exponential rate transfers follow. All of its Layer 1 inputs are now in place.
- **Holomorphy of the solution map (§2.1)**: openness of the operators with coercive real part and complex differentiability of T ↦ T⁻¹ f there. The roadmap says the invertibility and norm bound come from Mathlib, so only the perturbation argument remains. This opens §2.2 and the polydisc theorem.
- **Empirical interpolation (§§4.1–4.2)**: cardinal functions, the interpolation property, the Lebesgue constant bound 2^M − 1 and the Lebesgue inequality. These are self-contained matrix and sup-norm arguments with no outside prerequisites.
- **Weighted proper orthogonal decomposition (§3.1)**: optimality of the POD basis. This reduces to Eckart–Young–Mirsky, so it waits on LowRankRandomizedAndTensorApproximation §1.3.
- **Stochastic Galerkin (Layer 7)**: the averaged form is bounded and coercive by Cauchy–Schwarz alone (§7.1). Existence and Céa's bound (§7.2) wait on Lax–Milgram and Céa from GalerkinMethodsAndLagrangeFiniteElements.
