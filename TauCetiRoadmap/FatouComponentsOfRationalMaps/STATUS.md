<!--tauceti-status:v1 {"roadmap":"FatouComponentsOfRationalMaps","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5","ts":"2026-12-26T00:27:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the sphere-map dictionary for rational maps (§0.1) and proper holomorphic maps between domains (§0.2)","state":"untouched"},{"id":"Layer 1","remaining":"hyperbolic domains and their disc coverings, the hyperbolic distance with Schwarz–Pick, shrinking balls and normality","state":"untouched"},{"id":"Layer 2","remaining":"classification of self-maps of a hyperbolic domain, the boundary fixed point of escaping maps, the snail lemma","state":"untouched"},{"id":"Layer 3","remaining":"images and preimages of Fatou components, limit functions on wandering components, Baker's lemma","state":"untouched"},{"id":"Layer 4","remaining":"global and parametric Koenigs (§4.1); Böttcher, Leau–Fatou, Fatou coordinates, basins, cycle counts, Siegel–Cremer (§§4.2–4.7)","state":"partial"},{"id":"Layer 5","remaining":"the five types of periodic component, their classification, rotation-domain boundaries and cycle bounds","state":"untouched"}],"readme_sha":"02a4f4836831e9ab12b77ee6b6dbc0c21c6aa259ee7d05bde8f84f185699b8eb","roadmap":"FatouComponentsOfRationalMaps","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5"}-->
# Status: FatouComponentsOfRationalMaps

This file documents the status of the FatouComponentsOfRationalMaps roadmap up until `f5dcd9f` (2026-12-26T00:27:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has just started. The local Koenigs linearization of §4.1 is proved. No other layer has a result: proper maps and the dictionary for rational maps (Layer 0), the hyperbolic metric (Layer 1), iteration on hyperbolic domains (Layer 2), Fatou components and Baker's lemma (Layer 3), and the classification of periodic components (Layer 5) have not begun.

### Named results

- **Koenigs' linearization theorem** — a holomorphic germ fixing `0` with multiplier `λ`, `λ ≠ 0` and `|λ| ≠ 1`, is conjugate near `0` to `w ↦ λw` by a coordinate `φ` with `φ(0) = 0` and `φ'(0) = 1` ([`AnalyticAt.exists_koenigs_coordinate`](https://taucetiproject.org/docs/TauCeti/Dynamics/Holomorphic/Local/Koenigs.html#AnalyticAt.exists_koenigs_coordinate)).
- **Uniqueness of the Koenigs coordinate** — the normalised coordinate is determined near `0`. The proof needs only a strict derivative of the germ at `0`, and in the attracting case only the multiplier condition ([`TauCeti.eventuallyEq_deriv_mul_of_comp_eq_mul`](https://taucetiproject.org/docs/TauCeti/Dynamics/Holomorphic/Local/Koenigs.html#TauCeti.eventuallyEq_deriv_mul_of_comp_eq_mul), [`TauCeti.eventuallyEq_deriv_mul_of_comp_eq_mul_of_norm_lt_one`](https://taucetiproject.org/docs/TauCeti/Dynamics/Holomorphic/Local/Koenigs.html#TauCeti.eventuallyEq_deriv_mul_of_comp_eq_mul_of_norm_lt_one)).
- **The Koenigs coordinate as a limit** — for `0 < |λ| < 1`, `gⁿ(z)/λⁿ` converges to the coordinate uniformly near `0` ([`TauCeti.exists_mem_nhds_tendstoUniformlyOn_iterate_div_pow`](https://taucetiproject.org/docs/TauCeti/Dynamics/Holomorphic/Local/Koenigs.html#TauCeti.exists_mem_nhds_tendstoUniformlyOn_iterate_div_pow)).

### Notable definitions and infrastructure

- **Geometric contraction near an attracting fixed point** — if `|g'(0)| < c ≤ 1`, every neighbourhood of `0` contains a ball that `g` maps into itself, on which `|gⁿ(z)| ≤ cⁿ|z|` ([`TauCeti.exists_ball_mapsTo_norm_iterate_le`](https://taucetiproject.org/docs/TauCeti/Dynamics/FixedPoints/Attracting.html#TauCeti.exists_ball_mapsTo_norm_iterate_le)). This is the estimate behind the limit formula. It should also serve for the attracting case of Layer 2 and for the basins of §4.5.

### Roadmap coverage

Layer 4 is partial. Of §4.1, the local statement is done: existence for `|λ| ≠ 0, 1`, uniqueness, and the limit formula. The global extension to the basin and the dependence on parameters remain. The rest of Layer 4 has nothing yet: Böttcher coordinates (§4.2), the Leau–Fatou flower (§4.3), Fatou coordinates (§4.4), basins and their critical points (§4.5), the count of nonrepelling cycles (§4.6), and the Siegel–Cremer alternative (§4.7). Layers 0, 1, 2, 3 and 5 are untouched. I searched the library for a sphere-map dictionary, proper maps between domains of the sphere, a hyperbolic distance on domains, the classification of self-maps, the snail lemma, Fatou components, Baker's lemma and the five component types, and found none of them. The degree theory for proper holomorphic maps that §0.2 specialises to domains already exists in Tau Ceti as the fibre-sum theorems, but its domain-level statements do not. The module `TauCeti/Dynamics/RationalMap/FatouComponent/DiscCoefficient` holds `∂̄`-equation lemmas, not results of this roadmap.

## The frontier

- **Global Koenigs coordinate (§4.1)** — extend the local coordinate along the dynamics to a surjective holomorphic `φ` on the whole basin of an attracting fixed point of a rational map, and identify its critical points. The local theorem and its uniqueness are in place.
- **Koenigs coordinates in families (§4.1)** — holomorphic dependence of the normalised `φ_t` on a parameter `t`. The uniform limit formula is the natural route.
- **Böttcher coordinates (§4.2)** — conjugate a germ `a zⁿ + ⋯` with `n ≥ 2` to `w ↦ wⁿ`, unique up to an `(n − 1)`-st root of unity, and extend `|φ|` to the basin. The README lists an external formalization of the local statement that could be coordinated with.
- **Proper maps between domains (§0.2)** — the boundary criterion, composition and restriction, and the unbranched-implies-covering statement. The fibre-sum degree theory these specialise already exists.
- **Hyperbolic domains (§1.1)** — the disc covering of a domain of the sphere omitting three points, obtained by transporting the pointed covers of ConformalMappingPartII. Every later layer builds on it.
