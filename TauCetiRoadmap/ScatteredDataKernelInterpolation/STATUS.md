<!--tauceti-status:v1 {"roadmap":"ScatteredDataKernelInterpolation","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac","ts":"2026-12-26T16:54:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"radial Fourier transform and Askey's theorem on truncated powers (1.3)","state":"partial"},{"id":"Layer 2","remaining":"dimension walk, positive definiteness of phi_{d,k}, minimal degree and uniqueness, two-sided Fourier decay","state":"partial"},{"id":"Layer 3","remaining":"the converse of Micchelli's theorem (3.2)","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"local polynomial reproduction, native-space smoothness and the Wendland fill-distance error estimate (5.2-5.4)","state":"partial"},{"id":"Layer 6","remaining":"separation distance, the smallest-eigenvalue lower bound and its Gaussian and Wendland instances","state":"untouched"}],"readme_sha":"8d2593616f14851893320f9544d4a6de9e5700c42585d2f9e9d69e998fbdea60","roadmap":"ScatteredDataKernelInterpolation","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac"}-->
# Status: ScatteredDataKernelInterpolation

This file documents the status of the ScatteredDataKernelInterpolation roadmap up until `7e5df54` (2026-12-26T16:54:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 4 is done. Layer 3 is done except for the converse of Micchelli's theorem. Layer 1 is done except for the radial Fourier transform and Askey's theorem. Layer 2 has Wendland's functions, their piecewise-polynomial form and their `C^{2k}` smoothness, but not their positive definiteness. Layer 5 has only its geometric preliminaries, and Layer 6 (stability) has not begun.

### Named results

- **The error bound of kernel interpolation** — in the native space of a positive semidefinite kernel, the interpolant is the orthogonal projection onto the span of the kernel sections at the centres, so `|f(z) − s(z)| ≤ P(z) ‖f‖` (Wendland, Theorem 11.4, without derivatives). See [`abs_sub_kernelInterpolant_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/KernelInterpolation/NativeSpace.html#TauCeti.abs_sub_kernelInterpolant_le).
- **Micchelli's theorem, sufficient direction** — if `φ` is continuous on `[0, ∞)` and `C^m` on `(0, ∞)`, and `(−1)^m φ^{(m)}` is completely monotone, then `φ(‖x − y‖²)` is conditionally positive semidefinite of order `m` in every dimension. It is definite when `φ` is not a polynomial of degree `≤ m`. See [`isCondPosDef_of_completelyMonotone`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/KernelInterpolation/Micchelli.html#TauCeti.isCondPosDef_of_completelyMonotone).
- **Multiquadrics, powers and thin-plate splines** — `(−1)^{⌈β⌉}(c² + ‖x − y‖²)^β`, `(−1)^{⌈β/2⌉}‖x − y‖^β` and `(−1)^{k+1}‖x − y‖^{2k} log ‖x − y‖` are conditionally positive definite of orders `⌈β⌉`, `⌈β/2⌉` and `k + 1` (Wendland, Corollary 8.18). See [`isCondPosDef_multiquadric`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/KernelInterpolation/Multiquadric.html#TauCeti.isCondPosDef_multiquadric) and [`isCondPosDef_thinPlate`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/KernelInterpolation/Multiquadric.html#TauCeti.isCondPosDef_thinPlate).
- **Schoenberg's theorem, strict form** — for `ψ` right-continuous at `0`, `ψ(‖x − y‖²)` is strictly positive definite in every dimension exactly when `ψ` is completely monotone and not constant. The inverse multiquadrics follow from it. See [`posDef_sq_norm_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/CompletelyMonotone.html#TauCeti.posDef_sq_norm_iff) and [`posDef_imqKernel`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/Gaussian.html#TauCeti.posDef_imqKernel).
- **Strict positive definiteness of integrable functions** — a continuous integrable function is strictly positive definite exactly when it is bounded and its Fourier transform is nonnegative and not zero (Wendland, Theorem 6.11). See [`posDef_iff_of_integrable`](https://taucetiproject.org/docs/TauCeti/Analysis/Bochner/Fourier/Strict.html#TauCeti.posDef_iff_of_integrable).

### Notable definitions and infrastructure

- **The kernel interpolant and the power function** — [`kernelInterpolant`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/KernelInterpolation/Interpolant.html#TauCeti.kernelInterpolant) and [`powerFunction`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/KernelInterpolation/Interpolant.html#TauCeti.powerFunction) work for an arbitrary kernel. Layers 5 and 6 will state their estimates for them.
- **Conditional positive definiteness** — [`IsCondPosDef`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/KernelInterpolation/ConditionallyPositiveDefinite.html#TauCeti.IsCondPosDef) is defined through coefficients that annihilate polynomials of degree `< m`. It carries Micchelli's theorem and interpolation with polynomial augmentation, whose unique solvability is [`existsUnique_augmentedInterpolant`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/KernelInterpolation/ConditionallyPositiveDefinite.html#TauCeti.existsUnique_augmentedInterpolant).
- **Wendland's functions `φ_{d,k}`** — [`wendland`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Wendland/Basic.html#TauCeti.wendland) is a piecewise polynomial of degree `⌊d/2⌋ + 3k + 1`, and it is [`C^{2k}` as a radial function](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Wendland/Smooth.html#TauCeti.contDiff_wendland_norm) on every real inner product space. That smoothness is what the Layer 5 error estimate for Wendland's functions will consume.

### Roadmap coverage

- **Layer 4** is done.
- **Layer 3** is partial. Sections 3.1, 3.3 and 3.4 are done. Section 3.2 has sufficiency and strictness, with `C^m` in place of `C^∞`, but not the converse.
- **Layer 1** is partial. Sections 1.1, 1.2 and 1.4 are done. Earlier reports listed Schoenberg's strict theorem and the inverse multiquadrics as missing, but both are in the tree. Section 1.3 is absent: the tree has neither a radial Fourier transform nor Askey's theorem.
- **Layer 2** is partial. Wendland's operator, `φ_{d,k}`, its piecewise-polynomial form, the closed form for `k = 1` and `C^{2k}` smoothness are proved. Still missing are the dimension walk (2.1), positive definiteness (2.2), minimality and uniqueness (2.3) and two-sided Fourier decay (2.4).
- **Layer 5** is partial. Section 5.1 is done: the fill distance, cones and the closed-ball lemma. Local polynomial reproduction, native-space smoothness and the Wendland fill-distance estimate (5.2–5.4) are absent.
- **Layer 6** is untouched. The tree has no separation distance for centres.

## The frontier

- **Radial Fourier transform and Askey's theorem (1.3)** — define `radialFourier` and prove that `(1 − ‖x‖)₊^ℓ` is strictly positive definite for `ℓ ≥ ⌊d/2⌋ + 1`. The strict integrable criterion that the case `d = 1` needs is now in place. The other cases draw on the radial Fourier formula of SpecialFunctionsMotionGroupsBessel and the truncated-power theorem of SecondOrderRandomFields.
- **Positive definiteness of `φ_{d,k}` (2.2)** — needs the dimension walk of 2.1 and Askey's theorem. Smoothness is done, so this is the last open item of 2.2.
- **Converse of Micchelli's theorem (3.2)** — the plan is induction on `m`. Its base case is the semidefinite Schoenberg theorem, of which the strict form is already proved.
- **Local polynomial reproduction (5.2)** — the interior cone condition exists. What remains is the norming-set argument with Bernstein and Markov inequalities on cones.
- **Separation distance (6.1)** — the definition and the spectral infimum are elementary. The eigenvalue bound of 6.2 also needs Bessel-function decay.
