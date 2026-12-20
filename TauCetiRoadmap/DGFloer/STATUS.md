<!--tauceti-status:v1 {"roadmap":"DGFloer","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a","ts":"2026-12-17T03:03:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the oriented statement over ℤ for manifolds with corners (BDHO Proposition 5.2.6); the 𝔽₂ case and an abstract integral chain-system form exist","state":"partial"},{"id":"Layer 1","remaining":"the full local-coefficient E₂ and the multiplicative structure of the cohomological Serre spectral sequence","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"chain systems beyond index difference two, DG Umkehr maps, the fibration theorem over a general base, DG Morse homology of the free loop space","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"gluing and compactified Floer moduli spaces with corners, the geometric Floer complex, symplectic homology","state":"partial"},{"id":"Layer 8","remaining":"chain systems on Floer moduli, the cocycle, the DG Floer complex, continuation, SH with DG coefficients","state":"partial"},{"id":"Layer 9","remaining":"the shift comparison, classical Viterbo with local coefficients, Theorem K","state":"partial"},{"id":"Layer 10","remaining":"Theorems L and M, the cotangent criterion, Theorems A and C; Corollaries D and E exist only as reductions to almost existence","state":"partial"},{"id":"Layer 11","state":"done"}],"readme_sha":"9e828593b7fd76a63c895ac93dadd11c8e3652e9c8cc8d4b7a72e3e0ad3ebcbb","roadmap":"DGFloer","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a"}-->
# Status: DGFloer

