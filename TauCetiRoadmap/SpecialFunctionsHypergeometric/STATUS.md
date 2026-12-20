<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsHypergeometric","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760","ts":"2026-12-14T02:32:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Gauss-specific regularizedGaussHypergeometric with joint holomorphy in (a,b,c,z), IsEulerContinuation uniqueness, 1.3 series/polynomial cases, symmetry and conjugation","state":"partial"},{"id":"Layer 2","remaining":"all of 2.1-2.2 on the cut plane, 15.5.2 and 15.5.5-15.5.10, 15.5.20-15.5.21, and the integer-shift reduction","state":"partial"},{"id":"Layer 3","remaining":"15.10.1 for the principal branch, 3.2 pairs on U0 and U-infinity, 15.10.9-15.10.10, the d/dc continuation and cases (c)-(e)","state":"partial"},{"id":"Layer 4","remaining":"4.1 on the cut plane and 15.4.8, 15.4.10-15.4.19; Dougall's sum; the limit at z = 1 on the cut plane","state":"partial"},{"id":"Layer 5","remaining":"15.8.1 on the cut plane, connection formulas 15.8.2-15.8.5, the jump 15.2.3, and the rest of Layer 5","state":"partial"},{"id":"Layer 6","remaining":"6.1 (15.6.2_5, 15.6.8, 15.6.9) and restating the loop and Mellin-Barnes integrals for the principal branch with all parameters","state":"partial"},{"id":"Layer 7","remaining":"15.8.13, 15.8.18, 15.8.20 on their printed regions; the other degree-two identities; 7.2 and 7.3","state":"partial"},{"id":"Layer 8","remaining":"15.8.31 and 15.8.33 on their printed regions; 15.8.32; the cubic behind 15.4.31; 8.2","state":"partial"},{"id":"Layer 9","remaining":"15.14.1 beyond Euler's region, 15.15.1 off the disk, 15.16.4-15.16.5 on the cut plane, and all of 9.4","state":"partial"}],"readme_sha":"bde5919f5b5a7c1a9a007a98b42112f3362ac588ce1b0f3ddf98c7c741caee18","roadmap":"SpecialFunctionsHypergeometric","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760"}-->
# Status: SpecialFunctionsHypergeometric

