<!--tauceti-status:v1 {"roadmap":"EinsteinEvolutionAndBlackHolesDictionary","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the Einstein–scalar and Einstein–Maxwell–scalar systems, their trace forms, divergence identities and spherical Maxwell fields","state":"untouched"},{"id":"Layer 2","remaining":"spherically symmetric spacetimes, area radius, Hawking mass, double-null gauge and the reduced equations (R1)–(R5)","state":"untouched"},{"id":"Layer 3","remaining":"KNAdS and Kerr-star charts, Kerr–Schild/boosted/rotated Kerr, RN–(A)dS, and §3.4's double-null and Eddington–Finkelstein forms","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"918369e0fc90482d3682872e07f3f620b036c9868eb534e5fc4ae1bf10acaf26","roadmap":"EinsteinEvolutionAndBlackHolesDictionary","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: EinsteinEvolutionAndBlackHolesDictionary

This file documents the status of the EinsteinEvolutionAndBlackHolesDictionary roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the explicit tortoise coordinates of §3.4 exist so far, and only as its worked Checks. Nothing from the Einstein–matter systems, spherical symmetry, the Kerr–Newman–(anti-)de Sitter family, data and developments, null infinity or singular boundaries has landed under this roadmap.

### Named results

- **The Schwarzschild tortoise coordinate** — r + 2M log(r − 2M) is a primitive of 1/D for D = 1 − 2M/r, including the flat case and negative mass ([`hasDerivAt_schwarzschildTortoise`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Lorentzian/Model/Tortoise.html#TauCeti.Manifold.hasDerivAt_schwarzschildTortoise)). For negative mass it has a finite limit at the centre ([`tendsto_schwarzschildTortoise_zero`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Lorentzian/Model/Tortoise.html#TauCeti.Manifold.tendsto_schwarzschildTortoise_zero)).
- **The Reissner–Nordström tortoise coordinates** — the subextremal coordinate is written through the two distinct horizon radii ([`hasDerivAt_reissnerNordstromTortoise`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Lorentzian/Model/Tortoise.html#TauCeti.Manifold.hasDerivAt_reissnerNordstromTortoise)), and the extremal one is given at a double horizon ([`hasDerivAt_extremalReissnerNordstromTortoise`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Lorentzian/Model/Tortoise.html#TauCeti.Manifold.hasDerivAt_extremalReissnerNordstromTortoise)). The extremal case is the double root that §3.2 insists must not be excluded.

### Roadmap coverage

Layer 3 is partial. Only the tortoise Checks of §3.4 are in place, for Schwarzschild, subextremal and extremal Reissner–Nordström and negative mass. The rest of §3.4 is open: the double-null form −D du dv, the Eddington–Finkelstein forms and the asymptotic Checks. So are §3.1 Kerr–Newman–(anti-)de Sitter, §3.2 Kerr-star charts, §3.3 Kerr–Schild, boosted and rotated Kerr, and §3.5 Reissner–Nordström–(anti-)de Sitter. Layers 1, 2, 4, 5 and 6 are untouched. A search of the tree finds no Einstein–scalar or Einstein–Maxwell–scalar system, Hawking or renormalised mass, double-null spherical metric, Cauchy or characteristic development, conformal completion, null infinity, black-hole region or naked singularity. The supplier side is further along. The Einstein tensor and the vacuum Einstein condition exist upstream ([`einsteinTensor`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/LeviCivita/Nondegenerate/Curvature/Einstein.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.einsteinTensor)). So do the time-oriented Schwarzschild exterior and double null foliations. These belong to other roadmaps.

## The frontier

- **The tortoise double-null chart (§3.4)** — with the coordinates in hand, what remains is g = −D du dv + r²γ, the double-null chart with Ω² = D (and −D where D < 0), and the ingoing and outgoing Eddington–Finkelstein forms. The remaining Checks are the de Sitter case r_* = artanh r and the behaviour of r_* at the ends of the interval.
- **Reissner–Nordström–(anti-)de Sitter (§3.5)** — the metric with its Coulomb field, the Einstein–Maxwell equations on each interval of {D ≠ 0}, Gauss charge e and ϖ_Λ ≡ M. It needs the Maxwell stress and the trace form of §1.2.
- **The Einstein–matter systems (Layer 1)** — the trace forms and divergence identities for the Einstein–scalar and Einstein–Maxwell–scalar systems. These are the vocabulary every later layer uses. The Einstein tensor and the vacuum condition are already available upstream.
- **Hawking mass in double-null gauge (§2.2)** — the formula m = (r/2)(1 + 4Ω⁻²∂_u r ∂_v r), its gauge invariance and the local constancy of ϖ_Λ (`hasFDerivAt_renormalisedMass` in `Suggested.lean`), stated in coordinates and not dependent on the quotient construction of §2.1.
- **Kerr–Newman–(anti-)de Sitter in coordinates (§3.1–§3.2)** — `det_knadsMetric`, `knadsMetric_einsteinMaxwell` and the Kerr-star extension across every zero of Δ_r. These are the roadmap's first headline statement, and none of them has begun.
