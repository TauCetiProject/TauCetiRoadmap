<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsHypergeometric","to_sha":"1fb0789b2d6f20cffded6f99a9f4739c45dbb791","ts":"2026-12-02T03:34:05Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2-1.4: define regularizedGaussHypergeometric, uniqueness and shift-construction existence, series/polynomial cases, identity principle on the cut plane","state":"partial"},{"id":"Layer 2","remaining":"all of 2.1-2.2 on the cut plane for the principal branch; only disk forms of the derivative and two shift relations exist","state":"partial"},{"id":"Layer 3","remaining":"15.10.1 for the principal branch, solution pairs and Wronskians (3.2), logarithmic cases (3.3), rest of 3.4","state":"partial"},{"id":"Layer 4","remaining":"elementary closed forms (4.1), Dougall's sum, the limit at z = 1 on the cut plane, and the sum on the circle as Abel limit","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"6.1 (15.6.2_5, 15.6.8, 15.6.9) and restating the loop and Mellin-Barnes integrals for the principal branch with all parameters","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"15.14.1 beyond Euler's region, 15.15.1 off the disk, 15.16.4-15.16.5 on the cut plane, and all of 9.4","state":"partial"}],"readme_sha":"bde5919f5b5a7c1a9a007a98b42112f3362ac588ce1b0f3ddf98c7c741caee18","roadmap":"SpecialFunctionsHypergeometric","to_sha":"1fb0789b2d6f20cffded6f99a9f4739c45dbb791"}-->
# Status: SpecialFunctionsHypergeometric

