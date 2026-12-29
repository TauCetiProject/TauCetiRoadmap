<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsHypergeometric","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the iterated limit 15.2.5 and the statement that F has at most simple poles in c","state":"partial"},{"id":"Layer 2","remaining":"15.5.3-15.5.10 and 15.5.19-15.5.21 on the cut plane (15.5.3, 15.5.4, 15.5.19 hold only on the disk)","state":"partial"},{"id":"Layer 3","remaining":"the 3.2 pairs on U0 and U-infinity, the d/dc continuation of the logarithmic solutions, cases (c)-(e)","state":"partial"},{"id":"Layer 4","remaining":"15.4.6, 15.4.8, 15.4.10-15.4.19 on the cut plane; the limit at z = 1 for the branch; Dougall's sum","state":"partial"},{"id":"Layer 5","remaining":"15.8.1 on the cut plane, connection formulas 15.8.2-15.8.5, the jump 15.2.3, and the rest of Layer 5","state":"partial"},{"id":"Layer 6","remaining":"15.6.9, and restating the half-line, loop and Mellin-Barnes integrals for the principal branch with all parameters","state":"partial"},{"id":"Layer 7","remaining":"15.8.13-15.8.28 on their printed complex regions; 7.2; Kummer's 15.4.26, 15.4.27 and 15.4.29","state":"partial"},{"id":"Layer 8","remaining":"15.8.31 and 15.8.33 on their printed regions; 15.8.32; the cubic behind 15.4.31; 8.2","state":"partial"},{"id":"Layer 9","remaining":"15.14.1 beyond Euler's region, 15.15.1 off the disk, 15.16.4-15.16.5 on the cut plane, and all of 9.4","state":"partial"}],"readme_sha":"bde5919f5b5a7c1a9a007a98b42112f3362ac588ce1b0f3ddf98c7c741caee18","roadmap":"SpecialFunctionsHypergeometric","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: SpecialFunctionsHypergeometric

