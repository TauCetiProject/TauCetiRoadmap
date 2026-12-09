<!--tauceti-status:v1 {"roadmap":"InfinitelyDivisibleLawsAndTriangularArrays","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the atom formula and diffuseness criterion (§1.1) and the convergence-of-types theorem (§1.3)","state":"partial"},{"id":"Layer 2","remaining":"infinite divisibility and its closure (§2.1), unique roots and compound Poisson approximation (§2.3), size constraints (§2.4)","state":"partial"},{"id":"Layer 3","remaining":"existence, representation and uniqueness of the triplet (§3.2) and §§3.3–3.7 built on it","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"00a1544b0df8ca451f5cfa969100555ba99e4bb870274968622e4f3e2d9c5a22","roadmap":"InfinitelyDivisibleLawsAndTriangularArrays","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: InfinitelyDivisibleLawsAndTriangularArrays

This file documents the status of the InfinitelyDivisibleLawsAndTriangularArrays roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is in its foundations. Lévy's inversion formula, the continuity estimates for characteristic functions, the distinguished logarithm and the Lévy–Khintchine exponent are done. Infinite divisibility itself, the representation theorem and everything in Layers 4–8 have not begun.

### Named results

- **Lévy's inversion formula** — for a finite measure on `ℝ` and `a < b`, the truncated inversion integral of the characteristic function tends to `μ (a, b) + (μ {a} + μ {b}) / 2` ([`tendsto_levyInversionIntegral`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/CharacteristicFunction/Inversion.html#TauCeti.tendsto_levyInversionIntegral)). It is stated for finite measures, not only laws.
- **The doubling inequality** — `1 - |φ(2t)|² ≤ 4 (1 - |φ(t)|²)` for every law on the line. The roadmap uses it for tightness of roots and for the Gaussian lower bound ([`one_sub_norm_charFun_two_mul_sq_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/CharacteristicFunction/Modulus.html#MeasureTheory.Measure.one_sub_norm_charFun_two_mul_sq_le)).
- **Existence and uniqueness of the distinguished logarithm** — a continuous nonvanishing `φ : ℝ → ℂ` with `φ 0 = 1` has exactly one continuous logarithm vanishing at `0` ([`existsUnique_distLog`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ContinuousLog/DistLog.html#TauCeti.existsUnique_distLog)).
- **Continuity of the distinguished logarithm** — if the functions converge locally uniformly to a nonvanishing limit, so do their distinguished logarithms ([`tendstoLocallyUniformly_distLog`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ContinuousLog/DistLog.html#TauCeti.tendstoLocallyUniformly_distLog)).
- **Uniqueness of continuous roots** — `exp (distLog φ / n)` is the only continuous `n`-th root of `φ` equal to `1` at `0` ([`existsUnique_continuous_pow_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ContinuousLog/DistLog.html#TauCeti.existsUnique_continuous_pow_eq)). The unique-roots theorem of §2.3 needs only this, once infinite divisibility is defined.

### Notable definitions and infrastructure

- **The distinguished logarithm** ([`distLog`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ContinuousLog/DistLog.html#TauCeti.distLog)) is additive over products and comes with an explicit stability bound. It is the tool every later layer uses to take roots and logarithms of characteristic functions.
- **The Lévy–Khintchine exponent and `HasLevyTriplet`** ([`LevyTriplet.exponent`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/Exponent.html#TauCeti.LevyTriplet.exponent), [`HasLevyTriplet`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/Exponent.html#TauCeti.HasLevyTriplet)) use the truncation `1{|x| ≤ 1}`. The exponent is continuous, and its integrand is integrable under the quadratic bound `(t²/2 + 2) min 1 x²`. Together they give the existence and uniqueness theorems of §3.2 something to state.
- **The sine-integral limit** ([`Real.tendsto_sineIntegral_mul_atTop`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/SineIntegral.html#Real.tendsto_sineIntegral_mul_atTop)) is what the inversion proof runs on. The atom formula should be able to reuse the same kernel analysis.

### Roadmap coverage

Layer 1 is partial:
- §1.1 has Lévy's inversion formula but not the atom formula.
- §1.2 is done. Locally uniform convergence ([`tendstoLocallyUniformly_charFun`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/CharacteristicFunction/LocallyUniform.html#TauCeti.tendstoLocallyUniformly_charFun)) was already present, and the doubling inequality is new.
- §1.3, convergence of types, is untouched.

Layer 2 is partial: §2.2 is done, prose targets included, but §§2.1, 2.3 and 2.4 are untouched because `IsInfinitelyDivisible` does not yet exist.

Layer 3 is partial: §3.1 is done, while §§3.2–3.7 are untouched.

Nothing toward Layers 4–8 appears in the supplied material. That covers convergence through triplets, triangular arrays, regular variation, i.i.d. sums and stable limits, and self-decomposability.

## The frontier

- **Infinite divisibility and nonvanishing (§2.1)** — define `iidSumLaw` and `IsInfinitelyDivisible`, then prove the characteristic function never vanishes. Closure under weak limits uses the doubling inequality, now available. With this in place, unique roots (§2.3) follows quickly from the continuous-root theorem.
- **The atom formula (§1.1)** — `(2T)⁻¹ ∫_{-T}^{T} e^{-ita} φ(t) dt → μ {a}`. It has the same Fubini and dominated-convergence shape as the inversion formula just proved.
- **Convergence of types (§1.3)** — needs only §1.2, which is complete. Layer 7's characterisation of stable limits depends on it.
- **The Lévy–Khintchine representation (§3.2)** — existence, representation and uniqueness of the triplet. It is blocked on §§2.1 and 2.3. The exponent it needs is in place.
- **Regular variation (Layer 6)** — independent real analysis with no prerequisites in this roadmap. It could start in parallel at any time.
