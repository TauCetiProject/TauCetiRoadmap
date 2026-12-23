<!--tauceti-status:v1 {"roadmap":"DGFloer","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"the full local-coefficient E₂ of the cohomological Serre spectral sequence (only row t = 0 and column s = 0) and its multiplicative structure","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the integral degree formula, twisted and relative Umkehr maps, collars beyond index difference two, the fibration theorem over a general base, the free loop space","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"the Floer gluing theorem, compactified moduli spaces with corners, the geometric Floer complex, symplectic homology","state":"partial"},{"id":"Layer 8","remaining":"chain systems on Floer moduli, the cocycle, the DG Floer complex, continuation, SH with DG coefficients","state":"partial"},{"id":"Layer 9","remaining":"the shift comparison, classical Viterbo with local coefficients, Theorem K","state":"partial"},{"id":"Layer 10","remaining":"Theorems L and M, the cotangent criterion, Theorems A and C; Corollaries D and E exist only as reductions to almost existence","state":"partial"},{"id":"Layer 11","state":"done"}],"readme_sha":"9e828593b7fd76a63c895ac93dadd11c8e3652e9c8cc8d4b7a72e3e0ad3ebcbb","roadmap":"DGFloer","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: DGFloer

This file documents the status of the DGFloer roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0, 2, 3, 4, 6 and 11 are done, the torus criterion included. Layers 1 and 5 are partial. DG Morse homology has Poincaré duality, Umkehr maps and the mod 2 degree formula, but its fibration theorem holds without conditions only on spheres, the circle and the torus. Layers 7–10 are partial: Floer moduli spaces have no full gluing theorem, so there is no DG Floer complex and none of Theorems A, C, K, L or M.

### Named results

