<!--tauceti-status:v1 {"roadmap":"DGFloer","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the general fibration theorem and free-loop DG Morse homology over rings with units other than 1, such as ℤ (fundamental classes from orientations)","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"compactified Floer moduli spaces with corners, the geometric Floer complex, symplectic homology","state":"partial"},{"id":"Layer 8","remaining":"chain systems on Floer moduli, the cocycle, the DG Floer complex, continuation, SH with DG coefficients","state":"partial"},{"id":"Layer 9","remaining":"the shift comparison, classical Viterbo with local coefficients, Theorem K","state":"partial"},{"id":"Layer 10","remaining":"Theorems L and M, the cotangent criterion, Theorems A and C; Corollaries D and E exist only as reductions to almost existence","state":"partial"},{"id":"Layer 11","state":"done"}],"readme_sha":"9e828593b7fd76a63c895ac93dadd11c8e3652e9c8cc8d4b7a72e3e0ad3ebcbb","roadmap":"DGFloer","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: DGFloer

This file documents the status of the DGFloer roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0–4, 6 and 11 are done. Layer 5 is complete over rings whose only unit is `1`, such as `ZMod 2`, but not over `ℤ`. Layers 7–10 are partial: there is no compactification with corners, no symplectic homology and no DG Floer complex, and none of Theorems A, C, K, L or M has been proved.

### Named results

- **The fibration theorem** (BDHO Theorem 7.2.1) — over a closed connected manifold `M`, for any map `p : Z → M`, [DG Morse homology with coefficients in the fibre chains of the Moore-path replacement is `H_*(Z)`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/Fibration/Homology.html#TauCeti.IsMorse.exists_dgMorseFibrationHomologyIso_naturality), naturally in maps over `M`, over rings whose only unit is `1`.
- **The degree formula** (BDHO Proposition 10.6.1) — between closed manifolds of equal dimension, not assumed orientable, [`φ_* φ_! = deg(Φ) · Id`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/Umkehr/Twisted/MappingDegree.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmaleMap.homologyMap_dgMorseComplexOrientationTrueUmkehrHom_comp_dgMorseComplexDirectHom_eq_degree_smul) on DG Morse homology, for an orientation-true lift `Φ`. The oriented and mod-2 forms are also in place.
- **The ends of the Floer moduli space** — in a symplectic vector space, for orbits whose Conley–Zehnder indices differ by two, [the trajectories glued from the finitely many broken ones fill the moduli space outside a compact set](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Gluing/Ends.html#TauCeti.SymplecticForm.exists_isCompact_compl_iUnion_range_of_orbitConleyZehnderIndex_eq). It assumes regularity but not uniqueness of constrained solutions.
- **The multiplicative Serre spectral sequence** — for a Serre fibration over an arbitrary base, Dress's spectral sequence has [`E₂ = H^s(B; H^q(F; M))`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cohomology/Fibration/Dress/SpectralSequence.html#TauCeti.TopCat.dressSpectralSequenceSecondPageXIsoCohomology), and [its `E₂` product is `(−1)^{t s'}` times the local-coefficient cup product](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cohomology/Fibration/Dress/Cup.html#TauCeti.TopCat.simplexLiftsPairing_pageProduct_cohomologyEquivPageTwo).
- **The torus criterion** — a compact connected Lie group is [aspherical exactly when it is a torus](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/TorusCriterion.html#TauCeti.Lie.isAspherical_iff_exists_continuousMulEquiv_torus).

### Notable definitions and infrastructure

- **Latour cells** are manifolds with corners, collared in every index. Their fundamental chains [give a quasi-isomorphism at every critical level](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/CriticalLevel/Representing.html#TauCeti.IsAdaptedPseudoGradient.isMorseCriticalLevelQuasiIso_of_isRepresenting).
- **DG Morse homology of the free loop space** is [the direct limit over the broken-geodesic approximations](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Geodesic/FreeLoop/DGMorse/DirectLimit.html#TauCeti.Manifold.FreeLoopDGMorseSystem.homologyFunctor). It is invariant under quasi-isomorphisms of coefficients.
- **DG Morse Umkehr maps** are [Poincaré duality conjugating the cochain pullback](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/Umkehr.html#TauCeti.IsAdaptedPseudoGradient.dgMorseComplexUmkehrHom). The twisted versions compose and are natural in coefficients, continuation and basepoint.

### Roadmap coverage

- **Done: Layers 0–4, 6 and 11.** Layer 1 closed with the `E₂` product.
- **Layer 5 is partial: it is complete only over rings whose only unit is `1`.** Items 1–3 and 5 are in place. Items 4 and 6 hold over rings like `ZMod 2`. Over `ℤ`, the general fibration theorem needs representing cell chains as a hypothesis, and free-loop DG Morse homology is not built.
- **Layers 7–10 are partial.** Layer 7 has the Conley–Zehnder index, compactness, and transversality and gluing in a vector space, and Floer and PSS complexes built from given counts, but no compactifications with corners and no symplectic homology. Layer 8 has its direct-limit algebra, Layer 9 the Viterbo twist, and Layer 10 reduces Corollaries D and E to almost existence.

## The frontier

- **Integer coefficients in Layer 5** (items 4 and 6): over `ℤ`, the fundamental classes of the trajectory spaces have to come from orientations of the unstable manifolds. Then the [fibration theorem for representing cell chains](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/CriticalLevel/Representing.html#TauCeti.IsAdaptedPseudoGradient.exists_coefficientDifferential_eq_and_morseFibrationComparison_add_eq_of_isRepresenting) would then apply.
- **Compactified Floer moduli spaces with corners** (Layer 7): the ends are described in index difference two in a vector space. The corner structure and the geometric Floer complex remain. Layers 8–10 wait on this.
- **Symplectic homology** (Layer 7): nothing realising it was found.
- **The DG Floer complex** (Layer 8): chain systems on Floer moduli spaces, their cocycle, continuation and DG-coefficient symplectic homology.
- **The Viterbo isomorphism and the criteria** (Layers 9–10): the shift comparison, classical Viterbo with local coefficients, and Theorems K, L, M, A and C. Corollaries D and E exist only as reductions to almost existence.
