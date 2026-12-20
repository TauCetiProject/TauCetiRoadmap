<!--tauceti-status:v1 {"roadmap":"InfinitelyDivisibleLawsAndTriangularArrays","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"Kolmogorov's finite-variance form (§3.4), Doeblin's atom criterion (§3.5), the half-line theorem (§3.6) and the Lévy measure from the roots (§3.7)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"Khintchine's theorem (§5.2) and §§5.3–5.6, which need Layer 4","state":"partial"},{"id":"Layer 6","remaining":"slow variation and the Karamata representation (§6.1), Karamata's theorem, truncated moments and the Tauberian theorem (§§6.2–6.4)","state":"partial"},{"id":"Layer 7","remaining":"the stable index and triplet classification of §7.2, weak laws (§7.1), domains of attraction (§7.4) and moments (§7.5)","state":"partial"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"0e1b7bec489611d3e3c73b88f354cbd1bce23eab9d0887b17c43dd3e6e47bc53","roadmap":"InfinitelyDivisibleLawsAndTriangularArrays","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: InfinitelyDivisibleLawsAndTriangularArrays

This file documents the status of the InfinitelyDivisibleLawsAndTriangularArrays roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Characteristic functions on the line, the core theory of infinite divisibility and the central Lévy–Khintchine theorem (existence, representation and uniqueness of the triplet) are done. Moments, atoms and the half-line in Layer 3, stable laws, regular variation and triangular arrays are partial. Convergence through triplets and self-decomposability have not begun.

### Named results

- **The Lévy–Khintchine theorem** — a law on `ℝ` is infinitely divisible exactly when it has a triplet `(b, σ², ν)` ([`isInfinitelyDivisible_iff_exists_hasLevyTriplet`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/Representation.html#TauCeti.isInfinitelyDivisible_iff_exists_hasLevyTriplet)), and for the truncation `x 1{|x| ≤ 1}` that triplet is unique ([`HasLevyTriplet.unique`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/Uniqueness.html#TauCeti.HasLevyTriplet.unique)).
- **The Gaussian lower bound** — an infinitely divisible characteristic function satisfies `|φ(t)| ≥ e^{-γ t²} / 2` for some `γ > 0`, so `exp (-|t|^α)` is not a characteristic function for `α > 2` ([`exists_norm_charFun_ge`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/SizeConstraints.html#TauCeti.IsInfinitelyDivisible.exists_norm_charFun_ge)).
- **Stable laws are exactly the limits of normalised sums** — a nondegenerate law attracts some law iff it is stable, and a stable law attracts itself ([`isStableLaw_iff_exists_isInDomainOfAttraction`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/DomainOfAttraction.html#TauCeti.isStableLaw_iff_exists_isInDomainOfAttraction)).
- **Khintchine's convergence of types** — if laws and their affine rescalings both converge to nondegenerate limits, the constants converge and the limits differ by an affine map ([`convergence_of_types`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/CharacteristicFunction/ConvergenceOfTypes.html#TauCeti.convergence_of_types)).
- **The uniform convergence theorem for regular variation** — for measurable regularly varying `U`, `U (t x) / U t → x^ρ` uniformly on compact subintervals of `(0, ∞)` ([`IsRegularlyVarying.tendstoUniformlyOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/RegularVariation/Basic.html#TauCeti.IsRegularlyVarying.tendstoUniformlyOn)). Potter's bounds follow it ([`potter_bound`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/RegularVariation/Potter.html#TauCeti.IsRegularlyVarying.potter_bound)).

### Notable definitions and infrastructure

- **The distinguished logarithm** ([`distLog`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ContinuousLog/DistLog.html#TauCeti.distLog)) is the unique continuous logarithm that vanishes at `0`. Roots, the compound Poisson approximation and the identification of the exponent with `distLog φ` are all expressed through it.
- **The sinc measure of a triplet** ([`LevyTriplet.sincMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/Uniqueness.html#TauCeti.LevyTriplet.sincMeasure)) is the finite measure `σ²/6 δ₀ + (1 - sinc x) ν`. Both uniqueness and representation are proved through it. With [the convergence of its characteristic functions](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/Representation.html#TauCeti.LevyTriplet.tendsto_charFun_sincMeasure), it is the planned tool for the forward direction of §4.1.
- **The affine-image triplet** ([`LevyTriplet.mapAffine`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/Affine.html#TauCeti.LevyTriplet.mapAffine)) gives the triplet of `x ↦ a x + d` for any `a ≠ 0`. The stable index, §3.7 and §5.6 all need it.

### Roadmap coverage

- **Layers 1 and 2 are done.** The atom formula and the diffuseness criterion of §1.1 hold in the one-sided averaged form `T⁻¹ ∫₀ᵀ`, as [`tendsto_average_cexp_mul_charFun`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/CharacteristicFunction/Wiener.html#TauCeti.tendsto_average_cexp_mul_charFun) and [`tendsto_average_norm_charFun_sq_zero_iff`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/CharacteristicFunction/Wiener.html#TauCeti.tendsto_average_norm_charFun_sq_zero_iff). The size constraints of §2.4 are proved, though the binomial example is not stated.
- **Layer 3 is partial.** §§3.1–3.3 are done. Kolmogorov's finite-variance form (§3.4), Doeblin's atom criterion (§3.5), the half-line theorem (§3.6) and the Lévy measure from the roots (§3.7) are not. For §3.6, the Laplace exponent of a law without negative jumps is in place ([`HasLevyTriplet.logLaplace_eq`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/LogLaplace.html#TauCeti.HasLevyTriplet.logLaplace_eq)).
- **Layer 5 is partial.** Only §5.1 is done.
- **Layer 6 is partial.** In §6.1, regular variation, the power limit and the uniform convergence theorem are done. Slow variation and the Karamata representation are not, and neither are §§6.2–6.4.
- **Layer 7 is partial.** The definitions of §7.2 and the fact that stable laws are infinitely divisible are done, and so is all of §7.3. The stable index, the triplet classification, weak laws (§7.1), domains of attraction (§7.4) and moments (§7.5) are not.
- **Layers 4 and 8 are untouched.**

## The frontier

- **The stable index (§7.2)**: every stable law has an index `α ∈ (0, 2]`, index two means Gaussian, and stable laws are classified through power-law Lévy densities. Its prerequisites are now in place: affine images of triplets, the Gaussian lower bound and the representation theorem.
- **Convergence through triplets (§4.1)**: convergence away from the origin, `truncVar`, and the criterion `tendsto_iff_levyTriplet`. The sinc-measure convergence and the [closure of exponents](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/Representation.html#TauCeti.LevyTriplet.exists_exponent_eq_of_tendstoLocallyUniformly) are ready for the forward direction. §3.7, §3.6 and Layer 5 beyond §5.1 wait on it.
- **Moments and atoms (§§3.4–3.5)**: the finite-variance form `memLp_two_iff` and Doeblin's criterion. The second can use the diffuseness criterion already in Layer 1.
- **Slow variation and Karamata (§§6.1–6.2)**: the slowly varying predicate of this roadmap, the Karamata representation and Karamata's integral theorem. Potter's bounds are already in place. The `IsSlowlyVarying` in the frequency-envelope library is a different notion, for sequences indexed by `ℤ`.
- **Khintchine's theorem and the Doeblin–Gnedenko criterion (§§5.2–5.3)**: these need §4.1.
