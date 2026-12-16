<!--tauceti-status:v1 {"roadmap":"DGFloer","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe","ts":"2026-12-15T06:40:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the oriented version over ℤ of fundamental chains of manifolds with corners (BDHO Proposition 5.2.6); the 𝔽₂ case is done","state":"partial"},{"id":"Layer 1","remaining":"local-coefficient E₂ and multiplicative structure of the cohomological Serre spectral sequence, not found in the index","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"chain systems beyond index difference two, DG Umkehr maps, the fibration theorem for a general base, DG Morse homology of the free loop space","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"Floer moduli spaces: compactness, transversality and gluing, orientations, the geometric Floer complex, symplectic homology","state":"partial"},{"id":"Layer 8","remaining":"chain systems on Floer moduli, the cocycle, the DG Floer complex, continuation, SH with DG coefficients","state":"partial"},{"id":"Layer 9","remaining":"the shift comparison, classical Viterbo with local coefficients, Theorem K","state":"partial"},{"id":"Layer 10","remaining":"Theorems L and M, the cotangent criterion, Theorems A and C; Corollaries D and E exist only as reductions to almost existence","state":"partial"},{"id":"Layer 11","state":"done"}],"readme_sha":"9e828593b7fd76a63c895ac93dadd11c8e3652e9c8cc8d4b7a72e3e0ad3ebcbb","roadmap":"DGFloer","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe"}-->
# Status: DGFloer

