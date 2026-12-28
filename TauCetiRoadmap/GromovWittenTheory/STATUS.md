<!--tauceti-status:v1 {"roadmap":"GromovWittenTheory","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.4: identify the cross product with the ImplicitAtlases §6.5 external product; multiplicativity of the Čech/singular comparison","state":"partial"},{"id":"Layer 1","remaining":"needs the stable-map moduli carrier from AnalyticStableMaps","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"1983d0d2f9e93908f45e831c84dc7ba8681f23890305a50f88c7dac3a69f20c8","roadmap":"GromovWittenTheory","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: GromovWittenTheory

This file documents the status of the GromovWittenTheory roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0, the coefficient layer, is done except for two comparison statements in §0.4. Effective classes and area positivity (§0.1), the Novikov coefficients (§0.2), finiteness below an area bound (§0.3) and the Čech cup product with its cross product (§0.4) are all in place. Still open are the identification of the cross product with the Künneth external product of ImplicitAtlases, and the comparison with the singular cup product. Layers 1–8, the Gromov–Witten operations themselves, are untouched. They need a moduli space of stable pseudoholomorphic maps with a virtual functional, and the index has none.

### Named results

- **Finiteness of effective classes below an area bound** — on a closed manifold, take a family of almost complex structures over a compact parameter space, all tamed by one closed two-form. Only finitely many classes of area at most E are represented by a stable map for some member of the family ([`finite_setOf_exists_mem_effectiveClasses_areaHom_le`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/PrestableMap/StableClasses.html#TauCeti.finite_setOf_exists_mem_effectiveClasses_areaHom_le)).
- **Positivity of area on effective classes** — for a taming closed form, an effective class has positive area exactly when it is nonzero, so no nonzero torsion class is effective ([`areaHom_pos_iff_of_mem_effectiveClasses`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/PrestableMap/StableClasses.html#TauCeti.areaHom_pos_iff_of_mem_effectiveClasses)).
- **Graded commutativity of Čech cohomology with constant coefficients** — on every topological space, the cup product on Ȟ^*(X; R) satisfies y ⌣ x = (−1)^(pq) x ⌣ y, and pullback is a map of graded algebras ([`cechCohomologyCup_locallyConstantAlgCatPresheaf_comm`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Cech/Cup.html#TauCeti.Topology.cechCohomologyCup_locallyConstantAlgCatPresheaf_comm)).
- **Base change for finite free Novikov modules** — when V is finite and free, Λ ⊗ V is linearly equivalent, over the Novikov ring Λ, to the V-valued Novikov series ([`ofTensorProductEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/NovikovSeries/BaseChange.html#TauCeti.NovikovSeries.ofTensorProductEquiv)).
- **When Novikov coefficients are internally graded** — for a torsion-free degree, the Novikov ring is the direct sum of its homogeneous pieces exactly when the period or the degree vanishes, and the same holds for completed modules with a finite homogeneous basis ([`isInternal_gradeByCoeff_iff_eq_zero_or_eq_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/NovikovModule/TotalDegree.html#TauCeti.NovikovSeries.isInternal_gradeByCoeff_iff_eq_zero_or_eq_zero)).

### Notable definitions and infrastructure

- The [effective set](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/PrestableMap/StableClasses.html#TauCeti.effectiveClasses) Eff(g, n, J) contains the classes of stable maps of type (g, n), with 0 adjoined. Through the finiteness theorem, [coefficients supported on it are Novikov series](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/PrestableMap/StableClasses.html#TauCeti.NovikovSeries.ofEffectiveClasses). This is the support condition a Gromov–Witten potential has to satisfy.
- The [Čech cross product](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Cech/CrossProduct.html#TauCeti.Topology.cechCohomologyCross) a × b = pr₁^*a ⌣ pr₂^*b is natural for products of maps and gives a ⌣ b = Δ^*(a × b). It is the form in which the splitting axioms of later layers will meet the cup product.
- The [basis coordinates](https://taucetiproject.org/docs/TauCeti/RingTheory/NovikovModule/BasisCoordinates.html#TauCeti.NovikovSeries.basisCoordinates) κ_b carry vector-valued Novikov series to completed combinations. They match filtration, grading and product, so the general theorems apply to V ⊗̂ Λ_ω.

### Roadmap coverage

Layer 0 is partial, and only §0.4 has anything left.

- **§0.1, §0.2 and §0.3 are done.** These cover the effective set, positive area of nonzero effective classes, the Novikov coefficient algebra with base change, the perfect extended pairing and the internal-grading criterion, and finiteness of effective classes below an area bound over a compact family. The grading criterion is proved for an abstract additive degree; how it reads for c₁(TX, J) is not established here.
- **§0.4 is done except for two comparisons.** The cup product, its laws, multiplicativity of pullback and the cross product with naturality and the diagonal formula are in place. Not yet proved are that the cross product equals the external product of ImplicitAtlases §6.5 on compact Hausdorff spaces, and that the Čech/singular comparison is multiplicative.

Layers 1 through 8 are untouched.

## The frontier

- **The Künneth identification (§0.4)**: prove that the cross product agrees with the Čech external product of ImplicitAtlases §6.5 on compact Hausdorff spaces with rational coefficients. This needs that roadmap's Künneth map on finite rectangular covers.
- **The singular comparison (§0.4)**: show that the Čech/singular comparison on paracompact spaces of CW type carries the singular cup product to this one. This waits on the comparison of CharacteristicClasses C1.2b.
- **The stable-map carrier (Layer 1)**: Layer 1 consumes the stable-map groupoid of AnalyticStableMaps §1.1 with compactness, evaluation, forgetting and clutching. The prestable maps and effective classes now present do not supply that.
- **The Gromov–Witten operations (Layers 2–8)**: these are blocked on the virtual functional (AnalyticStableMaps, ImplicitAtlases), on M̄_(g,n) with its weighted pairing (ComplexCurveModuli, Orbifolds), and on Chern classes (CharacteristicClasses C3).
