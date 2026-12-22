<!--tauceti-status:v1 {"roadmap":"ConformalMappingPartII","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"meromorphic trivial local monodromy (0.5) and simultaneous algebraic pole clearing (0.6)","state":"partial"},{"id":"Layer 1","remaining":"hyperbolic uniformization (1.1), then the conformal radius, extremality, deck groups, cusp comparison and the roots cover (1.3-1.12)","state":"partial"},{"id":"Layer 2","remaining":"Hempel's accessory parameters, their constraints and symmetric values, and the roots-cover Schwarzian and inverse equation (2.5-2.9)","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"cover matching (4.5), the 2F1(a,a;2a;1-x) identity (4.6), the explicit constant of 4.7, the a-derivative form of 4.8","state":"partial"},{"id":"Layer 5","remaining":"the boundary limit of the inverse ratio and the conformal-radius theorem (5.4-5.5)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"uniform transfer from small radii (9.5) and the cover-specific estimates (9.6, 9.11-9.19)","state":"partial"}],"readme_sha":"fc92b123d142bd2a05d41e6c5835aeafe831e7d93a66bb96545fcf27df98011a","roadmap":"ConformalMappingPartII","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: ConformalMappingPartII

This file documents the status of the ConformalMappingPartII roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Neither summit is proved: not the conformal-radius theorem |F_N′(0)| = γ_N, and not the uniform circle-mean bound. Layers 3 and 7 are done, and the Gamma side of the radius formula is complete. Layer 9 now has the logarithmic-derivative estimate and the pivot machinery in general form, and Layer 4 has uniform bounds on the zero-balanced series. Layer 1 has pointed covers but no uniformization, so the roots cover F_N does not yet exist. Layers 6 and 8 have not begun.

### Named results

- **The positive expansion of the Gamma radius**: for every N ≥ 2, γ_N = 16^(1/N)(1 + ζ(3)/(2N³) + 3ζ(5)/(8N⁵) + E_N) with 0 < E_N ≤ 3/N⁶. This is the expansion half of the first main theorem: [`TauCeti.exists_pos_forall_gammaRadius_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/GammaRadius.html#TauCeti.exists_pos_forall_gammaRadius_eq).
- **Nevanlinna's quotient representation**: if g is holomorphic near a closed disc, there is a multiplier h with h(0) = 1 such that log|h| and log|hg| both stay below m(R,g) + ε on the boundary, and m(R,g) cannot be improved: [`AnalyticOnNhd.exists_log_norm_le_proximity_add`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ValueDistribution/QuotientRepresentation.html#AnalyticOnNhd.exists_log_norm_le_proximity_add).
- **The zero-free logarithmic derivative estimate**: if g is zero-free near the closed radius-R disc with |g(0)| = 1, then m(r,g′/g) ≤ log⁺((m(R,g)/r)·R/(R−r)) + log 2 + 1/e: [`AnalyticOnNhd.proximity_logDeriv_top_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ValueDistribution/Proximity/LogDeriv.html#AnalyticOnNhd.proximity_logDeriv_top_le).
- **The disc-local first main theorem**: if f is meromorphic only on a disc, then |T_D(r,f) − T_D(r,1/(f−a)) − log|c(f,a)|| ≤ log⁺|a| + log 2.: [`MeromorphicOn.abs_discCharacteristic_sub_discCharacteristic_one_div_sub_sub_log_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ValueDistribution/Disc/Characteristic.html#MeromorphicOn.abs_discCharacteristic_sub_discCharacteristic_one_div_sub_sub_log_le).
- **The pivot characteristic lower bound**: if f is meromorphic on a closed disc and vanishes at the centre, then N·T(r,f) − log 4 ≤ T(r, p_N∘f). It drives the large-N mean-growth argument: [`MeromorphicOn.mul_discCharacteristic_sub_log_four_le_discCharacteristic_pivotMap`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ValueDistribution/Disc/PivotMap.html#MeromorphicOn.mul_discCharacteristic_sub_log_four_le_discCharacteristic_pivotMap).

### Notable definitions and infrastructure

- [`TauCeti.inverseRatio`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/Inverse/RootsCover.html#TauCeti.inverseRatio) is the hypergeometric ratio J_N, the candidate inverse of the roots cover. It is normalized with J_N′(0) = 1 and is rotation equivariant. Theorem 4.5 will identify it with the actual inverse.
- [`TauCeti.zeroBalancedSeries`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/ZeroBalanced.html#TauCeti.zeroBalancedSeries) is the logarithmic series for ₂F₁(a,a;2a;1−x) near x = 0. It is analytic on the slit disc, and its constant term and its behaviour at 0 are known. Its k ≥ 1 tail is bounded, and is Lipschitz in a, uniformly for a ∈ [0,1]. These are the inputs to the cusp asymptotics of 8.1.
- [`TauCeti.PointedCover`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/PointedCover.html#TauCeti.PointedCover) is a holomorphic universal covering of a plane domain by the disc that sends 0 to a given point. Any two differ by a unique rotation.

### Roadmap coverage

Layers 3 and 7 are done. Layer 0 is done except for meromorphic local bases and algebraic pole clearing (0.5–0.6). Its global initial-value theorem on simply connected domains is proved. Layer 1 has only pointed-cover uniqueness and lifting (1.2). Layer 2 has the Schwarzian, its chain rule, Möbius invariance and the Schwarzian equation (2.1–2.4), but no accessory-parameter work (2.5–2.9).

Layer 4 has 4.1–4.4 and the series side of 4.6. It also has the digamma monotonicity of 4.7, in both variables. The uniform tail bounds of 4.8 are proved for the series, in Lipschitz rather than derivative form. Still missing are the cover matching (4.5) and the identity of the series with ₂F₁(a,a;2a;1−x). Layer 5 is done except for the boundary limit and the radius theorem (5.4–5.5).

Layer 9 has 9.1–9.4, 9.7, 9.8 and 9.10, as well as 9.9 for any f with f′ ≠ 0. Uniform transfer from small radii (9.5) and everything specific to the cover (9.6, 9.11–9.19) remain. Layers 6 and 8 are untouched.

## The frontier

- **The zero-balanced connection formula (4.6)**: what remains is equality with the native ₂F₁(a,a;2a;1−x) on the lens |x| < 1, |1−x| < 1. The identity theorem then gives the continuation, and it carries the series bounds of 4.8 over to the continued function that 5.4 and 8.1 use.
- **Uniform transfer from small radii (9.5)**: an elementary choice of radius plus the radial monotonicity of proximity that Layer 7 supplies.
- **Closing 4.7 and 4.8 as stated**: the constant ψ(2) − ψ(5/4) is the proved two-variable monotonicity evaluated at k = 1, a = 1/4, and it is not yet recorded. It is also open whether the Lipschitz tail bound is enough for 8.1 or an a-derivative bound is still needed.
- **Meromorphic local bases (0.5–0.6)**: punctured solution germs, trivial local monodromy and simultaneous pole clearing. The germ-space initial-value theorem they need is in place.
- **Hyperbolic uniformization (1.1)**: the largest prerequisite, needing the surface Perron and Dirichlet theorems. It blocks the existence of the roots cover and, through it, 1.3–1.12, 2.5–2.9, 4.5, 5.5, Layers 6 and 8, and the cover-specific half of Layer 9.
