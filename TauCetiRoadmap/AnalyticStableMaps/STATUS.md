<!--tauceti-status:v1 {"roadmap":"AnalyticStableMaps","to_sha":"296190d733c671064f8c8d43af27e0cb62562f2f","ts":"2026-12-02T20:09:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"normalization existence, the generalized tangent and normal bundles with the normal operator, branched-cover normal operators","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"density of smooth J in each C^l and all of 2.2 to 2.24, including the generic-J theorems","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","state":"untouched"}],"readme_sha":"a2b74243ea70b74beb59e95b52126daacba27b82e9cc35f5065b9dcd6c4584fc","roadmap":"AnalyticStableMaps","to_sha":"296190d733c671064f8c8d43af27e0cb62562f2f"}-->
# Status: AnalyticStableMaps

This file documents the status of the AnalyticStableMaps roadmap up until `296190d` (2026-12-02T20:09:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The stability theorem of Layer 1 is proved, and with it the prestable-map groupoid. Layer 0 is partial: the uniqueness half of the normalization theorem and much of the local and linear theory are in place, but normalization existence and the generalized normal operator are not. Layer 2 has only its first step, the Baire property of the smooth-J spaces, and Layers 3 to 13 (compactness, gluing, orientations, the implicit atlas and its exports) have not begun.

### Named results

- **The stability theorem** — a prestable map from a marked nodal curve has finite isotropy exactly when every component on which it is constant is pointed stable, for any finite-dimensional boundaryless almost complex target ([`IsPrestableMap.finite_isotropy_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/PrestableMap/Stability.html#TauCeti.IsPrestableMap.finite_isotropy_iff)).
- **Uniqueness of the simple curve** — two factorizations of a closed pseudoholomorphic curve through somewhere injective curves differ by exactly one biholomorphism ([`existsUnique_biholomorph_of_isSomewhereInjective`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/SomewhereInjective.html#TauCeti.existsUnique_biholomorph_of_isSomewhereInjective)).
- **Somewhere injective maps are simple** — a somewhere injective curve factors only through holomorphic covers of degree one ([`IsSomewhereInjective.degree_eq_one`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannSurface/SomewhereInjective.html#TauCeti.IsSomewhereInjective.degree_eq_one)).
- **Coincident branches form a closed equivalence relation** — on immersed points, branches that agree after a holomorphic reparametrization form an equivalence relation, characterized by accumulating coincidences and closed ([`equivalence_germFactorsThrough`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/RiemannSurface.html#TauCeti.equivalence_germFactorsThrough), [`isClosed_setOf_germFactorsThrough`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/RiemannSurface.html#TauCeti.isClosed_setOf_germFactorsThrough)).
- **Holomorphic frames for Cauchy–Riemann equations** — a smooth complex-linear Cauchy–Riemann equation has an invertible smooth matrix of solutions near every point, which gives the derivative of a nonconstant curve a positive-order holomorphic factor at critical points ([`exists_contDiffOn_holomorphicFrame`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/CauchyRiemann/HolomorphicGauge.html#TauCeti.exists_contDiffOn_holomorphicFrame)).

### Notable definitions and infrastructure

- [Prestable maps](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/PrestableMap.html#TauCeti.IsPrestableMap) on nodal curves, with the groupoid of maps whose automorphism groups are [the isotropy groups](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/NodalGluing/MapGroupoid.html#TauCeti.NodalGluing.AuxiliaryMarkedCurve.autMulEquivIsotropy), the objects every later layer counts.
- The [half-normalized linearization along a curve](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/CauchyRiemann/Linearization.html#TauCeti.normalizedManifoldCauchyRiemannLinearization), a one-form in the pullback tangent bundle that is complex antilinear at pseudoholomorphic points and satisfies the tangential identity, the operator from which the generalized normal operator is to be cut out.
- [Quotient complex structures](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/ComplexStructure/Quotient.html#TauCeti.HasLocalContMDiffSubbundleFrames.quotientComplexStructure) on quotients by invariant smooth subbundles, with lifts of sections, the bundle-level input for `N_u = u*TX/T_u`.

### Roadmap coverage

Layer 1 is done: prestable maps, their descent and class, the retained-arrow groupoid and the stability theorem. Layer 0 is partial. §0.5 has uniqueness, simplicity of somewhere injective maps, the closed coincident-branch relation, descent along finite holomorphic maps and local branch products, but no existence theorem. §0.6 has holomorphic frames, critical-point orders and the tangential identity, but no generalized tangent bundle `T_u` as a subbundle. §0.7–§0.8, the generalized normal bundle, the normal operator and branched-cover pullbacks, are not there. The energy, index and orientation statements of §0.1–§0.3 were not checked in this report. Layer 2 is partial: the Baire property of §2.1 for tame and compatible smooth structures is proved, while density in the `C^ℓ` spaces and everything from §2.2 onward is open. Layers 3–13 are untouched.

## The frontier

- **Normalization existence** — construct the quotient surface from the coincident-branch relation and branch products, and prove `exists_isSomewhereInjective_comp_finiteHolomorphicMap`; the relation, its closedness and the descent lemmas are ready.
- **The generalized tangent bundle** — assemble the holomorphic factor at critical points into the line subbundle `T_u`, with `c₁(T_u) = χ(Σ) + Z(du)`.
- **The generalized normal operator** — use the quotient complex structure to form `N_u` and `D_u^N`, with the six-term exact sequence and the index `D(u) − 2Z(du)`; this needs `T_u` first.
- **Normal operators of branched covers (§0.8)** — pullback of real Cauchy–Riemann operators and the symmetric splitting, after §0.7.
- **Layer 2 carriers** — density of smooth structures in each `J^ℓ` and the moving-domain Sobolev carriers of §2.2, the start of the generic-J theorems.
