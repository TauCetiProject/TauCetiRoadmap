<!--tauceti-status:v1 {"roadmap":"ConformalMappingPartII","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"meromorphic trivial local monodromy (0.5) and simultaneous algebraic pole clearing (0.6)","state":"partial"},{"id":"Layer 1","remaining":"hyperbolic uniformization (1.1), then the conformal radius, extremality, deck groups, cusp comparison and the roots cover (1.3-1.12)","state":"partial"},{"id":"Layer 2","remaining":"Hempel's accessory parameters, their constraints and symmetric values, and the roots-cover Schwarzian and inverse equation (2.5-2.9)","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"matching the actual covering inverse (4.5), zero-balanced continuation (4.6), the explicit digamma bound (4.7) and the uniform remainder (4.8)","state":"partial"},{"id":"Layer 5","remaining":"the boundary limit of the inverse ratio and the conformal-radius theorem (5.4-5.5)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"uniform transfer from small radii (9.5) and the cover-specific mean-growth argument (9.6-9.19)","state":"partial"}],"readme_sha":"bade15c329618227fc757ac87b43d2743657cc14d218619e62707e5515b7cb4c","roadmap":"ConformalMappingPartII","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: ConformalMappingPartII

This file documents the status of the ConformalMappingPartII roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Neither summit is proved: not the conformal-radius theorem |F_N′(0)| = γ_N, and not the uniform circle-mean bound. Everything that avoids covering theory is now largely in place. Layers 3 and 7 are done, the Gamma side of the radius formula is complete, and Layer 0 has its existence theory. Layer 9 reaches the logarithmic-derivative estimate. Layer 1 has pointed covers but no uniformization, so the roots cover does not yet exist, and Layers 6 and 8 have not begun.

### Named results

- **The positive expansion of the Gamma radius**: for every N ≥ 2, γ_N = 16^(1/N)(1 + ζ(3)/(2N³) + 3ζ(5)/(8N⁵) + E_N) with 0 < E_N ≤ 3/N⁶. It is the expansion half of the first main theorem: `TauCeti.exists_pos_forall_gammaRadius_eq`.
- **Nevanlinna's quotient representation**: a function g holomorphic near a closed disc has a multiplier h with h(0) = 1 that keeps both log|h| and log|hg| below m(R,g) + ε on the boundary. A [converse bound](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ValueDistribution/QuotientRepresentation.html#AnalyticOnNhd.proximity_top_le_max_sSup_log_norm) shows that m(R,g) is optimal: [`AnalyticOnNhd.exists_log_norm_le_proximity_add`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ValueDistribution/QuotientRepresentation.html#AnalyticOnNhd.exists_log_norm_le_proximity_add).
- **The zero-free logarithmic derivative estimate**: for g zero-free near the closed radius-R disc with |g(0)| = 1 and 0 < r < R, m(r,g′/g) ≤ log⁺((m(R,g)/r)·R/(R−r)) + log 2 + 1/e: [`AnalyticOnNhd.proximity_logDeriv_top_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ValueDistribution/Proximity/LogDeriv.html#AnalyticOnNhd.proximity_logDeriv_top_le).
- **The global initial-value theorem**: on a simply connected domain, every initial jet of an analytic monic linear equation extends to a unique solution on the whole domain, so the solution space has dimension n: [`TauCeti.LinearEquation.exists_isSolution_of_isSimplyConnected`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Complex/Continuation.html#TauCeti.LinearEquation.exists_isSolution_of_isSimplyConnected).
- **The disc-local first main theorem**: for f meromorphic only on a disc, |T_D(r,f) − T_D(r,1/(f−a)) − log|c(f,a)|| ≤ log⁺|a| + log 2: `MeromorphicOn.abs_discCharacteristic_sub_discCharacteristic_one_div_sub_sub_log_le`.

### Notable definitions and infrastructure

- [`TauCeti.inverseRatio`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/Inverse/RootsCover.html#TauCeti.inverseRatio) is the hypergeometric ratio J_N, the candidate inverse of the roots cover. It comes with J_N(0) = 0, J_N′(0) = 1, rotation equivariance and its first Taylor correction. Its numerator and denominator are explicit solutions of the inverse-cover equation with Wronskian −1. Theorem 4.5 will identify it with |F_N′(0)|·ψ_N.
- [`TauCeti.PointedCover`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/PointedCover.html#TauCeti.PointedCover) is a holomorphic universal covering of a plane domain by the disc that sends 0 to a given point. Any two such covers differ by a unique rotation, so their derivative norms at 0 agree, and holomorphic maps lift through them.
- `TauCeti.discCharacteristic` and `TauCeti.discCounting` localize Nevanlinna theory to compact subdiscs, so it applies to covering maps of 𝔻 that do not extend to the plane.

### Roadmap coverage

Layers 3 and 7 are done: Layer 3 includes the Herglotz logarithm, the phase identity, radial smoothing, the quotient representation and its optimality (3.1–3.8). Layer 0 is done except for meromorphic local bases and algebraic pole clearing (0.5–0.6). Layer 2 has the Schwarzian, its chain rule, Möbius invariance and the Schwarzian equation (2.1–2.4), but none of the accessory-parameter work (2.5–2.9). Layer 4 has the Gauss equation, the descended equation with its two hypergeometric solutions, and the inverse-ratio germ (4.1–4.4). It also has the digamma monotonicity behind 4.7, but not the matching with the actual cover, the zero-balanced continuation or the uniform remainder. Layer 5 is done except for the boundary limit and the radius theorem (5.4–5.5). Layer 9 has 9.1–9.4. Layer 1 has only pointed-cover uniqueness and lifting (1.2). Layers 6 and 8 are untouched.

## The frontier

- **Uniform transfer from small radii (9.5)**: an elementary radius choice combined with radial monotonicity of proximity, which Layer 7 already supplies.
- **Zero-balanced hypergeometric continuation (4.6–4.8)**: the connection formula for ₂F₁(a,a;2a;1−x) near x = 0, the explicit digamma bound ψ(k+1) − ψ(k+a) ≤ ψ(2) − ψ(5/4), and the uniform remainder. These need only series, Gamma and digamma facts, and they feed both 5.4 and 8.1.
- **Meromorphic local bases (0.5–0.6)**: punctured solution germs, trivial local monodromy and simultaneous pole clearing. The germ-space initial-value theorem they need is now in place.
- **Hyperbolic uniformization (1.1)**: the largest prerequisite, needing surface Perron and Dirichlet theory. It blocks the existence of pointed covers, the conformal radius (1.3–1.5), the roots cover, Hempel's accessory parameters (2.5–2.9), the cover matching 4.5, the radius theorem 5.5, Layers 6 and 8, and the cover-specific estimates in Layer 9.
- **The roots-cover Schwarzian (2.8–2.9)**: the rational Schwarzian of the inverse cover. The Schwarzian equation and both explicit solutions are ready, but this step waits on 1.7 and Hempel's formula.
