<!--tauceti-status:v1 {"roadmap":"ScatteredDataKernelInterpolation","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"strict integrable characterisation (1.2), radial Fourier transform and Askey's theorem (1.3), Schoenberg's strict theorem and inverse multiquadrics (1.4)","state":"partial"},{"id":"Layer 2","remaining":"dimension walk, C^{2k} smoothness and positive definiteness of phi_{d,k}, minimal degree and uniqueness, two-sided Fourier decay","state":"partial"},{"id":"Layer 3","remaining":"converse of Micchelli's theorem; multiquadrics, powers and thin-plate splines (3.3)","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"local polynomial reproduction, native-space smoothness and the Wendland fill-distance error estimate (5.2-5.4)","state":"partial"},{"id":"Layer 6","remaining":"separation distance, the smallest-eigenvalue lower bound and its Gaussian and Wendland instances","state":"untouched"}],"readme_sha":"8d2593616f14851893320f9544d4a6de9e5700c42585d2f9e9d69e998fbdea60","roadmap":"ScatteredDataKernelInterpolation","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: ScatteredDataKernelInterpolation

This file documents the status of the ScatteredDataKernelInterpolation roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 4 is done: the interpolant, the power function, the native-space error bound and the minimal-norm property are all proved. Layers 1, 2, 3 and 5 are partial. In Layer 3, conditional positive definiteness, the sufficient half of Micchelli's theorem and augmented interpolation are proved. Layer 2 has Wendland's functions and their piecewise-polynomial form, but not their positive definiteness. Layer 5 has its geometric preliminaries. Layer 6 (stability) has not begun.

### Named results

- **The error bound of kernel interpolation** — in the native space of a positive semidefinite kernel, the interpolant is the orthogonal projection onto the span of the kernel sections at the centres, so `|f(z) − s(z)| ≤ P(z) ‖f‖` (Wendland, Theorem 11.4, without derivatives). See [`abs_sub_kernelInterpolant_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/KernelInterpolation/NativeSpace.html#TauCeti.abs_sub_kernelInterpolant_le).
- **Micchelli's theorem, sufficient direction** — if `φ` is continuous on `[0, ∞)` and `C^m` on `(0, ∞)`, and `(−1)^m φ^{(m)}` is completely monotone, then `φ(‖x − y‖²)` is conditionally positive semidefinite of order `m` on every `ℝᵈ`. If `φ` also agrees with no polynomial of degree `≤ m`, the kernel is conditionally positive definite. See [`isCondPosSemidef_of_completelyMonotone`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/KernelInterpolation/Micchelli.html#TauCeti.isCondPosSemidef_of_completelyMonotone) and [`isCondPosDef_of_completelyMonotone`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/KernelInterpolation/Micchelli.html#TauCeti.isCondPosDef_of_completelyMonotone).
- **Interpolation with polynomial augmentation** — for a conditionally positive definite kernel of order `m` and distinct centres unisolvent for polynomials of degree `< m`, the augmented system has exactly one solution, and it reproduces those polynomials (Wendland, Theorem 8.21). See [`existsUnique_augmentedInterpolant`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/KernelInterpolation/ConditionallyPositiveDefinite.html#TauCeti.existsUnique_augmentedInterpolant).
- **Strict Bochner** — if the support of a finite Borel measure has an interior point, its Fourier transform is strictly positive definite (Wendland, Theorem 6.8). See [`posDef_of_interior_support_nonempty`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Strict.html#MeasureTheory.Measure.posDef_of_interior_support_nonempty).
- **Wendland's functions are piecewise polynomials** — on `[0, 1]`, `φ_{d,k}` is a polynomial of degree exactly `⌊d/2⌋ + 3k + 1`, and it vanishes on `[1, ∞)` (Wendland, Theorems 9.12–9.13). See [`wendland_eq_polynomial`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Wendland/Basic.html#TauCeti.wendland_eq_polynomial).

### Notable definitions and infrastructure

- **The kernel interpolant and the power function** — [`kernelInterpolant`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/KernelInterpolation/Interpolant.html#TauCeti.kernelInterpolant) and [`powerFunction`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/KernelInterpolation/Interpolant.html#TauCeti.powerFunction) work for an arbitrary kernel. Layers 5 and 6 will state their estimates for them.
- **Conditional positive definiteness** — [`IsCondPosDef`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/KernelInterpolation/ConditionallyPositiveDefinite.html#TauCeti.IsCondPosDef) is defined through coefficient vectors that annihilate polynomials of degree `< m`, and order `0` is ordinary positive definiteness.
- **Wendland's operator and `φ_{d,k}`** — [`radialIntegral`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Wendland/Basic.html#TauCeti.radialIntegral) and [`wendland`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Wendland/Basic.html#TauCeti.wendland), the objects of Layer 2's smoothness and positive definiteness results and of the Wendland estimates in Layers 5 and 6.

### Roadmap coverage

- **Layer 4** is done.
- **Layer 1** is partial. 1.1 and the Gaussian of 1.2 are proved. The strict integrable characterisation of 1.2 is missing, as are the radial Fourier transform and Askey's theorem of 1.3, and Schoenberg's strict theorem and the inverse multiquadrics of 1.4. The inverse multiquadric kernel is defined, but its positive definiteness is not proved.
- **Layer 2** is partial. Wendland's operator, `φ_{d,k}`, its piecewise-polynomial form and the closed form for `k = 1` are proved. Still missing are the dimension walk (2.1), smoothness and positive definiteness (2.2), minimality (2.3) and Fourier decay (2.4).
- **Layer 3** is partial. 3.1 and 3.4 are done, including polynomial reproduction. 3.2 has sufficiency and strictness but not the converse. 3.3 has not begun.
- **Layer 5** is partial. 5.1 is done, with the fill distance, cones and the closed-ball lemma. Local polynomial reproduction, native-space smoothness and the Wendland error estimate (5.2–5.4) are absent.
- **Layer 6** is untouched. The tree index has no separation distance for centres.

## The frontier

- **Multiquadrics, powers and thin-plate splines (3.3)** — apply Micchelli's sufficiency and strictness to the three explicit profiles. What remains is computing their `m`-th derivatives and showing that these are completely monotone. Only `C^m` smoothness on `(0, ∞)` is required.
- **Smoothness of `φ_{d,k}` (2.2)** — show that the even extension is `C^{2k}`, on `ℝ` and radially on `ℝᵐ`. The piecewise-polynomial form is in place, but the vanishing of the odd low-degree coefficients and the order of the zero at `1` are not yet extracted.
- **Strict integrable characterisation (1.2)** — show that a continuous integrable function is strictly positive definite if its Fourier transform is nonnegative and not zero. Strict Bochner and the semidefinite criterion [`isPositiveDefiniteSub_iff_fourier_nonneg`](https://taucetiproject.org/docs/TauCeti/Analysis/Bochner/Fourier/Criterion.html#TauCeti.isPositiveDefiniteSub_iff_fourier_nonneg) are both in place. Askey's theorem and the positive definiteness of `φ_{d,k}` wait on it.
- **Local polynomial reproduction (5.2)** — the interior cone condition now exists. What remains is the norming-set argument with Bernstein and Markov inequalities on cones.
- **Separation distance (6.1)** — the definition and the spectral infimum are elementary. The eigenvalue bound of 6.2 also needs Bessel-function decay.
