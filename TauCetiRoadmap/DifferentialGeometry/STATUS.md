<!--tauceti-status:v1 {"roadmap":"DifferentialGeometry","to_sha":"263327ec8a2b25d6e31c5ee570a0c0699ec05e3e","ts":"2026-12-01T22:14:25Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"d commuting with the invariant and anti-invariant parts of forms (2.4)","state":"partial"},{"id":"Layer 3","remaining":"homogeneity (3.3), the open-slab time-dependent flow (3.5), commuting flows on manifolds","state":"partial"},{"id":"Layer 4","remaining":"restriction to open subsets and annihilating coframes in every corank (4.1)","state":"partial"},{"id":"Layer 5","remaining":"homotopy-operator coordinate formulas and naturality (5.4), contraction along a map (5.4a), face data and Stokes with corners (5.5b)","state":"partial"},{"id":"Layer 5.6","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","remaining":"multiplicativity of the de Rham homomorphism, wedge to cup product (8.5)","state":"partial"},{"id":"Layer 9","remaining":"Poincare duality itself (9.3): base case, disjoint unions and the induction","state":"partial"},{"id":"Layer 10","state":"done"},{"id":"Layer 11","state":"done"},{"id":"Layer 12","remaining":"the regularity-free immersion metric (12.1) and the planar comparisons of 12.6","state":"partial"}],"readme_sha":"3e033453de2e8605eadf9c69b3c6f7126f47bb6b94e022578f2ec487cb1bedea","roadmap":"DifferentialGeometry","to_sha":"263327ec8a2b25d6e31c5ee570a0c0699ec05e3e"}-->
# Status: DifferentialGeometry

This file documents the status of the DifferentialGeometry roadmap up until `263327e` (2026-12-01T22:14:25Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The exterior calculus, de Rham cohomology with Mayer–Vietoris, Green's theorem, the Brouwer degree and the hairy ball theorem are complete, and the de Rham theorem is proved. Orientations, flows, Frobenius, integration with corners, Poincaré duality and the Riemannian layer each have a few targets left; no layer is untouched.

### Named results

- **The hairy ball theorem** — every continuous tangent vector field on an even-dimensional sphere vanishes somewhere ([`exists_eq_zero_of_inner_eq_zero`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Degree/HairyBall.html#TauCeti.exists_eq_zero_of_inner_eq_zero)), proved by the roadmap's route through [the degree `(−1)^(n+1)` of the antipodal map](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Orientation/Sphere.html#TauCeti.Manifold.Orientation.degree_neg_sphere).
- **The de Rham theorem** — on a Hausdorff σ-compact manifold, possibly with boundary or corners, integration over smooth singular simplices gives a bijection from de Rham cohomology to real singular cohomology in every degree ([`bijective_deRhamHom`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/SmoothSingular/DeRham/Equiv.html#TauCeti.bijective_deRhamHom)).
- **Stokes' theorem** — `∫_M dω = ∫_{∂M} ω` for a compactly supported `C¹` form on an oriented manifold over the half-space ([`integralTopForm_mextDeriv`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialForm/Integration/Stokes.html#TauCeti.integralTopForm_mextDeriv)).
- **The Riemannian divergence theorem** — on a manifold with boundary, `∫_M div X dV` equals the flux of `X` through the outward unit normal against the induced boundary measure, Lee's Theorem 16.32 ([`integral_divergence_eq_boundaryFlux`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/DivergenceTheorem/Boundary.html#TauCeti.integral_divergence_eq_boundaryFlux)).
- **The degree of continuous maps** — the [degree](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Degree/Continuous.html#TauCeti.continuousDegree) between compact connected oriented manifolds is a homotopy invariant, and on the circle it classifies maps up to homotopy ([Hopf's theorem in dimension one](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Degree/Circle.html#TauCeti.homotopic_circle_iff_continuousDegree_eq)).

### Notable definitions and infrastructure

- **[The integral of densities](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Density/Integral.html#TauCeti.integralDensity)** integrates without an orientation. It agrees with the integral of top forms on oriented manifolds, and through the [Riemannian density](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/VolumeDensity/Density.html#TauCeti.riemannianDensity) it connects the Riemannian measure to form integration.
- **[The smoothing theorem](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/SmoothSingular/Smoothing.html#TauCeti.smoothSingularChainHomotopyEquiv)**, that smooth singular chains compute singular homology, is what identifies the target of the de Rham map with singular cohomology.
- **The [Mayer–Vietoris induction principle](https://taucetiproject.org/docs/TauCeti/Topology/MayerVietoris.html#TauCeti.mayerVietoris_induction)** drives the de Rham theorem and is the route still open for Poincaré duality.

### Roadmap coverage

Layers 0, 1, 5.6, 6, 7, 10 and 11 are done. Layer 2 lacks only the commutation of `d` with the invariant and anti-invariant parts (2.4). Layer 3 lacks homogeneity (3.3), the open-slab time-dependent flow (3.5) and commuting flows on manifolds; only the globally Lipschitz flat case is proved. Layer 4 lacks restriction to open subsets and annihilating coframes in every corank (4.1). Layer 5 has densities (5.5a) and the abstract boundary as a manifold with corners. It lacks the coordinate formulas and naturality of the homotopy operator (5.4), contraction along a map (5.4a), and the face structure with Stokes for corners (5.5b). Layer 8 lacks only multiplicativity, the de Rham map taking wedge to cup product. Layer 9 has the pairing, top cohomology and the Mayer–Vietoris step of duality, but not duality itself (9.3). Layer 12 has the Riemannian density and the divergence theorem with boundary (12.4–12.5). It lacks the regularity-free immersion metric (12.1) and the planar comparisons of 12.6.

## The frontier

- **Poincaré duality (9.3)**: the Mayer–Vietoris step is proved, so what remains is the convex base case, countable disjoint unions, and running the induction principle as for the de Rham theorem; finite-dimensionality for compact `M` follows.
- **Stokes with corners (5.5b)**: the abstract boundary is now a manifold with corners, but the germ-based face data, the outward orientation of each sheet and the theorem itself remain. The face-boundary comparisons in 12.6 wait on it.
- **Multiplicativity of the de Rham map (8.5)**: show the de Rham homomorphism carries the wedge product to the cup product.
- **Homogeneity and time-dependent flows (3.3, 3.5)**: a diffeomorphism isotopic to the identity moving any point to any other on a connected manifold, and the flow of a time-dependent field on an open time slab.
- **Small remaining items**: `d` commuting with averaging over an involution (2.4), restriction and coframes for distributions (4.1), and the immersion metric (12.1).