- **The torus criterion**: a compact connected Lie group is [aspherical exactly when it is a torus](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/TorusCriterion.html#TauCeti.Lie.isAspherical_iff_exists_continuousMulEquiv_torus).
- **Brown's fibration theorem**: for a Hurewicz fibration over a path-connected base, [the twisted complex of a Brown model with fibre-chain coefficients computes the homology of the total space](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGLocalSystem/Path/BrownModel/BaseChange.html#TauCeti.BrownModel.quasiIso_fibrationComparisonCochainMap_of_isHurewiczFibration).
- **The Morse fibration theorem on spheres and the torus** (BDHO Theorem 7.2.1): DG Morse homology with fibre-chain coefficients computes the homology of the total space with no hypothesis on chains, both [for `Sⁿ`, `n ≥ 2`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/Sphere/FundamentalClass.html#TauCeti.IsAdaptedPseudoGradient.exists_twistingChainSystem_forall_exists_coefficientDifferential_eq_sphereHeight) and [for `T²`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/Aspherical/Torus.html#TauCeti.IsAdaptedPseudoGradient.exists_twistingChainSystem_forall_exists_coefficientDifferential_eq_circleCos_prod_circleCos).
- **Poincaré duality for DG Morse homology**: the DG Morse homology of `-f` is [the DG Morse cohomology of `f` shifted by the dimension](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/Opposite/Poincare/Duality.html#TauCeti.IsAdaptedPseudoGradient.dgMorsePoincareDualityHomologyIso), naturally in the coefficients.
- **The mod 2 degree formula** (the `𝔽₂` case of BDHO Proposition 10.6.1): for a Morse–Smale map between closed manifolds of equal dimension, [`φ_* φ_! = deg₂(φ) · Id`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/Umkehr/ModTwoDegree.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmaleMap.homologyMap_dgMorseComplexUmkehrHom_comp_dgMorseComplexDirectHom_eq_smul) over rings whose only unit is `1`. The oriented integral version is not stated.

### Notable definitions and infrastructure

- **DG Morse Umkehr maps** are [Poincaré duality conjugating the cochain pullback](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/Umkehr.html#TauCeti.IsAdaptedPseudoGradient.dgMorseComplexUmkehrHom). For the inclusion of a point they give the Morse form of BDHO Proposition 2.6: [a class lives over the fundamental class exactly when it is nonzero on the top column](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/TopColumn/Umkehr/LivesOver.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmaleMap.shiftMap_dgMorseComplexUmkehrHom_eq_zero_iff_indexToTopColumnEInfty_eq_zero). It is checked on [the Hopf fibration](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/Sphere/Hopf/Umkehr.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmaleMap.exists_coe_dgMorseMaxComponent_eq_and_shiftMap_dgMorseComplexUmkehrHom_ne_zero_hopfSphere2).
- **Representing chain systems** feed every DG Morse complex. They exist for [oriented compact manifolds with corners](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Corners/FundamentalChain.html#TauCeti.TwistingChainSystem.exists_isRepresenting_of_boundaryOrientation_euclideanQuadrant) (BDHO Proposition 5.2.6). On Morse trajectory spaces they [exist in every index difference once the boundaries are collared](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Stable/Broken/Representing.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmale.exists_isRepresenting_of_isCollared).
- **The direct-limit comparison theorem**: a morphism of continuation systems that is an isomorphism on direct limits of second pages is an isomorphism on direct limits of homology, [for arbitrary DG coefficients](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DG/Twisted/DirectLimit/Unbounded.html#TauCeti.ContinuationSystem.Hom.isIso_colimMap_homologyMap_of_forall_isIso_colimMap_secondPage).

### Roadmap coverage

- **Done: Layers 0, 2, 3, 4, 6 and 11.**
- **Layer 1 is partial.** For the cohomological Serre spectral sequence, only the row `t = 0` and the column `s = 0` of `E₂` are identified, with no multiplicative structure.
- **Layer 5 is partial.** In place:
  - DG Morse complexes and cochain complexes, with Poincaré and Poincaré–Lefschetz duality.
  - Continuation, direct and Umkehr maps, the mod 2 degree formula and the lives-over criterion.
  - The fibration theorem on spheres, the circle and the torus, and over aspherical bases for functions with unique minima.

  The frontier below lists what is missing.
- **Layers 7–10 are partial.**
  - Layer 7 has the Conley–Zehnder index, compactness up to breaking, pregluing and Floer and PSS complexes built from given counts. It has no full gluing theorem and no symplectic homology.
  - Layer 8 has its direct-limit algebra.
  - Layer 9 has the Viterbo twist.
  - Layer 10 reduces Corollaries D and E to almost existence.

## The frontier

- **The integral degree formula and twisted Umkehr maps** (Layer 5 item 3): the mod 2 formula is proved. Missing are `f_* f_! = d · Id` over `ℤ`, the Umkehr map twisted by `or_X ⊗ f^*or_Y` and Umkehr maps of pairs, though cochain pullbacks of pairs are in place.
- **Collars beyond index difference two** (Layer 5 item 1): trajectory-space boundaries are collared up to index difference two. In general, collars [follow from local collars at the corners](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Stable/Broken/Face/Chart.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmale.isCollared_morseBrokenTrajectorySpaceBoundary_of_forall_notMem_faceInterior), which are proved only at once-broken trajectories.
- **The fibration theorem over a general base** (Layer 5 item 4): unconditional forms exist for spheres, the circle and the torus; the general case waits on these collars.
- **DG Morse homology of the free loop space** (Layer 5 item 6): the approximation by broken geodesics and Brown's theorem as a direct limit over it are in place. The Morse complexes on the finite approximations and their colimit are not.
- **Floer moduli spaces** (Layer 7 item 2): compactness up to breaking is in place, and so is [a glued solution near two Floer cylinders broken at an orbit](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Gluing.html#TauCeti.SymplecticForm.exists_eventually_exists_mem_range_ae_floer_preglue_add). The gluing theorem that makes broken pairs the ends of one-dimensional moduli spaces is missing, and so are the compactifications with corners. Layers 8–10 wait on them.
