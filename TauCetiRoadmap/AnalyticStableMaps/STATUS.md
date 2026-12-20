<!--tauceti-status:v1 {"roadmap":"AnalyticStableMaps","to_sha":"065d36b321dbe968ff5cf845f6f55a8cce0ac8b9","ts":"2026-12-17T07:28:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"c1(T_u) = χ + Z(du), the generalized normal bundle and operator (§0.7), branched-cover normal operators (§0.8), the marked virtual dimension v","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"§2.2 to §2.24: moving-domain carriers, index formulas and the generic-J theorems","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","state":"untouched"}],"readme_sha":"3afe1ee98bc6dddb4e8845dc7361ac7f47bedc2d92446298158b458f27a34ad8","roadmap":"AnalyticStableMaps","to_sha":"065d36b321dbe968ff5cf845f6f55a8cce0ac8b9"}-->
# Status: AnalyticStableMaps

This file documents the status of the AnalyticStableMaps roadmap up until `065d36b` (2026-12-17T07:28:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done, including the stability theorem. Layer 0 is partial but now has both halves of the normalization theorem and the energy–area identity. Its normal-bundle sections (§0.7–§0.8) and the Chern number of `T_u` are still open. Layer 2 has only its §2.1 parameter spaces, and Layers 3–13 have not begun.

### Named results

- **The stability theorem**: a prestable map from a marked nodal curve has finite isotropy exactly when every component on which it is constant is pointed stable. It holds for any finite-dimensional boundaryless almost complex target ([`IsPrestableMap.finite_isotropy_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/PrestableMap/Stability.html#TauCeti.IsPrestableMap.finite_isotropy_iff)).
- **The normalization theorem**: every nonconstant `C¹` pseudoholomorphic closed curve factors through a somewhere injective curve by a finite holomorphic map ([`exists_isSomewhereInjective_comp_finiteHolomorphicMap`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/CurveQuotient/Normalization.html#TauCeti.exists_isSomewhereInjective_comp_finiteHolomorphicMap)). Two such factorizations differ by exactly one biholomorphism ([`existsUnique_biholomorph_of_isSomewhereInjective`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/SomewhereInjective.html#TauCeti.existsUnique_biholomorph_of_isSomewhereInjective)). Somewhere injectivity is [equivalent to simplicity](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/CurveQuotient/Normalization.html#TauCeti.isSomewhereInjective_iff_forall_degree_eq_one).
- **Energy equals area**: the energy of a smooth pseudoholomorphic map from a closed connected Riemann surface is the area of its integral class in the complex orientation ([`energy_eq_areaHom_mapFundamentalClass`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/Energy/ClassArea.html#TauCeti.energy_eq_areaHom_mapFundamentalClass)). For a prestable map, the summed component energies are the area of the [class on the nodal quotient](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/PrestableMap/Energy.html#TauCeti.IsPrestableMap.sum_energy_eq_areaHom_lift).
- **The generalized tangent bundle**: for a nonconstant smooth curve, the lines spanned by du and, at critical points, by its leading factor form [a smooth J-invariant subbundle](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/GeneralizedTangent.html#TauCeti.hasLocalContMDiffSubbundleFrames_generalizedTangentSpace) of `u*TX`. The linearized operator [preserves it](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/CauchyRiemann/GeneralizedTangent.html#TauCeti.normalizedManifoldCauchyRiemannLinearization_apply_mem_generalizedTangentSpace) and [is complex linear on it](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/CauchyRiemann/GeneralizedTangent.html#TauCeti.normalizedManifoldCauchyRiemannLinearization_commutes_on_generalizedTangentSpace).

### Notable definitions and infrastructure

- The [coincident-branch quotient](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/CurveQuotient/RiemannSurface.html#TauCeti.CoincidentBranchQuotient.chartedSpace) as a Riemann surface. Normalization factors through this construction, and it also gives [the genus bound `g(Σ₀) ≤ g(Σ)`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/CurveQuotient/Sphere.html#TauCeti.CoincidentBranchQuotient.genus_le).
- The [area homomorphism](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/SmoothSingular/Area.html#TauCeti.areaHom) of a closed two-form on `H₂(X; ℤ)`. It is the `ω(β)` against which Layer 3's energy bounds and every later class-indexed moduli space will be measured.
- [Prestable maps](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/PrestableMap.html#TauCeti.IsPrestableMap) with their [isotropy groupoid](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/NodalGluing/MapGroupoid.html#TauCeti.NodalGluing.AuxiliaryMarkedCurve.autMulEquivIsotropy), the objects every later layer counts.

### Roadmap coverage

Layer 1 is done. Layer 0 is partial:

- **§0.1** has the energy–area identity for closed components and nodal sources and the area of a class. The signed virtual dimension `v` with marks is not defined; only the unmarked `D(u)` is. The rest of §0.1 was not checked in this report.
- **§0.5** has existence and uniqueness, the equivalence of simplicity with degree one, the genus inequality and the [multiple-cover identity for the unmarked virtual dimension](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/MultipleCover.html#TauCeti.RiemannSurface.FiniteHolomorphicMap.unmarkedVirtualDimension_eq_degree_mul_unmarkedVirtualDimension_sub). This report did not check the homology identity `u_*[Σ] = d·v_*[Σ₀]` for the normalization specifically.
- **§0.6** has `T_u` as a smooth J-invariant subbundle preserved by the linearization. It lacks `c₁(T_u) = χ(Σ) + Z(du)`.
- **§0.7–§0.8** were searched for and are not established. The only normal operators found are for embeddings, and the only operator pullback found is along diffeomorphisms.
- **§0.2–§0.4** were not assessed here.

Layer 2 is partial. §2.1 has the Baire property and [density of smooth tame structures](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/AlmostComplex/Cayley/Density.html#TauCeti.ContMDiffAlmostComplexStructure.dense_setOf_exists_toContMDiff_eq_tames_frameTopology) and of compatible ones. This report did not check whether the prescribed-germ variant is covered. §2.2–§2.24 have not begun. Layers 3–13 are untouched.

## The frontier

- **The Chern number of `T_u`**: show that du is a holomorphic section of `Hom_ℂ(TΣ, T_u)` with zeros of order `ord(du; z)`, then prove `c₁(T_u) = χ(Σ) + Z(du)`. The tree already counts [the first Chern number of a line bundle by the orders of the zeros](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Sobolev/CauchyRiemann/ZeroCount.html#TauCeti.IsRealCauchyRiemannOperator.exists_sum_analyticOrderNatAt_eq_evalFundamentalClass_of_perturbedSobolevL_eq_zero) of a kernel element of a real Cauchy–Riemann operator. That is a plausible route, but this report has not checked that it applies.
- **The generalized normal operator (§0.7)**: form `N_u = u*TX/T_u` with the quotient complex structure, induce `D_u^N`, and prove the six-term sequence and `ind D_u^N = D(u) − 2Z(du)`. The index needs the Chern number of `T_u` first.
- **The marked virtual dimension**: define the signed integer `v = 2((m−3)(1−g) + ⟨c₁,β⟩ + n)` alongside the existing unmarked one. This is small, and Layer 2's index formulas consume it.
- **Normal operators of branched covers (§0.8)**: pullback of real Cauchy–Riemann operators along finite holomorphic maps, and the symmetric splitting. This comes after §0.7.
- **Layer 2 carriers**: build the moving-domain Sobolev carriers and node matching of §2.2, which open the generic-J theorems.
