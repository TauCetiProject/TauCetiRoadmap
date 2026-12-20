<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsHypergeometric","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"15.2.3_5 for the principal branch and the limit c -\u003e -n, 15.2.4-15.2.6 on the cut plane, the poles of F in c","state":"partial"},{"id":"Layer 2","remaining":"2.1 and 2.2 on the cut plane beyond the two shift relations, 15.5.2, 15.5.5-15.5.10, 15.5.20-15.5.21, the integer-shift reduction","state":"partial"},{"id":"Layer 3","remaining":"15.10.1 for the principal branch, 3.2 pairs on U0 and U-infinity, the d/dc continuation and cases (c)-(e)","state":"partial"},{"id":"Layer 4","remaining":"4.1 on the cut plane and 15.4.8, 15.4.10-15.4.19; Dougall's sum; the limit at z = 1 on the cut plane","state":"partial"},{"id":"Layer 5","remaining":"15.8.1 on the cut plane, connection formulas 15.8.2-15.8.5, the jump 15.2.3, and the rest of Layer 5","state":"partial"},{"id":"Layer 6","remaining":"15.6.8, 15.6.9, and restating the half-line, loop and Mellin-Barnes integrals for the principal branch with all parameters","state":"partial"},{"id":"Layer 7","remaining":"15.8.13-15.8.28 on their printed complex regions; 7.2; Kummer's 15.4.26, 15.4.27 and 15.4.29","state":"partial"},{"id":"Layer 8","remaining":"15.8.31 and 15.8.33 on their printed regions; 15.8.32; the cubic behind 15.4.31; 8.2","state":"partial"},{"id":"Layer 9","remaining":"15.14.1 beyond Euler's region, 15.15.1 off the disk, 15.16.4-15.16.5 on the cut plane, and all of 9.4","state":"partial"}],"readme_sha":"bde5919f5b5a7c1a9a007a98b42112f3362ac588ce1b0f3ddf98c7c741caee18","roadmap":"SpecialFunctionsHypergeometric","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: SpecialFunctionsHypergeometric

This file documents the status of the SpecialFunctionsHypergeometric roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The principal branch is done. `𝐅(a, b; c; z)` is defined on the cut plane for all complex parameters and is jointly holomorphic, and Euler's integral (1.1) and the Papperitz theory (3.4) are finished. Every other layer is partial. Most identities still hold for Mathlib's series on the disk, near `z = 0` or on a real interval, and have not yet been carried to the cut plane.

### Named results

