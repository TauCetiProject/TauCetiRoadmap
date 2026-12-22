<!--tauceti-status:v1 {"roadmap":"DGFloer","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"the full local-coefficient E₂ of the cohomological Serre spectral sequence (only row t = 0 and column s = 0) and its multiplicative structure","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"collars beyond index difference two, the fibration theorem over a general base, the degree formula and twisted Umkehr maps, DG Morse homology of the free loop space","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"the Floer gluing theorem, compactified moduli spaces with corners, the geometric Floer complex, symplectic homology","state":"partial"},{"id":"Layer 8","remaining":"chain systems on Floer moduli, the cocycle, the DG Floer complex, continuation, SH with DG coefficients","state":"partial"},{"id":"Layer 9","remaining":"the shift comparison, classical Viterbo with local coefficients, Theorem K","state":"partial"},{"id":"Layer 10","remaining":"Theorems L and M, the cotangent criterion, Theorems A and C; Corollaries D and E exist only as reductions to almost existence","state":"partial"},{"id":"Layer 11","state":"done"}],"readme_sha":"9e828593b7fd76a63c895ac93dadd11c8e3652e9c8cc8d4b7a72e3e0ad3ebcbb","roadmap":"DGFloer","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: DGFloer

This file documents the status of the DGFloer roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0, 2, 3, 4, 6 and 11 are done, the torus criterion included. Layers 1 and 5 are partial. DG Morse homology has Poincaré duality and Umkehr maps, but its fibration theorem holds without conditions only on spheres, the circle and the torus. Layers 7–10 are partial: Floer moduli spaces have no gluing theorem, so there is no DG Floer complex and none of Theorems A, C, K, L or M.

### Named results

- **The torus criterion**: a compact connected Lie group is [aspherical exactly when it is a torus](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/TorusCriterion.html#TauCeti.Lie.isAspherical_iff_exists_continuousMulEquiv_torus).
- **Brown's fibration theorem**: for a Hurewicz fibration over a path-connected base, [the twisted complex of a Brown model with fibre-chain coefficients computes the homology of the total space](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGLocalSystem/Path/BrownModel/BaseChange.html#TauCeti.BrownModel.quasiIso_fibrationComparisonCochainMap_of_isHurewiczFibration). It also has a [direct-limit form](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGLocalSystem/Path/BrownModel/DirectLimit.html#TauCeti.BrownModel.isColimitPullbackDirectSystemCocone).
- **The Morse fibration theorem on spheres and the torus** (BDHO Theorem 7.2.1): DG Morse homology with fibre-chain coefficients computes the homology of the total space with no hypothesis on chains, both [for `Sⁿ`, `n ≥ 2`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/Sphere/FundamentalClass.html#TauCeti.IsAdaptedPseudoGradient.exists_twistingChainSystem_forall_exists_coefficientDifferential_eq_sphereHeight) and [for `T²`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/Aspherical/Torus.html#TauCeti.IsAdaptedPseudoGradient.exists_twistingChainSystem_forall_exists_coefficientDifferential_eq_circleCos_prod_circleCos). The circle is a separate case.
- **Poincaré duality for DG Morse homology**: the DG Morse homology of `-f` is [the DG Morse cohomology of `f` shifted by the dimension](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/Opposite/PoincareDuality.html#TauCeti.IsAdaptedPseudoGradient.dgMorsePoincareDualityHomologyIso), naturally in the coefficients. Poincaré–Lefschetz versions exist for sublevel complexes.
- **Living over the fundamental class** (the Morse form of BDHO Proposition 2.6): a class has nonzero image under the shriek map of a point [exactly when it is nonzero on the top column of the index spectral sequence](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/TopColumn/Umkehr/LivesOver.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmaleMap.shiftMap_dgMorseComplexUmkehrHom_eq_zero_iff_indexToTopColumnEInfty_eq_zero).

### Notable definitions and infrastructure

- **DG Morse Umkehr maps** are [Poincaré duality conjugating the cochain pullback](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/Umkehr.html#TauCeti.IsAdaptedPseudoGradient.dgMorseComplexUmkehrHom). They satisfy the identity and [composition laws over any ring](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/Umkehr/Composition.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmale.homologyMap_dgMorseComplexUmkehrHom_comp_of_augment_eq).
- **Representing chain systems** feed every DG Morse complex. They exist for [oriented compact manifolds with corners](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Corners/FundamentalChain.html#TauCeti.TwistingChainSystem.exists_isRepresenting_of_boundaryOrientation_euclideanQuadrant) (BDHO Proposition 5.2.6). On Morse trajectory spaces they [exist in every index difference once the boundaries are collared](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Stable/Broken/Representing.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmale.exists_isRepresenting_of_isCollared).
- **The direct-limit comparison theorem**: a morphism of continuation systems that is an isomorphism on direct limits of second pages is an isomorphism on direct limits of homology, [for arbitrary DG coefficients](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DG/Twisted/DirectLimit/Unbounded.html#TauCeti.ContinuationSystem.Hom.isIso_colimMap_homologyMap_of_forall_isIso_colimMap_secondPage).

### Roadmap coverage

- **Done: Layers 0, 2, 3, 4, 6 and 11.**
- **Layer 1 is partial.** For the cohomological Serre spectral sequence, the index identifies only the row `t = 0` and the column `s = 0` of `E₂`, and it shows no multiplicative structure.
- **Layer 5 is partial.** In place:
  - DG Morse complexes and cochain complexes, with Poincaré and Poincaré–Lefschetz duality.
  - Continuation, direct and Umkehr maps.
  - The lives-over criterion and the trivial-fibration check.
  - The fibration theorem on spheres, the circle and the torus, and over aspherical bases and their products for functions with unique minima.

  For the free loop space, the index has the broken-geodesic approximation, which is [weakly equivalent to it](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Geodesic/FreeLoop/Colimit.html#TauCeti.Manifold.isWeakHomotopyEquivalence_desc_cyclicDistanceCutCocone), but no DG Morse homology of the free loop space. Collars beyond index difference two are still missing.
- **Layers 7–10 are partial.**
  - Layer 7 has the Conley–Zehnder index, compactness up to breaking, pregluing, and Floer and PSS complexes built from given counts. It has no gluing theorem and no symplectic homology.
  - Layer 8 has its direct-limit algebra.
  - Layer 9 has the Viterbo twist.
  - Layer 10 reduces Corollaries D and E to almost existence.

## The frontier

- **Collars beyond index difference two** (Layer 5 item 1): collars of trajectory-space boundaries are proved up to index difference two. In general, they [follow from local collars at the corners](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Stable/Broken/Face/Chart.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmale.isCollared_morseBrokenTrajectorySpaceBoundary_of_forall_notMem_faceInterior), which are proved only at once-broken trajectories.
- **The fibration theorem over a general base** (Layer 5 item 4): unconditional forms exist for spheres, the circle and the torus. The general case waits on the collars above.
- **The degree formula and twisted Umkehr maps** (Layer 5 item 3): in equal dimensions, `f_* f_!` is [a scalar multiple of the identity](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/Umkehr/DirectMap.html#TauCeti.IsAdaptedPseudoGradient.homologyMap_dgMorseComplexUmkehrHom_comp_dgMorseComplexDirectHom_eq_smul_of_augment_eq) under hypotheses on augmentations, but the scalar is not identified with the degree. The orientation-twisted and relative Umkehr maps are absent.
- **DG Morse homology of the free loop space** (Layer 5 item 6): the approximation by broken geodesics and Brown's theorem as a direct limit over it are in place. The Morse complexes on the finite approximations and their colimit are not.
- **Floer moduli spaces** (Layer 7 item 2): compactness up to breaking and pregluing are in place. The gluing theorem and the compactifications with corners are missing, and Layers 8–10 wait on them.