This file documents the status of the SpecialFunctionsHypergeometric roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The principal branch [`𝐅(a, b; c; z)`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/PrincipalBranch/Basic.html#Complex.regularizedGaussHypergeometric) exists on the cut plane for all complex parameters. It is jointly holomorphic, solves Gauss's equation, and satisfies the derivative formula and all of Gauss's contiguous relations 15.5.11–15.5.18 there. Every layer is partial. The solution pairs, transformations of degree two and three, and the product formulas are still proved for Mathlib's series near `0`, on the disk or on a real interval. The connection formulas, Dougall's sum and 9.4 have not started.

### Named results

- **Gauss's hypergeometric equation for the principal branch**: `𝐅(a, b; c; ·)` solves 15.10.1 on the whole cut plane for all parameters ([`regularizedGaussHypergeometric_hypergeometricEquation`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/PrincipalBranch/Derivative.html#Complex.regularizedGaussHypergeometric_hypergeometricEquation)).
- **Joint holomorphy of the principal branch**: `(a, b, c, z) ↦ 𝐅(a, b; c; z)` is analytic on `ℂ³` times the cut plane ([`analyticAt_regularizedGaussHypergeometric`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/PrincipalBranch/Basic.html#Complex.analyticAt_regularizedGaussHypergeometric)). Euler's integral has [only one such continuation](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/PrincipalBranch/Basic.html#Complex.IsEulerContinuation.eq).
- **Gauss's summation theorem**: for `Re(c − a − b) > 0`, the series at `1` sums to `Γ(c) Γ(c − a − b)/(Γ(c − a) Γ(c − b))` ([`ordinaryHypergeometric_one`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/GaussSummation.html#Complex.ordinaryHypergeometric_one)).
- **Gauss's second summation theorem**: `F(a, b; (a + b + 1)/2; ½) = √π Γ((a + b + 1)/2)/(Γ((a + 1)/2) Γ((b + 1)/2))` ([`ordinaryHypergeometric_add_add_one_div_two_one_half`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Quadratic/Values.html#Complex.ordinaryHypergeometric_add_add_one_div_two_one_half)). It follows from the quadratic transformation 15.8.18.
- **Barnes's integral**: where `−z` lies in the slit plane, Euler's integral equals the Mellin–Barnes integral 15.6.6 ([`eulerIntegral_eq_mellinBarnes`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/MellinBarnes.html#Complex.eulerIntegral_eq_mellinBarnes)).

### Notable definitions and infrastructure

- **The shift continuation `S_{p,q}`**: [`eulerIntegralShift`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/EulerIntegral/Shift.html#Complex.eulerIntegralShift) continues Euler's integral by contiguous shifts, and the principal branch is glued from these pieces.
- **Identity theorems on cut planes**: there is one on [`{1 − z ∈ slitPlane}`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SlitPlane.html#Complex.eqOn_setOf_one_sub_mem_slitPlane_of_eqOn_ball) and one on [`{1 − zᵐ ∈ slitPlane}`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SlitPlane.html#Complex.eqOn_setOf_one_sub_pow_mem_slitPlane_of_eqOn_ball). They are how identities proved on the disk reach the branch, including those with arguments `z²` and `−z²`.
- **The integer-shift reduction**: after clearing a nonzero polynomial denominator, every integer shift of `𝐅` is a combination of `𝐅(a, b; c; ·)` and `𝐅(a + 1, b; c; ·)` with polynomial coefficients ([`exists_mvPolynomial_regularizedGaussHypergeometric_add_intCast`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/PrincipalBranch/IntegerShift.html#Complex.exists_mvPolynomial_regularizedGaussHypergeometric_add_intCast)).

### Roadmap coverage

- **Layer 1** is done apart from two items of 1.3. Proved: 1.1, 1.2, 1.4, 15.2.1–15.2.2, 15.2.3_5 with its limit `c → −n`, 15.2.4 on the cut plane, and 15.2.6. Open: the iterated limit 15.2.5, and the statement that `F` has at most simple poles in `c`.
- **Layer 2** is partial. Proved on the cut plane: 15.5.1–15.5.2, 15.5.11–15.5.18 in both forms, and the integer-shift reduction. 15.5.3, 15.5.4 and 15.5.19 hold only on the disk. 15.5.5–15.5.10 and 15.5.20–15.5.21 have not been found.
- **Layer 3** is partial. Proved: 15.10.1 for the branch, Abel's identity, the span criterion and 3.4. The pairs 15.10.2–15.10.7 and the logarithmic cases are proved only locally. Open: 3.2 on `U₀` and `U∞`, the `∂_c` continuation, and cases (c)–(e).
- **Layer 4** is partial. Proved: Gauss's sum, Chu–Vandermonde, the circle of convergence, and 15.4.1–15.4.5, 15.4.7 and 15.4.9 on their domains. Open: 15.4.6 (proved only on the disk), 15.4.8, 15.4.10–15.4.19, the limit at `z = 1` for the branch, and Dougall's sum.
- **Layer 5** is partial. Euler's and Pfaff's transformations hold for the series. There is no connection formula and no jump.
- **Layer 6** is partial. Proved: the loop integrals, Barnes's 15.6.6–15.6.7, 15.6.2_5, and 15.6.8 for the branch. Open: 15.6.9, and restating the other integrals for the branch.
- **Layers 7, 8 and 9** are partial and unchanged. Transformations hold near `0` or on a real interval, not on DLMF's regions. Kummer's 15.4.26 and the cubic values are missing, and so is 9.4.

## The frontier

- **The remaining derivative identities (2.1, 2.2)**: 15.5.3–15.5.10 and 15.5.19–15.5.21 on the cut plane. With the branch's derivative formula and the identity theorem in place, the disk versions of 15.5.3, 15.5.4 and 15.5.19 should carry over directly.
- **Solution pairs on `U₀` and `U∞` (3.2, 3.3)**: now that the branch solves 15.10.1, the pairs and their Wronskians can be moved off the disks of the series. The `∂_c` continuation of the logarithmic solutions comes next.
- **The remaining elementary forms (4.1)**: 15.4.6 and 15.4.17–15.4.19 on the cut plane, and the trigonometric forms 15.4.8 and 15.4.10–15.4.16.
- **Connection formulas (5.1)**: 15.8.2–15.8.5 and the jump 15.2.3. A search found none. The Pfaff and Euler transformations they need are in place.
- **Transformations on their printed regions (7.1, 8.1)**: 15.8.13–15.8.33 off the real interval, then Kummer's value 15.4.26 and the cubic values of 8.2.