This file documents the status of the DGFloer roadmap up until `c30a3a6` (2026-12-17T03:03:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 2, 3, 4, 6 and 11 are done, including the torus criterion. Layers 0, 1 and 5 are partial, and the Morse fibration theorem holds unconditionally only on spheres. Layers 7–10 are partial. Without Floer moduli spaces there is no DG Floer complex, and none of Theorems A, C, K, L or M.

### Named results

- **The torus criterion**: a compact connected Lie group is [aspherical exactly when it is a torus](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/TorusCriterion.html#TauCeti.Lie.isAspherical_iff_exists_continuousMulEquiv_torus).
- **Brown's fibration theorem**: for a Hurewicz fibration over a path-connected base, [the twisted complex of a Brown model with fibre-chain coefficients computes the homology of the total space](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGLocalSystem/Path/BrownModel/BaseChange.html#TauCeti.BrownModel.quasiIso_fibrationComparisonCochainMap_of_isHurewiczFibration).
- **The Morse fibration theorem on spheres** (BDHO Theorem 7.2.1 for `B = Sⁿ`, `n ≥ 2`): DG Morse homology with fibre-chain coefficients computes the homology of the total space, [with no hypothesis on chains](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/Sphere/FundamentalClass.html#TauCeti.IsAdaptedPseudoGradient.exists_twistingChainSystem_forall_exists_coefficientDifferential_eq_sphereHeight).
- **The comparison theorem for Serre spectral sequences**: a map of Serre fibrations over `B` that is a homology isomorphism on fibres [induces an isomorphism of spectral sequences](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/Fibration/Naturality.html#TauCeti.TopCat.isIso_serreSpectralSequenceMapOver), also [over an arbitrary base](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/Fibration/ArbitraryBase.html#TauCeti.TopCat.isIso_arbitraryBaseSerreSpectralSequenceMapOver).
- **Fundamental chains of manifolds with corners** (Barraud–Cornea, Lemma 2.2): over rings like `𝔽₂`, a compact space charted on a quadrant [has a unique fundamental class relative to its boundary](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Corners/FundamentalChain.html#TauCeti.existsUnique_isFundamentalClassRel_euclideanQuadrant).

### Notable definitions and infrastructure

- **Brown models** are semi-free models of based path chains. [Every space has one](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGLocalSystem/Path/BrownModel/Map.html#TauCeti.nonempty_brownModel). Over any path-connected base, they identify the Serre spectral sequence's [second page](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGLocalSystem/Path/BrownModel/SpectralSequence/ArbitraryBase.html#TauCeti.TopCat.nonempty_arbitraryBaseSerreSpectralSequenceSecondPageX_iso_twistedHomology) with homology with local coefficients.
- **Representing chain systems and continuation maps** make the DG Morse complex an invariant. Over `ℤ` with orientations, Morse chain systems exist [in index difference at most two](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Stable/Broken/Representing.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmale.exists_isRepresenting_of_morseOrientation). When the boundary of the continuation spaces is collared, [continuation chain systems exist too](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Stable/Continuation/Representing.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmalePair.exists_continuationChainSystem_isRepresenting_of_isCollared).
- **The direct-limit comparison theorem**: a morphism of continuation systems that is an isomorphism on the direct limit of second pages [is an isomorphism on the direct limit of homology](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DG/Twisted/DirectLimit/Comparison.html#TauCeti.ContinuationSystem.Hom.isIso_colimMap_homologyMap_of_isIso_colimMap_secondPage).

### Roadmap coverage

- **Done: Layers 2, 3, 4, 6 and 11.** Layer 11 includes its `SO(3)` check, [the double cover `SU(2) → SO(3)`](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/Subgroup/Unitary/DoubleCover/FiniteCover.html#TauCeti.SU2.torusProdDerivedCoverContinuousMulEquiv), and the torus case, where [the finite cover is an isomorphism](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/UniversalCover/FiniteCover.html#TauCeti.UniversalCover.torusProdDerivedCoverEquiv).
- **Layer 0 is partial.** The fundamental chain exists over rings like `𝔽₂`, and integral oriented chain systems exist abstractly. The index does not hold the oriented statement over `ℤ` for manifolds with corners (BDHO Proposition 5.2.6).
- **Layer 1 is partial.** It has the homological Serre `E²` with its comparison theorem. The index identifies the cohomological sequence's `E₂` with base cohomology only on its bottom row, and shows no multiplicative structure.
- **Layer 5 is partial.** It has DG Morse complexes, continuation maps, the fibration theorem on spheres and a conditional comparison over aspherical bases. It lacks chain systems beyond index difference two, DG Umkehr maps, the fibration theorem over a general base and DG Morse homology of `𝓛Q`.
- **Layers 7–10 are partial.**
  - Layer 7 has the Conley–Zehnder index, [Floer–Gromov compactness up to breaking](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Trajectory/Convergence.html#TauCeti.SymplecticForm.exists_subseq_forall_tendstoLocallyUniformly_comp_add_of_floer), and Floer and PSS complexes built from given counts. From those counts, the PSS equivalence on `CPⁿ⁺¹` is an isomorphism. The index shows no gluing theorem, no compactified moduli spaces and no geometric Floer complex.
  - Layer 8 has the direct-limit algebra and its comparison theorem.
  - Layer 9 has the Viterbo twist and the canonical grading. It lacks the shift comparison, classical Viterbo with local coefficients and Theorem K.
  - Layer 10 has Lemma 3.41 and Propositions 5.11 and 5.13, and it reduces Corollaries D and E to almost existence. It lacks Theorems L, M, A and C and the cotangent criterion.

## The frontier

- **Representing chain systems in every index difference** (Layer 5 item 1): trajectory spaces have fundamental classes once their boundary is collared, with local input at broken trajectories. General existence is not stated, and the general fibration theorem needs it.
- **The fibration theorem over aspherical bases:** there is a form modulo two for functions with a unique minimum. No integral form is stated.
- **Oriented fundamental chains of manifolds with corners** (Layer 0): the abstract integral chain-system theorem needs collars and matching orientations as input. The quadrant-charted statement over `ℤ` is not proved.
- **DG Umkehr maps** (Layer 5 item 3): Layer 10 needs `f_!` with DG coefficients, but only singular-homology shriek maps exist.
- **Floer moduli spaces** (Layer 7 item 2): compactness up to breaking is in place, but gluing and the compactifications with corners are missing. Layers 8–10 wait on them.
