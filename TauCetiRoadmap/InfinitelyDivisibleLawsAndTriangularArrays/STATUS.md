<!--tauceti-status:v1 {"roadmap":"InfinitelyDivisibleLawsAndTriangularArrays","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the atom formula and the diffuseness criterion (§1.1)","state":"partial"},{"id":"Layer 2","remaining":"the size constraints of §2.4: the Gaussian lower bound and no bounded support","state":"partial"},{"id":"Layer 3","remaining":"the representation half of §3.2, the affine-image triplet of §3.3, and §§3.4–3.7","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"Khintchine's theorem (§5.2) and §§5.3–5.6, which need Layer 4","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"the stable index and triplet classification of §7.2, weak laws (§7.1), and §§7.3–7.5","state":"partial"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"0e1b7bec489611d3e3c73b88f354cbd1bce23eab9d0887b17c43dd3e6e47bc53","roadmap":"InfinitelyDivisibleLawsAndTriangularArrays","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: InfinitelyDivisibleLawsAndTriangularArrays

This file documents the status of the InfinitelyDivisibleLawsAndTriangularArrays roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The characteristic-function foundations and the core theory of infinite divisibility are done. The gaps there are the atom formula and the size constraints. The Lévy–Khintchine formula has existence and uniqueness of the triplet but not yet the representation theorem. Stable laws are defined and shown to be infinitely divisible. Convergence through triplets, most of the triangular-array theory, regular variation and self-decomposability have not begun.

### Named results

- **Existence in the Lévy–Khintchine formula**: every triplet `(b, σ², ν)` is the triplet of an infinitely divisible law on the line ([`LevyTriplet.exists_hasLevyTriplet`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/Existence.html#TauCeti.LevyTriplet.exists_hasLevyTriplet)). A law with a triplet is infinitely divisible, and its `n`-th root has triplet `n⁻¹ • T`.
- **Uniqueness of the Lévy–Khintchine triplet**: for the fixed truncation `x 1{|x| ≤ 1}`, a law determines its drift, Gaussian variance and Lévy measure ([`HasLevyTriplet.unique`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/Uniqueness.html#TauCeti.HasLevyTriplet.unique)).
- **The compound Poisson approximation**: an infinitely divisible law on the line is the weak limit of the compound Poisson laws with jump measures `n • ν n`, where `ν n` is its unique `n`-th root ([`tendsto_compoundPoissonMeasure_root`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/Root.html#TauCeti.IsInfinitelyDivisible.tendsto_compoundPoissonMeasure_root)).
- **Khintchine's convergence of types**: if laws and their affine rescalings both converge to nondegenerate limits, then the constants converge and the limits differ by an affine map ([`convergence_of_types`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/CharacteristicFunction/ConvergenceOfTypes.html#TauCeti.convergence_of_types)).
- **Lévy's inversion formula**: for a finite measure on `ℝ`, the truncated inversion integral tends to `μ (a, b) + (μ {a} + μ {b}) / 2` ([`tendsto_levyInversionIntegral`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/CharacteristicFunction/Inversion.html#TauCeti.tendsto_levyInversionIntegral)).

### Notable definitions and infrastructure

- **The distinguished logarithm** ([`distLog`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ContinuousLog/DistLog.html#TauCeti.distLog)) is the unique continuous logarithm vanishing at `0`. Roots, the limit `n (φ_{ν n} - 1) → distLog φ`, and the identification of a triplet's exponent with `distLog φ` are all expressed through it.
- **The sinc measure of a triplet** ([`LevyTriplet.sincMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/Uniqueness.html#TauCeti.LevyTriplet.sincMeasure)) is the finite measure `σ²/6 δ₀ + (1 - sinc x) ν`, whose characteristic function is the averaged second difference of the exponent. It proves uniqueness, and §4.1 plans to reuse it for the forward direction of convergence through triplets.
- **Stable laws** ([`IsStableLaw`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/Stable.html#TauCeti.IsStableLaw), [`IsStableLawWithIndex`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/Stable.html#TauCeti.IsStableLawWithIndex)) come with characteristic-function criteria, which show that Cauchy laws have index `1` and Gaussian laws index `2`.

### Roadmap coverage

- **Layer 1 is partial.** §§1.2–1.3 are done. §1.1 has the inversion formula, but not the atom formula or the diffuseness criterion.
- **Layer 2 is partial.** §§2.1–2.3 are done. §2.4, the Gaussian lower bound and the absence of bounded support, is not.
- **Layer 3 is partial.** §3.1 is done. Of §3.2, existence, infinite divisibility from a triplet and uniqueness are done, but the representation of every infinitely divisible law is not. The prose target of §3.3 is done: the `n`-fold sum has triplet `n • T` ([`HasLevyTriplet.iidSumLaw`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/Existence.html#TauCeti.HasLevyTriplet.iidSumLaw)). The affine-image formula for triplets and §§3.4–3.7 are not.
- **Layer 5 is partial.** §5.1 is done, and §§5.2–5.6 are not.
- **Layer 7 is partial.** In §7.2, the definitions and the fact that stable laws are infinitely divisible are done. The index, the Gaussian case at index two, power-law Lévy densities and the triplet classification are not, and neither are §§7.1 and 7.3–7.5.
- **Layers 4, 6 and 8 are untouched.**

## The frontier

- **Affine images of triplets (§3.3)**: the triplet of `x ↦ a x + d` applied to a law with triplet `(b, σ², ν)`. It needs only a comparison of exponents. The stable index (§7.2), §3.7 and §5.6 all use it.
- **The representation theorem (§3.2)**: every infinitely divisible law has a triplet. The starting point is the convergence `n (φ_{ν n} - 1) → distLog φ` ([`tendsto_mul_charFun_root_sub_one`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/Root.html#TauCeti.IsInfinitelyDivisible.tendsto_mul_charFun_root_sub_one)). What remains is the tightness of `min 1 x² · n • ν n` and the passage to the limit in the exponent. §§3.4–3.6 and most of Layers 5 and 7 wait on it.
- **Convergence through triplets (§4.1)**: the definition of convergence away from the origin, `truncVar`, and the convergence criterion. The sinc-measure machinery from uniqueness is the planned tool for the forward direction.
- **Size constraints (§2.4)**: the Gaussian lower bound `|φ(t)| ≥ e^{-γ t²} / 2` and the absence of bounded support. The input, that `|φ|^{2/(n+1)}` is a characteristic function ([`exists_charFun_eq_norm_rpow`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/Basic.html#TauCeti.IsInfinitelyDivisible.exists_charFun_eq_norm_rpow)), is in place. The bound `α ≤ 2` for stable indices needs it.
- **The stable index (§7.2)**: every stable law is stable with some index `α ∈ (0, 2]`, and index two means Gaussian. It needs §3.3 and §2.4 above.