This file documents the status of the DGFloer roadmap up until `46823f4` (2026-12-15T06:40:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 2, 3, 4, 6 and 11 are done, including the torus criterion. Layers 0, 1 and 5 are partial, and the Morse fibration theorem holds unconditionally only on spheres. Layers 7–10 are partial: with no Floer moduli spaces there is no DG Floer complex and none of Theorems A, C, K, L or M.

### Named results

- **The torus criterion**: a compact connected Lie group is [aspherical exactly when it is a torus](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/TorusCriterion.html#TauCeti.Lie.isAspherical_iff_exists_continuousMulEquiv_torus).
- **Brown's fibration theorem**: for a Hurewicz fibration over a path-connected base, [the twisted complex of a Brown model with fibre-chain coefficients computes the homology of the total space](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGLocalSystem/Path/BrownModel/BaseChange.html#TauCeti.BrownModel.quasiIso_fibrationComparisonCochainMap_of_isHurewiczFibration).
- **The Morse fibration theorem on spheres** (BDHO Theorem 7.2.1 for `B = Sⁿ`, `n ≥ 2`): DG Morse homology with fibre-chain coefficients computes the homology of the total space, [with no hypothesis on chains](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/Sphere/FundamentalClass.html#TauCeti.IsAdaptedPseudoGradient.exists_twistingChainSystem_forall_exists_coefficientDifferential_eq_sphereHeight).
- **Fundamental chains of manifolds with corners** (Barraud–Cornea, Lemma 2.2): over rings like `𝔽₂`, a compact space charted on a quadrant [has a unique fundamental class relative to its boundary](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Corners/FundamentalChain.html#TauCeti.existsUnique_isFundamentalClassRel_euclideanQuadrant), and its fundamental chain [is glued from those of its faces](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Corners/FundamentalChain.html#TauCeti.exists_isFundamentalClassRel_isRepresentingChain_of_faces_euclideanQuadrant).
- **The triviality criterion for the Viterbo twist**: on an orientable manifold the twist is [trivial exactly when `w₂(TM)` vanishes on the torus classes](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGLocalSystem/ViterboTwist/Tangent.html#TauCeti.HomologicalOrientation.tangentViterboTwist_eq_one_iff).

### Notable definitions and infrastructure

- **Brown models** are semi-free models of the based path chains. [Every space has one](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGLocalSystem/Path/BrownModel/Map.html#TauCeti.nonempty_brownModel), and they make the Serre spectral sequence's [second page over any path-connected base](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGLocalSystem/Path/BrownModel/SpectralSequence/ArbitraryBase.html#TauCeti.TopCat.nonempty_arbitraryBaseSerreSpectralSequenceSecondPageX_iso_twistedHomology) homology with local coefficients.
- **Representing chain systems and continuation maps** make the DG Morse complex an invariant. Over `ℤ` with orientations, chain systems exist [in index difference at most two](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Stable/Broken/Representing.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmale.exists_isRepresenting_of_morseOrientation), and [continuation maps](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/Continuation.html#TauCeti.IsAdaptedPseudoGradient.dgMorseComplexContinuationHom) do not depend on their chain systems up to homotopy.
- **The canonical grading in cotangent bundles** is the [index in vertical frames](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Cotangent/Bundle/ConleyZehnder.html#TauCeti.CotangentBundle.verticalConleyZehnderIndex), extended to orientation-reversing loops by [twisted vertical frames](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Cotangent/Bundle/ConleyZehnder/Twisted.html#TauCeti.CotangentBundle.twistedVerticalConleyZehnderIndex). With [the vertical Chern number](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/Suspension/Vertical/ChernNumber.html#TauCeti.SmoothMappingTorus.verticalChernNumberHom), the Floer grading does not depend on the reference cylinder.

### Roadmap coverage

- **Done: Layers 2, 3, 4, 6 and 11**, Layer 11 with its `SO(3)` check, [the double cover `SU(2) → SO(3)`](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/Subgroup/Unitary/DoubleCover/FiniteCover.html#TauCeti.SU2.torusProdDerivedCoverContinuousMulEquiv).
- **Layer 0 is partial.** The inductive fundamental chain exists over rings like `𝔽₂`. The oriented version over `ℤ` (BDHO Proposition 5.2.6) is not in the index.
- **Layer 1 is partial.** Palais's item, listed earlier as missing, is in the index: [evaluation `Diff(M) → M` is a locally trivial principal bundle](https://taucetiproject.org/docs/TauCeti/Geometry/Diffeomorphism/LocalSection.html#TauCeti.exists_trivialization_diffeomorph_apply). The homological Serre `E²` is identified in full. The index does not show a local-coefficient `E₂` or a multiplicative structure for the cohomological Serre sequence.
- **Layer 5 is partial.** It has DG Morse complexes, continuation maps, the fibration theorem on spheres and a conditional comparison over aspherical bases. It lacks chain systems beyond index difference two, DG Umkehr maps, the fibration theorem over a general base, and DG Morse homology of `𝓛Q`.
- **Layers 7–10 are partial.**
  - Layer 7 has energy, action, the Conley–Zehnder index and Floer and PSS complexes built from given counts, but no moduli spaces.
  - Layer 8 has the direct-limit algebra.
  - Layer 9 has the Viterbo twist and the canonical grading, but lacks the shift comparison, classical Viterbo with local coefficients and Theorem K.
  - Layer 10 has Lemma 3.41 and Propositions 5.11 and 5.13. It reduces Corollaries D and E to almost existence, but lacks Theorems L, M, A and C and the cotangent criterion.

## The frontier

- **Representing chain systems in every index difference** (Layer 5 item 1): trajectory spaces [have fundamental classes once their boundary is collared](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Stable/Broken/Representing.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmale.existsUnique_isFundamentalClassRel_of_isCollared), and the collar follows from local collars at the corners. General existence is still not stated, and the fibration theorem over a general base needs it.
- **The fibration theorem over aspherical bases:** a modulo-two form with a unique minimum now proves its augmentation conditions. It is unclear whether other hypotheses remain, and an integral form is not stated.
- **Oriented fundamental chains of manifolds with corners** (Layer 0, BDHO Proposition 5.2.6): the `𝔽₂` case is done, and the version over `ℤ` with orientations remains.
- **DG Umkehr maps** (Layer 5 item 3): Layer 10 needs `f_!` with DG coefficients and `f_* f_! = d · Id`; only singular-homology shriek maps exist.
- **Floer moduli spaces** (Layer 7 item 2): the Floer and PSS complexes need actual counts, which need compactness, transversality and gluing; symplectic homology and Layers 8–10 wait on them.