This file documents the status of the SpecialFunctionsHypergeometric roadmap up until `2255146` (2026-12-14T02:32:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Euler's integral (1.1) and the Papperitz theory (3.4) are finished, and every other layer has started. The Gauss-specific principal branch `regularizedGaussHypergeometric` is still not defined. The generalized hypergeometric development elsewhere in Tau Ceti does supply a principal continuation in `z` at fixed parameters. Most of the classical theory so far holds for Mathlib's series on the disk, near `z = 0`, for Euler's integral where it converges, or for a Mellin–Barnes continuation, not yet on the cut plane.

### Named results

- **Gauss's summation theorem**: for `Re(c − a − b) > 0` and `c ∉ {0, −1, −2, …}`, the series at `1` converges to `Γ(c) Γ(c − a − b)/(Γ(c − a) Γ(c − b))` ([`ordinaryHypergeometric_one`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/GaussSummation.html#Complex.ordinaryHypergeometric_one)). The regularized form holds for every `c`.
- **Barnes's integral**: on `−z ∈ slitPlane`, Euler's integral equals the Mellin–Barnes integral 15.6.6 ([`eulerIntegral_eq_mellinBarnes`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/MellinBarnes.html#Complex.eulerIntegral_eq_mellinBarnes)).
- **The fundamental solution pairs at `0`, `1` and `∞`**: the pairs 15.10.2, 15.10.4 and 15.10.6 solve 15.10.1 with Wronskians 15.10.3, 15.10.5 and 15.10.7, for all parameters in regularized form. At `0` the Wronskian is `(sin πc/π) z^{−c}(1 − z)^{c−a−b−1}` ([`wronskian_regularizedGaussHGFun_cpow_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/SolutionPairs/Basic.html#Complex.wronskian_regularizedGaussHGFun_cpow_mul)). These hold only where the series converge.
- **Ramanujan's cubic transformation**: `F(⅓, ⅔; 1; 1 − ((1 − z)/(1 + 2z))³) = (1 + 2z) F(⅓, ⅔; 1; z³)` near `z = 0` ([`ordinaryHypergeometric_ramanujan_eventuallyEq`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/CubicTransformation.html#TauCeti.ordinaryHypergeometric_ramanujan_eventuallyEq)). The quadratic transformations 15.8.13, 15.8.18 and 15.8.20 and the cubic 15.8.31 are proved the same way.
- **Riemann's equation reduces to Gauss's**: 15.11.7 holds in both directions, in the cross-ratio variable ([`riemannEquation_iff_hypergeometricEquation`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/RiemannEquation.html#TauCeti.riemannEquation_iff_hypergeometricEquation)).

### Notable definitions and infrastructure

- **The shift continuation `S_{p,q}`**: [`eulerIntegralShift`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/EulerIntegral/Shift.html#Complex.eulerIntegralShift) continues [Euler's normalized integral](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/EulerIntegral/Basic.html#Complex.eulerIntegral) by contiguous shifts. Each one is jointly holomorphic in `(a, b, c, z)` on an open region, the regions cover all parameters, and different shift counts agree where their regions overlap.
- **A generalized principal branch**: [`regularizedGeneralizedHypergeometric`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/GeneralizedHypergeometric/Basic.html#Complex.regularizedGeneralizedHypergeometric) has, when there is at most one more upper than lower parameter, a [principal continuation](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/GeneralizedHypergeometric/EulerIntegral.html#Complex.exists_isPrincipalContinuation) holomorphic on the cut plane. That continuation is [unique](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/GeneralizedHypergeometric/Basic.html#Complex.IsPrincipalContinuation.eqOn). It covers `₂F₁` as a function of `z`, but says nothing about holomorphy in the parameters.
- **The identity theorem on the cut plane**: [two functions analytic on `{1 − z ∈ slitPlane}` that agree on the unit disk agree everywhere](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SlitPlane.html#Complex.eqOn_setOf_one_sub_mem_slitPlane_of_eqOn_ball).

### Roadmap coverage

- **Layer 1** is partial. 1.1, the fixed-count `S_{p,q}` and the identity theorem are done, and a principal branch in `z` exists through the generalized function. Still open are the Gauss-specific `regularizedGaussHypergeometric` with joint holomorphy in all four variables, the `IsEulerContinuation` uniqueness, 1.3 beyond the terminating polynomials, and the symmetry and conjugation statements of 1.4.
- **Layer 3** is partial. 3.1 and 3.4 are done. 3.2 holds only on the disks of the series. In 3.3, 15.10.8 and its Wronskian hold on the slit unit disk, but 15.10.9, 15.10.10, the `∂_c` continuation and cases (c)–(e) are missing.
- **Layers 2, 4 and 5** are partial, with everything on the disk:
  - Layer 2 has the derivative, 15.5.3–15.5.4 and the contiguous relations 15.5.11–15.5.19.
  - Layer 4 has Gauss, Chu–Vandermonde, the circle trichotomy and 15.4.1–15.4.7 and 15.4.9. It lacks Dougall and 15.4.8 and 15.4.10–15.4.19.
  - Layer 5, which earlier reports called untouched, has [Euler's](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/EulerIntegral/EulerTransformation.html#Complex.regularizedGaussHGFun_euler) and [Pfaff's](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/EulerIntegral/Pfaff.html#Complex.regularizedGaussHGFun_pfaff_of_re_lt_half) transformations. A search found no connection formula and no jump across the cut.
- **Layers 7 and 8** are partial. They have only the germ identities at `0` named above, with no printed regions, 7.2, 7.3, 15.8.32 or 8.2.
- **Layers 6 and 9** are partial and unchanged. Layer 6 lacks 15.6.2_5, 15.6.8 and 15.6.9, and Layer 9 lacks all of 9.4.

## The frontier

- **The Gauss principal branch (1.2–1.4)**: define `regularizedGaussHypergeometric` and prove it jointly holomorphic. Both inputs are present: uniqueness of principal continuations in `z` and the jointly holomorphic `S_{p,q}`. Identifying the two on each region would give joint holomorphy. Most of Layers 2–9 waits on this.
- **Transformations on their printed regions (7.1, 8.1)**: carry 15.8.13–15.8.33 from germs at `0` to DLMF's regions with the identity theorem. Then derive Kummer's value, Gauss's second theorem and Bailey's sum (7.3) and the cubic values (8.2) from Gauss's sum.
- **Connection formulas (5.1)**: 15.8.4, 15.8.2, 15.8.3, 15.8.5 and the jump 15.2.3. The solution pairs, Gauss's sum and the Pfaff and Euler transformations are in place.
- **The remaining logarithmic cases (3.3)**: 15.10.9, 15.10.10, the `∂_c` continuation to `U₀`, and the transforms at `1` and `∞`.
- **Dougall's sum (4.2)**: the periodic Carlson lemma and the recurrence in `d` remain, and a search found neither.
