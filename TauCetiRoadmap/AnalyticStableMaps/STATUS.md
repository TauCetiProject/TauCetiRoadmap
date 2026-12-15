<!--tauceti-status:v1 {"roadmap":"AnalyticStableMaps","to_sha":"de90b9f049eeed48e9df3e674da3180b10db207b","ts":"2026-12-10T01:28:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"normalization existence (extending v, somewhere injectivity), holomorphicity and c1 of T_u, the normal bundle and operator, branched-cover normal operators","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"density of smooth J in each C^l and all of 2.2 to 2.24, including the generic-J theorems","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","state":"untouched"}],"readme_sha":"a2b74243ea70b74beb59e95b52126daacba27b82e9cc35f5065b9dcd6c4584fc","roadmap":"AnalyticStableMaps","to_sha":"de90b9f049eeed48e9df3e674da3180b10db207b"}-->
# Status: AnalyticStableMaps

This file documents the status of the AnalyticStableMaps roadmap up until `de90b9f` (2026-12-10T01:28:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done, including the stability theorem for prestable maps. Layer 0 is partial. The uniqueness half of normalization, the Riemann surface structure on the coincident-branch quotient and the generalized tangent bundle as a smooth complex line subbundle are in place. Normalization existence, the Chern number of `T_u` and the generalized normal operator are not. Layer 2 has only its Baire step, and Layers 3 to 13 have not begun.

### Named results

- **The stability theorem**: a prestable map from a marked nodal curve has finite isotropy exactly when every component on which it is constant is pointed stable. It holds for any finite-dimensional boundaryless almost complex target ([`IsPrestableMap.finite_isotropy_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/PrestableMap/Stability.html#TauCeti.IsPrestableMap.finite_isotropy_iff)).
- **Uniqueness of the simple curve**: two factorizations of a closed pseudoholomorphic curve through somewhere injective curves differ by exactly one biholomorphism ([`existsUnique_biholomorph_of_isSomewhereInjective`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/SomewhereInjective.html#TauCeti.existsUnique_biholomorph_of_isSomewhereInjective)).
- **The coincident-branch quotient is a Riemann surface**: the quotient of a nonconstant closed curve by its closed coincident-branch relation carries a holomorphic atlas ([`CoincidentBranchQuotient.chartedSpace`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/CurveQuotient/RiemannSurface.html#TauCeti.CoincidentBranchQuotient.chartedSpace)). On it the quotient map is a finite holomorphic map with [local multiplicity `e_z`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/CurveQuotient/RiemannSurface.html#TauCeti.CoincidentBranchQuotient.localMultiplicity_mk), and the descended curve is [pseudoholomorphic off the exceptional values](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/CurveQuotient/RiemannSurface.html#TauCeti.CoincidentBranchQuotient.isPseudoholomorphicOn_curve).
- **The generalized tangent bundle is a smooth complex line subbundle**: for a nonconstant smooth pseudoholomorphic curve, the lines spanned by the image of du at regular points and by the leading factor at critical points form [a smooth rank-two subbundle](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/GeneralizedTangent.html#TauCeti.hasLocalContMDiffSubbundleFrames_generalizedTangentSpace) of `u*TX` that is [preserved by J](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/GeneralizedTangent.html#TauCeti.toEndomorphism_apply_mem_generalizedTangentSpace).
- **The leading factor of the derivative**: near any point, the derivative of a nonconstant curve factors as `F(z) ∘ (z − a)^k` with `F(z)` injective and complex linear ([`exists_fderiv_eq_comp_lsmul_sub_pow_of_nonconstant_cauchyRiemann`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/HolomorphicTangentGerm.html#TauCeti.exists_fderiv_eq_comp_lsmul_sub_pow_of_nonconstant_cauchyRiemann)). The order and leading value do not depend on the coordinate ([`eq_and_eq_of_hasFDerivAt_comp_lsmul_sub_pow_of_analyticAt`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/LeadingFactor.html#TauCeti.eq_and_eq_of_hasFDerivAt_comp_lsmul_sub_pow_of_analyticAt)). The factorization rests on holomorphic frames for Cauchy–Riemann equations.

### Notable definitions and infrastructure

- [Prestable maps](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/PrestableMap.html#TauCeti.IsPrestableMap) on nodal curves, with a groupoid whose automorphism groups are [the isotropy groups](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/NodalGluing/MapGroupoid.html#TauCeti.NodalGluing.AuxiliaryMarkedCurve.autMulEquivIsotropy). These are the objects every later layer counts.
- The [half-normalized linearization along a curve](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/CauchyRiemann/Linearization.html#TauCeti.normalizedManifoldCauchyRiemannLinearization), satisfying the tangential identity. It is the operator to restrict to `T_u` and to push to the normal bundle.
- [Quotient complex structures](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/ComplexStructure/Quotient.html#TauCeti.HasLocalContMDiffSubbundleFrames.quotientComplexStructure) on quotients by invariant smooth subbundles. Now that `T_u` is such a subbundle, they apply directly to `N_u = u*TX/T_u`.

### Roadmap coverage

Layer 1 is done. Layer 0 is partial:

- §0.5 has uniqueness and the closed coincident-branch relation. It also has the quotient as a Riemann surface, with π finite holomorphic of local multiplicity `e_z`, and the descended v pseudoholomorphic off the exceptional values. It lacks the smooth extension of v across those values, somewhere injectivity of v and the existence theorem. The homology and Euler-characteristic identities are not established here.
- §0.6 has critical-point orders, their coordinate independence and `T_u` as a smooth J-invariant plane subbundle. It lacks the holomorphicity of `T_u` for `D_u^ℂ`, the operator `D_u^T` and `c₁(T_u) = χ(Σ) + Z(du)`.
- §0.7 and §0.8 have not started.
- §0.1–§0.3 were not checked in this report.

Layer 2 is partial: only the Baire property of §2.1 is proved. Layers 3–13 are untouched.

## The frontier

- **Normalization existence**: extend the descended curve across the finitely many exceptional values, show that it is somewhere injective, and state `exists_isSomewhereInjective_comp_finiteHolomorphicMap`. The quotient surface, its cover and pseudoholomorphy on the regular part are ready.
- **Holomorphic structure and degree of `T_u`**: show that `D_u^ℂ` preserves `T_u` and that du is a holomorphic section of `Hom_ℂ(TΣ, T_u)`, then prove `c₁(T_u) = χ(Σ) + Z(du)`. The degree formula needs the local-index and Euler-class inputs of CharacteristicClasses C2–C3.
- **The generalized normal operator**: form `N_u` with the quotient complex structure, induce `D_u^N`, and prove the exact sequence and the index `D(u) − 2Z(du)`. The index computation needs the Chern number of `T_u` first.
- **Normal operators of branched covers (§0.8)**: define pullbacks of real Cauchy–Riemann operators and the symmetric splitting. This comes after §0.7.
- **Layer 2 carriers**: prove density of smooth structures in each `J^ℓ` and build the moving-domain Sobolev carriers of §2.2. These start the generic-J theorems.
