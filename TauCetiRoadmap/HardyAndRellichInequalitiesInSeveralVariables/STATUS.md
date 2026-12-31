<!--tauceti-status:v1 {"roadmap":"HardyAndRellichInequalitiesInSeveralVariables","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"strictness (1.2): the inequality is strict for p \u003e 1 and nonzero compactly supported u","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"Rellich's inequality for n ≥ 5 and its best constant","state":"untouched"},{"id":"Layer 4","remaining":"Hardy's inequality for the distance to the boundary of an open convex set","state":"untouched"}],"readme_sha":"6d2b655f7c6fac1b7a3977b05298fcaccc319a7d93ecd7d5731f50deee7969df","roadmap":"HardyAndRellichInequalitiesInSeveralVariables","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: HardyAndRellichInequalitiesInSeveralVariables

This file documents the status of the HardyAndRellichInequalitiesInSeveralVariables roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Hardy's inequality with power weights is proved, together with its best constant and its failure at the critical exponent. The only part of Layer 1 still missing is strictness. Layer 2, the ground state identity and the logarithmic remainder, is done. Rellich's inequality (Layer 3) and the inequality for convex domains (Layer 4) have not been started.

### Named results

- **Hardy's inequality with power weights** — for `p ≥ 1`, real `s` and a `C¹` function `u` with values in a normed space, `∫ |u|^p |x|^(s − p) ≤ (p/|n + s − p|)^p ∫ |Du|^p |x|^s`. This covers both compactly supported `u` with `p < n + s` and `u` vanishing at the origin with `p > n + s`, on any finite-dimensional real normed space with an additive Haar measure ([`hardy_fderiv_rpow_weight_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Inequalities/Hardy/Euclidean/Basic.html#TauCeti.hardy_fderiv_rpow_weight_le)).
- **The best constant in Hardy's inequality** — for every `c < (p/|n + s − p|)^p` a smooth real function supported in a compact subset of `E ∖ {0}` violates the inequality with constant `c`. This holds for every `p > 0` on a nontrivial inner product space ([`hardy_fderiv_rpow_weight_sharp`](https://taucetiproject.org/docs/TauCeti/Analysis/Inequalities/Hardy/Euclidean/Sharp.html#TauCeti.hardy_fderiv_rpow_weight_sharp)).
- **No Hardy inequality at the critical exponent** — when `p = n + s` no finite constant works. In particular `∫ u²/|x|²` is not controlled by `∫ |∇u|²` in the plane ([`hardy_fderiv_rpow_weight_critical_unbounded`](https://taucetiproject.org/docs/TauCeti/Analysis/Inequalities/Hardy/Euclidean/Sharp.html#TauCeti.hardy_fderiv_rpow_weight_critical_unbounded)).
- **The ground state identity** — for real `C¹` `u` with compact support away from the origin, `∫ |∇u|² − ((n − 2)/2)² ∫ u²/|x|² = ∫ |x|^(2 − n) |∇(|x|^((n − 2)/2) u)|²`, for every additive Haar measure ([`groundState_identity`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Hardy/GroundState.html#TauCeti.groundState_identity)).
- **Hardy's inequality with a logarithmic remainder** — for real `C¹` `u` supported in the ball of radius `R` and vanishing near the origin, the Dirichlet energy controls the inverse-square term plus `(1/4) ∫ u²/(|x|² log²(R/|x|))` ([`hardy_log_remainder`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Hardy/LogRemainder.html#ContDiff.hardy_log_remainder)).

### Notable definitions and infrastructure

- **The radial logarithmic profile** `r ↦ r^(−a) φ(log r)`, extended by zero ([`radialLogProfile`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Hardy/Radial/LogProfile.html#TauCeti.radialLogProfile)). It comes with its derivative, smoothness and compact support away from zero, which makes it the test family behind both sharpness statements. With `a = (n − 4)/2` it is also the family that the Rellich best-constant argument calls for.
- **Integration in logarithmic polar coordinates** ([`lintegral_norm_rpow_neg_finrank_mul_comp_log_norm`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Radial/LogPolar.html#TauCeti.lintegral_norm_rpow_neg_finrank_mul_comp_log_norm)): `∫ |x|^(−n) G(log|x|) = n μ(B₁) ∫ G`. A power-weighted variant turns any radial integrand whose powers combine into the scale-invariant weight into a one-variable integral.

### Roadmap coverage

Layer 1 is done except for 1.2: inequality 1.1, best constant 1.3 and critical exponent 1.4 are all in the tree. Strictness for nonzero compactly supported `u` when `p > 1` was searched for and not found in several variables. Only the half-line strict forms it would be built from are present. Layer 2 is done: the ground state identity (2.1) and the logarithmic remainder (2.2) are both proved, the latter also in a variant for every real `R` whose sphere misses the support. Layers 3 and 4 are untouched. The tree has no inequality bounding `∫ u²/|x|⁴` by `∫ (Δu)²`, and no Hardy inequality for the distance to the boundary of a convex set. The pointwise Hardy inequality for zero-boundary Sobolev functions, proved elsewhere in the tree with a maximal function, is a different statement.

## The frontier

- **Strictness of Hardy's inequality (1.2)** — what remains is the multidimensional statement for `n ≥ 1`, `p > 1` and nonzero `u`. The ray-wise inputs exist as the strict half-line forms [`hardy_rpow_weight_lt`](https://taucetiproject.org/docs/TauCeti/Analysis/Inequalities/Hardy/Strict.html#TauCeti.hardy_rpow_weight_lt) and [`hardy_tail_rpow_weight_lt`](https://taucetiproject.org/docs/TauCeti/Analysis/Inequalities/Hardy/Strict.html#TauCeti.hardy_tail_rpow_weight_lt). What is left is the open set of directions where `u` is nonzero and strict monotonicity of the integral over the sphere.
- **Rellich's inequality (3.1)** — `(n(n − 4)/4)² ∫ u²/|x|⁴ ≤ ∫ (Δu)²` for `n ≥ 5`. Its one Layer 1 input, Hardy's inequality at `p = 2`, `s = −2`, is available. Still needed: integration by parts against `|x|^(−2)` with `Δ|x|^(−2) = −2(n − 4)|x|^(−4)`, Cauchy–Schwarz, and the cutoff argument removing the assumption that `u` vanishes near `0`.
- **The Rellich constant is best possible (3.2)** — the test family and the logarithmic polar integration are in place. Still missing is the radial Laplacian formula `Δ(r^(−a) φ(log r))` in terms of `φ″`, `φ′` and `φ`, along with the limit as `R → ∞`.
- **Hardy's inequality for convex domains (Layer 4)** — the one-dimensional input [`hardy_deriv_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Inequalities/Hardy/Integral.html#TauCeti.hardy_deriv_le) exists. Nothing else on the route is in the tree: the line-by-line inequality, the averaging constant over the sphere, and the supporting-hyperplane comparison of `d_ν` with `d`.
