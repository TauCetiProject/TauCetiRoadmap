<!--tauceti-status:v1 {"roadmap":"RandomTessellations","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the Euler relation for polytopes (§1.3); the ℤ², unit-square and brick checks","state":"partial"},{"id":"Layer 2","remaining":"positivity of γ^(k) for k \u003c d; faces from cells and union of boundaries (§2.1); the zero cell (§2.3); Palm inversion (§2.4)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"§4.1 mean content γλ(B) and general position of direction spaces; §4.3 intersection densities γ_k = V_k(Π)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"§6.1 stationarity, normality and typical cell; §6.3 Blaschke–Petkantschin and vertex intensity; §6.4 planar and spatial values","state":"partial"}],"readme_sha":"b3d0a9f9d56a0f6f6f6fe1472f5bab8c3e2beb84237e35ba5cc2c8fd93ec9ebc","roadmap":"RandomTessellations","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: RandomTessellations

This file documents the status of the RandomTessellations roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The deterministic theory is done except for the Euler relation for polytopes. The Voronoi tessellation theorem, random and stationary tessellations, and the typical-face calculus of Schneider–Weil, Theorem 4.1.1 are proved. Poisson hyperplanes (§4.2) and the Poisson–Voronoi containment probabilities (§6.2) are done. The zero cell, Palm inversion, the mean-value relations (Layer 3) and the Poisson hyperplane tessellation (Layer 5) have not begun.

### Named results

- **The Voronoi tessellation theorem**: in a proper real inner product space such as `ℝ^d`, the Voronoi cells of a closed discrete set whose convex hull is the whole space form a face-to-face tessellation ([`isTessellation_voronoiTess`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/Voronoi/Tessellation.html#TauCeti.isTessellation_voronoiTess)).
- **Window independence and the mean volume of the typical cell**: for a stationary random tessellation, the centred face measure over a window is proportional to the window's volume ([`centredFaceMeasure_eq_volume_smul`](https://taucetiproject.org/docs/TauCeti/Probability/RandomTessellation/TypicalFace.html#TauCeti.IsStationaryTessellation.centredFaceMeasure_eq_volume_smul)). As a consequence the typical cell has mean volume `1/γ^(d)` ([`lintegral_volume_typicalFace`](https://taucetiproject.org/docs/TauCeti/Probability/RandomTessellation/TypicalFace.html#TauCeti.IsStationaryTessellation.lintegral_volume_typicalFace)).
- **The Poisson–Voronoi tessellation**: for a Poisson process with Haar intensity in a finite-dimensional inner product space, the Voronoi cells of the points almost surely form a tessellation, with one cell per point ([`ae_isTessellation_voronoiTess`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/Voronoi.html#TauCeti.Probability.IsPoissonRandomMeasure.ae_isTessellation_voronoiTess)).
- **Avoidance probabilities for Poisson hyperplanes**: a bounded convex set `K` is hit by no hyperplane with probability `exp(-γ ∫ w_K dφ)`, which is `exp(-2γr)` for a ball of radius `r` under every directional law ([`poissonHyperplane_avoid`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/Hyperplane.html#TauCeti.poissonHyperplane_avoid)).
- **Poisson–Voronoi containment**: once the origin is added to the points, a set `K` lies in its cell with probability `exp(-γ μ(D(K)))`, where `D(K)` is the Voronoi flower ([`poissonVoronoi_containment`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/Voronoi.html#TauCeti.poissonVoronoi_containment)). For a ball this gives the inball probability `exp(-γ κ_d (2r)^d)` ([`poissonVoronoi_inball`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/Voronoi.html#TauCeti.poissonVoronoi_inball)).

### Notable definitions and infrastructure

- **Random and stationary tessellations**: maps that are almost surely face-to-face tessellations with measurable face counting measures, stationary when the joint law of those measures is translation invariant. Every model of Layers 2–6 will be stated in these terms ([`IsRandomTessellation`](https://taucetiproject.org/docs/TauCeti/Probability/RandomTessellation/Basic.html#TauCeti.IsRandomTessellation)).
- **The typical face**: the centred face measure over the unit cube for a translation-covariant centre function, normalised by the intensity `γ^(k)`. The mean-value relations and every typical-cell formula of Layers 5–6 rest on it ([`typicalFace`](https://taucetiproject.org/docs/TauCeti/Probability/RandomTessellation/TypicalFace.html#TauCeti.typicalFace)).
- **The associated zonoid**: the compact convex body `Π` whose support function is `(γ/2) ∫ |⟪u, v⟫| φ(dv)`. Through it, hyperplane intensities will be expressed as intrinsic volumes ([`associatedZonoid`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/Zonoid.html#TauCeti.associatedZonoid)).

### Roadmap coverage

- **Layer 1** is partial. §1.1 and §1.2 are done, now including the translate of a cell. The Euler relation for polytopes (§1.3) is not in the tree, and of the checks the `ℤ²` lattice, the unit squares and the bricks are not formalised.
- **Layer 2** is partial. The definitions of §2.1 are done, and so is §2.2 except positivity of `γ^(k)` for `k < d`. Of the "faces from cells" headline only one direction is proved: a stationary tessellation has a translation-invariant cell law. The union of cell boundaries, the zero cell (§2.3) and the Palm inversion formula (§2.4) are absent.
- **Layer 4** is partial. §4.2 is done. §4.1 has the intensity measure and two of the three general-position clauses, but not the mean content `γ λ(B)` or the clause on direction spaces. §4.3 has the zonoid but not the intersection densities.
- **Layer 6** is partial. §6.2 is done. §6.1 has the almost-sure tessellation and one cell per point, but not the measurability and stationarity of a random tessellation, normality, or the typical cell. §6.3 and §6.4 have not started.
- **Layers 3 and 5** are untouched.

## The frontier

- **The Poisson–Voronoi tessellation as a stationary random tessellation** (§6.1): what remains is measurability, stationarity, almost-sure normality, the cell intensity `γ` and the typical cell. The typical cell needs the Mecke equation or Slivnyak's theorem from SpatialPointProcessFoundations.
- **The zero cell** (§2.3): `zeroCellLaw`, the proof that it is a probability, and the volume bias `E f(Z₀) = γ^(d) E[f(Z) V_d(Z)]`. A prerequisite is the union of cell boundaries (§2.1) as a stationary random closed set of measure zero.
- **The Euler relation for polytopes and incidence numbers** (§1.3, §3.1): the alternating face count of a polytope, then `incidenceNumber` and the Euler relations of Layer 3, which also need the exchange formula.
- **The Poisson hyperplane tessellation** (§5.1): the cells of a nondegenerate stationary Poisson hyperplane process form a random tessellation in general position. Its inputs (§1.1, §2.1, §4.2) are all in place.
- **Intersection densities** (§4.3): `γ_k = V_k(Π)`, via the intrinsic volumes of zonoids from IntegralGeometryOfConvexBodies and the multivariate Mecke equation.
