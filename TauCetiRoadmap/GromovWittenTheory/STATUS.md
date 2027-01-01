<!--tauceti-status:v1 {"roadmap":"GromovWittenTheory","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.4: identify the cross product with the ImplicitAtlases §6.5 external product; multiplicativity of the Čech/singular comparison","state":"partial"},{"id":"Layer 1","remaining":"the stable-map carrier from AnalyticStableMaps, stabilization to M̄_(g,n), and the (st, ev) diagrams of §1.2","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"1983d0d2f9e93908f45e831c84dc7ba8681f23890305a50f88c7dac3a69f20c8","roadmap":"GromovWittenTheory","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: GromovWittenTheory

This file documents the status of the GromovWittenTheory roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0, the coefficient layer, is done except for two comparison statements in §0.4. Layer 1 has its stable-range facts about curves, but not the stable-map carrier or the evaluation–stabilization diagrams. Layers 2–8, the Gromov–Witten operations themselves, have not begun. They need a moduli space of stable pseudoholomorphic maps with a virtual functional, which the index lacks.

### Named results

- **Finiteness of effective classes below an area bound** — take a closed manifold and a compact family of almost complex structures, all tamed by one closed two-form. Only finitely many classes of area at most E are represented by a stable map for some member of the family ([`finite_setOf_exists_mem_effectiveClasses_areaHom_le`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/PrestableMap/StableClasses.html#TauCeti.finite_setOf_exists_mem_effectiveClasses_areaHom_le)).
- **Stable curves exist exactly in the stable range** — a connected nodal curve of arithmetic genus g with n marks, whose components are compact Riemann surfaces, can have finite automorphism group exactly when 2g − 2 + n > 0. Finiteness of automorphisms is [stability of the genus-labelled dual graph](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/NodalGluing/StableRange.html#TauCeti.NodalGluing.AuxiliaryAut.finite_iff_isStable_dualGraph) ([`exists_finite_auxiliaryAut_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/NodalGluing/StableRange.html#TauCeti.NodalGluing.exists_finite_auxiliaryAut_iff)).
- **Graded commutativity of Čech cohomology with constant coefficients** — on every topological space, the cup product on Ȟ^*(X; R) satisfies y ⌣ x = (−1)^(pq) x ⌣ y, and pullback is a map of graded algebras ([`cechCohomologyCup_locallyConstantAlgCatPresheaf_comm`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Cech/Cup.html#TauCeti.Topology.cechCohomologyCup_locallyConstantAlgCatPresheaf_comm)).
- **The cross product is the Alexander–Whitney cochain on rectangles** — on the rectangles of two open covers, the cross product of two classes is represented by the cochain that reads a on the front face and b on the back face. On compact spaces every class arises this way ([`cechCohomologyCross_toCechCohomology_homologyπ`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Cech/RectangularCover.html#TauCeti.Topology.cechCohomologyCross_toCechCohomology_homologyπ)).
- **Base change for finite free Novikov modules** — when V is finite and free, Λ ⊗ V is linearly equivalent over the Novikov ring Λ to the V-valued Novikov series ([`ofTensorProductEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/NovikovSeries/BaseChange.html#TauCeti.NovikovSeries.ofTensorProductEquiv)).

### Notable definitions and infrastructure

- The [effective set](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/PrestableMap/StableClasses.html#TauCeti.effectiveClasses) Eff(g, n, J) contains the classes of stable maps of type (g, n), with 0 adjoined. By the finiteness theorem, [coefficients supported on it are Novikov series](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/PrestableMap/StableClasses.html#TauCeti.NovikovSeries.ofEffectiveClasses). This is the support condition a Gromov–Witten potential has to satisfy.
- The [Čech cross product](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Cech/CrossProduct.html#TauCeti.Topology.cechCohomologyCross) a × b = pr₁^*a ⌣ pr₂^*b is natural for products of maps and gives a ⌣ b = Δ^*(a × b).
- Maps out of marked nodal curves form a groupoid, and [the automorphism group of a map in it is the map's isotropy group](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/NodalGluing/MapGroupoid.html#TauCeti.NodalGluing.AuxiliaryMarkedCurve.autMulEquivIsotropy).

### Roadmap coverage

- **Layer 0 is partial, and only §0.4 has anything left.** §0.1–§0.3 are done. They cover the effective set, positive area of nonzero effective classes, and the fact that [class-zero stable maps exist exactly in the stable range](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/PrestableMap/StableClasses.html#TauCeti.exists_stableMap_normalizationClass_eq_zero_iff). They also cover the Novikov coefficient algebra with base change, the total-degree decomposition into convergent homogeneous components with its internal-grading criterion, and finiteness below an area bound. The grading criterion is proved for an abstract additive degree. How it reads for c₁(TX, J) is not established here. §0.4 has the cup product with its laws, multiplicative pullback, the cross product and its rectangular Alexander–Whitney model. It lacks the identification with the external product of ImplicitAtlases §6.5 and multiplicativity of the Čech/singular comparison.
- **Layer 1 is partial.** The stable-range facts of §1.1 are present on the curve side: stability against finite automorphisms, and which types (g, n) can be stable. The stable-map groupoid of AnalyticStableMaps, with compactness, evaluation, forgetting and clutching, is not in the index. Neither is the stabilization map to M̄_(g,n) or the (st, ev) diagrams of §1.2.
- **Layers 2 through 8 are untouched.**

## The frontier

- **The Künneth identification (§0.4)**: the rectangular model is now in place. What remains is to match the Alexander–Whitney class with the image of a ⊗ b under the Künneth map of ImplicitAtlases §6.5 on finite rectangular covers, rationally on compact Hausdorff spaces.
- **The singular comparison (§0.4)**: show that the Čech/singular comparison on paracompact spaces of CW type carries the singular cup product to this one. This waits on the comparison of CharacteristicClasses C1.2b, which the index does not contain.
- **The stable-map carrier (Layer 1)**: §1.1 consumes the stable-map groupoid of AnalyticStableMaps §1.1 with compactness, evaluation, forgetting and clutching. The prestable maps, isotropy groupoid and stable-range theorems now present do not supply a compact moduli space, and the (st, ev) diagrams of §1.2 wait on it.
- **The Gromov–Witten operations (Layers 2–8)**: these are blocked on the virtual functional (AnalyticStableMaps, ImplicitAtlases), on M̄_(g,n) with its weighted pairing (ComplexCurveModuli, Orbifolds), and on Chern classes (CharacteristicClasses C3).
