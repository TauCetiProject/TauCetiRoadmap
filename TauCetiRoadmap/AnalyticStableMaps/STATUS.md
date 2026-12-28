<!--tauceti-status:v1 {"roadmap":"AnalyticStableMaps","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.7 six-term sequence and det splitting for D_u, D_u^T as ∂̄ on TΣ⊗O(Δ); §0.8 symmetric splitting; §0.3 circle-cutting law; §0.4 unassessed","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"§2.2–§2.22 carriers, index formulas and generic-J theorems; §2.23 product classes; §2.24 normal regularity criterion","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","state":"untouched"}],"readme_sha":"3afe1ee98bc6dddb4e8845dc7361ac7f47bedc2d92446298158b458f27a34ad8","roadmap":"AnalyticStableMaps","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: AnalyticStableMaps

This file documents the status of the AnalyticStableMaps roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. Layer 0 is nearly done: normalization, the generalized tangent and normal bundles, the closed index and the normal index are all proved, and most of the branched-cover theory as well. Its open parts are the tangent–normal splitting of `D_u`, the symmetric splitting, and the circle-cutting law. Layer 2 has its parameter spaces and super-rigidity but no moving-domain carriers, and Layers 3–13 have not begun.

### Named results

- **The stability theorem**: a prestable map from a marked nodal curve has finite isotropy exactly when every component on which it is constant is pointed stable. It holds for any finite-dimensional boundaryless almost complex target ([`IsPrestableMap.finite_isotropy_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/PrestableMap/Stability.html#TauCeti.IsPrestableMap.finite_isotropy_iff)).
- **The normalization theorem**: every nonconstant pseudoholomorphic closed curve factors through a somewhere injective curve by a finite holomorphic map ([`exists_isSomewhereInjective_comp_finiteHolomorphicMap`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/CurveQuotient/Normalization.html#TauCeti.exists_isSomewhereInjective_comp_finiteHolomorphicMap)). The factorization is unique up to one biholomorphism.
- **The closed index formula**: for a smooth pseudoholomorphic curve on a closed connected surface, `ind D_u = m·χ(Σ) + 2⟨c₁(TX, J), u_*[Σ]⟩`, at every Sobolev order ([`index_sobolevL_linearizedCauchyRiemannOperator`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/CauchyRiemann/Index.html#TauCeti.index_sobolevL_linearizedCauchyRiemannOperator)).
- **The index of the normal operator**: with critical points allowed, `ind D_u^N = D(u) − 2Z(du)` ([`index_sobolevL_generalizedNormalCauchyRiemannOperator_eq_unmarkedVirtualDimension_sub`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/Normal/Generalized/Index.html#TauCeti.index_sobolevL_generalizedNormalCauchyRiemannOperator_eq_unmarkedVirtualDimension_sub)). As a consequence, a curve whose normal operator is onto satisfies `2Z(du) ≤ D(u)`.
- **Normal operators of branched covers**: for `u = v∘φ` the normal operator is the pullback `φ*D_v^N` ([`sectionTransport_generalizedNormalCompEquiv_eq_cauchyRiemannOperatorPullback`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/Normal/Generalized/Pullback.html#TauCeti.sectionTransport_generalizedNormalCompEquiv_eq_cauchyRiemannOperatorPullback)). Its index is [`d·ind D_v^N − (m − 1)R`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/Normal/Generalized/MultipleCover/Index.html#TauCeti.index_sobolevSuccL_generalizedNormalCauchyRiemannOperator_comp).

### Notable definitions and infrastructure

- [Short exact sequences of real Cauchy–Riemann operators](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CauchyRiemann/ShortExact.html#TauCeti.CauchyRiemannShortExact) come with an additive index, an exact six-term kernel–cokernel sequence, and [an isomorphism of determinant lines](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Sobolev/CauchyRiemann/ShortExact.html#TauCeti.CauchyRiemannShortExact.detLineEquiv). This is the machinery that the splitting `det D_u ≅ det D_u^T ⊗ det D_u^N` needs.
- [The normal Cauchy–Riemann operator](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/Normal/Generalized/Operator.html#TauCeti.generalizedNormalCauchyRiemannOperator) `D_u^N` on `N_u = u*TX / T_u` is a smooth real Cauchy–Riemann operator, and its kernel can be computed through lifts. This is the operator that the regularity criteria test.
- [Super-rigid curves](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/SuperRigid.html#TauCeti.IsSuperRigid) are invariant under source and target symmetries. [Exceptional spheres are super-rigid](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/SuperRigid.html#TauCeti.isSuperRigid_of_genus_eq_zero_of_curveChernNumber_eq_one) for every J that makes them holomorphic.

### Roadmap coverage

Layer 1 is done. Layers 3–13 are untouched. Layer 0 is partial:

- **Done.** §0.5 and §0.6 are done. In §0.1, the energy–area identity and `v` are done. In §0.2, the connection formula and the closed index formula are done for smooth curves, and the tree has [order-independence of kernels](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Sobolev/CauchyRiemann/HigherOrder/Fredholm.html#TauCeti.IsRealCauchyRiemannOperator.kerSobolevSuccLEquiv) for smooth real Cauchy–Riemann operators. The finite-regularity `W^(ℓ,p)` version was not checked.
- **§0.7.** It has the normal index, `ind D_u = ind D_u^N + 3χ(Σ) + 2Z(du)` and the immersed case. The six-term sequence and the determinant splitting are proved in general but not specialized to `T_u → u*TX → N_u`. No identification of `D_u^T` with `∂̄` on `TΣ ⊗ 𝒪(Δ)` was found.
- **§0.8.** It is done except for the symmetric isotypic splitting, which was not found.
- **§0.3.** It has [the canonical complex orientation](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Sobolev/CauchyRiemann/Orientation.html#TauCeti.IsRealCauchyRiemannOperator.canonicalDetLineOrientation) of determinant lines and its compatibility with direct sums. No circle-cutting law was found.
- **§0.4.** It has finiteness of critical points. The compact-image localization was not assessed.

Layer 2 is partial. §2.1 has its Baire and density results. §2.24 has super-rigidity but not the regularity criterion. No carriers or generic-J theorems were found for §2.2–§2.22.

## The frontier

- **The tangent–normal splitting of `D_u` (§0.7)**: apply the short-exact-sequence machinery to `0 → D_u^T → D_u → D_u^N → 0` to get the six-term sequence and `det D_u ≅ det D_u^T ⊗ det D_u^N`. Then identify `D_u^T` with `∂̄` on `TΣ ⊗ 𝒪(Δ)`. Both the general theory and the exactness of `T_u → u*TX → N_u` are in place.
- **The symmetric splitting (§0.8)**: decompose `D_u^N` of a cover with a deck group into isotypic blocks that are closed in every Sobolev realization, and prove that their indices add up. Then prove the degree-two descent `ker D_v^N ≅ ker D_{u,+}^N`.
- **The circle-cutting law (§0.3)**: the extended operator on weighted cylindrical ends, its index, and the orientation-gluing statement. It needs HeegaardFloer's weighted-end and stabilized-gluing inputs.
- **Layer 2 carriers (§2.2)**: build the Sobolev map carriers and the node-matching subspace. Everything from §2.3 to §2.22 depends on them.
- **The normal regularity criterion (§2.24)**: prove `coker L_u ≅ coker D_u^N` together with the kernel-dimension formula. This needs the full unmarked linearization `L_u` of §2.4–§2.6.
