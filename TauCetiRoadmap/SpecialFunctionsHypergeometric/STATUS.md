<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsHypergeometric","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the statement that F has at most simple poles in c","state":"partial"},{"id":"Layer 2","remaining":"the operator identity 15.5.10; 15.5.19-15.5.21 for F on the cut plane (regularized differential-contiguous forms are in place)","state":"partial"},{"id":"Layer 3","remaining":"the 3.2 pairs on U0 and U-infinity, the d/dc continuation of the logarithmic solutions, cases (c)-(e)","state":"partial"},{"id":"Layer 4","remaining":"15.4.8 and 15.4.10-15.4.19 on their domains; the limit at z = 1 for the branch; Dougall's sum","state":"partial"},{"id":"Layer 5","remaining":"logarithmic connection formulas 15.8.6-15.8.12, Kummer's 24 solutions and their relations, the limits 15.4.21-15.4.23","state":"partial"},{"id":"Layer 6","remaining":"15.6.9, and restating the half-line, loop and Mellin-Barnes integrals for the principal branch with all parameters","state":"partial"},{"id":"Layer 7","remaining":"15.8.13-15.8.28 on their printed complex regions; 7.2; Kummer's 15.4.26, 15.4.27 and 15.4.29","state":"partial"},{"id":"Layer 8","remaining":"15.8.31 and 15.8.33 on their printed regions; 15.8.32; the cubic behind 15.4.31; 8.2","state":"partial"},{"id":"Layer 9","remaining":"15.14.1 beyond Euler's region, 15.15.1 for the branch, 8.14.6 and 8.19.25 with argument off the disk","state":"partial"}],"readme_sha":"bde5919f5b5a7c1a9a007a98b42112f3362ac588ce1b0f3ddf98c7c741caee18","roadmap":"SpecialFunctionsHypergeometric","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: SpecialFunctionsHypergeometric