- **Joint holomorphy of the principal branch**: `(a, b, c, z) ↦ 𝐅(a, b; c; z)` is analytic on `ℂ³` times the cut plane ([`analyticAt_regularizedGaussHypergeometric`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/PrincipalBranch.html#Complex.analyticAt_regularizedGaussHypergeometric)).
- **Uniqueness of the continuation of Euler's integral**: two functions that are entire in `b` and in `c` and agree with Euler's integral where `0 < Re b < Re c` agree on the whole cut plane ([`IsEulerContinuation.eq`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/PrincipalBranch.html#Complex.IsEulerContinuation.eq)).
- **Gauss's summation theorem**: for `Re(c − a − b) > 0`, the series at `1` sums to `Γ(c) Γ(c − a − b)/(Γ(c − a) Γ(c − b))` ([`ordinaryHypergeometric_one`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/GaussSummation.html#Complex.ordinaryHypergeometric_one)).
- **Gauss's second summation theorem**: `F(a, b; (a + b + 1)/2; ½) = √π Γ((a + b + 1)/2)/(Γ((a + 1)/2) Γ((b + 1)/2))` ([`ordinaryHypergeometric_add_add_one_div_two_one_half`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Quadratic/Values.html#Complex.ordinaryHypergeometric_add_add_one_div_two_one_half)). It follows from the quadratic transformation 15.8.18, and Bailey's sum follows from 15.8.20 in the same way.
- **Barnes's integral**: on `−z ∈ slitPlane`, Euler's integral equals the Mellin–Barnes integral 15.6.6 ([`eulerIntegral_eq_mellinBarnes`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/MellinBarnes.html#Complex.eulerIntegral_eq_mellinBarnes)).

### Notable definitions and infrastructure

- **The shift continuation `S_{p,q}`**: [`eulerIntegralShift`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/EulerIntegral/Shift.html#Complex.eulerIntegralShift) continues Euler's integral by contiguous shifts, holomorphically on open regions that cover all parameters. The principal branch [is `S_{p,q}` on each region](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/PrincipalBranch.html#Complex.regularizedGaussHypergeometric_eq_eulerIntegralShift).
- **The identity theorem on the cut plane**: [two functions analytic on `{1 − z ∈ slitPlane}` that agree on the unit disk agree everywhere](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SlitPlane.html#Complex.eqOn_setOf_one_sub_mem_slitPlane_of_eqOn_ball). It is how disk identities now reach the principal branch.
- **Solutions at the singular points**: the pairs 15.10.2, 15.10.4 and 15.10.6 have explicit Wronskians. At `c = n` the logarithmic solutions 15.10.8–15.10.10 form [fundamental pairs](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/SolutionPairs/Logarithmic.html#Complex.wronskian_ordinaryHypergeometric_hypergeometricLogSolutionNegNat_ne_zero) with `F(a, b; n; z)`. All are local, on the disks of the series.

### Roadmap coverage

- **Layer 1** is partial.
  - Done: 1.1, 1.2 and 1.4's holomorphy, symmetry, conjugation and value at `0`, plus 15.2.1–15.2.2 from 1.3.
  - Open: 15.2.3_5 for the branch and the limit `c → −n`, 15.2.4–15.2.6 on the cut plane, and the poles of `F` in `c`.
- **Layer 2** is partial.
  - Done: the shift relations 15.5.15 and 15.5.16_5 on the cut plane. The derivative, 15.5.3–15.5.4 and 15.5.11–15.5.19 hold only on the disk.
  - Open: 15.5.2, 15.5.5–15.5.10, 15.5.20–15.5.21 and the integer-shift reduction.
- **Layer 3** is partial.
  - Done: Abel's identity, the span criterion and 3.4. The logarithmic cases 15.10.8–15.10.10 hold locally.
  - Open: 15.10.1 for the principal branch, 3.2 on `U₀` and `U∞`, the `∂_c` continuation and cases (c)–(e).
- **Layers 4, 5, 8 and 9** are partial and unchanged.
  - Layer 4 has Gauss, Chu–Vandermonde and 15.4.1–15.4.7 and 15.4.9 on the disk, but not Dougall.
  - Layer 5 has Euler's and Pfaff's transformations, but no connection formula or jump.
  - Layer 8 has 15.8.31 and Ramanujan's transformation near `0`.
  - Layer 9 lacks 9.4.
- **Layer 6** is partial.
  - Done: the loop integrals 15.6.2, 15.6.4 and 15.6.5 in Euler's region, Barnes's integrals 15.6.6–15.6.7, and now 15.6.2_5 for Euler's integral.
  - Open: 15.6.8, 15.6.9, and restating all of these for the principal branch.
- **Layer 7** is partial.
  - Done: 15.8.13 near `0`, 15.8.18 and 15.8.20 on a real interval, and 15.4.28 and 15.4.30.
  - Open: the printed complex regions, 15.8.14–15.8.28 otherwise, 7.2, and 15.4.26, 15.4.27 and 15.4.29.

## The frontier

- **The equation and derivatives for the principal branch (2.1, 3.1)**: prove that `𝐅` solves 15.10.1 on the cut plane and the `n`-th derivative formula there. With joint holomorphy and the identity theorem, both carry over from the disk.
- **The polynomial and pole cases (1.3)**: 15.2.3_5 for `regularizedGaussHypergeometric`, the limit `c → −n`, and 15.2.4–15.2.6 on the cut plane.
- **Transformations on their printed regions (7.1, 8.1)**: the identities are now proved near `0` or on a real interval. The principal branch now exists to carry them to DLMF's complex regions. After that come Kummer's value 15.4.26 and the cubic values of 8.2.
- **Connection formulas (5.1)**: 15.8.2–15.8.5 and the jump 15.2.3. A search found none; the solution pairs and the Pfaff and Euler transformations are in place.
- **Dougall's sum (4.2)**: a search found neither the periodic Carlson lemma nor the recurrence in `d`.
