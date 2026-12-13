<!--tauceti-status:v1 {"roadmap":"GromovWittenTheory","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"effective classes and area positivity (§0.1); geometric input to finiteness (§0.3); Čech external product and singular comparison (§0.4)","state":"partial"},{"id":"Layer 1","remaining":"needs the stable-map moduli carrier from AnalyticStableMaps","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"1983d0d2f9e93908f45e831c84dc7ba8681f23890305a50f88c7dac3a69f20c8","roadmap":"GromovWittenTheory","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: GromovWittenTheory

This file documents the status of the GromovWittenTheory roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All of the work so far is in Layer 0, the coefficient layer. The Čech cup product of §0.4 is in place on Tau Ceti's Čech cohomology with constant coefficients: associative, unital, graded commutative, and preserved by pullback. The Novikov coefficient algebra of §0.2 is established in the general form the roadmap asks Tau Ceti to supply. Effective classes (§0.1), finiteness below an energy bound (§0.3) and the two comparison statements of §0.4 are still open. Layers 1–8, the Gromov–Witten operations themselves, are untouched: they need a moduli space of stable pseudoholomorphic maps with a virtual functional, and the index has none.

### Named results

- **Graded commutativity of Čech cohomology with constant coefficients**: for every topological space X and commutative ring R, the cup product on Ȟ^*(X; R) satisfies y ⌣ x = (−1)^(pq) x ⌣ y, and odd classes square to zero once 2 is invertible ([`cechCohomologyCup_locallyConstantAlgCatPresheaf_comm`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Cech/Cup.html#TauCeti.Topology.cechCohomologyCup_locallyConstantAlgCatPresheaf_comm)).
- **Pullback is a map of graded algebras**: along a continuous map, the pullback on Čech cohomology satisfies f^*(x ⌣ y) = f^*x ⌣ f^*y and sends the unit class to the unit class ([`cechCohomologyPullback_cechCohomologyCup`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Cech/Cup.html#TopCat.Hom.cechCohomologyPullback_cechCohomologyCup)).
- **Base change for finite free Novikov modules**: if V is finite and free, the canonical map from Λ ⊗ V to the V-valued Novikov series is a linear equivalence over the Novikov ring Λ ([`ofTensorProductEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/NovikovSeries/BaseChange.html#TauCeti.NovikovSeries.ofTensorProductEquiv)).
- **Perfect pairings extend over the Novikov ring**: the pairing that a constant Gram matrix induces on completed modules is perfect exactly when the Gram matrix is invertible ([`isPerfPair_novikovPairingOfMatrix_map_algebraMap_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/NovikovModule/Pairing.html#TauCeti.NovikovModule.isPerfPair_novikovPairingOfMatrix_map_algebraMap_iff)).
- **When the Novikov ring is internally graded**: for an additive degree with values in a torsion-free cancellative monoid, the Novikov ring is the direct sum of its homogeneous pieces exactly when the period or the degree vanishes ([`isInternal_gradeBy_iff_eq_zero_or_eq_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/NovikovSeries/Grading.html#TauCeti.NovikovSeries.isInternal_gradeBy_iff_eq_zero_or_eq_zero)).

### Notable definitions and infrastructure

- The [cup product on the colimit](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/SheafCohomology/Cech/Cup/Colimit.html#TauCeti.CategoryTheory.cechCohomologyCup) over a directed system of families works for any presheaf of algebras. Tau Ceti's point-neighbourhood Čech cohomology is one such system.
- The [basis coordinates](https://taucetiproject.org/docs/TauCeti/RingTheory/NovikovModule/BasisCoordinates.html#TauCeti.NovikovSeries.basisCoordinates) κ_b carry vector-valued Novikov series to completed combinations. They match filtration, grading and Cauchy product with Tau Ceti's, and a change of basis is Novikov-linear with the constant matrix. This is the map κ_B of §0.2, through which the general theorems apply to V ⊗̂ Λ_ω.
- The [presheaf of algebras of locally constant functions](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/LocallyConstant/Algebra.html#TopCat.locallyConstantAlgCatPresheaf) is a sheaf, functorial under continuous maps: the coefficient sheaf R_Y of §0.4.

### Roadmap coverage

Layer 0 is partial.

- **§0.2 (Novikov coefficients) is done** in its general form: base change, the coordinate map with change of basis, the homogeneous pieces (independent, closed, with convergent decomposition), the perfect extended pairing and the internal-grading criterion. Reading the criterion for c₁(TX, J) needs Chern classes from CharacteristicClasses.
- **§0.4 (the Čech cup product) is done** for the product, its laws and multiplicativity of pullback. Still open are the external-product identity a ⊠ b = pr₁^* a ⌣ pr₂^* b and the comparison with the singular cup product.
- **§0.1 (effective classes) has not begun**, although the pointwise energy positivity it cites is available.
- **§0.3 (finiteness below an energy bound) has only its counting step.** An abstract [finiteness of classes](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/AreaWindow.html#TauCeti.IsComassBounded.finite_setOf_area_le) holds for comass-bounded sets with an injective period map. The geometric input is missing.

Layers 1 through 8 are untouched.

## The frontier

- **The external product (§0.4)**: prove that a ⊠ b = pr₁^* a ⌣ pr₂^* b on compact Hausdorff spaces with rational coefficients. This needs the Čech Künneth map of ImplicitAtlases §6.5.
- **The singular comparison (§0.4)**: show that the Čech/singular comparison for paracompact spaces of CW type carries the singular cup product to this one. This waits on the comparison of CharacteristicClasses C1.2b.
- **Finiteness below an energy bound (§0.3)**: the lattice-point count is available abstractly. What remains is the geometric input: finite generation of H₂(X; ℤ) and a uniform bound Area ≤ C·ω(A) for stable maps over a compact family of tame structures, from GeometricTopology and AnalyticStableMaps §0.1.
- **Effective classes (§0.1)**: define Eff(g, n, J) and prove that a nonconstant component of a stable map has positive area. Pointwise energy positivity is available; the prerequisite is the energy–area identity of AnalyticStableMaps §0.1.
- **The Gromov–Witten operations (Layers 1–8)**: these are blocked on the stable-map moduli space with its virtual functional (AnalyticStableMaps, ImplicitAtlases), on M̄_(g,n) with its weighted pairing (ComplexCurveModuli, Orbifolds), and on Chern classes (CharacteristicClasses C3).