This file documents the status of the SpecialFunctionsHypergeometric roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The principal branch [`𝐅(a, b; c; z)`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/PrincipalBranch/Basic.html#Complex.regularizedGaussHypergeometric) is defined on the cut plane for all complex parameters. On it, Gauss's equation, the derivative identities, the contiguous relations, Pfaff's and Euler's transformations and the four basic connection formulas are all proved. Layer 1 lacks one statement, and 5.1 is complete. Every layer is still partial: the solution pairs and the transformations of degree two and three are proved only for Mathlib's series near `0`, on a disk or on a real interval. Kummer's 24 solutions, the logarithmic connection formulas and Dougall's sum have not started.

### Named results

- **The connection formulas 15.8.2–15.8.5**: for all complex parameters, `𝐅(a, b; c; z)` is a combination of Gauss functions of `1/z`, `1/(1 − z)`, `1 − z` or `1 − 1/z`. The case `1 − z` is [`regularizedGaussHypergeometric_connection_one`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/PrincipalBranch/Connection.html#Complex.regularizedGaussHypergeometric_connection_one). The jump across the cut, 15.2.3, [follows](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/PrincipalBranch/Connection.html#Complex.tendsto_regularizedGaussHypergeometric_jump).
- **Pfaff's transformation on the cut plane**: 15.8.1 holds for all parameters, including at the poles of `F` in `c` ([`regularizedGaussHypergeometric_pfaff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/PrincipalBranch/Transformations.html#Complex.regularizedGaussHypergeometric_pfaff)). Euler's transformation is its companion.
- **Gauss's hypergeometric equation for the principal branch**: `𝐅(a, b; c; ·)` solves 15.10.1 on the whole cut plane for all parameters ([`regularizedGaussHypergeometric_hypergeometricEquation`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/PrincipalBranch/Derivative/Basic.html#Complex.regularizedGaussHypergeometric_hypergeometricEquation)).
- **Elliott's generalized Legendre relation**: 15.16.5 holds on the plane cut along both real rays, with DLMF's misprinted `Γ(½ + ν)` corrected to `Γ(½ + μ)` ([`gaussHypergeometric_legendreRelation`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/PrincipalBranch/Products.html#Complex.gaussHypergeometric_legendreRelation)).
- **Gauss's summation theorem**: for `Re(c − a − b) > 0` the series at `1` sums to `Γ(c) Γ(c − a − b)/(Γ(c − a) Γ(c − b))` ([`ordinaryHypergeometric_one`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/GaussSummation.html#Complex.ordinaryHypergeometric_one)).

### Notable definitions and infrastructure

- **Uniqueness of the continuation**: two continuations of Euler's integral that are entire in `b` and `c` [agree on the cut plane](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/PrincipalBranch/Basic.html#Complex.IsEulerContinuation.eq). This is why 𝐅 is well defined.
- **Identity theorems on cut planes**: one holds on [`{1 − z ∈ slitPlane}`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SlitPlane.html#Complex.eqOn_setOf_one_sub_mem_slitPlane_of_eqOn_ball). Another holds on the [plane cut along `(−∞, 0]` and `[1, ∞)`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SlitPlane.html#Complex.eqOn_slitPlane_inter_setOf_one_sub_mem_slitPlane_of_eqOn_ball), from agreement on the lens `‖z‖ < 1, ‖1 − z‖ < 1`. Identities proved for the series reach the branch through these.
- **The integer-shift reduction**: after a nonzero polynomial is cleared, every integer shift of `𝐅` is a polynomial combination of `𝐅(a, b; c; ·)` and `𝐅(a + 1, b; c; ·)` ([`exists_mvPolynomial_regularizedGaussHypergeometric_add_intCast`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/PrincipalBranch/IntegerShift.html#Complex.exists_mvPolynomial_regularizedGaussHypergeometric_add_intCast)).

### Roadmap coverage

- **Layer 1** is done except for one statement: that `F` has at most simple poles in `c`. 15.2.4 on the cut plane and the iterated limit 15.2.5 have now landed.
- **Layer 2** is done except for the operator identity 15.5.10. 15.5.1–15.5.9 and 15.5.11–15.5.18 hold on the cut plane. The differential–contiguous relations of the 15.5.19 type are there only in regularized form.
- **Layer 5** is partial. 5.1 is done, with 15.8.1–15.8.5 and the jump 15.2.3. Nothing for 5.2–5.5 was found for the branch, only 15.8.10 at `m = 0`, `b = a` for the series.
- **Layer 9** is partial. 9.1 is done and 9.3 now holds on the cut plane. 8.17.9 is in place, but 15.14.1 beyond Euler's region, 15.15.1 for the branch, and 8.14.6 and 8.19.25 off the disk are open.
- **Layers 3, 4 and 6** are partial. Layer 3 has the equation, Abel's identity and Papperitz, but its pairs are local. Layer 4 now has 15.4.6 on the cut plane, but not the trigonometric forms, the limit at `z = 1` for the branch, or Dougall's sum. Layer 6 lacks 15.6.9 and versions of its integrals for the branch.
- **Layers 7 and 8** are partial and unchanged: their transformations hold near `0` or on a real interval.

## The frontier

- **Solution pairs on `U₀` and `U∞` (3.2)**: no Wronskian has been stated for the branch. With 15.10.1 and the connection formulas in place, the pairs can now be moved off the disks of the series, and the `∂_c` continuation of the logarithmic solutions comes after that.
- **Logarithmic connection formulas and Kummer's solutions (5.2–5.4)**: 15.8.6–15.8.12 are the limits of 15.8.2 and 15.8.4, which are now proved, and Kummer's 24 solutions and their twenty relations build on them.
- **Limits at `z = 1` (4.2, 5.5)**: the limit of the branch at `1` (`tendsto_gaussHypergeometric_one`) and 15.4.21–15.4.23. The Euler transformation they need is in place.
- **Transformations on their printed regions (7.1, 8.1)**: 15.8.13–15.8.33 off the real interval. After that come Kummer's value 15.4.26 and the cubic values of 8.2.
- **The rest of 9.4 and 9.2**: 8.14.6 and 8.19.25 with the argument off the unit disk, 15.14.1 for all `c`, and 15.15.1 for the continued function.
