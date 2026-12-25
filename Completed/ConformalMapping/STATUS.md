<!--tauceti-status:v1 {"roadmap":"ConformalMapping","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the argument principle for integer cycles in the forms of 0.1; finite zero sets and multiplicity transport of 0.2","state":"partial"},{"id":"Layer 1","remaining":"compact iff closed and locally bounded in C(Ω, ℂ); closedness of normalized univalent families","state":"partial"},{"id":"Layer 2","remaining":"the Cayley comparison of half-plane and disc distances with transported metric and geodesics","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"straightening charts for real-analytic arcs, reflection through them, removability of a rectifiable arc","state":"partial"},{"id":"Layer 5","remaining":"index of a continuous loop, Jordan index theorem, continuous-boundary argument principle, Darboux injectivity, disc form of 5.10","state":"partial"},{"id":"Layer 6","remaining":"polygon orientation and turning data, source infinity at a finite vertex, bounded disc formula, unbounded affine stabilizer","state":"partial"}],"readme_sha":"1ff78f1dd2bd6341c9c4369ab43ba234f47af70867a73509384332bf3c87d1c1","roadmap":"ConformalMapping","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: ConformalMapping

This file documents the status of the ConformalMapping roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer's central classical theorem is proved, but only Layer 3 meets the specification in full. Several end theorems the README asks for are still open: the Jordan index theorem for an arbitrary Jordan curve, Darboux boundary injectivity, source infinity at a finite vertex, and straightening charts for analytic arcs.

### Named results

- **The Riemann mapping theorem** — every nonempty, simply connected, proper open subset of `ℂ` admits a holomorphic bijection onto the unit disc, with normalized and uniqueness forms ([`riemannMapping`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/RiemannMapping/Existence.html#TauCeti.riemannMapping)).
- **The Jordan curve theorem** — the complement of a plane Jordan curve has exactly two components, a connected inside and an unbounded outside, and the curve is the frontier of each ([`natCard_connectedComponents_compl_eq_two`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/PlaneSeparation/Inside.html#TauCeti.IsJordanCurve.natCard_connectedComponents_compl_eq_two)).
- **Carathéodory's boundary correspondence** — a Riemann map onto the inside of a Jordan curve extends to a homeomorphism of the closed disc onto the filled inside ([`exists_homeomorph_closedBall_filledHull`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/Jordan/Complement.html#TauCeti.IsJordanCurve.exists_homeomorph_closedBall_filledHull)). The matching statement holds for the [outside](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/Jordan/Complement.html#TauCeti.IsJordanCurve.exists_homeomorph_compl_ball_compl_filledHull_sdiff).
- **The Schwarz–Christoffel theorem** — a bounded domain whose boundary is a polygonal Jordan curve is the image of the upper half-plane under an affine image of the Schwarz–Christoffel primitive, with reentrant corners allowed ([`exists_bijOn_const_mul_schwarzChristoffelPrimitive_add_of_isJordanCurve_frontier`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/SchwarzChristoffel/JordanPolygon.html#TauCeti.exists_bijOn_const_mul_schwarzChristoffelPrimitive_add_of_isJordanCurve_frontier)).
- **Schwarz–Christoffel with several ends** — the same holds for a simply connected unbounded polygonal domain whose ends are sectors, half-strips or half-strip exteriors, with turning exponents summing to −2 ([`exists_bijOn_const_mul_schwarzChristoffelPrimitive_add_of_polygonal_ends`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/SchwarzChristoffel/MultipleEnds/PolygonalDomain.html#TauCeti.exists_bijOn_const_mul_schwarzChristoffelPrimitive_add_of_polygonal_ends)).

### Notable definitions and infrastructure

- **The pre-Schwarzian derivative `f''/f'`.** [Its rigidity](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/PreSchwarzian.html#TauCeti.exists_eqOn_const_mul_add_iff_logDeriv_deriv_eqOn) says that maps with the same pre-Schwarzian differ by an affine change, and its residues fix the exponents.
- **Univalence criteria for the converse direction.** The Noshiro–Warschawski criterion shows that [the primitive is univalent when the absolute exponents total at most one](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/SchwarzChristoffel/Univalence.html#TauCeti.injOn_schwarzChristoffelPrimitive_of_sum_abs_le_one). Beyond that bound, [a side-intersection criterion](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/SchwarzChristoffel/Polygon/EdgeIntersection/Criterion.html#TauCeti.schwarzChristoffelCompactifiedBoundary_injective_of_edge_intersections) reduces simplicity of the boundary chain to how its sides meet.
- **The primitive's asymptotics at infinity.** When the exponents total one, it is [`z²/2 − Mz + C log z` up to a finite limit throughout the half-plane](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/SchwarzChristoffel/Infinity/Quadratic.html#TauCeti.tendsto_schwarzChristoffelPrimitive_sub_quadratic_atInfinity_of_sum_eq_one), and the outer rays are disjoint exactly when `C ≠ 0`.

### Roadmap coverage

Layer 3 is done. Layers 0, 1, 2 and 4 have their classical theorems but lack the additions the README asks for:
- **Layer 0.** The contour library has the argument principle for a single null-homologous curve and a principal-value form for contour cycles. The integer-coefficient cycle forms of §0.1 are not found, nor are the finite zero counts and multiplicity transport of §0.2.
- **Layer 1.** `compact_holomorphic_family` (compact iff closed and locally bounded in `C(↥Ω, ℂ)`) is missing. So is closedness of the normalized univalent families, though [Hurwitz's injectivity theorem](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/Hurwitz.html#TauCeti.hurwitz_injOn) is in place.
- **Layer 2.** The Cayley comparison `dist_ℍ = 2·hyperbolicDist` is missing.
- **Layer 4.** Charted reflection and removability are present. There is no straightening chart built from an analytic arc, and no removability across a rectifiable arc.

Layer 5 has the Jordan curve theorem, Carathéodory's correspondence and [conformal continuation across an analytic arc in half-plane form](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/UpperHalfPlane/AnalyticArc.html#TauCeti.exists_differentiableOn_injOn_eqOn_ball_of_analyticArc). Its index side stops at the circle-valued degree and the Jordan index for absolutely continuous curves.

Layer 6 has the bounded, sector-end, half-strip-end and several-end theorems, with [three-point normalization for bounded Jordan targets](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/Jordan/CrossRatio.html#TauCeti.eqOn_upperHalfPlaneSet_of_tendsto_of_bijOn). It lacks orientation and turning data for a simple Mathlib `Polygon`, source infinity at a finite vertex, a stated bounded disc formula, and the affine-stabilizer comparison for unbounded maps.

## The frontier

- **The index of a continuous loop.** A circle-valued degree and continuous argument lifts exist. What remains is the index in `ℂ` itself, its comparison with the contour winding number, and the proximity criterion.
- **The Jordan index theorem, the continuous-boundary argument principle and Darboux injectivity.** These come after the index. The route of §§5.6–5.8 needs the degree of a circle homeomorphism to be ±1.
- **Source infinity at a finite vertex, and unbounded source normalization.** An inversion covariance for the primitive exists, as do lemmas for moving infinity to a real point. The limit at infinity is not yet identified with the vertex, and the restricted exponent sum `−2 − eₖ` is not stated.
- **Short adapters in Layers 0–2 and 6.** Each has its supplier in place: the §1.1 compactness criterion over the [Montel equivalence](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/HolomorphicFunctions/Montel/Precompact.html#TauCeti.isCompact_closure_range_iff_isLocallyBoundedOn); the Cayley comparison over the existing Cayley bijections; the cycle argument principle over its curve and principal-value forms; and the bounded disc formula over the [half-plane-to-disc transport](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/SchwarzChristoffel/Disc/Basic.html#TauCeti.exists_bijOn_const_mul_schwarzChristoffelDiscPrimitive_add_with_infty_of_bijOn).
- **Rectifiable-arc removability and analytic straightening charts.** Neither has partial work. The disc-and-Jordan-domain form of §5.10 waits on the charts.
