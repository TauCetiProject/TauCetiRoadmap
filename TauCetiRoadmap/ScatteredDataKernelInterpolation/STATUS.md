<!--tauceti-status:v1 {"roadmap":"ScatteredDataKernelInterpolation","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"strict Bochner, the integrable characterisation, the Gaussian, Askey's and Schoenberg's strict theorems","state":"untouched"},{"id":"Layer 2","remaining":"Wendland's operator and the functions phi_{d,k} with smoothness, positive definiteness, minimality and Fourier decay","state":"untouched"},{"id":"Layer 3","remaining":"conditional positive definiteness, Micchelli's theorem and interpolation with polynomial augmentation","state":"untouched"},{"id":"Layer 4","remaining":"the interpolant, cardinal functions, power function and the native-space error bound","state":"untouched"},{"id":"Layer 5","remaining":"interior cone condition, local polynomial reproduction, native-space smoothness and the Wendland error estimate; only the fill distance exists","state":"partial"},{"id":"Layer 6","remaining":"separation distance, the smallest-eigenvalue lower bound and its Gaussian and Wendland instances","state":"untouched"}],"readme_sha":"8d2593616f14851893320f9544d4a6de9e5700c42585d2f9e9d69e998fbdea60","roadmap":"ScatteredDataKernelInterpolation","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: ScatteredDataKernelInterpolation

This file documents the status of the ScatteredDataKernelInterpolation roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has barely begun. Its only result so far is the fill distance of Layer 5.1 and its elementary properties. No theorem from any layer has been proved, and Layers 1–4 and 6 have nothing yet.

### Notable definitions and infrastructure

- **The fill distance** — [`fillDistance`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/KernelInterpolation/FillDistance.html#TauCeti.fillDistance) is the supremum over the domain of the extended distance to the nearest centre. It takes values in `ℝ≥0∞`, so an empty set of centres gives `∞`. This is the `h` in which local polynomial reproduction and the error estimate for Wendland's functions will be stated. The supporting lemmas cover the cases a later estimate will need. It [vanishes exactly when the domain lies in the closure of the centres](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/KernelInterpolation/FillDistance.html#TauCeti.fillDistance_eq_zero_iff). It is monotone in the domain and antitone in the centres. A [bound on it is equivalent to the same bound at every point](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/KernelInterpolation/FillDistance.html#TauCeti.fillDistance_le_iff) of the domain. That last lemma turns a hypothesis `h ≤ h₀` into the pointwise statement that a proof can use.

### Roadmap coverage

Layer 5 is partial. Within 5.1 only the fill distance exists, without the interior cone condition or the ball lemma. Local polynomial reproduction (5.2), smoothness of native-space functions (5.3) and the fill-distance estimate for Wendland's functions (5.4) have not been started. Layers 1 (strict positive definiteness), 2 (Wendland's functions), 3 (conditional positive definiteness), 4 (the interpolant and the power function) and 6 (separation distance and stability) are untouched.

## The frontier

- **Interior cone condition (5.1)** — define cones and `InteriorConeCondition`, and prove that a closed ball of radius `δ > 0` satisfies the condition with angle `π/3` and radius `δ` in dimension `d ≥ 1`. That completes 5.1 and needs nothing else from the roadmap.
- **The interpolant and the power function (Layer 4)** — the Gram matrix, the interpolant, the cardinal functions and the minimisation property of the power function are linear algebra over an arbitrary kernel. The error bound `|f(z) − s(z)| ≤ P(z) ‖f‖` then follows by projection in Tau Ceti's existing Kolmogorov space. This layer depends on none of Layers 1–3.
- **Strict Bochner (1.1)** — prove that a finite measure whose support has an interior point has a strictly positive definite transform, via the independence of exponentials on open sets. It rests only on Tau Ceti's Bochner theorem, and the integrable characterisation and the Gaussian (1.2) follow from it.
- **Separation distance (6.1)** — this is the companion definition to the fill distance and is equally elementary. The eigenvalue bound of 6.2 additionally needs 1.2 and Bessel decay.
- **Fill-distance estimate for Wendland's functions (5.4)** — the roadmap's main error theorem is still far off. It needs the smoothness of `φ_{d,k}` from Layer 2, local polynomial reproduction on cone domains (5.2) and derivative reproduction in the native space (5.3).
