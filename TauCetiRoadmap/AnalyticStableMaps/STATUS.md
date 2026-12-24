<!--tauceti-status:v1 {"roadmap":"AnalyticStableMaps","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.7 Fredholm theory, six-term sequence and index of D_u^N; §0.8 cover identities and symmetric splitting; closed index of D_u (§0.2)","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"§2.2 to §2.24: moving-domain carriers, index formulas and the generic-J theorems","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","state":"untouched"}],"readme_sha":"3afe1ee98bc6dddb4e8845dc7361ac7f47bedc2d92446298158b458f27a34ad8","roadmap":"AnalyticStableMaps","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: AnalyticStableMaps

This file documents the status of the AnalyticStableMaps roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done, including the stability theorem. In Layer 0, normalization (§0.5) is proved, and so is the generalized tangent bundle (§0.6), Chern number included. The generalized normal bundle and its operator (§0.7) exist, but their Fredholm theory and index do not, and branched covers (§0.8) have only their first constructions. Layer 2 has only its §2.1 parameter spaces, and Layers 3–13 have not begun.

### Named results

- **The stability theorem** — a prestable map from a marked nodal curve has finite isotropy exactly when every component on which it is constant is pointed stable, for any finite-dimensional boundaryless almost complex target ([`IsPrestableMap.finite_isotropy_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/PrestableMap/Stability.html#TauCeti.IsPrestableMap.finite_isotropy_iff)).
- **The normalization theorem** — every nonconstant pseudoholomorphic closed curve factors through a somewhere injective curve by a finite holomorphic map ([`exists_isSomewhereInjective_comp_finiteHolomorphicMap`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/CurveQuotient/Normalization.html#TauCeti.exists_isSomewhereInjective_comp_finiteHolomorphicMap)), and any two such factorizations differ by [exactly one biholomorphism](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/SomewhereInjective.html#TauCeti.existsUnique_biholomorph_of_isSomewhereInjective).
- **Energy equals area** — the energy of a smooth pseudoholomorphic map from a closed connected Riemann surface is the area of its integral class ([`energy_eq_areaHom_mapFundamentalClass`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/Energy/ClassArea.html#TauCeti.energy_eq_areaHom_mapFundamentalClass)), and the same holds for prestable maps on the nodal quotient.
- **The adjunction identity with critical points** — for a nonconstant smooth pseudoholomorphic curve on a closed surface, `c₁(u*TX)[Σ]` splits as `χ(Σ) + Z(du) + c₁(N_u)[Σ]` ([`evalFundamentalClass_firstChernClass_eq_eulerChar_add_totalCriticalPointOrder_add_generalizedNormal`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/Normal/Generalized/FirstChernClass.html#TauCeti.evalFundamentalClass_firstChernClass_eq_eulerChar_add_totalCriticalPointOrder_add_generalizedNormal)), and the tree also has [the first Chern number of `T_u`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/GeneralizedTangent/ComplexStructure.html#TauCeti.evalFundamentalClass_firstChernClass_generalizedTangentComplexStructure).
- **The linearization through a connection** — at a pseudoholomorphic point the linearized operator is `½(∇ξ + J∘∇ξ∘j + (∇_ξ J)∘du∘j)` for every torsion-free connection, McDuff–Salamon's Proposition 3.1.1 ([`fiberEquiv_linearizedCauchyRiemannOperator_eq_covariantCauchyRiemannLinearization`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/CauchyRiemann/Connection.html#TauCeti.fiberEquiv_linearizedCauchyRiemannOperator_eq_covariantCauchyRiemannLinearization)).

### Notable definitions and infrastructure

- [The normal Cauchy–Riemann operator](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/Normal/Generalized/Operator.html#TauCeti.generalizedNormalCauchyRiemannOperator) `D_u^N[ξ] = [D_u ξ]` on `N_u = u*TX / T_u` is [a smooth real Cauchy–Riemann operator](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/Normal/Generalized/Operator.html#TauCeti.isRealCauchyRiemannOperator_generalizedNormalCauchyRiemannOperator). This is the operator that the regularity criteria of §2.23–§2.24 will test.
- [The pullback of a real Cauchy–Riemann operator](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CauchyRiemann/Pullback/Operator.html#TauCeti.cauchyRiemannOperatorPullback) along a smooth map is again [a real Cauchy–Riemann operator](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CauchyRiemann/Pullback/Operator.html#TauCeti.IsRealCauchyRiemannOperator.pullback) when the map is pseudoholomorphic. This makes it possible to compare the normal operators of a branched cover and its simple factor.
- [The signed virtual dimension](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/VirtualDimension.html#TauCeti.virtualDimension) `v = 2((m−3)(1−g) + c + n)`, with its node codimensions and multiple-cover identity, is the number that Layer 2's index formulas consume.

### Roadmap coverage

Layer 1 is done. Layer 2 is partial: §2.1 has the Baire property and density of smooth tame and compatible structures, and no moving-domain carriers, node matching or generic-J theorems were found for §2.2–§2.24. Layers 3–13 are untouched. Layer 0 is partial:

- **Done.** §0.5 and §0.6 are done. §0.6 includes the critical-point order, `Z(du)`, the Euler number of `T_u` counted by `du` and the Chern number. This report did not check naturality under target diffeomorphisms.
- **§0.1.** The energy–area identity and `v` are done. The uniform energy–area comparison and the transport statements were not checked.
- **§0.2.** The connection formula is done. No index theorem specific to `D_u` was found.
- **§0.7.** It has the bundle, the operator, the comparison with complements and `c₁(u*TX) = c₁(T_u) + c₁(N_u)`. It lacks the Fredholm statements, the six-term sequence, the determinant splitting and the indices.
- **§0.8.** It has the operator pullback and the order of a composite. It lacks `N_u = φ*N_v`, `Z(du) = R + d·Z(dv)`, the index identity and the symmetric splitting.
- **§0.3–§0.4** were not assessed.

## The frontier

- **The index of the normal operator**: prove that `D_u^N` and `D_u^T` are Fredholm, establish the six-term sequence and `det D_u ≅ det D_u^T ⊗ det D_u^N`, and prove `ind D_u^N = D(u) − 2Z(du)`. One plausible route combines the tree's [Riemann–Roch index for real Cauchy–Riemann operators](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Sobolev/CauchyRiemann/RiemannRoch.html#TauCeti.IsRealCauchyRiemannOperator.index_sobolevL_eq_finrank_mul_eulerChar_add_two_mul) with the adjunction identity. This report has not checked that its hypotheses apply.
- **The closed index of `D_u` (§0.2)**: state the Fredholm property and `ind D_u = m·χ(Σ) + 2⟨c₁, u_*[Σ]⟩` for the linearization itself. The same Riemann–Roch theorem is the natural input.
- **Normal operators of branched covers (§0.8)**: prove `T_u = φ*T_v`, `N_u = φ*N_v` and `D_u^N = φ*D_v^N`, sum the order formula to `Z(du) = R + d·Z(dv)`, and then prove the index identity and the isotypic splitting. The index identity needs the first bullet.
- **Layer 2 carriers**: build the Sobolev map carriers and node matching of §2.2, which open the generic-J theorems.
