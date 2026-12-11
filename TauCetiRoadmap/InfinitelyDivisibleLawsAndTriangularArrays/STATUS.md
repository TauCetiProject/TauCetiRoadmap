<!--tauceti-status:v1 {"roadmap":"InfinitelyDivisibleLawsAndTriangularArrays","to_sha":"8794d864a7faca36e5107626fa42b9d16d70154c","ts":"2026-12-10T06:04:47Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the atom formula and the diffuseness criterion (§1.1)","state":"partial"},{"id":"Layer 2","remaining":"the size constraints of §2.4: the Gaussian lower bound and no bounded support","state":"partial"},{"id":"Layer 3","remaining":"the representation theorem (§3.2) and §§3.3–3.7 built on it","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"Khintchine's theorem (§5.2) and §§5.3–5.6, which need Layer 4","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"4def0266a13a90abfaa82c4b3d50f28c4c30b17ee28450fd75bba513b1f6d826","roadmap":"InfinitelyDivisibleLawsAndTriangularArrays","to_sha":"8794d864a7faca36e5107626fa42b9d16d70154c"}-->
# Status: InfinitelyDivisibleLawsAndTriangularArrays

This file documents the status of the InfinitelyDivisibleLawsAndTriangularArrays roadmap up until `8794d86` (2026-12-10T06:04:47Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The characteristic-function foundations are done apart from the atom formula. Infinite divisibility now exists, with its closure properties, unique roots and the compound Poisson approximation, and the first section of the triangular-array layer is done. The Lévy–Khintchine representation theorem, the Gaussian lower bound, and everything that depends on them have not begun. Neither have regular variation, stable limits or self-decomposability.

### Named results

- **Lévy's inversion formula**: for a finite measure on `ℝ` and `a < b`, the truncated inversion integral of the characteristic function tends to `μ (a, b) + (μ {a} + μ {b}) / 2` ([`tendsto_levyInversionIntegral`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/CharacteristicFunction/Inversion.html#TauCeti.tendsto_levyInversionIntegral)).
- **Khintchine's convergence of types**: if laws and their affine rescalings both converge to nondegenerate limits, then the scale and shift constants converge and the two limits differ by an affine map ([`convergence_of_types`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/CharacteristicFunction/ConvergenceOfTypes.html#TauCeti.convergence_of_types)).
- **No zeros**: the characteristic function of an infinitely divisible law on a finite-dimensional real inner product space never vanishes ([`IsInfinitelyDivisible.charFun_ne_zero`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/Basic.html#TauCeti.IsInfinitelyDivisible.charFun_ne_zero)). Closure under weak limits on the line builds on it ([`isInfinitelyDivisible_of_tendsto`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/Basic.html#TauCeti.isInfinitelyDivisible_of_tendsto)).
- **The compound Poisson approximation**: an infinitely divisible law on the line is the weak limit of the compound Poisson laws with jump measures `n • ν n`, where `ν n` is its `n`-th root ([`tendsto_compoundPoissonMeasure_root`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/Root.html#TauCeti.IsInfinitelyDivisible.tendsto_compoundPoissonMeasure_root)). That root is unique, with characteristic function `exp (distLog φ / n)` ([`charFun_root`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/Basic.html#TauCeti.IsInfinitelyDivisible.charFun_root)).
- **The characteristic-function form of infinitesimality**: a triangular array in a finite-dimensional real inner product space is infinitesimal iff `max_j |1 - φ_{n j}(t)| → 0` for every `t` (Kallenberg, Lemma 6.6) ([`isInfinitesimalArray_iff_charFun`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitesimalArray.html#TauCeti.isInfinitesimalArray_iff_charFun)).

### Notable definitions and infrastructure

- **The distinguished logarithm** ([`distLog`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ContinuousLog/DistLog.html#TauCeti.distLog)): the unique continuous logarithm vanishing at `0`. It is additive and stable under locally uniform convergence. Roots and the limit `n (φ_{ν n} - 1) → distLog φ` are expressed through it, and that limit is the input to the representation theorem.
- **Infinite divisibility** ([`IsInfinitelyDivisible`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/Basic.html#TauCeti.IsInfinitelyDivisible)) is defined through the `n`-fold independent sum law [`iidSumLaw`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/Basic.html#TauCeti.iidSumLaw), which is identified with convolution powers. This makes both the probabilistic and the analytic arguments available.
- **The Lévy–Khintchine exponent** ([`LevyTriplet.exponent`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/Exponent.html#TauCeti.LevyTriplet.exponent)) is built on the shared truncation [`truncOne`](https://taucetiproject.org/docs/TauCeti/Data/Real/Truncation.html#Real.truncOne). The same `x 1{|x| ≤ 1}` will appear in the drift conditions of Layer 5, so triplets and array conditions use one convention.

### Roadmap coverage

- **Layer 1 is partial.** §§1.2 and 1.3 are done. §1.1 has the inversion formula but not the atom formula or the diffuseness criterion.
- **Layer 2 is partial.** §§2.1–2.3 are done, including the prose targets on affine images and on compound Poisson laws. §2.4, the size constraints, is untouched.
- **Layer 3 is partial.** Only §3.1, triplets and the exponent, is done.
- **Layer 5 is partial.** §5.1 is done, and §§5.2–5.6 are untouched.
- **Layers 4, 6, 7 and 8 are untouched.**

## The frontier

- **The Lévy–Khintchine representation (§3.2)**: existence, representation and uniqueness of the triplet. Its prerequisites, §§2.1–2.3, are now all in place. The convergence `n (φ_{ν n} - 1) → distLog φ` ([`tendsto_mul_charFun_root_sub_one`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/Root.html#TauCeti.IsInfinitelyDivisible.tendsto_mul_charFun_root_sub_one)) is the starting point of the representation proof. Layer 4, §§3.3–3.7 and most of Layers 5 and 7 wait on it.
- **Size constraints (§2.4)**: the Gaussian lower bound `|φ(t)| ≥ e^{-γ t²} / 2` and the theorem that no nondegenerate infinitely divisible law has bounded support. Its input is in place: `|φ|^{2/(n+1)}` is a characteristic function ([`exists_charFun_eq_norm_rpow`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/Basic.html#TauCeti.IsInfinitelyDivisible.exists_charFun_eq_norm_rpow)), and the doubling inequality applies to it.
- **Khintchine's theorem (§5.2)**: limits of row sums of infinitesimal arrays are infinitely divisible. §§2.1, 2.3 and 5.1 are done. What remains is the asymptotic equivalence with compound Poisson laws after centring (Kallenberg, Proposition 7.11).
- **The atom formula (§1.1)**: `(2T)⁻¹ ∫_{-T}^{T} e^{-ita} φ(t) dt → μ {a}`, with the same Fubini and dominated-convergence shape as the inversion formula. Doeblin's criterion (§3.5) needs it.
- **Lattice infinite divisibility (§8.2)**: it needs only §2.3, which is now done, so it can start before the representation theorem. Regular variation (Layer 6) is similarly independent.
