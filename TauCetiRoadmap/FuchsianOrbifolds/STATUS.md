<!--tauceti-status:v1 {"roadmap":"FuchsianOrbifolds","to_sha":"8453fb126bc6f14a5039f4d693dbc5151fc61306","ts":"2026-12-12T13:41:50Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 4a","state":"done"},{"id":"Layer 6","state":"done"}],"readme_sha":"c643e775ff5c9217aea48bcb3e461962a00b32cdffad09fa71e537628e56ac68","roadmap":"FuchsianOrbifolds","to_sha":"8453fb126bc6f14a5039f4d693dbc5151fc61306"}-->
# Status: FuchsianOrbifolds

This file documents the status of the FuchsianOrbifolds roadmap up until `8453fb1` (2026-12-12T13:41:50Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer is done, including the targets the revised README adds to Layers 0 and 2. X(Γ) is a compact Riemann surface for cofinite Γ, and Riemann–Hurwitz and the signature area formula hold. The minimal areas π/21 and π/3 are proved, attained, and characterised by their equality cases, and X(1) ≃ P¹. What remains is bookkeeping between the README, `Suggested.lean` and the library, plus downstream use.

### Named results

- **Siegel's minimum and the minimum with a cusp**: π/21 is the least covolume of a discrete subgroup of PSL(2, ℝ) ([`TauCeti.isLeast_covolume`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/MinimalArea.html#TauCeti.isLeast_covolume)), attained exactly at signature (0; 2, 3, 7) ([`covolume_eq_pi_div_twentyOne_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/MinimalArea.html#Subgroup.IsCofinite.covolume_eq_pi_div_twentyOne_iff)). With a cusp the least covolume is [π/3](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/MinimalArea.html#TauCeti.isLeast_covolume_of_nonempty_cuspOrbit), attained [only at (0; 2, 3; 1)](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/Compactification/Signature.html#Subgroup.IsCofinite.covolume_eq_pi_div_three_iff).
- **The signature area formula**: every cofinite group has covolume 2π(2g − 2 + Σₑ(1 − 1/mₑ) + c), where g is the genus of X(Γ) ([`Subgroup.IsCofinite.covolume_eq_two_pi_mul_signature`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/Compactification/Signature.html#Subgroup.IsCofinite.covolume_eq_two_pi_mul_signature)).
- **The Riemann–Hurwitz formula**: a finite holomorphic map f : X → Y of compact connected Riemann surfaces satisfies 2g(X) − 2 = deg f · (2g(Y) − 2) + R(f) ([`TauCeti.RiemannSurface.riemannHurwitz`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannSurface/Genus.html#TauCeti.RiemannSurface.riemannHurwitz)). It applies to the [compactified quotient map](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/Compactification/FiniteHolomorphicMap.html#TauCeti.Fuchsian.compactifiedQuotientFiniteHolomorphicMap) of any finite-index inclusion.
- **Poincaré's polygon theorem, in both directions**: a side-paired polygon satisfying the angle condition, with parabolic ideal cycles, [presents a cofinite group](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/Polygon/Poincare.html#TauCeti.UpperHalfPlane.ConvexPolygon.SidePairing.relatorQuotientTo_bijective_of_isParabolic). Conversely, every cofinite group is [presented by a Dirichlet polygon](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/DirichletDomain/Cofinite.html#Subgroup.IsCofinite.exists_sidePairing_relatorQuotientTo_bijective).
- **X(1) is the Riemann sphere**: the descended modular invariant is a biholomorphism of the compactified level-one quotient onto P¹, sending the elliptic orbits of orders two and three to 1728 and 0 ([`TauCeti.ModularGroup.jBiholomorph`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/LevelOne/Sphere.html#TauCeti.ModularGroup.jBiholomorph)).

### Notable definitions and infrastructure

- **The compactification**: [`Subgroup.CompactifiedQuotient`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/Compactification/Basic.html#Subgroup.CompactifiedQuotient) adjoins the cusp orbits to Γ\ℍ, with q-coordinate charts. For cofinite Γ it is [compact](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/DirichletDomain/Cofinite.html#Subgroup.IsCofinite.compactSpace_compactifiedQuotient) and [of finite CW type](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/Compactification/Signature.html#Subgroup.IsCofinite.finiteCWType_compactifiedQuotient), so its genus is always defined.
- **Triangle groups with typed cusps**: the triangle group of a hyperbolic triangle has covolume [2π(1 − 1/p − 1/q − 1/r)](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/TriangleOrder/Group.html#TauCeti.UpperHalfPlane.ConvexPolygon.covolume_triangleGroup) and [genus zero](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/TriangleOrder/Genus.html#TauCeti.UpperHalfPlane.ConvexPolygon.genus_compactifiedQuotient_triangleGroup). This is what shows the two minimal areas are attained.
- **The half-space comparison**: the coordinate map `x + iy ↦ (x, y)` is a [metric isometry](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Riemannian/HalfSpace.html#TauCeti.UpperHalfPlane.upperHalfSpaceIsometryEquiv) onto the hyperbolic half-space. Mathlib's distance on ℍ is shown to be the [Riemannian distance](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Riemannian/Distance.html#TauCeti.isRiemannianManifold_upperHalfPlane) of the Poincaré metric, which has [curvature −1](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Riemannian/HalfSpace.html#TauCeti.UpperHalfPlane.hasConstantSectionalCurvature).

### Roadmap coverage

All eight layers are done. The revised README adds new *Prove* targets, and the tree index holds each of them:

- **§0.1**: Tau Ceti proves [second countability of SL(2, ℝ)](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Matrix/SpecialLinearGroup.html#Matrix.SpecialLinearGroup.instSecondCountableTopology). The README routes the PSL(2, ℝ) instance through Mathlib's quotient instance.
- **§0.2**: the [isometric GL(2, ℝ) action](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/ProperAction.html#TauCeti.UpperHalfPlane.instIsIsometricSMulGeneralLinearGroupFinOfNatNatRealUpperHalfPlane_tauCeti).
- **§2.1(a)–(f)**: Riemannian isometries, the distance comparison, the half-space model and its isometry, curvature, and [completeness](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Riemannian/Distance.html#TauCeti.UpperHalfPlane.completeSpace_of_riemannianMetric).

The rest of the layers are unchanged:

- Layers 1, 3, 4 and 6 were already complete.
- Layer 2 now covers both halves of Poincaré's theorem, the elliptic orbits read off a polygon, and triangle groups (§2.6).
- Layer 5 runs from χ = 2 − 2g through Riemann–Hurwitz to the area formula.
- Layer 4a has both minima, both equality cases, and now attainment.

## The frontier

- **README and `Suggested.lean` alignment**: the README still asks for `minimum_area_finite_area_orbifold`, which exists as [`Subgroup.pi_div_three_le_covolume`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/MinimalArea.html#Subgroup.pi_div_three_le_covolume). `Suggested.lean` still states with `sorry` the distance comparison, χ = 2 − 2g, Riemann–Hurwitz, the area formula and the four minimal-area statements. The tree index holds all of these.
- **Unhypothesised π/21 equality case**: the equality cases assume X(Γ) of finite CW type, as the README asks. Since this is proved for every cofinite group, a corollary without the hypothesis is immediate.
- **The commutator-subgroup check**: the README's worked examples are mostly in the library, in ModularForms modules. These include [X₀(11) of genus one](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ModularForms/CongruenceSubgroups/Genus.html#CongruenceSubgroup.genus_compactifiedQuotient_Gamma0_eleven), X₀(2) of genus zero, and [three cusps for Γ(2)](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/Cusp/Gamma.html#TauCeti.card_cuspOrbit_Gamma_two) with [area 2π](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ModularForms/CongruenceSubgroups/QuotientMeasure.html#CongruenceSubgroup.quotientVolume_Gamma_two_univ). No statement of the commutator subgroup's signature (1; −; 1) was found.
- **Downstream consumers**: ModularForms, PseudoholomorphicCurveAnalysis and NoncongruenceModularForms can use the compactified quotients, genus, Riemann–Hurwitz and X(1) ≃ P¹. That work belongs to their roadmaps.
