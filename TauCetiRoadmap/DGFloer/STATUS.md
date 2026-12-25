<!--tauceti-status:v1 {"roadmap":"DGFloer","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267","ts":"2026-12-25T09:01:30Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"the full local-coefficient E₂ of the cohomological Serre spectral sequence (only row t = 0 and column s = 0) and its multiplicative structure","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"orientation-twisted Umkehr maps, the fibration theorem over a general base without the path-loop hypothesis, DG Morse homology of the free loop space","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"the Floer gluing theorem, compactified moduli spaces with corners, the geometric Floer complex, symplectic homology","state":"partial"},{"id":"Layer 8","remaining":"chain systems on Floer moduli, the cocycle, the DG Floer complex, continuation, SH with DG coefficients","state":"partial"},{"id":"Layer 9","remaining":"the shift comparison, classical Viterbo with local coefficients, Theorem K","state":"partial"},{"id":"Layer 10","remaining":"Theorems L and M, the cotangent criterion, Theorems A and C; Corollaries D and E exist only as reductions to almost existence","state":"partial"},{"id":"Layer 11","state":"done"}],"readme_sha":"9e828593b7fd76a63c895ac93dadd11c8e3652e9c8cc8d4b7a72e3e0ad3ebcbb","roadmap":"DGFloer","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267"}-->
# Status: DGFloer

This file documents the status of the DGFloer roadmap up until `faa3720` (2026-12-25T09:01:30Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0, 2, 3, 4, 6 and 11 are done, the torus criterion included. Layer 5 is partial but mostly in place: DG Morse homology has duality, absolute, relative and fibration Umkehr maps, and the integral degree formula. Its fibration theorem holds without conditions only on spheres, the circle and the torus. Layers 1 and 7–10 are partial. Floer moduli spaces have no gluing theorem, so there is no DG Floer complex and none of Theorems A, C, K, L or M.

### Named results

- **The torus criterion**: a compact connected Lie group is [aspherical exactly when it is a torus](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/TorusCriterion.html#TauCeti.Lie.isAspherical_iff_exists_continuousMulEquiv_torus).
- **Brown's fibration theorem**: for a Hurewicz fibration over a path-connected base, [the twisted complex of a Brown model with fibre-chain coefficients computes the homology of the total space](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGLocalSystem/Path/BrownModel/BaseChange.html#TauCeti.BrownModel.quasiIso_fibrationComparisonCochainMap_of_isHurewiczFibration).
- **The degree formula** (BDHO Proposition 10.6.1): for a Morse–Smale map between closed oriented manifolds of equal dimension, [`φ_* φ_! = deg(φ) · Id`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/Umkehr/IntegralDegree.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmaleMap.homologyMap_dgMorseComplexUmkehrHom_comp_dgMorseComplexDirectHom_eq_continuousDegree_smul) on DG Morse homology over any ring. The chain systems must be signed by orientation data.
- **Poincaré duality for DG Morse homology**: the DG Morse homology of `-f` is [the DG Morse cohomology of `f` shifted by the dimension](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/Opposite/Poincare/Duality.html#TauCeti.IsAdaptedPseudoGradient.dgMorsePoincareDualityHomologyIso), naturally in the coefficients.
- **The Morse fibration theorem on spheres and the torus** (BDHO Theorem 7.2.1): DG Morse homology with fibre-chain coefficients computes the homology of the total space, unconditionally, [for `Sⁿ`, `n ≥ 2`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/Sphere/FundamentalClass.html#TauCeti.IsAdaptedPseudoGradient.exists_twistingChainSystem_forall_exists_coefficientDifferential_eq_sphereHeight) and [for `T²`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/Aspherical/Torus.html#TauCeti.IsAdaptedPseudoGradient.exists_twistingChainSystem_forall_exists_coefficientDifferential_eq_circleCos_prod_circleCos).

### Notable definitions and infrastructure

- **DG Morse Umkehr maps** are [Poincaré duality conjugating the cochain pullback](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/Umkehr.html#TauCeti.IsAdaptedPseudoGradient.dgMorseComplexUmkehrHom). They now have [relative versions for sublevel pairs](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/Umkehr/Relative.html#TauCeti.IsAdaptedPseudoGradient.dgMorseSuperlevelComplexUmkehrHom) and a [base-induced version on total spaces of fibrations](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/Umkehr/Fibration.html#TauCeti.IsAdaptedPseudoGradient.fibrationUmkehrMap), natural in maps of fibrations.
- **Trajectory spaces as manifolds with corners.** Morse trajectory spaces [have corner charts](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Stable/Broken/Corner/Chart.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmale.exists_homeomorph_cornerBall_morseBrokenTrajectorySpace), and their boundaries are [collared in every index difference](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Stable/Broken/Collar.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmale.isCollared_morseBrokenTrajectorySpaceBoundary). So representing chain systems exist in all index differences (BDHO Proposition 5.2.6), over `ℤ` given boundary orientations, and the DG Morse complex does not depend on the choice.
- **Floer moduli spaces**: [trajectories modulo translation](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Trajectory/ModuliSpace.html#TauCeti.SmoothTwoForm.FloerModuliSpace). They satisfy the energy identity, are compact when no orbit has action in between, and converge to broken trajectories.

### Roadmap coverage

- **Done: Layers 0, 2, 3, 4, 6 and 11.**
- **Layer 1 is partial.** For the cohomological Serre spectral sequence over an arbitrary base, only the row `t = 0` and the column `s = 0` of `E₂` are identified. The column cohomology `H^s(B; H^q(F))` of the space of lifts is computed but not yet tied to `E₂`, and there is no multiplicative structure.
- **Layer 5 is partial.** Items 1–3 and 5 are largely in place. Missing are the orientation-twisted Umkehr maps and the nonorientable cases, and integral chain systems take their orientations as input. Item 4 has direct and base-induced Umkehr maps of total spaces, but its theorem holds without conditions only on spheres, the circle and the torus. Item 6 lacks DG Morse complexes on the free-loop approximations.
- **Layers 7–10 are partial.**
  - Layer 7 has the Conley–Zehnder index, Floer moduli spaces compact up to breaking, pregluing, and Floer and PSS complexes built from given counts. It has no gluing theorem and no symplectic homology.
  - Layer 8 has its direct-limit algebra.
  - Layer 9 has the Viterbo twist.
  - Layer 10 reduces Corollaries D and E to almost existence.

## The frontier

- **The fibration theorem over a general base** (Layer 5 item 4): collars no longer block it. [Brown's theorem for the Morse fibration comparison](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/Fibration.html#TauCeti.IsAdaptedPseudoGradient.exists_coefficientDifferential_eq_and_morseFibrationComparison_add_eq) holds under a path-loop hypothesis. It is discharged for spheres, the circle and the torus, not for a general closed base.
- **Orientation-twisted Umkehr maps** (Layer 5 item 3): the maps twisted by `or_X ⊗ f^*or_Y` and the nonorientable checks (`ℝP²`) are missing.
- **DG Morse homology of the free loop space** (Layer 5 item 6): energy carriers with Morse functions and the homology colimit are in place. The DG Morse complexes on the carriers and their colimit are not.
- **Floer gluing and compactification** (Layer 7 item 2): compactness up to breaking and [a glued solution near two broken cylinders](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Gluing.html#TauCeti.SymplecticForm.exists_eventually_exists_mem_range_ae_floer_preglue_add) exist. Missing are the gluing theorem making broken pairs the ends of one-dimensional moduli spaces, and the compactifications with corners; Layers 8–10 wait on them.
- **The full `E₂` of the cohomological Serre spectral sequence** (Layer 1): tie the column cohomology of lifts to the second page in all bidegrees, then add the multiplicative structure.
