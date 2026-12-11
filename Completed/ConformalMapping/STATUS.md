<!--tauceti-status:v1 {"roadmap":"ConformalMapping","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871","ts":"2026-12-06T19:17:05Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the argument principle for integer cycles; finite zero sets and multiplicity transport in the form of 0.2","state":"partial"},{"id":"Layer 1","remaining":"compact iff closed and locally bounded in C(Ω, ℂ); closedness of normalized univalent families","state":"partial"},{"id":"Layer 2","remaining":"the Cayley comparison of half-plane and disc distances with transported metric and geodesics","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"straightening charts for real-analytic arcs, reflection through them, removability of a rectifiable arc","state":"partial"},{"id":"Layer 5","remaining":"index of a continuous loop, general Jordan index theorem, continuous-boundary argument principle, Darboux injectivity, analytic-arc extension","state":"partial"},{"id":"Layer 6","remaining":"polygon orientation and turning data, source infinity at a finite vertex, bounded disc formula, unbounded affine stabilizer","state":"partial"}],"readme_sha":"1ff78f1dd2bd6341c9c4369ab43ba234f47af70867a73509384332bf3c87d1c1","roadmap":"ConformalMapping","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871"}-->
# Status: ConformalMapping

This file documents the status of the ConformalMapping roadmap up until `c1b405a` (2026-12-06T19:17:05Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer's central theorem is proved, but only Layer 3 meets the specification in full. The README's remaining end theorems are still open: the Jordan index theorem for an arbitrary Jordan curve, Darboux boundary injectivity, and source infinity at a finite vertex.

### Named results

- **The Riemann mapping theorem** — every nonempty, simply connected, proper open subset of `ℂ` admits a holomorphic bijection onto the unit disc, with normalized and uniqueness forms ([`riemannMapping`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/Analysis/Complex/Conformal/RiemannMapping/Existence.html#TauCeti.riemannMapping)).
- **The Jordan curve theorem** — the complement of a plane Jordan curve has exactly two components, a connected inside and an unbounded outside, and the curve is the frontier of each ([`natCard_connectedComponents_compl_eq_two`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/PlaneSeparation/Inside.html#TauCeti.IsJordanCurve.natCard_connectedComponents_compl_eq_two)).
- **Carathéodory's boundary correspondence** — a Riemann map onto the inside of a Jordan curve extends to a homeomorphism of the closed disc onto the filled inside ([`exists_homeomorph_closedBall_filledHull`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/Jordan/Complement.html#TauCeti.IsJordanCurve.exists_homeomorph_closedBall_filledHull)), with the matching statement for the [outside](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/Jordan/Complement.html#TauCeti.IsJordanCurve.exists_homeomorph_compl_ball_compl_filledHull_sdiff).
- **The Schwarz–Christoffel theorem** — a bounded domain whose boundary is a polygonal Jordan curve is the image of the upper half-plane under an affine image of the Schwarz–Christoffel primitive, reentrant corners allowed and three prevertices fixing the map ([`exists_bijOn_const_mul_schwarzChristoffelPrimitive_add_of_isJordanCurve_frontier`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/SchwarzChristoffel/JordanPolygon.html#TauCeti.exists_bijOn_const_mul_schwarzChristoffelPrimitive_add_of_isJordanCurve_frontier)).
- **Schwarz–Christoffel with several ends** — the same holds for a simply connected unbounded polygonal domain whose ends are sectors, half-strips or half-strip exteriors, with turning exponents summing to −2 ([`exists_bijOn_const_mul_schwarzChristoffelPrimitive_add_of_polygonal_ends`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/SchwarzChristoffel/MultipleEnds/PolygonalDomain.html#TauCeti.exists_bijOn_const_mul_schwarzChristoffelPrimitive_add_of_polygonal_ends)).

### Notable definitions and infrastructure

- **The pre-Schwarzian derivative `f''/f'`** drives every Schwarz–Christoffel proof: [its rigidity](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/PreSchwarzian.html#TauCeti.exists_eqOn_const_mul_add_iff_logDeriv_deriv_eqOn) says maps with the same pre-Schwarzian differ by an affine change, and its residues at corners and ends fix the exponents.
- **Univalence criteria for the converse direction.** The Noshiro–Warschawski criterion gives [univalence of the primitive when the absolute exponents total at most one](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/SchwarzChristoffel/Univalence.html#TauCeti.injOn_schwarzChristoffelPrimitive_of_sum_abs_le_one); beyond that bound, [a side-intersection criterion](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/SchwarzChristoffel/Polygon/EdgeIntersection/Criterion.html#TauCeti.schwarzChristoffelCompactifiedBoundary_injective_of_edge_intersections) reduces simplicity of the boundary chain to how its sides meet.
- **The primitive's asymptotics at infinity.** It grows like a power, a logarithm, or, when the exponents total one, [like `x²/2` plus lower-order terms along the outer edge](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/SchwarzChristoffel/Infinity/Quadratic.html#TauCeti.tendsto_schwarzChristoffelBoundary_sub_quadratic_atTop_of_sum_eq_one); the last was recently revised alongside a second-order Taylor expansion of products of principal powers. These asymptotics are what make the unbounded and converse theorems go.

### Roadmap coverage

Layer 3 is done. Layers 0, 1, 2 and 4 have their classical theorems but not the additions the README asks for:
- **Layer 0** lacks the argument principle for integer cycles, and the finite zero counts and multiplicity transport that §5.7 consumes.
- **Layer 1** lacks `compact_holomorphic_family` (compact iff closed and locally bounded in `C(↥Ω, ℂ)`) and closedness of the normalized univalent families.
- **Layer 2** lacks the Cayley comparison `dist_ℍ = 2·hyperbolicDist`.
- **Layer 4** has charted reflection and removability, but no straightening chart built from an analytic arc and no removability across a rectifiable arc.

Layer 5 has the Jordan curve theorem and Carathéodory's correspondence, but its winding-number side stops at the Jordan index for absolutely continuous curves. Layer 6 has the bounded, sector-end and half-strip-end formulas with uniqueness; it lacks orientation and turning data for a simple Mathlib `Polygon`, source infinity at a finite vertex, the bounded disc formula, and the affine-stabilizer statement for unbounded maps. Prime ends for domains that are not Jordan domains are not proved.

## The frontier

- **The index of a continuous loop.** A circle-valued degree with homotopy invariance exists, as does an argument lift for continuous curves. What remains is the index in `ℂ` itself, its comparison with the contour winding number, and a proximity criterion.
- **The Jordan index theorem and Darboux injectivity.** These come after the index. The route of §§5.6–5.8 goes through Riemann maps and interior circles, and needs the degree of a circle homeomorphism to be ±1.
- **Source infinity at a finite vertex.** An inversion covariance for the primitive exists, but its limit at infinity is not yet identified with the vertex, and the restricted exponent sum `−2 − eₖ` is not stated.
- **Short adapters in Layers 0–2.** The compactness criterion of §1.1 sits over the existing [Montel equivalence](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/HolomorphicFunctions/Montel/Precompact.html#TauCeti.isCompact_closure_range_iff_isLocallyBoundedOn), the Cayley comparison over the one-point Cayley identity, and the cycle-level argument principle over the cycle residue theorem.
- **Rectifiable-arc removability and analytic straightening charts.** Neither has partial work; reflection across analytic boundary arcs (§5.10) waits on the charts.