This file documents the status of the SpecialFunctionsHypergeometric roadmap up until `1fb0789` (2026-12-02T03:34:05Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Euler's integral (1.1) is finished, and a large body of the classical theory now exists for Mathlib's series on the disk, for Euler's integral where it converges, and for a Mellin–Barnes continuation on `−z ∈ slitPlane`. The principal branch `𝐅` on the cut plane (1.2–1.4), which the roadmap is built around, has not been started. The Pfaff–Euler and connection formulas and the quadratic and cubic transformations (Layers 5, 7, 8) are untouched.

### Named results

- **Gauss's summation theorem** — for `Re(c − a − b) > 0` and `c ∉ {0, −1, −2, …}`, the series at `z = 1` converges to `Γ(c) Γ(c − a − b)/(Γ(c − a) Γ(c − b))` ([`ordinaryHypergeometric_one`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/GaussSummation.html#Complex.ordinaryHypergeometric_one)), and the [regularized form](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/GaussSummation.html#Complex.regularizedGaussHGFun_one) holds for every `c`.
- **Euler's integral equals the series** — for `0 < Re b < Re c` and `‖z‖ < 1`, the normalized Euler integral is Mathlib's `regularizedGaussHGFun` ([`regularizedGaussHGFun_eq_eulerIntegral`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/EulerIntegral/Basic.html#Complex.regularizedGaussHGFun_eq_eulerIntegral)).
- **Barnes's integral** — Euler's integral is given by the Mellin–Barnes integral 15.6.6 on `−z ∈ slitPlane` ([`eulerIntegral_eq_mellinBarnes`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/MellinBarnes.html#Complex.eulerIntegral_eq_mellinBarnes)), and by 15.6.7 in `1 − z` on the whole cut plane ([`eulerIntegral_eq_mellinBarnes_one_sub`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/MellinBarnes.html#Complex.eulerIntegral_eq_mellinBarnes_one_sub)).
- **Abel's identity for the hypergeometric equation** — on a connected open subset of `slitPlane ∩ {1 − z ∈ slitPlane}`, the Wronskian of two solutions of 15.10.1 is a constant multiple of `z^{−c}(1 − z)^{c−a−b−1}` ([`exists_wronskian_eq_mul_cpow_mul_one_sub_cpow_of_hypergeometricEquation`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/AbelIdentity.html#IsOpen.exists_wronskian_eq_mul_cpow_mul_one_sub_cpow_of_hypergeometricEquation)). The [span criterion](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/AbelIdentity.html#IsOpen.exists_eq_mul_add_mul_of_hypergeometricEquation) follows from it.
- **The Burchnall–Chaundy product formula** — DLMF 15.16.3 in regularized form, for all parameters, on the disks where it is printed ([`hasSum_regularizedGaussHGFun_mul_regularizedGaussHGFun`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Products.html#Complex.hasSum_regularizedGaussHGFun_mul_regularizedGaussHGFun)).

### Notable definitions and infrastructure

- **Euler's normalized integral** — [`eulerIntegral`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/EulerIntegral/Basic.html#Complex.eulerIntegral), now [holomorphic in `(a, b, c, z)`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/EulerIntegral/Holomorphy.html#Complex.analyticOnNhd_eulerIntegral_joint) on its region. This is the input that the shift construction of 1.2 needs.
- **The Mellin–Barnes continuation** — [`mellinBarnesRegularizedGaussHGFun`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Barnes/Continuation.html#Complex.mellinBarnesRegularizedGaussHGFun) continues `𝐅` to `−z ∈ slitPlane` for `a, b ∉ −ℕ`, and it is [jointly holomorphic in all four variables](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Barnes/Continuation.html#Complex.analyticOnNhd_mellinBarnesRegularizedGaussHGFun). It is built on the separating contour, whose [independence of the line](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Barnes/Contour.html#Complex.hypergeometricMellinBarnes_eq) is proved.
- **Loop integrals** — the `(1+)`, `(0+)` and infinite loops and [Pochhammer's double loop](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Loop/Pochhammer.html#Complex.eulerIntegral_eq_hypergeometricPochhammerLoop) are defined as explicit contour pieces. Each is shown to be holomorphic and is identified with Euler's integral in its region and with the series on the disk.

### Roadmap coverage

Layer 1 is partial: 1.1 is done, but the definition, uniqueness and existence of `regularizedGaussHypergeometric` (1.2), its series and polynomial cases (1.3) and the identity principle on the cut plane (1.4) are open. Only the terminating polynomials of Mathlib's series from 1.3 exist. Layers 2, 3, 4, 6 and 9 are partial, with results proved for the series, for Euler's integral or for the Mellin–Barnes function but not for `𝐅` on the cut plane:
- Layer 2 has the derivative and the shift relations 15.5.15 and 15.5.16_5 on the disk.
- Layer 3 has Abel's identity, the span criterion and 15.11.7 from the hypergeometric equation to Riemann's.
- Layer 4 has Gauss's sum, Chu–Vandermonde and the convergence trichotomy on the circle, but not 4.1 or Dougall.
- Layer 6 has 15.6.2–15.6.7 in the forms above.
- In Layer 9, 9.1 is done. 15.14.1 holds in Euler's region, 15.15.1 holds for `‖z‖ > 1`, 15.16.1–15.16.3 hold, and 15.16.4–15.16.5 hold only on the disk or lens. 9.4 is open.

Layers 5, 7 and 8 are untouched.

## The frontier

- **The principal branch (1.2)** — prove the two shift relations for Euler's integral on its region, build the fixed-count functions `S_{p,q}` with their compatibility, and prove uniqueness (`IsEulerContinuation.eq`) and existence. The shift relations themselves are proved on the disk only, for the series. Most of Layers 2–9 waits on this.
- **The identity principle on the cut plane (1.4)** — the star-shapedness argument for `{1 − z ∈ slitPlane}`. A version for `−z ∈ slitPlane` already serves the Mellin–Barnes continuation; the `1 − z` version does not need 1.2.
- **15.10.1 and the solution pairs (3.1–3.2)** — show that `𝐅` solves the equation and compute the Wronskians of the pairs at `0`, `1` and `∞`. With Abel's identity and Gauss's sum in hand, this is what stands between the library and the connection formula 15.8.4.
- **Dougall's sum (4.2)** — the vertical-strip Gamma bounds it needs are now in Tau Ceti. What remains is the periodic Carlson lemma and the recurrence in `d`.
- **The sum on the unit circle (4.3)** — the convergence trichotomy is proved, but the identification of the sum with the Abel limit of the function is not.
