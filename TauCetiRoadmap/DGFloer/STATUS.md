<!--tauceti-status:v1 {"roadmap":"DGFloer","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"free-loop DG Morse homology and the direct-map comparison with total spaces over rings with units other than 1, such as ℤ","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"corner structure on all-dimensional Floer compactifications, ∂² = 0 over ℤ, symplectic homology of Liouville domains beyond the ball","state":"partial"},{"id":"Layer 8","remaining":"representing chain systems on Floer moduli, the DG Floer complex, continuation, SH with DG coefficients beyond the ball","state":"partial"},{"id":"Layer 9","remaining":"the shift comparison, classical Viterbo with local coefficients, Theorem K","state":"partial"},{"id":"Layer 10","remaining":"Theorems L and M, the cotangent criterion, Theorems A and C; Corollaries D and E exist only as reductions to almost existence","state":"partial"},{"id":"Layer 11","state":"done"}],"readme_sha":"9e828593b7fd76a63c895ac93dadd11c8e3652e9c8cc8d4b7a72e3e0ad3ebcbb","roadmap":"DGFloer","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: DGFloer

This file documents the status of the DGFloer roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0–4, 6 and 11 are done. Layer 5 holds over any commutative ring, except free-loop DG Morse homology and the direct-map comparison with total spaces, which need a ring whose only unit is `1`. Layers 7–10 are partial. A mod-two Floer complex with continuation chain maps exists in a symplectic vector space. The Barraud–Cornea cocycle of the Floer moduli spaces is defined but has no chain system to feed it, since the compactifications have no corners. There is no DG Floer complex, and none of Theorems A, C, K, L or M.

### Named results

- **The fibration theorem** (BDHO Theorem 7.2.1): over a closed connected manifold `M`, for any map `p : Z → M` and over any commutative ring, `ℤ` included, [DG Morse homology with coefficients in the fibre chains is `H_*(Z)`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/Fibration/Homology.html#TauCeti.IsMorse.exists_quasiIso_dgMorseComplex_naturality), naturally in maps over `M`.
- **The Floer differential squares to zero**: in a symplectic vector space, for nondegenerate orbits in a compact set, [the mod-two count of connecting trajectories satisfies `∂² = 0`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Gluing/Differential.html#TauCeti.SymplecticForm.floerMatrix_mul_self_eq_zero). For Hamiltonians quadratic at infinity, [regular data exist](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Transversality/Cayley/Existence.html#TauCeti.SymplecticForm.exists_compatible_floerMatrix_closedBall_mul_self_eq_zero).
- **Continuation is a chain map**: in a symplectic vector space, for smooth compatible data cylindrical near the ends, [the continuation map commutes with the Floer differentials](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Continuation/Gluing/ChainMap.html#TauCeti.SymplecticForm.floerMatrix_mul_continuationMatrix_eq). This holds because the once-broken cylinders bound a compact one-manifold.
- **The degree formula** (BDHO Proposition 10.6.1): between closed manifolds of equal dimension, not assumed orientable, [`φ_* φ_! = deg(Φ) · Id`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/Umkehr/Twisted/MappingDegree.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmaleMap.homologyMap_dgMorseComplexOrientationTrueUmkehrHom_comp_dgMorseComplexDirectHom_eq_degree_smul) on DG Morse homology, for an orientation-true lift `Φ`.
- **The vanishing of the symplectic homology of the ball**: for the Hamiltonians `a‖z‖²` with slopes outside `πℤ`, [the direct limit of the Floer continuation system is zero](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Complex/ImInner/BallSymplecticHomology/FloerSystem.html#TauCeti.ContinuationSystem.isZero_of_isColimit_homologyFunctor_mulNormSq), with coefficients in a DG algebra over `ZMod 2`.

### Notable definitions and infrastructure

- **Latour cells** are contractible manifolds with corners. [Representing twisting and cell chain systems exist on them over every commutative ring](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Stable/LatourCell/IntegralRepresenting.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmale.exists_isRepresenting_and_exists_cellChainSystem_isRepresenting). This is what lets the fibration theorem, and now [direct maps in DG Morse homology](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/Sublevel/Region/Datum/CellChains/DirectMap.html#TauCeti.DGMorseRegionDatum.CellChains.directHomologyMap), work over `ℤ`.
- **The Barraud–Cornea cocycle of the Floer moduli spaces** on a symplectic manifold is [built from any twisting chain system on the compactified moduli spaces](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Trajectory/Compactification/BarraudCornea.html#TauCeti.SmoothTwoForm.floerBarraudCorneaCocycle). The DG Floer complex will sit on it once chain systems exist.
- **The mod-two Floer complex** in a symplectic vector space is [generated by the orbits in a compact set](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Trajectory/Connecting/Complex.html#TauCeti.SymplecticForm.floerComplex). It carries an action filtration and spectral invariants.

### Roadmap coverage

- **Done: Layers 0–4, 6 and 11.**
- **Layer 5 is partial.** Items 1–5 are in place, with the fibration theorem and functorial, homotopy-invariant direct maps over any commutative ring. The free loop space has DG Morse homology and [its fibration theorem](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Geodesic/FreeLoop/DGMorse/DirectLimit/Fibration.html#TauCeti.Manifold.FreeLoopDGMorseSystem.isIso_fibrationHomologyMap), but only over rings whose only unit is `1`. So do the statements identifying direct maps with maps of total spaces.
- **Layer 7 is partial.** In a vector space it has compactness, transversality, gluing, the mod-two complex, continuation chain maps, and the Morse case for small autonomous Hamiltonians. An integral Floer matrix is defined, with no `∂² = 0` over `ℤ`. On manifolds the compactified moduli spaces are compact but have no corner charts. Symplectic homology is known only for the ball.
- **Layers 8–10 are partial.** Layer 8 has its direct-limit algebra and a conditional Barraud–Cornea cocycle (item 2). Layer 9 has the Viterbo twist. Layer 10 reduces Corollaries D and E to almost existence.

## The frontier

- **Corners on the Floer compactifications** (Layer 7 item 2): the moduli spaces of broken trajectories are compact, with boundary the union of the product faces. The corner structure in every dimension is missing, and Layer 8 item 1 waits on it.
- **Representing chain systems for Floer moduli** (Layer 8 item 1): none has been constructed. After that come the DG Floer complex, continuation, and symplectic homology with DG coefficients beyond the ball.
- **The integral Floer complex** (Layer 7 items 3–4): the signed count is defined and reduces mod two correctly. It remains to prove that it squares to zero.
- **Symplectic homology of Liouville domains** (Layer 7 item 5): compactness and no-escape hold on Liouville completions, but the Floer complex, the direct limit over slopes and the Viterbo transfer are not defined there.
- **Integer coefficients for the rest of Layer 5**: prove the fibration theorem for the free loop space, and the comparison of direct maps with maps of total spaces, over rings with units other than `1`.
