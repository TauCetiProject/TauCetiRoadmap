<!--tauceti-status:v1 {"roadmap":"FuchsianOrbifolds","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 4a","state":"done"},{"id":"Layer 6","state":"done"}],"readme_sha":"c643e775ff5c9217aea48bcb3e461962a00b32cdffad09fa71e537628e56ac68","roadmap":"FuchsianOrbifolds","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: FuchsianOrbifolds

This file documents the status of the FuchsianOrbifolds roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer is done. For cofinite Γ, X(Γ) is a compact Riemann surface, and Riemann–Hurwitz and the signature area formula hold. The minimal areas π/21 and π/3 are proved, attained, and characterised by their equality cases, and X(1) ≃ P¹. What remains is to bring the README and `Suggested.lean` in line with the library, one worked example, and downstream use.

### Named results

- **Siegel's minimum and the minimum with a cusp**: π/21 is the least covolume of a discrete subgroup of PSL(2, ℝ) ([`TauCeti.isLeast_covolume`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/MinimalArea.html#TauCeti.isLeast_covolume)). It is attained exactly at signature (0; 2, 3, 7) ([`covolume_eq_pi_div_twentyOne_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/MinimalArea.html#Subgroup.IsCofinite.covolume_eq_pi_div_twentyOne_iff)). With a cusp the least covolume is [π/3](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/MinimalArea.html#TauCeti.isLeast_covolume_of_nonempty_cuspOrbit), attained [only at (0; 2, 3; 1)](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/Compactification/Signature.html#Subgroup.IsCofinite.covolume_eq_pi_div_three_iff).
- **The signature area formula**: every cofinite group has covolume 2π(2g − 2 + Σₑ(1 − 1/mₑ) + c), where g is the genus of X(Γ) ([`Subgroup.IsCofinite.covolume_eq_two_pi_mul_signature`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/Compactification/Signature.html#Subgroup.IsCofinite.covolume_eq_two_pi_mul_signature)).
- **The Riemann–Hurwitz formula**: a finite holomorphic map f : X → Y of compact connected Riemann surfaces satisfies 2g(X) − 2 = deg f · (2g(Y) − 2) + R(f) ([`TauCeti.RiemannSurface.riemannHurwitz`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannSurface/Genus.html#TauCeti.RiemannSurface.riemannHurwitz)). For a finite-index inclusion of Fuchsian groups, the map of compactified quotients [branches only over elliptic orbits and cusps](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/Compactification/RiemannHurwitz.html#TauCeti.Fuchsian.branchValues_subset_ellipticOrbits_union_cusps), and its ramification is explicit.
- **Poincaré's polygon theorem, in both directions**: a side-paired polygon satisfying the angle condition, with parabolic ideal cycles, [presents a cofinite group](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/Polygon/Poincare.html#TauCeti.UpperHalfPlane.ConvexPolygon.SidePairing.relatorQuotientTo_bijective_of_isParabolic). Conversely, every cofinite group is [presented by a Dirichlet polygon](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/DirichletDomain/Cofinite.html#Subgroup.IsCofinite.exists_sidePairing_relatorQuotientTo_bijective). Underneath is Macbeath's presentation theorem for a group whose translates of a path-connected open set cover a simply connected space ([`TauCeti.macbeathEquiv`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/GroupAction/Macbeath/Basic.html#TauCeti.macbeathEquiv)).
- **X(1) is the Riemann sphere**: the descended modular invariant is a biholomorphism from the compactified level-one quotient onto P¹. It sends the elliptic orbits of orders two and three to 1728 and 0 ([`TauCeti.ModularGroup.jBiholomorph`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/LevelOne/Sphere.html#TauCeti.ModularGroup.jBiholomorph)).

### Notable definitions and infrastructure

- **The compactification**: [`Subgroup.CompactifiedQuotient`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/Compactification/Basic.html#Subgroup.CompactifiedQuotient) adjoins the cusp orbits to Γ\ℍ, with q-coordinate charts. For cofinite Γ it is [compact](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/DirichletDomain/Cofinite.html#Subgroup.IsCofinite.compactSpace_compactifiedQuotient) and [of finite CW type](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/Compactification/Signature.html#Subgroup.IsCofinite.finiteCWType_compactifiedQuotient), so its genus is always defined. Removing the elliptic orbits and cusps leaves [the free-locus quotient](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/Compactification/FreeLocus.html#Subgroup.CompactifiedQuotient.freeLocusQuotientHomeomorph). Without cusps, it is [biholomorphic to Γ\ℍ itself](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/Compactification/Cocompact.html#Subgroup.CompactifiedQuotient.ofQuotientBiholomorph).
- **Triangle groups with typed cusps**: the triangle group of a hyperbolic triangle has covolume [2π(1 − 1/p − 1/q − 1/r)](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/TriangleOrder/Group.html#TauCeti.UpperHalfPlane.ConvexPolygon.covolume_triangleGroup) and [genus zero](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/TriangleOrder/Genus.html#TauCeti.UpperHalfPlane.ConvexPolygon.genus_compactifiedQuotient_triangleGroup). This is what shows the two minimal areas are attained.
- **The half-space comparison**: the coordinate map x + iy ↦ (x, y) is a [metric isometry](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Riemannian/HalfSpace.html#TauCeti.UpperHalfPlane.upperHalfSpaceIsometryEquiv) onto the hyperbolic half-space. Mathlib's distance on ℍ is shown to be the [Riemannian distance](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Riemannian/Distance.html#TauCeti.isRiemannianManifold_upperHalfPlane) of the Poincaré metric.

### Roadmap coverage

All eight layers are done, including the targets the revised README added to Layers 0 and 2.

- **Layers 0 and 1**: these cover second countability, the isometric GL(2, ℝ) action, and elliptic charts.
- **Layer 2**: it now has the Riemannian model, both halves of Poincaré's theorem, and triangle groups.
- **Layer 3**: it covers cusps, q-expansions and cusp orders read from them.
- **Layer 4**: it covers compactness for every cofinite group.
- **Layer 5**: it runs from χ = 2 − 2g through Riemann–Hurwitz to the area formula.
- **Layer 4a**: both minima are proved, with their equality cases and their attainment.
- **Layer 6**: it ends at X(1) ≃ P¹.

## The frontier

- **README and `Suggested.lean` alignment**: the README still asks for `minimum_area_finite_area_orbifold`, which exists as [`Subgroup.pi_div_three_le_covolume`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/MinimalArea.html#Subgroup.pi_div_three_le_covolume). `Suggested.lean` still states nine targets with `sorry`, among them the distance comparison, χ = 2 − 2g, Riemann–Hurwitz, the area formula and the minimal-area statements. The tree index holds all of these.
- **Unhypothesised π/21 equality case**: the equality case still assumes X(Γ) has finite CW type, as the README asks. That is proved for every cofinite group, so a corollary without the hypothesis is immediate.
- **The commutator-subgroup example**: the commutator subgroup of PSL(2, ℤ) is known to have [index 6](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/Abelianization.html#TauCeti.ModularGroup.index_commutator) and to be [torsion-free](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/Torsion.html#TauCeti.ModularGroup.instIsMulTorsionFreeCommutator). The README's other worked examples are in the library, but no statement of this group's signature (1; −; 1), that is genus one with one cusp, was found.
- **Downstream consumers**: ModularForms, PseudoholomorphicCurveAnalysis and NoncongruenceModularForms can use the compactified quotients, genus, Riemann–Hurwitz and X(1) ≃ P¹. That work belongs to their roadmaps.
