<!--tauceti-status:v1 {"roadmap":"InfinitelyDivisibleLawsAndTriangularArrays","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6","ts":"2026-12-25T02:19:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"Kolmogorov's finite-variance form (§3.4) and Doeblin's atom criterion (§3.5)","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"Khintchine's theorem (§5.2), the Doeblin–Gnedenko criterion and its Gaussian, Feller and Poisson cases (§§5.3–5.6)","state":"partial"},{"id":"Layer 6","remaining":"the Karamata representation (§6.1), Karamata's Tauberian theorem and the Hardy–Littlewood–Karamata theorem (§6.4)","state":"partial"},{"id":"Layer 7","remaining":"Feller's weak laws (§7.1), domains of attraction (§7.4) and moments (§7.5)","state":"partial"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"0e1b7bec489611d3e3c73b88f354cbd1bce23eab9d0887b17c43dd3e6e47bc53","roadmap":"InfinitelyDivisibleLawsAndTriangularArrays","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6"}-->
# Status: InfinitelyDivisibleLawsAndTriangularArrays

This file documents the status of the InfinitelyDivisibleLawsAndTriangularArrays roadmap up until `5d07c80` (2026-12-25T02:19:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Lévy–Khintchine theorem with all its corollaries except moments and atoms is done, along with convergence through triplets and the classification of stable laws. Regular variation has Karamata's theorem but not yet the Tauberian theorem. Triangular arrays stop at the definition of infinitesimality, and self-decomposability has not begun.

### Named results

- **The Lévy–Khintchine theorem.** A law on `ℝ` is infinitely divisible exactly when it has a triplet `(b, σ², ν)` ([`isInfinitelyDivisible_iff_exists_hasLevyTriplet`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/Representation.html#TauCeti.isInfinitelyDivisible_iff_exists_hasLevyTriplet)), and for the truncation `x 1{|x| ≤ 1}` that triplet is unique ([`HasLevyTriplet.unique`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/Uniqueness.html#TauCeti.HasLevyTriplet.unique)).
- **Convergence of infinitely divisible laws.** Suppose the limit's Lévy measure does not charge `{|x| = 1}`. Then laws converge weakly exactly when their Lévy measures converge away from the origin and their truncated second moments and drifts converge ([`tendsto_iff_levyTriplet`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/Convergence.html#TauCeti.tendsto_iff_levyTriplet)).
- **The classification of stable laws.** Every stable law has an index `α ∈ (0, 2]` ([`IsStableLaw.exists_index`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Stable/Classification.html#TauCeti.IsStableLaw.exists_index)). A stable law is Gaussian or has a power-law Lévy density ([`isStableLaw_iff_levyTriplet`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Stable/Classification.html#TauCeti.isStableLaw_iff_levyTriplet)), and every stable law belongs to the explicit family `stableMeasure α β s m` ([`IsStableLaw.exists_eq_stableMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Stable/Classification.html#TauCeti.IsStableLaw.exists_eq_stableMeasure)).
- **Karamata's theorem.** The integral of a function that is regularly varying with index `ρ ≥ -1` is regularly varying with index `ρ + 1` ([`IsRegularlyVarying.integral`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/RegularVariation/Karamata.html#TauCeti.IsRegularlyVarying.integral)).
- **The continuity theorem for Laplace transforms.** Suppose the transforms of measures on `ℝ≥0` converge on `(0, ∞)`. Then the limit is the transform of a measure, and the mass functions converge at that measure's continuity points ([`tendsto_massFunction_of_tendsto_laplaceTransform`](https://taucetiproject.org/docs/TauCeti/Analysis/CompletelyMonotone/Laplace/Continuity.html#TauCeti.tendsto_massFunction_of_tendsto_laplaceTransform)).

### Notable definitions and infrastructure

- **The sinc measure of a triplet** ([`LevyTriplet.sincMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/Uniqueness.html#TauCeti.LevyTriplet.sincMeasure)), `σ²/6 δ₀ + (1 - sinc x) ν`, is a finite measure. Uniqueness, representation and the convergence criterion are all proved through it, using the fact that [its weak convergence](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/Convergence.html#TauCeti.LevyTriplet.tendsto_sincFiniteMeasure_iff) is the same as convergence of the triplets.
- **The truncated second moment of a law** ([`truncSecondMoment`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/TruncatedMoment.html#TauCeti.truncSecondMoment)), `x ↦ ∫_{[-x, x]} y² dμ`. Domains of attraction are characterised through it. When it is slowly varying, [the tails are negligible](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/RegularVariation/TruncatedMoment.html#TauCeti.tendsto_tail_div_truncSecondMoment) against it.
- **The mass function** ([`massFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/CompletelyMonotone/Laplace/MassFunction.html#TauCeti.massFunction)) of a measure on `ℝ≥0`. It comes with [Laplace integration by parts](https://taucetiproject.org/docs/TauCeti/Analysis/CompletelyMonotone/Laplace/MassFunction.html#TauCeti.laplaceTransform_eq_mul_integral_massFunction), which is the bridge the Tauberian theorem will cross.

### Roadmap coverage

- **Done: Layers 1, 2 and 4.** In §1.1 the atom formula holds in the one-sided averaged form. The binomial example of §2.4 is not stated. Kallenberg's modified-characteristics form of §4.1 is realised with sinc weights rather than `x² (1 + x²)⁻¹`.
- **Layer 3 is partial.** §§3.1–3.3 are done, and so are the half-line theorem ([`HasLevyTriplet.measure_Iio_zero_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/HalfLine.html#TauCeti.HasLevyTriplet.measure_Iio_zero_eq_zero_iff), §3.6) and the Lévy measure from the roots (§3.7). Kolmogorov's finite-variance form (§3.4) and Doeblin's atom criterion (§3.5) are not.
- **Layer 5 is partial.** Only §5.1 is done.
- **Layer 6 is partial.** The uniform convergence theorem, Potter's bounds, Karamata's theorem (§6.2) and all of §6.3 are done. Slow variation is expressed only as index `0`. The Karamata representation of §6.1 is missing. In §6.4 the mass function, integration by parts and the continuity theorem are in place, but Karamata's Tauberian theorem and the Hardy–Littlewood–Karamata theorem are not.
- **Layer 7 is partial.** §7.2, including the index, the Gaussian case and the triplet classification, is done, and so is §7.3 ([stable laws are exactly the limits of normalised sums](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/DomainOfAttraction.html#TauCeti.isStableLaw_iff_exists_isInDomainOfAttraction)). Feller's weak laws (§7.1), domains of attraction (§7.4) and moments (§7.5) are not.
- **Layer 8 is untouched.** Searching found neither self-decomposability nor lattice infinite divisibility.

## The frontier

- **Khintchine's theorem (§5.2)**: limits of row sums of infinitesimal arrays are infinitely divisible. Everything it needs (§§2.1, 2.3, 5.1) is in place. The Doeblin–Gnedenko criterion (§5.3) comes next, since §4.1 is now done.
- **Karamata's Tauberian theorem (§6.4)**: the theorem and its power-series form remain. The continuity theorem, the mass function and integration by parts are ready.
- **Moments and atoms (§§3.4–3.5)**: Kolmogorov's `memLp_two_iff` and Doeblin's criterion. The second can use the diffuseness criterion of Layer 1.
- **Domains of attraction (§7.4)**: Karamata's theorem and the truncated-moment lemmas are now in place. It waits on §§5.3–5.4, and §7.5 waits on it and on the Karamata representation of §6.1.
- **Lattice infinite divisibility (§8.2)**: it needs only §2.3, so it can start before the rest of Layer 8. Self-decomposability (§8.1) waits on §5.2.
