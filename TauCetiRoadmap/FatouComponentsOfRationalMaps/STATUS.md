<!--tauceti-status:v1 {"roadmap":"FatouComponentsOfRationalMaps","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the sphere-map dictionary for rational maps (§0.1) and proper holomorphic maps between domains (§0.2)","state":"untouched"},{"id":"Layer 1","remaining":"hyperbolic domains and their disc coverings, the hyperbolic distance with Schwarz–Pick, shrinking balls and normality","state":"untouched"},{"id":"Layer 2","remaining":"classification of self-maps of a hyperbolic domain, the boundary fixed point of escaping maps, the snail lemma","state":"untouched"},{"id":"Layer 3","remaining":"images and preimages of Fatou components, limit functions on wandering components, Baker's lemma","state":"untouched"},{"id":"Layer 4","remaining":"global and parametric Koenigs; Böttcher |φ| on the basin; Leau–Fatou, Fatou coordinates, basins, cycle counts, Siegel–Cremer (§§4.3–4.7)","state":"partial"},{"id":"Layer 5","remaining":"the five types of periodic component, their classification, rotation-domain boundaries and cycle bounds","state":"untouched"}],"readme_sha":"960effc9b90af97862ac14f05526d8dfd02e7bf6e42ee5645171ab2c0b917854","roadmap":"FatouComponentsOfRationalMaps","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: FatouComponentsOfRationalMaps

This file documents the status of the FatouComponentsOfRationalMaps roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The two local normal forms at a non-indifferent fixed point are proved: Koenigs linearization for `0 < |λ| ≠ 1` and Böttcher coordinates for superattracting germs, each with its uniqueness statement. Layer 4 is otherwise open. Layers 0, 1, 2, 3 and 5 have not begun.

### Named results

- **Koenigs' linearization theorem** — a holomorphic germ fixing `0` with multiplier `λ`, where `λ ≠ 0` and `|λ| ≠ 1`, is conjugate near `0` to `w ↦ λw` by a coordinate `φ` with `φ'(0) = 1` ([`AnalyticAt.exists_koenigs_coordinate`](https://taucetiproject.org/docs/TauCeti/Dynamics/Holomorphic/Local/Koenigs.html#AnalyticAt.exists_koenigs_coordinate)). The coordinate is unique ([`TauCeti.eventuallyEq_deriv_mul_of_comp_eq_mul`](https://taucetiproject.org/docs/TauCeti/Dynamics/Holomorphic/Local/Koenigs.html#TauCeti.eventuallyEq_deriv_mul_of_comp_eq_mul)).
- **The Koenigs coordinate as a limit** — for `0 < |λ| < 1`, `gⁿ(z)/λⁿ` converges to the normalised coordinate uniformly near `0` ([`TauCeti.exists_mem_nhds_tendstoUniformlyOn_iterate_div_pow`](https://taucetiproject.org/docs/TauCeti/Dynamics/Holomorphic/Local/Koenigs.html#TauCeti.exists_mem_nhds_tendstoUniformlyOn_iterate_div_pow)).
- **Böttcher's theorem** — a germ `a zⁿ + ⋯` with `n ≥ 2` and `a ≠ 0` is conjugate near `0` to `w ↦ wⁿ` ([`TauCeti.exists_boettcher_coordinate`](https://taucetiproject.org/docs/TauCeti/Dynamics/Holomorphic/Local/Boettcher.html#TauCeti.exists_boettcher_coordinate)). A form with prescribed derivative gives a solution with `φ'(0) = c` for every `c` with `c^(n−1) = u(0)`, where `g = zⁿ u` ([`TauCeti.exists_boettcher_coordinate_of_eventually_eq_pow_mul`](https://taucetiproject.org/docs/TauCeti/Dynamics/Holomorphic/Local/Boettcher.html#TauCeti.exists_boettcher_coordinate_of_eventually_eq_pow_mul)).
- **Uniqueness of the Böttcher coordinate** — any two Böttcher coordinates differ by an `(n − 1)`-st root of unity. The proof needs `g` only to be differentiable at `0` ([`TauCeti.exists_pow_eq_one_and_eventuallyEq_const_mul_of_comp_eq_pow`](https://taucetiproject.org/docs/TauCeti/Dynamics/Holomorphic/Local/Boettcher.html#TauCeti.exists_pow_eq_one_and_eventuallyEq_const_mul_of_comp_eq_pow)).

### Notable definitions and infrastructure

- **Geometric contraction near an attracting fixed point** — if `|g'(0)| < c ≤ 1`, every neighbourhood of `0` contains a ball that `g` maps into itself, on which `|gⁿ(z)| ≤ cⁿ|z|` ([`TauCeti.exists_ball_mapsTo_norm_iterate_le`](https://taucetiproject.org/docs/TauCeti/Dynamics/FixedPoints/Attracting.html#TauCeti.exists_ball_mapsTo_norm_iterate_le)). The Koenigs limit formula rests on this estimate, and it should also serve the attracting case of Layer 2 and the basins of §4.5.

### Roadmap coverage

Layer 4 is partial. §4.1 has its local statement: existence, uniqueness and the limit formula. Its global extension to the basin and its holomorphic dependence on parameters remain. §4.2 has the local Böttcher theorem with uniqueness. The continuous extension of `|φ|` to the basin of a superattracting fixed point of a rational map remains. §§4.3–4.7 have nothing: the Leau–Fatou flower, Fatou coordinates, basins and their critical points, the count of nonrepelling cycles, and the Siegel–Cremer alternative. Layers 0, 1, 2, 3 and 5 are untouched. I searched the tree index for the sphere-map dictionary (§0.1), proper maps between domains (§0.2), hyperbolic domains and their disc coverings, a hyperbolic distance on domains, the classification of self-maps, the snail lemma, Fatou components, Baker's lemma and the five component types, and found none of them. The library does have the hyperbolic distance of the unit disc with Schwarz–Pick and holomorphic covers of plane sets, but these are the disc-level inputs the README lists as supplied, not the domain-level statements of Layer 1. The module `TauCeti/Dynamics/RationalMap/FatouComponent/DiscCoefficient` holds `∂̄`-equation lemmas, not results of this roadmap.

## The frontier

- **Böttcher potential on the basin (§4.2)** — extend `|φ|` to a continuous function on the basin of a superattracting fixed point of a rational map, satisfying `|φ(f(z))| = |φ(z)|ⁿ`, by pulling back along iterates. The local coordinate and its uniqueness are in place.
- **Global Koenigs coordinate (§4.1)** — extend the local coordinate to a surjective holomorphic `φ` on the whole basin of an attracting fixed point, and identify its critical points as the preimages of critical points of `f`.
- **Koenigs coordinates in families (§4.1)** — show that the normalised `φ_t` is holomorphic in `(t, z)`. The uniform limit formula is the natural route.
- **The Leau–Fatou flower (§4.3)** — attracting and repelling petals for `z + a zⁿ⁺¹ + ⋯`, the prerequisite for Fatou coordinates (§4.4) and parabolic basins.
- **Proper maps and hyperbolic domains (§0.2, §1.1)** — the boundary criterion and degree theory for proper maps between domains of the sphere, and the disc covering of a domain omitting three points. Every later layer builds on these. The fibre-sum degree theory and the pointed covers of ConformalMappingPartII are the inputs.
